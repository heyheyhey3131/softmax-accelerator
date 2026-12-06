// ============================================================================
// softmax_exp_unit.v -- per-element exp datapath
//
//   mode = 2 (EN_DLUT) : Direct 95-entry LUT (0 DSP, no sub_clamp), latency 2 cycles
//   mode = 0 (EN_PLA)  : sub_clamp -> PLA    (ROM + 1 MAC),         latency 1 + 6 cycles
//   mode = 1 (EN_IEXP) : sub_clamp -> i-exp  (ROM free),            latency 1 + 9 cycles
//   on   = 1 (EN_ONLINE=1): base-2 online route (legacy),           latency 2 cycles
//   (Note: EN_ONLINE=2 natural-base online drives OUT directly from softmax_online_nat
//    in softmax_top to share the single 256x26-bit ROM.)
// Only the selected path receives valid tokens (operand isolation).
// ============================================================================
module softmax_exp_unit #(
    parameter EN_PLA    = 1,
    parameter EN_IEXP   = 1,
    parameter EN_DLUT   = 0,
    parameter EN_ONLINE = 0     // 1: legacy base-2 online OUT route
) (
    input  wire              clk,
    input  wire              rst_n,
    input  wire              mode,     // 0: PLA, 1: i-exp (static in a frame)
    input  wire              dlut,     // 1: Direct 95-entry LUT (static in a frame)
    input  wire              on,       // 1: legacy base-2 online route (static in a frame)
    input  wire [1:0]        h,        // PLA step code (static in a frame)
    input  wire              vld_i,
    input  wire              last_i,
    input  wire              x_mask,   // 1: valid, 0: masked -> e_q=0 (EN_MASK=1); tied 1 when unmasked
    input  wire signed [7:0] x,
    input  wire signed [7:0] x_max,
    output wire              e_vld,
    output wire              e_last,
    output wire [16:0]       e_q       // Q0.16 (0..65536; up to 120193 on legacy base-2 route)
);
    wire        sc_vld, sc_last, sc_zero;
    wire [12:0] sc_n, sc_u;

    wire        pla_vld, pla_last, iexp_vld, iexp_last, dlut_vld, dlut_last, on_vld, on_last;
    wire [16:0] pla_e, iexp_e, dlut_e, on_e;

    generate
        if (EN_PLA || EN_IEXP) begin : g_sub
            softmax_sub_clamp u_sub (
                .clk(clk), .rst_n(rst_n),
                .vld_i(vld_i & ~on & ~dlut), .last_i(last_i), .zero_i(~x_mask), .x(x), .x_max(x_max),
                .vld_o(sc_vld), .last_o(sc_last), .n(sc_n), .u(sc_u), .zero(sc_zero)
            );
        end else begin : g_nosub
            assign sc_vld  = 1'b0;
            assign sc_last = 1'b0;
            assign sc_zero = 1'b0;
            assign sc_n    = 13'd0;
            assign sc_u    = 13'd0;
        end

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

        if (EN_DLUT) begin : g_dlut
            softmax_exp_lut u_dlut (
                .clk(clk), .rst_n(rst_n),
                .vld_i(vld_i & dlut), .last_i(last_i), .zero_i(~x_mask), .x(x), .x_max(x_max),
                .vld_o(dlut_vld), .last_o(dlut_last), .e_q(dlut_e)
            );
        end else begin : g_nodlut
            assign dlut_vld  = 1'b0;
            assign dlut_last = 1'b0;
            assign dlut_e    = 17'd0;
        end

        if (EN_ONLINE == 1) begin : g_on
            // Legacy base-2: 2^(x - m), m = integer part of the frame maximum (x_max[7:3])
            wire [4:0]  kdiff = x_max[7:3] - x[7:3];
            reg         v1, l1, v2, l2, mk1;
            reg  [4:0]  k1;
            reg  [2:0]  lo1;
            reg  [16:0] e2;
            wire [20:0] t20;
            wire [5:0]  sh = {1'b0, k1} + 6'd4;
            softmax_exp2_lut u_lut (.lo(lo1), .t20(t20));

            always @(posedge clk) begin
                if (!rst_n) begin
                    v1 <= 1'b0; l1 <= 1'b0; v2 <= 1'b0; l2 <= 1'b0;
                end else begin
                    v1 <= vld_i & on; l1 <= vld_i & on & last_i; v2 <= v1; l2 <= l1;
                end
            end
            always @(posedge clk) begin
                if (vld_i & on) begin
                    k1  <= kdiff;
                    lo1 <= x[2:0];
                    mk1 <= x_mask;
                end
                if (v1) e2 <= mk1 ? (t20 >> sh) : 17'd0;
            end
            assign on_vld  = v2;
            assign on_last = l2;
            assign on_e    = e2;
        end else begin : g_noon
            assign on_vld  = 1'b0;
            assign on_last = 1'b0;
            assign on_e    = 17'd0;
        end
    endgenerate

    assign e_vld  = pla_vld  | iexp_vld  | dlut_vld  | on_vld;
    assign e_last = pla_last | iexp_last | dlut_last | on_last;
    assign e_q    = iexp_vld ? iexp_e :
                    dlut_vld ? dlut_e :
                    on_vld   ? on_e   : pla_e;
endmodule
