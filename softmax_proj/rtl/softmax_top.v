// ============================================================================
// softmax_top.v -- Softmax operator accelerator (course project, topic 13)
//
//   INT8 logits (S = 1/8)  ->  Q0.8 probabilities, safe softmax, N = 1..256
//   bit-exact with golden_model.softmax_fixed()
//
// Data flow (spec section 5):
//   s_axis -> in_buf -> max -> sub_clamp -> exp (PLA | i-exp) -> acc
//          -> recip (LOD + NR) -> requant (mul + round + sat) -> out_fifo -> m_axis
//
// FSM: IDLE -> LOAD -> MAX -> EXP -> SUM -> RECIP -> OUT -> IDLE
//   LOAD  : accept N beats, write in_buf, running max (max reduction overlaps LOAD)
//   MAX   : 1 cycle, max is final; clear acc, start the 2nd pass
//   EXP   : stream in_buf through sub_clamp/exp, accumulate (1 element / cycle)
//   SUM   : 1 cycle, acc is final; start the reciprocal unit
//   RECIP : LOD seed + iters x NR on the shared multiplier
//   OUT   : stream in_buf through sub_clamp/exp again, multiply by r on the
//           shared multiplier, round/saturate, push into the output FIFO
//
// Bonus (EN_ONLINE = 1, cfg_mode = 3): online single-pass softmax, base 2.
//   max and sum are both produced while loading (softmax_online_acc, renormalisation
//   by shifts), so the EXP pass is skipped: IDLE -> LOAD -> MAX -> SUM -> RECIP -> OUT.
//
// Parameters for single-route builds (design-space experiments):
//   FIX_MODE : -1 run-time cfg_mode, 0 PLA only, 1 i-exp only
//   FIX_H    : -1 run-time cfg_h, 0..3 fixed PLA step (other ROM tables trimmed)
// ============================================================================
module softmax_top #(
    parameter FIX_MODE     = -1,
    parameter FIX_H        = -1,
    parameter EN_ONLINE    = 0,               // 1: include the online base-2 softmax (cfg_mode = 3)
    parameter EN_MASK      = 0,               // 1: attention-mask datapath (s_axis_tuser, P1-3)
    parameter SEED_LUT     = 0,               // 1: mantissa-seed reciprocal (P1-4), NR iters 1~2
    parameter FIFO_AW      = 5,               // output FIFO depth 2^FIFO_AW
    parameter IN_BUF_STYLE = "distributed"
) (
    input  wire        clk,
    input  wire        rst_n,                 // synchronous, active low

    // configuration, sampled when a frame starts (IDLE & start)
    input  wire [9:0]  cfg_N,                 // vector length 1..256
    input  wire [1:0]  cfg_mode,              // 0: softmax-PLA  1: softmax-iexp  3: online base-2 (EN_ONLINE)  2: reserved
    input  wire [2:0]  cfg_h,                 // PLA step h = 2^-cfg_h, cfg_h = 0..3
    input  wire [2:0]  cfg_iters,             // Newton-Raphson iterations (2..4)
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
    input  wire        s_axis_tuser,          // attention mask (EN_MASK): 1=valid, 0=masked; ignored when EN_MASK=0

    // AXI4-Stream master: Q0.8 probabilities
    output wire [7:0]  m_axis_tdata,
    output wire        m_axis_tvalid,
    input  wire        m_axis_tready,
    output wire        m_axis_tlast
);
    localparam LM      = 4;                   // shared multiplier latency
    localparam EN_PLA  = (FIX_MODE != 1);
    localparam EN_IEXP = (FIX_MODE != 0);
    localparam [1:0] FIX_H_V = (FIX_H < 0) ? 2'd1 : FIX_H;
    localparam IB_DW   = (EN_MASK != 0) ? 9 : 8;   // in_buf stores {mask, x} when EN_MASK

    localparam [2:0] S_IDLE = 3'd0, S_LOAD = 3'd1, S_MAX = 3'd2, S_EXP = 3'd3,
                     S_SUM  = 3'd4, S_RECIP = 3'd5, S_OUT = 3'd6;

    reg [2:0] state;
    wire st_exp = (state == S_EXP);
    wire st_out = (state == S_OUT);

    // ------------------------------------------------------------------ cfg
    reg  [7:0] n_last_cfg;                    // cfg_N - 1 (clamped to 0..255)
    reg        mode_q;
    reg        on_q;
    reg  [1:0] h_q;
    reg  [2:0] iters_q;

    wire [7:0] n_last_c = (cfg_N == 10'd0)  ? 8'd0 :
                          (cfg_N > 10'd256) ? 8'd255 : (cfg_N[7:0] - 8'd1);
    wire       mode_r   = (FIX_MODE < 0) ? mode_q : (FIX_MODE == 1);
    wire [1:0] h_r      = (FIX_H < 0)    ? h_q    : FIX_H_V;
    wire       mode_on  = (EN_ONLINE != 0) & (FIX_MODE < 0) & on_q;   // online base-2 softmax

    // ------------------------------------------------------------------ LOAD
    reg  [7:0] wr_cnt;
    reg        wr_first;                      // next beat is element 0
    reg        wr_is_last;                    // next beat is element cfg_N-1 (registered compare)
    reg  [7:0] n_last;                        // index of the last element of this frame
    reg        any_valid;                     // P1-3: at least one unmasked element in this frame

    assign s_axis_tready = (state == S_LOAD);
    wire in_fire = s_axis_tvalid & s_axis_tready;
    wire in_end  = in_fire & (s_axis_tlast | wr_is_last);
    // attention mask (P1-3): tuser=1 valid, 0 masked.  EN_MASK=0 ties it to 1 so the
    // default build is bit-exact and resource-identical to the unmasked design.
    wire in_mask   = (EN_MASK != 0) ? s_axis_tuser : 1'b1;
    wire in_valid  = in_fire & in_mask;
    // "first element" for max/online must be the first *valid* beat when masking:
    // a masked beat 0 must not latch the running max.  EN_MASK=0 -> wr_first (unchanged).
    wire first_el  = (EN_MASK != 0) ? ~any_valid : wr_first;

    wire signed [7:0] x_max;
    softmax_max u_max (
        .clk(clk), .en(in_valid), .first(first_el),
        .din(s_axis_tdata), .max_q(x_max)
    );

    // ------------------------------------------------------- element issue
    // One element per cycle is read from in_buf in EXP and OUT.  In OUT the
    // issue is throttled by credits so that the output FIFO cannot overflow.
    reg               iss_run;
    reg  [7:0]        rd_cnt;
    reg               rd_is_last;             // rd_cnt == n_last (registered compare)
    reg  [FIFO_AW:0]  credit;                 // issued in OUT and not yet sent
    reg               v1, l1;

    wire credit_ok  = ~credit[FIFO_AW];       // credit < 2^FIFO_AW
    wire issue      = iss_run & (st_exp | (st_out & credit_ok));
    wire issue_last = rd_is_last;
    wire iss_out    = issue & st_out;

    wire [IB_DW-1:0] buf_q;
    wire [8:0] ib_wdata = {in_mask, s_axis_tdata};   // {mask, x}; EN_MASK=0 stores only x
    softmax_in_buf #(.AW(8), .DW(IB_DW), .RAM_STYLE(IN_BUF_STYLE)) u_in_buf (
        .clk(clk),
        .we(in_fire), .waddr(wr_cnt), .wdata(ib_wdata[IB_DW-1:0]),
        .re(issue),   .raddr(rd_cnt), .rdata(buf_q)
    );
    wire [7:0] buf_x    = buf_q[7:0];
    wire       buf_mask = (EN_MASK != 0) ? buf_q[8] : 1'b1;
    // masked element -> e_q=0; an all-masked frame (any_valid=0) forces every output 0.
    // EN_MASK=0 ties this to 1 so the default build is unchanged.
    wire       x_mask_eff = (EN_MASK != 0) ? (buf_mask & any_valid) : 1'b1;

    // ------------------------------------------------------------------ exp
    wire        e_vld, e_last;
    wire [16:0] e_q;
    softmax_exp_unit #(.EN_PLA(EN_PLA), .EN_IEXP(EN_IEXP), .EN_ONLINE(EN_ONLINE)) u_exp (
        .clk(clk), .rst_n(rst_n), .mode(mode_r), .on(mode_on), .h(h_r),
        .vld_i(v1), .last_i(l1), .x_mask(x_mask_eff), .x(buf_x), .x_max(x_max),
        .e_vld(e_vld), .e_last(e_last), .e_q(e_q)
    );

    // ------------------------------------------------------------------ acc
    reg [24:0] acc;                           // sum of e_q <= 256 * 65536 = 2^24

    // ------------------------------------------- online normaliser (bonus)
    wire        on_busy;
    wire [28:0] on_s20;
    generate
        if (EN_ONLINE) begin : g_online
            softmax_online_acc u_on (
                .clk(clk), .rst_n(rst_n),
                .en(in_valid & mode_on), .first(first_el), .din(s_axis_tdata), .max_q(x_max),
                .busy(on_busy), .s20(on_s20)
            );
        end else begin : g_noonline
            assign on_busy = 1'b0;
            assign on_s20  = 29'd0;
        end
    endgenerate
    // sum handed to the reciprocal unit.  EN_MASK: an all-masked online frame never
    // clears s20 (no valid beat), so force 0 when any_valid=0 (EN_MASK=0 path unchanged).
    wire [24:0] on_acc  = (EN_MASK != 0) ? (any_valid ? on_s20[28:4] : 25'd0) : on_s20[28:4];
    wire [24:0] acc_sel = mode_on ? on_acc : acc;

    // ------------------------------------------- recip + shared multiplier
    wire        recip_start = (state == S_SUM);
    wire        recip_done, recip_prot;
    wire [23:0] rm;                           // r - 1 (r = Q0.24 reciprocal)
    wire [24:0] recip_b;
    wire [49:0] mul_p;

    softmax_recip #(.LM(LM), .SEED_LUT(SEED_LUT)) u_recip (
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

    // ------------------------------------------------------------- out fifo
    softmax_out_fifo #(.DW(9), .AW(FIFO_AW)) u_fifo (
        .clk(clk), .rst_n(rst_n),
        .wr_en(rq_vld), .wr_data({rq_last, rq_q}),
        .m_valid(m_axis_tvalid), .m_ready(m_axis_tready),
        .m_data({m_axis_tlast, m_axis_tdata})
    );
    wire out_fire = m_axis_tvalid & m_axis_tready;

    // ------------------------------------------------------- control (reset)
    always @(posedge clk) begin
        if (!rst_n) begin
            state     <= S_IDLE;
            busy      <= 1'b0;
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

            if (rq_sat) begin
                err_sat <= 1'b1;
                if (sat_cnt != 16'hFFFF) sat_cnt <= sat_cnt + 16'd1;
            end

            case (state)
                S_IDLE: begin
                    if (start) begin
                        busy      <= 1'b1;
                        done      <= 1'b0;
                        err_sat   <= 1'b0;
                        err_tlast <= 1'b0;
                        state     <= S_LOAD;
                    end
                end
                S_LOAD: begin
                    if (in_end) begin
                        err_tlast <= (s_axis_tlast != wr_is_last);
                        state     <= S_MAX;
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
            n_last_cfg <= n_last_c;
            mode_q     <= cfg_mode[0];
            on_q       <= (cfg_mode == 2'b11);
            h_q        <= cfg_h[1:0];
            iters_q    <= cfg_iters;
            wr_cnt     <= 8'd0;
            wr_first   <= 1'b1;
            wr_is_last <= (n_last_c == 8'd0);
            any_valid  <= 1'b0;
        end
        if (in_fire) begin
            wr_cnt     <= wr_cnt + 8'd1;
            wr_first   <= 1'b0;
            wr_is_last <= ((wr_cnt + 8'd1) == n_last_cfg);
            if (in_end) n_last <= wr_cnt;
        end
        if (in_valid) any_valid <= 1'b1;

        if ((state == S_MAX) | ((state == S_RECIP) & recip_done)) begin
            rd_cnt     <= 8'd0;
            rd_is_last <= (n_last == 8'd0);
        end else if (issue) begin
            rd_cnt     <= rd_cnt + 8'd1;
            rd_is_last <= ((rd_cnt + 8'd1) == n_last);
        end

        if (state == S_MAX)
            acc <= 25'd0;
        else if (st_exp & e_vld)
            acc <= acc + {8'd0, e_q};
    end
endmodule
