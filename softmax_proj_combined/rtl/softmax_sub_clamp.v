// ============================================================================
// softmax_sub_clamp.v -- safe-softmax subtraction and domain clamp
//
//   d    = x_max - x                (0..255, INT8 difference, S = 1/8)
//   q_x  = -(d << 5)                (Q8.8, golden: q_in*256/8 - max)
//   n    = -q_x = d << 5            (magnitude, 0..8160)
//   zero = (x - x_max < -16)  <=>  d > 128  <=>  n > 4096
//          -> exp is forced to 0 downstream (golden gives 0 there as well).
//   u    = q_x - lo_q = q_x + 4096   (PLA operand, 0..4096)
//   Both differences are formed in parallel so that neither exp route needs a
//   second carry chain:  with s = x - x_max (9-bit two's complement, <= 0)
//       in domain  <=>  -128 <= s <= 0  <=>  ~s[8] | s[7]
//       u >> 5 = 128 + s = {~s[7], s[6:0]}
//   n and u are only meaningful when zero = 0; the exp units do not clock
//   out-of-domain operands into their datapath registers.
// ============================================================================
module softmax_sub_clamp (
    input  wire              clk,
    input  wire              rst_n,
    input  wire              vld_i,
    input  wire              last_i,
    input  wire              zero_i,   // external force-zero (attention mask, EN_MASK=1); 0 when unmasked
    input  wire signed [7:0] x,
    input  wire signed [7:0] x_max,
    output reg               vld_o,
    output reg               last_o,
    output reg  [12:0]       n,       // -q_x, Q8.8 (valid when zero = 0)       -> i-exp
    output reg  [12:0]       u,       // q_x + 4096, Q8.8 (valid when zero = 0) -> PLA
    output reg               zero     // out of PLA domain -> exp = 0
);
    wire [8:0] d = {x_max[7], x_max} - {x[7], x};   // x_max - x >= 0
    wire [8:0] s = {x[7], x} - {x_max[7], x_max};   // x - x_max <= 0

    always @(posedge clk) begin
        if (!rst_n) begin
            vld_o  <= 1'b0;
            last_o <= 1'b0;
        end else begin
            vld_o  <= vld_i;
            last_o <= vld_i & last_i;
        end
    end

    always @(posedge clk) begin
        if (vld_i) begin
            n    <= {d[7:0], 5'd0};
            u    <= {~s[7], s[6:0], 5'd0};
            zero <= (s[8] & ~s[7]) | zero_i;
        end
    end
endmodule
