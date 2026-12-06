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
// Both products use the shared multiplier (operand a = r, operand b = mul_b),
// i.e. 2 multiplications of LM+1 cycles per iteration.
// ============================================================================
module softmax_recip #(
    parameter LM = 4                 // latency of the shared multiplier
) (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        start,        // 1-cycle pulse
    input  wire [24:0] acc,          // sum of e_q, Q0.16
    input  wire [2:0]  iters,        // number of NR iterations
    output wire        done,         // 1-cycle pulse; r is valid from this cycle on
    output reg  [24:0] r,            // Q0.24, 65536 .. 2^24
    output reg         prot,         // guard taken: acc < 65536 (never in safe softmax)
    output reg  [24:0] mul_b,        // operand b of the shared multiplier
    input  wire [49:0] mul_p         // a * b from the shared multiplier
);
    localparam [2:0] R_IDLE = 3'd0, R_LOD = 3'd1, R_M1 = 3'd2, R_M2 = 3'd3, R_DONE = 3'd4;

    reg [2:0]  st;
    reg [2:0]  it_cnt;
    reg [2:0]  wcnt;
    reg [24:0] s_q;
    reg [24:0] am1;                  // s_q - 1

    wire        guard = (acc[24:16] == 9'd0);
    wire [24:0] acc_p = guard ? 25'd65536 : acc;

    // leading-one detector on (s_q - 1)[23:16]  ->  one-hot seed 2^(24-k)
    reg [24:0] r0;
    always @* begin
        casez (am1[23:16])
            8'b1???????: r0 = 25'h0010000;   // k = 8
            8'b01??????: r0 = 25'h0020000;   // k = 7
            8'b001?????: r0 = 25'h0040000;   // k = 6
            8'b0001????: r0 = 25'h0080000;   // k = 5
            8'b00001???: r0 = 25'h0100000;   // k = 4
            8'b000001??: r0 = 25'h0200000;   // k = 3
            8'b0000001?: r0 = 25'h0400000;   // k = 2
            8'b00000001: r0 = 25'h0800000;   // k = 1
            default:     r0 = 25'h1000000;   // k = 0
        endcase
    end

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
                    am1    <= acc_p - 25'd1;
                    it_cnt <= iters;
                    prot   <= guard;
                end
            end
            R_LOD: begin
                r     <= r0;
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
                    r      <= r + {1'b0, mul_p[47:24]};      // r + (r*delta >> 24)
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
