// ============================================================================
// softmax_exp_pla.v -- e^x by piecewise-linear approximation (PLA), x in [-16,0]
//
// Bit-exact with golden_model.exp_pla_int():
//   u    = q_x - lo_q = 4096 - n                     (Q8.8, 0..4096)
//   idx  = min(u / h_q, nseg-1)                      (h_q = 256,128,64,32)
//   t    = u - idx*h_q                               (0..h_q, h_q only for x = 0)
//   e_q  = clip(((w[idx]*t + 128) >> 8) + b[idx], 0, 65536)    (Q0.16)
// b[idx] is the t-domain intercept e^{x0}.  The rounding constant is merged
// into the addend:  ((w*t + 128) >> 8) + b == (w*t + {b,8'h80}) >> 8.
//
// Pipeline (5 stages): A idx/t | B ROM | C mult | D add | E clip
// stages B..D map onto one DSP48E1 (A/B/C regs, M reg, P reg).
// Data registers are enabled by their valid bits (operand isolation).
// ============================================================================
(* use_dsp = "yes" *)
module softmax_exp_pla (
    input  wire        clk,
    input  wire        rst_n,
    input  wire [1:0]  h,        // 0:h=1  1:h=0.5  2:h=0.25  3:h=0.125 (static in a frame)
    input  wire        vld_i,
    input  wire        last_i,
    input  wire [12:0] n,        // -q_x (Q8.8), 0..4096
    input  wire        zero,     // force e_q = 0
    output reg         vld_o,
    output reg         last_o,
    output reg  [16:0] e_q       // Q0.16, 0..65536
);
    // ------------------------------------------------------------ stage A
    wire [12:0] u   = 13'd4096 - n;      // 0..4096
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
    reg [15:0] w_b, b_b;
    reg [8:0]  t_b;

    // ------------------------------------------------------------ stage C
    reg        vld_c, last_c, zero_c;
    reg [24:0] m_c;                      // w * t  (16 x 9)
    reg [15:0] b_c;

    // ------------------------------------------------------------ stage D
    reg        vld_d, last_d, zero_d;
    reg [25:0] s_d;                      // w*t + {b, 8'h80}

    // ------------------------------------------------------------ stage E
    wire [17:0] e_raw = s_d[25:8];
    wire        e_ovf = e_raw[17] | (e_raw[16] & (|e_raw[15:0]));   // > 65536

    always @(posedge clk) begin
        if (!rst_n) begin
            vld_a <= 1'b0; vld_b <= 1'b0; vld_c <= 1'b0; vld_d <= 1'b0; vld_o <= 1'b0;
            last_a <= 1'b0; last_b <= 1'b0; last_c <= 1'b0; last_d <= 1'b0; last_o <= 1'b0;
        end else begin
            vld_a <= vld_i; vld_b <= vld_a; vld_c <= vld_b; vld_d <= vld_c; vld_o <= vld_d;
            last_a <= vld_i & last_i; last_b <= last_a; last_c <= last_b; last_d <= last_c; last_o <= last_d;
        end
    end

    always @(posedge clk) begin
        if (vld_i) begin
            idx_a  <= idx_c;
            t_a    <= t_c;
            zero_a <= zero;
        end
        if (vld_a) begin
            w_b    <= rom_w;
            b_b    <= rom_b;
            t_b    <= t_a;
            zero_b <= zero_a;
        end
        if (vld_b) begin
            m_c    <= w_b * t_b;
            b_c    <= b_b;
            zero_c <= zero_b;
        end
        if (vld_c) begin
            s_d    <= m_c + {b_c, 8'h80};
            zero_d <= zero_c;
        end
        if (vld_d) begin
            e_q    <= zero_d ? 17'd0 : (e_ovf ? 17'd65536 : e_raw[16:0]);
        end
    end
endmodule
