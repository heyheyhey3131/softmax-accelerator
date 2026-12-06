// ============================================================================
// softmax_recip_seed_rom.v -- AUTO-GENERATED, DO NOT EDIT
// generator: model/gen_v2_roms.py   source: golden_v2.RECIP_SEED_M1_HI16
//   seed[idx] = floor((64 * 2^24) / (65 + idx)) rounded DOWN to a multiple of 256
//   Low 8 bits of (seed[idx] - 1) are constantly 8'hFF, so this ROM stores only
//   the upper 16 bits seed_hi = (seed[idx] - 1) >> 8 (64 x 16 = 1,024 bits).
//   Since sh in [0, 8], ({seed_hi, 8'hFF} >> sh) == (seed[idx] >> sh) - 1 == r0 - 1,
//   eliminating both the 24-bit decrementer and the extra R_SEED pipeline cycle.
// ============================================================================
module softmax_recip_seed_rom (
    input  wire [5:0]  idx,
    (* rom_style = "distributed" *)
    output reg  [15:0] seed_hi
);
    always @* begin
        case (idx)
            6'd0   : seed_hi = 16'hfc0e; // seed=16518912
            6'd1   : seed_hi = 16'hf83d; // seed=16268800
            6'd2   : seed_hi = 16'hf488; // seed=16025856
            6'd3   : seed_hi = 16'hf0ef; // seed=15790080
            6'd4   : seed_hi = 16'hed72; // seed=15561472
            6'd5   : seed_hi = 16'hea0d; // seed=15339008
            6'd6   : seed_hi = 16'he6c1; // seed=15122944
            6'd7   : seed_hi = 16'he38d; // seed=14913024
            6'd8   : seed_hi = 16'he06f; // seed=14708736
            6'd9   : seed_hi = 16'hdd66; // seed=14509824
            6'd10  : seed_hi = 16'hda73; // seed=14316544
            6'd11  : seed_hi = 16'hd793; // seed=14128128
            6'd12  : seed_hi = 16'hd4c6; // seed=13944576
            6'd13  : seed_hi = 16'hd20c; // seed=13765888
            6'd14  : seed_hi = 16'hcf63; // seed=13591552
            6'd15  : seed_hi = 16'hcccb; // seed=13421568
            6'd16  : seed_hi = 16'hca44; // seed=13255936
            6'd17  : seed_hi = 16'hc7cd; // seed=13094400
            6'd18  : seed_hi = 16'hc564; // seed=12936448
            6'd19  : seed_hi = 16'hc30b; // seed=12782592
            6'd20  : seed_hi = 16'hc0bf; // seed=12632064
            6'd21  : seed_hi = 16'hbe81; // seed=12485120
            6'd22  : seed_hi = 16'hbc51; // seed=12341760
            6'd23  : seed_hi = 16'hba2d; // seed=12201472
            6'd24  : seed_hi = 16'hb816; // seed=12064512
            6'd25  : seed_hi = 16'hb60a; // seed=11930368
            6'd26  : seed_hi = 16'hb40a; // seed=11799296
            6'd27  : seed_hi = 16'hb215; // seed=11671040
            6'd28  : seed_hi = 16'hb02b; // seed=11545600
            6'd29  : seed_hi = 16'hae4b; // seed=11422720
            6'd30  : seed_hi = 16'hac75; // seed=11302400
            6'd31  : seed_hi = 16'haaa9; // seed=11184640
            6'd32  : seed_hi = 16'ha8e7; // seed=11069440
            6'd33  : seed_hi = 16'ha72e; // seed=10956544
            6'd34  : seed_hi = 16'ha57d; // seed=10845696
            6'd35  : seed_hi = 16'ha3d6; // seed=10737408
            6'd36  : seed_hi = 16'ha236; // seed=10630912
            6'd37  : seed_hi = 16'ha09f; // seed=10526720
            6'd38  : seed_hi = 16'h9f10; // seed=10424576
            6'd39  : seed_hi = 16'h9d88; // seed=10324224
            6'd40  : seed_hi = 16'h9c08; // seed=10225920
            6'd41  : seed_hi = 16'h9a8f; // seed=10129408
            6'd42  : seed_hi = 16'h991e; // seed=10034944
            6'd43  : seed_hi = 16'h97b3; // seed=9942016
            6'd44  : seed_hi = 16'h964e; // seed=9850624
            6'd45  : seed_hi = 16'h94f1; // seed=9761280
            6'd46  : seed_hi = 16'h9399; // seed=9673216
            6'd47  : seed_hi = 16'h9248; // seed=9586944
            6'd48  : seed_hi = 16'h90fc; // seed=9501952
            6'd49  : seed_hi = 16'h8fb7; // seed=9418752
            6'd50  : seed_hi = 16'h8e77; // seed=9336832
            6'd51  : seed_hi = 16'h8d3c; // seed=9256192
            6'd52  : seed_hi = 16'h8c07; // seed=9177088
            6'd53  : seed_hi = 16'h8ad7; // seed=9099264
            6'd54  : seed_hi = 16'h89ad; // seed=9022976
            6'd55  : seed_hi = 16'h8887; // seed=8947712
            6'd56  : seed_hi = 16'h8766; // seed=8873728
            6'd57  : seed_hi = 16'h864a; // seed=8801024
            6'd58  : seed_hi = 16'h8533; // seed=8729600
            6'd59  : seed_hi = 16'h8420; // seed=8659200
            6'd60  : seed_hi = 16'h8311; // seed=8589824
            6'd61  : seed_hi = 16'h8207; // seed=8521728
            6'd62  : seed_hi = 16'h8101; // seed=8454656
            6'd63  : seed_hi = 16'h7fff; // seed=8388608
            default: seed_hi = 16'h7fff;
        endcase
    end
endmodule
