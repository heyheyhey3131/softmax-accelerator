// ============================================================================
// softmax_exp_iexp.v -- e^x by the I-BERT integer algorithm (i-exp), ROM-free
//
// Bit-exact with golden_model.exp_iexp_int():
//   z   = (-q_x) / 177                (q_ln2 = 177 in Q8.8), 0..23
//   p   = q_x + z*177                 (-177, 0]
//   u   = p + 346                     (1.353 in Q8.8)
//   L   = ((92*u*u + 128) >> 8) + 22544      (0.3585, 0.344)
//   e_q = clip(L >> z, 0, 65536)      (Q0.16)
//
// Implementation notes (no ROM, no DSP, every stage has one carry-chain level)
//   * constant division: radix-4 restoring divider with parallel subtractors
//     (divisor multiples 1416/2832, 354/708/1062, 177); it yields z and
//     rem = -p, hence u = 346 - rem.
//   * u^2 with u = {uh[3:0], ul[4:0]}: uh^2*2^10 + uh*ul*2^6 + ul^2.
//   * ((92*sq + 128) >> 8) + 22544 == (80*sq + 12*sq + 5771392) >> 8.
//   * the shift by z is split into a coarse (z[4:2]) and a fine (z[1:0]) stage.
// Pipeline (9 stages):
//   1 div | 2 div | 3 div,u | 4 partial products | 5 u^2 | 6 80sq+K,12sq | 7 L
//   8 coarse shift | 9 fine shift, clip
// Data registers are only clocked for valid in-domain elements.
// ============================================================================
(* use_dsp = "no" *)
module softmax_exp_iexp (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        vld_i,
    input  wire        last_i,
    input  wire [12:0] n,        // -q_x (Q8.8), 0..4096 when zero = 0
    input  wire        zero,     // force e_q = 0
    output reg         vld_o,
    output reg         last_o,
    output reg  [16:0] e_q       // Q0.16, 0..65536
);
    // ------------------------------------------------------------ stage 1
    // quotient digit of weight 8*177 = 1416 (n <= 4096 < 3*1416 -> digit 0..2)
    wire [13:0] d1a  = {1'b0, n} - 14'd1416;
    wire [13:0] d1b  = {1'b0, n} - 14'd2832;
    wire        ge1a = ~d1a[13];
    wire        ge1b = ~d1b[13];
    reg  [10:0] rem_1;                                 // < 1416
    reg  [1:0]  z_1;                                   // z[4:3]

    // ------------------------------------------------------------ stage 2
    // quotient digit of weight 2*177 = 354 (digit 0..3)
    wire [11:0] d2a  = {1'b0, rem_1} - 12'd354;
    wire [11:0] d2b  = {1'b0, rem_1} - 12'd708;
    wire [11:0] d2c  = {1'b0, rem_1} - 12'd1062;
    wire        ge2a = ~d2a[11];
    wire        ge2b = ~d2b[11];
    wire        ge2c = ~d2c[11];
    reg  [8:0]  rem_2;                                 // < 354
    reg  [3:0]  z_2;                                   // z[4:1]

    // ------------------------------------------------------------ stage 3
    // last quotient bit (177) and u = 346 - rem, both candidates in parallel
    wire [9:0]  d3   = {1'b0, rem_2} - 10'd177;
    wire        ge3  = ~d3[9];
    wire [9:0]  u_lo = 10'd346 - {1'b0, rem_2};        // rem_2 <  177
    wire [9:0]  u_hi = 10'd523 - {1'b0, rem_2};        // rem_2 >= 177 : 346 - (rem_2 - 177)
    reg  [8:0]  u_3;                                   // 170..346
    reg  [4:0]  z_3;

    // ------------------------------------------------------------ stage 4
    wire [3:0]  uh = u_3[8:5];
    wire [4:0]  ul = u_3[4:0];
    reg  [7:0]  hh_4;                                  // uh*uh
    reg  [8:0]  hl_4;                                  // uh*ul
    reg  [9:0]  ll_4;                                  // ul*ul
    reg  [4:0]  z_4;

    // ------------------------------------------------------------ stage 5
    reg  [17:0] sq_5;                                  // u^2 <= 119716
    reg  [4:0]  z_5;

    // ------------------------------------------------------------ stage 6
    reg  [24:0] t1_6;                                  // 80*sq + 128 + (22544 << 8)
    reg  [21:0] t2_6;                                  // 12*sq
    reg  [4:0]  z_6;

    // ------------------------------------------------------------ stage 7
    wire [24:0] l_full = t1_6 + {3'd0, t2_6};          // 92*sq + 5771392
    reg  [16:0] l_7;                                   // <= 65567
    reg  [4:0]  z_7;

    // ------------------------------------------------------------ stage 8
    reg  [16:0] ls_8;                                  // L >> (4*z[4:2])
    reg  [1:0]  zf_8;                                  // z[1:0]
    reg         ovf_8;                                 // L >> z > 65536 (only when z = 0)

    // ------------------------------------------------------------ control
    reg vld_1, vld_2, vld_3, vld_4, vld_5, vld_6, vld_7, vld_8;
    reg last_1, last_2, last_3, last_4, last_5, last_6, last_7, last_8;
    reg zero_1, zero_2, zero_3, zero_4, zero_5, zero_6, zero_7, zero_8;

    always @(posedge clk) begin
        if (!rst_n) begin
            vld_1 <= 1'b0; vld_2 <= 1'b0; vld_3 <= 1'b0; vld_4 <= 1'b0;
            vld_5 <= 1'b0; vld_6 <= 1'b0; vld_7 <= 1'b0; vld_8 <= 1'b0; vld_o <= 1'b0;
            last_1 <= 1'b0; last_2 <= 1'b0; last_3 <= 1'b0; last_4 <= 1'b0;
            last_5 <= 1'b0; last_6 <= 1'b0; last_7 <= 1'b0; last_8 <= 1'b0; last_o <= 1'b0;
        end else begin
            vld_1 <= vld_i; vld_2 <= vld_1; vld_3 <= vld_2; vld_4 <= vld_3;
            vld_5 <= vld_4; vld_6 <= vld_5; vld_7 <= vld_6; vld_8 <= vld_7; vld_o <= vld_8;
            last_1 <= vld_i & last_i; last_2 <= last_1; last_3 <= last_2; last_4 <= last_3;
            last_5 <= last_4; last_6 <= last_5; last_7 <= last_6; last_8 <= last_7; last_o <= last_8;
        end
    end

    always @(posedge clk) begin
        if (vld_i) zero_1 <= zero;
        if (vld_1) zero_2 <= zero_1;
        if (vld_2) zero_3 <= zero_2;
        if (vld_3) zero_4 <= zero_3;
        if (vld_4) zero_5 <= zero_4;
        if (vld_5) zero_6 <= zero_5;
        if (vld_6) zero_7 <= zero_6;
        if (vld_7) zero_8 <= zero_7;

        if (vld_i & ~zero) begin
            rem_1 <= ge1b ? d1b[10:0] : (ge1a ? d1a[10:0] : n[10:0]);
            z_1   <= ge1b ? 2'b10     : (ge1a ? 2'b01     : 2'b00);
        end
        if (vld_1 & ~zero_1) begin
            rem_2 <= ge2c ? d2c[8:0] : (ge2b ? d2b[8:0] : (ge2a ? d2a[8:0] : rem_1[8:0]));
            z_2   <= {z_1, ge2c ? 2'b11 : (ge2b ? 2'b10 : (ge2a ? 2'b01 : 2'b00))};
        end
        if (vld_2 & ~zero_2) begin
            u_3   <= ge3 ? u_hi[8:0] : u_lo[8:0];
            z_3   <= {z_2, ge3};
        end
        if (vld_3 & ~zero_3) begin
            hh_4  <= uh * uh;
            hl_4  <= uh * ul;
            ll_4  <= ul * ul;
            z_4   <= z_3;
        end
        if (vld_4 & ~zero_4) begin
            sq_5  <= {hh_4, 10'd0} + {3'd0, hl_4, 6'd0} + {8'd0, ll_4};
            z_5   <= z_4;
        end
        if (vld_5 & ~zero_5) begin
            t1_6  <= {1'b0, sq_5, 6'd0} + {3'd0, sq_5, 4'd0} + 25'd5771392;
            t2_6  <= {1'b0, sq_5, 3'd0} + {2'd0, sq_5, 2'd0};
            z_6   <= z_5;
        end
        if (vld_6 & ~zero_6) begin
            l_7   <= l_full[24:8];
            z_7   <= z_6;
        end
        if (vld_7 & ~zero_7) begin
            ls_8  <= l_7 >> {z_7[4:2], 2'b00};
            zf_8  <= z_7[1:0];
            ovf_8 <= (z_7 == 5'd0) & l_7[16] & (|l_7[15:0]);
        end
        if (vld_8) begin
            e_q   <= zero_8 ? 17'd0 : (ovf_8 ? 17'd65536 : (ls_8 >> zf_8));
        end
    end
endmodule
