// ============================================================================
// tb_exp_unit.v -- unit test of softmax_exp_pla / softmax_exp_iexp / softmax_exp_lut
// Exhaustive over:
//   - PLA & i-exp: entire Q8.8 operand domain n = -q_x = 0..4096 x 4 h steps + clamp
//   - Direct LUT : all 256 INT8 differences d = x_max - x in 0..255
// Record: mode h n zero expected      (decimal)
//   mode = 0: PLA, mode = 1: i-exp, mode = 2: Direct 95-entry LUT (n = d in 0..255)
// ============================================================================
`timescale 1ns/1ps

module tb_exp_unit;
    reg clk = 1'b0, rst_n = 1'b0;
    always #2.5 clk = ~clk;

    reg  [1:0]  h = 2'd0;
    reg         pla_vi = 1'b0, iexp_vi = 1'b0, dlut_vi = 1'b0, last_i = 1'b0, zero = 1'b0;
    reg  [12:0] n = 13'd0;
    reg  signed [7:0] dx_max = 8'sd0;
    reg  signed [7:0] dx_val = 8'sd0;
    wire        pla_vo, pla_lo, iexp_vo, iexp_lo, dlut_vo, dlut_lo;
    wire [16:0] pla_e, iexp_e, dlut_e;

    softmax_exp_pla u_pla (
        .clk(clk), .rst_n(rst_n), .h(h), .vld_i(pla_vi), .last_i(last_i), .u(13'd4096 - n), .zero(zero),
        .vld_o(pla_vo), .last_o(pla_lo), .e_q(pla_e));
    softmax_exp_iexp u_iexp (
        .clk(clk), .rst_n(rst_n), .vld_i(iexp_vi), .last_i(last_i), .n(n), .zero(zero),
        .vld_o(iexp_vo), .last_o(iexp_lo), .e_q(iexp_e));
    softmax_exp_lut u_dlut (
        .clk(clk), .rst_n(rst_n), .vld_i(dlut_vi), .last_i(last_i), .zero_i(zero), .x(dx_val), .x_max(dx_max),
        .vld_o(dlut_vo), .last_o(dlut_lo), .e_q(dlut_e));

    reg [8*400-1:0] stim_file;
    integer fd, code, mode, hh, nn, zz, ee, prev_h;
    integer pla_exp  [0:65535];
    integer iexp_exp [0:65535];
    integer dlut_exp [0:1023];
    integer pla_wr = 0, pla_rd = 0, iexp_wr = 0, iexp_rd = 0, dlut_wr = 0, dlut_rd = 0, errs = 0;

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
        if (rst_n && dlut_vo) begin
            if (dlut_e !== dlut_exp[dlut_rd][16:0]) begin
                errs = errs + 1;
                if (errs < 10) $display("MISMATCH dlut #%0d rtl=%0d golden=%0d", dlut_rd, dlut_e, dlut_exp[dlut_rd]);
            end
            dlut_rd = dlut_rd + 1;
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
            if (mode == 0 && hh != prev_h) begin
                pla_vi <= 1'b0; iexp_vi <= 1'b0; dlut_vi <= 1'b0;
                repeat (10) @(posedge clk);
                h <= hh;
                prev_h = hh;
                @(posedge clk);
            end
            pla_vi  <= (mode == 0);
            iexp_vi <= (mode == 1);
            dlut_vi <= (mode == 2);
            n       <= nn;
            zero    <= zz;
            if (mode == 2) begin
                // realize exact d = dx_max - dx_val = nn in [0, 255] via INT8 pair (127, 127-nn)
                dx_max <= 8'sd127;
                dx_val <= 8'sd127 - nn[7:0];
                dlut_exp[dlut_wr] = ee;
                dlut_wr = dlut_wr + 1;
            end else if (mode == 0) begin
                pla_exp[pla_wr] = ee; pla_wr = pla_wr + 1;
            end else begin
                iexp_exp[iexp_wr] = ee; iexp_wr = iexp_wr + 1;
            end
            @(posedge clk);
            code = $fscanf(fd, "%d %d %d %d %d", mode, hh, nn, zz, ee);
        end
        pla_vi <= 1'b0; iexp_vi <= 1'b0; dlut_vi <= 1'b0;
        repeat (20) @(posedge clk);
        $display("SUMMARY pla_checked=%0d/%0d iexp_checked=%0d/%0d dlut_checked=%0d/%0d errs=%0d",
                 pla_rd, pla_wr, iexp_rd, iexp_wr, dlut_rd, dlut_wr, errs);
        if (errs == 0 && pla_rd == pla_wr && iexp_rd == iexp_wr && dlut_rd == dlut_wr && pla_wr + iexp_wr + dlut_wr > 0)
            $display("RESULT: PASS");
        else
            $display("RESULT: FAIL");
        $finish;
    end
endmodule
