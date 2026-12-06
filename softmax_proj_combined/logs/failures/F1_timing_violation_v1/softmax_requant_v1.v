// ============================================================================
// softmax_requant.v -- requantization of e_q * r (Q0.40) to Q0.8
//
// Bit-exact with golden_model.softmax_fixed():
//   out = clip((e_q * r + 2^31) >> 32, 0, 255)      round-half-up + saturation
// The product comes from the shared multiplier; only the rounding increment
// and the saturation are done here.  sat pulses for every saturated element
// (err_sat coverage).
// ============================================================================
module softmax_requant (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        vld_i,
    input  wire        last_i,
    input  wire [49:0] p,        // e_q * r
    output reg         vld_o,
    output reg         last_o,
    output reg  [7:0]  q,        // Q0.8
    output reg         sat       // this element was saturated (256 -> 255)
);
    wire [19:0] rnd = {1'b0, p[49:31]} + 20'd1;     // (p + 2^31) >> 31
    wire [18:0] o   = rnd[19:1];                    // (p + 2^31) >> 32
    wire        ovf = |o[18:8];                     // > 255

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
        if (vld_i) q <= ovf ? 8'hFF : o[7:0];
    end
endmodule
