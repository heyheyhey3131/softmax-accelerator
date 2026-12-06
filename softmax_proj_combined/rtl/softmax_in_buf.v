// ============================================================================
// softmax_in_buf.v -- input buffer, N_MAX x 8 bit, simple dual-port RAM
//   write port : LOAD pass (one INT8 logit per accepted s_axis beat)
//   read port  : EXP pass and OUT pass (synchronous read, 1-cycle latency)
// Mapped to distributed RAM by default (256x8 = 2 Kbit); use RAM_STYLE="block"
// to move it into one RAMB18.
// ============================================================================
module softmax_in_buf #(
    parameter AW = 8,
    parameter DW = 8,
    parameter RAM_STYLE = "distributed"
) (
    input  wire          clk,
    input  wire          we,
    input  wire [AW-1:0] waddr,
    input  wire [DW-1:0] wdata,
    input  wire          re,
    input  wire [AW-1:0] raddr,
    output reg  [DW-1:0] rdata
);
    (* ram_style = RAM_STYLE *)
    reg [DW-1:0] mem [0:(1<<AW)-1];

    always @(posedge clk) begin
        if (we) mem[waddr] <= wdata;
    end

    always @(posedge clk) begin
        if (re) rdata <= mem[raddr];
    end
endmodule
