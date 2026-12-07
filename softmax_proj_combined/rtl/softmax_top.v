// ============================================================================
// softmax_top.v -- Softmax operator accelerator (course project, topic 13, v2)
//
//   INT8 logits (S = 1/8)  ->  Q0.8 probabilities, safe softmax, N = 1..256
//
// Supported exp & online routes (compile-time & run-time configurable):
//   cfg_mode = 0 : PLA (h in {1, 0.5, 0.25, 0.125}), bit-exact with golden_model.py
//   cfg_mode = 1 : I-BERT i-exp (ROM-free),          bit-exact with golden_model.py
//   cfg_mode = 2 : Direct 95-entry LUT (0 DSP, 2 cyc, EN_DIRECT_LUT=1 or FIX_MODE=2),
//                  bit-exact with golden_model.exp_pla_int(h=0.125) / golden_v2.py
//   cfg_mode = 3 : Single-pass Online Softmax:
//                    EN_ONLINE=1: legacy base-2 (2^(q/8)), bit-exact with golden_ext.py
//                    EN_ONLINE=2: v2 natural-base (e^(q/8)=2^k*M), bit-exact with golden_v2.py
//
// Reciprocal unit (USE_SEED_LUT):
//   0 : legacy LOD seed + NR (recommended iters=4, 42 cycles, golden_model.recip_int)
//   1 : v2 64x16-bit seed_m1 LUT + NR (iters=1: 12 cyc; iters=2: 22 cyc, golden_v2.recip_seed_scalar)
//
// Attention Mask (EN_MASK):
//   0 : unmasked (s_axis_tuser ignored, 8-bit in_buf, resource-identical to unmasked build)
//   1 : complete Attention Mask datapath (s_axis_tuser=1 valid / 0 masked, 9-bit in_buf,
//       masked elements excluded from max/acc/online and forced to 0; all-masked row -> prot=1, out=0)
//
// Strict top-1 (EN_TOP1):
//   0 : outputs are plain round-half-up, bit-exact with golden_model.py / golden_v2.py
//       (a near-tie row can collapse to one code, so the first-index argmax may move)
//   1 : softmax_top1 tie-break after requant, bit-exact with golden_top1.py: the first-index
//       argmax of the output is always the first maximum of the input.  The OUT pass issues
//       that element once more as a pilot (+1 cycle) and the tie-break adds one stage (+1 cycle).
//
// FSM: IDLE -> LOAD -> MAX -> EXP (skipped in online) -> SUM -> RECIP -> OUT -> IDLE
// ============================================================================
module softmax_top #(
    parameter FIX_MODE      = -1,             // -1: runtime cfg_mode; 0: PLA; 1: i-exp; 2: Direct LUT; 3: Online
    parameter FIX_H         = -1,             // -1: runtime cfg_h; 0..3: fixed PLA step
    parameter EN_ONLINE     = 0,              // 0: off; 1: legacy base-2; 2: v2 natural-base (e^(q/8)=2^k*M)
    parameter EN_DIRECT_LUT = 0,              // 1: include cfg_mode=2 Direct 95-entry LUT in runtime mode
    parameter USE_SEED_LUT  = 0,              // 0: legacy LOD seed; 1: v2 64x16-bit seed_m1 LUT
    parameter EN_MASK       = 0,              // 0: off; 1: Attention Mask datapath (s_axis_tuser)
    parameter EN_TOP1       = 0,              // 0: off; 1: strict top-1 tie-break (softmax_top1)
    parameter FIFO_AW       = 5,              // output FIFO depth 2^FIFO_AW
    parameter IN_BUF_STYLE  = "distributed"
) (
    input  wire        clk,
    input  wire        rst_n,                 // synchronous, active low

    // configuration, sampled when a frame starts (IDLE & start)
    input  wire [9:0]  cfg_N,                 // vector length 1..256
    input  wire [1:0]  cfg_mode,              // 0: PLA, 1: i-exp, 2: Direct LUT, 3: online
    input  wire [2:0]  cfg_h,                 // PLA step h = 2^-cfg_h, cfg_h = 0..3
    input  wire [2:0]  cfg_iters,             // Newton-Raphson iterations
    input  wire        start,                 // level sensitive in IDLE
    output reg         busy,
    output reg         done,                  // set with the last output beat, cleared by start
    output reg         err_sat,               // an output of this frame saturated (256 -> 255)
    output reg         err_tlast,             // s_axis_tlast position != cfg_N (early / missing)
    output reg  [15:0] sat_cnt,               // saturation events since reset

    // AXI4-Stream slave: INT8 logits
    input  wire [7:0]  s_axis_tdata,
    input  wire        s_axis_tvalid,
    output wire        s_axis_tready,
    input  wire        s_axis_tlast,
    input  wire        s_axis_tuser,          // Attention Mask (EN_MASK=1): 1=valid, 0=masked

    // AXI4-Stream master: Q0.8 probabilities
    output wire [7:0]  m_axis_tdata,
    output wire        m_axis_tvalid,
    input  wire        m_axis_tready,
    output wire        m_axis_tlast
);
    localparam LM          = 4;               // shared multiplier latency
    localparam EN_PLA      = (FIX_MODE == -1) || (FIX_MODE == 0);
    localparam EN_IEXP     = (FIX_MODE == -1) || (FIX_MODE == 1);
    localparam EN_DLUT     = (FIX_MODE == 2)  || ((FIX_MODE == -1) && (EN_DIRECT_LUT != 0));
    localparam EN_ON_B2    = (EN_ONLINE == 1) && ((FIX_MODE == -1) || (FIX_MODE == 3));
    localparam EN_ON_NAT   = (EN_ONLINE == 2) && ((FIX_MODE == -1) || (FIX_MODE == 3));
    localparam EN_ANY_ON   = EN_ON_B2 || EN_ON_NAT;
    localparam EN_EXP_UNIT = EN_PLA || EN_IEXP || EN_DLUT || EN_ON_B2;
    localparam IB_DW       = (EN_MASK != 0) ? 9 : 8;
    localparam [1:0] FIX_MODE_V = (FIX_MODE < 0) ? 2'd0 : FIX_MODE;
    localparam [1:0] FIX_H_V    = (FIX_H < 0)    ? 2'd1 : FIX_H;

    localparam [2:0] S_IDLE = 3'd0, S_LOAD = 3'd1, S_MAX = 3'd2, S_EXP = 3'd3,
                     S_SUM  = 3'd4, S_RECIP = 3'd5, S_OUT = 3'd6;

    reg [2:0] state;
    wire st_exp = (state == S_EXP);
    wire st_out = (state == S_OUT);

    // ------------------------------------------------------------------ cfg
    reg  [7:0] n_last_cfg;                    // cfg_N - 1 (clamped to 0..255)
    reg  [1:0] mode_full_q;
    reg  [1:0] h_q;
    reg  [2:0] iters_q;

    wire [7:0] n_last_c    = (cfg_N == 10'd0)  ? 8'd0 :
                             (cfg_N > 10'd256) ? 8'd255 : (cfg_N[7:0] - 8'd1);
    wire [1:0] cur_mode    = (FIX_MODE < 0) ? mode_full_q : FIX_MODE_V;
    wire       mode_r      = EN_IEXP   & (cur_mode == 2'd1);
    wire       mode_dlut   = EN_DLUT   & (cur_mode == 2'd2);
    wire       mode_on     = EN_ANY_ON & (cur_mode == 2'd3);
    wire       mode_on_b2  = EN_ON_B2  & mode_on;
    wire       mode_on_nat = EN_ON_NAT & mode_on;
    wire [1:0] h_r         = (FIX_H < 0) ? h_q : FIX_H_V;

    // ------------------------------------------------------------------ LOAD
    reg  [7:0] wr_cnt;
    reg        wr_first;                      // next beat is element 0
    reg        wr_is_last;                    // next beat is element cfg_N-1 (registered compare)
    reg  [7:0] n_last;                        // index of the last element of this frame
    reg        any_valid;                     // EN_MASK: >= 1 unmasked element seen in this frame
    (* max_fanout = 1, keep = "true" *)
    reg        s_tready_r;                    // dedicated low-fanout output copy of (state == S_LOAD)

    assign s_axis_tready = s_tready_r;
    wire in_fire  = s_axis_tvalid & (state == S_LOAD);
    wire in_end   = in_fire & (s_axis_tlast | wr_is_last);
    wire in_mask  = (EN_MASK != 0) ? s_axis_tuser : 1'b1;
    wire in_valid = in_fire & in_mask;
    wire first_el = (EN_MASK != 0) ? ~any_valid : wr_first;

    wire signed [7:0] x_max;
    softmax_max u_max (
        .clk(clk), .en(in_valid), .first(first_el),
        .din(s_axis_tdata), .max_q(x_max)
    );

    // ------------------------------------------------------- element issue
    reg               iss_run;
    reg  [7:0]        rd_cnt;
    reg               rd_is_last;             // rd_cnt == n_last (registered compare)
    reg  [FIFO_AW:0]  credit;                 // issued in OUT and not yet sent
    reg               v1, l1;

    wire       t1_pilot;                      // EN_TOP1: the next OUT issue is the pilot
    wire [7:0] t1_m_idx;                      // EN_TOP1: index of the first maximum

    wire credit_ok  = ~credit[FIFO_AW];       // credit < 2^FIFO_AW
    wire issue      = iss_run & (st_exp | (st_out & credit_ok));
    wire issue_last = rd_is_last;
    wire iss_out    = issue & st_out & ~t1_pilot;
    wire pilot_iss  = issue & t1_pilot;

    wire [IB_DW-1:0] buf_q;
    wire [8:0]       ib_wdata = {in_mask, s_axis_tdata};
    softmax_in_buf #(.AW(8), .DW(IB_DW), .RAM_STYLE(IN_BUF_STYLE)) u_in_buf (
        .clk(clk),
        .we(in_fire), .waddr(wr_cnt), .wdata(ib_wdata[IB_DW-1:0]),
        .re(issue),   .raddr(rd_cnt), .rdata(buf_q)
    );
    wire [7:0] buf_x      = buf_q[7:0];
    wire       buf_mask   = (EN_MASK != 0) ? buf_q[8] : 1'b1;
    wire       x_mask_eff = (EN_MASK != 0) ? (buf_mask & any_valid) : 1'b1;

    // ------------------------------------------------------------------ exp
    wire        exp_e_vld, exp_e_last;
    wire [16:0] exp_e_q;
    generate
        if (EN_EXP_UNIT) begin : g_exp
            softmax_exp_unit #(
                .EN_PLA(EN_PLA), .EN_IEXP(EN_IEXP), .EN_DLUT(EN_DLUT), .EN_ONLINE(EN_ON_B2 ? 1 : 0)
            ) u_exp (
                .clk(clk), .rst_n(rst_n), .mode(mode_r), .dlut(mode_dlut), .on(mode_on_b2), .h(h_r),
                .vld_i(v1 & ~mode_on_nat), .last_i(l1), .x_mask(x_mask_eff), .x(buf_x), .x_max(x_max),
                .e_vld(exp_e_vld), .e_last(exp_e_last), .e_q(exp_e_q)
            );
        end else begin : g_noexp
            assign exp_e_vld  = 1'b0;
            assign exp_e_last = 1'b0;
            assign exp_e_q    = 17'd0;
        end
    endgenerate

    // ------------------------------------------------------------------ acc
    reg [24:0] acc;                           // sum of e_q <= 256 * 65536 = 2^24

    // ------------------------------------------- online normaliser (base-2 or natural-base)
    wire        on_busy;
    wire [28:0] on_s20;
    wire        nat_e_vld, nat_e_last;
    wire [16:0] nat_e_q;
    generate
        if (EN_ON_B2) begin : g_online
            softmax_online_acc u_on (
                .clk(clk), .rst_n(rst_n),
                .en(in_valid & mode_on_b2), .first(first_el), .din(s_axis_tdata), .max_q(x_max),
                .busy(on_busy), .s20(on_s20)
            );
            assign nat_e_vld  = 1'b0;
            assign nat_e_last = 1'b0;
            assign nat_e_q    = 17'd0;
        end else if (EN_ON_NAT) begin : g_online_nat
            softmax_online_nat u_on_nat (
                .clk(clk), .rst_n(rst_n),
                .en(in_valid & mode_on_nat), .first(first_el), .din(s_axis_tdata),
                .busy(on_busy), .s20(on_s20),
                .out_sel(st_out), .out_vld_i(v1 & mode_on_nat), .out_last_i(l1),
                .out_mask_i(x_mask_eff), .out_din(buf_x),
                .out_vld_o(nat_e_vld), .out_last_o(nat_e_last), .out_e_q(nat_e_q)
            );
        end else begin : g_noonline
            assign on_busy    = 1'b0;
            assign on_s20     = 29'd0;
            assign nat_e_vld  = 1'b0;
            assign nat_e_last = 1'b0;
            assign nat_e_q    = 17'd0;
        end
    endgenerate

    wire        e_vld   = mode_on_nat ? nat_e_vld  : exp_e_vld;
    wire        e_last  = mode_on_nat ? nat_e_last : exp_e_last;
    wire [16:0] e_q     = mode_on_nat ? nat_e_q    : exp_e_q;
    // Registered into acc during S_MAX (when mode_on & !on_busy) so u_recip sees a pure FF
    // with zero mode_on/any_valid combinational mux ahead of LOD/seed lookup.
    wire [24:0] acc_sel = acc;

    // ------------------------------------------- recip + shared multiplier
    wire        recip_start = (state == S_SUM);
    wire        recip_done, recip_prot;
    wire [23:0] rm;                           // r - 1 (r = Q0.24 reciprocal)
    wire [24:0] recip_b;
    wire [49:0] mul_p;

    softmax_recip #(.LM(LM), .USE_SEED_LUT(USE_SEED_LUT)) u_recip (
        .clk(clk), .rst_n(rst_n),
        .start(recip_start), .acc(acc_sel), .iters(iters_q),
        .done(recip_done), .rm(rm), .prot(recip_prot),
        .mul_b(recip_b), .mul_p(mul_p)
    );

    wire [24:0] mul_b = st_out ? {8'd0, e_q} : recip_b;
    softmax_mul25 u_mul (.clk(clk), .am1(rm), .b(mul_b), .rnd(st_out), .p(mul_p));

    // -------------------------------------------------------------- requant
    reg  [LM-1:0] mv, ml;                     // valid / last along the multiplier
    wire          rq_vld, rq_last, rq_sat;
    wire [7:0]    rq_q;

    softmax_requant u_requant (
        .clk(clk), .rst_n(rst_n),
        .vld_i(mv[LM-1]), .last_i(ml[LM-1]), .p(mul_p),
        .vld_o(rq_vld), .last_o(rq_last), .q(rq_q), .sat(rq_sat)
    );

    // ---------------------------------------------- strict top-1 (EN_TOP1)
    // m_idx follows the update condition of softmax_max, so it is the index of the first
    // maximum.  The first element issued in OUT is that element again (pilot): it runs
    // through the same exp / multiplier / requant path, is not written to the FIFO and
    // takes no credit, and tells softmax_top1 the code of the maximum before element 0.
    wire       t1_start = (state == S_RECIP) & recip_done;
    wire       t1_en    = (EN_MASK != 0) ? any_valid : 1'b1;
    wire       t1_pilot_rq;                   // the token at the requant output is the pilot
    wire       fx_vld, fx_last;
    wire [7:0] fx_q;
    generate
        if (EN_TOP1 != 0) begin : g_top1
            reg [7:0] m_idx;
            reg       pilot_pend;
            always @(posedge clk) begin
                if (in_valid & (first_el | ($signed(s_axis_tdata) > x_max))) m_idx <= wr_cnt;
            end
            always @(posedge clk) begin
                if (!rst_n)        pilot_pend <= 1'b0;
                else if (t1_start) pilot_pend <= 1'b1;
                else if (issue)    pilot_pend <= 1'b0;
            end
            assign t1_pilot = pilot_pend;
            assign t1_m_idx = m_idx;

            softmax_top1 u_top1 (
                .clk(clk), .rst_n(rst_n),
                .start(t1_start), .en(t1_en), .m_idx(m_idx),
                .vld_i(mv[LM-1]), .p_frac(mul_p[31:26]),
                .rq_vld(rq_vld), .rq_last(rq_last), .rq_q(rq_q),
                .pilot(t1_pilot_rq), .vld_o(fx_vld), .last_o(fx_last), .q_o(fx_q)
            );
        end else begin : g_notop1
            assign t1_pilot    = 1'b0;
            assign t1_m_idx    = 8'd0;
            assign t1_pilot_rq = 1'b0;
            assign fx_vld      = rq_vld;
            assign fx_last     = rq_last;
            assign fx_q        = rq_q;
        end
    endgenerate

    // ------------------------------------------------------------- out fifo
    softmax_out_fifo #(.DW(9), .AW(FIFO_AW)) u_fifo (
        .clk(clk), .rst_n(rst_n),
        .wr_en(fx_vld), .wr_data({fx_last, fx_q}),
        .m_valid(m_axis_tvalid), .m_ready(m_axis_tready),
        .m_data({m_axis_tlast, m_axis_tdata})
    );
    wire out_fire = m_axis_tvalid & m_axis_tready;

    // ------------------------------------------------------- control (reset)
    always @(posedge clk) begin
        if (!rst_n) begin
            state      <= S_IDLE;
            s_tready_r <= 1'b0;
            busy       <= 1'b0;
            done      <= 1'b0;
            err_sat   <= 1'b0;
            err_tlast <= 1'b0;
            sat_cnt   <= 16'd0;
            iss_run   <= 1'b0;
            credit    <= {(FIFO_AW+1){1'b0}};
            v1        <= 1'b0;
            l1        <= 1'b0;
            mv        <= {LM{1'b0}};
            ml        <= {LM{1'b0}};
        end else begin
            v1 <= issue;
            l1 <= issue & issue_last;
            mv <= {mv[LM-2:0], st_out & e_vld};
            ml <= {ml[LM-2:0], st_out & e_vld & e_last};

            if (issue & issue_last) iss_run <= 1'b0;

            if (iss_out & ~out_fire)      credit <= credit + 1'b1;
            else if (~iss_out & out_fire) credit <= credit - 1'b1;

            if (rq_sat & ~t1_pilot_rq) begin
                err_sat <= 1'b1;
                if (sat_cnt != 16'hFFFF) sat_cnt <= sat_cnt + 16'd1;
            end

            case (state)
                S_IDLE: begin
                    if (start) begin
                        busy       <= 1'b1;
                        done       <= 1'b0;
                        err_sat    <= 1'b0;
                        err_tlast  <= 1'b0;
                        s_tready_r <= 1'b1;
                        state      <= S_LOAD;
                    end
                end
                S_LOAD: begin
                    if (in_end) begin
                        err_tlast  <= (s_axis_tlast != wr_is_last);
                        s_tready_r <= 1'b0;
                        state      <= S_MAX;
                    end
                end
                S_MAX: begin
                    if (mode_on) begin
                        if (!on_busy) state <= S_SUM;     // online: sum is ready, no EXP pass
                    end else begin
                        iss_run <= 1'b1;
                        state   <= S_EXP;
                    end
                end
                S_EXP: begin
                    if (e_vld & e_last) state <= S_SUM;
                end
                S_SUM: begin
                    state <= S_RECIP;
                end
                S_RECIP: begin
                    if (recip_done) begin
                        iss_run <= 1'b1;
                        state   <= S_OUT;
                    end
                end
                S_OUT: begin
                    if (out_fire & m_axis_tlast) begin
                        busy  <= 1'b0;
                        done  <= 1'b1;
                        state <= S_IDLE;
                    end
                end
                default: state <= S_IDLE;
            endcase
        end
    end

    // --------------------------------------------------- datapath (no reset)
    always @(posedge clk) begin
        if ((state == S_IDLE) & start) begin
            n_last_cfg  <= n_last_c;
            mode_full_q <= cfg_mode;
            h_q         <= cfg_h[1:0];
            iters_q     <= cfg_iters;
            wr_cnt      <= 8'd0;
            wr_first    <= 1'b1;
            wr_is_last  <= (n_last_c == 8'd0);
            any_valid   <= 1'b0;
        end
        if (in_fire) begin
            wr_cnt     <= wr_cnt + 8'd1;
            wr_first   <= 1'b0;
            wr_is_last <= ((wr_cnt + 8'd1) == n_last_cfg);
            if (in_end) n_last <= wr_cnt;
        end
        if (in_valid) any_valid <= 1'b1;

        if ((state == S_MAX) | pilot_iss) begin
            rd_cnt     <= 8'd0;
            rd_is_last <= (n_last == 8'd0);
        end else if ((state == S_RECIP) & recip_done) begin
            rd_cnt     <= (EN_TOP1 != 0) ? t1_m_idx : 8'd0;
            rd_is_last <= (EN_TOP1 != 0) ? 1'b0 : (n_last == 8'd0);
        end else if (issue) begin
            rd_cnt     <= rd_cnt + 8'd1;
            rd_is_last <= ((rd_cnt + 8'd1) == n_last);
        end

        if (state == S_MAX)
            acc <= (mode_on & ((EN_MASK != 0) ? any_valid : 1'b1)) ? on_s20[28:4] : 25'd0;
        else if (st_exp & e_vld)
            acc <= acc + {8'd0, e_q};
    end
endmodule
