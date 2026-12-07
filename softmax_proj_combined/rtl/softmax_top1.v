// ============================================================================
// softmax_top1.v -- strict top-1 preserving tie-break after softmax_requant
//                   (optional build, EN_TOP1 = 1)
//
// Bit-exact with model/golden_top1.py: top1_fix().
// Q0.8 round-half-up can collapse a near-tie row to one code, e.g. N = 256,
// x = [-1, 0, -1 x 254] -> all outputs 1, so the first-index argmax moves from
// 1 to 0.  This stage keeps round-half-up for every element and only breaks
// such ties, so that the first-index argmax of the output is always the first
// maximum of the input (index m_idx).
//
// softmax_top issues element m_idx once more as a pilot before element 0.
// The pilot gives k = q_m and v_m - k (v_m = e_q[m]*r / 2^32) ahead of time:
//   U mode (k != 255 and (k == 0 or 2^-T_LOG2 <= v_m - k < 1/2)):
//       i < m : out = min(q, k),    coll |= (q >= k)
//       i = m : out = k + coll                      (raise the maximum by 1)
//       i > m : out = min(q, out_m)
//   L mode (otherwise):
//       i < m : out = min(q, k - 1)                 (lower the colliding codes)
//       i = m : out = k
//       i > m : out = min(q, k)
// en = 0 (all-masked row): outputs pass through unchanged.
// Hence out_m > out_i for i < m and out_m >= out_i for i > m for any input.
// Tokens: the first rq token after start is the pilot (dropped), then the
// elements 0 .. N-1 in order.  Latency: one cycle after softmax_requant.
// ============================================================================
module softmax_top1 #(
    parameter T_LOG2 = 6             // raise only if v_m - k >= 2^-T_LOG2
) (
    input  wire              clk,
    input  wire              rst_n,
    input  wire              start,   // OUT pass begins: the next token is the pilot
    input  wire              en,      // row has an unmasked element (static during OUT)
    input  wire [7:0]        m_idx,   // index of the first maximum (static during OUT)
    input  wire              vld_i,   // a product enters softmax_requant this cycle
    input  wire [T_LOG2-1:0] p_frac,  // bits [31 : 32-T_LOG2] of that product
    input  wire              rq_vld,  // softmax_requant outputs (one cycle after vld_i)
    input  wire              rq_last,
    input  wire [7:0]        rq_q,
    output wire              pilot,   // the token at rq_* is the pilot
    output reg               vld_o,
    output reg               last_o,
    output reg  [7:0]        q_o
);
    reg              first;           // the next rq token is the pilot
    reg [T_LOG2-1:0] frac_q;          // p_frac aligned with rq_q
    reg              byp, u_mode, coll, seen_m;
    reg [7:0]        k, kp1, cap, cnt;

    assign pilot = rq_vld & first;

    wire       raise_ok = frac_q[T_LOG2-1] & (|frac_q[T_LOG2-2:0]);
    wire       u_c      = en & (rq_q != 8'hFF) & (raise_ok | (rq_q == 8'd0));
    wire [7:0] top      = (u_mode & coll) ? kp1 : k;

    always @(posedge clk) begin
        if (!rst_n) begin
            first  <= 1'b0;
            vld_o  <= 1'b0;
            last_o <= 1'b0;
        end else begin
            if (start)       first <= 1'b1;
            else if (rq_vld) first <= 1'b0;
            vld_o  <= rq_vld & ~first;
            last_o <= rq_vld & ~first & rq_last;
        end
    end

    always @(posedge clk) begin
        if (vld_i) frac_q <= p_frac;
        if (rq_vld) begin
            if (first) begin
                byp    <= ~en;
                u_mode <= u_c;
                k      <= rq_q;
                kp1    <= rq_q + 8'd1;
                cap    <= u_c ? rq_q : (rq_q - 8'd1);
                coll   <= 1'b0;
                seen_m <= 1'b0;
                cnt    <= 8'd0;
            end else begin
                cnt <= cnt + 8'd1;
                if (byp) begin
                    q_o <= rq_q;
                end else if (cnt == m_idx) begin
                    q_o    <= top;
                    cap    <= top;
                    seen_m <= 1'b1;
                end else begin
                    q_o <= (rq_q > cap) ? cap : rq_q;
                    if (~seen_m & (rq_q >= k)) coll <= 1'b1;
                end
            end
        end
    end
endmodule
