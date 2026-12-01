// ============================================================================
// softmax_exp_pla.v -- e^x by piecewise-linear approximation (PLA), x in [-16,0]
//
// Bit-exact with golden_model.exp_pla_int():
//   u    = q_x - lo_q = q_x + 4096                   (Q8.8, 0..4096, from sub_clamp)
//   idx  = min(u / h_q, nseg-1)                      (h_q = 256,128,64,32)
//   t    = u - idx*h_q                               (0..h_q, h_q only for x = 0)
//   e_q  = clip(((w[idx]*t + 128) >> 8) + b[idx], 0, 65536)    (Q0.16)
// b[idx] is the t-domain intercept e^{x0}.  The rounding constant is merged
// into the addend:  ((w*t + 128) >> 8) + b == (w*t + {b,8'h80}) >> 8.
//
// Pipeline (6 stages):
//   A idx/t | B ROM (fabric regs, kept out of the DSP) | C DSP input regs | D multiply (MREG)
//   E add (PREG) | F clip
// Stages C..E map onto one DSP48E1 (A*B+C).  Data registers are only clocked
// for valid in-domain elements (operand isolation); clamped elements travel
// as a (vld, zero) token and produce e_q = 0.
// ============================================================================
module softmax_exp_pla (
    input  wire        clk,
    input  wire        rst_n,
    input  wire [1:0]  h,        // 0:h=1  1:h=0.5  2:h=0.25  3:h=0.125 (static in a frame)
    input  wire        vld_i,
    input  wire        last_i,
    input  wire [12:0] u,        // q_x + 4096 (Q8.8), 0..4096 when zero = 0
    input  wire        zero,     // force e_q = 0
    output reg         vld_o,
    output reg         last_o,
    output reg  [16:0] e_q       // Q0.16, 0..65536
);
    // ------------------------------------------------------------ stage A
    wire        top = u[12];             // u == 4096 (x == 0): last segment, t = h_q
    reg  [6:0]  idx_c;
    reg  [8:0]  t_c;
    always @* begin
        case (h)
            2'd0:    begin idx_c = top ? 7'd15  : {3'd0, u[11:8]}; t_c = top ? 9'd256 : {1'd0, u[7:0]}; end
            2'd1:    begin idx_c = top ? 7'd31  : {2'd0, u[11:7]}; t_c = top ? 9'd128 : {2'd0, u[6:0]}; end
            2'd2:    begin idx_c = top ? 7'd63  : {1'd0, u[11:6]}; t_c = top ? 9'd64  : {3'd0, u[5:0]}; end
            default: begin idx_c = top ? 7'd127 :        u[11:5];  t_c = top ? 9'd32  : {4'd0, u[4:0]}; end
        endcase
    end

    reg        vld_a, last_a, zero_a;
    reg [6:0]  idx_a;
    reg [8:0]  t_a;

    // ------------------------------------------------------------ stage B
    wire [15:0] rom_w, rom_b;
    softmax_pla_rom u_rom (.h(h), .idx(idx_a), .w(rom_w), .b(rom_b));

    reg        vld_b, last_b, zero_b;
    (* keep = "true" *) reg [15:0] w_b;           // ROM output register stays in fabric:
    (* keep = "true" *) reg [15:0] b_b;           // the LUT-ROM does not drive the DSP
    (* keep = "true" *) reg [8:0]  t_b;           // input pins directly

    // ------------------------------------------------------------ stage C
    reg        vld_c, last_c, zero_c;
    reg [15:0] w_c, b_c;
    reg [8:0]  t_c2;

    // ------------------------------------------------------------ stage D
    reg        vld_d, last_d, zero_d;
    reg [24:0] m_d;                      // w * t  (16 x 9)
    reg [15:0] b_d;

    // ------------------------------------------------------------ stage E
    reg        vld_e, last_e, zero_e;
    reg [25:0] s_e;                      // w*t + {b, 8'h80}

    // ------------------------------------------------------------ stage F
    wire [17:0] e_raw = s_e[25:8];
    wire        e_ovf = e_raw[17] | (e_raw[16] & (|e_raw[15:0]));   // > 65536

    always @(posedge clk) begin
        if (!rst_n) begin
            vld_a <= 1'b0; vld_b <= 1'b0; vld_c <= 1'b0; vld_d <= 1'b0; vld_e <= 1'b0; vld_o <= 1'b0;
            last_a <= 1'b0; last_b <= 1'b0; last_c <= 1'b0; last_d <= 1'b0; last_e <= 1'b0; last_o <= 1'b0;
        end else begin
            vld_a <= vld_i; vld_b <= vld_a; vld_c <= vld_b; vld_d <= vld_c; vld_e <= vld_d; vld_o <= vld_e;
            last_a <= vld_i & last_i; last_b <= last_a; last_c <= last_b; last_d <= last_c; last_e <= last_d;
            last_o <= last_e;
        end
    end

    always @(posedge clk) begin
        if (vld_i) zero_a <= zero;
        if (vld_a) zero_b <= zero_a;
        if (vld_b) zero_c <= zero_b;
        if (vld_c) zero_d <= zero_c;
        if (vld_d) zero_e <= zero_d;

        if (vld_i & ~zero) begin
            idx_a <= idx_c;
            t_a   <= t_c;
        end
        if (vld_a & ~zero_a) begin
            w_b   <= rom_w;
            b_b   <= rom_b;
            t_b   <= t_a;
        end
        if (vld_b & ~zero_b) begin
            w_c   <= w_b;
            b_c   <= b_b;
            t_c2  <= t_b;
        end
        if (vld_c & ~zero_c) begin
            m_d   <= w_c * t_c2;
            b_d   <= b_c;
        end
        if (vld_d & ~zero_d) begin
            s_e   <= m_d + {b_d, 8'h80};
        end
        if (vld_e) begin
            e_q   <= zero_e ? 17'd0 : (e_ovf ? 17'd65536 : e_raw[16:0]);
        end
    end
endmodule
