// ============================================================================
// softmax_exp_unit.v -- per-element exp datapath: sub_clamp -> exp_pla | exp_iexp
//
//   mode = 0 : PLA   (ROM + 1 MAC),  latency 1 + 5 cycles
//   mode = 1 : i-exp (ROM free),     latency 1 + 6 cycles
// Only the selected path receives valid tokens, so the other one does not
// toggle (operand isolation).  The two paths have different latencies; the
// consumer only relies on e_vld / e_last.
// EN_PLA / EN_IEXP remove a path completely (single-route area experiments).
// ============================================================================
module softmax_exp_unit #(
    parameter EN_PLA  = 1,
    parameter EN_IEXP = 1
) (
    input  wire              clk,
    input  wire              rst_n,
    input  wire              mode,     // 0: PLA, 1: i-exp (static in a frame)
    input  wire [1:0]        h,        // PLA step code (static in a frame)
    input  wire              vld_i,
    input  wire              last_i,
    input  wire signed [7:0] x,
    input  wire signed [7:0] x_max,
    output wire              e_vld,
    output wire              e_last,
    output wire [16:0]       e_q       // Q0.16, 0..65536
);
    wire        sc_vld, sc_last, sc_zero;
    wire [12:0] sc_n, sc_u;

    softmax_sub_clamp u_sub (
        .clk(clk), .rst_n(rst_n),
        .vld_i(vld_i), .last_i(last_i), .x(x), .x_max(x_max),
        .vld_o(sc_vld), .last_o(sc_last), .n(sc_n), .u(sc_u), .zero(sc_zero)
    );

    wire        pla_vld, pla_last, iexp_vld, iexp_last;
    wire [16:0] pla_e, iexp_e;

    generate
        if (EN_PLA) begin : g_pla
            softmax_exp_pla u_pla (
                .clk(clk), .rst_n(rst_n), .h(h),
                .vld_i(sc_vld & ~mode), .last_i(sc_last), .u(sc_u), .zero(sc_zero),
                .vld_o(pla_vld), .last_o(pla_last), .e_q(pla_e)
            );
        end else begin : g_nopla
            assign pla_vld  = 1'b0;
            assign pla_last = 1'b0;
            assign pla_e    = 17'd0;
        end

        if (EN_IEXP) begin : g_iexp
            softmax_exp_iexp u_iexp (
                .clk(clk), .rst_n(rst_n),
                .vld_i(sc_vld & mode), .last_i(sc_last), .n(sc_n), .zero(sc_zero),
                .vld_o(iexp_vld), .last_o(iexp_last), .e_q(iexp_e)
            );
        end else begin : g_noiexp
            assign iexp_vld  = 1'b0;
            assign iexp_last = 1'b0;
            assign iexp_e    = 17'd0;
        end
    endgenerate

    assign e_vld  = pla_vld  | iexp_vld;
    assign e_last = pla_last | iexp_last;
    assign e_q    = iexp_vld ? iexp_e : pla_e;
endmodule
