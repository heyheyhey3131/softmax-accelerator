// ============================================================================
// tb_exp_unit.v -- unit test of softmax_exp_pla / softmax_exp_iexp
// Exhaustive over the whole operand domain n = -q_x = 0..4096 (every Q8.8
// value, not only the multiples of 32 that INT8 inputs can produce), for all
// four PLA step sizes and the i-exp route, plus the zero (clamp) flag.
// Expected values come from golden_model.exp_pla_int / exp_iexp_int.
// Record: mode h n zero expected      (decimal)
// ============================================================================
`timescale 1ns/1ps

module tb_exp_unit;
    reg clk = 1'b0, rst_n = 1'b0;
    always #2.5 clk = ~clk;

    reg  [1:0]  h = 2'd0;
    reg         pla_vi = 1'b0, iexp_vi = 1'b0, last_i = 1'b0, zero = 1'b0;
    reg  [12:0] n = 13'd0;
    wire        pla_vo, pla_lo, iexp_vo, iexp_lo;
    wire [16:0] pla_e, iexp_e;

    softmax_exp_pla u_pla (
        .clk(clk), .rst_n(rst_n), .h(h), .vld_i(pla_vi), .last_i(last_i), .u(13'd4096 - n), .zero(zero),
        .vld_o(pla_vo), .last_o(pla_lo), .e_q(pla_e));
    softmax_exp_iexp u_iexp (
        .clk(clk), .rst_n(rst_n), .vld_i(iexp_vi), .last_i(last_i), .n(n), .zero(zero),
        .vld_o(iexp_vo), .last_o(iexp_lo), .e_q(iexp_e));

    reg [8*400-1:0] stim_file;
    integer fd, code, mode, hh, nn, zz, ee, prev_h;
    integer pla_exp  [0:65535];
    integer iexp_exp [0:65535];
    integer pla_wr = 0, pla_rd = 0, iexp_wr = 0, iexp_rd = 0, errs = 0;

    always @(posedge clk) begin
        if (rst_n && pla_vo) begin
            if (pla_e !== pla_exp[pla_rd][16:0]) begin
                errs = errs + 1;
                if (errs < 10) $display("MISMATCH pla #%0d rtl=%0d golden=%0d", pla_rd, pla_e, pla_exp[pla_rd]);
            end
            pla_rd = pla_rd + 1;
        end
        if (rst_n && iexp_vo) begin
            if (iexp_e !== iexp_exp[iexp_rd][16:0]) begin
                errs = errs + 1;
                if (errs < 10) $display("MISMATCH iexp #%0d rtl=%0d golden=%0d", iexp_rd, iexp_e, iexp_exp[iexp_rd]);
            end
            iexp_rd = iexp_rd + 1;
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
        repeat (6) @(posedge clk);
        rst_n <= 1'b1;
        repeat (2) @(posedge clk);
        prev_h = -1;
        code = $fscanf(fd, "%d %d %d %d %d", mode, hh, nn, zz, ee);
        while (code == 5) begin
            if (hh != prev_h) begin            // h is static per frame: flush before changing it
                pla_vi <= 1'b0; iexp_vi <= 1'b0;
                repeat (10) @(posedge clk);
                h <= hh;
                prev_h = hh;
                @(posedge clk);
            end
            pla_vi  <= (mode == 0);
            iexp_vi <= (mode == 1);
            n       <= nn;
            zero    <= zz;
            if (mode == 0) begin pla_exp[pla_wr] = ee; pla_wr = pla_wr + 1; end
            else           begin iexp_exp[iexp_wr] = ee; iexp_wr = iexp_wr + 1; end
            @(posedge clk);
            code = $fscanf(fd, "%d %d %d %d %d", mode, hh, nn, zz, ee);
        end
        pla_vi <= 1'b0; iexp_vi <= 1'b0;
        repeat (20) @(posedge clk);
        $display("SUMMARY pla_checked=%0d/%0d iexp_checked=%0d/%0d errs=%0d", pla_rd, pla_wr, iexp_rd, iexp_wr, errs);
        if (errs == 0 && pla_rd == pla_wr && iexp_rd == iexp_wr && pla_wr + iexp_wr > 0) $display("RESULT: PASS");
        else $display("RESULT: FAIL");
        $finish;
    end
endmodule
