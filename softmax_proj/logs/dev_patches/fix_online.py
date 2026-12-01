# -*- coding: utf-8 -*-
"""Adds the bonus 'online single pass softmax (base-2)' feature (EN_ONLINE, cfg_mode = 3)."""
import io
import os

ROOT = r"D:\Agent_Projects\xyf_final_proj\softmax_proj"


def patch(rel, pairs, enc="ascii"):
    p = os.path.join(ROOT, rel)
    s = io.open(p, encoding=enc).read()
    for old, new in pairs:
        assert s.count(old) == 1, (rel, old[:70], s.count(old))
        s = s.replace(old, new)
    io.open(p, "w", encoding=enc, newline="\n").write(s)


def write(rel, text, enc="ascii"):
    io.open(os.path.join(ROOT, rel), "w", encoding=enc, newline="\n").write(text)


# ---------------------------------------------------------------- rtl/softmax_online_acc.v : shared LUT module
patch(r"rtl\softmax_online_acc.v", [
("""    reg [20:0] t20;
    always @* begin
        case (lo_a)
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
""", """    wire [20:0] t20;
    softmax_exp2_lut u_lut (.lo(lo_a), .t20(t20));
"""),
("""            s20   <= (clr_b ? 29'd0 : (s20 >> ds_b)) + {8'd0, t_b};
        end
    end
endmodule
""", """            s20   <= (clr_b ? 29'd0 : (s20 >> ds_b)) + {8'd0, t_b};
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
"""),
])

# ---------------------------------------------------------------- rtl/softmax_exp_unit.v
write(r"rtl\softmax_exp_unit.v", """// ============================================================================
// softmax_exp_unit.v -- per-element exp datapath
//
//   on = 0, mode = 0 : sub_clamp -> PLA    (ROM + 1 MAC),  latency 1 + 6 cycles
//   on = 0, mode = 1 : sub_clamp -> i-exp  (ROM free),     latency 1 + 9 cycles
//   on = 1           : base-2 route of the online softmax (bonus, EN_ONLINE):
//                      e = T20[lo] >> (m - hi + 4), latency 2 cycles
// Only the selected path receives valid tokens, so the others do not toggle
// (operand isolation).  The paths have different latencies; the consumer only
// relies on e_vld / e_last.
// EN_PLA / EN_IEXP / EN_ONLINE remove a path completely.
// ============================================================================
module softmax_exp_unit #(
    parameter EN_PLA    = 1,
    parameter EN_IEXP   = 1,
    parameter EN_ONLINE = 0
) (
    input  wire              clk,
    input  wire              rst_n,
    input  wire              mode,     // 0: PLA, 1: i-exp (static in a frame)
    input  wire              on,       // 1: base-2 online route (static in a frame)
    input  wire [1:0]        h,        // PLA step code (static in a frame)
    input  wire              vld_i,
    input  wire              last_i,
    input  wire signed [7:0] x,
    input  wire signed [7:0] x_max,
    output wire              e_vld,
    output wire              e_last,
    output wire [16:0]       e_q       // Q0.16 (0..65536; up to 120193 on the base-2 route)
);
    wire        sc_vld, sc_last, sc_zero;
    wire [12:0] sc_n, sc_u;

    softmax_sub_clamp u_sub (
        .clk(clk), .rst_n(rst_n),
        .vld_i(vld_i & ~on), .last_i(last_i), .x(x), .x_max(x_max),
        .vld_o(sc_vld), .last_o(sc_last), .n(sc_n), .u(sc_u), .zero(sc_zero)
    );

    wire        pla_vld, pla_last, iexp_vld, iexp_last, on_vld, on_last;
    wire [16:0] pla_e, iexp_e, on_e;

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

        if (EN_ONLINE) begin : g_on
            // 2^(x - m), m = integer part of the frame maximum (x_max[7:3])
            wire [4:0]  kdiff = x_max[7:3] - x[7:3];         // m - hi, 0..31
            reg         v1, l1, v2, l2;
            reg  [4:0]  k1;
            reg  [2:0]  lo1;
            reg  [16:0] e2;
            wire [20:0] t20;
            wire [5:0]  sh = {1'b0, k1} + 6'd4;              // drop the 4 guard bits as well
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
                end
                if (v1) e2 <= t20 >> sh;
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

    assign e_vld  = pla_vld  | iexp_vld  | on_vld;
    assign e_last = pla_last | iexp_last | on_last;
    assign e_q    = iexp_vld ? iexp_e : (on_vld ? on_e : pla_e);
endmodule
""")

# ---------------------------------------------------------------- rtl/softmax_top.v
patch(r"rtl\softmax_top.v", [
("""// Parameters for single-route builds (design-space experiments):""",
 """// Bonus (EN_ONLINE = 1, cfg_mode = 3): online single-pass softmax, base 2.
//   max and sum are both produced while loading (softmax_online_acc, renormalisation
//   by shifts), so the EXP pass is skipped: IDLE -> LOAD -> MAX -> SUM -> RECIP -> OUT.
//
// Parameters for single-route builds (design-space experiments):"""),
("""    parameter FIX_H        = -1,
""", """    parameter FIX_H        = -1,
    parameter EN_ONLINE    = 0,               // 1: include the online base-2 softmax (cfg_mode = 3)
"""),
("""    input  wire [1:0]  cfg_mode,              // 0: softmax-PLA  1: softmax-iexp  (2,3 reserved)""",
 """    input  wire [1:0]  cfg_mode,              // 0: softmax-PLA  1: softmax-iexp  3: online base-2 (EN_ONLINE)  2: reserved"""),
("""    reg        mode_q;
""", """    reg        mode_q;
    reg        on_q;
"""),
("""    wire [1:0] h_r      = (FIX_H < 0)    ? h_q    : FIX_H_V;
""", """    wire [1:0] h_r      = (FIX_H < 0)    ? h_q    : FIX_H_V;
    wire       mode_on  = (EN_ONLINE != 0) & (FIX_MODE < 0) & on_q;   // online base-2 softmax
"""),
("""    softmax_exp_unit #(.EN_PLA(EN_PLA), .EN_IEXP(EN_IEXP)) u_exp (
        .clk(clk), .rst_n(rst_n), .mode(mode_r), .h(h_r),""",
 """    softmax_exp_unit #(.EN_PLA(EN_PLA), .EN_IEXP(EN_IEXP), .EN_ONLINE(EN_ONLINE)) u_exp (
        .clk(clk), .rst_n(rst_n), .mode(mode_r), .on(mode_on), .h(h_r),"""),
("""    reg [24:0] acc;                           // sum of e_q <= 256 * 65536 = 2^24
""", """    reg [24:0] acc;                           // sum of e_q <= 256 * 65536 = 2^24

    // ------------------------------------------- online normaliser (bonus)
    wire        on_busy;
    wire [28:0] on_s20;
    generate
        if (EN_ONLINE) begin : g_online
            softmax_online_acc u_on (
                .clk(clk), .rst_n(rst_n),
                .en(in_fire & mode_on), .first(wr_first), .din(s_axis_tdata), .max_q(x_max),
                .busy(on_busy), .s20(on_s20)
            );
        end else begin : g_noonline
            assign on_busy = 1'b0;
            assign on_s20  = 29'd0;
        end
    endgenerate
    wire [24:0] acc_sel = mode_on ? on_s20[28:4] : acc;   // sum handed to the reciprocal unit
"""),
("""        .start(recip_start), .acc(acc), .iters(iters_q),""",
 """        .start(recip_start), .acc(acc_sel), .iters(iters_q),"""),
("""                S_MAX: begin
                    iss_run <= 1'b1;
                    state   <= S_EXP;""",
 """                S_MAX: begin
                    if (mode_on) begin
                        if (!on_busy) state <= S_SUM;     // online: sum is ready, no EXP pass
                    end else begin
                        iss_run <= 1'b1;
                        state   <= S_EXP;
                    end"""),
("""            mode_q     <= cfg_mode[0];
""", """            mode_q     <= cfg_mode[0];
            on_q       <= (cfg_mode == 2'b11);
"""),
])

# ---------------------------------------------------------------- rtl/softmax_recip.v : sums up to 2^25 - 1
patch(r"rtl\softmax_recip.v", [
("""            9'b1????????: k = 4'd8;                                  // acc = 2^24""",
 """            9'b1????????: k = 4'd8 + {3'd0, (|acc[23:16]) | lo16};  // 2^24 .. 2^25-1 (online route)"""),
("""    output reg  [23:0] rm,           // r - 1,  r = Q0.24 reciprocal (65536 .. 2^24)""",
 """    output reg  [23:0] rm,           // r - 1,  r = Q0.24 reciprocal (2^15 < r <= 2^24)"""),
])

# ---------------------------------------------------------------- tb/tb_softmax_top.v
patch(r"tb\tb_softmax_top.v", [
("""    parameter FIX_H       = -1;
""", """    parameter FIX_H       = -1;
    parameter EN_ONLINE   = 0;
"""),
("""    softmax_top #(.FIX_MODE(FIX_MODE), .FIX_H(FIX_H)) dut (""",
 """    softmax_top #(.FIX_MODE(FIX_MODE), .FIX_H(FIX_H), .EN_ONLINE(EN_ONLINE)) dut ("""),
("""    integer cyc_min [0:4095];
    integer cyc_max [0:4095];
    integer cyc_cnt [0:4095];
    integer per_min [0:4095];
    integer per_max [0:4095];""",
 """    integer cyc_min [0:8191];
    integer cyc_max [0:8191];
    integer cyc_cnt [0:8191];
    integer per_min [0:8191];
    integer per_max [0:8191];
    integer renorm_cnt = 0, renorm_max = 0;"""),
("""    integer st_res [0:32767];     // {key[11:0], state[2:0]}""",
 """    integer st_res [0:65535];     // {key[12:0], state[2:0]}"""),
("""            if (dut.acc !== exp_acc[24:0]) begin""", """            if (dut.acc_sel !== exp_acc[24:0]) begin"""),
("""                $display("ERROR id=%0d: acc rtl=%0d golden=%0d", id, dut.acc, exp_acc);""",
 """                $display("ERROR id=%0d: acc rtl=%0d golden=%0d", id, dut.acc_sel, exp_acc);"""),
("""        if (FIX_MODE != 0) begin : cov_iexp""",
 """        if (EN_ONLINE != 0) begin : cov_online
            always @(posedge clk) begin
                if (rst_n && dut.g_online.u_on.v_a && dut.g_online.u_on.ds_a != 0) begin
                    renorm_cnt = renorm_cnt + 1;
                    if (dut.g_online.u_on.ds_a > renorm_max) renorm_max = dut.g_online.u_on.ds_a;
                end
            end
        end
        if (FIX_MODE != 0) begin : cov_iexp"""),
("""        for (i = 0; i < 4096; i = i + 1) begin""", """        for (i = 0; i < 8192; i = i + 1) begin"""),
("""        for (i = 0; i < 32768; i = i + 1) st_res[i] = 0;""", """        for (i = 0; i < 65536; i = i + 1) st_res[i] = 0;"""),
("""            key = {mode[0], iters[2:0], 8'd0} + (len - 1);""", """            key = {mode[1:0], iters[2:0], 8'd0} + (len - 1);"""),
("""        for (key = 0; key < 4096; key = key + 1) begin""", """        for (key = 0; key < 8192; key = key + 1) begin"""),
("""        $display("COVER iexp z_hit=%0d z_total=24", hit);""",
 """        $display("COVER iexp z_hit=%0d z_total=24", hit);
        $display("COVER online renorm_events=%0d renorm_max_shift=%0d", renorm_cnt, renorm_max);"""),
])

# ---------------------------------------------------------------- scripts/common.py
patch(r"scripts\common.py", [
(""""softmax_recip.v", "softmax_requant.v", "softmax_out_fifo.v", "softmax_top.v",""",
 """"softmax_recip.v", "softmax_requant.v", "softmax_out_fifo.v", "softmax_online_acc.v", "softmax_top.v","""),
], enc="utf-8")

# ---------------------------------------------------------------- model/softmax_ref.py
patch(r"model\softmax_ref.py", [
("""MODE_PLA, MODE_IEXP = 0, 1
MODE_NAME = {0: "pla", 1: "iexp"}
""", """MODE_PLA, MODE_IEXP, MODE_ONLINE = 0, 1, 3
MODE_NAME = {0: "pla", 1: "iexp", 3: "online2"}
"""),
("""    if mode == MODE_PLA:
        return "pla_h%g_it%d" % (H_OF_CODE[hcode], iters)
    return "iexp_it%d" % iters
""", """    if mode == MODE_PLA:
        return "pla_h%g_it%d" % (H_OF_CODE[hcode], iters)
    if mode == MODE_ONLINE:
        return "online2_it%d" % iters
    return "iexp_it%d" % iters
"""),
("""    \"\"\"与 golden_model.softmax_fixed 相同的运算序列，额外返回中间量。\"\"\"
    q_in = np.asarray(q_in, dtype=np.int64)
""", """    \"\"\"与 golden_model.softmax_fixed 相同的运算序列，额外返回中间量。
    mode=3（加分项 online base-2）转到 golden_ext.online_trace()。\"\"\"
    q_in = np.asarray(q_in, dtype=np.int64)
    if mode == MODE_ONLINE:
        import golden_ext
        return golden_ext.online_trace(q_in, iters)
"""),
("""    ref = gm.softmax_fp32(np.asarray(q_in, dtype=np.float64) / gm.S_IN)
    return gm.metrics(ref, np.asarray(out_q, dtype=np.int64))""",
 """    ref = gm.softmax_fp32(np.asarray(q_in, dtype=np.float64) / gm.S_IN)
    return gm.metrics(ref, np.asarray(out_q, dtype=np.int64))


def fp_reference(q_in, mode):
    \"\"\"FP reference of the function a mode implements (base-e softmax, or base-2 for mode 3).\"\"\"
    x = np.asarray(q_in, dtype=np.float64) / gm.S_IN
    if mode == MODE_ONLINE:
        import golden_ext
        return golden_ext.softmax2_fp(x)
    return gm.softmax_fp32(x)"""),
], enc="utf-8")

# ---------------------------------------------------------------- scripts/gen_vectors.py
patch(r"scripts\gen_vectors.py", [
("""def gen_exp_unit(path):""", """def gen_online_group(path, trials, first_id):
    \"\"\"Bonus: online single-pass base-2 softmax (cfg_mode = 3) on a DUT built with EN_ONLINE=1.\"\"\"
    rng = np.random.default_rng([BASE_SEED, 3333])
    w = StimWriter(path, first_id)
    for n in N_LIST:
        for it in (2, 3, 4):
            tr = trials if it == 4 else trials // 4
            add_cfg_block(w, rng, n, (3, 1, it), tr, tr, stalled_boundary=(it == 4))
        # arrival order matters for the renormalisation: ascending (most renorms) / descending (none)
        for t in range(40):
            v = ref.random_vector(rng, n, ("uniform", "attn")[t & 1])
            w.add("sorted_asc", np.sort(v), 3, 1, 4, STALL_PATTERN[t % 16])
            w.add("sorted_desc", np.sort(v)[::-1].copy(), 3, 1, 4, 0)
        # sums above 2^24 (N = 256: all fractions 7/8) exercise the extended LOD range k = 9
        for q in (7, -1, 127, -121, 63):
            w.add("all_frac7", np.full(n, q, dtype=np.int64), 3, 1, 4, 0)
    for n in (1, 2, 3, 13, 100, 255):
        for t in range(6):
            w.add("len%d_uniform" % n, ref.random_vector(rng, n, "uniform"), 3, 1, 4, (0, 3)[t & 1])
    # the two-pass routes must still work on the EN_ONLINE build, also interleaved frame by frame
    cfgs = CFGS + [(3, 1, 4), (3, 1, 3), (3, 1, 4)]
    lens = [8, 16, 64, 128, 256, 11, 77]
    for t in range(trials):
        n = int(lens[rng.integers(0, len(lens))])
        cfg = cfgs[int(rng.integers(0, len(cfgs)))]
        dist = ("uniform", "attn")[int(rng.integers(0, 2))]
        w.add("mixed_" + dist, ref.random_vector(rng, n, dist), *cfg, flags=int(rng.integers(0, 4)))
    w.close()
    return w.count


def gen_exp_unit(path):"""),
("""    accs = sorted(accs) + [int(v) for v in rng.integers(65536, (1 << 24) + 1, n_random)]""",
 """    accs |= {(1 << 24) + 1, (1 << 24) + 65536, 3 << 23, (1 << 25) - 2, (1 << 25) - 1}   # online route: up to 2^25-1
    accs = sorted(accs) + [int(v) for v in rng.integers(65536, (1 << 24) + 1, n_random)]
    accs += [int(v) for v in rng.integers((1 << 24) + 1, 1 << 25, n_random // 10)]"""),
], enc="utf-8")

print("online feature patch applied (rtl, tb, common, softmax_ref, gen_vectors)")
