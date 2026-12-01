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
    parameter LM = 4                 // latency of the shared multiplier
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
    reg [24:0] s_q;
    reg [3:0]  k_r;

    wire [24:0] r = {1'b0, rm} + 25'd1;          // observation only (testbench)

    wire        guard = (acc[24:16] == 9'd0);
    wire [24:0] acc_p = guard ? 25'd65536 : acc;

    // ---- leading-one detector: k = ceil(log2(s_q)) - 16, seed rm0 = 2^(24-k) - 1
    wire       lo16 = |acc[15:0];
    reg  [3:0] k;
    always @* begin
        casez (acc[24:16])
            9'b1????????: k = 4'd8 + {3'd0, (|acc[23:16]) | lo16};  // 2^24 .. 2^25-1 (online route)
            9'b01???????: k = 4'd7 + {3'd0, (|acc[22:16]) | lo16};
            9'b001??????: k = 4'd6 + {3'd0, (|acc[21:16]) | lo16};
            9'b0001?????: k = 4'd5 + {3'd0, (|acc[20:16]) | lo16};
            9'b00001????: k = 4'd4 + {3'd0, (|acc[19:16]) | lo16};
            9'b000001???: k = 4'd3 + {3'd0, (|acc[18:16]) | lo16};
            9'b0000001??: k = 4'd2 + {3'd0, (|acc[17:16]) | lo16};
            9'b00000001?: k = 4'd1 + {3'd0, acc[16] | lo16};
            9'b000000001: k = 4'd0 + {3'd0, lo16};
            default:      k = 4'd0;                                  // guard: s_q = 65536
        endcase
    end
    wire [23:0] rm0 = 24'hFFFFFF >> k_r;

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
