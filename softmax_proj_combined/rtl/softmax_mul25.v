// ============================================================================
// softmax_mul25.v -- shared pipelined multiplier, latency 4, two DSP48E1
//
//     p = (am1 + 1) * b + rnd * 2^31        am1: 24 bit, b: 25 bit unsigned
//
// One multiplier serves the three products of the design; all of them have the
// reciprocal r (Q0.24, 2^16 <= r <= 2^24) as one operand:
//     RECIP : r * s_q, r * delta     (Newton-Raphson, rnd = 0)
//     OUT   : r * e_q + 2^31         (requant with round-half-up, rnd = 1)
// r needs 25 bits only because of the single value 2^24, which does not fit
// the 24-bit unsigned A port of a DSP48E1.  The design therefore keeps
// am1 = r - 1 (24 bits) and uses  r*b = am1*b + b : the "+ b" term and the
// rounding constant share the C port ({rnd, 6'b0, b}, no overlap), so the
// whole operation needs no fabric adder:
//     DSP1 : p_lo = am1 * b[16:0] + {rnd, 6'b0, b}
//     DSP2 : p_hi = am1 * b[24:17] + (p_lo >> 17)
//     p    = {p_hi, p_lo[16:0]}
//   stage 1: operand regs | 2: M regs | 3: P reg of DSP1, M reg of DSP2 | 4: P reg of DSP2
// ============================================================================
module softmax_mul25 (
    input  wire        clk,
    input  wire [23:0] am1,      // a - 1
    input  wire [24:0] b,
    input  wire        rnd,      // add 2^31
    output wire [49:0] p         // (am1+1)*b + rnd*2^31, 4 cycles after the operands
);
    reg [23:0] a1, a2;
    reg [24:0] b1;
    reg [7:0]  bh2;
    reg [31:0] c1, c2;
    reg [40:0] m_lo;
    reg [41:0] p_lo;
    reg [31:0] m_hi;
    reg [32:0] p_hi;
    reg [16:0] p_lo_d;

    always @(posedge clk) begin
        // stage 1
        a1     <= am1;
        b1     <= b;
        c1     <= {rnd, 6'd0, b};
        // stage 2
        m_lo   <= a1 * b1[16:0];
        a2     <= a1;
        bh2    <= b1[24:17];
        c2     <= c1;
        // stage 3
        p_lo   <= m_lo + c2;
        m_hi   <= a2 * bh2;
        // stage 4
        p_hi   <= m_hi + p_lo[41:17];
        p_lo_d <= p_lo[16:0];
    end

    assign p = {p_hi, p_lo_d};
endmodule
