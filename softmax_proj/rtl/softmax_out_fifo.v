// ============================================================================
// softmax_out_fifo.v -- output FIFO with registered AXI4-Stream master side
//
// The OUT pipeline is free-running (no clock-enable stall).  Back-pressure is
// handled by credits in softmax_top: an element is only issued into the
// pipeline while (elements in flight + elements stored) < 2^AW, hence this
// FIFO can never overflow and m_ready never has to stall the datapath.
// Storage: 2^AW entries of distributed RAM + one output register (FWFT).
// ============================================================================
module softmax_out_fifo #(
    parameter DW = 9,
    parameter AW = 5
) (
    input  wire          clk,
    input  wire          rst_n,
    input  wire          wr_en,
    input  wire [DW-1:0] wr_data,
    output wire          m_valid,
    input  wire          m_ready,
    output wire [DW-1:0] m_data
);
    (* ram_style = "distributed" *)
    reg [DW-1:0] mem [0:(1<<AW)-1];
    reg [AW:0]   wr_ptr, rd_ptr;
    reg [DW-1:0] dout;
    reg          dout_vld;

    wire mem_empty = (wr_ptr == rd_ptr);
    wire load      = ~mem_empty & (~dout_vld | m_ready);

    assign m_valid = dout_vld;
    assign m_data  = dout;

    always @(posedge clk) begin
        if (wr_en) mem[wr_ptr[AW-1:0]] <= wr_data;
        if (load)  dout <= mem[rd_ptr[AW-1:0]];
    end

    always @(posedge clk) begin
        if (!rst_n) begin
            wr_ptr   <= {(AW+1){1'b0}};
            rd_ptr   <= {(AW+1){1'b0}};
            dout_vld <= 1'b0;
        end else begin
            if (wr_en) wr_ptr <= wr_ptr + 1'b1;
            if (load) begin
                rd_ptr   <= rd_ptr + 1'b1;
                dout_vld <= 1'b1;
            end else if (m_ready) begin
                dout_vld <= 1'b0;
            end
        end
    end
endmodule
