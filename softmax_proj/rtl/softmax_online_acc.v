// ============================================================================
// softmax_online_acc.v -- online (single pass) normaliser for the base-2 softmax
//                         (bonus feature, cfg_mode = 3, EN_ONLINE = 1)
//
// Bit-exact with model/golden_ext.py: online_trace().
//   x = q/8,  hi = q >> 3 (integer part),  lo = q & 7 (fraction, 1/8 steps)
//   2^(x - m) = T20[lo] >> (m - hi)        T20[lo] = round(2^(lo/8) * 2^20)
// While the logits are being loaded the unit keeps
//   m = running max of hi          (taken from softmax_max: max_q[7:3])
//   S = sum of 2^(x_i - m)         (Q.20, 4 guard bits)
// and whenever a larger integer maximum arrives the old sum is renormalised
// by a plain right shift:  S = (S >> (hi - m_old)) + T20[lo].
// So max and sum are available right after LOAD and the separate EXP pass of
// the two-pass softmax is not needed (2N + c instead of 3N + c cycles).
//
// Pipeline: A  shift amounts from din and the running max (before update)
//           B  term t = T20[lo] >> k ; pre-decode zero (ds>=29 -> S>>ds == 0)
//           C  S = (clr|zero ? 0 : S >> ds) + t        (one shift + add per element)
//              P1-2: ds>=29 is pre-decoded to a clear flag in stage B, removing the
//              29..31 don't-cares from the stage-C barrel shifter.  A split low/high
//              adder (21-bit carry + parallel high increment + mux) was implemented
//              and measured to be WORSE on this device: the final carry-select mux
//              adds more route delay than the shortened carry chain saves, so the
//              single 29-bit shift+add is kept.  Bit-exact and cycle-identical to
//              golden_ext.online_trace().
// ============================================================================
module softmax_online_acc (
    input  wire              clk,
    input  wire              rst_n,
    input  wire              en,       // element accepted this cycle
    input  wire              first,    // it is the first element of the frame
    input  wire signed [7:0] din,
    input  wire signed [7:0] max_q,    // running max of the previous elements
    output wire              busy,     // elements still in stages A/B
    output reg  [28:0]       s20       // running sum, Q.20 (< 2^29 for N <= 256)
);
    // ------------------------------------------------------------ stage A
    wire signed [4:0] hi    = din[7:3];
    wire signed [4:0] m_old = max_q[7:3];
    wire              gt    = first | (hi > m_old);
    wire [5:0]        up    = {hi[4], hi} - {m_old[4], m_old};     // hi - m_old  (> 0 when gt)
    wire [5:0]        dn    = {m_old[4], m_old} - {hi[4], hi};     // m_old - hi  (>= 0 otherwise)

    reg        v_a, clr_a;
    reg [4:0]  ds_a;                   // renormalisation shift of the old sum
    reg [4:0]  k_a;                    // shift of the new term
    reg [2:0]  lo_a;

    // ------------------------------------------------------------ stage B
    wire [20:0] t20;
    softmax_exp2_lut u_lut (.lo(lo_a), .t20(t20));

    reg        v_b, clr_b, zero_b;
    reg [4:0]  ds_b;
    reg [20:0] t_b;

    assign busy = v_a | v_b;

    always @(posedge clk) begin
        if (!rst_n) begin
            v_a <= 1'b0;
            v_b <= 1'b0;
        end else begin
            v_a <= en;
            v_b <= v_a;
        end
    end

    always @(posedge clk) begin
        if (en) begin
            clr_a <= first;
            ds_a  <= (gt & ~first) ? up[4:0] : 5'd0;
            k_a   <= gt ? 5'd0 : dn[4:0];
            lo_a  <= din[2:0];
        end
        if (v_a) begin
            clr_b   <= clr_a;
            ds_b    <= ds_a;
            t_b     <= t20 >> k_a;
            // P1-2: pre-decode ds>=29 in stage B.  S < 2^29, so S>>ds == 0 there;
            // folding it into the clear flag removes the 29..31 don't-cares from the
            // stage-C barrel shifter without adding any serial logic to the feedback
            // path (a split low/high adder was measured to be worse: the final carry
            // mux adds more route delay than the shortened carry chain saves).
            zero_b  <= (ds_a >= 5'd29);
        end
        if (v_b) begin
            s20 <= ((clr_b | zero_b) ? 29'd0 : (s20 >> ds_b)) + {8'd0, t_b};
        end
    end
endmodule

// ----------------------------------------------------------------------------
// T20[lo] = round(2^(lo/8) * 2^20), the only table of the base-2 route (8 x 21 bit)
// ----------------------------------------------------------------------------
module softmax_exp2_lut (
    input  wire [2:0]  lo,
    output reg  [20:0] t20
);
    always @* begin
        case (lo)
            3'd0:    t20 = 21'd1048576;
            3'd1:    t20 = 21'd1143480;
            3'd2:    t20 = 21'd1246974;
            3'd3:    t20 = 21'd1359835;
            3'd4:    t20 = 21'd1482910;
            3'd5:    t20 = 21'd1617125;
            3'd6:    t20 = 21'd1763488;
            default: t20 = 21'd1923097;
        endcase
    end
endmodule
