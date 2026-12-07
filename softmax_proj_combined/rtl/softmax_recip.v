// ============================================================================
// softmax_recip.v -- reciprocal of the exp sum: LOD / Seed-LUT + Newton-Raphson
//
// Parameter USE_SEED_LUT:
//   0 (legacy baseline): bit-exact with golden_model.recip_int()
//     k   = ceil(log2(s_q)) - 16 (0..9), rm0 = 24'hFFFFFF >> k
//     recommended iters = 4 (42 cycles, max rel err 3.064e-5)
//   1 (v2 upgrade): bit-exact with golden_v2.recip_seed_scalar()
//     p   = floor(log2(s_q)) in 16..24, sh = p - 16 (0..8), idx = (s_q >> (p-6)) & 63
//     seed[idx] = floor((64 * 2^24) / (65 + idx)) rounded down to multiple of 256
//     ROM stores upper 16 bits of (seed-1) (low 8 bits constantly 8'hFF; 64x16 = 1,024 bit).
//     Because sh in 0..8 and 2^sh | 256: rm0 = ({seed_hi, 8'hFF} >> sh) == (seed >> sh) - 1
//     (zero 24-bit decrementer, zero R_SEED extra cycle!).
//     iters = 1 (12 cyc): max rel err 2.521e-4 (0.065 LSB@p=1, 0 underflow over 33.49M dens)
//     iters = 2 (22 cyc): max rel err 3.046e-5 (strict global <0.486 LSB pre-round)
//
// P1-1 timing fix: (* direct_reset = "no" *) on s_q + (* max_fanout = 12 *) on guard.
// ============================================================================
module softmax_recip #(
    parameter LM           = 4,      // latency of the shared multiplier
    parameter USE_SEED_LUT = 0       // 0: legacy LOD seed; 1: 64x16-bit seed_m1 LUT
) (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        start,        // 1-cycle pulse
    input  wire [24:0] acc,          // sum of e_q, Q0.16
    input  wire [2:0]  iters,        // number of NR iterations
    output wire        done,         // 1-cycle pulse; rm is valid from this cycle on
    (* keep = "true" *)              // keep rm in fabric (not absorbed as a DSP input register)
    output reg  [23:0] rm,           // r - 1,  r = Q0.24 reciprocal (2^15 <= r <= 2^24)
    output reg         prot,         // guard taken: acc < 65536 (never in safe softmax; all-masked row)
    output reg  [24:0] mul_b,        // operand b of the shared multiplier
    input  wire [49:0] mul_p         // (rm + 1) * mul_b from the shared multiplier
);
    localparam [2:0] R_IDLE = 3'd0, R_LOD = 3'd1, R_M1 = 3'd2, R_M2 = 3'd3, R_DONE = 3'd4;

    reg [2:0]  st;
    reg [2:0]  it_cnt;
    reg [2:0]  wcnt;
    (* direct_reset = "no" *) reg [24:0] s_q;

    wire [24:0] r = {1'b0, rm} + 25'd1;          // observation only (testbench)

    (* max_fanout = 12 *)
    wire        guard = (acc[24:16] == 9'd0);
    wire [24:0] acc_p = guard ? 25'd65536 : acc;

    // --------------------------------------------------------- seed generator
    wire [23:0] rm0;

    generate
        if (USE_SEED_LUT != 0) begin : g_seed_lut
            // p = floor(log2(acc_p)) in 16..24 -> sh = p - 16 (0..8), idx = top 6 frac bits.
            // Decode acc[24:16] directly (not acc_p) to avoid chaining guard -> acc_p before casez;
            // default (acc[24:16]==0 -> acc_p=65536) maps identically to sh=0, idx=0.
            reg [3:0] sh_c;
            reg [5:0] idx_c;
            always @* begin
                casez (acc[24:16])
                    9'b1????????: begin sh_c = 4'd8; idx_c = acc[23:18]; end
                    9'b01???????: begin sh_c = 4'd7; idx_c = acc[22:17]; end
                    9'b001??????: begin sh_c = 4'd6; idx_c = acc[21:16]; end
                    9'b0001?????: begin sh_c = 4'd5; idx_c = acc[20:15]; end
                    9'b00001????: begin sh_c = 4'd4; idx_c = acc[19:14]; end
                    9'b000001???: begin sh_c = 4'd3; idx_c = acc[18:13]; end
                    9'b0000001??: begin sh_c = 4'd2; idx_c = acc[17:12]; end
                    9'b00000001?: begin sh_c = 4'd1; idx_c = acc[16:11]; end
                    9'b000000001: begin sh_c = 4'd0; idx_c = acc[15:10]; end
                    default:      begin sh_c = 4'd0; idx_c = 6'd0;       end
                endcase
            end

            reg  [3:0]  sh_r;
            wire [15:0] seed_hi_c;
            reg  [15:0] seed_hi_r;
            // Retimed seed lookup: index 64x16 LUT-ROM in R_IDLE and register seed_hi_r
            // alongside sh_r, breaking ROM+barrel-shifter critical path with 0 extra cycles.
            softmax_recip_seed_rom u_seed_rom (.idx(idx_c), .seed_hi(seed_hi_c));

            always @(posedge clk) begin
                if ((st == R_IDLE) & start) begin
                    sh_r      <= sh_c;
                    seed_hi_r <= seed_hi_c;
                end
            end
            // Pure shift with zero decrementer: ({seed_hi_r, 8'hFF} >> sh_r) == (seed >> sh_r) - 1
            assign rm0 = {seed_hi_r, 8'hFF} >> sh_r;
        end else begin : g_lod_legacy
            // Legacy LOD: k = ceil(log2(s_q)) - 16, seed rm0 = 2^(24-k) - 1
            wire      lo16 = |acc[15:0];
            reg [3:0] k;
            always @* begin
                casez (acc[24:16])
                    9'b1????????: k = 4'd8 + {3'd0, (|acc[23:16]) | lo16};
                    9'b01???????: k = 4'd7 + {3'd0, (|acc[22:16]) | lo16};
                    9'b001??????: k = 4'd6 + {3'd0, (|acc[21:16]) | lo16};
                    9'b0001?????: k = 4'd5 + {3'd0, (|acc[20:16]) | lo16};
                    9'b00001????: k = 4'd4 + {3'd0, (|acc[19:16]) | lo16};
                    9'b000001???: k = 4'd3 + {3'd0, (|acc[18:16]) | lo16};
                    9'b0000001??: k = 4'd2 + {3'd0, (|acc[17:16]) | lo16};
                    9'b00000001?: k = 4'd1 + {3'd0, acc[16] | lo16};
                    9'b000000001: k = 4'd0 + {3'd0, lo16};
                    default:      k = 4'd0;
                endcase
            end

            reg [3:0] k_r;
            always @(posedge clk) begin
                if ((st == R_IDLE) & start) k_r <= k;
            end
            assign rm0 = 24'hFFFFFF >> k_r;
        end
    endgenerate

    wire wait_done = (wcnt == LM);

    assign done = (st == R_DONE);

    always @(posedge clk) begin
        if (!rst_n) begin
            st <= R_IDLE;
        end else begin
            case (st)
                R_IDLE:  if (start) st <= R_LOD;
                R_LOD:   st <= (it_cnt == 3'd0) ? R_DONE : R_M1;
                R_M1:    if (wait_done) st <= R_M2;
                R_M2:    if (wait_done) st <= (it_cnt == 3'd1) ? R_DONE : R_M1;
                R_DONE:  st <= R_IDLE;
                default: st <= R_IDLE;
            endcase
        end
    end

    always @(posedge clk) begin
        case (st)
            R_IDLE: begin
                if (start) begin
                    s_q    <= acc_p;
                    it_cnt <= iters;
                    prot   <= guard;
                end
            end
            R_LOD: begin
                rm    <= rm0;
                mul_b <= s_q;
                wcnt  <= 3'd0;
            end
            R_M1: begin
                if (wait_done) begin
                    mul_b <= 25'h1000000 - mul_p[40:16];     // delta = 2^24 - sr
                    wcnt  <= 3'd0;
                end else begin
                    wcnt  <= wcnt + 3'd1;
                end
            end
            R_M2: begin
                if (wait_done) begin
                    rm     <= rm + mul_p[47:24];             // r + (r*delta >> 24)
                    mul_b  <= s_q;
                    it_cnt <= it_cnt - 3'd1;
                    wcnt   <= 3'd0;
                end else begin
                    wcnt   <= wcnt + 3'd1;
                end
            end
            default: ;
        endcase
    end
endmodule
