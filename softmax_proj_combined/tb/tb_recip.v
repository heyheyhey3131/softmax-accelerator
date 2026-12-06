// ============================================================================
// tb_recip.v -- unit test of softmax_recip + softmax_mul25
// Supports both legacy LOD (USE_SEED_LUT=0) and v2 32-entry seed LUT (USE_SEED_LUT=1).
// Record: acc iters exp_r exp_prot   (decimal)
// ============================================================================
`timescale 1ns/1ps

module tb_recip;
    parameter USE_SEED_LUT = 0;

    reg clk = 1'b0, rst_n = 1'b0;
    always #2.5 clk = ~clk;

    reg         start = 1'b0;
    reg  [24:0] acc = 25'd0;
    reg  [2:0]  iters = 3'd4;
    wire        done, prot;
    wire [23:0] rm;
    wire [24:0] r = {1'b0, rm} + 25'd1;
    wire [24:0] recip_b;
    wire [49:0] mul_p;

    reg         mul_test = 1'b0;
    reg  [23:0] ta = 24'd0;
    reg  [24:0] tb = 25'd0;
    reg         trnd = 1'b0;
    wire [23:0] mul_a = mul_test ? ta : rm;
    wire [24:0] mul_b = mul_test ? tb : recip_b;
    wire        mul_r = mul_test & trnd;

    softmax_recip #(.LM(4), .USE_SEED_LUT(USE_SEED_LUT)) u_recip (
        .clk(clk), .rst_n(rst_n), .start(start), .acc(acc), .iters(iters),
        .done(done), .rm(rm), .prot(prot), .mul_b(recip_b), .mul_p(mul_p));
    softmax_mul25 u_mul (.clk(clk), .am1(mul_a), .b(mul_b), .rnd(mul_r), .p(mul_p));

    reg [8*400-1:0] stim_file;
    integer fd, code, a_i, it_i, r_i, p_i, n = 0, errs = 0, cyc = 0, t0 = 0, i, seed;
    integer lat_min = 0, lat_max = 0, lat1_min = 0, lat1_max = 0, lat_ref_it;
    always @(posedge clk) cyc <= cyc + 1;

    reg [49:0] exp_p [0:4];
    reg        exp_v [0:4];
    integer mul_n = 0, mul_errs = 0, pj;

    initial begin
        lat_ref_it = (USE_SEED_LUT != 0) ? 2 : 4;
        if (!$value$plusargs("STIM=%s", stim_file)) begin
            $display("ERROR: +STIM missing"); $finish;
        end
        fd = $fopen(stim_file, "r");
        if (fd == 0) begin
            $display("ERROR: cannot open stimulus"); $finish;
        end
        for (i = 0; i < 5; i = i + 1) exp_v[i] = 1'b0;
        repeat (6) @(posedge clk);
        rst_n <= 1'b1;
        repeat (2) @(posedge clk);

        code = $fscanf(fd, "%d %d %d %d", a_i, it_i, r_i, p_i);
        while (code == 4) begin
            acc   <= a_i;
            iters <= it_i;
            start <= 1'b1;
            @(posedge clk);
            t0 = cyc;
            start <= 1'b0;
            @(posedge clk);
            while (!done) @(posedge clk);
            if (r !== r_i[24:0] || prot !== p_i[0]) begin
                errs = errs + 1;
                if (errs < 10) $display("MISMATCH acc=%0d iters=%0d rtl r=%0d prot=%b golden r=%0d prot=%0d",
                                        a_i, it_i, r, prot, r_i, p_i);
            end
            if (it_i == lat_ref_it) begin
                if (lat_min == 0 || (cyc - t0) < lat_min) lat_min = cyc - t0;
                if ((cyc - t0) > lat_max) lat_max = cyc - t0;
            end
            if (it_i == 1) begin
                if (lat1_min == 0 || (cyc - t0) < lat1_min) lat1_min = cyc - t0;
                if ((cyc - t0) > lat1_max) lat1_max = cyc - t0;
            end
            n = n + 1;
            code = $fscanf(fd, "%d %d %d %d", a_i, it_i, r_i, p_i);
        end
        if (USE_SEED_LUT != 0)
            $display("INFO recip(USE_SEED_LUT=1) latency (start->done): iters=1 %0d..%0d cyc, iters=2 %0d..%0d cyc",
                     lat1_min, lat1_max, lat_min, lat_max);
        else
            $display("INFO recip(USE_SEED_LUT=0) latency (start->done, iters=%0d): min=%0d max=%0d cycles",
                     lat_ref_it, lat_min, lat_max);

        mul_test <= 1'b1;
        seed = 20261201;
        for (i = 0; i < 20000; i = i + 1) begin
            case (i)
                0: begin ta <= 24'hFFFFFF; tb <= 25'h1FFFFFF; trnd <= 1'b1; end
                1: begin ta <= 24'hFFFFFF; tb <= 25'h1000000; trnd <= 1'b0; end
                2: begin ta <= 24'h000000; tb <= 25'h1FFFFFF; trnd <= 1'b1; end
                3: begin ta <= 24'hFFFFFF; tb <= 25'h0010000; trnd <= 1'b1; end
                4: begin ta <= 24'h00FFFF; tb <= 25'h0000000; trnd <= 1'b0; end
                default: begin ta <= $random(seed); tb <= $random(seed); trnd <= $random(seed); end
            endcase
            @(posedge clk);
        end
        repeat (8) @(posedge clk);
        $display("SUMMARY recip_checked=%0d recip_errs=%0d mul_checked=%0d mul_errs=%0d", n, errs, mul_n, mul_errs);
        if (errs == 0 && mul_errs == 0 && n > 0 && mul_n > 0) $display("RESULT: PASS");
        else $display("RESULT: FAIL");
        $finish;
    end

    always @(posedge clk) begin
        exp_p[0] <= ({26'd0, mul_a} + 50'd1) * mul_b + {18'd0, mul_r, 31'd0}; exp_v[0] <= mul_test;
        for (pj = 1; pj < 4; pj = pj + 1) begin
            exp_p[pj] <= exp_p[pj-1]; exp_v[pj] <= exp_v[pj-1];
        end
        if (exp_v[3]) begin
            mul_n = mul_n + 1;
            if (mul_p !== exp_p[3]) begin
                mul_errs = mul_errs + 1;
                if (mul_errs < 10) $display("MISMATCH mul p=%0d expected=%0d", mul_p, exp_p[3]);
            end
        end
    end
endmodule
