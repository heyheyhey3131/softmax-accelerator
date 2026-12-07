// ============================================================================
// tb_softmax_top.v -- self-checking testbench for softmax_top (baseline + v2)
//
// Supports all compile-time parameters:
//   FIX_MODE      : -1 runtime, 0 PLA, 1 i-exp, 2 Direct LUT, 3 Online
//   FIX_H         : -1 runtime, 0..3 fixed PLA step
//   EN_ONLINE     : 0 off, 1 legacy base-2, 2 v2 natural-base
//   EN_DIRECT_LUT : 0 off, 1 enable cfg_mode=2 Direct LUT
//   USE_SEED_LUT  : 0 legacy LOD seed, 1 v2 64-entry seed LUT
//   EN_TOP1       : 0 off, 1 strict top-1 tie-break (expected outputs from golden_top1.py)
//
// Independent of the expected outputs, every frame is checked for strict top-1:
// first-index argmax of the DUT output vs first maximum of the (unmasked) input.
// A miss is counted in top1_miss; it fails the run only when EN_TOP1 = 1 or with
// +STRICT_TOP1 (gate-level runs of EN_TOP1 netlists, where the parameter is not visible).
// ============================================================================
`timescale 1ns/1ps

module tb_softmax_top;
    parameter FIX_MODE      = -1;
    parameter FIX_H         = -1;
    parameter EN_ONLINE     = 0;
    parameter EN_DIRECT_LUT = 0;
    parameter USE_SEED_LUT  = 0;
    parameter EN_MASK       = 0;
    parameter EN_TOP1       = 0;
    parameter CLK_PERIOD    = 5.0;
    parameter TIMEOUT_CYC   = 100000;

    localparam TB_EN_PLA    = (FIX_MODE == -1) || (FIX_MODE == 0);
    localparam TB_EN_IEXP   = (FIX_MODE == -1) || (FIX_MODE == 1);
    localparam TB_EN_DLUT   = (FIX_MODE == 2)  || ((FIX_MODE == -1) && (EN_DIRECT_LUT != 0));
    localparam TB_EN_ON_B2  = (EN_ONLINE == 1) && ((FIX_MODE == -1) || (FIX_MODE == 3));
    localparam TB_EN_ON_NAT = (EN_ONLINE == 2) && ((FIX_MODE == -1) || (FIX_MODE == 3));

    // ------------------------------------------------------------ clock/reset
    reg clk   = 1'b0;
    reg rst_n = 1'b0;
    always #(CLK_PERIOD/2.0) clk = ~clk;

    integer cyc = 0;
    always @(posedge clk) cyc <= cyc + 1;

    // ------------------------------------------------------------ DUT
    reg  [9:0]  cfg_N     = 10'd8;
    reg  [1:0]  cfg_mode  = 2'd0;
    reg  [2:0]  cfg_h     = 3'd3;   // v2 acceptance default h=0.125; stim overwrites per frame
    reg  [2:0]  cfg_iters = 3'd4;
    reg         start     = 1'b0;
    wire        busy, done, err_sat, err_tlast;
    wire [15:0] sat_cnt;
    reg  [7:0]  s_tdata   = 8'd0;
    reg         s_tvalid  = 1'b0;
    reg         s_tlast   = 1'b0;
    reg         s_tuser   = 1'b1;
    wire        s_tready;
    wire [7:0]  m_tdata;
    wire        m_tvalid, m_tlast;
    reg         m_tready  = 1'b0;

`ifdef NETLIST
    softmax_top dut (
`else
    softmax_top #(
        .FIX_MODE(FIX_MODE), .FIX_H(FIX_H), .EN_ONLINE(EN_ONLINE),
        .EN_DIRECT_LUT(EN_DIRECT_LUT), .USE_SEED_LUT(USE_SEED_LUT), .EN_MASK(EN_MASK), .EN_TOP1(EN_TOP1)
    ) dut (
`endif
        .clk(clk), .rst_n(rst_n),
        .cfg_N(cfg_N), .cfg_mode(cfg_mode), .cfg_h(cfg_h), .cfg_iters(cfg_iters),
        .start(start), .busy(busy), .done(done),
        .err_sat(err_sat), .err_tlast(err_tlast), .sat_cnt(sat_cnt),
        .s_axis_tdata(s_tdata), .s_axis_tvalid(s_tvalid), .s_axis_tready(s_tready), .s_axis_tlast(s_tlast),
        .s_axis_tuser(s_tuser),
        .m_axis_tdata(m_tdata), .m_axis_tvalid(m_tvalid), .m_axis_tready(m_tready), .m_axis_tlast(m_tlast)
    );

    // ------------------------------------------------------------ test data
    reg [8*400-1:0] stim_file, out_file;
    integer fd, fo, code;
    integer id, cfgn, len, mode, hcode, iters, flags, exp_acc, exp_r, exp_sat;
    integer cfgn_eff;
    reg [7:0] in_vec   [0:255];
    reg [7:0] exp_vec  [0:255];
    reg [7:0] got_vec  [0:255];
    reg [7:0] mask_vec [0:255];

    // ------------------------------------------------------------ statistics
    integer n_vec = 0, n_vec_bad = 0, n_elem = 0, n_elem_bad = 0;
    integer acc_errs = 0, r_errs = 0, nr_checks = 0, nr_fails = 0, prot_cnt = 0, prot_mask_cnt = 0;
    integer flag_errs = 0, tlast_errs = 0, proto_errs = 0, clamp_cnt = 0, sat_total = 0;
    integer mask_cnt = 0, allmask_frames = 0, frame_allmask = 0;
    integer top1_miss = 0, in_am, out_am, in_mx, out_mx;
    reg     strict_top1;           // a strict top-1 miss is an error (EN_TOP1 build or +STRICT_TOP1)
    integer t1_k_errs = 0, t1_raise = 0, t1_lower = 0, t1_frames = 0, t1_frame_hit = 0;
    integer cyc_first = 0, cyc_last = 0, cyc_first_prev = 0;
    integer prev_ok_for_period = 0, prev_key = 0, have_prev = 0;
    integer sat_before = 0, this_bad, i, k, hit, cycles, key;
    reg     exp_tlast_err;

    integer cyc_min [0:8191];
    integer cyc_max [0:8191];
    integer cyc_cnt [0:8191];
    integer per_min [0:8191];
    integer per_max [0:8191];
    integer per_sum [0:8191];
    integer per_cnt [0:8191];
    integer renorm_cnt = 0, renorm_max = 0;

    integer seg_hit  [0:511];      // {h[1:0], idx[6:0]}
    integer z_hit    [0:31];
    integer dlut_hit [0:127];

    integer st_now [0:7];
    integer st_res [0:65535];      // {key[12:0], state[2:0]}

    // ------------------------------------------------------------ driver
    task drive_frame;
        integer di, seed;
        begin
            seed = 32'h12345678 ^ (id * 7919);
            di = 0;
            while (di < len) begin
                if (flags[0] && (($random(seed) & 3) == 0)) begin
                    s_tvalid <= 1'b0;
                    @(posedge clk);
                end else begin
                    s_tvalid <= 1'b1;
                    s_tdata  <= in_vec[di];
                    s_tuser  <= mask_vec[di][0];
                    s_tlast  <= (di == len-1) && !flags[2];
                    @(posedge clk);
                    while (!s_tready) @(posedge clk);
                    di = di + 1;
                end
            end
            s_tvalid <= 1'b0;
            s_tlast  <= 1'b0;
        end
    endtask

    // ------------------------------------------------------------ monitor
    task collect_frame;
        integer mj, seed;
        begin
            seed = 32'h0badcafe ^ (id * 104729);
            mj = 0;
            while (mj < len) begin
                m_tready <= flags[1] ? (($random(seed) & 3) != 0) : 1'b1;
                @(posedge clk);
                if (m_tvalid && m_tready) begin
                    got_vec[mj] = m_tdata;
                    if (m_tlast !== (mj == len-1)) tlast_errs = tlast_errs + 1;
                    if (mj == len-1) cyc_last = cyc;
                    mj = mj + 1;
                end
            end
        end
    endtask

    // ------------------------------------------------------------ start
    task start_frame;
        begin
            @(posedge clk);
            if (have_prev && !(done === 1'b1 && busy === 1'b0)) begin
                flag_errs = flag_errs + 1;
                $display("ERROR id=%0d: done/busy wrong after previous frame (done=%b busy=%b)", id, done, busy);
            end
            while (!s_tready) @(posedge clk);
            cyc_first = cyc;
            start <= 1'b0;
        end
    endtask

    // ------------------------------------------------------------ AXIS master protocol
    reg        m_tvalid_d = 1'b0, m_tready_d = 1'b0, m_tlast_d = 1'b0;
    reg [7:0]  m_tdata_d  = 8'd0;
    always @(posedge clk) begin
        if (rst_n && m_tvalid_d && !m_tready_d) begin
            if (!(m_tvalid === 1'b1 && m_tdata === m_tdata_d && m_tlast === m_tlast_d)) begin
                proto_errs = proto_errs + 1;
                $display("ERROR t=%0t: m_axis changed while stalled", $time);
            end
        end
        m_tvalid_d <= m_tvalid; m_tready_d <= m_tready; m_tdata_d <= m_tdata; m_tlast_d <= m_tlast;
    end

    // ------------------------------------------------------------ internal probes (RTL only)
`ifndef NETLIST
    reg signed [63:0] nr_err, nr_hi, nr_s;
    always @(posedge clk) begin
        if (rst_n && dut.recip_done) begin
            if (dut.acc_sel !== exp_acc[24:0]) begin
                acc_errs = acc_errs + 1;
                $display("ERROR id=%0d: acc rtl=%0d golden=%0d", id, dut.acc_sel, exp_acc);
            end
            if (dut.u_recip.r !== exp_r[24:0]) begin
                r_errs = r_errs + 1;
                $display("ERROR id=%0d: r rtl=%0d golden=%0d", id, dut.u_recip.r, exp_r);
            end
            nr_s   = {39'd0, dut.u_recip.s_q};
            nr_err = 64'sd1099511627776 - nr_s * $signed({39'd0, dut.u_recip.r});
            nr_hi  = (64'sd1099511627776 >>> (1 << iters)) + 4 * nr_s;
            nr_checks = nr_checks + 1;
            if (nr_err < -2 * nr_s || nr_err > nr_hi) begin
                nr_fails = nr_fails + 1;
                $display("ERROR id=%0d: NR convergence assertion failed (err=%0d bound=%0d)", id, nr_err, nr_hi);
            end
            if (dut.u_recip.prot) begin
                if (EN_MASK != 0 && frame_allmask) prot_mask_cnt = prot_mask_cnt + 1;
                else prot_cnt = prot_cnt + 1;
            end
            if (EN_MASK != 0 && (dut.u_recip.prot !== frame_allmask[0])) begin
                flag_errs = flag_errs + 1;
                $display("ERROR id=%0d: all-mask prot mismatch rtl=%b exp=%0d", id, dut.u_recip.prot, frame_allmask);
            end
        end
        if (rst_n) st_now[dut.state] = st_now[dut.state] + 1;
    end

    generate
        if (TB_EN_PLA || TB_EN_IEXP) begin : cov_sub
            always @(posedge clk) begin
                if (rst_n && dut.g_exp.u_exp.g_sub.u_sub.vld_o && dut.g_exp.u_exp.g_sub.u_sub.zero && dut.state == 3'd3)
                    clamp_cnt = clamp_cnt + 1;
            end
        end
        if (TB_EN_PLA) begin : cov_pla
            always @(posedge clk) begin
                if (rst_n && dut.g_exp.u_exp.g_pla.u_pla.vld_a && !dut.g_exp.u_exp.g_pla.u_pla.zero_a)
                    seg_hit[{dut.h_r, dut.g_exp.u_exp.g_pla.u_pla.idx_a}] =
                        seg_hit[{dut.h_r, dut.g_exp.u_exp.g_pla.u_pla.idx_a}] + 1;
            end
        end
        if (TB_EN_IEXP) begin : cov_iexp
            always @(posedge clk) begin
                if (rst_n && dut.g_exp.u_exp.g_iexp.u_iexp.vld_3 && !dut.g_exp.u_exp.g_iexp.u_iexp.zero_3)
                    z_hit[dut.g_exp.u_exp.g_iexp.u_iexp.z_3] = z_hit[dut.g_exp.u_exp.g_iexp.u_iexp.z_3] + 1;
            end
        end
        if (TB_EN_DLUT) begin : cov_dlut
            always @(posedge clk) begin
                if (rst_n && dut.g_exp.u_exp.g_dlut.u_dlut.v1) begin
                    if (dut.g_exp.u_exp.g_dlut.u_dlut.zero1 && dut.state == 3'd3)
                        clamp_cnt = clamp_cnt + 1;
                    else if (!dut.g_exp.u_exp.g_dlut.u_dlut.zero1)
                        dlut_hit[dut.g_exp.u_exp.g_dlut.u_dlut.d1] = dlut_hit[dut.g_exp.u_exp.g_dlut.u_dlut.d1] + 1;
                end
            end
        end
        if (TB_EN_ON_B2) begin : cov_online
            always @(posedge clk) begin
                if (rst_n && dut.g_online.u_on.v_a && dut.g_online.u_on.ds_a != 0) begin
                    renorm_cnt = renorm_cnt + 1;
                    if (dut.g_online.u_on.ds_a > renorm_max) renorm_max = dut.g_online.u_on.ds_a;
                end
            end
        end
        if (TB_EN_ON_NAT) begin : cov_online_nat
            always @(posedge clk) begin
                if (rst_n && dut.g_online_nat.u_on_nat.renorm_ev) begin
                    renorm_cnt = renorm_cnt + 1;
                    if (dut.g_online_nat.u_on_nat.renorm_sh > renorm_max)
                        renorm_max = dut.g_online_nat.u_on_nat.renorm_sh;
                end
            end
        end
        if (EN_TOP1 != 0) begin : cov_top1
            // tie-break coverage: raised maxima, lowered/clamped elements, frames touched;
            // the code of the maximum must equal the code latched from the pilot.
            always @(posedge clk) begin
                if (rst_n && dut.g_top1.u_top1.rq_vld && !dut.g_top1.u_top1.first && !dut.g_top1.u_top1.byp) begin
                    if (dut.g_top1.u_top1.cnt == dut.g_top1.u_top1.m_idx) begin
                        if (dut.g_top1.u_top1.rq_q !== dut.g_top1.u_top1.k) begin
                            t1_k_errs = t1_k_errs + 1;
                            $display("ERROR id=%0d: pilot code %0d != code of the maximum %0d", id,
                                     dut.g_top1.u_top1.k, dut.g_top1.u_top1.rq_q);
                        end
                        if (dut.g_top1.u_top1.u_mode && dut.g_top1.u_top1.coll) begin
                            t1_raise = t1_raise + 1;
                            t1_frame_hit = 1;
                        end
                    end else if (dut.g_top1.u_top1.rq_q > dut.g_top1.u_top1.cap) begin
                        t1_lower = t1_lower + 1;
                        t1_frame_hit = 1;
                    end
                end
            end
        end
    endgenerate
`endif

    // ------------------------------------------------------------ watchdog
    integer wd_cyc = 0;
    always @(posedge clk) begin
        if (busy) wd_cyc <= wd_cyc + 1; else wd_cyc <= 0;
        if (wd_cyc > TIMEOUT_CYC) begin
            $display("ERROR: watchdog timeout at vector id=%0d", id);
            $display("RESULT: FAIL (timeout)");
            $finish;
        end
    end

    // ------------------------------------------------------------ main
    initial begin
        for (i = 0; i < 8192; i = i + 1) begin
            cyc_min[i] = 0; cyc_max[i] = 0; cyc_cnt[i] = 0; per_min[i] = 0; per_max[i] = 0;
            per_sum[i] = 0; per_cnt[i] = 0;
        end
        for (i = 0; i < 512; i = i + 1) seg_hit[i] = 0;
        for (i = 0; i < 32; i = i + 1)  z_hit[i] = 0;
        for (i = 0; i < 128; i = i + 1) dlut_hit[i] = 0;
        for (i = 0; i < 65536; i = i + 1) st_res[i] = 0;
        for (i = 0; i < 8; i = i + 1) st_now[i] = 0;
        strict_top1 = (EN_TOP1 != 0) || $test$plusargs("STRICT_TOP1");
        if ($test$plusargs("VCD")) begin
            $dumpfile("wave.vcd");
            $dumpvars(2, tb_softmax_top);
        end

        if (!$value$plusargs("STIM=%s", stim_file)) begin
            $display("ERROR: +STIM=<file> missing"); $finish;
        end
        if (!$value$plusargs("OUT=%s", out_file)) out_file = "rtl_out.txt";
        fd = $fopen(stim_file, "r");
        if (fd == 0) begin
            $display("ERROR: cannot open stimulus file"); $finish;
        end
        fo = $fopen(out_file, "w");

        repeat (40) @(posedge clk);
        rst_n <= 1'b1;
        repeat (4) @(posedge clk);

        code = $fscanf(fd, "%d", id);
        while (code == 1) begin
            code = $fscanf(fd, "%d %d %d %d %d %d %d %d %d", cfgn, len, mode, hcode, iters, flags, exp_acc, exp_r, exp_sat);
            for (i = 0; i < len; i = i + 1) code = $fscanf(fd, "%h", in_vec[i]);
            for (i = 0; i < len; i = i + 1) code = $fscanf(fd, "%h", exp_vec[i]);
            for (i = 0; i < len; i = i + 1) mask_vec[i] = 8'd1;
            if (flags[3]) begin
                for (i = 0; i < len; i = i + 1) code = $fscanf(fd, "%h", mask_vec[i]);
            end
            frame_allmask = 1;
            for (i = 0; i < len; i = i + 1) begin
                if (mask_vec[i] != 0) frame_allmask = 0;
                else mask_cnt = mask_cnt + 1;
            end
            if (frame_allmask) allmask_frames = allmask_frames + 1;

            cfg_N     <= cfgn;
            cfg_mode  <= mode;
            cfg_h     <= hcode;
            cfg_iters <= iters;
            start     <= 1'b1;
            sat_before = sat_cnt;
            for (i = 0; i < 8; i = i + 1) st_now[i] = 0;
            t1_frame_hit = 0;
            fork
                start_frame;
                drive_frame;
                collect_frame;
            join
            t1_frames = t1_frames + t1_frame_hit;

            if (have_prev && prev_ok_for_period) begin
                k = cyc_first - cyc_first_prev;
                if (per_min[prev_key] == 0 || k < per_min[prev_key]) per_min[prev_key] = k;
                if (k > per_max[prev_key]) per_max[prev_key] = k;
                per_sum[prev_key] = per_sum[prev_key] + k;
                per_cnt[prev_key] = per_cnt[prev_key] + 1;
            end

            // strict top-1, independent of the expected outputs
            if (!frame_allmask) begin
                in_am = -1; out_am = 0; in_mx = 0; out_mx = got_vec[0];
                for (i = 0; i < len; i = i + 1) begin
                    if (mask_vec[i] != 0 && (in_am < 0 || $signed(in_vec[i]) > in_mx)) begin
                        in_am = i; in_mx = $signed(in_vec[i]);
                    end
                    if (got_vec[i] > out_mx) begin
                        out_am = i; out_mx = got_vec[i];
                    end
                end
                if (in_am != out_am) begin
                    top1_miss = top1_miss + 1;
                    if (strict_top1)
                        $display("ERROR id=%0d: strict top-1 miss, argmax in=%0d out=%0d (N=%0d)", id, in_am, out_am, len);
                end
            end

            this_bad = 0;
            $fwrite(fo, "%0d", id);
            for (i = 0; i < len; i = i + 1) begin
                $fwrite(fo, " %02x", got_vec[i]);
                n_elem = n_elem + 1;
                if (got_vec[i] !== exp_vec[i]) begin
                    n_elem_bad = n_elem_bad + 1;
                    if (this_bad < 4)
                        $display("MISMATCH id=%0d i=%0d rtl=%0d golden=%0d (N=%0d mode=%0d h=%0d iters=%0d flags=%0d)",
                                 id, i, got_vec[i], exp_vec[i], len, mode, hcode, iters, flags);
                    this_bad = this_bad + 1;
                end
            end
            $fwrite(fo, "\n");
            n_vec = n_vec + 1;
            if (this_bad != 0) n_vec_bad = n_vec_bad + 1;

            cfgn_eff = (cfgn == 0) ? 1 : ((cfgn > 256) ? 256 : cfgn);
            exp_tlast_err = flags[2] || (len != cfgn_eff);
            @(negedge clk);
            if ((sat_cnt - sat_before) != exp_sat || err_sat !== (exp_sat != 0) || err_tlast !== exp_tlast_err) begin
                flag_errs = flag_errs + 1;
                $display("ERROR id=%0d: flags sat_cnt delta=%0d (exp %0d) err_sat=%b err_tlast=%b (exp %b)",
                         id, sat_cnt - sat_before, exp_sat, err_sat, err_tlast, exp_tlast_err);
            end
            sat_total = sat_total + exp_sat;

            cycles = cyc_last - cyc_first + 1;
            key = {mode[1:0], iters[2:0], 8'd0} + (len - 1);
            if ((flags & 3) == 0) begin
                if (cyc_cnt[key] == 0 || cycles < cyc_min[key]) cyc_min[key] = cycles;
                if (cycles > cyc_max[key]) cyc_max[key] = cycles;
                cyc_cnt[key] = cyc_cnt[key] + 1;
                for (i = 1; i < 7; i = i + 1) st_res[key*8 + i] = st_now[i];
            end
            prev_ok_for_period = ((flags & 3) == 0);
            prev_key = key;
            cyc_first_prev = cyc_first;
            have_prev = 1;

            code = $fscanf(fd, "%d", id);
        end

        repeat (4) @(posedge clk);
        $fclose(fd);
        $fclose(fo);

        for (key = 0; key < 8192; key = key + 1) begin
            if (cyc_cnt[key] != 0)
                $display("CYC mode=%0d iters=%0d len=%0d cyc_min=%0d cyc_max=%0d per_min=%0d per_max=%0d cnt=%0d s_load=%0d s_max=%0d s_exp=%0d s_sum=%0d s_recip=%0d s_out=%0d per_sum=%0d per_cnt=%0d",
                         key >> 11, (key >> 8) & 7, (key & 255) + 1, cyc_min[key], cyc_max[key],
                         per_min[key], per_max[key], cyc_cnt[key],
                         st_res[key*8+1], st_res[key*8+2], st_res[key*8+3], st_res[key*8+4], st_res[key*8+5], st_res[key*8+6],
                         per_sum[key], per_cnt[key]);
        end
`ifndef NETLIST
        for (k = 0; k < 4; k = k + 1) begin
            hit = 0;
            for (i = 0; i < (16 << k); i = i + 1) begin
                if (seg_hit[k*128 + i] != 0) hit = hit + 1;
            end
            $display("COVER pla h=%0d seg_hit=%0d seg_total=%0d", k, hit, 16 << k);
        end
        hit = 0;
        for (i = 0; i < 24; i = i + 1) begin
            if (z_hit[i] != 0) hit = hit + 1;
        end
        $display("COVER iexp z_hit=%0d z_total=24", hit);
        hit = 0;
        for (i = 0; i < 95; i = i + 1) begin
            if (dlut_hit[i] != 0) hit = hit + 1;
        end
        $display("COVER dlut d_hit=%0d d_total=95", hit);
        $display("COVER online renorm_events=%0d renorm_max_shift=%0d", renorm_cnt, renorm_max);
        $display("COVER clamp_events=%0d sat_events=%0d sat_cnt_port=%0d prot_events=%0d prot_events_mask=%0d mask_events=%0d allmask_frames=%0d nr_checks=%0d",
                 clamp_cnt, sat_total, sat_cnt, prot_cnt, prot_mask_cnt, mask_cnt, allmask_frames, nr_checks);
        if (EN_TOP1 != 0)
            $display("COVER top1 t1_frames=%0d t1_raise=%0d t1_lower=%0d t1_k_errs=%0d",
                     t1_frames, t1_raise, t1_lower, t1_k_errs);
`else
        $display("COVER sat_events=%0d sat_cnt_port=%0d", sat_total, sat_cnt);
`endif
        $display("SUMMARY vectors=%0d bad_vectors=%0d elems=%0d bad_elems=%0d acc_errs=%0d r_errs=%0d nr_fails=%0d flag_errs=%0d tlast_errs=%0d proto_errs=%0d top1_miss=%0d",
                 n_vec, n_vec_bad, n_elem, n_elem_bad, acc_errs, r_errs, nr_fails, flag_errs, tlast_errs, proto_errs,
                 top1_miss);
        if (n_vec != 0 && n_vec_bad == 0 && n_elem_bad == 0 && acc_errs == 0 && r_errs == 0 && nr_fails == 0 &&
            flag_errs == 0 && tlast_errs == 0 && proto_errs == 0 && t1_k_errs == 0 &&
            (!strict_top1 || top1_miss == 0))
            $display("RESULT: PASS");
        else
            $display("RESULT: FAIL");
        $finish;
    end
endmodule
