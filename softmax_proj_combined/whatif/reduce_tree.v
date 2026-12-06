// ============================================================================
// reduce_tree.v -- WHAT-IF experiment, NOT part of the accelerator
//
// Literal reading of the spec's "max_tree / sum_tree": a register-based input
// buffer (N x W flip-flops, written serially) feeding a log2(N)-level binary
// reduction tree with a pipeline register after every level.
//   OP = 0 : signed max        (max_tree,  W = 8)
//   OP = 1 : unsigned sum      (sum_tree,  W = 17, output W + log2(N) bits)
// It is synthesized stand-alone (scripts/whatif_tree.py) only to quantify what
// the tree would cost compared with the streaming reduction that is actually
// used (softmax_max: 1 comparator; acc: 1 adder).
// ============================================================================
module reduce_tree #(
    parameter N  = 256,
    parameter W  = 8,
    parameter OP = 0
) (
    input  wire                          clk,
    input  wire                          we,
    input  wire [$clog2(N)-1:0]          waddr,
    input  wire [W-1:0]                  wdata,
    output wire [W+(OP ? $clog2(N) : 0)-1:0] result
);
    localparam L = $clog2(N);

    reg [W-1:0] buf_q [0:N-1];
    always @(posedge clk) if (we) buf_q[waddr] <= wdata;

    genvar l, i;
    generate
        for (l = 0; l < L; l = l + 1) begin : lvl
            localparam CNT = N >> (l + 1);
            localparam WI  = W + (OP ? l : 0);
            localparam WO  = W + (OP ? l + 1 : 0);
            wire [WI-1:0] din [0:2*CNT-1];
            reg  [WO-1:0] r   [0:CNT-1];
            for (i = 0; i < 2 * CNT; i = i + 1) begin : g_in
                if (l == 0) begin : g_first
                    assign din[i] = buf_q[i];
                end else begin : g_next
                    assign din[i] = lvl[l-1].r[i];
                end
            end
            for (i = 0; i < CNT; i = i + 1) begin : g_node
                always @(posedge clk) begin
                    if (OP) r[i] <= din[2*i] + din[2*i+1];
                    else    r[i] <= ($signed(din[2*i]) > $signed(din[2*i+1])) ? din[2*i] : din[2*i+1];
                end
            end
        end
    endgenerate

    assign result = lvl[L-1].r[0];
endmodule
