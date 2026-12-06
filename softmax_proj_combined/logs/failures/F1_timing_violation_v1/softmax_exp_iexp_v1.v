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
// Implementation notes
//   * the constant division is a 5-step restoring divider (divisor 177<<k),
//     which yields z and rem = -p in one go: u = 346 - rem.
//   * ((92*sq + 128) >> 8) + 22544 == (92*sq + 5771392) >> 8.
//   * no ROM and no DSP: one 9x9 squarer + constant multiplier in LUTs.
// Pipeline (6 stages): 1 div(16,8) | 2 div(4,2) | 3 div(1),u | 4 u^2 | 5 L | 6 >>z, clip
// ============================================================================
(* use_dsp = "no" *)
module softmax_exp_iexp (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        vld_i,
    input  wire        last_i,
    input  wire [12:0] n,        // -q_x (Q8.8), 0..4096
    input  wire        zero,     // force e_q = 0
    output reg         vld_o,
    output reg         last_o,
    output reg  [16:0] e_q       // Q0.16, 0..65536
);
    // ------------------------------------------------------------ stage 1
    wire        q4 = (n >= 13'd2832);                 // 177*16
    wire [12:0] r4 = q4 ? (n - 13'd2832) : n;         // < 2832
    wire        q3 = (r4 >= 13'd1416);                // 177*8
    wire [12:0] r3 = q3 ? (r4 - 13'd1416) : r4;       // < 1416
    reg         vld_1, last_1, zero_1;
    reg  [10:0] rem_1;
    reg  [1:0]  z_1;

    // ------------------------------------------------------------ stage 2
    wire        q2 = (rem_1 >= 11'd708);              // 177*4
    wire [10:0] r2 = q2 ? (rem_1 - 11'd708) : rem_1;  // < 708
    wire        q1 = (r2 >= 11'd354);                 // 177*2
    wire [10:0] r1 = q1 ? (r2 - 11'd354) : r2;        // < 354
    reg         vld_2, last_2, zero_2;
    reg  [8:0]  rem_2;
    reg  [3:0]  z_2;

    // ------------------------------------------------------------ stage 3
    wire        q0 = (rem_2 >= 9'd177);
    wire [8:0]  r0 = q0 ? (rem_2 - 9'd177) : rem_2;   // 0..176 = -p
    reg         vld_3, last_3, zero_3;
    reg  [8:0]  u_3;                                  // 346 - rem : 170..346
    reg  [4:0]  z_3;

    // ------------------------------------------------------------ stage 4
    reg         vld_4, last_4, zero_4;
    reg  [17:0] sq_4;                                 // u^2 <= 119716
    reg  [4:0]  z_4;

    // ------------------------------------------------------------ stage 5
    wire [24:0] l_full = 7'd92 * sq_4 + 25'd5771392;  // 92*sq + 128 + (22544 << 8)
    reg         vld_5, last_5, zero_5;
    reg  [16:0] l_5;                                  // <= 65567
    reg  [4:0]  z_5;

    // ------------------------------------------------------------ stage 6
    wire [16:0] l_sh  = l_5 >> z_5;
    wire        l_ovf = l_sh[16] & (|l_sh[15:0]);     // > 65536 (only when z = 0)

    always @(posedge clk) begin
        if (!rst_n) begin
            vld_1 <= 1'b0; vld_2 <= 1'b0; vld_3 <= 1'b0; vld_4 <= 1'b0; vld_5 <= 1'b0; vld_o <= 1'b0;
            last_1 <= 1'b0; last_2 <= 1'b0; last_3 <= 1'b0; last_4 <= 1'b0; last_5 <= 1'b0; last_o <= 1'b0;
        end else begin
            vld_1 <= vld_i; vld_2 <= vld_1; vld_3 <= vld_2; vld_4 <= vld_3; vld_5 <= vld_4; vld_o <= vld_5;
            last_1 <= vld_i & last_i; last_2 <= last_1; last_3 <= last_2; last_4 <= last_3; last_5 <= last_4; last_o <= last_5;
        end
    end

    always @(posedge clk) begin
        if (vld_i) begin
            rem_1  <= r3[10:0];
            z_1    <= {q4, q3};
            zero_1 <= zero;
        end
        if (vld_1) begin
            rem_2  <= r1[8:0];
            z_2    <= {z_1, q2, q1};
            zero_2 <= zero_1;
        end
        if (vld_2) begin
            u_3    <= 9'd346 - r0;
            z_3    <= {z_2, q0};
            zero_3 <= zero_2;
        end
        if (vld_3) begin
            sq_4   <= u_3 * u_3;
            z_4    <= z_3;
            zero_4 <= zero_3;
        end
        if (vld_4) begin
            l_5    <= l_full[24:8];
            z_5    <= z_4;
            zero_5 <= zero_4;
        end
        if (vld_5) begin
            e_q    <= zero_5 ? 17'd0 : (l_ovf ? 17'd65536 : l_sh);
        end
    end
endmodule
