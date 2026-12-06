// ============================================================================
// softmax_nat_rom.v -- AUTO-GENERATED, DO NOT EDIT
// generator: model/gen_v2_roms.py   source: golden_v2.NAT_K_LUT / NAT_M20_LUT
//   For INT8 q = signed(addr) in [-128, 127], x = q / 8:
//     e^(q/8) = 2^k * M,  k = floor((q/8)/ln2) in [-24, 22] (6-bit signed)
//     M_q20 = round(M * 2^20) in [2^20, 2^21-1]; implicit MSB=1, store 20-bit frac
//   Single 256x26-bit ROM shared between LOAD and OUT passes (never concurrent).
// ============================================================================
module softmax_nat_rom (
    input  wire [7:0]        q,
    output reg  signed [5:0] k,
    output reg  [19:0]       m_frac
);
    always @* begin
        case (q)
            8'h00  : begin k = 6'h00; m_frac = 20'h00000; end // q=   0, k=  0, M20=1048576
            8'h01  : begin k = 6'h00; m_frac = 20'h22160; end // q=   1, k=  0, M20=1188192
            8'h02  : begin k = 6'h00; m_frac = 20'h48b5e; end // q=   2, k=  0, M20=1346398
            8'h03  : begin k = 6'h00; m_frac = 20'h747a5; end // q=   3, k=  0, M20=1525669
            8'h04  : begin k = 6'h00; m_frac = 20'ha612a; end // q=   4, k=  0, M20=1728810
            8'h05  : begin k = 6'h00; m_frac = 20'hde456; end // q=   5, k=  0, M20=1958998
            8'h06  : begin k = 6'h01; m_frac = 20'h0ef9e; end // q=   6, k=  1, M20=1109918
            8'h07  : begin k = 6'h01; m_frac = 20'h330e6; end // q=   7, k=  1, M20=1257702
            8'h08  : begin k = 6'h01; m_frac = 20'h5bf0b; end // q=   8, k=  1, M20=1425163
            8'h09  : begin k = 6'h01; m_frac = 20'h8a449; end // q=   9, k=  1, M20=1614921
            8'h0a  : begin k = 6'h01; m_frac = 20'hbec39; end // q=  10, k=  1, M20=1829945
            8'h0b  : begin k = 6'h01; m_frac = 20'hfa3ff; end // q=  11, k=  1, M20=2073599
            8'h0c  : begin k = 6'h02; m_frac = 20'h1ed40; end // q=  12, k=  2, M20=1174848
            8'h0d  : begin k = 6'h02; m_frac = 20'h4504d; end // q=  13, k=  2, M20=1331277
            8'h0e  : begin k = 6'h02; m_frac = 20'h704b7; end // q=  14, k=  2, M20=1508535
            8'h0f  : begin k = 6'h02; m_frac = 20'ha1552; end // q=  15, k=  2, M20=1709394
            8'h10  : begin k = 6'h02; m_frac = 20'hd8e65; end // q=  16, k=  2, M20=1936997
            8'h11  : begin k = 6'h03; m_frac = 20'h0beec; end // q=  17, k=  3, M20=1097452
            8'h12  : begin k = 6'h03; m_frac = 20'h2f9b9; end // q=  18, k=  3, M20=1243577
            8'h13  : begin k = 6'h03; m_frac = 20'h58085; end // q=  19, k=  3, M20=1409157
            8'h14  : begin k = 6'h03; m_frac = 20'h85d70; end // q=  20, k=  3, M20=1596784
            8'h15  : begin k = 6'h03; m_frac = 20'hb9bf1; end // q=  21, k=  3, M20=1809393
            8'h16  : begin k = 6'h03; m_frac = 20'hf4907; end // q=  22, k=  3, M20=2050311
            8'h17  : begin k = 6'h04; m_frac = 20'h1b9b5; end // q=  23, k=  4, M20=1161653
            8'h18  : begin k = 6'h04; m_frac = 20'h415e6; end // q=  24, k=  4, M20=1316326
            8'h19  : begin k = 6'h04; m_frac = 20'h6c288; end // q=  25, k=  4, M20=1491592
            8'h1a  : begin k = 6'h04; m_frac = 20'h9ca54; end // q=  26, k=  4, M20=1690196
            8'h1b  : begin k = 6'h04; m_frac = 20'hd396b; end // q=  27, k=  4, M20=1915243
            8'h1c  : begin k = 6'h05; m_frac = 20'h08ec7; end // q=  28, k=  5, M20=1085127
            8'h1d  : begin k = 6'h05; m_frac = 20'h2c32a; end // q=  29, k=  5, M20=1229610
            8'h1e  : begin k = 6'h05; m_frac = 20'h542b3; end // q=  30, k=  5, M20=1393331
            8'h1f  : begin k = 6'h05; m_frac = 20'h81763; end // q=  31, k=  5, M20=1578851
            8'h20  : begin k = 6'h05; m_frac = 20'hb4c90; end // q=  32, k=  5, M20=1789072
            8'h21  : begin k = 6'h05; m_frac = 20'heef14; end // q=  33, k=  5, M20=2027284
            8'h22  : begin k = 6'h06; m_frac = 20'h186bf; end // q=  34, k=  6, M20=1148607
            8'h23  : begin k = 6'h06; m_frac = 20'h3dc26; end // q=  35, k=  6, M20=1301542
            8'h24  : begin k = 6'h06; m_frac = 20'h68119; end // q=  36, k=  6, M20=1474841
            8'h25  : begin k = 6'h06; m_frac = 20'h9802d; end // q=  37, k=  6, M20=1671213
            8'h26  : begin k = 6'h06; m_frac = 20'hce565; end // q=  38, k=  6, M20=1893733
            8'h27  : begin k = 6'h07; m_frac = 20'h05f2c; end // q=  39, k=  7, M20=1072940
            8'h28  : begin k = 6'h07; m_frac = 20'h28d39; end // q=  40, k=  7, M20=1215801
            8'h29  : begin k = 6'h07; m_frac = 20'h50593; end // q=  41, k=  7, M20=1377683
            8'h2a  : begin k = 6'h07; m_frac = 20'h7d21f; end // q=  42, k=  7, M20=1561119
            8'h2b  : begin k = 6'h07; m_frac = 20'hafe13; end // q=  43, k=  7, M20=1768979
            8'h2c  : begin k = 6'h07; m_frac = 20'he9624; end // q=  44, k=  7, M20=2004516
            8'h2d  : begin k = 6'h08; m_frac = 20'h1545b; end // q=  45, k=  8, M20=1135707
            8'h2e  : begin k = 6'h08; m_frac = 20'h3a30d; end // q=  46, k=  8, M20=1286925
            8'h2f  : begin k = 6'h08; m_frac = 20'h64065; end // q=  47, k=  8, M20=1458277
            8'h30  : begin k = 6'h08; m_frac = 20'h936dc; end // q=  48, k=  8, M20=1652444
            8'h31  : begin k = 6'h08; m_frac = 20'hc9251; end // q=  49, k=  8, M20=1872465
            8'h32  : begin k = 6'h09; m_frac = 20'h0301a; end // q=  50, k=  9, M20=1060890
            8'h33  : begin k = 6'h09; m_frac = 20'h257e2; end // q=  51, k=  9, M20=1202146
            8'h34  : begin k = 6'h09; m_frac = 20'h4c922; end // q=  52, k=  9, M20=1362210
            8'h35  : begin k = 6'h09; m_frac = 20'h78da2; end // q=  53, k=  9, M20=1543586
            8'h36  : begin k = 6'h09; m_frac = 20'hab078; end // q=  54, k=  9, M20=1749112
            8'h37  : begin k = 6'h09; m_frac = 20'he3e34; end // q=  55, k=  9, M20=1982004
            8'h38  : begin k = 6'h0a; m_frac = 20'h12288; end // q=  56, k= 10, M20=1122952
            8'h39  : begin k = 6'h0a; m_frac = 20'h36a98; end // q=  57, k= 10, M20=1272472
            8'h3a  : begin k = 6'h0a; m_frac = 20'h6006b; end // q=  58, k= 10, M20=1441899
            8'h3b  : begin k = 6'h0a; m_frac = 20'h8ee5e; end // q=  59, k= 10, M20=1633886
            8'h3c  : begin k = 6'h0a; m_frac = 20'hc402b; end // q=  60, k= 10, M20=1851435
            8'h3d  : begin k = 6'h0b; m_frac = 20'h00190; end // q=  61, k= 11, M20=1048976
            8'h3e  : begin k = 6'h0b; m_frac = 20'h22325; end // q=  62, k= 11, M20=1188645
            8'h3f  : begin k = 6'h0b; m_frac = 20'h48d5f; end // q=  63, k= 11, M20=1346911
            8'h40  : begin k = 6'h0b; m_frac = 20'h749ea; end // q=  64, k= 11, M20=1526250
            8'h41  : begin k = 6'h0b; m_frac = 20'ha63bc; end // q=  65, k= 11, M20=1729468
            8'h42  : begin k = 6'h0b; m_frac = 20'hde740; end // q=  66, k= 11, M20=1959744
            8'h43  : begin k = 6'h0c; m_frac = 20'h0f145; end // q=  67, k= 12, M20=1110341
            8'h44  : begin k = 6'h0c; m_frac = 20'h332c5; end // q=  68, k= 12, M20=1258181
            8'h45  : begin k = 6'h0c; m_frac = 20'h5c12a; end // q=  69, k= 12, M20=1425706
            8'h46  : begin k = 6'h0c; m_frac = 20'h8a6b0; end // q=  70, k= 12, M20=1615536
            8'h47  : begin k = 6'h0c; m_frac = 20'hbeef2; end // q=  71, k= 12, M20=1830642
            8'h48  : begin k = 6'h0c; m_frac = 20'hfa715; end // q=  72, k= 12, M20=2074389
            8'h49  : begin k = 6'h0d; m_frac = 20'h1ef00; end // q=  73, k= 13, M20=1175296
            8'h4a  : begin k = 6'h0d; m_frac = 20'h45248; end // q=  74, k= 13, M20=1331784
            8'h4b  : begin k = 6'h0d; m_frac = 20'h706f5; end // q=  75, k= 13, M20=1509109
            8'h4c  : begin k = 6'h0d; m_frac = 20'ha17dd; end // q=  76, k= 13, M20=1710045
            8'h4d  : begin k = 6'h0d; m_frac = 20'hd9147; end // q=  77, k= 13, M20=1937735
            8'h4e  : begin k = 6'h0e; m_frac = 20'h0c08f; end // q=  78, k= 14, M20=1097871
            8'h4f  : begin k = 6'h0e; m_frac = 20'h2fb92; end // q=  79, k= 14, M20=1244050
            8'h50  : begin k = 6'h0e; m_frac = 20'h5829e; end // q=  80, k= 14, M20=1409694
            8'h51  : begin k = 6'h0e; m_frac = 20'h85fd0; end // q=  81, k= 14, M20=1597392
            8'h52  : begin k = 6'h0e; m_frac = 20'hb9ea3; end // q=  82, k= 14, M20=1810083
            8'h53  : begin k = 6'h0e; m_frac = 20'hf4c14; end // q=  83, k= 14, M20=2051092
            8'h54  : begin k = 6'h0f; m_frac = 20'h1bb70; end // q=  84, k= 15, M20=1162096
            8'h55  : begin k = 6'h0f; m_frac = 20'h417db; end // q=  85, k= 15, M20=1316827
            8'h56  : begin k = 6'h0f; m_frac = 20'h6c4c1; end // q=  86, k= 15, M20=1492161
            8'h57  : begin k = 6'h0f; m_frac = 20'h9ccd8; end // q=  87, k= 15, M20=1690840
            8'h58  : begin k = 6'h0f; m_frac = 20'hd3c45; end // q=  88, k= 15, M20=1915973
            8'h59  : begin k = 6'h10; m_frac = 20'h09065; end // q=  89, k= 16, M20=1085541
            8'h5a  : begin k = 6'h10; m_frac = 20'h2c4ff; end // q=  90, k= 16, M20=1230079
            8'h5b  : begin k = 6'h10; m_frac = 20'h544c6; end // q=  91, k= 16, M20=1393862
            8'h5c  : begin k = 6'h10; m_frac = 20'h819bc; end // q=  92, k= 16, M20=1579452
            8'h5d  : begin k = 6'h10; m_frac = 20'hb4f3a; end // q=  93, k= 16, M20=1789754
            8'h5e  : begin k = 6'h10; m_frac = 20'hef219; end // q=  94, k= 16, M20=2028057
            8'h5f  : begin k = 6'h11; m_frac = 20'h18875; end // q=  95, k= 17, M20=1149045
            8'h60  : begin k = 6'h11; m_frac = 20'h3de16; end // q=  96, k= 17, M20=1302038
            8'h61  : begin k = 6'h11; m_frac = 20'h6834b; end // q=  97, k= 17, M20=1475403
            8'h62  : begin k = 6'h11; m_frac = 20'h982aa; end // q=  98, k= 17, M20=1671850
            8'h63  : begin k = 6'h11; m_frac = 20'hce837; end // q=  99, k= 17, M20=1894455
            8'h64  : begin k = 6'h12; m_frac = 20'h060c5; end // q= 100, k= 18, M20=1073349
            8'h65  : begin k = 6'h12; m_frac = 20'h28f08; end // q= 101, k= 18, M20=1216264
            8'h66  : begin k = 6'h12; m_frac = 20'h507a0; end // q= 102, k= 18, M20=1378208
            8'h67  : begin k = 6'h12; m_frac = 20'h7d472; end // q= 103, k= 18, M20=1561714
            8'h68  : begin k = 6'h12; m_frac = 20'hb00b6; end // q= 104, k= 18, M20=1769654
            8'h69  : begin k = 6'h12; m_frac = 20'he9920; end // q= 105, k= 18, M20=2005280
            8'h6a  : begin k = 6'h13; m_frac = 20'h1560c; end // q= 106, k= 19, M20=1136140
            8'h6b  : begin k = 6'h13; m_frac = 20'h3a4f7; end // q= 107, k= 19, M20=1287415
            8'h6c  : begin k = 6'h13; m_frac = 20'h64291; end // q= 108, k= 19, M20=1458833
            8'h6d  : begin k = 6'h13; m_frac = 20'h93952; end // q= 109, k= 19, M20=1653074
            8'h6e  : begin k = 6'h13; m_frac = 20'hc951a; end // q= 110, k= 19, M20=1873178
            8'h6f  : begin k = 6'h14; m_frac = 20'h031af; end // q= 111, k= 20, M20=1061295
            8'h70  : begin k = 6'h14; m_frac = 20'h259ac; end // q= 112, k= 20, M20=1202604
            8'h71  : begin k = 6'h14; m_frac = 20'h4cb29; end // q= 113, k= 20, M20=1362729
            8'h72  : begin k = 6'h14; m_frac = 20'h78fee; end // q= 114, k= 20, M20=1544174
            8'h73  : begin k = 6'h14; m_frac = 20'hab313; end // q= 115, k= 20, M20=1749779
            8'h74  : begin k = 6'h14; m_frac = 20'he4127; end // q= 116, k= 20, M20=1982759
            8'h75  : begin k = 6'h15; m_frac = 20'h12434; end // q= 117, k= 21, M20=1123380
            8'h76  : begin k = 6'h15; m_frac = 20'h36c7d; end // q= 118, k= 21, M20=1272957
            8'h77  : begin k = 6'h15; m_frac = 20'h60291; end // q= 119, k= 21, M20=1442449
            8'h78  : begin k = 6'h15; m_frac = 20'h8f0cd; end // q= 120, k= 21, M20=1634509
            8'h79  : begin k = 6'h15; m_frac = 20'hc42ed; end // q= 121, k= 21, M20=1852141
            8'h7a  : begin k = 6'h16; m_frac = 20'h0031f; end // q= 122, k= 22, M20=1049375
            8'h7b  : begin k = 6'h16; m_frac = 20'h224ea; end // q= 123, k= 22, M20=1189098
            8'h7c  : begin k = 6'h16; m_frac = 20'h48f61; end // q= 124, k= 22, M20=1347425
            8'h7d  : begin k = 6'h16; m_frac = 20'h74c30; end // q= 125, k= 22, M20=1526832
            8'h7e  : begin k = 6'h16; m_frac = 20'ha664f; end // q= 126, k= 22, M20=1730127
            8'h7f  : begin k = 6'h16; m_frac = 20'hdea2b; end // q= 127, k= 22, M20=1960491
            8'h80  : begin k = 6'h28; m_frac = 20'he355c; end // q=-128, k=-24, M20=1979740
            8'h81  : begin k = 6'h29; m_frac = 20'h11d86; end // q=-127, k=-23, M20=1121670
            8'h82  : begin k = 6'h29; m_frac = 20'h364ea; end // q=-126, k=-23, M20=1271018
            8'h83  : begin k = 6'h29; m_frac = 20'h5f9fc; end // q=-125, k=-23, M20=1440252
            8'h84  : begin k = 6'h29; m_frac = 20'h8e714; end // q=-124, k=-23, M20=1632020
            8'h85  : begin k = 6'h29; m_frac = 20'hc37e8; end // q=-123, k=-23, M20=1849320
            8'h86  : begin k = 6'h29; m_frac = 20'hff9c3; end // q=-122, k=-23, M20=2095555
            8'h87  : begin k = 6'h2a; m_frac = 20'h21dd7; end // q=-121, k=-22, M20=1187287
            8'h88  : begin k = 6'h2a; m_frac = 20'h4875d; end // q=-120, k=-22, M20=1345373
            8'h89  : begin k = 6'h2a; m_frac = 20'h7431b; end // q=-119, k=-22, M20=1524507
            8'h8a  : begin k = 6'h2a; m_frac = 20'ha5c05; end // q=-118, k=-22, M20=1727493
            8'h8b  : begin k = 6'h2a; m_frac = 20'hdde82; end // q=-117, k=-22, M20=1957506
            8'h8c  : begin k = 6'h2b; m_frac = 20'h0ec50; end // q=-116, k=-21, M20=1109072
            8'h8d  : begin k = 6'h2b; m_frac = 20'h32d27; end // q=-115, k=-21, M20=1256743
            8'h8e  : begin k = 6'h2b; m_frac = 20'h5bacd; end // q=-114, k=-21, M20=1424077
            8'h8f  : begin k = 6'h2b; m_frac = 20'h89f7b; end // q=-113, k=-21, M20=1613691
            8'h90  : begin k = 6'h2b; m_frac = 20'hbe6c7; end // q=-112, k=-21, M20=1828551
            8'h91  : begin k = 6'h2b; m_frac = 20'hf9dd4; end // q=-111, k=-21, M20=2072020
            8'h92  : begin k = 6'h2c; m_frac = 20'h1e9c1; end // q=-110, k=-20, M20=1173953
            8'h93  : begin k = 6'h2c; m_frac = 20'h44c57; end // q=-109, k=-20, M20=1330263
            8'h94  : begin k = 6'h2c; m_frac = 20'h70039; end // q=-108, k=-20, M20=1507385
            8'h95  : begin k = 6'h2c; m_frac = 20'ha103b; end // q=-107, k=-20, M20=1708091
            8'h96  : begin k = 6'h2c; m_frac = 20'hd88a1; end // q=-106, k=-20, M20=1935521
            8'h97  : begin k = 6'h2d; m_frac = 20'h0bba8; end // q=-105, k=-19, M20=1096616
            8'h98  : begin k = 6'h2d; m_frac = 20'h2f605; end // q=-104, k=-19, M20=1242629
            8'h99  : begin k = 6'h2d; m_frac = 20'h57c53; end // q=-103, k=-19, M20=1408083
            8'h9a  : begin k = 6'h2d; m_frac = 20'h858b0; end // q=-102, k=-19, M20=1595568
            8'h9b  : begin k = 6'h2d; m_frac = 20'hb968f; end // q=-101, k=-19, M20=1808015
            8'h9c  : begin k = 6'h2d; m_frac = 20'hf42ed; end // q=-100, k=-19, M20=2048749
            8'h9d  : begin k = 6'h2e; m_frac = 20'h1b641; end // q= -99, k=-18, M20=1160769
            8'h9e  : begin k = 6'h2e; m_frac = 20'h411fb; end // q= -98, k=-18, M20=1315323
            8'h9f  : begin k = 6'h2e; m_frac = 20'h6be18; end // q= -97, k=-18, M20=1490456
            8'ha0  : begin k = 6'h2e; m_frac = 20'h9c54c; end // q= -96, k=-18, M20=1688908
            8'ha1  : begin k = 6'h2e; m_frac = 20'hd33b8; end // q= -95, k=-18, M20=1913784
            8'ha2  : begin k = 6'h2f; m_frac = 20'h08b8d; end // q= -94, k=-17, M20=1084301
            8'ha3  : begin k = 6'h2f; m_frac = 20'h2bf81; end // q= -93, k=-17, M20=1228673
            8'ha4  : begin k = 6'h2f; m_frac = 20'h53e8d; end // q= -92, k=-17, M20=1392269
            8'ha5  : begin k = 6'h2f; m_frac = 20'h812b0; end // q= -91, k=-17, M20=1577648
            8'ha6  : begin k = 6'h2f; m_frac = 20'hb473d; end // q= -90, k=-17, M20=1787709
            8'ha7  : begin k = 6'h2f; m_frac = 20'hee90c; end // q= -89, k=-17, M20=2025740
            8'ha8  : begin k = 6'h30; m_frac = 20'h18354; end // q= -88, k=-16, M20=1147732
            8'ha9  : begin k = 6'h30; m_frac = 20'h3d847; end // q= -87, k=-16, M20=1300551
            8'haa  : begin k = 6'h30; m_frac = 20'h67cb5; end // q= -86, k=-16, M20=1473717
            8'hab  : begin k = 6'h30; m_frac = 20'h97b34; end // q= -85, k=-16, M20=1669940
            8'hac  : begin k = 6'h30; m_frac = 20'hcdfc2; end // q= -84, k=-16, M20=1892290
            8'had  : begin k = 6'h31; m_frac = 20'h05bfb; end // q= -83, k=-15, M20=1072123
            8'hae  : begin k = 6'h31; m_frac = 20'h2899a; end // q= -82, k=-15, M20=1214874
            8'haf  : begin k = 6'h31; m_frac = 20'h50179; end // q= -81, k=-15, M20=1376633
            8'hb0  : begin k = 6'h31; m_frac = 20'h7cd7a; end // q= -80, k=-15, M20=1559930
            8'hb1  : begin k = 6'h31; m_frac = 20'haf8d0; end // q= -79, k=-15, M20=1767632
            8'hb2  : begin k = 6'h31; m_frac = 20'he902d; end // q= -78, k=-15, M20=2002989
            8'hb3  : begin k = 6'h32; m_frac = 20'h150fa; end // q= -77, k=-14, M20=1134842
            8'hb4  : begin k = 6'h32; m_frac = 20'h39f39; end // q= -76, k=-14, M20=1285945
            8'hb5  : begin k = 6'h32; m_frac = 20'h63c0e; end // q= -75, k=-14, M20=1457166
            8'hb6  : begin k = 6'h32; m_frac = 20'h931f2; end // q= -74, k=-14, M20=1651186
            8'hb7  : begin k = 6'h32; m_frac = 20'hc8cbe; end // q= -73, k=-14, M20=1871038
            8'hb8  : begin k = 6'h33; m_frac = 20'h02cf2; end // q= -72, k=-13, M20=1060082
            8'hb9  : begin k = 6'h33; m_frac = 20'h2544e; end // q= -71, k=-13, M20=1201230
            8'hba  : begin k = 6'h33; m_frac = 20'h4c514; end // q= -70, k=-13, M20=1361172
            8'hbb  : begin k = 6'h33; m_frac = 20'h7890a; end // q= -69, k=-13, M20=1542410
            8'hbc  : begin k = 6'h33; m_frac = 20'haab44; end // q= -68, k=-13, M20=1747780
            8'hbd  : begin k = 6'h33; m_frac = 20'he384e; end // q= -67, k=-13, M20=1980494
            8'hbe  : begin k = 6'h34; m_frac = 20'h11f31; end // q= -66, k=-12, M20=1122097
            8'hbf  : begin k = 6'h34; m_frac = 20'h366ce; end // q= -65, k=-12, M20=1271502
            8'hc0  : begin k = 6'h34; m_frac = 20'h5fc21; end // q= -64, k=-12, M20=1440801
            8'hc1  : begin k = 6'h34; m_frac = 20'h8e981; end // q= -63, k=-12, M20=1632641
            8'hc2  : begin k = 6'h34; m_frac = 20'hc3aa9; end // q= -62, k=-12, M20=1850025
            8'hc3  : begin k = 6'h34; m_frac = 20'hffce1; end // q= -61, k=-12, M20=2096353
            8'hc4  : begin k = 6'h35; m_frac = 20'h21f9c; end // q= -60, k=-11, M20=1187740
            8'hc5  : begin k = 6'h35; m_frac = 20'h4895d; end // q= -59, k=-11, M20=1345885
            8'hc6  : begin k = 6'h35; m_frac = 20'h74560; end // q= -58, k=-11, M20=1525088
            8'hc7  : begin k = 6'h35; m_frac = 20'ha5e97; end // q= -57, k=-11, M20=1728151
            8'hc8  : begin k = 6'h35; m_frac = 20'hde16c; end // q= -56, k=-11, M20=1958252
            8'hc9  : begin k = 6'h36; m_frac = 20'h0edf7; end // q= -55, k=-10, M20=1109495
            8'hca  : begin k = 6'h36; m_frac = 20'h32f06; end // q= -54, k=-10, M20=1257222
            8'hcb  : begin k = 6'h36; m_frac = 20'h5bcec; end // q= -53, k=-10, M20=1424620
            8'hcc  : begin k = 6'h36; m_frac = 20'h8a1e2; end // q= -52, k=-10, M20=1614306
            8'hcd  : begin k = 6'h36; m_frac = 20'hbe980; end // q= -51, k=-10, M20=1829248
            8'hce  : begin k = 6'h36; m_frac = 20'hfa0e9; end // q= -50, k=-10, M20=2072809
            8'hcf  : begin k = 6'h37; m_frac = 20'h1eb80; end // q= -49, k= -9, M20=1174400
            8'hd0  : begin k = 6'h37; m_frac = 20'h44e52; end // q= -48, k= -9, M20=1330770
            8'hd1  : begin k = 6'h37; m_frac = 20'h70278; end // q= -47, k= -9, M20=1507960
            8'hd2  : begin k = 6'h37; m_frac = 20'ha12c6; end // q= -46, k= -9, M20=1708742
            8'hd3  : begin k = 6'h37; m_frac = 20'hd8b83; end // q= -45, k= -9, M20=1936259
            8'hd4  : begin k = 6'h38; m_frac = 20'h0bd4a; end // q= -44, k= -8, M20=1097034
            8'hd5  : begin k = 6'h38; m_frac = 20'h2f7df; end // q= -43, k= -8, M20=1243103
            8'hd6  : begin k = 6'h38; m_frac = 20'h57e6c; end // q= -42, k= -8, M20=1408620
            8'hd7  : begin k = 6'h38; m_frac = 20'h85b10; end // q= -41, k= -8, M20=1596176
            8'hd8  : begin k = 6'h38; m_frac = 20'hb9940; end // q= -40, k= -8, M20=1808704
            8'hd9  : begin k = 6'h38; m_frac = 20'hf45fa; end // q= -39, k= -8, M20=2049530
            8'hda  : begin k = 6'h39; m_frac = 20'h1b7fb; end // q= -38, k= -7, M20=1161211
            8'hdb  : begin k = 6'h39; m_frac = 20'h413f0; end // q= -37, k= -7, M20=1315824
            8'hdc  : begin k = 6'h39; m_frac = 20'h6c050; end // q= -36, k= -7, M20=1491024
            8'hdd  : begin k = 6'h39; m_frac = 20'h9c7d0; end // q= -35, k= -7, M20=1689552
            8'hde  : begin k = 6'h39; m_frac = 20'hd3691; end // q= -34, k= -7, M20=1914513
            8'hdf  : begin k = 6'h3a; m_frac = 20'h08d2a; end // q= -33, k= -6, M20=1084714
            8'he0  : begin k = 6'h3a; m_frac = 20'h2c156; end // q= -32, k= -6, M20=1229142
            8'he1  : begin k = 6'h3a; m_frac = 20'h540a0; end // q= -31, k= -6, M20=1392800
            8'he2  : begin k = 6'h3a; m_frac = 20'h81509; end // q= -30, k= -6, M20=1578249
            8'he3  : begin k = 6'h3a; m_frac = 20'hb49e7; end // q= -29, k= -6, M20=1788391
            8'he4  : begin k = 6'h3a; m_frac = 20'heec10; end // q= -28, k= -6, M20=2026512
            8'he5  : begin k = 6'h3b; m_frac = 20'h1850a; end // q= -27, k= -5, M20=1148170
            8'he6  : begin k = 6'h3b; m_frac = 20'h3da37; end // q= -26, k= -5, M20=1301047
            8'he7  : begin k = 6'h3b; m_frac = 20'h67ee7; end // q= -25, k= -5, M20=1474279
            8'he8  : begin k = 6'h3b; m_frac = 20'h97db1; end // q= -24, k= -5, M20=1670577
            8'he9  : begin k = 6'h3b; m_frac = 20'hce294; end // q= -23, k= -5, M20=1893012
            8'hea  : begin k = 6'h3c; m_frac = 20'h05d94; end // q= -22, k= -4, M20=1072532
            8'heb  : begin k = 6'h3c; m_frac = 20'h28b69; end // q= -21, k= -4, M20=1215337
            8'hec  : begin k = 6'h3c; m_frac = 20'h50386; end // q= -20, k= -4, M20=1377158
            8'hed  : begin k = 6'h3c; m_frac = 20'h7cfcc; end // q= -19, k= -4, M20=1560524
            8'hee  : begin k = 6'h3c; m_frac = 20'hafb72; end // q= -18, k= -4, M20=1768306
            8'hef  : begin k = 6'h3c; m_frac = 20'he9329; end // q= -17, k= -4, M20=2003753
            8'hf0  : begin k = 6'h3d; m_frac = 20'h152ab; end // q= -16, k= -3, M20=1135275
            8'hf1  : begin k = 6'h3d; m_frac = 20'h3a123; end // q= -15, k= -3, M20=1286435
            8'hf2  : begin k = 6'h3d; m_frac = 20'h63e39; end // q= -14, k= -3, M20=1457721
            8'hf3  : begin k = 6'h3d; m_frac = 20'h93467; end // q= -13, k= -3, M20=1651815
            8'hf4  : begin k = 6'h3d; m_frac = 20'hc8f87; end // q= -12, k= -3, M20=1871751
            8'hf5  : begin k = 6'h3e; m_frac = 20'h02e86; end // q= -11, k= -2, M20=1060486
            8'hf6  : begin k = 6'h3e; m_frac = 20'h25618; end // q= -10, k= -2, M20=1201688
            8'hf7  : begin k = 6'h3e; m_frac = 20'h4c71b; end // q=  -9, k= -2, M20=1361691
            8'hf8  : begin k = 6'h3e; m_frac = 20'h78b56; end // q=  -8, k= -2, M20=1542998
            8'hf9  : begin k = 6'h3e; m_frac = 20'haadde; end // q=  -7, k= -2, M20=1748446
            8'hfa  : begin k = 6'h3e; m_frac = 20'he3b41; end // q=  -6, k= -2, M20=1981249
            8'hfb  : begin k = 6'h3f; m_frac = 20'h120dd; end // q=  -5, k= -1, M20=1122525
            8'hfc  : begin k = 6'h3f; m_frac = 20'h368b3; end // q=  -4, k= -1, M20=1271987
            8'hfd  : begin k = 6'h3f; m_frac = 20'h5fe46; end // q=  -3, k= -1, M20=1441350
            8'hfe  : begin k = 6'h3f; m_frac = 20'h8ebf0; end // q=  -2, k= -1, M20=1633264
            8'hff  : begin k = 6'h3f; m_frac = 20'hc3d6a; end // q=  -1, k= -1, M20=1850730
            default: begin k = 6'sd0; m_frac = 20'd0; end
        endcase
    end
endmodule
