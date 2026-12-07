// ============================================================================
// tb_top1.v -- unit test of softmax_requant + softmax_top1 (EN_TOP1 tie-break)
//
// Drives arbitrary 50-bit products (not only softmax rows) with random gaps:
// the pilot (product of element m_idx) first, then elements 0 .. n-1.
// Checks: outputs == golden_top1.top1_fix_p(), exactly one pilot per frame,
// tlast position, and -- independent of the expected values -- that the
// first-index argmax of the outputs is m_idx whenever en = 1.
// Record: n m_idx en / n products (hex) / n expected codes (hex)
// ============================================================================
`timescale 1ns/1ps

module tb_top1;
    reg clk = 1'b0, rst_n = 1'b0;
    always #2.5 clk = ~clk;

    reg         start = 1'b0, en = 1'b1, vld_i = 1'b0, last_i = 1'b0;
    reg  [7:0]  m_idx = 8'd0;
    reg  [49:0] p = 50'd0;
    wire        rq_vld, rq_last, rq_sat, pilot, vld_o, last_o;
    wire [7:0]  rq_q, q_o;

    softmax_requant u_rq (
        .clk(clk), .rst_n(rst_n), .vld_i(vld_i), .last_i(last_i), .p(p),
        .vld_o(rq_vld), .last_o(rq_last), .q(rq_q), .sat(rq_sat));
    softmax_top1 u_t1 (
        .clk(clk), .rst_n(rst_n), .start(start), .en(en), .m_idx(m_idx),
        .vld_i(vld_i), .p_frac(p[31:26]),
        .rq_vld(rq_vld), .rq_last(rq_last), .rq_q(rq_q),
        .pilot(pilot), .vld_o(vld_o), .last_o(last_o), .q_o(q_o));

    reg [8*400-1:0] stim_file;
    integer fd, code, n, mi, eni, i, seed, am, mx;
    integer frames = 0, elems = 0, errs = 0, am_errs = 0, proto_errs = 0, fixed_frames = 0, fixed_elems = 0;
    integer got_n = 0, pilots = 0, changed;
    reg [49:0] pv [0:255];
    reg [7:0]  ev [0:255];
    reg [7:0]  gv [0:255];
    reg [7:0]  bq;

    always @(posedge clk) begin
        if (rst_n && pilot) pilots = pilots + 1;
        if (rst_n && vld_o) begin
            if (got_n < 256) gv[got_n] = q_o;
            if (last_o !== (got_n == n - 1)) proto_errs = proto_errs + 1;
            got_n = got_n + 1;
        end
    end

    initial begin
        if (!$value$plusargs("STIM=%s", stim_file)) begin
            $display("ERROR: +STIM missing"); $finish;
        end
        fd = $fopen(stim_file, "r");
        if (fd == 0) begin
            $display("ERROR: cannot open stimulus"); $finish;
        end
        seed = 20261201;
        repeat (6) @(posedge clk);
        rst_n <= 1'b1;
        repeat (2) @(posedge clk);

        code = $fscanf(fd, "%d %d %d", n, mi, eni);
        while (code == 3) begin
            for (i = 0; i < n; i = i + 1) code = $fscanf(fd, "%h", pv[i]);
            for (i = 0; i < n; i = i + 1) code = $fscanf(fd, "%h", ev[i]);
            got_n = 0;
            pilots = 0;
            start <= 1'b1;
            en    <= eni[0];
            m_idx <= mi[7:0];
            @(posedge clk);
            start <= 1'b0;
            for (i = -1; i < n; i = i + 1) begin
                while (($random(seed) & 3) == 0) begin
                    vld_i <= 1'b0;
                    @(posedge clk);
                end
                vld_i  <= 1'b1;
                p      <= (i < 0) ? pv[mi] : pv[i];
                last_i <= (i == n - 1);
                @(posedge clk);
            end
            vld_i  <= 1'b0;
            last_i <= 1'b0;
            repeat (4) @(posedge clk);

            if (got_n != n || pilots != 1) begin
                proto_errs = proto_errs + 1;
                $display("ERROR frame %0d: outputs=%0d (n=%0d) pilots=%0d", frames, got_n, n, pilots);
            end
            changed = 0;
            am = 0; mx = gv[0];
            for (i = 0; i < n; i = i + 1) begin
                elems = elems + 1;
                if (gv[i] !== ev[i]) begin
                    errs = errs + 1;
                    if (errs < 10) $display("MISMATCH frame %0d i=%0d rtl=%0d golden=%0d (n=%0d m=%0d en=%0d)",
                                            frames, i, gv[i], ev[i], n, mi, eni);
                end
                bq = (|pv[i][49:40]) ? 8'hFF : pv[i][39:32];
                if (gv[i] !== bq) begin
                    changed = 1;
                    fixed_elems = fixed_elems + 1;
                end
                if (gv[i] > mx) begin
                    am = i; mx = gv[i];
                end
            end
            fixed_frames = fixed_frames + changed;
            if (eni != 0 && am != mi) begin
                am_errs = am_errs + 1;
                if (am_errs < 10) $display("ERROR frame %0d: argmax=%0d, expected m_idx=%0d", frames, am, mi);
            end
            frames = frames + 1;
            code = $fscanf(fd, "%d %d %d", n, mi, eni);
        end
        $fclose(fd);
        $display("INFO top1 unit: tie-broken frames=%0d, changed elements=%0d", fixed_frames, fixed_elems);
        $display("SUMMARY top1_frames=%0d top1_elems=%0d top1_errs=%0d argmax_errs=%0d proto_errs=%0d",
                 frames, elems, errs, am_errs, proto_errs);
        if (frames > 0 && errs == 0 && am_errs == 0 && proto_errs == 0) $display("RESULT: PASS");
        else $display("RESULT: FAIL");
        $finish;
    end
endmodule
