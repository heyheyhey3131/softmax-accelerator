// ============================================================================
// softmax_online_nat.v -- Natural-base single-pass Online Softmax (EN_ONLINE=2)
//
// Bit-exact with model/golden_v2.py: online_nat_trace().
// Decomposes e^(q/8) = 2^k(q) * M(q), with:
//   k(q)  = floor((q/8) / ln2) in [-24, +22]  (6-bit signed, monotonic in q)
//   M(q)  = round(2^((q/8)/ln2 - k) * 2^20)   (21-bit Q1.20, MSB=1 implicit)
// Because LOAD and OUT never overlap in time, a single 256x26-bit ROM
// (softmax_nat_rom) serves both passes:
//   LOAD (4 stages A/B/B2/C, 1 elem/cycle):
//     A:  ROM lookup -> (k_a, m_a)
//     B:  compare k_a vs running k_max (6-bit diff, up/dn in 0..46),
//         pre-decode ds_zero/ds_b and dn_zero/dn_b (breaks 6-bit sub -> 21-bit shift)
//     B2: compute shifted incoming term t_b2 = dn_zero_b ? 0 : (m_b >> dn_b)
//     C:  s20 <= (ds_zero_b2 ? 0 : s20 >> ds_b2) + {8'd0, t_b2}  (29-bit Q.20)
//   OUT (3 stages 0/1/2, 1 elem/cycle):
//     0:  register ROM output (k0, m16_0)
//     1:  kdiff = k_max - k0 (0..46), o_zero = (kdiff >= 17)
//     2:  e_q <= o_zero ? 0 : (m16 >> kdiff)                    (17-bit Q.16)
// ============================================================================
module softmax_online_nat (
    input  wire              clk,
    input  wire              rst_n,
    // LOAD pass
    input  wire              en,
    input  wire              first,
    input  wire [7:0]        din,
    output wire              busy,
    output reg  [28:0]       s20,
    // OUT pass (mutually exclusive with LOAD)
    input  wire              out_sel,
    input  wire              out_vld_i,
    input  wire              out_last_i,
    input  wire              out_mask_i,   // 1: valid, 0: masked -> out_e_q=0 (EN_MASK=1); tied 1 when unmasked
    input  wire [7:0]        out_din,
    output reg               out_vld_o,
    output reg               out_last_o,
    output reg  [16:0]       out_e_q
);
    // --------------------------------------------------------- shared 256x26 ROM
    // out_sel is guaranteed stable >=1 cycle before en (S_IDLE->S_LOAD) and
    // >=1 cycle before out_vld_i (S_OUT cycle 1 has v1=0), so local registering
    // isolates FSM fanout with zero cycle overhead.
    (* max_fanout = 8 *) reg out_sel_q;
    (* max_fanout = 16 *) wire [7:0] rom_addr = out_sel_q ? out_din : din;
    wire signed [5:0] rom_k;
    wire [19:0]       rom_mfrac;
    softmax_nat_rom u_nat_rom (.q(rom_addr), .k(rom_k), .m_frac(rom_mfrac));

    // Shared ROM output register (LOAD and OUT never overlap -> fo=1 same-SLICE FF packing)
    reg               v_a, first_a;
    reg  signed [5:0] rom_k_q;
    reg  [19:0]       rom_mf_q;
    wire signed [5:0] k_a = rom_k_q;
    wire [20:0]       m_a = {1'b1, rom_mf_q};

    // --------------------------------------------------------- LOAD stage B
    reg  signed [5:0] k_max;
    wire              gt      = first_a | (k_a > k_max);
    wire [6:0]        up7     = {k_a[5], k_a} - {k_max[5], k_max};     // 1..46 when gt & ~first_a
    wire [6:0]        dn7     = {k_max[5], k_max} - {k_a[5], k_a};     // 0..46 when ~gt
    wire [5:0]        up6     = up7[5:0];
    wire [5:0]        dn6     = dn7[5:0];
    wire              up_zero = (up6 >= 6'd29);
    wire              dn_zero = (dn6 >= 6'd21);

    // Observation signals for TB coverage (renorm events and max 6-bit shift)
    wire              renorm_ev = v_a & ~first_a & (k_a > k_max);
    wire [5:0]        renorm_sh = up6;

    reg               v_b, ds_zero_b, dn_zero_b;
    (* direct_reset = "no" *) reg [4:0] ds_b;
    (* direct_reset = "no" *) reg [4:0] dn_b;
    reg  [20:0]       m_b;

    // --------------------------------------------------------- LOAD stage B2 (term shift)
    reg               v_b2;
    (* max_fanout = 16 *) reg       ds_zero_b2;
    (* max_fanout = 16 *) reg [4:0] ds_b2;
    (* direct_reset = "no" *) reg [20:0] t_b2;

    // --------------------------------------------------------- LOAD stage C
    // Balanced 3-level shift: 4:1 (bits 4:3, LUT6) -> 4:1 (bits 2:1, LUT6) ->
    // 2:1 (bit 0) + zero mask + XOR with t_b2 folded into one LUT5 before CARRY4.
    (* keep = "true" *) wire [28:0] s_st1 = (ds_b2[4:3] == 2'd0) ? s20 :
                                            (ds_b2[4:3] == 2'd1) ? {8'd0,  s20[28:8]}  :
                                            (ds_b2[4:3] == 2'd2) ? {16'd0, s20[28:16]} :
                                                                   {24'd0, s20[28:24]};
    (* keep = "true" *) wire [28:0] s_st2 = (ds_b2[2:1] == 2'd0) ? s_st1 :
                                            (ds_b2[2:1] == 2'd1) ? {2'd0, s_st1[28:2]} :
                                            (ds_b2[2:1] == 2'd2) ? {4'd0, s_st1[28:4]} :
                                                                   {6'd0, s_st1[28:6]};
    wire [28:0] s_sh  = ds_zero_b2 ? 29'd0 : (ds_b2[0] ? {1'b0, s_st2[28:1]} : s_st2);

    assign busy = v_a | v_b | v_b2;

    // --------------------------------------------------------- OUT stage 0/1/2 (F6 timing fix)
    // Stage 0 shares (rom_k_q, rom_mf_q) directly after ROM (fo=1 SLICE packing).
    // Stage 1 computes kdiff = k_max - out_k0 and o_zero (no CE gating by o_zero).
    // Stage 2 performs 17-bit right shift.
    reg               out_v0, out_l0, out_m0;
    wire signed [5:0] out_k0    = rom_k_q;
    wire [16:0]       out_m16_0 = {1'b1, rom_mf_q[19:4]};

    wire [6:0]  kdiff7 = {k_max[5], k_max} - {out_k0[5], out_k0};     // 0..46
    wire        o_zero = (kdiff7[5:0] >= 6'd17);

    reg         out_v1, out_l1, out_zero1;
    reg  [4:0]  out_kdiff1;
    reg  [16:0] out_m16_1;

    always @(posedge clk) begin
        if (!rst_n) begin
            out_sel_q  <= 1'b0;
            v_a        <= 1'b0;
            v_b        <= 1'b0;
            v_b2       <= 1'b0;
            out_v0     <= 1'b0;
            out_l0     <= 1'b0;
            out_m0     <= 1'b1;
            out_v1     <= 1'b0;
            out_l1     <= 1'b0;
            out_vld_o  <= 1'b0;
            out_last_o <= 1'b0;
        end else begin
            out_sel_q  <= out_sel;
            v_a        <= en;
            v_b        <= v_a;
            v_b2       <= v_b;
            out_v0     <= out_vld_i;
            out_l0     <= out_vld_i & out_last_i;
            if (out_vld_i) out_m0 <= out_mask_i;
            out_v1     <= out_v0;
            out_l1     <= out_l0;
            out_vld_o  <= out_v1;
            out_last_o <= out_l1;
        end
    end

    always @(posedge clk) begin
        // Shared ROM output stage (LOAD Stage A / OUT Stage 0)
        if (en | out_vld_i) begin
            rom_k_q  <= rom_k;
            rom_mf_q <= rom_mfrac;
        end
        if (en) begin
            first_a <= first;
        end
        // LOAD Stage B: 6-bit exponent compare/diff only
        // When ds_zero_b=1 or dn_zero_b=1, ds_b / dn_b are don't-cares downstream, so gate only on gt.
        if (v_a) begin
            if (gt) k_max <= k_a;
            ds_zero_b <= first_a | (gt & up_zero);
            ds_b      <= gt ? up6[4:0] : 5'd0;
            dn_zero_b <= ~gt & dn_zero;
            dn_b      <= gt ? 5'd0 : dn6[4:0];
            m_b       <= m_a;
        end
        // LOAD Stage B2: 21-bit incoming-term shift
        if (v_b) begin
            ds_zero_b2 <= ds_zero_b;
            ds_b2      <= ds_b;
            t_b2       <= dn_zero_b ? 21'd0 : (m_b >> dn_b);
        end
        // LOAD Stage C: renormalised accumulate
        if (v_b2) begin
            s20 <= s_sh + {8'd0, t_b2};
        end
        // OUT Stage 1: exponent diff + range/mask check
        if (out_v0) begin
            out_zero1  <= o_zero | ~out_m0;
            out_kdiff1 <= kdiff7[4:0];
            out_m16_1  <= out_m16_0;
        end
        // OUT Stage 2: 17-bit right shift
        if (out_v1) begin
            out_e_q <= out_zero1 ? 17'd0 : (out_m16_1 >> out_kdiff1);
        end
    end
endmodule
