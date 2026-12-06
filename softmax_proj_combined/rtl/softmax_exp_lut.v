// ============================================================================
// softmax_exp_lut.v -- Direct 95-entry LUT for e^(-(x_max - x)/8), 0 DSP, 2 cycles
//
// Because INT8 logits use S = 1/8, d = x_max - x is an 8-bit unsigned integer
// in 0..255, and round(65536 * exp(-d/8)) == 0 for all d >= 95.
// This module replaces sub_clamp + PLA (6 cycles, 240x32 ROM, 1 DSP48E1) with:
//   Stage 1: d = x_max - x, zero = (d >= 95), operand-isolated address reg
//   Stage 2: 95-entry LUT ROM lookup + zero mux
// Bit-exact with golden_model.exp_pla_int(h=0.125) over all d in 0..255.
// ============================================================================
module softmax_exp_lut (
    input  wire              clk,
    input  wire              rst_n,
    input  wire              vld_i,
    input  wire              last_i,
    input  wire              zero_i,   // external force-zero (attention mask, EN_MASK=1); 0 when unmasked
    input  wire signed [7:0] x,
    input  wire signed [7:0] x_max,
    output reg               vld_o,
    output reg               last_o,
    output reg  [16:0]       e_q       // Q0.16, 0..65536
);
    // Stage 1: unsigned difference d = x_max - x (0..255) and range/mask check
    wire [8:0] d9      = {x_max[7], x_max} - {x[7], x};
    wire [7:0] d8      = d9[7:0];
    wire       is_zero = (d8 >= 8'd95) | zero_i;

    reg        v1, l1, zero1;
    reg  [6:0] d1;

    // Stage 2: 95-entry direct LUT ROM
    wire [16:0] rom_e;
    softmax_exp_lut_rom u_rom (.d(d1), .e_q(rom_e));

    always @(posedge clk) begin
        if (!rst_n) begin
            v1     <= 1'b0;
            l1     <= 1'b0;
            vld_o  <= 1'b0;
            last_o <= 1'b0;
        end else begin
            v1     <= vld_i;
            l1     <= vld_i & last_i;
            vld_o  <= v1;
            last_o <= l1;
        end
    end

    always @(posedge clk) begin
        if (vld_i) begin
            zero1 <= is_zero;
            if (!is_zero) d1 <= d8[6:0];
        end
        if (v1) begin
            e_q <= zero1 ? 17'd0 : rom_e;
        end
    end
endmodule
