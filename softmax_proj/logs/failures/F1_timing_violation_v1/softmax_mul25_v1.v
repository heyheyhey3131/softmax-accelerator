// ============================================================================
// softmax_mul25.v -- shared unsigned 25 x 25 pipelined multiplier, latency 4
//
// One multiplier serves three products that all have r (Q0.24) as operand a:
//     RECIP : s_q * r        (NR step 1)
//             delta * r      (NR step 2)
//     OUT   : e_q * r        (requant)
// r[24] is only set for r == 2^24, so the core multiply is 24u x 25u
// (two DSP48E1) and the a[24] term is added as a correction in the last stage.
//
//   stage 1 : operand registers
//   stage 2 : m2 = a[23:0] * b
//   stage 3 : m3 = m2                     (pipeline register for the DSP)
//   stage 4 : p  = m3 + (a[24] ? b<<24 : 0)
// ============================================================================
(* use_dsp = "yes" *)
module softmax_mul25 (
    input  wire        clk,
    input  wire [24:0] a,
    input  wire [24:0] b,
    output reg  [49:0] p        // a * b, 4 cycles after a, b
);
    reg [23:0] a1;
    reg        a1_msb;
    reg [24:0] b1;
    reg [48:0] m2, m3;
    reg [24:0] c2, c3;

    always @(posedge clk) begin
        a1     <= a[23:0];
        a1_msb <= a[24];
        b1     <= b;
        m2     <= a1 * b1;
        c2     <= a1_msb ? b1 : 25'd0;
        m3     <= m2;
        c3     <= c2;
        p      <= {1'b0, m3} + {c3, 24'd0};
    end
endmodule
