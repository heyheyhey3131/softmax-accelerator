// ============================================================================
// softmax_sub_clamp.v -- safe-softmax subtraction and domain clamp
//
//   d    = x_max - x                (0..255, INT8 difference, S = 1/8)
//   q_x  = -(d << 5)                (Q8.8, golden: q_in*256/8 - max)
//   n    = -q_x = d << 5            (magnitude, 0..8160)
//   zero = (x - x_max < -16)  <=>  d > 128  <=>  n > 4096
//          -> exp is forced to 0 downstream (golden gives 0 there as well)
//   n is clamped to 4096 (x = -16) so that the exp datapaths only ever see
//   in-domain operands.
// ============================================================================
module softmax_sub_clamp (
    input  wire              clk,
    input  wire              rst_n,
    input  wire              vld_i,
    input  wire              last_i,
    input  wire signed [7:0] x,
    input  wire signed [7:0] x_max,
    output reg               vld_o,
    output reg               last_o,
    output reg  [12:0]       n,       // -q_x, Q8.8, 0..4096
    output reg               zero     // out of PLA domain -> exp = 0
);
    wire [8:0] d      = {x_max[7], x_max} - {x[7], x};   // >= 0 since x <= x_max
    wire       d_over = (d[7:0] > 8'd128);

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
            n    <= d_over ? 13'd4096 : {d[7:0], 5'd0};
            zero <= d_over;
        end
    end
endmodule
