// ============================================================================
// softmax_recip.v -- reciprocal of the exp sum: LOD seed + Newton-Raphson
//
// Bit-exact with golden_model.recip_int():
//   s_q = max(acc, 65536)                        (Q0.16, div-by-zero guard)
//   k   = bit_length(s_q - 1) - 16   (0..8)      (leading-one detector)
//   r   = 2^24 >> k                              (seed, s*r in (0.5, 1])
//   repeat iters times:
//       sr = (s_q * r) >> 16                     (Q0.24)
//       r  = (r * (2*2^24 - sr)) >> 24
// The second product is rewritten with delta = 2^24 - sr (0 <= delta < 2^23):
//       r  = r + ((r * delta) >> 24)             (identical, r*2^24 is exact)
// Both products run on the shared multiplier (softmax_mul25), which takes
// rm = r - 1 (24 bits) as its first operand; 2 x (LM+1) cycles per iteration.
// The LOD works on the sum directly: with p = index of its leading one,
//   k = p - 16 + (s_q != 2^p), so no decrementer is needed.  k is registered
//   together with s_q; the seed is formed one cycle later.
// ============================================================================
module softmax_recip #(
    parameter LM = 4,                // latency of the shared multiplier
    parameter SEED_LUT = 0           // 1: 64-entry normalized-mantissa seed ROM (P1-4), NR iters 1~2
) (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        start,        // 1-cycle pulse
    input  wire [24:0] acc,          // sum of e_q, Q0.16
    input  wire [2:0]  iters,        // number of NR iterations
    output wire        done,         // 1-cycle pulse; rm is valid from this cycle on
    (* keep = "true" *)              // keep rm in fabric (not absorbed as a DSP input register)
    output reg  [23:0] rm,           // r - 1,  r = Q0.24 reciprocal (2^15 < r <= 2^24)
    output reg         prot,         // guard taken: acc < 65536 (never in safe softmax)
    output reg  [24:0] mul_b,        // operand b of the shared multiplier
    input  wire [49:0] mul_p         // (rm + 1) * mul_b from the shared multiplier
);
    localparam [2:0] R_IDLE = 3'd0, R_LOD = 3'd1, R_M1 = 3'd2, R_M2 = 3'd3, R_DONE = 3'd4;

    reg [2:0]  st;
    reg [2:0]  it_cnt;
    reg [2:0]  wcnt;
    // P1-1: keep the guard mux in fabric logic instead of mapping it onto the
    // dedicated synchronous-reset pin (R) of 16+ FDREs.  The guard = (acc[24:16]==0)
    // net was the worst internal path (acc_reg -> guard LUTs -> s_q_reg[*]/R,
    // Setup_fdre_C_R = -0.429 ns).  direct_reset="no" is a pure mapping change:
    // s_q still loads max(acc,65536) on start, bit-exact and cycle-identical.
    (* direct_reset = "no" *)
    reg [24:0] s_q;
    reg [3:0]  k_r;
    reg [5:0]  idx_r;                  // SEED_LUT mantissa index (registered with s_q)

    wire [24:0] r = {1'b0, rm} + 25'd1;          // observation only (testbench)

    // P1-1: guard fans out to 16+ s_q reset pins + prot + LOD; cap the fanout so the
    // driver is replicated and placed near its loads (the path was ~70% route).
    (* max_fanout = 12 *)
    wire        guard = (acc[24:16] == 9'd0);
    wire [24:0] acc_p = guard ? 25'd65536 : acc;

    // ---- leading-one detector: k = ceil(log2(s_q)) - 16.  The SEED_LUT mantissa
    // index is computed in the SAME casez (parallel with k, no extra barrel shift):
    // for a leading one at p, idx = acc[p-1:p-6] when acc != 2^p, else 63 (m == 1).
    // This keeps the acc->idx_r path at the LOD depth instead of LOD + barrel.
    wire       lo16 = |acc[15:0];
    reg  [3:0] k;
    reg  [5:0] idx_c;
    always @* begin
        casez (acc[24:16])
            9'b1????????: begin k = 4'd8 + {3'd0, (|acc[23:16]) | lo16}; idx_c = acc[23:18] | {6{~((|acc[23:16]) | lo16)}}; end
            9'b01???????: begin k = 4'd7 + {3'd0, (|acc[22:16]) | lo16}; idx_c = acc[22:17] | {6{~((|acc[22:16]) | lo16)}}; end
            9'b001??????: begin k = 4'd6 + {3'd0, (|acc[21:16]) | lo16}; idx_c = acc[21:16] | {6{~((|acc[21:16]) | lo16)}}; end
            9'b0001?????: begin k = 4'd5 + {3'd0, (|acc[20:16]) | lo16}; idx_c = acc[20:15] | {6{~((|acc[20:16]) | lo16)}}; end
            9'b00001????: begin k = 4'd4 + {3'd0, (|acc[19:16]) | lo16}; idx_c = acc[19:14] | {6{~((|acc[19:16]) | lo16)}}; end
            9'b000001???: begin k = 4'd3 + {3'd0, (|acc[18:16]) | lo16}; idx_c = acc[18:13] | {6{~((|acc[18:16]) | lo16)}}; end
            9'b0000001??: begin k = 4'd2 + {3'd0, (|acc[17:16]) | lo16}; idx_c = acc[17:12] | {6{~((|acc[17:16]) | lo16)}}; end
            9'b00000001?: begin k = 4'd1 + {3'd0, acc[16] | lo16};       idx_c = acc[16:11] | {6{~(acc[16] | lo16)}}; end
            9'b000000001: begin k = 4'd0 + {3'd0, lo16};                idx_c = acc[15:10] | {6{~lo16}}; end
            default:      begin k = 4'd0;                               idx_c = 6'd63; end   // guard: s_q = 65536
        endcase
    end
    wire [23:0] rm0_lod = 24'hFFFFFF >> k_r;

    // ---- SEED_LUT (P1-4): normalized-mantissa seed, NR iters 1~2 instead of 4.
    // ROM stores seed-1 (seed rounded to a multiple of 512, k<=9), so
    //   rm0 = (seed-1) >> k_r = (seed>>k_r) - 1 = r0 - 1  (pure shift, no decrementer).
    wire [24:0] seed_w;
    generate
        if (SEED_LUT != 0) begin : g_seed
            softmax_seed_rom u_seed (.idx(idx_r), .seed(seed_w));
        end else begin : g_noseed
            assign seed_w = 25'd0;
        end
    endgenerate
    wire [24:0] seed_shift = seed_w >> k_r;          // < 2^24 for all k in 0..9
    wire [23:0] rm0 = (SEED_LUT != 0) ? seed_shift[23:0] : rm0_lod;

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
                    k_r    <= k;
                    idx_r  <= idx_c;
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
