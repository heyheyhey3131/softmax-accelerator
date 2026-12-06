// ============================================================================
// softmax_max.v -- max reduction ("max_tree" of the spec, degenerated)
//
// The logits arrive serially (one INT8 per AXI4-Stream beat), so the log2(N)
// comparator tree of the spec degenerates into ONE signed comparator that is
// folded over time: the running max is updated while the element is written
// to in_buf.  When the last beat of LOAD is accepted the max is already valid,
// i.e. the reduction costs 0 extra cycles and 1 comparator instead of N-1.
// (see report section 3 for the area comparison against a real tree)
// ============================================================================
module softmax_max (
    input  wire              clk,
    input  wire              en,       // an element is accepted this cycle
    input  wire              first,    // it is the first element of the frame
    input  wire signed [7:0] din,
    output reg  signed [7:0] max_q
);
    always @(posedge clk) begin
        if (en && (first || (din > max_q)))
            max_q <= din;
    end
endmodule
