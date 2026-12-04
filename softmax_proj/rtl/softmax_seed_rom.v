// ============================================================================
// softmax_seed_rom.v  -- AUTO-GENERATED, DO NOT EDIT
// generator: model/gen_seed_rom.py   source: golden_seed.seed_table() (64 entries)
//   seed[idx] = floor(2^24 / m_up) rounded DOWN to a multiple of 512, m_up = 0.5+(idx+1)/128
// Upper-edge floor guarantees s_q*r0 <= 2^40 so the NR delta = 2^24 - sr >= 0.
// The ROM stores seed-1: since seed is a multiple of 512 and k<=9,
//   rm0 = (seed-1) >> k == (seed>>k) - 1 = r0 - 1  (pure shift, no decrementer).
// idx = normalized mantissa bits (m in (0.5,1]); m==1 maps to idx 63 (seed=2^24).
// Pure combinational lookup; only instantiated when softmax_recip SEED_LUT=1.
// ============================================================================
module softmax_seed_rom (
    input  wire [5:0]  idx,
    (* rom_style = "distributed" *)
    output reg  [24:0] seed
);
    always @* begin
        case (idx)
            6'd0 : seed = 25'd33037823;
            6'd1 : seed = 25'd32537599;
            6'd2 : seed = 25'd32051711;
            6'd3 : seed = 25'd31580159;
            6'd4 : seed = 25'd31122943;
            6'd5 : seed = 25'd30678015;
            6'd6 : seed = 25'd30245887;
            6'd7 : seed = 25'd29826047;
            6'd8 : seed = 25'd29417471;
            6'd9 : seed = 25'd29019647;
            6'd10: seed = 25'd28633087;
            6'd11: seed = 25'd28256255;
            6'd12: seed = 25'd27889151;
            6'd13: seed = 25'd27531775;
            6'd14: seed = 25'd27183103;
            6'd15: seed = 25'd26843135;
            6'd16: seed = 25'd26511871;
            6'd17: seed = 25'd26188799;
            6'd18: seed = 25'd25872895;
            6'd19: seed = 25'd25565183;
            6'd20: seed = 25'd25264127;
            6'd21: seed = 25'd24970239;
            6'd22: seed = 25'd24683519;
            6'd23: seed = 25'd24402943;
            6'd24: seed = 25'd24129023;
            6'd25: seed = 25'd23860735;
            6'd26: seed = 25'd23598591;
            6'd27: seed = 25'd23342079;
            6'd28: seed = 25'd23091199;
            6'd29: seed = 25'd22845439;
            6'd30: seed = 25'd22604799;
            6'd31: seed = 25'd22369279;
            6'd32: seed = 25'd22138879;
            6'd33: seed = 25'd21913087;
            6'd34: seed = 25'd21691391;
            6'd35: seed = 25'd21474815;
            6'd36: seed = 25'd21261823;
            6'd37: seed = 25'd21053439;
            6'd38: seed = 25'd20849151;
            6'd39: seed = 25'd20648447;
            6'd40: seed = 25'd20451839;
            6'd41: seed = 25'd20258815;
            6'd42: seed = 25'd20069887;
            6'd43: seed = 25'd19884031;
            6'd44: seed = 25'd19701247;
            6'd45: seed = 25'd19522559;
            6'd46: seed = 25'd19346431;
            6'd47: seed = 25'd19173887;
            6'd48: seed = 25'd19003903;
            6'd49: seed = 25'd18837503;
            6'd50: seed = 25'd18673663;
            6'd51: seed = 25'd18512383;
            6'd52: seed = 25'd18354175;
            6'd53: seed = 25'd18198527;
            6'd54: seed = 25'd18045951;
            6'd55: seed = 25'd17895423;
            6'd56: seed = 25'd17747455;
            6'd57: seed = 25'd17602047;
            6'd58: seed = 25'd17459199;
            6'd59: seed = 25'd17318399;
            6'd60: seed = 25'd17179647;
            6'd61: seed = 25'd17043455;
            6'd62: seed = 25'd16909311;
            6'd63: seed = 25'd16777215;
            default: seed = 25'd16777215;
        endcase
    end
endmodule
