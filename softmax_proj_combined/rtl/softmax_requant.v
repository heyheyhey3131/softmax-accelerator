// ============================================================================
// softmax_requant.v -- requantization of e_q * r (Q0.40) to Q0.8
//
// Bit-exact with golden_model.softmax_fixed():
//   out = clip((e_q * r + 2^31) >> 32, 0, 255)      round-half-up + saturation
// The rounding constant 2^31 is already added inside the shared multiplier
// (C port of the DSP), so this stage only saturates:  p = e_q*r + 2^31,
//   out = (p >> 32 > 255) ? 255 : p[39:32].
// sat pulses for every saturated element (err_sat / coverage).
// ============================================================================
module softmax_requant (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        vld_i,
    input  wire        last_i,
    input  wire [49:0] p,        // e_q * r + 2^31
    output reg         vld_o,
    output reg         last_o,
    output reg  [7:0]  q,        // Q0.8
    output reg         sat       // this element was saturated (256 -> 255)
);
    wire ovf = |p[49:40];        // p >> 32 >= 256

    always @(posedge clk) begin
        if (!rst_n) begin
            vld_o  <= 1'b0;
            last_o <= 1'b0;
            sat    <= 1'b0;
        end else begin
            vld_o  <= vld_i;
            last_o <= vld_i & last_i;
            sat    <= vld_i & ovf;
        end
    end

    always @(posedge clk) begin
        if (vld_i) q <= ovf ? 8'hFF : p[39:32];
    end
endmodule
