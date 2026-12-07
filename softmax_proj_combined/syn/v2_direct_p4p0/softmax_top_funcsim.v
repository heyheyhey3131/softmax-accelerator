// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Mon Dec  7 15:11:50 2026
// Host        : luwenyuan running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               E:/AntigravityOutputs/rtl_projects/softmax_proj_combined/syn/v2_direct_p4p0/softmax_top_funcsim.v
// Design      : softmax_top
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module softmax_exp_lut
   (O,
    zero1_reg_0,
    \max_q_reg[3] ,
    E,
    wr_is_last_reg,
    vld_o_reg_0,
    p_2_out,
    B,
    mv0,
    \e_q_reg[3]_0 ,
    \e_q_reg[7]_0 ,
    \e_q_reg[11]_0 ,
    \e_q_reg[15]_0 ,
    \acc_reg[19] ,
    \acc_reg[23] ,
    \acc_reg[24] ,
    last_o_reg_0,
    v1,
    clk,
    Q,
    S,
    \d1_reg[6]_0 ,
    zero1_reg_1,
    \acc_reg[3] ,
    \acc_reg[3]_0 ,
    \acc_reg[3]_1 ,
    \acc_reg[3]_2 ,
    \acc_reg[7] ,
    \acc_reg[7]_0 ,
    \acc_reg[7]_1 ,
    \acc_reg[7]_2 ,
    \acc_reg[11] ,
    \acc_reg[11]_0 ,
    data8,
    sel0__0,
    l1,
    \n_last_reg[0] ,
    \FSM_onehot_state_reg[0] ,
    iss_run,
    wr_is_last,
    s_axis_tlast,
    s_axis_tvalid,
    \b1_reg[16] ,
    sel0,
    \d1_reg[0]_0 );
  output [2:0]O;
  output zero1_reg_0;
  output \max_q_reg[3] ;
  output [0:0]E;
  output [0:0]wr_is_last_reg;
  output vld_o_reg_0;
  output [0:0]p_2_out;
  output [16:0]B;
  output mv0;
  output [3:0]\e_q_reg[3]_0 ;
  output [3:0]\e_q_reg[7]_0 ;
  output [3:0]\e_q_reg[11]_0 ;
  output [3:0]\e_q_reg[15]_0 ;
  output [3:0]\acc_reg[19] ;
  output [3:0]\acc_reg[23] ;
  output [0:0]\acc_reg[24] ;
  input last_o_reg_0;
  input v1;
  input clk;
  input [6:0]Q;
  input [3:0]S;
  input [3:0]\d1_reg[6]_0 ;
  input zero1_reg_1;
  input \acc_reg[3] ;
  input \acc_reg[3]_0 ;
  input \acc_reg[3]_1 ;
  input \acc_reg[3]_2 ;
  input \acc_reg[7] ;
  input \acc_reg[7]_0 ;
  input \acc_reg[7]_1 ;
  input \acc_reg[7]_2 ;
  input \acc_reg[11] ;
  input \acc_reg[11]_0 ;
  input [5:0]data8;
  input [7:0]sel0__0;
  input l1;
  input [3:0]\n_last_reg[0] ;
  input \FSM_onehot_state_reg[0] ;
  input iss_run;
  input wr_is_last;
  input s_axis_tlast;
  input s_axis_tvalid;
  input [16:0]\b1_reg[16] ;
  input [0:0]sel0;
  input [0:0]\d1_reg[0]_0 ;

  wire [16:0]B;
  wire [0:0]E;
  wire \FSM_onehot_state_reg[0] ;
  wire [2:0]O;
  wire [6:0]Q;
  wire [3:0]S;
  wire \acc[0]_i_10_n_0 ;
  wire \acc[0]_i_7_n_0 ;
  wire \acc[0]_i_8_n_0 ;
  wire \acc[0]_i_9_n_0 ;
  wire \acc[12]_i_6_n_0 ;
  wire \acc[12]_i_7_n_0 ;
  wire \acc[12]_i_8_n_0 ;
  wire \acc[12]_i_9_n_0 ;
  wire \acc[16]_i_3_n_0 ;
  wire \acc[4]_i_6_n_0 ;
  wire \acc[4]_i_7_n_0 ;
  wire \acc[4]_i_8_n_0 ;
  wire \acc[4]_i_9_n_0 ;
  wire \acc[8]_i_6_n_0 ;
  wire \acc[8]_i_7_n_0 ;
  wire \acc[8]_i_8_n_0 ;
  wire \acc[8]_i_9_n_0 ;
  wire \acc_reg[0]_i_2_n_0 ;
  wire \acc_reg[11] ;
  wire \acc_reg[11]_0 ;
  wire \acc_reg[12]_i_1_n_0 ;
  wire \acc_reg[16]_i_1_n_0 ;
  wire [3:0]\acc_reg[19] ;
  wire \acc_reg[20]_i_1_n_0 ;
  wire [3:0]\acc_reg[23] ;
  wire [0:0]\acc_reg[24] ;
  wire \acc_reg[3] ;
  wire \acc_reg[3]_0 ;
  wire \acc_reg[3]_1 ;
  wire \acc_reg[3]_2 ;
  wire \acc_reg[4]_i_1_n_0 ;
  wire \acc_reg[7] ;
  wire \acc_reg[7]_0 ;
  wire \acc_reg[7]_1 ;
  wire \acc_reg[7]_2 ;
  wire \acc_reg[8]_i_1_n_0 ;
  wire [16:0]\b1_reg[16] ;
  wire clk;
  wire [6:0]d1;
  wire [0:0]\d1_reg[0]_0 ;
  wire [3:0]\d1_reg[6]_0 ;
  wire [4:0]d9;
  wire d9_carry_n_0;
  wire [5:0]data8;
  wire [16:0]e_q;
  wire \e_q[10]_i_1_n_0 ;
  wire \e_q[11]_i_1_n_0 ;
  wire \e_q[12]_i_1_n_0 ;
  wire \e_q[13]_i_1_n_0 ;
  wire \e_q[14]_i_1_n_0 ;
  wire \e_q[15]_i_1_n_0 ;
  wire \e_q[16]_i_1_n_0 ;
  wire \e_q[4]_i_1_n_0 ;
  wire \e_q[5]_i_1_n_0 ;
  wire \e_q[6]_i_1_n_0 ;
  wire \e_q[7]_i_1_n_0 ;
  wire \e_q[8]_i_1_n_0 ;
  wire \e_q[9]_i_1_n_0 ;
  wire [3:0]\e_q_reg[11]_0 ;
  wire [3:0]\e_q_reg[15]_0 ;
  wire [3:0]\e_q_reg[3]_0 ;
  wire [3:0]\e_q_reg[7]_0 ;
  wire exp_e_last;
  wire exp_e_vld;
  wire g0_b0_n_0;
  wire g0_b10_n_0;
  wire g0_b11_n_0;
  wire g0_b12_n_0;
  wire g0_b13_n_0;
  wire g0_b14_n_0;
  wire g0_b15_n_0;
  wire g0_b16_n_0;
  wire g0_b1_n_0;
  wire g0_b2_n_0;
  wire g0_b3_n_0;
  wire g0_b4_n_0;
  wire g0_b5_n_0;
  wire g0_b6_n_0;
  wire g0_b7_n_0;
  wire g0_b8_n_0;
  wire g0_b9_n_0;
  wire g1_b0_n_0;
  wire g1_b1_n_0;
  wire g1_b2_n_0;
  wire g1_b3_n_0;
  wire g1_b4_n_0;
  wire [16:0]in;
  wire iss_run;
  wire l1;
  wire l1_i_1_n_0;
  wire l1_reg_n_0;
  wire last_o_reg_0;
  wire \max_q_reg[3] ;
  wire mv0;
  wire [3:0]\n_last_reg[0] ;
  wire [0:0]p_2_out;
  wire s_axis_tlast;
  wire s_axis_tvalid;
  wire [0:0]sel0;
  wire [7:0]sel0__0;
  wire u_rom_n_0;
  wire u_rom_n_1;
  wire u_rom_n_2;
  wire u_rom_n_3;
  wire u_rom_n_4;
  wire v1;
  wire v1_0;
  wire vld_o_reg_0;
  wire wr_is_last;
  wire [0:0]wr_is_last_reg;
  wire zero1_reg_0;
  wire zero1_reg_1;
  wire [2:0]\NLW_acc_reg[0]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_acc_reg[12]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_acc_reg[16]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_acc_reg[20]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_acc_reg[24]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_acc_reg[24]_i_1_O_UNCONNECTED ;
  wire [2:0]\NLW_acc_reg[4]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_acc_reg[8]_i_1_CO_UNCONNECTED ;
  wire [2:0]NLW_d9_carry_CO_UNCONNECTED;
  wire [3:0]NLW_d9_carry__0_CO_UNCONNECTED;

  LUT6 #(
    .INIT(64'hFFFFFFFFFFFEFEFE)) 
    \FSM_onehot_state[6]_i_1 
       (.I0(\n_last_reg[0] [1]),
        .I1(\FSM_onehot_state_reg[0] ),
        .I2(wr_is_last_reg),
        .I3(exp_e_last),
        .I4(vld_o_reg_0),
        .I5(iss_run),
        .O(E));
  LUT2 #(
    .INIT(4'h8)) 
    \acc[0]_i_1 
       (.I0(exp_e_vld),
        .I1(\n_last_reg[0] [2]),
        .O(vld_o_reg_0));
  LUT3 #(
    .INIT(8'h78)) 
    \acc[0]_i_10 
       (.I0(exp_e_vld),
        .I1(e_q[0]),
        .I2(\acc_reg[3] ),
        .O(\acc[0]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \acc[0]_i_3 
       (.I0(e_q[3]),
        .I1(exp_e_vld),
        .O(in[3]));
  LUT2 #(
    .INIT(4'h8)) 
    \acc[0]_i_4 
       (.I0(e_q[2]),
        .I1(exp_e_vld),
        .O(in[2]));
  LUT2 #(
    .INIT(4'h8)) 
    \acc[0]_i_5 
       (.I0(e_q[1]),
        .I1(exp_e_vld),
        .O(in[1]));
  LUT2 #(
    .INIT(4'h8)) 
    \acc[0]_i_6 
       (.I0(e_q[0]),
        .I1(exp_e_vld),
        .O(in[0]));
  LUT3 #(
    .INIT(8'h78)) 
    \acc[0]_i_7 
       (.I0(exp_e_vld),
        .I1(e_q[3]),
        .I2(\acc_reg[3]_2 ),
        .O(\acc[0]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \acc[0]_i_8 
       (.I0(exp_e_vld),
        .I1(e_q[2]),
        .I2(\acc_reg[3]_1 ),
        .O(\acc[0]_i_8_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \acc[0]_i_9 
       (.I0(exp_e_vld),
        .I1(e_q[1]),
        .I2(\acc_reg[3]_0 ),
        .O(\acc[0]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \acc[12]_i_2 
       (.I0(e_q[15]),
        .I1(exp_e_vld),
        .O(in[15]));
  LUT2 #(
    .INIT(4'h8)) 
    \acc[12]_i_3 
       (.I0(e_q[14]),
        .I1(exp_e_vld),
        .O(in[14]));
  LUT2 #(
    .INIT(4'h8)) 
    \acc[12]_i_4 
       (.I0(e_q[13]),
        .I1(exp_e_vld),
        .O(in[13]));
  LUT2 #(
    .INIT(4'h8)) 
    \acc[12]_i_5 
       (.I0(e_q[12]),
        .I1(exp_e_vld),
        .O(in[12]));
  LUT3 #(
    .INIT(8'h78)) 
    \acc[12]_i_6 
       (.I0(exp_e_vld),
        .I1(e_q[15]),
        .I2(data8[5]),
        .O(\acc[12]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \acc[12]_i_7 
       (.I0(exp_e_vld),
        .I1(e_q[14]),
        .I2(data8[4]),
        .O(\acc[12]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \acc[12]_i_8 
       (.I0(exp_e_vld),
        .I1(e_q[13]),
        .I2(data8[3]),
        .O(\acc[12]_i_8_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \acc[12]_i_9 
       (.I0(exp_e_vld),
        .I1(e_q[12]),
        .I2(data8[2]),
        .O(\acc[12]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \acc[16]_i_2 
       (.I0(e_q[16]),
        .I1(exp_e_vld),
        .O(in[16]));
  LUT3 #(
    .INIT(8'h78)) 
    \acc[16]_i_3 
       (.I0(exp_e_vld),
        .I1(e_q[16]),
        .I2(sel0__0[0]),
        .O(\acc[16]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \acc[4]_i_2 
       (.I0(e_q[7]),
        .I1(exp_e_vld),
        .O(in[7]));
  LUT2 #(
    .INIT(4'h8)) 
    \acc[4]_i_3 
       (.I0(e_q[6]),
        .I1(exp_e_vld),
        .O(in[6]));
  LUT2 #(
    .INIT(4'h8)) 
    \acc[4]_i_4 
       (.I0(e_q[5]),
        .I1(exp_e_vld),
        .O(in[5]));
  LUT2 #(
    .INIT(4'h8)) 
    \acc[4]_i_5 
       (.I0(e_q[4]),
        .I1(exp_e_vld),
        .O(in[4]));
  LUT3 #(
    .INIT(8'h78)) 
    \acc[4]_i_6 
       (.I0(exp_e_vld),
        .I1(e_q[7]),
        .I2(\acc_reg[7]_2 ),
        .O(\acc[4]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \acc[4]_i_7 
       (.I0(exp_e_vld),
        .I1(e_q[6]),
        .I2(\acc_reg[7]_1 ),
        .O(\acc[4]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \acc[4]_i_8 
       (.I0(exp_e_vld),
        .I1(e_q[5]),
        .I2(\acc_reg[7]_0 ),
        .O(\acc[4]_i_8_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \acc[4]_i_9 
       (.I0(exp_e_vld),
        .I1(e_q[4]),
        .I2(\acc_reg[7] ),
        .O(\acc[4]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \acc[8]_i_2 
       (.I0(e_q[11]),
        .I1(exp_e_vld),
        .O(in[11]));
  LUT2 #(
    .INIT(4'h8)) 
    \acc[8]_i_3 
       (.I0(e_q[10]),
        .I1(exp_e_vld),
        .O(in[10]));
  LUT2 #(
    .INIT(4'h8)) 
    \acc[8]_i_4 
       (.I0(e_q[9]),
        .I1(exp_e_vld),
        .O(in[9]));
  LUT2 #(
    .INIT(4'h8)) 
    \acc[8]_i_5 
       (.I0(e_q[8]),
        .I1(exp_e_vld),
        .O(in[8]));
  LUT3 #(
    .INIT(8'h78)) 
    \acc[8]_i_6 
       (.I0(exp_e_vld),
        .I1(e_q[11]),
        .I2(data8[1]),
        .O(\acc[8]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \acc[8]_i_7 
       (.I0(exp_e_vld),
        .I1(e_q[10]),
        .I2(data8[0]),
        .O(\acc[8]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \acc[8]_i_8 
       (.I0(exp_e_vld),
        .I1(e_q[9]),
        .I2(\acc_reg[11]_0 ),
        .O(\acc[8]_i_8_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \acc[8]_i_9 
       (.I0(exp_e_vld),
        .I1(e_q[8]),
        .I2(\acc_reg[11] ),
        .O(\acc[8]_i_9_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[0]_i_2 
       (.CI(1'b0),
        .CO({\acc_reg[0]_i_2_n_0 ,\NLW_acc_reg[0]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(in[3:0]),
        .O(\e_q_reg[3]_0 ),
        .S({\acc[0]_i_7_n_0 ,\acc[0]_i_8_n_0 ,\acc[0]_i_9_n_0 ,\acc[0]_i_10_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[12]_i_1 
       (.CI(\acc_reg[8]_i_1_n_0 ),
        .CO({\acc_reg[12]_i_1_n_0 ,\NLW_acc_reg[12]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(in[15:12]),
        .O(\e_q_reg[15]_0 ),
        .S({\acc[12]_i_6_n_0 ,\acc[12]_i_7_n_0 ,\acc[12]_i_8_n_0 ,\acc[12]_i_9_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[16]_i_1 
       (.CI(\acc_reg[12]_i_1_n_0 ),
        .CO({\acc_reg[16]_i_1_n_0 ,\NLW_acc_reg[16]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,in[16]}),
        .O(\acc_reg[19] ),
        .S({sel0__0[3:1],\acc[16]_i_3_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[20]_i_1 
       (.CI(\acc_reg[16]_i_1_n_0 ),
        .CO({\acc_reg[20]_i_1_n_0 ,\NLW_acc_reg[20]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\acc_reg[23] ),
        .S(sel0__0[7:4]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[24]_i_1 
       (.CI(\acc_reg[20]_i_1_n_0 ),
        .CO(\NLW_acc_reg[24]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_acc_reg[24]_i_1_O_UNCONNECTED [3:1],\acc_reg[24] }),
        .S({1'b0,1'b0,1'b0,sel0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[4]_i_1 
       (.CI(\acc_reg[0]_i_2_n_0 ),
        .CO({\acc_reg[4]_i_1_n_0 ,\NLW_acc_reg[4]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(in[7:4]),
        .O(\e_q_reg[7]_0 ),
        .S({\acc[4]_i_6_n_0 ,\acc[4]_i_7_n_0 ,\acc[4]_i_8_n_0 ,\acc[4]_i_9_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[8]_i_1 
       (.CI(\acc_reg[4]_i_1_n_0 ),
        .CO({\acc_reg[8]_i_1_n_0 ,\NLW_acc_reg[8]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(in[11:8]),
        .O(\e_q_reg[11]_0 ),
        .S({\acc[8]_i_6_n_0 ,\acc[8]_i_7_n_0 ,\acc[8]_i_8_n_0 ,\acc[8]_i_9_n_0 }));
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \d1[6]_i_2 
       (.I0(d9[0]),
        .I1(d9[3]),
        .I2(d9[4]),
        .I3(d9[2]),
        .I4(d9[1]),
        .O(\max_q_reg[3] ));
  FDRE \d1_reg[0] 
       (.C(clk),
        .CE(\d1_reg[0]_0 ),
        .D(d9[0]),
        .Q(d1[0]),
        .R(1'b0));
  FDRE \d1_reg[1] 
       (.C(clk),
        .CE(\d1_reg[0]_0 ),
        .D(d9[1]),
        .Q(d1[1]),
        .R(1'b0));
  FDRE \d1_reg[2] 
       (.C(clk),
        .CE(\d1_reg[0]_0 ),
        .D(d9[2]),
        .Q(d1[2]),
        .R(1'b0));
  FDRE \d1_reg[3] 
       (.C(clk),
        .CE(\d1_reg[0]_0 ),
        .D(d9[3]),
        .Q(d1[3]),
        .R(1'b0));
  FDRE \d1_reg[4] 
       (.C(clk),
        .CE(\d1_reg[0]_0 ),
        .D(d9[4]),
        .Q(d1[4]),
        .R(1'b0));
  FDRE \d1_reg[5] 
       (.C(clk),
        .CE(\d1_reg[0]_0 ),
        .D(O[0]),
        .Q(d1[5]),
        .R(1'b0));
  FDRE \d1_reg[6] 
       (.C(clk),
        .CE(\d1_reg[0]_0 ),
        .D(O[1]),
        .Q(d1[6]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d9_carry
       (.CI(1'b0),
        .CO({d9_carry_n_0,NLW_d9_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b1),
        .DI(Q[3:0]),
        .O(d9[3:0]),
        .S(S));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d9_carry__0
       (.CI(d9_carry_n_0),
        .CO(NLW_d9_carry__0_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,Q[6:4]}),
        .O({O,d9[4]}),
        .S(\d1_reg[6]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \e_q[10]_i_1 
       (.I0(zero1_reg_0),
        .I1(d1[6]),
        .I2(g0_b10_n_0),
        .O(\e_q[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \e_q[11]_i_1 
       (.I0(zero1_reg_0),
        .I1(d1[6]),
        .I2(g0_b11_n_0),
        .O(\e_q[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \e_q[12]_i_1 
       (.I0(zero1_reg_0),
        .I1(d1[6]),
        .I2(g0_b12_n_0),
        .O(\e_q[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \e_q[13]_i_1 
       (.I0(zero1_reg_0),
        .I1(d1[6]),
        .I2(g0_b13_n_0),
        .O(\e_q[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \e_q[14]_i_1 
       (.I0(zero1_reg_0),
        .I1(d1[6]),
        .I2(g0_b14_n_0),
        .O(\e_q[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \e_q[15]_i_1 
       (.I0(zero1_reg_0),
        .I1(d1[6]),
        .I2(g0_b15_n_0),
        .O(\e_q[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \e_q[16]_i_1 
       (.I0(zero1_reg_0),
        .I1(d1[6]),
        .I2(g0_b16_n_0),
        .O(\e_q[16]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \e_q[4]_i_1 
       (.I0(v1_0),
        .I1(zero1_reg_0),
        .O(\e_q[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \e_q[5]_i_1 
       (.I0(zero1_reg_0),
        .I1(d1[6]),
        .I2(g0_b5_n_0),
        .O(\e_q[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \e_q[6]_i_1 
       (.I0(zero1_reg_0),
        .I1(d1[6]),
        .I2(g0_b6_n_0),
        .O(\e_q[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \e_q[7]_i_1 
       (.I0(zero1_reg_0),
        .I1(d1[6]),
        .I2(g0_b7_n_0),
        .O(\e_q[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \e_q[8]_i_1 
       (.I0(zero1_reg_0),
        .I1(d1[6]),
        .I2(g0_b8_n_0),
        .O(\e_q[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \e_q[9]_i_1 
       (.I0(zero1_reg_0),
        .I1(d1[6]),
        .I2(g0_b9_n_0),
        .O(\e_q[9]_i_1_n_0 ));
  FDRE \e_q_reg[0] 
       (.C(clk),
        .CE(v1_0),
        .D(u_rom_n_4),
        .Q(e_q[0]),
        .R(\e_q[4]_i_1_n_0 ));
  FDRE \e_q_reg[10] 
       (.C(clk),
        .CE(v1_0),
        .D(\e_q[10]_i_1_n_0 ),
        .Q(e_q[10]),
        .R(1'b0));
  FDRE \e_q_reg[11] 
       (.C(clk),
        .CE(v1_0),
        .D(\e_q[11]_i_1_n_0 ),
        .Q(e_q[11]),
        .R(1'b0));
  FDRE \e_q_reg[12] 
       (.C(clk),
        .CE(v1_0),
        .D(\e_q[12]_i_1_n_0 ),
        .Q(e_q[12]),
        .R(1'b0));
  FDRE \e_q_reg[13] 
       (.C(clk),
        .CE(v1_0),
        .D(\e_q[13]_i_1_n_0 ),
        .Q(e_q[13]),
        .R(1'b0));
  FDRE \e_q_reg[14] 
       (.C(clk),
        .CE(v1_0),
        .D(\e_q[14]_i_1_n_0 ),
        .Q(e_q[14]),
        .R(1'b0));
  FDRE \e_q_reg[15] 
       (.C(clk),
        .CE(v1_0),
        .D(\e_q[15]_i_1_n_0 ),
        .Q(e_q[15]),
        .R(1'b0));
  FDRE \e_q_reg[16] 
       (.C(clk),
        .CE(v1_0),
        .D(\e_q[16]_i_1_n_0 ),
        .Q(e_q[16]),
        .R(1'b0));
  FDRE \e_q_reg[1] 
       (.C(clk),
        .CE(v1_0),
        .D(u_rom_n_3),
        .Q(e_q[1]),
        .R(\e_q[4]_i_1_n_0 ));
  FDRE \e_q_reg[2] 
       (.C(clk),
        .CE(v1_0),
        .D(u_rom_n_2),
        .Q(e_q[2]),
        .R(\e_q[4]_i_1_n_0 ));
  FDRE \e_q_reg[3] 
       (.C(clk),
        .CE(v1_0),
        .D(u_rom_n_1),
        .Q(e_q[3]),
        .R(\e_q[4]_i_1_n_0 ));
  FDRE \e_q_reg[4] 
       (.C(clk),
        .CE(v1_0),
        .D(u_rom_n_0),
        .Q(e_q[4]),
        .R(\e_q[4]_i_1_n_0 ));
  FDRE \e_q_reg[5] 
       (.C(clk),
        .CE(v1_0),
        .D(\e_q[5]_i_1_n_0 ),
        .Q(e_q[5]),
        .R(1'b0));
  FDRE \e_q_reg[6] 
       (.C(clk),
        .CE(v1_0),
        .D(\e_q[6]_i_1_n_0 ),
        .Q(e_q[6]),
        .R(1'b0));
  FDRE \e_q_reg[7] 
       (.C(clk),
        .CE(v1_0),
        .D(\e_q[7]_i_1_n_0 ),
        .Q(e_q[7]),
        .R(1'b0));
  FDRE \e_q_reg[8] 
       (.C(clk),
        .CE(v1_0),
        .D(\e_q[8]_i_1_n_0 ),
        .Q(e_q[8]),
        .R(1'b0));
  FDRE \e_q_reg[9] 
       (.C(clk),
        .CE(v1_0),
        .D(\e_q[9]_i_1_n_0 ),
        .Q(e_q[9]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h8E76484E5FA731E6)) 
    g0_b0
       (.I0(d1[0]),
        .I1(d1[1]),
        .I2(d1[2]),
        .I3(d1[3]),
        .I4(d1[4]),
        .I5(d1[5]),
        .O(g0_b0_n_0));
  LUT6 #(
    .INIT(64'h04370B663B6698BE)) 
    g0_b1
       (.I0(d1[0]),
        .I1(d1[1]),
        .I2(d1[2]),
        .I3(d1[3]),
        .I4(d1[4]),
        .I5(d1[5]),
        .O(g0_b1_n_0));
  LUT6 #(
    .INIT(64'h00000003F19AC10C)) 
    g0_b10
       (.I0(d1[0]),
        .I1(d1[1]),
        .I2(d1[2]),
        .I3(d1[3]),
        .I4(d1[4]),
        .I5(d1[5]),
        .O(g0_b10_n_0));
  LUT6 #(
    .INIT(64'h000000000F8655F8)) 
    g0_b11
       (.I0(d1[0]),
        .I1(d1[1]),
        .I2(d1[2]),
        .I3(d1[3]),
        .I4(d1[4]),
        .I5(d1[5]),
        .O(g0_b11_n_0));
  LUT6 #(
    .INIT(64'h00000000007E3350)) 
    g0_b12
       (.I0(d1[0]),
        .I1(d1[1]),
        .I2(d1[2]),
        .I3(d1[3]),
        .I4(d1[4]),
        .I5(d1[5]),
        .O(g0_b12_n_0));
  LUT6 #(
    .INIT(64'h000000000001F0CA)) 
    g0_b13
       (.I0(d1[0]),
        .I1(d1[1]),
        .I2(d1[2]),
        .I3(d1[3]),
        .I4(d1[4]),
        .I5(d1[5]),
        .O(g0_b13_n_0));
  LUT6 #(
    .INIT(64'h0000000000000FC6)) 
    g0_b14
       (.I0(d1[0]),
        .I1(d1[1]),
        .I2(d1[2]),
        .I3(d1[3]),
        .I4(d1[4]),
        .I5(d1[5]),
        .O(g0_b14_n_0));
  LUT6 #(
    .INIT(64'h000000000000003E)) 
    g0_b15
       (.I0(d1[0]),
        .I1(d1[1]),
        .I2(d1[2]),
        .I3(d1[3]),
        .I4(d1[4]),
        .I5(d1[5]),
        .O(g0_b15_n_0));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    g0_b16
       (.I0(d1[0]),
        .I1(d1[1]),
        .I2(d1[2]),
        .I3(d1[3]),
        .I4(d1[4]),
        .I5(d1[5]),
        .O(g0_b16_n_0));
  LUT6 #(
    .INIT(64'h57E63AC4475153F4)) 
    g0_b2
       (.I0(d1[0]),
        .I1(d1[1]),
        .I2(d1[2]),
        .I3(d1[3]),
        .I4(d1[4]),
        .I5(d1[5]),
        .O(g0_b2_n_0));
  LUT6 #(
    .INIT(64'hCD46BD1817647F46)) 
    g0_b3
       (.I0(d1[0]),
        .I1(d1[1]),
        .I2(d1[2]),
        .I3(d1[3]),
        .I4(d1[4]),
        .I5(d1[5]),
        .O(g0_b3_n_0));
  LUT6 #(
    .INIT(64'hC32CC5D9B3CE5E8C)) 
    g0_b4
       (.I0(d1[0]),
        .I1(d1[1]),
        .I2(d1[2]),
        .I3(d1[3]),
        .I4(d1[4]),
        .I5(d1[5]),
        .O(g0_b4_n_0));
  LUT6 #(
    .INIT(64'h3F1DA9CF178569CA)) 
    g0_b5
       (.I0(d1[0]),
        .I1(d1[1]),
        .I2(d1[2]),
        .I3(d1[3]),
        .I4(d1[4]),
        .I5(d1[5]),
        .O(g0_b5_n_0));
  LUT6 #(
    .INIT(64'h00FC6490ACCCE45E)) 
    g0_b6
       (.I0(d1[0]),
        .I1(d1[1]),
        .I2(d1[2]),
        .I3(d1[3]),
        .I4(d1[4]),
        .I5(d1[5]),
        .O(g0_b6_n_0));
  LUT6 #(
    .INIT(64'h0003E3B53D2F08CA)) 
    g0_b7
       (.I0(d1[0]),
        .I1(d1[1]),
        .I2(d1[2]),
        .I3(d1[3]),
        .I4(d1[4]),
        .I5(d1[5]),
        .O(g0_b7_n_0));
  LUT6 #(
    .INIT(64'h00001F8C9618963E)) 
    g0_b8
       (.I0(d1[0]),
        .I1(d1[1]),
        .I2(d1[2]),
        .I3(d1[3]),
        .I4(d1[4]),
        .I5(d1[5]),
        .O(g0_b8_n_0));
  LUT6 #(
    .INIT(64'h0000007C72AFA39C)) 
    g0_b9
       (.I0(d1[0]),
        .I1(d1[1]),
        .I2(d1[2]),
        .I3(d1[3]),
        .I4(d1[4]),
        .I5(d1[5]),
        .O(g0_b9_n_0));
  LUT6 #(
    .INIT(64'h000000007FC3929E)) 
    g1_b0
       (.I0(d1[0]),
        .I1(d1[1]),
        .I2(d1[2]),
        .I3(d1[3]),
        .I4(d1[4]),
        .I5(d1[5]),
        .O(g1_b0_n_0));
  LUT6 #(
    .INIT(64'h00000000003F8E4B)) 
    g1_b1
       (.I0(d1[0]),
        .I1(d1[1]),
        .I2(d1[2]),
        .I3(d1[3]),
        .I4(d1[4]),
        .I5(d1[5]),
        .O(g1_b1_n_0));
  LUT6 #(
    .INIT(64'h0000000000007E39)) 
    g1_b2
       (.I0(d1[0]),
        .I1(d1[1]),
        .I2(d1[2]),
        .I3(d1[3]),
        .I4(d1[4]),
        .I5(d1[5]),
        .O(g1_b2_n_0));
  LUT6 #(
    .INIT(64'h00000000000001F8)) 
    g1_b3
       (.I0(d1[0]),
        .I1(d1[1]),
        .I2(d1[2]),
        .I3(d1[3]),
        .I4(d1[4]),
        .I5(d1[5]),
        .O(g1_b3_n_0));
  LUT6 #(
    .INIT(64'h0000000000000007)) 
    g1_b4
       (.I0(d1[0]),
        .I1(d1[1]),
        .I2(d1[2]),
        .I3(d1[3]),
        .I4(d1[4]),
        .I5(d1[5]),
        .O(g1_b4_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    l1_i_1
       (.I0(l1),
        .I1(v1),
        .O(l1_i_1_n_0));
  FDRE l1_reg
       (.C(clk),
        .CE(1'b1),
        .D(l1_i_1_n_0),
        .Q(l1_reg_n_0),
        .R(last_o_reg_0));
  FDRE last_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(l1_reg_n_0),
        .Q(exp_e_last),
        .R(last_o_reg_0));
  LUT3 #(
    .INIT(8'h80)) 
    \ml_reg[1]_srl2___mv_reg_r_0_i_1 
       (.I0(\n_last_reg[0] [0]),
        .I1(exp_e_vld),
        .I2(exp_e_last),
        .O(p_2_out));
  LUT2 #(
    .INIT(4'h8)) 
    \mv_reg[1]_srl2___mv_reg_r_0_i_1 
       (.I0(exp_e_vld),
        .I1(\n_last_reg[0] [0]),
        .O(mv0));
  LUT4 #(
    .INIT(16'hE000)) 
    \n_last[7]_i_1 
       (.I0(wr_is_last),
        .I1(s_axis_tlast),
        .I2(\n_last_reg[0] [3]),
        .I3(s_axis_tvalid),
        .O(wr_is_last_reg));
  LUT4 #(
    .INIT(16'h8F80)) 
    p_lo_reg_i_1
       (.I0(e_q[16]),
        .I1(exp_e_vld),
        .I2(\n_last_reg[0] [0]),
        .I3(\b1_reg[16] [16]),
        .O(B[16]));
  LUT4 #(
    .INIT(16'h8F80)) 
    p_lo_reg_i_10
       (.I0(e_q[7]),
        .I1(exp_e_vld),
        .I2(\n_last_reg[0] [0]),
        .I3(\b1_reg[16] [7]),
        .O(B[7]));
  LUT4 #(
    .INIT(16'h8F80)) 
    p_lo_reg_i_11
       (.I0(e_q[6]),
        .I1(exp_e_vld),
        .I2(\n_last_reg[0] [0]),
        .I3(\b1_reg[16] [6]),
        .O(B[6]));
  LUT4 #(
    .INIT(16'h8F80)) 
    p_lo_reg_i_12
       (.I0(e_q[5]),
        .I1(exp_e_vld),
        .I2(\n_last_reg[0] [0]),
        .I3(\b1_reg[16] [5]),
        .O(B[5]));
  LUT4 #(
    .INIT(16'h8F80)) 
    p_lo_reg_i_13
       (.I0(e_q[4]),
        .I1(exp_e_vld),
        .I2(\n_last_reg[0] [0]),
        .I3(\b1_reg[16] [4]),
        .O(B[4]));
  LUT4 #(
    .INIT(16'h8F80)) 
    p_lo_reg_i_14
       (.I0(e_q[3]),
        .I1(exp_e_vld),
        .I2(\n_last_reg[0] [0]),
        .I3(\b1_reg[16] [3]),
        .O(B[3]));
  LUT4 #(
    .INIT(16'h8F80)) 
    p_lo_reg_i_15
       (.I0(e_q[2]),
        .I1(exp_e_vld),
        .I2(\n_last_reg[0] [0]),
        .I3(\b1_reg[16] [2]),
        .O(B[2]));
  LUT4 #(
    .INIT(16'h8F80)) 
    p_lo_reg_i_16
       (.I0(e_q[1]),
        .I1(exp_e_vld),
        .I2(\n_last_reg[0] [0]),
        .I3(\b1_reg[16] [1]),
        .O(B[1]));
  LUT4 #(
    .INIT(16'h8F80)) 
    p_lo_reg_i_17
       (.I0(e_q[0]),
        .I1(exp_e_vld),
        .I2(\n_last_reg[0] [0]),
        .I3(\b1_reg[16] [0]),
        .O(B[0]));
  LUT4 #(
    .INIT(16'h8F80)) 
    p_lo_reg_i_2
       (.I0(e_q[15]),
        .I1(exp_e_vld),
        .I2(\n_last_reg[0] [0]),
        .I3(\b1_reg[16] [15]),
        .O(B[15]));
  LUT4 #(
    .INIT(16'h8F80)) 
    p_lo_reg_i_3
       (.I0(e_q[14]),
        .I1(exp_e_vld),
        .I2(\n_last_reg[0] [0]),
        .I3(\b1_reg[16] [14]),
        .O(B[14]));
  LUT4 #(
    .INIT(16'h8F80)) 
    p_lo_reg_i_4
       (.I0(e_q[13]),
        .I1(exp_e_vld),
        .I2(\n_last_reg[0] [0]),
        .I3(\b1_reg[16] [13]),
        .O(B[13]));
  LUT4 #(
    .INIT(16'h8F80)) 
    p_lo_reg_i_5
       (.I0(e_q[12]),
        .I1(exp_e_vld),
        .I2(\n_last_reg[0] [0]),
        .I3(\b1_reg[16] [12]),
        .O(B[12]));
  LUT4 #(
    .INIT(16'h8F80)) 
    p_lo_reg_i_6
       (.I0(e_q[11]),
        .I1(exp_e_vld),
        .I2(\n_last_reg[0] [0]),
        .I3(\b1_reg[16] [11]),
        .O(B[11]));
  LUT4 #(
    .INIT(16'h8F80)) 
    p_lo_reg_i_7
       (.I0(e_q[10]),
        .I1(exp_e_vld),
        .I2(\n_last_reg[0] [0]),
        .I3(\b1_reg[16] [10]),
        .O(B[10]));
  LUT4 #(
    .INIT(16'h8F80)) 
    p_lo_reg_i_8
       (.I0(e_q[9]),
        .I1(exp_e_vld),
        .I2(\n_last_reg[0] [0]),
        .I3(\b1_reg[16] [9]),
        .O(B[9]));
  LUT4 #(
    .INIT(16'h8F80)) 
    p_lo_reg_i_9
       (.I0(e_q[8]),
        .I1(exp_e_vld),
        .I2(\n_last_reg[0] [0]),
        .I3(\b1_reg[16] [8]),
        .O(B[8]));
  softmax_exp_lut_rom u_rom
       (.D({u_rom_n_0,u_rom_n_1,u_rom_n_2,u_rom_n_3,u_rom_n_4}),
        .Q(d1[6]),
        .\e_q_reg[0] (g0_b0_n_0),
        .\e_q_reg[0]_0 (g1_b0_n_0),
        .\e_q_reg[1] (g0_b1_n_0),
        .\e_q_reg[1]_0 (g1_b1_n_0),
        .\e_q_reg[2] (g0_b2_n_0),
        .\e_q_reg[2]_0 (g1_b2_n_0),
        .\e_q_reg[3] (g0_b3_n_0),
        .\e_q_reg[3]_0 (g1_b3_n_0),
        .\e_q_reg[4] (g0_b4_n_0),
        .\e_q_reg[4]_0 (g1_b4_n_0));
  FDRE v1_reg
       (.C(clk),
        .CE(1'b1),
        .D(v1),
        .Q(v1_0),
        .R(last_o_reg_0));
  FDRE vld_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(v1_0),
        .Q(exp_e_vld),
        .R(last_o_reg_0));
  FDRE zero1_reg
       (.C(clk),
        .CE(1'b1),
        .D(zero1_reg_1),
        .Q(zero1_reg_0),
        .R(1'b0));
endmodule

module softmax_exp_lut_rom
   (D,
    Q,
    \e_q_reg[0] ,
    \e_q_reg[0]_0 ,
    \e_q_reg[1] ,
    \e_q_reg[1]_0 ,
    \e_q_reg[2] ,
    \e_q_reg[2]_0 ,
    \e_q_reg[3] ,
    \e_q_reg[3]_0 ,
    \e_q_reg[4] ,
    \e_q_reg[4]_0 );
  output [4:0]D;
  input [0:0]Q;
  input \e_q_reg[0] ;
  input \e_q_reg[0]_0 ;
  input \e_q_reg[1] ;
  input \e_q_reg[1]_0 ;
  input \e_q_reg[2] ;
  input \e_q_reg[2]_0 ;
  input \e_q_reg[3] ;
  input \e_q_reg[3]_0 ;
  input \e_q_reg[4] ;
  input \e_q_reg[4]_0 ;

  wire [4:0]D;
  wire [0:0]Q;
  wire \e_q_reg[0] ;
  wire \e_q_reg[0]_0 ;
  wire \e_q_reg[1] ;
  wire \e_q_reg[1]_0 ;
  wire \e_q_reg[2] ;
  wire \e_q_reg[2]_0 ;
  wire \e_q_reg[3] ;
  wire \e_q_reg[3]_0 ;
  wire \e_q_reg[4] ;
  wire \e_q_reg[4]_0 ;

  MUXF7 \e_q_reg[0]_i_1 
       (.I0(\e_q_reg[0] ),
        .I1(\e_q_reg[0]_0 ),
        .O(D[0]),
        .S(Q));
  MUXF7 \e_q_reg[1]_i_1 
       (.I0(\e_q_reg[1] ),
        .I1(\e_q_reg[1]_0 ),
        .O(D[1]),
        .S(Q));
  MUXF7 \e_q_reg[2]_i_1 
       (.I0(\e_q_reg[2] ),
        .I1(\e_q_reg[2]_0 ),
        .O(D[2]),
        .S(Q));
  MUXF7 \e_q_reg[3]_i_1 
       (.I0(\e_q_reg[3] ),
        .I1(\e_q_reg[3]_0 ),
        .O(D[3]),
        .S(Q));
  MUXF7 \e_q_reg[4]_i_2 
       (.I0(\e_q_reg[4] ),
        .I1(\e_q_reg[4]_0 ),
        .O(D[4]),
        .S(Q));
endmodule

module softmax_exp_unit
   (O,
    zero1,
    \max_q_reg[3] ,
    E,
    wr_is_last_reg,
    vld_o_reg,
    p_2_out,
    B,
    mv0,
    \e_q_reg[3] ,
    \e_q_reg[7] ,
    \e_q_reg[11] ,
    \e_q_reg[15] ,
    \acc_reg[19] ,
    \acc_reg[23] ,
    \acc_reg[24] ,
    last_o_reg,
    v1,
    clk,
    Q,
    S,
    \d1_reg[6] ,
    zero1_reg,
    \acc_reg[3] ,
    \acc_reg[3]_0 ,
    \acc_reg[3]_1 ,
    \acc_reg[3]_2 ,
    \acc_reg[7] ,
    \acc_reg[7]_0 ,
    \acc_reg[7]_1 ,
    \acc_reg[7]_2 ,
    \acc_reg[11] ,
    \acc_reg[11]_0 ,
    data8,
    sel0__0,
    l1,
    \n_last_reg[0] ,
    \FSM_onehot_state_reg[0] ,
    iss_run,
    wr_is_last,
    s_axis_tlast,
    s_axis_tvalid,
    \b1_reg[16] ,
    sel0,
    \d1_reg[0] );
  output [2:0]O;
  output zero1;
  output \max_q_reg[3] ;
  output [0:0]E;
  output [0:0]wr_is_last_reg;
  output vld_o_reg;
  output [0:0]p_2_out;
  output [16:0]B;
  output mv0;
  output [3:0]\e_q_reg[3] ;
  output [3:0]\e_q_reg[7] ;
  output [3:0]\e_q_reg[11] ;
  output [3:0]\e_q_reg[15] ;
  output [3:0]\acc_reg[19] ;
  output [3:0]\acc_reg[23] ;
  output [0:0]\acc_reg[24] ;
  input last_o_reg;
  input v1;
  input clk;
  input [6:0]Q;
  input [3:0]S;
  input [3:0]\d1_reg[6] ;
  input zero1_reg;
  input \acc_reg[3] ;
  input \acc_reg[3]_0 ;
  input \acc_reg[3]_1 ;
  input \acc_reg[3]_2 ;
  input \acc_reg[7] ;
  input \acc_reg[7]_0 ;
  input \acc_reg[7]_1 ;
  input \acc_reg[7]_2 ;
  input \acc_reg[11] ;
  input \acc_reg[11]_0 ;
  input [5:0]data8;
  input [7:0]sel0__0;
  input l1;
  input [3:0]\n_last_reg[0] ;
  input \FSM_onehot_state_reg[0] ;
  input iss_run;
  input wr_is_last;
  input s_axis_tlast;
  input s_axis_tvalid;
  input [16:0]\b1_reg[16] ;
  input [0:0]sel0;
  input [0:0]\d1_reg[0] ;

  wire [16:0]B;
  wire [0:0]E;
  wire \FSM_onehot_state_reg[0] ;
  wire [2:0]O;
  wire [6:0]Q;
  wire [3:0]S;
  wire \acc_reg[11] ;
  wire \acc_reg[11]_0 ;
  wire [3:0]\acc_reg[19] ;
  wire [3:0]\acc_reg[23] ;
  wire [0:0]\acc_reg[24] ;
  wire \acc_reg[3] ;
  wire \acc_reg[3]_0 ;
  wire \acc_reg[3]_1 ;
  wire \acc_reg[3]_2 ;
  wire \acc_reg[7] ;
  wire \acc_reg[7]_0 ;
  wire \acc_reg[7]_1 ;
  wire \acc_reg[7]_2 ;
  wire [16:0]\b1_reg[16] ;
  wire clk;
  wire [0:0]\d1_reg[0] ;
  wire [3:0]\d1_reg[6] ;
  wire [5:0]data8;
  wire [3:0]\e_q_reg[11] ;
  wire [3:0]\e_q_reg[15] ;
  wire [3:0]\e_q_reg[3] ;
  wire [3:0]\e_q_reg[7] ;
  wire iss_run;
  wire l1;
  wire last_o_reg;
  wire \max_q_reg[3] ;
  wire mv0;
  wire [3:0]\n_last_reg[0] ;
  wire [0:0]p_2_out;
  wire s_axis_tlast;
  wire s_axis_tvalid;
  wire [0:0]sel0;
  wire [7:0]sel0__0;
  wire v1;
  wire vld_o_reg;
  wire wr_is_last;
  wire [0:0]wr_is_last_reg;
  wire zero1;
  wire zero1_reg;

  softmax_exp_lut \g_dlut.u_dlut 
       (.B(B),
        .E(E),
        .\FSM_onehot_state_reg[0] (\FSM_onehot_state_reg[0] ),
        .O(O),
        .Q(Q),
        .S(S),
        .\acc_reg[11] (\acc_reg[11] ),
        .\acc_reg[11]_0 (\acc_reg[11]_0 ),
        .\acc_reg[19] (\acc_reg[19] ),
        .\acc_reg[23] (\acc_reg[23] ),
        .\acc_reg[24] (\acc_reg[24] ),
        .\acc_reg[3] (\acc_reg[3] ),
        .\acc_reg[3]_0 (\acc_reg[3]_0 ),
        .\acc_reg[3]_1 (\acc_reg[3]_1 ),
        .\acc_reg[3]_2 (\acc_reg[3]_2 ),
        .\acc_reg[7] (\acc_reg[7] ),
        .\acc_reg[7]_0 (\acc_reg[7]_0 ),
        .\acc_reg[7]_1 (\acc_reg[7]_1 ),
        .\acc_reg[7]_2 (\acc_reg[7]_2 ),
        .\b1_reg[16] (\b1_reg[16] ),
        .clk(clk),
        .\d1_reg[0]_0 (\d1_reg[0] ),
        .\d1_reg[6]_0 (\d1_reg[6] ),
        .data8(data8),
        .\e_q_reg[11]_0 (\e_q_reg[11] ),
        .\e_q_reg[15]_0 (\e_q_reg[15] ),
        .\e_q_reg[3]_0 (\e_q_reg[3] ),
        .\e_q_reg[7]_0 (\e_q_reg[7] ),
        .iss_run(iss_run),
        .l1(l1),
        .last_o_reg_0(last_o_reg),
        .\max_q_reg[3] (\max_q_reg[3] ),
        .mv0(mv0),
        .\n_last_reg[0] (\n_last_reg[0] ),
        .p_2_out(p_2_out),
        .s_axis_tlast(s_axis_tlast),
        .s_axis_tvalid(s_axis_tvalid),
        .sel0(sel0),
        .sel0__0(sel0__0),
        .v1(v1),
        .vld_o_reg_0(vld_o_reg),
        .wr_is_last(wr_is_last),
        .wr_is_last_reg(wr_is_last_reg),
        .zero1_reg_0(zero1),
        .zero1_reg_1(zero1_reg));
endmodule

module softmax_in_buf
   (E,
    rdata,
    Q,
    mem_reg_192_255_0_2_0,
    \rdata_reg[7]_0 ,
    mem_reg_192_255_0_2_1,
    s_axis_tvalid,
    clk,
    s_axis_tdata,
    \rdata_reg[0]_0 );
  output [0:0]E;
  output [7:0]rdata;
  input [0:0]Q;
  input [2:0]mem_reg_192_255_0_2_0;
  input \rdata_reg[7]_0 ;
  input [7:0]mem_reg_192_255_0_2_1;
  input s_axis_tvalid;
  input clk;
  input [7:0]s_axis_tdata;
  input [7:0]\rdata_reg[0]_0 ;

  wire [0:0]E;
  wire [0:0]Q;
  wire clk;
  wire mem_reg_0_63_0_2_i_1_n_0;
  wire mem_reg_0_63_0_2_n_0;
  wire mem_reg_0_63_0_2_n_1;
  wire mem_reg_0_63_0_2_n_2;
  wire mem_reg_0_63_3_5_n_0;
  wire mem_reg_0_63_3_5_n_1;
  wire mem_reg_0_63_3_5_n_2;
  wire mem_reg_0_63_6_7_n_0;
  wire mem_reg_0_63_6_7_n_1;
  wire mem_reg_128_191_0_2_i_1_n_0;
  wire mem_reg_128_191_0_2_n_0;
  wire mem_reg_128_191_0_2_n_1;
  wire mem_reg_128_191_0_2_n_2;
  wire mem_reg_128_191_3_5_n_0;
  wire mem_reg_128_191_3_5_n_1;
  wire mem_reg_128_191_3_5_n_2;
  wire mem_reg_128_191_6_7_n_0;
  wire mem_reg_128_191_6_7_n_1;
  wire [2:0]mem_reg_192_255_0_2_0;
  wire [7:0]mem_reg_192_255_0_2_1;
  wire mem_reg_192_255_0_2_i_1_n_0;
  wire mem_reg_192_255_0_2_n_0;
  wire mem_reg_192_255_0_2_n_1;
  wire mem_reg_192_255_0_2_n_2;
  wire mem_reg_192_255_3_5_n_0;
  wire mem_reg_192_255_3_5_n_1;
  wire mem_reg_192_255_3_5_n_2;
  wire mem_reg_192_255_6_7_n_0;
  wire mem_reg_192_255_6_7_n_1;
  wire mem_reg_64_127_0_2_i_1_n_0;
  wire mem_reg_64_127_0_2_n_0;
  wire mem_reg_64_127_0_2_n_1;
  wire mem_reg_64_127_0_2_n_2;
  wire mem_reg_64_127_3_5_n_0;
  wire mem_reg_64_127_3_5_n_1;
  wire mem_reg_64_127_3_5_n_2;
  wire mem_reg_64_127_6_7_n_0;
  wire mem_reg_64_127_6_7_n_1;
  wire [7:0]rdata;
  wire [7:0]rdata0;
  wire [7:0]\rdata_reg[0]_0 ;
  wire \rdata_reg[7]_0 ;
  wire [7:0]s_axis_tdata;
  wire s_axis_tvalid;
  wire NLW_mem_reg_0_63_0_2_DOD_UNCONNECTED;
  wire NLW_mem_reg_0_63_3_5_DOD_UNCONNECTED;
  wire NLW_mem_reg_0_63_6_7_DOC_UNCONNECTED;
  wire NLW_mem_reg_0_63_6_7_DOD_UNCONNECTED;
  wire NLW_mem_reg_128_191_0_2_DOD_UNCONNECTED;
  wire NLW_mem_reg_128_191_3_5_DOD_UNCONNECTED;
  wire NLW_mem_reg_128_191_6_7_DOC_UNCONNECTED;
  wire NLW_mem_reg_128_191_6_7_DOD_UNCONNECTED;
  wire NLW_mem_reg_192_255_0_2_DOD_UNCONNECTED;
  wire NLW_mem_reg_192_255_3_5_DOD_UNCONNECTED;
  wire NLW_mem_reg_192_255_6_7_DOC_UNCONNECTED;
  wire NLW_mem_reg_192_255_6_7_DOD_UNCONNECTED;
  wire NLW_mem_reg_64_127_0_2_DOD_UNCONNECTED;
  wire NLW_mem_reg_64_127_3_5_DOD_UNCONNECTED;
  wire NLW_mem_reg_64_127_6_7_DOC_UNCONNECTED;
  wire NLW_mem_reg_64_127_6_7_DOD_UNCONNECTED;

  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "softmax_top/u_in_buf/mem_reg" *) 
  (* RTL_RAM_STYLE = "distributed" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "2" *) 
  RAM64M mem_reg_0_63_0_2
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_0_2_1[5:0]),
        .DIA(s_axis_tdata[0]),
        .DIB(s_axis_tdata[1]),
        .DIC(s_axis_tdata[2]),
        .DID(1'b0),
        .DOA(mem_reg_0_63_0_2_n_0),
        .DOB(mem_reg_0_63_0_2_n_1),
        .DOC(mem_reg_0_63_0_2_n_2),
        .DOD(NLW_mem_reg_0_63_0_2_DOD_UNCONNECTED),
        .WCLK(clk),
        .WE(mem_reg_0_63_0_2_i_1_n_0));
  LUT4 #(
    .INIT(16'h1000)) 
    mem_reg_0_63_0_2_i_1
       (.I0(mem_reg_192_255_0_2_1[6]),
        .I1(mem_reg_192_255_0_2_1[7]),
        .I2(mem_reg_192_255_0_2_0[2]),
        .I3(s_axis_tvalid),
        .O(mem_reg_0_63_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "softmax_top/u_in_buf/mem_reg" *) 
  (* RTL_RAM_STYLE = "distributed" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "5" *) 
  RAM64M mem_reg_0_63_3_5
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_0_2_1[5:0]),
        .DIA(s_axis_tdata[3]),
        .DIB(s_axis_tdata[4]),
        .DIC(s_axis_tdata[5]),
        .DID(1'b0),
        .DOA(mem_reg_0_63_3_5_n_0),
        .DOB(mem_reg_0_63_3_5_n_1),
        .DOC(mem_reg_0_63_3_5_n_2),
        .DOD(NLW_mem_reg_0_63_3_5_DOD_UNCONNECTED),
        .WCLK(clk),
        .WE(mem_reg_0_63_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "softmax_top/u_in_buf/mem_reg" *) 
  (* RTL_RAM_STYLE = "distributed" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "7" *) 
  RAM64M mem_reg_0_63_6_7
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_0_2_1[5:0]),
        .DIA(s_axis_tdata[6]),
        .DIB(s_axis_tdata[7]),
        .DIC(1'b0),
        .DID(1'b0),
        .DOA(mem_reg_0_63_6_7_n_0),
        .DOB(mem_reg_0_63_6_7_n_1),
        .DOC(NLW_mem_reg_0_63_6_7_DOC_UNCONNECTED),
        .DOD(NLW_mem_reg_0_63_6_7_DOD_UNCONNECTED),
        .WCLK(clk),
        .WE(mem_reg_0_63_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "softmax_top/u_in_buf/mem_reg" *) 
  (* RTL_RAM_STYLE = "distributed" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "128" *) 
  (* ram_addr_end = "191" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "2" *) 
  RAM64M mem_reg_128_191_0_2
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_0_2_1[5:0]),
        .DIA(s_axis_tdata[0]),
        .DIB(s_axis_tdata[1]),
        .DIC(s_axis_tdata[2]),
        .DID(1'b0),
        .DOA(mem_reg_128_191_0_2_n_0),
        .DOB(mem_reg_128_191_0_2_n_1),
        .DOC(mem_reg_128_191_0_2_n_2),
        .DOD(NLW_mem_reg_128_191_0_2_DOD_UNCONNECTED),
        .WCLK(clk),
        .WE(mem_reg_128_191_0_2_i_1_n_0));
  LUT4 #(
    .INIT(16'h4000)) 
    mem_reg_128_191_0_2_i_1
       (.I0(mem_reg_192_255_0_2_1[6]),
        .I1(mem_reg_192_255_0_2_1[7]),
        .I2(s_axis_tvalid),
        .I3(mem_reg_192_255_0_2_0[2]),
        .O(mem_reg_128_191_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "softmax_top/u_in_buf/mem_reg" *) 
  (* RTL_RAM_STYLE = "distributed" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "128" *) 
  (* ram_addr_end = "191" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "5" *) 
  RAM64M mem_reg_128_191_3_5
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_0_2_1[5:0]),
        .DIA(s_axis_tdata[3]),
        .DIB(s_axis_tdata[4]),
        .DIC(s_axis_tdata[5]),
        .DID(1'b0),
        .DOA(mem_reg_128_191_3_5_n_0),
        .DOB(mem_reg_128_191_3_5_n_1),
        .DOC(mem_reg_128_191_3_5_n_2),
        .DOD(NLW_mem_reg_128_191_3_5_DOD_UNCONNECTED),
        .WCLK(clk),
        .WE(mem_reg_128_191_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "softmax_top/u_in_buf/mem_reg" *) 
  (* RTL_RAM_STYLE = "distributed" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "128" *) 
  (* ram_addr_end = "191" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "7" *) 
  RAM64M mem_reg_128_191_6_7
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_0_2_1[5:0]),
        .DIA(s_axis_tdata[6]),
        .DIB(s_axis_tdata[7]),
        .DIC(1'b0),
        .DID(1'b0),
        .DOA(mem_reg_128_191_6_7_n_0),
        .DOB(mem_reg_128_191_6_7_n_1),
        .DOC(NLW_mem_reg_128_191_6_7_DOC_UNCONNECTED),
        .DOD(NLW_mem_reg_128_191_6_7_DOD_UNCONNECTED),
        .WCLK(clk),
        .WE(mem_reg_128_191_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "softmax_top/u_in_buf/mem_reg" *) 
  (* RTL_RAM_STYLE = "distributed" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "192" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "2" *) 
  RAM64M mem_reg_192_255_0_2
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_0_2_1[5:0]),
        .DIA(s_axis_tdata[0]),
        .DIB(s_axis_tdata[1]),
        .DIC(s_axis_tdata[2]),
        .DID(1'b0),
        .DOA(mem_reg_192_255_0_2_n_0),
        .DOB(mem_reg_192_255_0_2_n_1),
        .DOC(mem_reg_192_255_0_2_n_2),
        .DOD(NLW_mem_reg_192_255_0_2_DOD_UNCONNECTED),
        .WCLK(clk),
        .WE(mem_reg_192_255_0_2_i_1_n_0));
  LUT4 #(
    .INIT(16'h8000)) 
    mem_reg_192_255_0_2_i_1
       (.I0(mem_reg_192_255_0_2_1[6]),
        .I1(mem_reg_192_255_0_2_1[7]),
        .I2(mem_reg_192_255_0_2_0[2]),
        .I3(s_axis_tvalid),
        .O(mem_reg_192_255_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "softmax_top/u_in_buf/mem_reg" *) 
  (* RTL_RAM_STYLE = "distributed" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "192" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "5" *) 
  RAM64M mem_reg_192_255_3_5
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_0_2_1[5:0]),
        .DIA(s_axis_tdata[3]),
        .DIB(s_axis_tdata[4]),
        .DIC(s_axis_tdata[5]),
        .DID(1'b0),
        .DOA(mem_reg_192_255_3_5_n_0),
        .DOB(mem_reg_192_255_3_5_n_1),
        .DOC(mem_reg_192_255_3_5_n_2),
        .DOD(NLW_mem_reg_192_255_3_5_DOD_UNCONNECTED),
        .WCLK(clk),
        .WE(mem_reg_192_255_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "softmax_top/u_in_buf/mem_reg" *) 
  (* RTL_RAM_STYLE = "distributed" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "192" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "7" *) 
  RAM64M mem_reg_192_255_6_7
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_0_2_1[5:0]),
        .DIA(s_axis_tdata[6]),
        .DIB(s_axis_tdata[7]),
        .DIC(1'b0),
        .DID(1'b0),
        .DOA(mem_reg_192_255_6_7_n_0),
        .DOB(mem_reg_192_255_6_7_n_1),
        .DOC(NLW_mem_reg_192_255_6_7_DOC_UNCONNECTED),
        .DOD(NLW_mem_reg_192_255_6_7_DOD_UNCONNECTED),
        .WCLK(clk),
        .WE(mem_reg_192_255_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "softmax_top/u_in_buf/mem_reg" *) 
  (* RTL_RAM_STYLE = "distributed" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "64" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "2" *) 
  RAM64M mem_reg_64_127_0_2
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_0_2_1[5:0]),
        .DIA(s_axis_tdata[0]),
        .DIB(s_axis_tdata[1]),
        .DIC(s_axis_tdata[2]),
        .DID(1'b0),
        .DOA(mem_reg_64_127_0_2_n_0),
        .DOB(mem_reg_64_127_0_2_n_1),
        .DOC(mem_reg_64_127_0_2_n_2),
        .DOD(NLW_mem_reg_64_127_0_2_DOD_UNCONNECTED),
        .WCLK(clk),
        .WE(mem_reg_64_127_0_2_i_1_n_0));
  LUT4 #(
    .INIT(16'h4000)) 
    mem_reg_64_127_0_2_i_1
       (.I0(mem_reg_192_255_0_2_1[7]),
        .I1(mem_reg_192_255_0_2_1[6]),
        .I2(s_axis_tvalid),
        .I3(mem_reg_192_255_0_2_0[2]),
        .O(mem_reg_64_127_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "softmax_top/u_in_buf/mem_reg" *) 
  (* RTL_RAM_STYLE = "distributed" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "64" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "5" *) 
  RAM64M mem_reg_64_127_3_5
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_0_2_1[5:0]),
        .DIA(s_axis_tdata[3]),
        .DIB(s_axis_tdata[4]),
        .DIC(s_axis_tdata[5]),
        .DID(1'b0),
        .DOA(mem_reg_64_127_3_5_n_0),
        .DOB(mem_reg_64_127_3_5_n_1),
        .DOC(mem_reg_64_127_3_5_n_2),
        .DOD(NLW_mem_reg_64_127_3_5_DOD_UNCONNECTED),
        .WCLK(clk),
        .WE(mem_reg_64_127_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "softmax_top/u_in_buf/mem_reg" *) 
  (* RTL_RAM_STYLE = "distributed" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "64" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "7" *) 
  RAM64M mem_reg_64_127_6_7
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_0_2_1[5:0]),
        .DIA(s_axis_tdata[6]),
        .DIB(s_axis_tdata[7]),
        .DIC(1'b0),
        .DID(1'b0),
        .DOA(mem_reg_64_127_6_7_n_0),
        .DOB(mem_reg_64_127_6_7_n_1),
        .DOC(NLW_mem_reg_64_127_6_7_DOC_UNCONNECTED),
        .DOD(NLW_mem_reg_64_127_6_7_DOD_UNCONNECTED),
        .WCLK(clk),
        .WE(mem_reg_64_127_0_2_i_1_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0]_i_1 
       (.I0(mem_reg_192_255_0_2_n_0),
        .I1(mem_reg_128_191_0_2_n_0),
        .I2(\rdata_reg[0]_0 [7]),
        .I3(mem_reg_64_127_0_2_n_0),
        .I4(\rdata_reg[0]_0 [6]),
        .I5(mem_reg_0_63_0_2_n_0),
        .O(rdata0[0]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1]_i_1 
       (.I0(mem_reg_192_255_0_2_n_1),
        .I1(mem_reg_128_191_0_2_n_1),
        .I2(\rdata_reg[0]_0 [7]),
        .I3(mem_reg_64_127_0_2_n_1),
        .I4(\rdata_reg[0]_0 [6]),
        .I5(mem_reg_0_63_0_2_n_1),
        .O(rdata0[1]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2]_i_1 
       (.I0(mem_reg_192_255_0_2_n_2),
        .I1(mem_reg_128_191_0_2_n_2),
        .I2(\rdata_reg[0]_0 [7]),
        .I3(mem_reg_64_127_0_2_n_2),
        .I4(\rdata_reg[0]_0 [6]),
        .I5(mem_reg_0_63_0_2_n_2),
        .O(rdata0[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3]_i_1 
       (.I0(mem_reg_192_255_3_5_n_0),
        .I1(mem_reg_128_191_3_5_n_0),
        .I2(\rdata_reg[0]_0 [7]),
        .I3(mem_reg_64_127_3_5_n_0),
        .I4(\rdata_reg[0]_0 [6]),
        .I5(mem_reg_0_63_3_5_n_0),
        .O(rdata0[3]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[4]_i_1 
       (.I0(mem_reg_192_255_3_5_n_1),
        .I1(mem_reg_128_191_3_5_n_1),
        .I2(\rdata_reg[0]_0 [7]),
        .I3(mem_reg_64_127_3_5_n_1),
        .I4(\rdata_reg[0]_0 [6]),
        .I5(mem_reg_0_63_3_5_n_1),
        .O(rdata0[4]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[5]_i_1 
       (.I0(mem_reg_192_255_3_5_n_2),
        .I1(mem_reg_128_191_3_5_n_2),
        .I2(\rdata_reg[0]_0 [7]),
        .I3(mem_reg_64_127_3_5_n_2),
        .I4(\rdata_reg[0]_0 [6]),
        .I5(mem_reg_0_63_3_5_n_2),
        .O(rdata0[5]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[6]_i_1 
       (.I0(mem_reg_192_255_6_7_n_0),
        .I1(mem_reg_128_191_6_7_n_0),
        .I2(\rdata_reg[0]_0 [7]),
        .I3(mem_reg_64_127_6_7_n_0),
        .I4(\rdata_reg[0]_0 [6]),
        .I5(mem_reg_0_63_6_7_n_0),
        .O(rdata0[6]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[7]_i_1 
       (.I0(mem_reg_192_255_6_7_n_1),
        .I1(mem_reg_128_191_6_7_n_1),
        .I2(\rdata_reg[0]_0 [7]),
        .I3(mem_reg_64_127_6_7_n_1),
        .I4(\rdata_reg[0]_0 [6]),
        .I5(mem_reg_0_63_6_7_n_1),
        .O(rdata0[7]));
  FDRE \rdata_reg[0] 
       (.C(clk),
        .CE(E),
        .D(rdata0[0]),
        .Q(rdata[0]),
        .R(1'b0));
  FDRE \rdata_reg[1] 
       (.C(clk),
        .CE(E),
        .D(rdata0[1]),
        .Q(rdata[1]),
        .R(1'b0));
  FDRE \rdata_reg[2] 
       (.C(clk),
        .CE(E),
        .D(rdata0[2]),
        .Q(rdata[2]),
        .R(1'b0));
  FDRE \rdata_reg[3] 
       (.C(clk),
        .CE(E),
        .D(rdata0[3]),
        .Q(rdata[3]),
        .R(1'b0));
  FDRE \rdata_reg[4] 
       (.C(clk),
        .CE(E),
        .D(rdata0[4]),
        .Q(rdata[4]),
        .R(1'b0));
  FDRE \rdata_reg[5] 
       (.C(clk),
        .CE(E),
        .D(rdata0[5]),
        .Q(rdata[5]),
        .R(1'b0));
  FDRE \rdata_reg[6] 
       (.C(clk),
        .CE(E),
        .D(rdata0[6]),
        .Q(rdata[6]),
        .R(1'b0));
  FDRE \rdata_reg[7] 
       (.C(clk),
        .CE(E),
        .D(rdata0[7]),
        .Q(rdata[7]),
        .R(1'b0));
  LUT4 #(
    .INIT(16'hF400)) 
    v1_i_1
       (.I0(Q),
        .I1(mem_reg_192_255_0_2_0[0]),
        .I2(mem_reg_192_255_0_2_0[1]),
        .I3(\rdata_reg[7]_0 ),
        .O(E));
endmodule

module softmax_max
   (v1_reg,
    \max_q_reg[6]_0 ,
    v1_reg_0,
    \max_q_reg[7]_0 ,
    S,
    O,
    zero1_reg,
    v1,
    s_axis_tvalid,
    Q,
    wr_first,
    s_axis_tdata,
    zero1,
    rdata,
    clk);
  output [0:0]v1_reg;
  output [6:0]\max_q_reg[6]_0 ;
  output v1_reg_0;
  output [3:0]\max_q_reg[7]_0 ;
  output [3:0]S;
  input [2:0]O;
  input zero1_reg;
  input v1;
  input s_axis_tvalid;
  input [0:0]Q;
  input wr_first;
  input [7:0]s_axis_tdata;
  input zero1;
  input [7:0]rdata;
  input clk;

  wire [2:0]O;
  wire [0:0]Q;
  wire [3:0]S;
  wire clk;
  wire [7:7]max_q;
  wire max_q2_carry_i_1_n_0;
  wire max_q2_carry_i_2_n_0;
  wire max_q2_carry_i_3_n_0;
  wire max_q2_carry_i_4_n_0;
  wire max_q2_carry_i_5_n_0;
  wire max_q2_carry_i_6_n_0;
  wire max_q2_carry_i_7_n_0;
  wire max_q2_carry_i_8_n_0;
  wire max_q2_carry_n_0;
  wire \max_q[7]_i_1_n_0 ;
  wire [6:0]\max_q_reg[6]_0 ;
  wire [3:0]\max_q_reg[7]_0 ;
  wire [7:0]rdata;
  wire [7:0]s_axis_tdata;
  wire s_axis_tvalid;
  wire v1;
  wire [0:0]v1_reg;
  wire v1_reg_0;
  wire wr_first;
  wire zero1;
  wire zero1_reg;
  wire [2:0]NLW_max_q2_carry_CO_UNCONNECTED;
  wire [3:0]NLW_max_q2_carry_O_UNCONNECTED;

  LUT5 #(
    .INIT(32'h00004F00)) 
    \d1[6]_i_1 
       (.I0(O[0]),
        .I1(zero1_reg),
        .I2(O[1]),
        .I3(v1),
        .I4(O[2]),
        .O(v1_reg));
  LUT2 #(
    .INIT(4'h9)) 
    d9_carry__0_i_1
       (.I0(max_q),
        .I1(rdata[7]),
        .O(\max_q_reg[7]_0 [3]));
  LUT2 #(
    .INIT(4'h9)) 
    d9_carry__0_i_2
       (.I0(\max_q_reg[6]_0 [6]),
        .I1(rdata[6]),
        .O(\max_q_reg[7]_0 [2]));
  LUT2 #(
    .INIT(4'h9)) 
    d9_carry__0_i_3
       (.I0(\max_q_reg[6]_0 [5]),
        .I1(rdata[5]),
        .O(\max_q_reg[7]_0 [1]));
  LUT2 #(
    .INIT(4'h9)) 
    d9_carry__0_i_4
       (.I0(\max_q_reg[6]_0 [4]),
        .I1(rdata[4]),
        .O(\max_q_reg[7]_0 [0]));
  LUT2 #(
    .INIT(4'h9)) 
    d9_carry_i_1
       (.I0(\max_q_reg[6]_0 [3]),
        .I1(rdata[3]),
        .O(S[3]));
  LUT2 #(
    .INIT(4'h9)) 
    d9_carry_i_2
       (.I0(\max_q_reg[6]_0 [2]),
        .I1(rdata[2]),
        .O(S[2]));
  LUT2 #(
    .INIT(4'h9)) 
    d9_carry_i_3
       (.I0(\max_q_reg[6]_0 [1]),
        .I1(rdata[1]),
        .O(S[1]));
  LUT2 #(
    .INIT(4'h9)) 
    d9_carry_i_4
       (.I0(\max_q_reg[6]_0 [0]),
        .I1(rdata[0]),
        .O(S[0]));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 max_q2_carry
       (.CI(1'b0),
        .CO({max_q2_carry_n_0,NLW_max_q2_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({max_q2_carry_i_1_n_0,max_q2_carry_i_2_n_0,max_q2_carry_i_3_n_0,max_q2_carry_i_4_n_0}),
        .O(NLW_max_q2_carry_O_UNCONNECTED[3:0]),
        .S({max_q2_carry_i_5_n_0,max_q2_carry_i_6_n_0,max_q2_carry_i_7_n_0,max_q2_carry_i_8_n_0}));
  LUT4 #(
    .INIT(16'h2F02)) 
    max_q2_carry_i_1
       (.I0(s_axis_tdata[6]),
        .I1(\max_q_reg[6]_0 [6]),
        .I2(s_axis_tdata[7]),
        .I3(max_q),
        .O(max_q2_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    max_q2_carry_i_2
       (.I0(s_axis_tdata[4]),
        .I1(\max_q_reg[6]_0 [4]),
        .I2(\max_q_reg[6]_0 [5]),
        .I3(s_axis_tdata[5]),
        .O(max_q2_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    max_q2_carry_i_3
       (.I0(s_axis_tdata[2]),
        .I1(\max_q_reg[6]_0 [2]),
        .I2(\max_q_reg[6]_0 [3]),
        .I3(s_axis_tdata[3]),
        .O(max_q2_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    max_q2_carry_i_4
       (.I0(s_axis_tdata[0]),
        .I1(\max_q_reg[6]_0 [0]),
        .I2(\max_q_reg[6]_0 [1]),
        .I3(s_axis_tdata[1]),
        .O(max_q2_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    max_q2_carry_i_5
       (.I0(\max_q_reg[6]_0 [6]),
        .I1(s_axis_tdata[6]),
        .I2(s_axis_tdata[7]),
        .I3(max_q),
        .O(max_q2_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    max_q2_carry_i_6
       (.I0(\max_q_reg[6]_0 [4]),
        .I1(s_axis_tdata[4]),
        .I2(\max_q_reg[6]_0 [5]),
        .I3(s_axis_tdata[5]),
        .O(max_q2_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    max_q2_carry_i_7
       (.I0(\max_q_reg[6]_0 [2]),
        .I1(s_axis_tdata[2]),
        .I2(\max_q_reg[6]_0 [3]),
        .I3(s_axis_tdata[3]),
        .O(max_q2_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    max_q2_carry_i_8
       (.I0(\max_q_reg[6]_0 [0]),
        .I1(s_axis_tdata[0]),
        .I2(\max_q_reg[6]_0 [1]),
        .I3(s_axis_tdata[1]),
        .O(max_q2_carry_i_8_n_0));
  LUT4 #(
    .INIT(16'hC080)) 
    \max_q[7]_i_1 
       (.I0(max_q2_carry_n_0),
        .I1(s_axis_tvalid),
        .I2(Q),
        .I3(wr_first),
        .O(\max_q[7]_i_1_n_0 ));
  FDRE \max_q_reg[0] 
       (.C(clk),
        .CE(\max_q[7]_i_1_n_0 ),
        .D(s_axis_tdata[0]),
        .Q(\max_q_reg[6]_0 [0]),
        .R(1'b0));
  FDRE \max_q_reg[1] 
       (.C(clk),
        .CE(\max_q[7]_i_1_n_0 ),
        .D(s_axis_tdata[1]),
        .Q(\max_q_reg[6]_0 [1]),
        .R(1'b0));
  FDRE \max_q_reg[2] 
       (.C(clk),
        .CE(\max_q[7]_i_1_n_0 ),
        .D(s_axis_tdata[2]),
        .Q(\max_q_reg[6]_0 [2]),
        .R(1'b0));
  FDRE \max_q_reg[3] 
       (.C(clk),
        .CE(\max_q[7]_i_1_n_0 ),
        .D(s_axis_tdata[3]),
        .Q(\max_q_reg[6]_0 [3]),
        .R(1'b0));
  FDRE \max_q_reg[4] 
       (.C(clk),
        .CE(\max_q[7]_i_1_n_0 ),
        .D(s_axis_tdata[4]),
        .Q(\max_q_reg[6]_0 [4]),
        .R(1'b0));
  FDRE \max_q_reg[5] 
       (.C(clk),
        .CE(\max_q[7]_i_1_n_0 ),
        .D(s_axis_tdata[5]),
        .Q(\max_q_reg[6]_0 [5]),
        .R(1'b0));
  FDRE \max_q_reg[6] 
       (.C(clk),
        .CE(\max_q[7]_i_1_n_0 ),
        .D(s_axis_tdata[6]),
        .Q(\max_q_reg[6]_0 [6]),
        .R(1'b0));
  FDRE \max_q_reg[7] 
       (.C(clk),
        .CE(\max_q[7]_i_1_n_0 ),
        .D(s_axis_tdata[7]),
        .Q(max_q),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hEFAAFFFFEFAA0000)) 
    zero1_i_1
       (.I0(O[2]),
        .I1(O[0]),
        .I2(zero1_reg),
        .I3(O[1]),
        .I4(v1),
        .I5(zero1),
        .O(v1_reg_0));
endmodule

module softmax_mul25
   (p_lo_d,
    P,
    SS,
    in6,
    clk,
    Q,
    B,
    out,
    p_hi_reg_0,
    \c1_reg[24]_0 ,
    mv,
    rm0_carry__4_i_1_psdsp_n_alias,
    \P[23]_alias ,
    \<const1>_alias ,
    \<const0>_alias ,
    rm0_carry__4_i_2_psdsp_n_alias,
    \P[22]_alias ,
    rm0_carry__4_i_3_psdsp_n_alias,
    \P[21]_alias ,
    rm0_carry__4_i_4_psdsp_n_alias,
    \P[20]_alias ,
    rm0_carry__3_i_1_psdsp_n_alias,
    \P[19]_alias ,
    rm0_carry__3_i_2_psdsp_n_alias,
    \P[18]_alias ,
    rm0_carry__3_i_3_psdsp_n_alias,
    \P[17]_alias ,
    rm0_carry__3_i_4_psdsp_n_alias,
    \P[16]_alias );
  output [0:0]p_lo_d;
  output [23:0]P;
  output [0:0]SS;
  output [23:0]in6;
  input clk;
  input [0:0]Q;
  input [16:0]B;
  input [23:0]out;
  input [7:0]p_hi_reg_0;
  input [7:0]\c1_reg[24]_0 ;
  input [0:0]mv;
  output rm0_carry__4_i_1_psdsp_n_alias;
  input \P[23]_alias ;
  output \<const1>_alias ;
  output \<const0>_alias ;
  output rm0_carry__4_i_2_psdsp_n_alias;
  input \P[22]_alias ;
  output rm0_carry__4_i_3_psdsp_n_alias;
  input \P[21]_alias ;
  output rm0_carry__4_i_4_psdsp_n_alias;
  input \P[20]_alias ;
  output rm0_carry__3_i_1_psdsp_n_alias;
  input \P[19]_alias ;
  output rm0_carry__3_i_2_psdsp_n_alias;
  input \P[18]_alias ;
  output rm0_carry__3_i_3_psdsp_n_alias;
  input \P[17]_alias ;
  output rm0_carry__3_i_4_psdsp_n_alias;
  input \P[16]_alias ;

  wire \<const0> ;
  wire \<const1> ;
  wire [16:0]B;
  wire [23:0]P;
  wire [0:0]Q;
  wire [0:0]SS;
  wire [16:0]b1;
  wire [31:17]c1;
  wire [7:0]\c1_reg[24]_0 ;
  wire clk;
  wire [23:0]in6;
  wire \mul_b[12]_i_3_n_0 ;
  wire \mul_b[12]_i_3_psdsp_n ;
  wire \mul_b[12]_i_4_n_0 ;
  wire \mul_b[12]_i_4_psdsp_n ;
  wire \mul_b[12]_i_5_n_0 ;
  wire \mul_b[12]_i_5_psdsp_n ;
  wire \mul_b[12]_i_6_n_0 ;
  wire \mul_b[12]_i_6_psdsp_n ;
  wire \mul_b[16]_i_3_n_0 ;
  wire \mul_b[16]_i_3_psdsp_n ;
  wire \mul_b[16]_i_4_n_0 ;
  wire \mul_b[16]_i_4_psdsp_n ;
  wire \mul_b[16]_i_5_n_0 ;
  wire \mul_b[16]_i_5_psdsp_n ;
  wire \mul_b[16]_i_6_n_0 ;
  wire \mul_b[16]_i_6_psdsp_n ;
  wire \mul_b[20]_i_3_n_0 ;
  wire \mul_b[20]_i_3_psdsp_n ;
  wire \mul_b[20]_i_4_n_0 ;
  wire \mul_b[20]_i_4_psdsp_n ;
  wire \mul_b[20]_i_5_n_0 ;
  wire \mul_b[20]_i_5_psdsp_n ;
  wire \mul_b[20]_i_6_n_0 ;
  wire \mul_b[20]_i_6_psdsp_n ;
  wire \mul_b[24]_i_4_n_0 ;
  wire \mul_b[24]_i_4_psdsp_n ;
  wire \mul_b[24]_i_5_n_0 ;
  wire \mul_b[24]_i_5_psdsp_n ;
  wire \mul_b[24]_i_6_n_0 ;
  wire \mul_b[24]_i_6_psdsp_n ;
  wire \mul_b[4]_i_3_n_0 ;
  wire \mul_b[4]_i_4_n_0 ;
  wire \mul_b[4]_i_4_psdsp_n ;
  wire \mul_b[4]_i_5_n_0 ;
  wire \mul_b[4]_i_5_psdsp_n ;
  wire \mul_b[4]_i_6_n_0 ;
  wire \mul_b[4]_i_6_psdsp_n ;
  wire \mul_b[4]_i_7_n_0 ;
  wire \mul_b[4]_i_7_psdsp_n ;
  wire \mul_b[8]_i_3_n_0 ;
  wire \mul_b[8]_i_3_psdsp_n ;
  wire \mul_b[8]_i_4_n_0 ;
  wire \mul_b[8]_i_4_psdsp_n ;
  wire \mul_b[8]_i_5_n_0 ;
  wire \mul_b[8]_i_5_psdsp_n ;
  wire \mul_b[8]_i_6_n_0 ;
  wire \mul_b[8]_i_6_psdsp_n ;
  wire \mul_b_reg[12]_i_2_n_0 ;
  wire \mul_b_reg[16]_i_2_n_0 ;
  wire \mul_b_reg[20]_i_2_n_0 ;
  wire \mul_b_reg[4]_i_2_n_0 ;
  wire \mul_b_reg[8]_i_2_n_0 ;
  wire [0:0]mv;
  wire [23:0]out;
  wire [7:0]p_hi_reg_0;
  wire p_hi_reg_n_100;
  wire p_hi_reg_n_101;
  wire p_hi_reg_n_102;
  wire p_hi_reg_n_103;
  wire p_hi_reg_n_104;
  wire p_hi_reg_n_105;
  wire p_hi_reg_n_73;
  wire p_hi_reg_n_74;
  wire p_hi_reg_n_99;
  wire [0:0]p_lo_d;
  wire p_lo_reg_n_106;
  wire p_lo_reg_n_107;
  wire p_lo_reg_n_108;
  wire p_lo_reg_n_109;
  wire p_lo_reg_n_110;
  wire p_lo_reg_n_111;
  wire p_lo_reg_n_112;
  wire p_lo_reg_n_113;
  wire p_lo_reg_n_114;
  wire p_lo_reg_n_115;
  wire p_lo_reg_n_116;
  wire p_lo_reg_n_117;
  wire p_lo_reg_n_118;
  wire p_lo_reg_n_119;
  wire p_lo_reg_n_120;
  wire p_lo_reg_n_121;
  wire p_lo_reg_n_122;
  wire p_lo_reg_n_123;
  wire p_lo_reg_n_124;
  wire p_lo_reg_n_125;
  wire p_lo_reg_n_126;
  wire p_lo_reg_n_127;
  wire p_lo_reg_n_128;
  wire p_lo_reg_n_129;
  wire p_lo_reg_n_130;
  wire p_lo_reg_n_131;
  wire p_lo_reg_n_132;
  wire p_lo_reg_n_133;
  wire p_lo_reg_n_134;
  wire p_lo_reg_n_135;
  wire p_lo_reg_n_136;
  wire p_lo_reg_n_137;
  wire p_lo_reg_n_138;
  wire p_lo_reg_n_139;
  wire p_lo_reg_n_140;
  wire p_lo_reg_n_141;
  wire p_lo_reg_n_142;
  wire p_lo_reg_n_143;
  wire p_lo_reg_n_144;
  wire p_lo_reg_n_145;
  wire p_lo_reg_n_146;
  wire p_lo_reg_n_147;
  wire p_lo_reg_n_148;
  wire p_lo_reg_n_149;
  wire p_lo_reg_n_150;
  wire p_lo_reg_n_151;
  wire p_lo_reg_n_152;
  wire p_lo_reg_n_153;
  wire p_lo_reg_n_89;
  wire rm0_carry__3_i_1_psdsp_n_alias;
  wire rm0_carry__3_i_2_psdsp_n_alias;
  wire rm0_carry__3_i_3_psdsp_n_alias;
  wire rm0_carry__3_i_4_psdsp_n_alias;
  wire rm0_carry__4_i_1_psdsp_n_alias;
  wire rm0_carry__4_i_2_psdsp_n_alias;
  wire rm0_carry__4_i_3_psdsp_n_alias;
  wire rm0_carry__4_i_4_psdsp_n_alias;
  wire sat_i_2_n_0;
  wire sat_i_3_n_0;
  wire sat_i_3_psdsp_n;
  wire sat_i_3_psdsp_n_1;
  wire [2:0]\NLW_mul_b_reg[12]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_mul_b_reg[16]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_mul_b_reg[20]_i_2_CO_UNCONNECTED ;
  wire [3:0]\NLW_mul_b_reg[24]_i_3_CO_UNCONNECTED ;
  wire [2:0]\NLW_mul_b_reg[4]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_mul_b_reg[8]_i_2_CO_UNCONNECTED ;
  wire NLW_p_hi_reg_CARRYCASCOUT_UNCONNECTED;
  wire NLW_p_hi_reg_MULTSIGNOUT_UNCONNECTED;
  wire NLW_p_hi_reg_OVERFLOW_UNCONNECTED;
  wire NLW_p_hi_reg_PATTERNBDETECT_UNCONNECTED;
  wire NLW_p_hi_reg_PATTERNDETECT_UNCONNECTED;
  wire NLW_p_hi_reg_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_p_hi_reg_ACOUT_UNCONNECTED;
  wire [17:0]NLW_p_hi_reg_BCOUT_UNCONNECTED;
  wire [3:0]NLW_p_hi_reg_CARRYOUT_UNCONNECTED;
  wire [47:33]NLW_p_hi_reg_P_UNCONNECTED;
  wire [47:0]NLW_p_hi_reg_PCOUT_UNCONNECTED;
  wire NLW_p_lo_reg_CARRYCASCOUT_UNCONNECTED;
  wire NLW_p_lo_reg_MULTSIGNOUT_UNCONNECTED;
  wire NLW_p_lo_reg_OVERFLOW_UNCONNECTED;
  wire NLW_p_lo_reg_PATTERNBDETECT_UNCONNECTED;
  wire NLW_p_lo_reg_PATTERNDETECT_UNCONNECTED;
  wire NLW_p_lo_reg_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_p_lo_reg_ACOUT_UNCONNECTED;
  wire [17:0]NLW_p_lo_reg_BCOUT_UNCONNECTED;
  wire [3:0]NLW_p_lo_reg_CARRYOUT_UNCONNECTED;
  wire [47:0]NLW_p_lo_reg_P_UNCONNECTED;

  assign \<const0>_alias  = \<const0> ;
  assign \<const1>_alias  = \<const1> ;
  assign P[23] = \P[23]_alias ;
  assign P[22] = \P[22]_alias ;
  assign P[21] = \P[21]_alias ;
  assign P[20] = \P[20]_alias ;
  assign P[19] = \P[19]_alias ;
  assign P[18] = \P[18]_alias ;
  assign P[17] = \P[17]_alias ;
  assign P[16] = \P[16]_alias ;
  GND GND
       (.G(\<const0> ));
  VCC VCC
       (.P(\<const1> ));
  FDRE \b1_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(B[0]),
        .Q(b1[0]),
        .R(1'b0));
  FDRE \b1_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(B[10]),
        .Q(b1[10]),
        .R(1'b0));
  FDRE \b1_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(B[11]),
        .Q(b1[11]),
        .R(1'b0));
  FDRE \b1_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(B[12]),
        .Q(b1[12]),
        .R(1'b0));
  FDRE \b1_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(B[13]),
        .Q(b1[13]),
        .R(1'b0));
  FDRE \b1_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(B[14]),
        .Q(b1[14]),
        .R(1'b0));
  FDRE \b1_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(B[15]),
        .Q(b1[15]),
        .R(1'b0));
  FDRE \b1_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(B[16]),
        .Q(b1[16]),
        .R(1'b0));
  FDRE \b1_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(B[1]),
        .Q(b1[1]),
        .R(1'b0));
  FDRE \b1_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(B[2]),
        .Q(b1[2]),
        .R(1'b0));
  FDRE \b1_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(B[3]),
        .Q(b1[3]),
        .R(1'b0));
  FDRE \b1_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(B[4]),
        .Q(b1[4]),
        .R(1'b0));
  FDRE \b1_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(B[5]),
        .Q(b1[5]),
        .R(1'b0));
  FDRE \b1_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(B[6]),
        .Q(b1[6]),
        .R(1'b0));
  FDRE \b1_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(B[7]),
        .Q(b1[7]),
        .R(1'b0));
  FDRE \b1_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(B[8]),
        .Q(b1[8]),
        .R(1'b0));
  FDRE \b1_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(B[9]),
        .Q(b1[9]),
        .R(1'b0));
  FDRE \c1_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(\c1_reg[24]_0 [0]),
        .Q(c1[17]),
        .R(Q));
  FDRE \c1_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(\c1_reg[24]_0 [1]),
        .Q(c1[18]),
        .R(Q));
  FDRE \c1_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(\c1_reg[24]_0 [2]),
        .Q(c1[19]),
        .R(Q));
  FDRE \c1_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(\c1_reg[24]_0 [3]),
        .Q(c1[20]),
        .R(Q));
  FDRE \c1_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(\c1_reg[24]_0 [4]),
        .Q(c1[21]),
        .R(Q));
  FDRE \c1_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(\c1_reg[24]_0 [5]),
        .Q(c1[22]),
        .R(Q));
  FDRE \c1_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(\c1_reg[24]_0 [6]),
        .Q(c1[23]),
        .R(Q));
  FDRE \c1_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .D(\c1_reg[24]_0 [7]),
        .Q(c1[24]),
        .R(Q));
  FDRE \c1_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .D(Q),
        .Q(c1[31]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[12]_i_3 
       (.I0(P[4]),
        .O(\mul_b[12]_i_3_n_0 ));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \mul_b[12]_i_3_psdsp 
       (.C(clk),
        .CE(1'b1),
        .D(\mul_b[12]_i_3_psdsp_n ),
        .Q(P[4]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[12]_i_4 
       (.I0(P[3]),
        .O(\mul_b[12]_i_4_n_0 ));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \mul_b[12]_i_4_psdsp 
       (.C(clk),
        .CE(1'b1),
        .D(\mul_b[12]_i_4_psdsp_n ),
        .Q(P[3]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[12]_i_5 
       (.I0(P[2]),
        .O(\mul_b[12]_i_5_n_0 ));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \mul_b[12]_i_5_psdsp 
       (.C(clk),
        .CE(1'b1),
        .D(\mul_b[12]_i_5_psdsp_n ),
        .Q(P[2]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[12]_i_6 
       (.I0(P[1]),
        .O(\mul_b[12]_i_6_n_0 ));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \mul_b[12]_i_6_psdsp 
       (.C(clk),
        .CE(1'b1),
        .D(\mul_b[12]_i_6_psdsp_n ),
        .Q(P[1]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[16]_i_3 
       (.I0(P[8]),
        .O(\mul_b[16]_i_3_n_0 ));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \mul_b[16]_i_3_psdsp 
       (.C(clk),
        .CE(1'b1),
        .D(\mul_b[16]_i_3_psdsp_n ),
        .Q(P[8]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[16]_i_4 
       (.I0(P[7]),
        .O(\mul_b[16]_i_4_n_0 ));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \mul_b[16]_i_4_psdsp 
       (.C(clk),
        .CE(1'b1),
        .D(\mul_b[16]_i_4_psdsp_n ),
        .Q(P[7]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[16]_i_5 
       (.I0(P[6]),
        .O(\mul_b[16]_i_5_n_0 ));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \mul_b[16]_i_5_psdsp 
       (.C(clk),
        .CE(1'b1),
        .D(\mul_b[16]_i_5_psdsp_n ),
        .Q(P[6]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[16]_i_6 
       (.I0(P[5]),
        .O(\mul_b[16]_i_6_n_0 ));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \mul_b[16]_i_6_psdsp 
       (.C(clk),
        .CE(1'b1),
        .D(\mul_b[16]_i_6_psdsp_n ),
        .Q(P[5]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[20]_i_3 
       (.I0(P[12]),
        .O(\mul_b[20]_i_3_n_0 ));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \mul_b[20]_i_3_psdsp 
       (.C(clk),
        .CE(1'b1),
        .D(\mul_b[20]_i_3_psdsp_n ),
        .Q(P[12]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[20]_i_4 
       (.I0(P[11]),
        .O(\mul_b[20]_i_4_n_0 ));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \mul_b[20]_i_4_psdsp 
       (.C(clk),
        .CE(1'b1),
        .D(\mul_b[20]_i_4_psdsp_n ),
        .Q(P[11]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[20]_i_5 
       (.I0(P[10]),
        .O(\mul_b[20]_i_5_n_0 ));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \mul_b[20]_i_5_psdsp 
       (.C(clk),
        .CE(1'b1),
        .D(\mul_b[20]_i_5_psdsp_n ),
        .Q(P[10]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[20]_i_6 
       (.I0(P[9]),
        .O(\mul_b[20]_i_6_n_0 ));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \mul_b[20]_i_6_psdsp 
       (.C(clk),
        .CE(1'b1),
        .D(\mul_b[20]_i_6_psdsp_n ),
        .Q(P[9]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[24]_i_4 
       (.I0(P[15]),
        .O(\mul_b[24]_i_4_n_0 ));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \mul_b[24]_i_4_psdsp 
       (.C(clk),
        .CE(1'b1),
        .D(\mul_b[24]_i_4_psdsp_n ),
        .Q(P[15]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[24]_i_5 
       (.I0(P[14]),
        .O(\mul_b[24]_i_5_n_0 ));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \mul_b[24]_i_5_psdsp 
       (.C(clk),
        .CE(1'b1),
        .D(\mul_b[24]_i_5_psdsp_n ),
        .Q(P[14]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[24]_i_6 
       (.I0(P[13]),
        .O(\mul_b[24]_i_6_n_0 ));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \mul_b[24]_i_6_psdsp 
       (.C(clk),
        .CE(1'b1),
        .D(\mul_b[24]_i_6_psdsp_n ),
        .Q(P[13]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[4]_i_3 
       (.I0(p_lo_d),
        .O(\mul_b[4]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[4]_i_4 
       (.I0(p_hi_reg_n_102),
        .O(\mul_b[4]_i_4_n_0 ));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \mul_b[4]_i_4_psdsp 
       (.C(clk),
        .CE(1'b1),
        .D(\mul_b[4]_i_4_psdsp_n ),
        .Q(p_hi_reg_n_102),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[4]_i_5 
       (.I0(p_hi_reg_n_103),
        .O(\mul_b[4]_i_5_n_0 ));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \mul_b[4]_i_5_psdsp 
       (.C(clk),
        .CE(1'b1),
        .D(\mul_b[4]_i_5_psdsp_n ),
        .Q(p_hi_reg_n_103),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[4]_i_6 
       (.I0(p_hi_reg_n_104),
        .O(\mul_b[4]_i_6_n_0 ));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \mul_b[4]_i_6_psdsp 
       (.C(clk),
        .CE(1'b1),
        .D(\mul_b[4]_i_6_psdsp_n ),
        .Q(p_hi_reg_n_104),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[4]_i_7 
       (.I0(p_hi_reg_n_105),
        .O(\mul_b[4]_i_7_n_0 ));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \mul_b[4]_i_7_psdsp 
       (.C(clk),
        .CE(1'b1),
        .D(\mul_b[4]_i_7_psdsp_n ),
        .Q(p_hi_reg_n_105),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[8]_i_3 
       (.I0(P[0]),
        .O(\mul_b[8]_i_3_n_0 ));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \mul_b[8]_i_3_psdsp 
       (.C(clk),
        .CE(1'b1),
        .D(\mul_b[8]_i_3_psdsp_n ),
        .Q(P[0]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[8]_i_4 
       (.I0(p_hi_reg_n_99),
        .O(\mul_b[8]_i_4_n_0 ));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \mul_b[8]_i_4_psdsp 
       (.C(clk),
        .CE(1'b1),
        .D(\mul_b[8]_i_4_psdsp_n ),
        .Q(p_hi_reg_n_99),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[8]_i_5 
       (.I0(p_hi_reg_n_100),
        .O(\mul_b[8]_i_5_n_0 ));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \mul_b[8]_i_5_psdsp 
       (.C(clk),
        .CE(1'b1),
        .D(\mul_b[8]_i_5_psdsp_n ),
        .Q(p_hi_reg_n_100),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[8]_i_6 
       (.I0(p_hi_reg_n_101),
        .O(\mul_b[8]_i_6_n_0 ));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \mul_b[8]_i_6_psdsp 
       (.C(clk),
        .CE(1'b1),
        .D(\mul_b[8]_i_6_psdsp_n ),
        .Q(p_hi_reg_n_101),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \mul_b_reg[12]_i_2 
       (.CI(\mul_b_reg[8]_i_2_n_0 ),
        .CO({\mul_b_reg[12]_i_2_n_0 ,\NLW_mul_b_reg[12]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in6[11:8]),
        .S({\mul_b[12]_i_3_n_0 ,\mul_b[12]_i_4_n_0 ,\mul_b[12]_i_5_n_0 ,\mul_b[12]_i_6_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \mul_b_reg[16]_i_2 
       (.CI(\mul_b_reg[12]_i_2_n_0 ),
        .CO({\mul_b_reg[16]_i_2_n_0 ,\NLW_mul_b_reg[16]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in6[15:12]),
        .S({\mul_b[16]_i_3_n_0 ,\mul_b[16]_i_4_n_0 ,\mul_b[16]_i_5_n_0 ,\mul_b[16]_i_6_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \mul_b_reg[20]_i_2 
       (.CI(\mul_b_reg[16]_i_2_n_0 ),
        .CO({\mul_b_reg[20]_i_2_n_0 ,\NLW_mul_b_reg[20]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in6[19:16]),
        .S({\mul_b[20]_i_3_n_0 ,\mul_b[20]_i_4_n_0 ,\mul_b[20]_i_5_n_0 ,\mul_b[20]_i_6_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \mul_b_reg[24]_i_3 
       (.CI(\mul_b_reg[20]_i_2_n_0 ),
        .CO(\NLW_mul_b_reg[24]_i_3_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in6[23:20]),
        .S({P[16],\mul_b[24]_i_4_n_0 ,\mul_b[24]_i_5_n_0 ,\mul_b[24]_i_6_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \mul_b_reg[4]_i_2 
       (.CI(1'b0),
        .CO({\mul_b_reg[4]_i_2_n_0 ,\NLW_mul_b_reg[4]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(\mul_b[4]_i_3_n_0 ),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in6[3:0]),
        .S({\mul_b[4]_i_4_n_0 ,\mul_b[4]_i_5_n_0 ,\mul_b[4]_i_6_n_0 ,\mul_b[4]_i_7_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \mul_b_reg[8]_i_2 
       (.CI(\mul_b_reg[4]_i_2_n_0 ),
        .CO({\mul_b_reg[8]_i_2_n_0 ,\NLW_mul_b_reg[8]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in6[7:4]),
        .S({\mul_b[8]_i_3_n_0 ,\mul_b[8]_i_4_n_0 ,\mul_b[8]_i_5_n_0 ,\mul_b[8]_i_6_n_0 }));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  DSP48E1 #(
    .ACASCREG(2),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(2),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(2),
    .BREG(2),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(0),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    p_hi_reg
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,out}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_p_hi_reg_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p_hi_reg_0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_p_hi_reg_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_p_hi_reg_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_p_hi_reg_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b1),
        .CEA2(1'b1),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b1),
        .CEB2(1'b1),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b1),
        .CEP(1'b0),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_p_hi_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b1,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_p_hi_reg_OVERFLOW_UNCONNECTED),
        .P({NLW_p_hi_reg_P_UNCONNECTED[47:33],sat_i_3_psdsp_n,sat_i_3_psdsp_n_1,rm0_carry__4_i_1_psdsp_n_alias,rm0_carry__4_i_2_psdsp_n_alias,rm0_carry__4_i_3_psdsp_n_alias,rm0_carry__4_i_4_psdsp_n_alias,rm0_carry__3_i_1_psdsp_n_alias,rm0_carry__3_i_2_psdsp_n_alias,rm0_carry__3_i_3_psdsp_n_alias,rm0_carry__3_i_4_psdsp_n_alias,\mul_b[24]_i_4_psdsp_n ,\mul_b[24]_i_5_psdsp_n ,\mul_b[24]_i_6_psdsp_n ,\mul_b[20]_i_3_psdsp_n ,\mul_b[20]_i_4_psdsp_n ,\mul_b[20]_i_5_psdsp_n ,\mul_b[20]_i_6_psdsp_n ,\mul_b[16]_i_3_psdsp_n ,\mul_b[16]_i_4_psdsp_n ,\mul_b[16]_i_5_psdsp_n ,\mul_b[16]_i_6_psdsp_n ,\mul_b[12]_i_3_psdsp_n ,\mul_b[12]_i_4_psdsp_n ,\mul_b[12]_i_5_psdsp_n ,\mul_b[12]_i_6_psdsp_n ,\mul_b[8]_i_3_psdsp_n ,\mul_b[8]_i_4_psdsp_n ,\mul_b[8]_i_5_psdsp_n ,\mul_b[8]_i_6_psdsp_n ,\mul_b[4]_i_4_psdsp_n ,\mul_b[4]_i_5_psdsp_n ,\mul_b[4]_i_6_psdsp_n ,\mul_b[4]_i_7_psdsp_n }),
        .PATTERNBDETECT(NLW_p_hi_reg_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_p_hi_reg_PATTERNDETECT_UNCONNECTED),
        .PCIN({p_lo_reg_n_106,p_lo_reg_n_107,p_lo_reg_n_108,p_lo_reg_n_109,p_lo_reg_n_110,p_lo_reg_n_111,p_lo_reg_n_112,p_lo_reg_n_113,p_lo_reg_n_114,p_lo_reg_n_115,p_lo_reg_n_116,p_lo_reg_n_117,p_lo_reg_n_118,p_lo_reg_n_119,p_lo_reg_n_120,p_lo_reg_n_121,p_lo_reg_n_122,p_lo_reg_n_123,p_lo_reg_n_124,p_lo_reg_n_125,p_lo_reg_n_126,p_lo_reg_n_127,p_lo_reg_n_128,p_lo_reg_n_129,p_lo_reg_n_130,p_lo_reg_n_131,p_lo_reg_n_132,p_lo_reg_n_133,p_lo_reg_n_134,p_lo_reg_n_135,p_lo_reg_n_136,p_lo_reg_n_137,p_lo_reg_n_138,p_lo_reg_n_139,p_lo_reg_n_140,p_lo_reg_n_141,p_lo_reg_n_142,p_lo_reg_n_143,p_lo_reg_n_144,p_lo_reg_n_145,p_lo_reg_n_146,p_lo_reg_n_147,p_lo_reg_n_148,p_lo_reg_n_149,p_lo_reg_n_150,p_lo_reg_n_151,p_lo_reg_n_152,p_lo_reg_n_153}),
        .PCOUT(NLW_p_hi_reg_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_p_hi_reg_UNDERFLOW_UNCONNECTED));
  FDRE \p_lo_d_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(p_lo_reg_n_89),
        .Q(p_lo_d),
        .R(1'b0));
  DSP48E1 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    p_lo_reg
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,out}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_p_lo_reg_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,B}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_p_lo_reg_BCOUT_UNCONNECTED[17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,c1[31],1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,c1[24:17],b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_p_lo_reg_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_p_lo_reg_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b1),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b1),
        .CEC(1'b1),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b1),
        .CEP(1'b1),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_p_lo_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_p_lo_reg_OVERFLOW_UNCONNECTED),
        .P({NLW_p_lo_reg_P_UNCONNECTED[47:17],p_lo_reg_n_89,NLW_p_lo_reg_P_UNCONNECTED[15:0]}),
        .PATTERNBDETECT(NLW_p_lo_reg_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_p_lo_reg_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({p_lo_reg_n_106,p_lo_reg_n_107,p_lo_reg_n_108,p_lo_reg_n_109,p_lo_reg_n_110,p_lo_reg_n_111,p_lo_reg_n_112,p_lo_reg_n_113,p_lo_reg_n_114,p_lo_reg_n_115,p_lo_reg_n_116,p_lo_reg_n_117,p_lo_reg_n_118,p_lo_reg_n_119,p_lo_reg_n_120,p_lo_reg_n_121,p_lo_reg_n_122,p_lo_reg_n_123,p_lo_reg_n_124,p_lo_reg_n_125,p_lo_reg_n_126,p_lo_reg_n_127,p_lo_reg_n_128,p_lo_reg_n_129,p_lo_reg_n_130,p_lo_reg_n_131,p_lo_reg_n_132,p_lo_reg_n_133,p_lo_reg_n_134,p_lo_reg_n_135,p_lo_reg_n_136,p_lo_reg_n_137,p_lo_reg_n_138,p_lo_reg_n_139,p_lo_reg_n_140,p_lo_reg_n_141,p_lo_reg_n_142,p_lo_reg_n_143,p_lo_reg_n_144,p_lo_reg_n_145,p_lo_reg_n_146,p_lo_reg_n_147,p_lo_reg_n_148,p_lo_reg_n_149,p_lo_reg_n_150,p_lo_reg_n_151,p_lo_reg_n_152,p_lo_reg_n_153}),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_p_lo_reg_UNDERFLOW_UNCONNECTED));
  LUT2 #(
    .INIT(4'hE)) 
    sat_i_1
       (.I0(sat_i_2_n_0),
        .I1(sat_i_3_n_0),
        .O(SS));
  LUT6 #(
    .INIT(64'hFFFF0000FFFE0000)) 
    sat_i_2
       (.I0(P[16]),
        .I1(P[19]),
        .I2(P[20]),
        .I3(P[18]),
        .I4(mv),
        .I5(P[17]),
        .O(sat_i_2_n_0));
  LUT6 #(
    .INIT(64'hFFFF0000FFFE0000)) 
    sat_i_3
       (.I0(P[21]),
        .I1(p_hi_reg_n_74),
        .I2(p_hi_reg_n_73),
        .I3(P[23]),
        .I4(mv),
        .I5(P[22]),
        .O(sat_i_3_n_0));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    sat_i_3_psdsp
       (.C(clk),
        .CE(1'b1),
        .D(sat_i_3_psdsp_n),
        .Q(p_hi_reg_n_73),
        .R(1'b0));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    sat_i_3_psdsp_1
       (.C(clk),
        .CE(1'b1),
        .D(sat_i_3_psdsp_n_1),
        .Q(p_hi_reg_n_74),
        .R(1'b0));
endmodule

module softmax_out_fifo
   (dout_vld_reg_0,
    rst_n_0,
    m_axis_tready_0,
    dout,
    start_0,
    E,
    D,
    m_axis_tready_1,
    m_axis_tready_2,
    clk,
    m_axis_tready,
    Q,
    start,
    \credit_reg[5] ,
    \credit_reg[5]_0 ,
    rst_n,
    busy,
    done,
    \wr_ptr_reg[5]_0 ,
    wr_data);
  output dout_vld_reg_0;
  output rst_n_0;
  output m_axis_tready_0;
  output [8:0]dout;
  output start_0;
  output [0:0]E;
  output [4:0]D;
  output m_axis_tready_1;
  output m_axis_tready_2;
  input clk;
  input m_axis_tready;
  input [2:0]Q;
  input start;
  input \credit_reg[5] ;
  input [5:0]\credit_reg[5]_0 ;
  input rst_n;
  input busy;
  input done;
  input [0:0]\wr_ptr_reg[5]_0 ;
  input [8:0]wr_data;

  wire [4:0]D;
  wire [0:0]E;
  wire [2:0]Q;
  wire busy;
  wire clk;
  wire \credit[4]_i_2_n_0 ;
  wire \credit[5]_i_3_n_0 ;
  wire \credit[5]_i_4_n_0 ;
  wire \credit_reg[5] ;
  wire [5:0]\credit_reg[5]_0 ;
  wire done;
  wire [8:0]dout;
  wire [8:0]dout0;
  wire \dout[7]_i_1_n_0 ;
  wire \dout[7]_i_2_n_0 ;
  wire \dout[7]_i_3_n_0 ;
  wire \dout[7]_i_4_n_0 ;
  wire dout_vld_i_1_n_0;
  wire dout_vld_reg_0;
  wire m_axis_tready;
  wire m_axis_tready_0;
  wire m_axis_tready_1;
  wire m_axis_tready_2;
  wire [5:0]p_0_in__0;
  wire [5:0]p_0_in__1;
  wire [4:0]rd_ptr_reg;
  wire \rd_ptr_reg_n_0_[5] ;
  wire rst_n;
  wire rst_n_0;
  wire start;
  wire start_0;
  wire [8:0]wr_data;
  wire [4:0]wr_ptr_reg;
  wire [0:0]\wr_ptr_reg[5]_0 ;
  wire \wr_ptr_reg_n_0_[5] ;
  wire [1:0]NLW_mem_reg_0_31_0_5_DOD_UNCONNECTED;
  wire [1:1]NLW_mem_reg_0_31_6_8_DOB_UNCONNECTED;
  wire [1:0]NLW_mem_reg_0_31_6_8_DOC_UNCONNECTED;
  wire [1:0]NLW_mem_reg_0_31_6_8_DOD_UNCONNECTED;

  LUT6 #(
    .INIT(64'hFFFF800080008000)) 
    \FSM_onehot_state[6]_i_2 
       (.I0(m_axis_tready),
        .I1(dout_vld_reg_0),
        .I2(dout[8]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(start),
        .O(m_axis_tready_0));
  LUT1 #(
    .INIT(2'h1)) 
    busy_i_1
       (.I0(rst_n),
        .O(rst_n_0));
  LUT6 #(
    .INIT(64'hFFFF7FFFFFFF0000)) 
    busy_i_2
       (.I0(m_axis_tready),
        .I1(dout_vld_reg_0),
        .I2(dout[8]),
        .I3(Q[1]),
        .I4(start_0),
        .I5(busy),
        .O(m_axis_tready_1));
  LUT3 #(
    .INIT(8'h96)) 
    \credit[1]_i_1 
       (.I0(\credit_reg[5]_0 [0]),
        .I1(\credit[4]_i_2_n_0 ),
        .I2(\credit_reg[5]_0 [1]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hD2B4)) 
    \credit[2]_i_1 
       (.I0(\credit_reg[5]_0 [0]),
        .I1(\credit[4]_i_2_n_0 ),
        .I2(\credit_reg[5]_0 [2]),
        .I3(\credit_reg[5]_0 [1]),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'hDF20FB04)) 
    \credit[3]_i_1 
       (.I0(\credit_reg[5]_0 [0]),
        .I1(\credit[4]_i_2_n_0 ),
        .I2(\credit_reg[5]_0 [1]),
        .I3(\credit_reg[5]_0 [3]),
        .I4(\credit_reg[5]_0 [2]),
        .O(D[2]));
  LUT6 #(
    .INIT(64'hA6AAAAAAAAAAAA9A)) 
    \credit[4]_i_1 
       (.I0(\credit_reg[5]_0 [4]),
        .I1(\credit_reg[5]_0 [1]),
        .I2(\credit[4]_i_2_n_0 ),
        .I3(\credit_reg[5]_0 [0]),
        .I4(\credit_reg[5]_0 [3]),
        .I5(\credit_reg[5]_0 [2]),
        .O(D[3]));
  LUT6 #(
    .INIT(64'hFFFF4FFF4FFF4FFF)) 
    \credit[4]_i_2 
       (.I0(Q[2]),
        .I1(\credit_reg[5]_0 [5]),
        .I2(\credit_reg[5] ),
        .I3(Q[1]),
        .I4(dout_vld_reg_0),
        .I5(m_axis_tready),
        .O(\credit[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h7888788888887888)) 
    \credit[5]_i_1 
       (.I0(m_axis_tready),
        .I1(dout_vld_reg_0),
        .I2(Q[1]),
        .I3(\credit_reg[5] ),
        .I4(\credit_reg[5]_0 [5]),
        .I5(Q[2]),
        .O(E));
  LUT6 #(
    .INIT(64'hA6AAAAAAA6AAAA99)) 
    \credit[5]_i_2 
       (.I0(\credit_reg[5]_0 [5]),
        .I1(\credit_reg[5]_0 [4]),
        .I2(\credit[5]_i_3_n_0 ),
        .I3(\credit_reg[5]_0 [2]),
        .I4(\credit_reg[5]_0 [3]),
        .I5(\credit[5]_i_4_n_0 ),
        .O(D[4]));
  LUT3 #(
    .INIT(8'hDF)) 
    \credit[5]_i_3 
       (.I0(\credit_reg[5]_0 [0]),
        .I1(\credit[4]_i_2_n_0 ),
        .I2(\credit_reg[5]_0 [1]),
        .O(\credit[5]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hFD)) 
    \credit[5]_i_4 
       (.I0(\credit[4]_i_2_n_0 ),
        .I1(\credit_reg[5]_0 [0]),
        .I2(\credit_reg[5]_0 [1]),
        .O(\credit[5]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h8000FFFF80008000)) 
    done_i_1
       (.I0(m_axis_tready),
        .I1(dout_vld_reg_0),
        .I2(dout[8]),
        .I3(Q[1]),
        .I4(start_0),
        .I5(done),
        .O(m_axis_tready_2));
  LUT3 #(
    .INIT(8'hA2)) 
    \dout[7]_i_1 
       (.I0(\dout[7]_i_2_n_0 ),
        .I1(dout_vld_reg_0),
        .I2(m_axis_tready),
        .O(\dout[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFBEFFFFBE)) 
    \dout[7]_i_2 
       (.I0(\dout[7]_i_3_n_0 ),
        .I1(\wr_ptr_reg_n_0_[5] ),
        .I2(\rd_ptr_reg_n_0_[5] ),
        .I3(wr_ptr_reg[0]),
        .I4(rd_ptr_reg[0]),
        .I5(\dout[7]_i_4_n_0 ),
        .O(\dout[7]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h6FF6)) 
    \dout[7]_i_3 
       (.I0(wr_ptr_reg[1]),
        .I1(rd_ptr_reg[1]),
        .I2(wr_ptr_reg[2]),
        .I3(rd_ptr_reg[2]),
        .O(\dout[7]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h6FF6)) 
    \dout[7]_i_4 
       (.I0(wr_ptr_reg[3]),
        .I1(rd_ptr_reg[3]),
        .I2(wr_ptr_reg[4]),
        .I3(rd_ptr_reg[4]),
        .O(\dout[7]_i_4_n_0 ));
  FDRE \dout_reg[0] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(dout0[0]),
        .Q(dout[0]),
        .R(1'b0));
  FDRE \dout_reg[1] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(dout0[1]),
        .Q(dout[1]),
        .R(1'b0));
  FDRE \dout_reg[2] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(dout0[2]),
        .Q(dout[2]),
        .R(1'b0));
  FDRE \dout_reg[3] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(dout0[3]),
        .Q(dout[3]),
        .R(1'b0));
  FDRE \dout_reg[4] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(dout0[4]),
        .Q(dout[4]),
        .R(1'b0));
  FDRE \dout_reg[5] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(dout0[5]),
        .Q(dout[5]),
        .R(1'b0));
  FDRE \dout_reg[6] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(dout0[6]),
        .Q(dout[6]),
        .R(1'b0));
  FDRE \dout_reg[7] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(dout0[7]),
        .Q(dout[7]),
        .R(1'b0));
  FDRE \dout_reg[8] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(dout0[8]),
        .Q(dout[8]),
        .R(1'b0));
  LUT3 #(
    .INIT(8'hCE)) 
    dout_vld_i_1
       (.I0(dout_vld_reg_0),
        .I1(\dout[7]_i_2_n_0 ),
        .I2(m_axis_tready),
        .O(dout_vld_i_1_n_0));
  FDRE dout_vld_reg
       (.C(clk),
        .CE(1'b1),
        .D(dout_vld_i_1_n_0),
        .Q(dout_vld_reg_0),
        .R(rst_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "288" *) 
  (* RTL_RAM_NAME = "softmax_top/u_fifo/mem_reg" *) 
  (* RTL_RAM_STYLE = "distributed" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "5" *) 
  RAM32M mem_reg_0_31_0_5
       (.ADDRA(rd_ptr_reg),
        .ADDRB(rd_ptr_reg),
        .ADDRC(rd_ptr_reg),
        .ADDRD(wr_ptr_reg),
        .DIA(wr_data[1:0]),
        .DIB(wr_data[3:2]),
        .DIC(wr_data[5:4]),
        .DID({1'b0,1'b0}),
        .DOA(dout0[1:0]),
        .DOB(dout0[3:2]),
        .DOC(dout0[5:4]),
        .DOD(NLW_mem_reg_0_31_0_5_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\wr_ptr_reg[5]_0 ));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "288" *) 
  (* RTL_RAM_NAME = "softmax_top/u_fifo/mem_reg" *) 
  (* RTL_RAM_STYLE = "distributed" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "8" *) 
  RAM32M mem_reg_0_31_6_8
       (.ADDRA(rd_ptr_reg),
        .ADDRB(rd_ptr_reg),
        .ADDRC(rd_ptr_reg),
        .ADDRD(wr_ptr_reg),
        .DIA(wr_data[7:6]),
        .DIB({1'b0,wr_data[8]}),
        .DIC({1'b0,1'b0}),
        .DID({1'b0,1'b0}),
        .DOA(dout0[7:6]),
        .DOB({NLW_mem_reg_0_31_6_8_DOB_UNCONNECTED[1],dout0[8]}),
        .DOC(NLW_mem_reg_0_31_6_8_DOC_UNCONNECTED[1:0]),
        .DOD(NLW_mem_reg_0_31_6_8_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\wr_ptr_reg[5]_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \n_last_cfg[7]_i_1 
       (.I0(start),
        .I1(Q[0]),
        .O(start_0));
  LUT1 #(
    .INIT(2'h1)) 
    \rd_ptr[0]_i_1 
       (.I0(rd_ptr_reg[0]),
        .O(p_0_in__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rd_ptr[1]_i_1 
       (.I0(rd_ptr_reg[0]),
        .I1(rd_ptr_reg[1]),
        .O(p_0_in__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \rd_ptr[2]_i_1 
       (.I0(rd_ptr_reg[2]),
        .I1(rd_ptr_reg[1]),
        .I2(rd_ptr_reg[0]),
        .O(p_0_in__0[2]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \rd_ptr[3]_i_1 
       (.I0(rd_ptr_reg[3]),
        .I1(rd_ptr_reg[2]),
        .I2(rd_ptr_reg[0]),
        .I3(rd_ptr_reg[1]),
        .O(p_0_in__0[3]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \rd_ptr[4]_i_1 
       (.I0(rd_ptr_reg[4]),
        .I1(rd_ptr_reg[0]),
        .I2(rd_ptr_reg[1]),
        .I3(rd_ptr_reg[2]),
        .I4(rd_ptr_reg[3]),
        .O(p_0_in__0[4]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \rd_ptr[5]_i_1 
       (.I0(\rd_ptr_reg_n_0_[5] ),
        .I1(rd_ptr_reg[0]),
        .I2(rd_ptr_reg[1]),
        .I3(rd_ptr_reg[4]),
        .I4(rd_ptr_reg[3]),
        .I5(rd_ptr_reg[2]),
        .O(p_0_in__0[5]));
  FDRE \rd_ptr_reg[0] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in__0[0]),
        .Q(rd_ptr_reg[0]),
        .R(rst_n_0));
  FDRE \rd_ptr_reg[1] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in__0[1]),
        .Q(rd_ptr_reg[1]),
        .R(rst_n_0));
  FDRE \rd_ptr_reg[2] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in__0[2]),
        .Q(rd_ptr_reg[2]),
        .R(rst_n_0));
  FDRE \rd_ptr_reg[3] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in__0[3]),
        .Q(rd_ptr_reg[3]),
        .R(rst_n_0));
  FDRE \rd_ptr_reg[4] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in__0[4]),
        .Q(rd_ptr_reg[4]),
        .R(rst_n_0));
  FDRE \rd_ptr_reg[5] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in__0[5]),
        .Q(\rd_ptr_reg_n_0_[5] ),
        .R(rst_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    \wr_ptr[0]_i_1 
       (.I0(wr_ptr_reg[0]),
        .O(p_0_in__1[0]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \wr_ptr[1]_i_1 
       (.I0(wr_ptr_reg[0]),
        .I1(wr_ptr_reg[1]),
        .O(p_0_in__1[1]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \wr_ptr[2]_i_1 
       (.I0(wr_ptr_reg[2]),
        .I1(wr_ptr_reg[1]),
        .I2(wr_ptr_reg[0]),
        .O(p_0_in__1[2]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \wr_ptr[3]_i_1 
       (.I0(wr_ptr_reg[3]),
        .I1(wr_ptr_reg[2]),
        .I2(wr_ptr_reg[0]),
        .I3(wr_ptr_reg[1]),
        .O(p_0_in__1[3]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \wr_ptr[4]_i_1 
       (.I0(wr_ptr_reg[4]),
        .I1(wr_ptr_reg[0]),
        .I2(wr_ptr_reg[1]),
        .I3(wr_ptr_reg[2]),
        .I4(wr_ptr_reg[3]),
        .O(p_0_in__1[4]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \wr_ptr[5]_i_1 
       (.I0(\wr_ptr_reg_n_0_[5] ),
        .I1(wr_ptr_reg[0]),
        .I2(wr_ptr_reg[1]),
        .I3(wr_ptr_reg[4]),
        .I4(wr_ptr_reg[3]),
        .I5(wr_ptr_reg[2]),
        .O(p_0_in__1[5]));
  FDRE \wr_ptr_reg[0] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__1[0]),
        .Q(wr_ptr_reg[0]),
        .R(rst_n_0));
  FDRE \wr_ptr_reg[1] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__1[1]),
        .Q(wr_ptr_reg[1]),
        .R(rst_n_0));
  FDRE \wr_ptr_reg[2] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__1[2]),
        .Q(wr_ptr_reg[2]),
        .R(rst_n_0));
  FDRE \wr_ptr_reg[3] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__1[3]),
        .Q(wr_ptr_reg[3]),
        .R(rst_n_0));
  FDRE \wr_ptr_reg[4] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__1[4]),
        .Q(wr_ptr_reg[4]),
        .R(rst_n_0));
  FDRE \wr_ptr_reg[5] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__1[5]),
        .Q(\wr_ptr_reg_n_0_[5] ),
        .R(rst_n_0));
endmodule

module softmax_recip
   (out,
    iss_run,
    D,
    \rd_cnt_reg[3] ,
    rd_is_last_reg,
    rd_is_last_reg_0,
    \mul_b_reg[24]_0 ,
    \mul_b_reg[24]_1 ,
    Q,
    \rd_cnt_reg[0] ,
    rd_is_last_i_4_0,
    sel0__0,
    sel0,
    data8,
    in6,
    p_lo_d,
    P,
    E,
    rd_is_last_reg_1,
    iss_run_reg,
    iss_run_reg_0,
    \FSM_sequential_st_reg[0]_0 ,
    clk,
    \s_q_reg[9]_0 ,
    \s_q_reg[8]_0 ,
    \s_q_reg[7]_0 ,
    \s_q_reg[6]_0 ,
    \s_q_reg[5]_0 ,
    \s_q_reg[4]_0 ,
    \s_q_reg[3]_0 ,
    \s_q_reg[2]_0 ,
    \s_q_reg[1]_0 ,
    \s_q_reg[0]_0 ,
    \it_cnt_reg[2]_0 ,
    rm0_carry__4_i_1_psdsp_n_alias,
    \P[23]_alias ,
    \<const1>_alias ,
    \<const0>_alias ,
    rm0_carry__4_i_2_psdsp_n_alias,
    \P[22]_alias ,
    rm0_carry__4_i_3_psdsp_n_alias,
    \P[21]_alias ,
    rm0_carry__4_i_4_psdsp_n_alias,
    \P[20]_alias ,
    rm0_carry__3_i_1_psdsp_n_alias,
    \P[19]_alias ,
    rm0_carry__3_i_2_psdsp_n_alias,
    \P[18]_alias ,
    rm0_carry__3_i_3_psdsp_n_alias,
    \P[17]_alias ,
    rm0_carry__3_i_4_psdsp_n_alias,
    \P[16]_alias );
  output [23:0]out;
  output iss_run;
  output [0:0]D;
  output \rd_cnt_reg[3] ;
  output rd_is_last_reg;
  output rd_is_last_reg_0;
  output [7:0]\mul_b_reg[24]_0 ;
  output [24:0]\mul_b_reg[24]_1 ;
  input [7:0]Q;
  input [4:0]\rd_cnt_reg[0] ;
  input [7:0]rd_is_last_i_4_0;
  input [7:0]sel0__0;
  input [0:0]sel0;
  input [5:0]data8;
  input [23:0]in6;
  input [0:0]p_lo_d;
  input [23:0]P;
  input [0:0]E;
  input rd_is_last_reg_1;
  input [0:0]iss_run_reg;
  input iss_run_reg_0;
  input \FSM_sequential_st_reg[0]_0 ;
  input clk;
  input \s_q_reg[9]_0 ;
  input \s_q_reg[8]_0 ;
  input \s_q_reg[7]_0 ;
  input \s_q_reg[6]_0 ;
  input \s_q_reg[5]_0 ;
  input \s_q_reg[4]_0 ;
  input \s_q_reg[3]_0 ;
  input \s_q_reg[2]_0 ;
  input \s_q_reg[1]_0 ;
  input \s_q_reg[0]_0 ;
  input [2:0]\it_cnt_reg[2]_0 ;
  input rm0_carry__4_i_1_psdsp_n_alias;
  output \P[23]_alias ;
  input \<const1>_alias ;
  input \<const0>_alias ;
  input rm0_carry__4_i_2_psdsp_n_alias;
  output \P[22]_alias ;
  input rm0_carry__4_i_3_psdsp_n_alias;
  output \P[21]_alias ;
  input rm0_carry__4_i_4_psdsp_n_alias;
  output \P[20]_alias ;
  input rm0_carry__3_i_1_psdsp_n_alias;
  output \P[19]_alias ;
  input rm0_carry__3_i_2_psdsp_n_alias;
  output \P[18]_alias ;
  input rm0_carry__3_i_3_psdsp_n_alias;
  output \P[17]_alias ;
  input rm0_carry__3_i_4_psdsp_n_alias;
  output \P[16]_alias ;

  wire \<const0>_alias ;
  wire \<const1>_alias ;
  wire [0:0]D;
  wire [0:0]E;
  wire \FSM_sequential_st[0]_i_1_n_0 ;
  wire \FSM_sequential_st[1]_i_1_n_0 ;
  wire \FSM_sequential_st[2]_i_1_n_0 ;
  wire \FSM_sequential_st[2]_i_2_n_0 ;
  wire \FSM_sequential_st[2]_i_3_n_0 ;
  wire \FSM_sequential_st_reg[0]_0 ;
  wire [23:0]P;
  wire \P[16]_alias ;
  wire \P[17]_alias ;
  wire \P[18]_alias ;
  wire \P[19]_alias ;
  wire \P[20]_alias ;
  wire \P[21]_alias ;
  wire \P[22]_alias ;
  wire \P[23]_alias ;
  wire [7:0]Q;
  wire [16:16]acc_p;
  wire clk;
  wire [5:0]data8;
  wire g0_b0__0_i_10_n_0;
  wire g0_b0__0_i_11_n_0;
  wire g0_b0__0_i_12_n_0;
  wire g0_b0__0_i_13_n_0;
  wire g0_b0__0_i_14_n_0;
  wire g0_b0__0_i_15_n_0;
  wire g0_b0__0_i_16_n_0;
  wire g0_b0__0_i_17_n_0;
  wire g0_b0__0_i_18_n_0;
  wire g0_b0__0_i_19_n_0;
  wire g0_b0__0_i_20_n_0;
  wire g0_b0__0_i_21_n_0;
  wire g0_b0__0_i_22_n_0;
  wire g0_b0__0_i_23_n_0;
  wire g0_b0__0_i_24_n_0;
  wire g0_b0__0_i_25_n_0;
  wire g0_b0__0_i_26_n_0;
  wire g0_b0__0_i_27_n_0;
  wire g0_b0__0_i_28_n_0;
  wire g0_b0__0_i_29_n_0;
  wire g0_b0__0_i_30_n_0;
  wire g0_b0__0_i_31_n_0;
  wire g0_b0__0_i_32_n_0;
  wire g0_b0__0_i_33_n_0;
  wire g0_b0__0_i_34_n_0;
  wire g0_b0__0_i_34_n_0_repN;
  wire g0_b0__0_i_35_n_0;
  wire g0_b0__0_i_36_n_0;
  wire g0_b0__0_i_37_n_0;
  wire g0_b0__0_i_38_n_0;
  wire g0_b0__0_i_39_n_0;
  wire g0_b0__0_i_40_n_0;
  wire g0_b0__0_i_41_n_0;
  wire g0_b0__0_i_42_n_0;
  wire g0_b0__0_i_43_n_0;
  wire g0_b0__0_i_7_n_0;
  wire g0_b0__0_i_8_n_0;
  wire g0_b0__0_i_9_n_0;
  wire g0_b0__0_n_0;
  wire g0_b10__0_n_0;
  wire g0_b11__0_n_0;
  wire g0_b12__0_n_0;
  wire g0_b13__0_n_0;
  wire g0_b14__0_n_0;
  wire g0_b15__0_n_0;
  wire g0_b1__0_n_0;
  wire g0_b2__0_n_0;
  wire g0_b3__0_n_0;
  wire g0_b4__0_n_0;
  wire g0_b5__0_n_0;
  wire g0_b6__0_n_0;
  wire g0_b7__0_n_0;
  wire g0_b8__0_n_0;
  wire g0_b9__0_n_0;
  wire [5:0]\g_seed_lut.idx_c ;
  wire [15:0]\g_seed_lut.seed_hi_r ;
  wire [2:0]\g_seed_lut.sh_c ;
  wire [3:0]\g_seed_lut.sh_r ;
  wire \g_seed_lut.sh_r[0]_i_2_n_0 ;
  wire \g_seed_lut.sh_r[0]_i_3_n_0 ;
  wire \g_seed_lut.sh_r[1]_i_2_n_0 ;
  (* MAX_FANOUT = "12" *) (* RTL_MAX_FANOUT = "found" *) wire guard;
  wire [23:0]in6;
  wire [23:0]in8;
  wire iss_run;
  wire [0:0]iss_run_reg;
  wire iss_run_reg_0;
  wire [0:0]it_cnt;
  wire \it_cnt[0]_i_1_n_0 ;
  wire \it_cnt[1]_i_1_n_0 ;
  wire \it_cnt[2]_i_1_n_0 ;
  wire \it_cnt[2]_i_3_n_0 ;
  wire [2:0]\it_cnt_reg[2]_0 ;
  wire \it_cnt_reg_n_0_[0] ;
  wire \it_cnt_reg_n_0_[1] ;
  wire \it_cnt_reg_n_0_[2] ;
  wire \mul_b[0]_i_1_n_0 ;
  wire \mul_b[10]_i_1_n_0 ;
  wire \mul_b[11]_i_1_n_0 ;
  wire \mul_b[12]_i_1_n_0 ;
  wire \mul_b[13]_i_1_n_0 ;
  wire \mul_b[14]_i_1_n_0 ;
  wire \mul_b[15]_i_1_n_0 ;
  wire \mul_b[16]_i_1_n_0 ;
  wire \mul_b[17]_i_1_n_0 ;
  wire \mul_b[18]_i_1_n_0 ;
  wire \mul_b[19]_i_1_n_0 ;
  wire \mul_b[1]_i_1_n_0 ;
  wire \mul_b[20]_i_1_n_0 ;
  wire \mul_b[21]_i_1_n_0 ;
  wire \mul_b[22]_i_1_n_0 ;
  wire \mul_b[23]_i_1_n_0 ;
  wire \mul_b[24]_i_1_n_0 ;
  wire \mul_b[24]_i_2_n_0 ;
  wire \mul_b[2]_i_1_n_0 ;
  wire \mul_b[3]_i_1_n_0 ;
  wire \mul_b[4]_i_1_n_0 ;
  wire \mul_b[5]_i_1_n_0 ;
  wire \mul_b[6]_i_1_n_0 ;
  wire \mul_b[7]_i_1_n_0 ;
  wire \mul_b[8]_i_1_n_0 ;
  wire \mul_b[9]_i_1_n_0 ;
  wire [7:0]\mul_b_reg[24]_0 ;
  wire [24:0]\mul_b_reg[24]_1 ;
  (* RTL_KEEP = "true" *) wire [23:0]out;
  wire [0:0]p_lo_d;
  wire [4:0]\rd_cnt_reg[0] ;
  wire \rd_cnt_reg[3] ;
  wire rd_is_last_i_10_n_0;
  wire rd_is_last_i_2_n_0;
  wire rd_is_last_i_3_n_0;
  wire [7:0]rd_is_last_i_4_0;
  wire rd_is_last_i_4_n_0;
  wire rd_is_last_i_5_n_0;
  wire rd_is_last_i_6_n_0;
  wire rd_is_last_i_7_n_0;
  wire rd_is_last_i_8_n_0;
  wire rd_is_last_i_9_n_0;
  wire rd_is_last_reg;
  wire rd_is_last_reg_0;
  wire rd_is_last_reg_1;
  wire rm0_carry__0_i_1_n_0;
  wire rm0_carry__0_i_2_n_0;
  wire rm0_carry__0_i_3_n_0;
  wire rm0_carry__0_i_4_n_0;
  wire rm0_carry__0_n_0;
  wire rm0_carry__1_i_1_n_0;
  wire rm0_carry__1_i_2_n_0;
  wire rm0_carry__1_i_3_n_0;
  wire rm0_carry__1_i_4_n_0;
  wire rm0_carry__1_n_0;
  wire rm0_carry__2_i_1_n_0;
  wire rm0_carry__2_i_2_n_0;
  wire rm0_carry__2_i_3_n_0;
  wire rm0_carry__2_i_4_n_0;
  wire rm0_carry__2_n_0;
  wire rm0_carry__3_i_1_n_0;
  wire rm0_carry__3_i_1_psdsp_n;
  wire rm0_carry__3_i_2_n_0;
  wire rm0_carry__3_i_2_psdsp_n;
  wire rm0_carry__3_i_3_n_0;
  wire rm0_carry__3_i_3_psdsp_n;
  wire rm0_carry__3_i_4_n_0;
  wire rm0_carry__3_i_4_psdsp_n;
  wire rm0_carry__3_n_0;
  wire rm0_carry__4_i_1_n_0;
  wire rm0_carry__4_i_1_psdsp_n;
  wire rm0_carry__4_i_2_n_0;
  wire rm0_carry__4_i_2_psdsp_n;
  wire rm0_carry__4_i_3_n_0;
  wire rm0_carry__4_i_3_psdsp_n;
  wire rm0_carry__4_i_4_n_0;
  wire rm0_carry__4_i_4_psdsp_n;
  wire rm0_carry_i_1_n_0;
  wire rm0_carry_i_2_n_0;
  wire rm0_carry_i_3_n_0;
  wire rm0_carry_i_4_n_0;
  wire rm0_carry_n_0;
  wire \rm[0]_i_1_n_0 ;
  wire \rm[0]_i_2_n_0 ;
  wire \rm[0]_i_3_n_0 ;
  wire \rm[0]_i_4_n_0 ;
  wire \rm[10]_i_1_n_0 ;
  wire \rm[10]_i_2_n_0 ;
  wire \rm[10]_i_3_n_0 ;
  wire \rm[10]_i_4_n_0 ;
  wire \rm[10]_i_5_n_0 ;
  wire \rm[10]_i_6_n_0 ;
  wire \rm[10]_i_7_n_0 ;
  wire \rm[11]_i_1_n_0 ;
  wire \rm[11]_i_2_n_0 ;
  wire \rm[11]_i_3_n_0 ;
  wire \rm[11]_i_4_n_0 ;
  wire \rm[11]_i_5_n_0 ;
  wire \rm[11]_i_6_n_0 ;
  wire \rm[12]_i_1_n_0 ;
  wire \rm[12]_i_2_n_0 ;
  wire \rm[12]_i_3_n_0 ;
  wire \rm[12]_i_4_n_0 ;
  wire \rm[12]_i_5_n_0 ;
  wire \rm[12]_i_6_n_0 ;
  wire \rm[13]_i_1_n_0 ;
  wire \rm[13]_i_2_n_0 ;
  wire \rm[13]_i_3_n_0 ;
  wire \rm[13]_i_4_n_0 ;
  wire \rm[13]_i_5_n_0 ;
  wire \rm[14]_i_1_n_0 ;
  wire \rm[14]_i_2_n_0 ;
  wire \rm[14]_i_3_n_0 ;
  wire \rm[14]_i_4_n_0 ;
  wire \rm[14]_i_5_n_0 ;
  wire \rm[14]_i_6_n_0 ;
  wire \rm[14]_i_7_n_0 ;
  wire \rm[14]_i_8_n_0 ;
  wire \rm[14]_i_9_n_0 ;
  wire \rm[15]_i_1_n_0 ;
  wire \rm[15]_i_2_n_0 ;
  wire \rm[15]_i_3_n_0 ;
  wire \rm[15]_i_4_n_0 ;
  wire \rm[15]_i_5_n_0 ;
  wire \rm[16]_i_1_n_0 ;
  wire \rm[16]_i_2_n_0 ;
  wire \rm[16]_i_3_n_0 ;
  wire \rm[16]_i_4_n_0 ;
  wire \rm[17]_i_1_n_0 ;
  wire \rm[17]_i_2_n_0 ;
  wire \rm[17]_i_3_n_0 ;
  wire \rm[18]_i_1_n_0 ;
  wire \rm[18]_i_2_n_0 ;
  wire \rm[18]_i_3_n_0 ;
  wire \rm[18]_i_4_n_0 ;
  wire \rm[19]_i_1_n_0 ;
  wire \rm[19]_i_2_n_0 ;
  wire \rm[19]_i_3_n_0 ;
  wire \rm[19]_i_4_n_0 ;
  wire \rm[1]_i_1_n_0 ;
  wire \rm[1]_i_2_n_0 ;
  wire \rm[1]_i_3_n_0 ;
  wire \rm[1]_i_4_n_0 ;
  wire \rm[20]_i_1_n_0 ;
  wire \rm[20]_i_2_n_0 ;
  wire \rm[20]_i_3_n_0 ;
  wire \rm[21]_i_1_n_0 ;
  wire \rm[21]_i_2_n_0 ;
  wire \rm[22]_i_1_n_0 ;
  wire \rm[22]_i_2_n_0 ;
  wire \rm[22]_i_3_n_0 ;
  wire \rm[23]_i_1_n_0 ;
  wire \rm[23]_i_2_n_0 ;
  wire \rm[23]_i_3_n_0 ;
  wire \rm[2]_i_1_n_0 ;
  wire \rm[2]_i_2_n_0 ;
  wire \rm[2]_i_3_n_0 ;
  wire \rm[2]_i_4_n_0 ;
  wire \rm[2]_i_5_n_0 ;
  wire \rm[3]_i_1_n_0 ;
  wire \rm[3]_i_2_n_0 ;
  wire \rm[3]_i_3_n_0 ;
  wire \rm[3]_i_4_n_0 ;
  wire \rm[4]_i_1_n_0 ;
  wire \rm[4]_i_2_n_0 ;
  wire \rm[4]_i_3_n_0 ;
  wire \rm[4]_i_4_n_0 ;
  wire \rm[5]_i_1_n_0 ;
  wire \rm[5]_i_2_n_0 ;
  wire \rm[5]_i_3_n_0 ;
  wire \rm[5]_i_4_n_0 ;
  wire \rm[5]_i_5_n_0 ;
  wire \rm[5]_i_6_n_0 ;
  wire \rm[5]_i_7_n_0 ;
  wire \rm[5]_i_8_n_0 ;
  wire \rm[6]_i_1_n_0 ;
  wire \rm[6]_i_2_n_0 ;
  wire \rm[6]_i_3_n_0 ;
  wire \rm[6]_i_4_n_0 ;
  wire \rm[6]_i_5_n_0 ;
  wire \rm[6]_i_6_n_0 ;
  wire \rm[6]_i_7_n_0 ;
  wire \rm[7]_i_1_n_0 ;
  wire \rm[7]_i_2_n_0 ;
  wire \rm[7]_i_3_n_0 ;
  wire \rm[7]_i_4_n_0 ;
  wire \rm[7]_i_5_n_0 ;
  wire \rm[7]_i_6_n_0 ;
  wire \rm[7]_i_7_n_0 ;
  wire \rm[7]_i_8_n_0 ;
  wire \rm[8]_i_1_n_0 ;
  wire \rm[8]_i_2_n_0 ;
  wire \rm[8]_i_3_n_0 ;
  wire \rm[8]_i_4_n_0 ;
  wire \rm[8]_i_5_n_0 ;
  wire \rm[8]_i_6_n_0 ;
  wire \rm[9]_i_1_n_0 ;
  wire \rm[9]_i_2_n_0 ;
  wire \rm[9]_i_3_n_0 ;
  wire \rm[9]_i_4_n_0 ;
  wire \rm[9]_i_5_n_0 ;
  wire \rm[9]_i_6_n_0 ;
  wire \rm[9]_i_7_n_0 ;
  wire [24:0]s_q;
  wire \s_q[16]_i_1_n_0 ;
  wire \s_q[16]_i_4_n_0 ;
  wire \s_q[16]_i_5_n_0 ;
  wire \s_q[24]_i_1_n_0 ;
  wire \s_q_reg[0]_0 ;
  wire \s_q_reg[1]_0 ;
  wire \s_q_reg[2]_0 ;
  wire \s_q_reg[3]_0 ;
  wire \s_q_reg[4]_0 ;
  wire \s_q_reg[5]_0 ;
  wire \s_q_reg[6]_0 ;
  wire \s_q_reg[7]_0 ;
  wire \s_q_reg[8]_0 ;
  wire \s_q_reg[9]_0 ;
  wire [0:0]sel0;
  wire [7:0]sel0__0;
  wire [2:0]st;
  wire \wcnt[0]_i_1_n_0 ;
  wire \wcnt[1]_i_1_n_0 ;
  wire \wcnt[2]_i_1_n_0 ;
  wire \wcnt_reg_n_0_[0] ;
  wire \wcnt_reg_n_0_[1] ;
  wire \wcnt_reg_n_0_[2] ;
  wire [2:0]NLW_rm0_carry_CO_UNCONNECTED;
  wire [2:0]NLW_rm0_carry__0_CO_UNCONNECTED;
  wire [2:0]NLW_rm0_carry__1_CO_UNCONNECTED;
  wire [2:0]NLW_rm0_carry__2_CO_UNCONNECTED;
  wire [2:0]NLW_rm0_carry__3_CO_UNCONNECTED;
  wire [3:0]NLW_rm0_carry__4_CO_UNCONNECTED;

  assign rm0_carry__3_i_1_psdsp_n = rm0_carry__3_i_1_psdsp_n_alias;
  assign rm0_carry__3_i_2_psdsp_n = rm0_carry__3_i_2_psdsp_n_alias;
  assign rm0_carry__3_i_3_psdsp_n = rm0_carry__3_i_3_psdsp_n_alias;
  assign rm0_carry__3_i_4_psdsp_n = rm0_carry__3_i_4_psdsp_n_alias;
  assign rm0_carry__4_i_1_psdsp_n = rm0_carry__4_i_1_psdsp_n_alias;
  assign rm0_carry__4_i_2_psdsp_n = rm0_carry__4_i_2_psdsp_n_alias;
  assign rm0_carry__4_i_3_psdsp_n = rm0_carry__4_i_3_psdsp_n_alias;
  assign rm0_carry__4_i_4_psdsp_n = rm0_carry__4_i_4_psdsp_n_alias;
  LUT5 #(
    .INIT(32'h22226566)) 
    \FSM_sequential_st[0]_i_1 
       (.I0(st[0]),
        .I1(\mul_b[24]_i_1_n_0 ),
        .I2(st[1]),
        .I3(\rd_cnt_reg[0] [2]),
        .I4(st[2]),
        .O(\FSM_sequential_st[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0F07FFFF0C080000)) 
    \FSM_sequential_st[1]_i_1 
       (.I0(\it_cnt_reg_n_0_[0] ),
        .I1(st[0]),
        .I2(st[2]),
        .I3(\FSM_sequential_st[2]_i_2_n_0 ),
        .I4(\FSM_sequential_st[2]_i_3_n_0 ),
        .I5(st[1]),
        .O(\FSM_sequential_st[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000FFFF40040000)) 
    \FSM_sequential_st[2]_i_1 
       (.I0(\FSM_sequential_st[2]_i_2_n_0 ),
        .I1(st[0]),
        .I2(st[1]),
        .I3(\it_cnt_reg_n_0_[0] ),
        .I4(\FSM_sequential_st[2]_i_3_n_0 ),
        .I5(st[2]),
        .O(\FSM_sequential_st[2]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \FSM_sequential_st[2]_i_2 
       (.I0(\it_cnt_reg_n_0_[1] ),
        .I1(\it_cnt_reg_n_0_[2] ),
        .O(\FSM_sequential_st[2]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hCDCDCFCC)) 
    \FSM_sequential_st[2]_i_3 
       (.I0(st[0]),
        .I1(\mul_b[24]_i_1_n_0 ),
        .I2(st[1]),
        .I3(\rd_cnt_reg[0] [2]),
        .I4(st[2]),
        .O(\FSM_sequential_st[2]_i_3_n_0 ));
  (* FSM_ENCODED_STATES = "R_IDLE:000,R_LOD:001,R_M2:011,R_M1:010,R_DONE:100" *) 
  FDRE \FSM_sequential_st_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_st[0]_i_1_n_0 ),
        .Q(st[0]),
        .R(\FSM_sequential_st_reg[0]_0 ));
  (* FSM_ENCODED_STATES = "R_IDLE:000,R_LOD:001,R_M2:011,R_M1:010,R_DONE:100" *) 
  FDRE \FSM_sequential_st_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_st[1]_i_1_n_0 ),
        .Q(st[1]),
        .R(\FSM_sequential_st_reg[0]_0 ));
  (* FSM_ENCODED_STATES = "R_IDLE:000,R_LOD:001,R_M2:011,R_M1:010,R_DONE:100" *) 
  FDRE \FSM_sequential_st_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_st[2]_i_1_n_0 ),
        .Q(st[2]),
        .R(\FSM_sequential_st_reg[0]_0 ));
  LUT6 #(
    .INIT(64'hF4F66A25F8FACDEA)) 
    g0_b0__0
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b0__0_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFF08)) 
    g0_b0__0_i_1
       (.I0(sel0__0[1]),
        .I1(sel0__0[7]),
        .I2(sel0),
        .I3(g0_b0__0_i_7_n_0),
        .I4(g0_b0__0_i_8_n_0),
        .I5(g0_b0__0_i_9_n_0),
        .O(\g_seed_lut.idx_c [0]));
  LUT6 #(
    .INIT(64'h0023002000200020)) 
    g0_b0__0_i_10
       (.I0(sel0__0[0]),
        .I1(sel0__0[7]),
        .I2(sel0__0[5]),
        .I3(\g_seed_lut.sh_r[0]_i_3_n_0 ),
        .I4(data8[5]),
        .I5(sel0__0[4]),
        .O(g0_b0__0_i_10_n_0));
  LUT6 #(
    .INIT(64'hFFFFAAAAAAAEAAAA)) 
    g0_b0__0_i_11
       (.I0(g0_b0__0_i_32_n_0),
        .I1(data8[4]),
        .I2(sel0__0[6]),
        .I3(g0_b0__0_i_30_n_0),
        .I4(sel0__0[3]),
        .I5(sel0),
        .O(g0_b0__0_i_11_n_0));
  LUT3 #(
    .INIT(8'h04)) 
    g0_b0__0_i_12
       (.I0(sel0),
        .I1(sel0__0[6]),
        .I2(sel0__0[7]),
        .O(g0_b0__0_i_12_n_0));
  LUT6 #(
    .INIT(64'h0000000001000000)) 
    g0_b0__0_i_13
       (.I0(sel0__0[2]),
        .I1(sel0__0[3]),
        .I2(sel0),
        .I3(data8[2]),
        .I4(sel0__0[1]),
        .I5(g0_b0__0_i_30_n_0),
        .O(g0_b0__0_i_13_n_0));
  LUT6 #(
    .INIT(64'hAAAAAEAA00000000)) 
    g0_b0__0_i_14
       (.I0(g0_b0__0_i_33_n_0),
        .I1(\s_q[16]_i_4_n_0 ),
        .I2(sel0__0[5]),
        .I3(data8[3]),
        .I4(sel0__0[3]),
        .I5(sel0__0[2]),
        .O(g0_b0__0_i_14_n_0));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT6 #(
    .INIT(64'hF0F1F0F0F4F5F4F4)) 
    g0_b0__0_i_15_comp
       (.I0(sel0__0[7]),
        .I1(sel0__0[2]),
        .I2(g0_b0__0_i_35_n_0),
        .I3(g0_b0__0_i_34_n_0),
        .I4(\s_q[16]_i_4_n_0 ),
        .I5(g0_b0__0_i_34_n_0_repN),
        .O(g0_b0__0_i_15_n_0));
  LUT3 #(
    .INIT(8'h02)) 
    g0_b0__0_i_16
       (.I0(sel0__0[0]),
        .I1(sel0__0[7]),
        .I2(sel0__0[5]),
        .O(g0_b0__0_i_16_n_0));
  LUT6 #(
    .INIT(64'h0A0A03000A0A0000)) 
    g0_b0__0_i_17
       (.I0(sel0__0[7]),
        .I1(g0_b0__0_i_30_n_0),
        .I2(sel0),
        .I3(data8[4]),
        .I4(sel0__0[3]),
        .I5(sel0__0[2]),
        .O(g0_b0__0_i_17_n_0));
  LUT6 #(
    .INIT(64'hA0A1A0A0A0A0A0A0)) 
    g0_b0__0_i_18
       (.I0(sel0),
        .I1(sel0__0[6]),
        .I2(sel0__0[4]),
        .I3(sel0__0[5]),
        .I4(sel0__0[3]),
        .I5(data8[5]),
        .O(g0_b0__0_i_18_n_0));
  LUT6 #(
    .INIT(64'hFFFF88C8888888C8)) 
    g0_b0__0_i_19
       (.I0(g0_b0__0_i_36_n_0),
        .I1(g0_b0__0_i_16_n_0),
        .I2(sel0__0[3]),
        .I3(sel0__0[4]),
        .I4(sel0),
        .I5(sel0__0[5]),
        .O(g0_b0__0_i_19_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFEEE)) 
    g0_b0__0_i_2
       (.I0(g0_b0__0_i_10_n_0),
        .I1(g0_b0__0_i_11_n_0),
        .I2(sel0__0[1]),
        .I3(g0_b0__0_i_12_n_0),
        .I4(g0_b0__0_i_13_n_0),
        .I5(g0_b0__0_i_14_n_0),
        .O(\g_seed_lut.idx_c [1]));
  LUT6 #(
    .INIT(64'hEEEFEEEEEEEEEEEE)) 
    g0_b0__0_i_20
       (.I0(g0_b0__0_i_37_n_0),
        .I1(g0_b0__0_i_38_n_0),
        .I2(\g_seed_lut.sh_r[0]_i_3_n_0 ),
        .I3(sel0__0[5]),
        .I4(sel0__0[4]),
        .I5(sel0__0[1]),
        .O(g0_b0__0_i_20_n_0));
  LUT6 #(
    .INIT(64'h2200220022F02200)) 
    g0_b0__0_i_21
       (.I0(g0_b0__0_i_39_n_0),
        .I1(sel0__0[7]),
        .I2(g0_b0__0_i_16_n_0),
        .I3(sel0__0[3]),
        .I4(sel0__0[2]),
        .I5(\g_seed_lut.sh_r[0]_i_3_n_0 ),
        .O(g0_b0__0_i_21_n_0));
  LUT6 #(
    .INIT(64'h202F202020202020)) 
    g0_b0__0_i_22
       (.I0(sel0__0[4]),
        .I1(sel0__0[7]),
        .I2(sel0__0[6]),
        .I3(sel0),
        .I4(sel0__0[3]),
        .I5(sel0__0[5]),
        .O(g0_b0__0_i_22_n_0));
  LUT5 #(
    .INIT(32'h500C5000)) 
    g0_b0__0_i_23
       (.I0(sel0),
        .I1(sel0__0[0]),
        .I2(sel0__0[7]),
        .I3(sel0__0[5]),
        .I4(g0_b0__0_i_40_n_0),
        .O(g0_b0__0_i_23_n_0));
  LUT6 #(
    .INIT(64'h0000000044F04400)) 
    g0_b0__0_i_24
       (.I0(sel0),
        .I1(sel0__0[4]),
        .I2(g0_b0__0_i_39_n_0),
        .I3(sel0__0[2]),
        .I4(data8[5]),
        .I5(\s_q[16]_i_5_n_0 ),
        .O(g0_b0__0_i_24_n_0));
  LUT6 #(
    .INIT(64'h000022220000F000)) 
    g0_b0__0_i_25
       (.I0(sel0__0[4]),
        .I1(sel0),
        .I2(g0_b0__0_i_39_n_0),
        .I3(sel0__0[2]),
        .I4(sel0__0[7]),
        .I5(sel0__0[5]),
        .O(g0_b0__0_i_25_n_0));
  LUT6 #(
    .INIT(64'h008C008800000000)) 
    g0_b0__0_i_26
       (.I0(sel0__0[1]),
        .I1(g0_b0__0_i_16_n_0),
        .I2(sel0__0[2]),
        .I3(sel0__0[3]),
        .I4(data8[5]),
        .I5(\s_q[16]_i_4_n_0 ),
        .O(g0_b0__0_i_26_n_0));
  LUT6 #(
    .INIT(64'hFFFF0000000088A8)) 
    g0_b0__0_i_27
       (.I0(sel0__0[3]),
        .I1(sel0__0[4]),
        .I2(sel0__0[2]),
        .I3(sel0__0[5]),
        .I4(sel0__0[7]),
        .I5(\g_seed_lut.sh_r[0]_i_3_n_0 ),
        .O(g0_b0__0_i_27_n_0));
  LUT6 #(
    .INIT(64'hA0A0ACA0A0A0A0A0)) 
    g0_b0__0_i_28
       (.I0(sel0__0[2]),
        .I1(g0_b0__0_i_16_n_0),
        .I2(sel0),
        .I3(data8[0]),
        .I4(sel0__0[4]),
        .I5(g0_b0__0_i_41_n_0),
        .O(g0_b0__0_i_28_n_0));
  LUT6 #(
    .INIT(64'h88888888F8888888)) 
    g0_b0__0_i_29
       (.I0(sel0__0[0]),
        .I1(g0_b0__0_i_12_n_0),
        .I2(\s_q[16]_i_4_n_0 ),
        .I3(sel0__0[3]),
        .I4(data8[3]),
        .I5(\s_q[16]_i_5_n_0 ),
        .O(g0_b0__0_i_29_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFAAEA)) 
    g0_b0__0_i_3
       (.I0(g0_b0__0_i_15_n_0),
        .I1(g0_b0__0_i_16_n_0),
        .I2(sel0__0[4]),
        .I3(sel0__0[6]),
        .I4(g0_b0__0_i_17_n_0),
        .I5(g0_b0__0_i_18_n_0),
        .O(\g_seed_lut.idx_c [2]));
  LUT3 #(
    .INIT(8'hFE)) 
    g0_b0__0_i_30
       (.I0(sel0__0[7]),
        .I1(sel0__0[5]),
        .I2(sel0__0[4]),
        .O(g0_b0__0_i_30_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    g0_b0__0_i_31
       (.I0(sel0__0[2]),
        .I1(sel0__0[3]),
        .O(g0_b0__0_i_31_n_0));
  LUT6 #(
    .INIT(64'h0000000000002000)) 
    g0_b0__0_i_32
       (.I0(\s_q[16]_i_4_n_0 ),
        .I1(sel0__0[7]),
        .I2(sel0__0[0]),
        .I3(data8[1]),
        .I4(sel0__0[1]),
        .I5(\g_seed_lut.sh_r[1]_i_2_n_0 ),
        .O(g0_b0__0_i_32_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    g0_b0__0_i_33
       (.I0(sel0__0[7]),
        .I1(sel0),
        .O(g0_b0__0_i_33_n_0));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT2 #(
    .INIT(4'hD)) 
    g0_b0__0_i_34_comp
       (.I0(sel0__0[6]),
        .I1(sel0),
        .O(g0_b0__0_i_34_n_0_repN));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT3 #(
    .INIT(8'hF7)) 
    g0_b0__0_i_34_comp_1
       (.I0(data8[3]),
        .I1(sel0__0[1]),
        .I2(sel0__0[3]),
        .O(g0_b0__0_i_34_n_0));
  LUT6 #(
    .INIT(64'h0A0A00000A0A0C00)) 
    g0_b0__0_i_35
       (.I0(g0_b0__0_i_42_n_0),
        .I1(g0_b0__0_i_16_n_0),
        .I2(\g_seed_lut.sh_r[0]_i_3_n_0 ),
        .I3(data8[2]),
        .I4(sel0__0[1]),
        .I5(\g_seed_lut.sh_r[1]_i_2_n_0 ),
        .O(g0_b0__0_i_35_n_0));
  LUT6 #(
    .INIT(64'h0000000000000002)) 
    g0_b0__0_i_36
       (.I0(data8[3]),
        .I1(sel0__0[1]),
        .I2(sel0__0[2]),
        .I3(sel0__0[4]),
        .I4(sel0__0[6]),
        .I5(sel0),
        .O(g0_b0__0_i_36_n_0));
  LUT6 #(
    .INIT(64'hAAAA0000AAAAC000)) 
    g0_b0__0_i_37
       (.I0(g0_b0__0_i_12_n_0),
        .I1(g0_b0__0_i_43_n_0),
        .I2(sel0__0[1]),
        .I3(data8[4]),
        .I4(sel0__0[3]),
        .I5(sel0__0[2]),
        .O(g0_b0__0_i_37_n_0));
  LUT6 #(
    .INIT(64'h5001500050005000)) 
    g0_b0__0_i_38
       (.I0(sel0),
        .I1(sel0__0[6]),
        .I2(sel0__0[4]),
        .I3(sel0__0[7]),
        .I4(data8[5]),
        .I5(g0_b0__0_i_31_n_0),
        .O(g0_b0__0_i_38_n_0));
  LUT4 #(
    .INIT(16'h0100)) 
    g0_b0__0_i_39
       (.I0(sel0__0[4]),
        .I1(sel0__0[6]),
        .I2(sel0),
        .I3(sel0__0[1]),
        .O(g0_b0__0_i_39_n_0));
  LUT6 #(
    .INIT(64'hEEEEEEEEEEFEEEEE)) 
    g0_b0__0_i_4
       (.I0(g0_b0__0_i_19_n_0),
        .I1(g0_b0__0_i_20_n_0),
        .I2(sel0__0[5]),
        .I3(sel0__0[7]),
        .I4(sel0__0[2]),
        .I5(sel0__0[6]),
        .O(\g_seed_lut.idx_c [3]));
  LUT6 #(
    .INIT(64'h0000000000000002)) 
    g0_b0__0_i_40
       (.I0(data8[4]),
        .I1(sel0__0[1]),
        .I2(sel0__0[3]),
        .I3(sel0__0[4]),
        .I4(sel0__0[6]),
        .I5(sel0),
        .O(g0_b0__0_i_40_n_0));
  LUT3 #(
    .INIT(8'h01)) 
    g0_b0__0_i_41
       (.I0(sel0__0[3]),
        .I1(sel0__0[2]),
        .I2(sel0__0[1]),
        .O(g0_b0__0_i_41_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    g0_b0__0_i_42
       (.I0(sel0__0[5]),
        .I1(sel0__0[7]),
        .O(g0_b0__0_i_42_n_0));
  LUT4 #(
    .INIT(16'h0001)) 
    g0_b0__0_i_43
       (.I0(sel0__0[7]),
        .I1(sel0__0[5]),
        .I2(sel0),
        .I3(sel0__0[6]),
        .O(g0_b0__0_i_43_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFEFEFE)) 
    g0_b0__0_i_5
       (.I0(g0_b0__0_i_21_n_0),
        .I1(g0_b0__0_i_22_n_0),
        .I2(g0_b0__0_i_23_n_0),
        .I3(sel0),
        .I4(sel0__0[6]),
        .I5(g0_b0__0_i_24_n_0),
        .O(\g_seed_lut.idx_c [4]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFBAAA)) 
    g0_b0__0_i_6
       (.I0(g0_b0__0_i_25_n_0),
        .I1(sel0),
        .I2(sel0__0[6]),
        .I3(sel0__0[5]),
        .I4(g0_b0__0_i_26_n_0),
        .I5(g0_b0__0_i_27_n_0),
        .O(\g_seed_lut.idx_c [5]));
  LUT6 #(
    .INIT(64'h0010000000000000)) 
    g0_b0__0_i_7
       (.I0(sel0__0[2]),
        .I1(sel0__0[3]),
        .I2(data8[1]),
        .I3(sel0__0[5]),
        .I4(sel0__0[1]),
        .I5(\s_q[16]_i_4_n_0 ),
        .O(g0_b0__0_i_7_n_0));
  LUT6 #(
    .INIT(64'h0023002000200020)) 
    g0_b0__0_i_8
       (.I0(data8[5]),
        .I1(sel0__0[7]),
        .I2(sel0__0[5]),
        .I3(\g_seed_lut.sh_r[0]_i_3_n_0 ),
        .I4(data8[4]),
        .I5(sel0__0[4]),
        .O(g0_b0__0_i_8_n_0));
  LUT6 #(
    .INIT(64'hEEEFEEEEEEEEEEEE)) 
    g0_b0__0_i_9
       (.I0(g0_b0__0_i_28_n_0),
        .I1(g0_b0__0_i_29_n_0),
        .I2(g0_b0__0_i_30_n_0),
        .I3(sel0__0[6]),
        .I4(data8[2]),
        .I5(g0_b0__0_i_31_n_0),
        .O(g0_b0__0_i_9_n_0));
  LUT6 #(
    .INIT(64'h8F1E39C66666DA55)) 
    g0_b10__0
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b10__0_n_0));
  LUT6 #(
    .INIT(64'h80FE07C1E1E1C633)) 
    g0_b11__0
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b11__0_n_0));
  LUT6 #(
    .INIT(64'h8001FFC01FE03E0F)) 
    g0_b12__0
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b12__0_n_0));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'h8000003FFFE001FF)) 
    g0_b13__0
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b13__0_n_0));
  LUT6 #(
    .INIT(64'h80000000001FFFFF)) 
    g0_b14__0
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b14__0_n_0));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    g0_b15__0
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b15__0_n_0));
  LUT6 #(
    .INIT(64'hA7B61E3B3718DF19)) 
    g0_b1__0
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b1__0_n_0));
  LUT6 #(
    .INIT(64'hA1FF163F499733AB)) 
    g0_b2__0
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b2__0_n_0));
  LUT6 #(
    .INIT(64'h8249D7A6B69AA1AF)) 
    g0_b3__0
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b3__0_n_0));
  LUT6 #(
    .INIT(64'h942F6C7C49500C12)) 
    g0_b4__0
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b4__0_n_0));
  LUT6 #(
    .INIT(64'h8D4F2817D094471A)) 
    g0_b5__0
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b5__0_n_0));
  LUT6 #(
    .INIT(64'h8325B00D6047D758)) 
    g0_b6__0
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b6__0_n_0));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'h80E36AA9803298CC)) 
    g0_b7__0
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b7__0_n_0));
  LUT6 #(
    .INIT(64'hD54A4CCE000E4A90)) 
    g0_b8__0
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b8__0_n_0));
  LUT6 #(
    .INIT(64'hB326DA5AAAAB6CE0)) 
    g0_b9__0
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b9__0_n_0));
  FDRE \g_seed_lut.seed_hi_r_reg[0] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(g0_b0__0_n_0),
        .Q(\g_seed_lut.seed_hi_r [0]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[10] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(g0_b10__0_n_0),
        .Q(\g_seed_lut.seed_hi_r [10]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[11] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(g0_b11__0_n_0),
        .Q(\g_seed_lut.seed_hi_r [11]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[12] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(g0_b12__0_n_0),
        .Q(\g_seed_lut.seed_hi_r [12]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[13] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(g0_b13__0_n_0),
        .Q(\g_seed_lut.seed_hi_r [13]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[14] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(g0_b14__0_n_0),
        .Q(\g_seed_lut.seed_hi_r [14]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[15] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(g0_b15__0_n_0),
        .Q(\g_seed_lut.seed_hi_r [15]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[1] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(g0_b1__0_n_0),
        .Q(\g_seed_lut.seed_hi_r [1]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[2] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(g0_b2__0_n_0),
        .Q(\g_seed_lut.seed_hi_r [2]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[3] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(g0_b3__0_n_0),
        .Q(\g_seed_lut.seed_hi_r [3]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[4] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(g0_b4__0_n_0),
        .Q(\g_seed_lut.seed_hi_r [4]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[5] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(g0_b5__0_n_0),
        .Q(\g_seed_lut.seed_hi_r [5]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[6] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(g0_b6__0_n_0),
        .Q(\g_seed_lut.seed_hi_r [6]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[7] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(g0_b7__0_n_0),
        .Q(\g_seed_lut.seed_hi_r [7]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[8] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(g0_b8__0_n_0),
        .Q(\g_seed_lut.seed_hi_r [8]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[9] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(g0_b9__0_n_0),
        .Q(\g_seed_lut.seed_hi_r [9]),
        .R(1'b0));
  LUT3 #(
    .INIT(8'hBA)) 
    \g_seed_lut.sh_r[0]_i_1 
       (.I0(\g_seed_lut.sh_r[0]_i_2_n_0 ),
        .I1(sel0),
        .I2(sel0__0[7]),
        .O(\g_seed_lut.sh_c [0]));
  LUT6 #(
    .INIT(64'h0000AAEF0000AAEE)) 
    \g_seed_lut.sh_r[0]_i_2 
       (.I0(sel0__0[5]),
        .I1(sel0__0[3]),
        .I2(sel0__0[2]),
        .I3(sel0__0[4]),
        .I4(\g_seed_lut.sh_r[0]_i_3_n_0 ),
        .I5(sel0__0[1]),
        .O(\g_seed_lut.sh_r[0]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \g_seed_lut.sh_r[0]_i_3 
       (.I0(sel0__0[6]),
        .I1(sel0),
        .O(\g_seed_lut.sh_r[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00EE00EE00EE00FE)) 
    \g_seed_lut.sh_r[1]_i_1 
       (.I0(sel0__0[7]),
        .I1(sel0__0[6]),
        .I2(\g_seed_lut.sh_r[1]_i_2_n_0 ),
        .I3(sel0),
        .I4(sel0__0[5]),
        .I5(sel0__0[4]),
        .O(\g_seed_lut.sh_c [1]));
  LUT2 #(
    .INIT(4'hE)) 
    \g_seed_lut.sh_r[1]_i_2 
       (.I0(sel0__0[2]),
        .I1(sel0__0[3]),
        .O(\g_seed_lut.sh_r[1]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00FF00FE)) 
    \g_seed_lut.sh_r[2]_i_1 
       (.I0(sel0__0[7]),
        .I1(sel0__0[5]),
        .I2(sel0__0[4]),
        .I3(sel0),
        .I4(sel0__0[6]),
        .O(\g_seed_lut.sh_c [2]));
  FDRE \g_seed_lut.sh_r_reg[0] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(\g_seed_lut.sh_c [0]),
        .Q(\g_seed_lut.sh_r [0]),
        .R(1'b0));
  FDRE \g_seed_lut.sh_r_reg[1] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(\g_seed_lut.sh_c [1]),
        .Q(\g_seed_lut.sh_r [1]),
        .R(1'b0));
  FDRE \g_seed_lut.sh_r_reg[2] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(\g_seed_lut.sh_c [2]),
        .Q(\g_seed_lut.sh_r [2]),
        .R(1'b0));
  FDRE \g_seed_lut.sh_r_reg[3] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(sel0),
        .Q(\g_seed_lut.sh_r [3]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hFFFFFFFF55DF0000)) 
    iss_run_i_1
       (.I0(rd_is_last_reg_1),
        .I1(iss_run_reg),
        .I2(\rd_cnt_reg[0] [0]),
        .I3(\rd_cnt_reg[0] [3]),
        .I4(iss_run_reg_0),
        .I5(iss_run),
        .O(rd_is_last_reg_0));
  LUT4 #(
    .INIT(16'h4FE0)) 
    \it_cnt[0]_i_1 
       (.I0(st[0]),
        .I1(\it_cnt_reg[2]_0 [0]),
        .I2(it_cnt),
        .I3(\it_cnt_reg_n_0_[0] ),
        .O(\it_cnt[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8FF7400)) 
    \it_cnt[1]_i_1 
       (.I0(\it_cnt_reg_n_0_[0] ),
        .I1(st[0]),
        .I2(\it_cnt_reg[2]_0 [1]),
        .I3(it_cnt),
        .I4(\it_cnt_reg_n_0_[1] ),
        .O(\it_cnt[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEFE0FFFF1F100000)) 
    \it_cnt[2]_i_1 
       (.I0(\it_cnt_reg_n_0_[0] ),
        .I1(\it_cnt_reg_n_0_[1] ),
        .I2(st[0]),
        .I3(\it_cnt_reg[2]_0 [2]),
        .I4(it_cnt),
        .I5(\it_cnt_reg_n_0_[2] ),
        .O(\it_cnt[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00008380)) 
    \it_cnt[2]_i_2 
       (.I0(\it_cnt[2]_i_3_n_0 ),
        .I1(st[0]),
        .I2(st[1]),
        .I3(\rd_cnt_reg[0] [2]),
        .I4(st[2]),
        .O(it_cnt));
  LUT3 #(
    .INIT(8'h02)) 
    \it_cnt[2]_i_3 
       (.I0(\wcnt_reg_n_0_[2] ),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .O(\it_cnt[2]_i_3_n_0 ));
  FDRE \it_cnt_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\it_cnt[0]_i_1_n_0 ),
        .Q(\it_cnt_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \it_cnt_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\it_cnt[1]_i_1_n_0 ),
        .Q(\it_cnt_reg_n_0_[1] ),
        .R(1'b0));
  FDRE \it_cnt_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\it_cnt[2]_i_1_n_0 ),
        .Q(\it_cnt_reg_n_0_[2] ),
        .R(1'b0));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[0]_i_1 
       (.I0(s_q[0]),
        .I1(st[0]),
        .I2(p_lo_d),
        .O(\mul_b[0]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[10]_i_1 
       (.I0(s_q[10]),
        .I1(st[0]),
        .I2(in6[9]),
        .O(\mul_b[10]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[11]_i_1 
       (.I0(s_q[11]),
        .I1(st[0]),
        .I2(in6[10]),
        .O(\mul_b[11]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[12]_i_1 
       (.I0(s_q[12]),
        .I1(st[0]),
        .I2(in6[11]),
        .O(\mul_b[12]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[13]_i_1 
       (.I0(s_q[13]),
        .I1(st[0]),
        .I2(in6[12]),
        .O(\mul_b[13]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[14]_i_1 
       (.I0(s_q[14]),
        .I1(st[0]),
        .I2(in6[13]),
        .O(\mul_b[14]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[15]_i_1 
       (.I0(s_q[15]),
        .I1(st[0]),
        .I2(in6[14]),
        .O(\mul_b[15]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[16]_i_1 
       (.I0(s_q[16]),
        .I1(st[0]),
        .I2(in6[15]),
        .O(\mul_b[16]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[17]_i_1 
       (.I0(s_q[17]),
        .I1(st[0]),
        .I2(in6[16]),
        .O(\mul_b[17]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[18]_i_1 
       (.I0(s_q[18]),
        .I1(st[0]),
        .I2(in6[17]),
        .O(\mul_b[18]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[19]_i_1 
       (.I0(s_q[19]),
        .I1(st[0]),
        .I2(in6[18]),
        .O(\mul_b[19]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[1]_i_1 
       (.I0(s_q[1]),
        .I1(st[0]),
        .I2(in6[0]),
        .O(\mul_b[1]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[20]_i_1 
       (.I0(s_q[20]),
        .I1(st[0]),
        .I2(in6[19]),
        .O(\mul_b[20]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[21]_i_1 
       (.I0(s_q[21]),
        .I1(st[0]),
        .I2(in6[20]),
        .O(\mul_b[21]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[22]_i_1 
       (.I0(s_q[22]),
        .I1(st[0]),
        .I2(in6[21]),
        .O(\mul_b[22]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[23]_i_1 
       (.I0(s_q[23]),
        .I1(st[0]),
        .I2(in6[22]),
        .O(\mul_b[23]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000002FF0200)) 
    \mul_b[24]_i_1 
       (.I0(\wcnt_reg_n_0_[2] ),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(st[1]),
        .I4(st[0]),
        .I5(st[2]),
        .O(\mul_b[24]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[24]_i_2 
       (.I0(s_q[24]),
        .I1(st[0]),
        .I2(in6[23]),
        .O(\mul_b[24]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[2]_i_1 
       (.I0(s_q[2]),
        .I1(st[0]),
        .I2(in6[1]),
        .O(\mul_b[2]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[3]_i_1 
       (.I0(s_q[3]),
        .I1(st[0]),
        .I2(in6[2]),
        .O(\mul_b[3]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[4]_i_1 
       (.I0(s_q[4]),
        .I1(st[0]),
        .I2(in6[3]),
        .O(\mul_b[4]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[5]_i_1 
       (.I0(s_q[5]),
        .I1(st[0]),
        .I2(in6[4]),
        .O(\mul_b[5]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[6]_i_1 
       (.I0(s_q[6]),
        .I1(st[0]),
        .I2(in6[5]),
        .O(\mul_b[6]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[7]_i_1 
       (.I0(s_q[7]),
        .I1(st[0]),
        .I2(in6[6]),
        .O(\mul_b[7]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[8]_i_1 
       (.I0(s_q[8]),
        .I1(st[0]),
        .I2(in6[7]),
        .O(\mul_b[8]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[9]_i_1 
       (.I0(s_q[9]),
        .I1(st[0]),
        .I2(in6[8]),
        .O(\mul_b[9]_i_1_n_0 ));
  FDRE \mul_b_reg[0] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[0]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_1 [0]),
        .R(1'b0));
  FDRE \mul_b_reg[10] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[10]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_1 [10]),
        .R(1'b0));
  FDRE \mul_b_reg[11] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[11]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_1 [11]),
        .R(1'b0));
  FDRE \mul_b_reg[12] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[12]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_1 [12]),
        .R(1'b0));
  FDRE \mul_b_reg[13] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[13]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_1 [13]),
        .R(1'b0));
  FDRE \mul_b_reg[14] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[14]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_1 [14]),
        .R(1'b0));
  FDRE \mul_b_reg[15] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[15]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_1 [15]),
        .R(1'b0));
  FDRE \mul_b_reg[16] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[16]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_1 [16]),
        .R(1'b0));
  FDRE \mul_b_reg[17] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[17]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_1 [17]),
        .R(1'b0));
  FDRE \mul_b_reg[18] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[18]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_1 [18]),
        .R(1'b0));
  FDRE \mul_b_reg[19] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[19]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_1 [19]),
        .R(1'b0));
  FDRE \mul_b_reg[1] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[1]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_1 [1]),
        .R(1'b0));
  FDRE \mul_b_reg[20] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[20]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_1 [20]),
        .R(1'b0));
  FDRE \mul_b_reg[21] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[21]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_1 [21]),
        .R(1'b0));
  FDRE \mul_b_reg[22] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[22]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_1 [22]),
        .R(1'b0));
  FDRE \mul_b_reg[23] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[23]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_1 [23]),
        .R(1'b0));
  FDRE \mul_b_reg[24] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[24]_i_2_n_0 ),
        .Q(\mul_b_reg[24]_1 [24]),
        .R(1'b0));
  FDRE \mul_b_reg[2] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[2]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_1 [2]),
        .R(1'b0));
  FDRE \mul_b_reg[3] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[3]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_1 [3]),
        .R(1'b0));
  FDRE \mul_b_reg[4] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[4]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_1 [4]),
        .R(1'b0));
  FDRE \mul_b_reg[5] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[5]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_1 [5]),
        .R(1'b0));
  FDRE \mul_b_reg[6] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[6]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_1 [6]),
        .R(1'b0));
  FDRE \mul_b_reg[7] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[7]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_1 [7]),
        .R(1'b0));
  FDRE \mul_b_reg[8] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[8]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_1 [8]),
        .R(1'b0));
  FDRE \mul_b_reg[9] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[9]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_1 [9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h2)) 
    p_hi_reg_i_1
       (.I0(\mul_b_reg[24]_1 [24]),
        .I1(\rd_cnt_reg[0] [0]),
        .O(\mul_b_reg[24]_0 [7]));
  LUT2 #(
    .INIT(4'h2)) 
    p_hi_reg_i_2
       (.I0(\mul_b_reg[24]_1 [23]),
        .I1(\rd_cnt_reg[0] [0]),
        .O(\mul_b_reg[24]_0 [6]));
  LUT2 #(
    .INIT(4'h2)) 
    p_hi_reg_i_3
       (.I0(\mul_b_reg[24]_1 [22]),
        .I1(\rd_cnt_reg[0] [0]),
        .O(\mul_b_reg[24]_0 [5]));
  LUT2 #(
    .INIT(4'h2)) 
    p_hi_reg_i_4
       (.I0(\mul_b_reg[24]_1 [21]),
        .I1(\rd_cnt_reg[0] [0]),
        .O(\mul_b_reg[24]_0 [4]));
  LUT2 #(
    .INIT(4'h2)) 
    p_hi_reg_i_5
       (.I0(\mul_b_reg[24]_1 [20]),
        .I1(\rd_cnt_reg[0] [0]),
        .O(\mul_b_reg[24]_0 [3]));
  LUT2 #(
    .INIT(4'h2)) 
    p_hi_reg_i_6
       (.I0(\mul_b_reg[24]_1 [19]),
        .I1(\rd_cnt_reg[0] [0]),
        .O(\mul_b_reg[24]_0 [2]));
  LUT2 #(
    .INIT(4'h2)) 
    p_hi_reg_i_7
       (.I0(\mul_b_reg[24]_1 [18]),
        .I1(\rd_cnt_reg[0] [0]),
        .O(\mul_b_reg[24]_0 [1]));
  LUT2 #(
    .INIT(4'h2)) 
    p_hi_reg_i_8
       (.I0(\mul_b_reg[24]_1 [17]),
        .I1(\rd_cnt_reg[0] [0]),
        .O(\mul_b_reg[24]_0 [0]));
  LUT3 #(
    .INIT(8'h78)) 
    \rd_cnt[2]_i_1 
       (.I0(rd_is_last_i_4_0[1]),
        .I1(rd_is_last_i_4_0[0]),
        .I2(rd_is_last_i_4_0[2]),
        .O(D));
  LUT5 #(
    .INIT(32'hFFFF0008)) 
    \rd_cnt[7]_i_1 
       (.I0(st[2]),
        .I1(\rd_cnt_reg[0] [1]),
        .I2(st[0]),
        .I3(st[1]),
        .I4(\rd_cnt_reg[0] [4]),
        .O(iss_run));
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \rd_cnt[7]_i_3 
       (.I0(rd_is_last_i_4_0[3]),
        .I1(rd_is_last_i_4_0[1]),
        .I2(rd_is_last_i_4_0[0]),
        .I3(rd_is_last_i_4_0[2]),
        .I4(rd_is_last_i_4_0[4]),
        .O(\rd_cnt_reg[3] ));
  LUT6 #(
    .INIT(64'hEAEAEAFFEAEAEA00)) 
    rd_is_last_i_1
       (.I0(rd_is_last_i_2_n_0),
        .I1(rd_is_last_i_3_n_0),
        .I2(rd_is_last_i_4_n_0),
        .I3(E),
        .I4(iss_run),
        .I5(rd_is_last_reg_1),
        .O(rd_is_last_reg));
  LUT6 #(
    .INIT(64'h00A5A500690000A5)) 
    rd_is_last_i_10
       (.I0(rd_is_last_i_4_0[3]),
        .I1(rd_is_last_i_4_0[2]),
        .I2(Q[3]),
        .I3(rd_is_last_i_4_0[0]),
        .I4(rd_is_last_i_4_0[1]),
        .I5(Q[1]),
        .O(rd_is_last_i_10_n_0));
  LUT4 #(
    .INIT(16'h0200)) 
    rd_is_last_i_2
       (.I0(iss_run),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(rd_is_last_i_5_n_0),
        .O(rd_is_last_i_2_n_0));
  LUT4 #(
    .INIT(16'h0220)) 
    rd_is_last_i_3
       (.I0(rd_is_last_i_6_n_0),
        .I1(\rd_cnt_reg[0] [4]),
        .I2(rd_is_last_i_4_0[0]),
        .I3(Q[0]),
        .O(rd_is_last_i_3_n_0));
  LUT6 #(
    .INIT(64'h0090909090909090)) 
    rd_is_last_i_4
       (.I0(Q[2]),
        .I1(D),
        .I2(rd_is_last_i_7_n_0),
        .I3(\rd_cnt_reg[0] [1]),
        .I4(rd_is_last_i_8_n_0),
        .I5(st[2]),
        .O(rd_is_last_i_4_n_0));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    rd_is_last_i_5
       (.I0(Q[4]),
        .I1(Q[5]),
        .I2(Q[2]),
        .I3(Q[3]),
        .I4(Q[7]),
        .I5(Q[6]),
        .O(rd_is_last_i_5_n_0));
  LUT6 #(
    .INIT(64'h8610108600000000)) 
    rd_is_last_i_6
       (.I0(Q[4]),
        .I1(rd_is_last_i_9_n_0),
        .I2(rd_is_last_i_4_0[4]),
        .I3(Q[5]),
        .I4(rd_is_last_i_4_0[5]),
        .I5(rd_is_last_i_10_n_0),
        .O(rd_is_last_i_6_n_0));
  LUT6 #(
    .INIT(64'h9009909009600909)) 
    rd_is_last_i_7
       (.I0(rd_is_last_i_4_0[7]),
        .I1(Q[7]),
        .I2(rd_is_last_i_4_0[6]),
        .I3(\rd_cnt_reg[3] ),
        .I4(rd_is_last_i_4_0[5]),
        .I5(Q[6]),
        .O(rd_is_last_i_7_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    rd_is_last_i_8
       (.I0(st[0]),
        .I1(st[1]),
        .O(rd_is_last_i_8_n_0));
  LUT4 #(
    .INIT(16'h7FFF)) 
    rd_is_last_i_9
       (.I0(rd_is_last_i_4_0[2]),
        .I1(rd_is_last_i_4_0[0]),
        .I2(rd_is_last_i_4_0[1]),
        .I3(rd_is_last_i_4_0[3]),
        .O(rd_is_last_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 rm0_carry
       (.CI(1'b0),
        .CO({rm0_carry_n_0,NLW_rm0_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI(out[3:0]),
        .O(in8[3:0]),
        .S({rm0_carry_i_1_n_0,rm0_carry_i_2_n_0,rm0_carry_i_3_n_0,rm0_carry_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 rm0_carry__0
       (.CI(rm0_carry_n_0),
        .CO({rm0_carry__0_n_0,NLW_rm0_carry__0_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI(out[7:4]),
        .O(in8[7:4]),
        .S({rm0_carry__0_i_1_n_0,rm0_carry__0_i_2_n_0,rm0_carry__0_i_3_n_0,rm0_carry__0_i_4_n_0}));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__0_i_1
       (.I0(out[7]),
        .I1(P[7]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__0_i_1_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__0_i_2
       (.I0(out[6]),
        .I1(P[6]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__0_i_2_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__0_i_3
       (.I0(out[5]),
        .I1(P[5]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__0_i_3_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__0_i_4
       (.I0(out[4]),
        .I1(P[4]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__0_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 rm0_carry__1
       (.CI(rm0_carry__0_n_0),
        .CO({rm0_carry__1_n_0,NLW_rm0_carry__1_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI(out[11:8]),
        .O(in8[11:8]),
        .S({rm0_carry__1_i_1_n_0,rm0_carry__1_i_2_n_0,rm0_carry__1_i_3_n_0,rm0_carry__1_i_4_n_0}));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__1_i_1
       (.I0(out[11]),
        .I1(P[11]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__1_i_1_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__1_i_2
       (.I0(out[10]),
        .I1(P[10]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__1_i_2_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__1_i_3
       (.I0(out[9]),
        .I1(P[9]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__1_i_3_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__1_i_4
       (.I0(out[8]),
        .I1(P[8]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__1_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 rm0_carry__2
       (.CI(rm0_carry__1_n_0),
        .CO({rm0_carry__2_n_0,NLW_rm0_carry__2_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI(out[15:12]),
        .O(in8[15:12]),
        .S({rm0_carry__2_i_1_n_0,rm0_carry__2_i_2_n_0,rm0_carry__2_i_3_n_0,rm0_carry__2_i_4_n_0}));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__2_i_1
       (.I0(out[15]),
        .I1(P[15]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__2_i_1_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__2_i_2
       (.I0(out[14]),
        .I1(P[14]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__2_i_2_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__2_i_3
       (.I0(out[13]),
        .I1(P[13]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__2_i_3_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__2_i_4
       (.I0(out[12]),
        .I1(P[12]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__2_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 rm0_carry__3
       (.CI(rm0_carry__2_n_0),
        .CO({rm0_carry__3_n_0,NLW_rm0_carry__3_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI(out[19:16]),
        .O(in8[19:16]),
        .S({rm0_carry__3_i_1_n_0,rm0_carry__3_i_2_n_0,rm0_carry__3_i_3_n_0,rm0_carry__3_i_4_n_0}));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__3_i_1
       (.I0(out[19]),
        .I1(P[19]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__3_i_1_n_0));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    rm0_carry__3_i_1_psdsp
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(rm0_carry__3_i_1_psdsp_n),
        .Q(\P[19]_alias ),
        .R(\<const0>_alias ));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__3_i_2
       (.I0(out[18]),
        .I1(P[18]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__3_i_2_n_0));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    rm0_carry__3_i_2_psdsp
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(rm0_carry__3_i_2_psdsp_n),
        .Q(\P[18]_alias ),
        .R(\<const0>_alias ));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__3_i_3
       (.I0(out[17]),
        .I1(P[17]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__3_i_3_n_0));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    rm0_carry__3_i_3_psdsp
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(rm0_carry__3_i_3_psdsp_n),
        .Q(\P[17]_alias ),
        .R(\<const0>_alias ));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__3_i_4
       (.I0(out[16]),
        .I1(P[16]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__3_i_4_n_0));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    rm0_carry__3_i_4_psdsp
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(rm0_carry__3_i_4_psdsp_n),
        .Q(\P[16]_alias ),
        .R(\<const0>_alias ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 rm0_carry__4
       (.CI(rm0_carry__3_n_0),
        .CO(NLW_rm0_carry__4_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,out[22:20]}),
        .O(in8[23:20]),
        .S({rm0_carry__4_i_1_n_0,rm0_carry__4_i_2_n_0,rm0_carry__4_i_3_n_0,rm0_carry__4_i_4_n_0}));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__4_i_1
       (.I0(out[23]),
        .I1(P[23]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__4_i_1_n_0));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    rm0_carry__4_i_1_psdsp
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(rm0_carry__4_i_1_psdsp_n),
        .Q(\P[23]_alias ),
        .R(\<const0>_alias ));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__4_i_2
       (.I0(out[22]),
        .I1(P[22]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__4_i_2_n_0));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    rm0_carry__4_i_2_psdsp
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(rm0_carry__4_i_2_psdsp_n),
        .Q(\P[22]_alias ),
        .R(\<const0>_alias ));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__4_i_3
       (.I0(out[21]),
        .I1(P[21]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__4_i_3_n_0));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    rm0_carry__4_i_3_psdsp
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(rm0_carry__4_i_3_psdsp_n),
        .Q(\P[21]_alias ),
        .R(\<const0>_alias ));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__4_i_4
       (.I0(out[20]),
        .I1(P[20]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__4_i_4_n_0));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    rm0_carry__4_i_4_psdsp
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(rm0_carry__4_i_4_psdsp_n),
        .Q(\P[20]_alias ),
        .R(\<const0>_alias ));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry_i_1
       (.I0(out[3]),
        .I1(P[3]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry_i_1_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry_i_2
       (.I0(out[2]),
        .I1(P[2]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry_i_2_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry_i_3
       (.I0(out[1]),
        .I1(P[1]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry_i_3_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry_i_4
       (.I0(out[0]),
        .I1(P[0]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry_i_4_n_0));
  LUT6 #(
    .INIT(64'hEFEFEAEAEFEAEFEA)) 
    \rm[0]_i_1 
       (.I0(\rm[0]_i_2_n_0 ),
        .I1(in8[0]),
        .I2(st[1]),
        .I3(\rm[0]_i_3_n_0 ),
        .I4(\rm[0]_i_4_n_0 ),
        .I5(\g_seed_lut.sh_r [2]),
        .O(\rm[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000044500000FFFF)) 
    \rm[0]_i_2 
       (.I0(\rm[9]_i_5_n_0 ),
        .I1(\g_seed_lut.seed_hi_r [7]),
        .I2(\g_seed_lut.seed_hi_r [3]),
        .I3(\g_seed_lut.sh_r [2]),
        .I4(st[1]),
        .I5(\g_seed_lut.sh_r [3]),
        .O(\rm[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h3E0E3202)) 
    \rm[0]_i_3 
       (.I0(\g_seed_lut.seed_hi_r [0]),
        .I1(\g_seed_lut.sh_r [0]),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.seed_hi_r [2]),
        .I4(\g_seed_lut.seed_hi_r [1]),
        .O(\rm[0]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h3E0E3202)) 
    \rm[0]_i_4 
       (.I0(\g_seed_lut.seed_hi_r [4]),
        .I1(\g_seed_lut.sh_r [0]),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.seed_hi_r [6]),
        .I4(\g_seed_lut.seed_hi_r [5]),
        .O(\rm[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFEA)) 
    \rm[10]_i_1 
       (.I0(\rm[10]_i_2_n_0 ),
        .I1(st[1]),
        .I2(in8[10]),
        .I3(\rm[10]_i_3_n_0 ),
        .I4(\rm[10]_i_4_n_0 ),
        .I5(\rm[10]_i_5_n_0 ),
        .O(\rm[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF8888F8888888)) 
    \rm[10]_i_2 
       (.I0(\rm[14]_i_7_n_0 ),
        .I1(\rm[18]_i_4_n_0 ),
        .I2(\rm[14]_i_5_n_0 ),
        .I3(\g_seed_lut.seed_hi_r [10]),
        .I4(\rm[14]_i_2_n_0 ),
        .I5(\rm[14]_i_8_n_0 ),
        .O(\rm[10]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0C800080)) 
    \rm[10]_i_3 
       (.I0(\g_seed_lut.seed_hi_r [4]),
        .I1(\rm[23]_i_3_n_0 ),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\g_seed_lut.seed_hi_r [3]),
        .O(\rm[10]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \rm[10]_i_4 
       (.I0(\rm[22]_i_2_n_0 ),
        .I1(\g_seed_lut.seed_hi_r [2]),
        .I2(\rm[20]_i_2_n_0 ),
        .I3(\g_seed_lut.seed_hi_r [5]),
        .I4(\g_seed_lut.seed_hi_r [6]),
        .I5(\rm[19]_i_3_n_0 ),
        .O(\rm[10]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF8888F8888888)) 
    \rm[10]_i_5 
       (.I0(\rm[10]_i_6_n_0 ),
        .I1(\g_seed_lut.seed_hi_r [13]),
        .I2(\rm[14]_i_5_n_0 ),
        .I3(\g_seed_lut.seed_hi_r [14]),
        .I4(\rm[10]_i_7_n_0 ),
        .I5(\rm[22]_i_3_n_0 ),
        .O(\rm[10]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'h04000000)) 
    \rm[10]_i_6 
       (.I0(\g_seed_lut.sh_r [2]),
        .I1(\g_seed_lut.sh_r [3]),
        .I2(st[1]),
        .I3(\g_seed_lut.sh_r [1]),
        .I4(\g_seed_lut.sh_r [0]),
        .O(\rm[10]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'h40)) 
    \rm[10]_i_7 
       (.I0(st[1]),
        .I1(\g_seed_lut.sh_r [3]),
        .I2(\g_seed_lut.sh_r [2]),
        .O(\rm[10]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    \rm[11]_i_1 
       (.I0(\rm[11]_i_2_n_0 ),
        .I1(st[1]),
        .I2(in8[11]),
        .I3(\g_seed_lut.seed_hi_r [15]),
        .I4(\rm[11]_i_3_n_0 ),
        .I5(\rm[11]_i_4_n_0 ),
        .O(\rm[11]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFF8F8F8)) 
    \rm[11]_i_2 
       (.I0(\rm[14]_i_9_n_0 ),
        .I1(\g_seed_lut.seed_hi_r [10]),
        .I2(\rm[11]_i_5_n_0 ),
        .I3(\rm[20]_i_2_n_0 ),
        .I4(\g_seed_lut.seed_hi_r [6]),
        .I5(\rm[11]_i_6_n_0 ),
        .O(\rm[11]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00000008)) 
    \rm[11]_i_3 
       (.I0(\g_seed_lut.sh_r [2]),
        .I1(\g_seed_lut.sh_r [3]),
        .I2(st[1]),
        .I3(\g_seed_lut.sh_r [1]),
        .I4(\g_seed_lut.sh_r [0]),
        .O(\rm[11]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFC00CC00CC00EE00)) 
    \rm[11]_i_4 
       (.I0(\g_seed_lut.seed_hi_r [11]),
        .I1(\rm[19]_i_4_n_0 ),
        .I2(\g_seed_lut.seed_hi_r [14]),
        .I3(\rm[14]_i_2_n_0 ),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\g_seed_lut.sh_r [0]),
        .O(\rm[11]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000AA00CC00F000)) 
    \rm[11]_i_5 
       (.I0(\g_seed_lut.seed_hi_r [8]),
        .I1(\g_seed_lut.seed_hi_r [9]),
        .I2(\g_seed_lut.seed_hi_r [7]),
        .I3(\rm[18]_i_4_n_0 ),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\g_seed_lut.sh_r [0]),
        .O(\rm[11]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h00AACCF000000000)) 
    \rm[11]_i_6 
       (.I0(\g_seed_lut.seed_hi_r [4]),
        .I1(\g_seed_lut.seed_hi_r [5]),
        .I2(\g_seed_lut.seed_hi_r [3]),
        .I3(\g_seed_lut.sh_r [1]),
        .I4(\g_seed_lut.sh_r [0]),
        .I5(\rm[23]_i_3_n_0 ),
        .O(\rm[11]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFEA)) 
    \rm[12]_i_1 
       (.I0(\rm[12]_i_2_n_0 ),
        .I1(in8[12]),
        .I2(st[1]),
        .I3(\rm[12]_i_3_n_0 ),
        .I4(\rm[12]_i_4_n_0 ),
        .O(\rm[12]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFC00CC00CC00EE00)) 
    \rm[12]_i_2 
       (.I0(\g_seed_lut.seed_hi_r [12]),
        .I1(\rm[16]_i_4_n_0 ),
        .I2(\g_seed_lut.seed_hi_r [15]),
        .I3(\rm[14]_i_2_n_0 ),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\g_seed_lut.sh_r [0]),
        .O(\rm[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFC00CC00CC00EE00)) 
    \rm[12]_i_3 
       (.I0(\g_seed_lut.seed_hi_r [4]),
        .I1(\rm[12]_i_5_n_0 ),
        .I2(\g_seed_lut.seed_hi_r [7]),
        .I3(\rm[23]_i_3_n_0 ),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\g_seed_lut.sh_r [0]),
        .O(\rm[12]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFC00CC00CC00EE00)) 
    \rm[12]_i_4 
       (.I0(\g_seed_lut.seed_hi_r [8]),
        .I1(\rm[12]_i_6_n_0 ),
        .I2(\g_seed_lut.seed_hi_r [11]),
        .I3(\rm[18]_i_4_n_0 ),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\g_seed_lut.sh_r [0]),
        .O(\rm[12]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h0AC0)) 
    \rm[12]_i_5 
       (.I0(\g_seed_lut.seed_hi_r [5]),
        .I1(\g_seed_lut.seed_hi_r [6]),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.sh_r [0]),
        .O(\rm[12]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h0AC0)) 
    \rm[12]_i_6 
       (.I0(\g_seed_lut.seed_hi_r [9]),
        .I1(\g_seed_lut.seed_hi_r [10]),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.sh_r [0]),
        .O(\rm[12]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFEA)) 
    \rm[13]_i_1 
       (.I0(\rm[13]_i_2_n_0 ),
        .I1(\g_seed_lut.seed_hi_r [8]),
        .I2(\rm[20]_i_2_n_0 ),
        .I3(\rm[13]_i_3_n_0 ),
        .I4(\rm[13]_i_4_n_0 ),
        .O(\rm[13]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00AACCF000000000)) 
    \rm[13]_i_2 
       (.I0(\g_seed_lut.seed_hi_r [6]),
        .I1(\g_seed_lut.seed_hi_r [7]),
        .I2(\g_seed_lut.seed_hi_r [5]),
        .I3(\g_seed_lut.sh_r [1]),
        .I4(\g_seed_lut.sh_r [0]),
        .I5(\rm[23]_i_3_n_0 ),
        .O(\rm[13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFC00CC00CC00EE00)) 
    \rm[13]_i_3 
       (.I0(\g_seed_lut.seed_hi_r [9]),
        .I1(\rm[13]_i_5_n_0 ),
        .I2(\g_seed_lut.seed_hi_r [12]),
        .I3(\rm[18]_i_4_n_0 ),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\g_seed_lut.sh_r [0]),
        .O(\rm[13]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFCC80CC80CC80)) 
    \rm[13]_i_4 
       (.I0(\rm[14]_i_5_n_0 ),
        .I1(\rm[14]_i_2_n_0 ),
        .I2(\g_seed_lut.seed_hi_r [13]),
        .I3(\rm[21]_i_2_n_0 ),
        .I4(st[1]),
        .I5(in8[13]),
        .O(\rm[13]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h0AC0)) 
    \rm[13]_i_5 
       (.I0(\g_seed_lut.seed_hi_r [10]),
        .I1(\g_seed_lut.seed_hi_r [11]),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.sh_r [0]),
        .O(\rm[13]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    \rm[14]_i_1 
       (.I0(\rm[22]_i_3_n_0 ),
        .I1(\rm[14]_i_2_n_0 ),
        .I2(in8[14]),
        .I3(st[1]),
        .I4(\rm[14]_i_3_n_0 ),
        .I5(\rm[14]_i_4_n_0 ),
        .O(\rm[14]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h04)) 
    \rm[14]_i_2 
       (.I0(st[1]),
        .I1(\g_seed_lut.sh_r [3]),
        .I2(\g_seed_lut.sh_r [2]),
        .O(\rm[14]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA000FF00A0008800)) 
    \rm[14]_i_3 
       (.I0(\rm[14]_i_5_n_0 ),
        .I1(\g_seed_lut.seed_hi_r [6]),
        .I2(\g_seed_lut.seed_hi_r [10]),
        .I3(\rm[14]_i_6_n_0 ),
        .I4(\g_seed_lut.sh_r [2]),
        .I5(\rm[14]_i_7_n_0 ),
        .O(\rm[14]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \rm[14]_i_4 
       (.I0(\rm[14]_i_8_n_0 ),
        .I1(\rm[18]_i_4_n_0 ),
        .I2(\rm[14]_i_9_n_0 ),
        .I3(\g_seed_lut.seed_hi_r [13]),
        .I4(\g_seed_lut.seed_hi_r [14]),
        .I5(\rm[15]_i_2_n_0 ),
        .O(\rm[14]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \rm[14]_i_5 
       (.I0(\g_seed_lut.sh_r [0]),
        .I1(\g_seed_lut.sh_r [1]),
        .O(\rm[14]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \rm[14]_i_6 
       (.I0(\g_seed_lut.sh_r [3]),
        .I1(st[1]),
        .O(\rm[14]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hCAF0CA00)) 
    \rm[14]_i_7 
       (.I0(\g_seed_lut.seed_hi_r [7]),
        .I1(\g_seed_lut.seed_hi_r [9]),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\g_seed_lut.seed_hi_r [8]),
        .O(\rm[14]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h0AC0)) 
    \rm[14]_i_8 
       (.I0(\g_seed_lut.seed_hi_r [11]),
        .I1(\g_seed_lut.seed_hi_r [12]),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.sh_r [0]),
        .O(\rm[14]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'h02000000)) 
    \rm[14]_i_9 
       (.I0(\g_seed_lut.sh_r [2]),
        .I1(\g_seed_lut.sh_r [3]),
        .I2(st[1]),
        .I3(\g_seed_lut.sh_r [1]),
        .I4(\g_seed_lut.sh_r [0]),
        .O(\rm[14]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    \rm[15]_i_1 
       (.I0(\rm[15]_i_2_n_0 ),
        .I1(\g_seed_lut.seed_hi_r [15]),
        .I2(in8[15]),
        .I3(st[1]),
        .I4(\rm[15]_i_3_n_0 ),
        .I5(\rm[15]_i_4_n_0 ),
        .O(\rm[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000004)) 
    \rm[15]_i_2 
       (.I0(\g_seed_lut.sh_r [2]),
        .I1(\g_seed_lut.sh_r [3]),
        .I2(st[1]),
        .I3(\g_seed_lut.sh_r [1]),
        .I4(\g_seed_lut.sh_r [0]),
        .O(\rm[15]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFC00CC00CC00EE00)) 
    \rm[15]_i_3 
       (.I0(\g_seed_lut.seed_hi_r [7]),
        .I1(\rm[15]_i_5_n_0 ),
        .I2(\g_seed_lut.seed_hi_r [10]),
        .I3(\rm[23]_i_3_n_0 ),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\g_seed_lut.sh_r [0]),
        .O(\rm[15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFC00CC00CC00EE00)) 
    \rm[15]_i_4 
       (.I0(\g_seed_lut.seed_hi_r [11]),
        .I1(\rm[19]_i_4_n_0 ),
        .I2(\g_seed_lut.seed_hi_r [14]),
        .I3(\rm[18]_i_4_n_0 ),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\g_seed_lut.sh_r [0]),
        .O(\rm[15]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h0AC0)) 
    \rm[15]_i_5 
       (.I0(\g_seed_lut.seed_hi_r [8]),
        .I1(\g_seed_lut.seed_hi_r [9]),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.sh_r [0]),
        .O(\rm[15]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFEAFFEAFFEA)) 
    \rm[16]_i_1 
       (.I0(\rm[16]_i_2_n_0 ),
        .I1(\g_seed_lut.seed_hi_r [11]),
        .I2(\rm[20]_i_2_n_0 ),
        .I3(\rm[16]_i_3_n_0 ),
        .I4(st[1]),
        .I5(in8[16]),
        .O(\rm[16]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00AACCF000000000)) 
    \rm[16]_i_2 
       (.I0(\g_seed_lut.seed_hi_r [9]),
        .I1(\g_seed_lut.seed_hi_r [10]),
        .I2(\g_seed_lut.seed_hi_r [8]),
        .I3(\g_seed_lut.sh_r [1]),
        .I4(\g_seed_lut.sh_r [0]),
        .I5(\rm[23]_i_3_n_0 ),
        .O(\rm[16]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFC00CC00CC00EE00)) 
    \rm[16]_i_3 
       (.I0(\g_seed_lut.seed_hi_r [12]),
        .I1(\rm[16]_i_4_n_0 ),
        .I2(\g_seed_lut.seed_hi_r [15]),
        .I3(\rm[18]_i_4_n_0 ),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\g_seed_lut.sh_r [0]),
        .O(\rm[16]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h0AC0)) 
    \rm[16]_i_4 
       (.I0(\g_seed_lut.seed_hi_r [13]),
        .I1(\g_seed_lut.seed_hi_r [14]),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.sh_r [0]),
        .O(\rm[16]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFF8F8F8)) 
    \rm[17]_i_1 
       (.I0(in8[17]),
        .I1(st[1]),
        .I2(\rm[17]_i_2_n_0 ),
        .I3(\rm[20]_i_2_n_0 ),
        .I4(\g_seed_lut.seed_hi_r [12]),
        .I5(\rm[17]_i_3_n_0 ),
        .O(\rm[17]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000AA00CC00F000)) 
    \rm[17]_i_2 
       (.I0(\g_seed_lut.seed_hi_r [14]),
        .I1(\g_seed_lut.seed_hi_r [15]),
        .I2(\g_seed_lut.seed_hi_r [13]),
        .I3(\rm[18]_i_4_n_0 ),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\g_seed_lut.sh_r [0]),
        .O(\rm[17]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00AACCF000000000)) 
    \rm[17]_i_3 
       (.I0(\g_seed_lut.seed_hi_r [10]),
        .I1(\g_seed_lut.seed_hi_r [11]),
        .I2(\g_seed_lut.seed_hi_r [9]),
        .I3(\g_seed_lut.sh_r [1]),
        .I4(\g_seed_lut.sh_r [0]),
        .I5(\rm[23]_i_3_n_0 ),
        .O(\rm[17]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFF8F8F8)) 
    \rm[18]_i_1 
       (.I0(in8[18]),
        .I1(st[1]),
        .I2(\rm[18]_i_2_n_0 ),
        .I3(\rm[20]_i_2_n_0 ),
        .I4(\g_seed_lut.seed_hi_r [13]),
        .I5(\rm[18]_i_3_n_0 ),
        .O(\rm[18]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00A000C0)) 
    \rm[18]_i_2 
       (.I0(\g_seed_lut.seed_hi_r [15]),
        .I1(\g_seed_lut.seed_hi_r [14]),
        .I2(\rm[18]_i_4_n_0 ),
        .I3(\g_seed_lut.sh_r [1]),
        .I4(\g_seed_lut.sh_r [0]),
        .O(\rm[18]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00AACCF000000000)) 
    \rm[18]_i_3 
       (.I0(\g_seed_lut.seed_hi_r [11]),
        .I1(\g_seed_lut.seed_hi_r [12]),
        .I2(\g_seed_lut.seed_hi_r [10]),
        .I3(\g_seed_lut.sh_r [1]),
        .I4(\g_seed_lut.sh_r [0]),
        .I5(\rm[23]_i_3_n_0 ),
        .O(\rm[18]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h10)) 
    \rm[18]_i_4 
       (.I0(st[1]),
        .I1(\g_seed_lut.sh_r [3]),
        .I2(\g_seed_lut.sh_r [2]),
        .O(\rm[18]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    \rm[19]_i_1 
       (.I0(\rm[19]_i_2_n_0 ),
        .I1(\rm[19]_i_3_n_0 ),
        .I2(\g_seed_lut.seed_hi_r [15]),
        .I3(st[1]),
        .I4(in8[19]),
        .O(\rm[19]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFC00CC00CC00EE00)) 
    \rm[19]_i_2 
       (.I0(\g_seed_lut.seed_hi_r [11]),
        .I1(\rm[19]_i_4_n_0 ),
        .I2(\g_seed_lut.seed_hi_r [14]),
        .I3(\rm[23]_i_3_n_0 ),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\g_seed_lut.sh_r [0]),
        .O(\rm[19]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00000002)) 
    \rm[19]_i_3 
       (.I0(\g_seed_lut.sh_r [2]),
        .I1(\g_seed_lut.sh_r [3]),
        .I2(st[1]),
        .I3(\g_seed_lut.sh_r [1]),
        .I4(\g_seed_lut.sh_r [0]),
        .O(\rm[19]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h0AC0)) 
    \rm[19]_i_4 
       (.I0(\g_seed_lut.seed_hi_r [12]),
        .I1(\g_seed_lut.seed_hi_r [13]),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.sh_r [0]),
        .O(\rm[19]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFEA)) 
    \rm[1]_i_1 
       (.I0(\rm[1]_i_2_n_0 ),
        .I1(st[1]),
        .I2(in8[1]),
        .I3(\rm[1]_i_3_n_0 ),
        .I4(\rm[1]_i_4_n_0 ),
        .O(\rm[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000F004F000F0045)) 
    \rm[1]_i_2 
       (.I0(\g_seed_lut.sh_r [2]),
        .I1(\g_seed_lut.seed_hi_r [4]),
        .I2(\g_seed_lut.sh_r [3]),
        .I3(st[1]),
        .I4(\rm[9]_i_5_n_0 ),
        .I5(\g_seed_lut.seed_hi_r [0]),
        .O(\rm[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0003000200000002)) 
    \rm[1]_i_3 
       (.I0(\g_seed_lut.seed_hi_r [1]),
        .I1(\g_seed_lut.sh_r [0]),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(st[1]),
        .I4(\g_seed_lut.sh_r [2]),
        .I5(\g_seed_lut.seed_hi_r [5]),
        .O(\rm[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h88F0FF0088F00000)) 
    \rm[1]_i_4 
       (.I0(\rm[10]_i_7_n_0 ),
        .I1(\g_seed_lut.seed_hi_r [8]),
        .I2(\rm[2]_i_5_n_0 ),
        .I3(\g_seed_lut.sh_r [1]),
        .I4(\g_seed_lut.sh_r [0]),
        .I5(\rm[2]_i_4_n_0 ),
        .O(\rm[1]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFF888)) 
    \rm[20]_i_1 
       (.I0(st[1]),
        .I1(in8[20]),
        .I2(\rm[20]_i_2_n_0 ),
        .I3(\g_seed_lut.seed_hi_r [15]),
        .I4(\rm[20]_i_3_n_0 ),
        .O(\rm[20]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h01000000)) 
    \rm[20]_i_2 
       (.I0(\g_seed_lut.sh_r [2]),
        .I1(\g_seed_lut.sh_r [3]),
        .I2(st[1]),
        .I3(\g_seed_lut.sh_r [1]),
        .I4(\g_seed_lut.sh_r [0]),
        .O(\rm[20]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00AACCF000000000)) 
    \rm[20]_i_3 
       (.I0(\g_seed_lut.seed_hi_r [13]),
        .I1(\g_seed_lut.seed_hi_r [14]),
        .I2(\g_seed_lut.seed_hi_r [12]),
        .I3(\g_seed_lut.sh_r [1]),
        .I4(\g_seed_lut.sh_r [0]),
        .I5(\rm[23]_i_3_n_0 ),
        .O(\rm[20]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \rm[21]_i_1 
       (.I0(\rm[22]_i_2_n_0 ),
        .I1(\g_seed_lut.seed_hi_r [13]),
        .I2(\rm[21]_i_2_n_0 ),
        .I3(\rm[23]_i_3_n_0 ),
        .I4(st[1]),
        .I5(in8[21]),
        .O(\rm[21]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0AC0)) 
    \rm[21]_i_2 
       (.I0(\g_seed_lut.seed_hi_r [14]),
        .I1(\g_seed_lut.seed_hi_r [15]),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.sh_r [0]),
        .O(\rm[21]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \rm[22]_i_1 
       (.I0(\rm[22]_i_2_n_0 ),
        .I1(\g_seed_lut.seed_hi_r [14]),
        .I2(\rm[22]_i_3_n_0 ),
        .I3(\rm[23]_i_3_n_0 ),
        .I4(st[1]),
        .I5(in8[22]),
        .O(\rm[22]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000001)) 
    \rm[22]_i_2 
       (.I0(\g_seed_lut.sh_r [1]),
        .I1(\g_seed_lut.sh_r [0]),
        .I2(\g_seed_lut.sh_r [2]),
        .I3(\g_seed_lut.sh_r [3]),
        .I4(st[1]),
        .O(\rm[22]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h40)) 
    \rm[22]_i_3 
       (.I0(\g_seed_lut.sh_r [1]),
        .I1(\g_seed_lut.sh_r [0]),
        .I2(\g_seed_lut.seed_hi_r [15]),
        .O(\rm[22]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \rm[23]_i_1 
       (.I0(st[0]),
        .I1(st[2]),
        .O(\rm[23]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h888888F888888888)) 
    \rm[23]_i_2 
       (.I0(st[1]),
        .I1(in8[23]),
        .I2(\g_seed_lut.seed_hi_r [15]),
        .I3(\g_seed_lut.sh_r [1]),
        .I4(\g_seed_lut.sh_r [0]),
        .I5(\rm[23]_i_3_n_0 ),
        .O(\rm[23]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h01)) 
    \rm[23]_i_3 
       (.I0(st[1]),
        .I1(\g_seed_lut.sh_r [3]),
        .I2(\g_seed_lut.sh_r [2]),
        .O(\rm[23]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFEAFFEAFFEA)) 
    \rm[2]_i_1 
       (.I0(\rm[2]_i_2_n_0 ),
        .I1(in8[2]),
        .I2(st[1]),
        .I3(\rm[2]_i_3_n_0 ),
        .I4(\rm[2]_i_4_n_0 ),
        .I5(\rm[5]_i_6_n_0 ),
        .O(\rm[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \rm[2]_i_2 
       (.I0(\rm[6]_i_6_n_0 ),
        .I1(\rm[14]_i_6_n_0 ),
        .I2(\rm[6]_i_7_n_0 ),
        .I3(\rm[10]_i_7_n_0 ),
        .I4(\rm[14]_i_5_n_0 ),
        .I5(\rm[2]_i_5_n_0 ),
        .O(\rm[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFAAAAAAAEAEAAAAA)) 
    \rm[2]_i_3 
       (.I0(\rm[23]_i_3_n_0 ),
        .I1(\g_seed_lut.seed_hi_r [4]),
        .I2(\rm[4]_i_4_n_0 ),
        .I3(\g_seed_lut.seed_hi_r [5]),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\g_seed_lut.sh_r [0]),
        .O(\rm[2]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h00AC)) 
    \rm[2]_i_4 
       (.I0(\g_seed_lut.seed_hi_r [7]),
        .I1(\g_seed_lut.seed_hi_r [3]),
        .I2(\g_seed_lut.sh_r [2]),
        .I3(st[1]),
        .O(\rm[2]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h00AC)) 
    \rm[2]_i_5 
       (.I0(\g_seed_lut.seed_hi_r [6]),
        .I1(\g_seed_lut.seed_hi_r [2]),
        .I2(\g_seed_lut.sh_r [2]),
        .I3(st[1]),
        .O(\rm[2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFEFEFEFFEEEEEEEF)) 
    \rm[3]_i_1 
       (.I0(\rm[3]_i_2_n_0 ),
        .I1(\rm[3]_i_3_n_0 ),
        .I2(st[1]),
        .I3(\g_seed_lut.sh_r [3]),
        .I4(\g_seed_lut.sh_r [2]),
        .I5(in8[3]),
        .O(\rm[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFA00CA00FA00C)) 
    \rm[3]_i_2 
       (.I0(\rm[5]_i_7_n_0 ),
        .I1(\rm[2]_i_4_n_0 ),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\rm[14]_i_6_n_0 ),
        .I5(\rm[3]_i_4_n_0 ),
        .O(\rm[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF8C888C888C88)) 
    \rm[3]_i_3 
       (.I0(\rm[15]_i_5_n_0 ),
        .I1(\rm[10]_i_7_n_0 ),
        .I2(\rm[9]_i_5_n_0 ),
        .I3(\g_seed_lut.seed_hi_r [10]),
        .I4(\rm[4]_i_4_n_0 ),
        .I5(\rm[7]_i_7_n_0 ),
        .O(\rm[3]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h4F44)) 
    \rm[3]_i_4 
       (.I0(\g_seed_lut.sh_r [0]),
        .I1(\g_seed_lut.seed_hi_r [1]),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.seed_hi_r [0]),
        .O(\rm[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFEFEFEFFEEEEEEEF)) 
    \rm[4]_i_1 
       (.I0(\rm[4]_i_2_n_0 ),
        .I1(\rm[4]_i_3_n_0 ),
        .I2(st[1]),
        .I3(\g_seed_lut.sh_r [3]),
        .I4(\g_seed_lut.sh_r [2]),
        .I5(in8[4]),
        .O(\rm[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF88F888F888F8)) 
    \rm[4]_i_2 
       (.I0(\rm[0]_i_3_n_0 ),
        .I1(\rm[14]_i_6_n_0 ),
        .I2(\rm[7]_i_5_n_0 ),
        .I3(\rm[9]_i_5_n_0 ),
        .I4(\g_seed_lut.seed_hi_r [8]),
        .I5(\rm[11]_i_3_n_0 ),
        .O(\rm[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF8C888C888C88)) 
    \rm[4]_i_3 
       (.I0(\rm[12]_i_6_n_0 ),
        .I1(\rm[10]_i_7_n_0 ),
        .I2(\rm[9]_i_5_n_0 ),
        .I3(\g_seed_lut.seed_hi_r [11]),
        .I4(\rm[4]_i_4_n_0 ),
        .I5(\rm[0]_i_4_n_0 ),
        .O(\rm[4]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \rm[4]_i_4 
       (.I0(\g_seed_lut.sh_r [2]),
        .I1(st[1]),
        .O(\rm[4]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFEFFFEFFFE)) 
    \rm[5]_i_1 
       (.I0(\rm[5]_i_2_n_0 ),
        .I1(\rm[5]_i_3_n_0 ),
        .I2(\rm[5]_i_4_n_0 ),
        .I3(\rm[5]_i_5_n_0 ),
        .I4(\rm[5]_i_6_n_0 ),
        .I5(\rm[5]_i_7_n_0 ),
        .O(\rm[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \rm[5]_i_2 
       (.I0(\rm[7]_i_5_n_0 ),
        .I1(\rm[5]_i_8_n_0 ),
        .I2(\rm[10]_i_6_n_0 ),
        .I3(\g_seed_lut.seed_hi_r [8]),
        .I4(\g_seed_lut.seed_hi_r [9]),
        .I5(\rm[11]_i_3_n_0 ),
        .O(\rm[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF8C888C888C88)) 
    \rm[5]_i_3 
       (.I0(\rm[13]_i_5_n_0 ),
        .I1(\rm[10]_i_7_n_0 ),
        .I2(\rm[9]_i_5_n_0 ),
        .I3(\g_seed_lut.seed_hi_r [12]),
        .I4(st[1]),
        .I5(in8[5]),
        .O(\rm[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h004000F000400040)) 
    \rm[5]_i_4 
       (.I0(\g_seed_lut.sh_r [2]),
        .I1(\g_seed_lut.seed_hi_r [5]),
        .I2(\rm[14]_i_5_n_0 ),
        .I3(st[1]),
        .I4(\g_seed_lut.sh_r [3]),
        .I5(\g_seed_lut.seed_hi_r [1]),
        .O(\rm[5]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h8C0C0C0C800C0C0C)) 
    \rm[5]_i_5 
       (.I0(\g_seed_lut.seed_hi_r [4]),
        .I1(\rm[14]_i_6_n_0 ),
        .I2(\g_seed_lut.sh_r [2]),
        .I3(\g_seed_lut.sh_r [1]),
        .I4(\g_seed_lut.sh_r [0]),
        .I5(\g_seed_lut.seed_hi_r [0]),
        .O(\rm[5]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \rm[5]_i_6 
       (.I0(\g_seed_lut.sh_r [0]),
        .I1(\g_seed_lut.sh_r [1]),
        .O(\rm[5]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h000022F2)) 
    \rm[5]_i_7 
       (.I0(\g_seed_lut.seed_hi_r [2]),
        .I1(\g_seed_lut.sh_r [3]),
        .I2(\g_seed_lut.seed_hi_r [6]),
        .I3(\g_seed_lut.sh_r [2]),
        .I4(st[1]),
        .O(\rm[5]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \rm[5]_i_8 
       (.I0(\g_seed_lut.sh_r [1]),
        .I1(\g_seed_lut.sh_r [0]),
        .O(\rm[5]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFEA)) 
    \rm[6]_i_1 
       (.I0(\rm[6]_i_2_n_0 ),
        .I1(st[1]),
        .I2(in8[6]),
        .I3(\rm[6]_i_3_n_0 ),
        .I4(\rm[6]_i_4_n_0 ),
        .O(\rm[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hF8FF8888F8888888)) 
    \rm[6]_i_2 
       (.I0(\g_seed_lut.seed_hi_r [13]),
        .I1(\rm[7]_i_6_n_0 ),
        .I2(\rm[6]_i_5_n_0 ),
        .I3(\g_seed_lut.sh_r [2]),
        .I4(\rm[14]_i_6_n_0 ),
        .I5(\rm[6]_i_6_n_0 ),
        .O(\rm[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8800FFF0880000F0)) 
    \rm[6]_i_3 
       (.I0(\rm[18]_i_4_n_0 ),
        .I1(\g_seed_lut.seed_hi_r [5]),
        .I2(\rm[5]_i_7_n_0 ),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\rm[7]_i_5_n_0 ),
        .O(\rm[6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF8888F8888888)) 
    \rm[6]_i_4 
       (.I0(\rm[6]_i_7_n_0 ),
        .I1(\rm[14]_i_2_n_0 ),
        .I2(\rm[14]_i_5_n_0 ),
        .I3(\g_seed_lut.seed_hi_r [10]),
        .I4(\rm[10]_i_7_n_0 ),
        .I5(\rm[14]_i_8_n_0 ),
        .O(\rm[6]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h40)) 
    \rm[6]_i_5 
       (.I0(\g_seed_lut.sh_r [0]),
        .I1(\g_seed_lut.sh_r [1]),
        .I2(\g_seed_lut.seed_hi_r [4]),
        .O(\rm[6]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'hE2FF)) 
    \rm[6]_i_6 
       (.I0(\g_seed_lut.seed_hi_r [0]),
        .I1(\g_seed_lut.sh_r [0]),
        .I2(\g_seed_lut.seed_hi_r [1]),
        .I3(\g_seed_lut.sh_r [1]),
        .O(\rm[6]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'hE020)) 
    \rm[6]_i_7 
       (.I0(\g_seed_lut.seed_hi_r [8]),
        .I1(\g_seed_lut.sh_r [0]),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.seed_hi_r [9]),
        .O(\rm[6]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFEEE)) 
    \rm[7]_i_1 
       (.I0(\rm[7]_i_2_n_0 ),
        .I1(\rm[7]_i_3_n_0 ),
        .I2(st[1]),
        .I3(in8[7]),
        .I4(\rm[22]_i_2_n_0 ),
        .I5(\rm[7]_i_4_n_0 ),
        .O(\rm[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \rm[7]_i_2 
       (.I0(\rm[14]_i_9_n_0 ),
        .I1(\g_seed_lut.seed_hi_r [6]),
        .I2(\rm[7]_i_5_n_0 ),
        .I3(\rm[14]_i_5_n_0 ),
        .I4(\rm[14]_i_2_n_0 ),
        .I5(\rm[15]_i_5_n_0 ),
        .O(\rm[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF8888F8888888)) 
    \rm[7]_i_3 
       (.I0(\rm[10]_i_6_n_0 ),
        .I1(\g_seed_lut.seed_hi_r [10]),
        .I2(\rm[14]_i_5_n_0 ),
        .I3(\g_seed_lut.seed_hi_r [11]),
        .I4(\rm[10]_i_7_n_0 ),
        .I5(\rm[19]_i_4_n_0 ),
        .O(\rm[7]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFF888)) 
    \rm[7]_i_4 
       (.I0(\g_seed_lut.seed_hi_r [14]),
        .I1(\rm[7]_i_6_n_0 ),
        .I2(\rm[7]_i_7_n_0 ),
        .I3(\rm[18]_i_4_n_0 ),
        .I4(\rm[7]_i_8_n_0 ),
        .O(\rm[7]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h000022F2)) 
    \rm[7]_i_5 
       (.I0(\g_seed_lut.seed_hi_r [3]),
        .I1(\g_seed_lut.sh_r [3]),
        .I2(\g_seed_lut.seed_hi_r [7]),
        .I3(\g_seed_lut.sh_r [2]),
        .I4(st[1]),
        .O(\rm[7]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'h08000000)) 
    \rm[7]_i_6 
       (.I0(\g_seed_lut.sh_r [2]),
        .I1(\g_seed_lut.sh_r [3]),
        .I2(st[1]),
        .I3(\g_seed_lut.sh_r [1]),
        .I4(\g_seed_lut.sh_r [0]),
        .O(\rm[7]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h0AC0)) 
    \rm[7]_i_7 
       (.I0(\g_seed_lut.seed_hi_r [4]),
        .I1(\g_seed_lut.seed_hi_r [5]),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.sh_r [0]),
        .O(\rm[7]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hF000CC00AA00EE00)) 
    \rm[7]_i_8 
       (.I0(\g_seed_lut.seed_hi_r [1]),
        .I1(\g_seed_lut.seed_hi_r [0]),
        .I2(\g_seed_lut.seed_hi_r [2]),
        .I3(\rm[23]_i_3_n_0 ),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\g_seed_lut.sh_r [0]),
        .O(\rm[7]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFF8)) 
    \rm[8]_i_1 
       (.I0(in8[8]),
        .I1(st[1]),
        .I2(\rm[8]_i_2_n_0 ),
        .I3(\rm[8]_i_3_n_0 ),
        .I4(\rm[8]_i_4_n_0 ),
        .I5(\rm[8]_i_5_n_0 ),
        .O(\rm[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFC00CC00CC00EE00)) 
    \rm[8]_i_2 
       (.I0(\g_seed_lut.seed_hi_r [4]),
        .I1(\rm[12]_i_5_n_0 ),
        .I2(\g_seed_lut.seed_hi_r [7]),
        .I3(\rm[18]_i_4_n_0 ),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\g_seed_lut.sh_r [0]),
        .O(\rm[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFC00CC00CC00EE00)) 
    \rm[8]_i_3 
       (.I0(\g_seed_lut.seed_hi_r [0]),
        .I1(\rm[8]_i_6_n_0 ),
        .I2(\g_seed_lut.seed_hi_r [3]),
        .I3(\rm[23]_i_3_n_0 ),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\g_seed_lut.sh_r [0]),
        .O(\rm[8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFC00CC00CC00EE00)) 
    \rm[8]_i_4 
       (.I0(\g_seed_lut.seed_hi_r [8]),
        .I1(\rm[12]_i_6_n_0 ),
        .I2(\g_seed_lut.seed_hi_r [11]),
        .I3(\rm[14]_i_2_n_0 ),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\g_seed_lut.sh_r [0]),
        .O(\rm[8]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFC00CC00CC00EE00)) 
    \rm[8]_i_5 
       (.I0(\g_seed_lut.seed_hi_r [12]),
        .I1(\rm[16]_i_4_n_0 ),
        .I2(\g_seed_lut.seed_hi_r [15]),
        .I3(\rm[10]_i_7_n_0 ),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\g_seed_lut.sh_r [0]),
        .O(\rm[8]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h0AC0)) 
    \rm[8]_i_6 
       (.I0(\g_seed_lut.seed_hi_r [1]),
        .I1(\g_seed_lut.seed_hi_r [2]),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.sh_r [0]),
        .O(\rm[8]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFEA)) 
    \rm[9]_i_1 
       (.I0(\rm[9]_i_2_n_0 ),
        .I1(\g_seed_lut.seed_hi_r [9]),
        .I2(\rm[15]_i_2_n_0 ),
        .I3(\rm[9]_i_3_n_0 ),
        .I4(\rm[9]_i_4_n_0 ),
        .O(\rm[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8888C0C0CC000000)) 
    \rm[9]_i_2 
       (.I0(\g_seed_lut.seed_hi_r [8]),
        .I1(\rm[18]_i_4_n_0 ),
        .I2(\g_seed_lut.seed_hi_r [6]),
        .I3(\g_seed_lut.seed_hi_r [7]),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\g_seed_lut.sh_r [0]),
        .O(\rm[9]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF8C888C888C88)) 
    \rm[9]_i_3 
       (.I0(\rm[13]_i_5_n_0 ),
        .I1(\rm[14]_i_2_n_0 ),
        .I2(\rm[9]_i_5_n_0 ),
        .I3(\g_seed_lut.seed_hi_r [12]),
        .I4(\g_seed_lut.seed_hi_r [13]),
        .I5(\rm[11]_i_3_n_0 ),
        .O(\rm[9]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFEAFFEAFFEA)) 
    \rm[9]_i_4 
       (.I0(\rm[9]_i_6_n_0 ),
        .I1(in8[9]),
        .I2(st[1]),
        .I3(\rm[9]_i_7_n_0 ),
        .I4(\rm[21]_i_2_n_0 ),
        .I5(\rm[10]_i_7_n_0 ),
        .O(\rm[9]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \rm[9]_i_5 
       (.I0(\g_seed_lut.sh_r [0]),
        .I1(\g_seed_lut.sh_r [1]),
        .O(\rm[9]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \rm[9]_i_6 
       (.I0(\rm[22]_i_2_n_0 ),
        .I1(\g_seed_lut.seed_hi_r [1]),
        .I2(\rm[20]_i_2_n_0 ),
        .I3(\g_seed_lut.seed_hi_r [4]),
        .I4(\g_seed_lut.seed_hi_r [5]),
        .I5(\rm[19]_i_3_n_0 ),
        .O(\rm[9]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h0C800080)) 
    \rm[9]_i_7 
       (.I0(\g_seed_lut.seed_hi_r [3]),
        .I1(\rm[23]_i_3_n_0 ),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\g_seed_lut.seed_hi_r [2]),
        .O(\rm[9]_i_7_n_0 ));
  (* KEEP = "yes" *) 
  FDRE \rm_reg[0] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(\rm[0]_i_1_n_0 ),
        .Q(out[0]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \rm_reg[10] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(\rm[10]_i_1_n_0 ),
        .Q(out[10]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \rm_reg[11] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(\rm[11]_i_1_n_0 ),
        .Q(out[11]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \rm_reg[12] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(\rm[12]_i_1_n_0 ),
        .Q(out[12]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \rm_reg[13] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(\rm[13]_i_1_n_0 ),
        .Q(out[13]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \rm_reg[14] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(\rm[14]_i_1_n_0 ),
        .Q(out[14]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \rm_reg[15] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(\rm[15]_i_1_n_0 ),
        .Q(out[15]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \rm_reg[16] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(\rm[16]_i_1_n_0 ),
        .Q(out[16]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \rm_reg[17] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(\rm[17]_i_1_n_0 ),
        .Q(out[17]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \rm_reg[18] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(\rm[18]_i_1_n_0 ),
        .Q(out[18]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \rm_reg[19] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(\rm[19]_i_1_n_0 ),
        .Q(out[19]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \rm_reg[1] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(\rm[1]_i_1_n_0 ),
        .Q(out[1]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \rm_reg[20] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(\rm[20]_i_1_n_0 ),
        .Q(out[20]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \rm_reg[21] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(\rm[21]_i_1_n_0 ),
        .Q(out[21]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \rm_reg[22] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(\rm[22]_i_1_n_0 ),
        .Q(out[22]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \rm_reg[23] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(\rm[23]_i_2_n_0 ),
        .Q(out[23]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \rm_reg[2] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(\rm[2]_i_1_n_0 ),
        .Q(out[2]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \rm_reg[3] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(\rm[3]_i_1_n_0 ),
        .Q(out[3]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \rm_reg[4] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(\rm[4]_i_1_n_0 ),
        .Q(out[4]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \rm_reg[5] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(\rm[5]_i_1_n_0 ),
        .Q(out[5]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \rm_reg[6] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(\rm[6]_i_1_n_0 ),
        .Q(out[6]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \rm_reg[7] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(\rm[7]_i_1_n_0 ),
        .Q(out[7]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \rm_reg[8] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(\rm[8]_i_1_n_0 ),
        .Q(out[8]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \rm_reg[9] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(\rm[9]_i_1_n_0 ),
        .Q(out[9]),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h0004)) 
    \s_q[16]_i_1 
       (.I0(st[2]),
        .I1(\rd_cnt_reg[0] [2]),
        .I2(st[1]),
        .I3(st[0]),
        .O(\s_q[16]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \s_q[16]_i_2 
       (.I0(sel0__0[0]),
        .I1(guard),
        .O(acc_p));
  LUT6 #(
    .INIT(64'h0000000000000002)) 
    \s_q[16]_i_3 
       (.I0(\s_q[16]_i_4_n_0 ),
        .I1(\s_q[16]_i_5_n_0 ),
        .I2(sel0__0[0]),
        .I3(sel0__0[1]),
        .I4(sel0__0[2]),
        .I5(sel0__0[3]),
        .O(guard));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \s_q[16]_i_4 
       (.I0(sel0),
        .I1(sel0__0[6]),
        .I2(sel0__0[4]),
        .O(\s_q[16]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \s_q[16]_i_5 
       (.I0(sel0__0[5]),
        .I1(sel0__0[7]),
        .O(\s_q[16]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'h00000200)) 
    \s_q[24]_i_1 
       (.I0(guard),
        .I1(st[0]),
        .I2(st[1]),
        .I3(\rd_cnt_reg[0] [2]),
        .I4(st[2]),
        .O(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[0] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(\s_q_reg[0]_0 ),
        .Q(s_q[0]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[10] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(data8[0]),
        .Q(s_q[10]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[11] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(data8[1]),
        .Q(s_q[11]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[12] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(data8[2]),
        .Q(s_q[12]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[13] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(data8[3]),
        .Q(s_q[13]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[14] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(data8[4]),
        .Q(s_q[14]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[15] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(data8[5]),
        .Q(s_q[15]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[16] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(acc_p),
        .Q(s_q[16]),
        .R(1'b0));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[17] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(sel0__0[1]),
        .Q(s_q[17]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[18] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(sel0__0[2]),
        .Q(s_q[18]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[19] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(sel0__0[3]),
        .Q(s_q[19]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[1] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(\s_q_reg[1]_0 ),
        .Q(s_q[1]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[20] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(sel0__0[4]),
        .Q(s_q[20]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[21] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(sel0__0[5]),
        .Q(s_q[21]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[22] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(sel0__0[6]),
        .Q(s_q[22]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[23] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(sel0__0[7]),
        .Q(s_q[23]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[24] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(sel0),
        .Q(s_q[24]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[2] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(\s_q_reg[2]_0 ),
        .Q(s_q[2]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[3] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(\s_q_reg[3]_0 ),
        .Q(s_q[3]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[4] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(\s_q_reg[4]_0 ),
        .Q(s_q[4]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[5] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(\s_q_reg[5]_0 ),
        .Q(s_q[5]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[6] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(\s_q_reg[6]_0 ),
        .Q(s_q[6]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[7] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(\s_q_reg[7]_0 ),
        .Q(s_q[7]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[8] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(\s_q_reg[8]_0 ),
        .Q(s_q[8]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[9] 
       (.C(clk),
        .CE(\s_q[16]_i_1_n_0 ),
        .D(\s_q_reg[9]_0 ),
        .Q(s_q[9]),
        .R(\s_q[24]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA450045AA)) 
    \wcnt[0]_i_1 
       (.I0(\wcnt_reg_n_0_[0] ),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(st[1]),
        .I4(st[0]),
        .I5(st[2]),
        .O(\wcnt[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAAAA606A)) 
    \wcnt[1]_i_1 
       (.I0(\wcnt_reg_n_0_[1] ),
        .I1(\wcnt_reg_n_0_[0] ),
        .I2(st[1]),
        .I3(st[0]),
        .I4(st[2]),
        .O(\wcnt[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA680068AA)) 
    \wcnt[2]_i_1 
       (.I0(\wcnt_reg_n_0_[2] ),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(st[1]),
        .I4(st[0]),
        .I5(st[2]),
        .O(\wcnt[2]_i_1_n_0 ));
  FDRE \wcnt_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\wcnt[0]_i_1_n_0 ),
        .Q(\wcnt_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \wcnt_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\wcnt[1]_i_1_n_0 ),
        .Q(\wcnt_reg_n_0_[1] ),
        .R(1'b0));
  FDRE \wcnt_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\wcnt[2]_i_1_n_0 ),
        .Q(\wcnt_reg_n_0_[2] ),
        .R(1'b0));
endmodule

module softmax_requant
   (vld_o_reg_0,
    wr_data,
    sat_reg_0,
    start_0,
    last_o_reg_0,
    SS,
    clk,
    E,
    ml,
    Q,
    sat_cnt,
    start,
    err_sat,
    D);
  output [0:0]vld_o_reg_0;
  output [8:0]wr_data;
  output sat_reg_0;
  output start_0;
  input last_o_reg_0;
  input [0:0]SS;
  input clk;
  input [0:0]E;
  input [0:0]ml;
  input [6:0]Q;
  input [15:0]sat_cnt;
  input start;
  input err_sat;
  input [7:0]D;

  wire [7:0]D;
  wire [0:0]E;
  wire [6:0]Q;
  wire [0:0]SS;
  wire clk;
  wire err_sat;
  wire err_sat_i_2_n_0;
  wire last_o0;
  wire last_o_reg_0;
  wire [0:0]ml;
  wire rq_sat;
  wire [15:0]sat_cnt;
  wire \sat_cnt[15]_i_3_n_0 ;
  wire \sat_cnt[15]_i_4_n_0 ;
  wire \sat_cnt[15]_i_5_n_0 ;
  wire sat_reg_0;
  wire start;
  wire start_0;
  wire [0:0]vld_o_reg_0;
  wire [8:0]wr_data;

  LUT5 #(
    .INIT(32'hF777F040)) 
    err_sat_i_1
       (.I0(start),
        .I1(Q[0]),
        .I2(rq_sat),
        .I3(err_sat_i_2_n_0),
        .I4(err_sat),
        .O(start_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    err_sat_i_2
       (.I0(Q[5]),
        .I1(Q[6]),
        .I2(Q[3]),
        .I3(Q[4]),
        .I4(Q[2]),
        .I5(Q[1]),
        .O(err_sat_i_2_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    last_o_i_1
       (.I0(ml),
        .I1(E),
        .O(last_o0));
  FDRE last_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(last_o0),
        .Q(wr_data[8]),
        .R(last_o_reg_0));
  FDSE \q_reg[0] 
       (.C(clk),
        .CE(E),
        .D(D[0]),
        .Q(wr_data[0]),
        .S(SS));
  FDSE \q_reg[1] 
       (.C(clk),
        .CE(E),
        .D(D[1]),
        .Q(wr_data[1]),
        .S(SS));
  FDSE \q_reg[2] 
       (.C(clk),
        .CE(E),
        .D(D[2]),
        .Q(wr_data[2]),
        .S(SS));
  FDSE \q_reg[3] 
       (.C(clk),
        .CE(E),
        .D(D[3]),
        .Q(wr_data[3]),
        .S(SS));
  FDSE \q_reg[4] 
       (.C(clk),
        .CE(E),
        .D(D[4]),
        .Q(wr_data[4]),
        .S(SS));
  FDSE \q_reg[5] 
       (.C(clk),
        .CE(E),
        .D(D[5]),
        .Q(wr_data[5]),
        .S(SS));
  FDSE \q_reg[6] 
       (.C(clk),
        .CE(E),
        .D(D[6]),
        .Q(wr_data[6]),
        .S(SS));
  FDSE \q_reg[7] 
       (.C(clk),
        .CE(E),
        .D(D[7]),
        .Q(wr_data[7]),
        .S(SS));
  LUT5 #(
    .INIT(32'hFFFFFFAE)) 
    \sat_cnt[15]_i_1 
       (.I0(\sat_cnt[15]_i_3_n_0 ),
        .I1(rq_sat),
        .I2(sat_cnt[0]),
        .I3(\sat_cnt[15]_i_4_n_0 ),
        .I4(\sat_cnt[15]_i_5_n_0 ),
        .O(sat_reg_0));
  LUT6 #(
    .INIT(64'h7F00FF00FF00FF00)) 
    \sat_cnt[15]_i_3 
       (.I0(sat_cnt[1]),
        .I1(sat_cnt[4]),
        .I2(sat_cnt[5]),
        .I3(rq_sat),
        .I4(sat_cnt[3]),
        .I5(sat_cnt[2]),
        .O(\sat_cnt[15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h7F00FF00FF00FF00)) 
    \sat_cnt[15]_i_4 
       (.I0(sat_cnt[11]),
        .I1(sat_cnt[14]),
        .I2(sat_cnt[15]),
        .I3(rq_sat),
        .I4(sat_cnt[13]),
        .I5(sat_cnt[12]),
        .O(\sat_cnt[15]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h7F00FF00FF00FF00)) 
    \sat_cnt[15]_i_5 
       (.I0(sat_cnt[6]),
        .I1(sat_cnt[9]),
        .I2(sat_cnt[10]),
        .I3(rq_sat),
        .I4(sat_cnt[8]),
        .I5(sat_cnt[7]),
        .O(\sat_cnt[15]_i_5_n_0 ));
  FDRE sat_reg
       (.C(clk),
        .CE(1'b1),
        .D(SS),
        .Q(rq_sat),
        .R(last_o_reg_0));
  FDRE vld_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(E),
        .Q(vld_o_reg_0),
        .R(last_o_reg_0));
endmodule

(* ECO_CHECKSUM = "527063a2" *) (* EN_ANY_ON = "1'b0" *) (* EN_DIRECT_LUT = "0" *) 
(* EN_DLUT = "1'b1" *) (* EN_EXP_UNIT = "1'b1" *) (* EN_IEXP = "1'b0" *) 
(* EN_MASK = "0" *) (* EN_ONLINE = "0" *) (* EN_ON_B2 = "1'b0" *) 
(* EN_ON_NAT = "1'b0" *) (* EN_PLA = "1'b0" *) (* EN_TOP1 = "0" *) 
(* FIFO_AW = "5" *) (* FIX_H = "-1" *) (* FIX_H_V = "2'b01" *) 
(* FIX_MODE = "2" *) (* FIX_MODE_V = "2" *) (* IB_DW = "8" *) 
(* IN_BUF_STYLE = "distributed" *) (* LM = "4" *) (* S_EXP = "3'b011" *) 
(* S_IDLE = "3'b000" *) (* S_LOAD = "3'b001" *) (* S_MAX = "3'b010" *) 
(* S_OUT = "3'b110" *) (* S_RECIP = "3'b101" *) (* S_SUM = "3'b100" *) 
(* USE_SEED_LUT = "1" *) 
(* NotValidForBitStream *)
module softmax_top
   (clk,
    rst_n,
    cfg_N,
    cfg_mode,
    cfg_h,
    cfg_iters,
    start,
    busy,
    done,
    err_sat,
    err_tlast,
    sat_cnt,
    s_axis_tdata,
    s_axis_tvalid,
    s_axis_tready,
    s_axis_tlast,
    s_axis_tuser,
    m_axis_tdata,
    m_axis_tvalid,
    m_axis_tready,
    m_axis_tlast);
  input clk;
  input rst_n;
  input [9:0]cfg_N;
  input [1:0]cfg_mode;
  input [2:0]cfg_h;
  input [2:0]cfg_iters;
  input start;
  output busy;
  output done;
  output err_sat;
  output err_tlast;
  output [15:0]sat_cnt;
  input [7:0]s_axis_tdata;
  input s_axis_tvalid;
  output s_axis_tready;
  input s_axis_tlast;
  input s_axis_tuser;
  output [7:0]m_axis_tdata;
  output m_axis_tvalid;
  input m_axis_tready;
  output m_axis_tlast;

  wire \<const0>_alias ;
  wire \<const1>_alias ;
  wire \FSM_onehot_state_reg_n_0_[4] ;
  wire \P[16]_alias ;
  wire \P[17]_alias ;
  wire \P[18]_alias ;
  wire \P[19]_alias ;
  wire \P[20]_alias ;
  wire \P[21]_alias ;
  wire \P[22]_alias ;
  wire \P[23]_alias ;
  wire [0:0]acc;
  wire \acc_reg_n_0_[0] ;
  wire \acc_reg_n_0_[1] ;
  wire \acc_reg_n_0_[2] ;
  wire \acc_reg_n_0_[3] ;
  wire \acc_reg_n_0_[4] ;
  wire \acc_reg_n_0_[5] ;
  wire \acc_reg_n_0_[6] ;
  wire \acc_reg_n_0_[7] ;
  wire \acc_reg_n_0_[8] ;
  wire \acc_reg_n_0_[9] ;
  wire busy;
  wire [9:0]cfg_N;
  wire [2:0]cfg_iters;
  wire clk;
  wire \credit[0]_i_1_n_0 ;
  wire [5:5]credit_reg;
  wire \credit_reg_n_0_[0] ;
  wire \credit_reg_n_0_[1] ;
  wire \credit_reg_n_0_[2] ;
  wire \credit_reg_n_0_[3] ;
  wire \credit_reg_n_0_[4] ;
  wire [5:0]data8;
  wire done;
  wire err_sat;
  wire err_tlast;
  wire err_tlast_i_1_n_0;
  wire [0:0]\g_dlut.u_dlut/d1 ;
  wire [6:5]\g_dlut.u_dlut/d9 ;
  wire [7:7]\g_dlut.u_dlut/d9__0 ;
  wire \g_dlut.u_dlut/zero1 ;
  wire \g_exp.u_exp_n_27 ;
  wire \g_exp.u_exp_n_28 ;
  wire \g_exp.u_exp_n_29 ;
  wire \g_exp.u_exp_n_30 ;
  wire \g_exp.u_exp_n_31 ;
  wire \g_exp.u_exp_n_32 ;
  wire \g_exp.u_exp_n_33 ;
  wire \g_exp.u_exp_n_34 ;
  wire \g_exp.u_exp_n_35 ;
  wire \g_exp.u_exp_n_36 ;
  wire \g_exp.u_exp_n_37 ;
  wire \g_exp.u_exp_n_38 ;
  wire \g_exp.u_exp_n_39 ;
  wire \g_exp.u_exp_n_4 ;
  wire \g_exp.u_exp_n_40 ;
  wire \g_exp.u_exp_n_41 ;
  wire \g_exp.u_exp_n_42 ;
  wire \g_exp.u_exp_n_43 ;
  wire \g_exp.u_exp_n_44 ;
  wire \g_exp.u_exp_n_45 ;
  wire \g_exp.u_exp_n_46 ;
  wire \g_exp.u_exp_n_47 ;
  wire \g_exp.u_exp_n_48 ;
  wire \g_exp.u_exp_n_49 ;
  wire \g_exp.u_exp_n_5 ;
  wire \g_exp.u_exp_n_50 ;
  wire \g_exp.u_exp_n_51 ;
  wire \g_exp.u_exp_n_7 ;
  wire [24:1]in6;
  wire in_valid;
  wire iss_run;
  wire iss_run0;
  wire iss_run_reg_n_0;
  wire issue;
  wire [2:0]iters_q;
  wire l1;
  wire [7:0]m_axis_tdata;
  wire m_axis_tlast;
  wire m_axis_tready;
  wire m_axis_tvalid;
  wire [6:0]max_q;
  wire [3:3]ml;
  wire \ml_reg[1]_srl2___mv_reg_r_0_n_0 ;
  wire \ml_reg[2]_mv_reg_r_1_n_0 ;
  wire ml_reg_gate_n_0;
  wire [16:0]mul_b;
  wire [3:3]mv;
  wire mv0;
  wire \mv_reg[1]_srl2___mv_reg_r_0_n_0 ;
  wire \mv_reg[2]_mv_reg_r_1_n_0 ;
  wire mv_reg_gate_n_0;
  wire mv_reg_r_0_n_0;
  wire mv_reg_r_1_n_0;
  wire mv_reg_r_n_0;
  wire [0:0]n_last;
  wire [7:0]n_last_c;
  wire [7:0]n_last_cfg;
  wire \n_last_cfg[1]_i_1_n_0 ;
  wire \n_last_cfg[2]_i_1_n_0 ;
  wire \n_last_cfg[3]_i_1_n_0 ;
  wire \n_last_cfg[4]_i_1_n_0 ;
  wire \n_last_cfg[4]_i_2_n_0 ;
  wire \n_last_cfg[5]_i_1_n_0 ;
  wire \n_last_cfg[5]_i_2_n_0 ;
  wire \n_last_cfg[6]_i_1_n_0 ;
  wire \n_last_cfg[6]_i_2_n_0 ;
  wire \n_last_cfg[6]_i_3_n_0 ;
  wire \n_last_cfg[7]_i_3_n_0 ;
  wire \n_last_reg_n_0_[0] ;
  wire \n_last_reg_n_0_[1] ;
  wire \n_last_reg_n_0_[2] ;
  wire \n_last_reg_n_0_[3] ;
  wire \n_last_reg_n_0_[4] ;
  wire \n_last_reg_n_0_[5] ;
  wire \n_last_reg_n_0_[6] ;
  wire \n_last_reg_n_0_[7] ;
  wire [7:0]p_0_in;
  wire p_0_in13_in;
  wire p_0_in2_in;
  wire p_0_in3_in;
  wire [0:0]p_2_out;
  wire [16:16]p_lo_d;
  wire [7:0]raddr;
  wire [7:1]rd_cnt0__0;
  wire \rd_cnt[0]_i_1_n_0 ;
  wire \rd_cnt[3]_i_1_n_0 ;
  wire \rd_cnt[4]_i_1_n_0 ;
  wire \rd_cnt[5]_i_1_n_0 ;
  wire rd_is_last_reg_n_0;
  wire [7:0]rdata;
  wire recip_start;
  wire [23:0]rm;
  wire rm0_carry__3_i_1_psdsp_n_alias;
  wire rm0_carry__3_i_2_psdsp_n_alias;
  wire rm0_carry__3_i_3_psdsp_n_alias;
  wire rm0_carry__3_i_4_psdsp_n_alias;
  wire rm0_carry__4_i_1_psdsp_n_alias;
  wire rm0_carry__4_i_2_psdsp_n_alias;
  wire rm0_carry__4_i_3_psdsp_n_alias;
  wire rm0_carry__4_i_4_psdsp_n_alias;
  wire rst_n;
  wire [7:0]s_axis_tdata;
  wire s_axis_tlast;
  wire s_axis_tvalid;
  (* MAX_FANOUT = "1" *) (* RTL_KEEP = "true" *) (* RTL_MAX_FANOUT = "found" *) wire s_tready_r;
  wire s_tready_r_i_1_n_0;
  wire s_tready_r_i_2_n_0;
  (* MAX_FANOUT = "1" *) (* RTL_KEEP = "true" *) (* RTL_MAX_FANOUT = "found" *) wire s_tready_r_reg_rep__0_n_0;
  (* MAX_FANOUT = "1" *) (* RTL_KEEP = "true" *) (* RTL_MAX_FANOUT = "found" *) wire s_tready_r_reg_rep__1_n_0;
  (* MAX_FANOUT = "1" *) (* RTL_KEEP = "true" *) (* RTL_MAX_FANOUT = "found" *) wire s_tready_r_reg_rep_n_0;
  wire sat0;
  wire [15:0]sat_cnt;
  wire \sat_cnt[3]_i_2_n_0 ;
  wire \sat_cnt_reg[11]_i_1_n_0 ;
  wire \sat_cnt_reg[11]_i_1_n_4 ;
  wire \sat_cnt_reg[11]_i_1_n_5 ;
  wire \sat_cnt_reg[11]_i_1_n_6 ;
  wire \sat_cnt_reg[11]_i_1_n_7 ;
  wire \sat_cnt_reg[15]_i_2_n_4 ;
  wire \sat_cnt_reg[15]_i_2_n_5 ;
  wire \sat_cnt_reg[15]_i_2_n_6 ;
  wire \sat_cnt_reg[15]_i_2_n_7 ;
  wire \sat_cnt_reg[3]_i_1_n_0 ;
  wire \sat_cnt_reg[3]_i_1_n_4 ;
  wire \sat_cnt_reg[3]_i_1_n_5 ;
  wire \sat_cnt_reg[3]_i_1_n_6 ;
  wire \sat_cnt_reg[3]_i_1_n_7 ;
  wire \sat_cnt_reg[7]_i_1_n_0 ;
  wire \sat_cnt_reg[7]_i_1_n_4 ;
  wire \sat_cnt_reg[7]_i_1_n_5 ;
  wire \sat_cnt_reg[7]_i_1_n_6 ;
  wire \sat_cnt_reg[7]_i_1_n_7 ;
  wire [8:8]sel0;
  wire [7:0]sel0__0;
  wire st_out;
  wire start;
  wire u_fifo_n_1;
  wire u_fifo_n_12;
  wire u_fifo_n_13;
  wire u_fifo_n_14;
  wire u_fifo_n_15;
  wire u_fifo_n_16;
  wire u_fifo_n_17;
  wire u_fifo_n_18;
  wire u_fifo_n_19;
  wire u_fifo_n_2;
  wire u_fifo_n_20;
  wire u_max_n_10;
  wire u_max_n_11;
  wire u_max_n_12;
  wire u_max_n_13;
  wire u_max_n_14;
  wire u_max_n_15;
  wire u_max_n_16;
  wire u_max_n_8;
  wire u_max_n_9;
  wire u_mul_n_1;
  wire u_mul_n_17;
  wire u_mul_n_18;
  wire u_mul_n_19;
  wire u_mul_n_2;
  wire u_mul_n_20;
  wire u_mul_n_21;
  wire u_mul_n_22;
  wire u_mul_n_23;
  wire u_mul_n_24;
  wire u_mul_n_3;
  wire u_mul_n_4;
  wire u_mul_n_5;
  wire u_mul_n_6;
  wire u_mul_n_7;
  wire u_mul_n_8;
  wire u_recip_n_25;
  wire u_recip_n_26;
  wire u_recip_n_27;
  wire u_recip_n_28;
  wire u_recip_n_29;
  wire u_recip_n_30;
  wire u_recip_n_31;
  wire u_recip_n_32;
  wire u_recip_n_33;
  wire u_recip_n_34;
  wire u_recip_n_35;
  wire u_recip_n_36;
  wire u_recip_n_37;
  wire u_recip_n_38;
  wire u_recip_n_39;
  wire u_recip_n_40;
  wire u_recip_n_41;
  wire u_recip_n_42;
  wire u_recip_n_43;
  wire u_recip_n_44;
  wire u_recip_n_45;
  wire u_recip_n_46;
  wire u_recip_n_47;
  wire u_recip_n_48;
  wire u_recip_n_49;
  wire u_recip_n_50;
  wire u_recip_n_51;
  wire u_recip_n_52;
  wire u_recip_n_53;
  wire u_recip_n_54;
  wire u_recip_n_55;
  wire u_recip_n_56;
  wire u_recip_n_57;
  wire u_recip_n_58;
  wire u_recip_n_59;
  wire u_recip_n_60;
  wire u_recip_n_61;
  wire u_requant_n_10;
  wire u_requant_n_11;
  wire v1;
  wire vld_o;
  wire [7:0]waddr;
  wire [0:0]wr_cnt;
  wire [7:1]wr_cnt0;
  wire \wr_cnt[0]_i_1_n_0 ;
  wire \wr_cnt[2]_i_1_n_0 ;
  wire \wr_cnt[3]_i_1_n_0 ;
  wire \wr_cnt[4]_i_1_n_0 ;
  wire \wr_cnt[5]_i_1_n_0 ;
  wire \wr_cnt[7]_i_4_n_0 ;
  wire [8:0]wr_data;
  wire wr_first;
  wire wr_first_i_1_n_0;
  wire wr_is_last;
  wire wr_is_last_i_10_n_0;
  wire wr_is_last_i_11_n_0;
  wire wr_is_last_i_12_n_0;
  wire wr_is_last_i_1_n_0;
  wire wr_is_last_i_2_n_0;
  wire wr_is_last_i_3_n_0;
  wire wr_is_last_i_4_n_0;
  wire wr_is_last_i_5_n_0;
  wire wr_is_last_i_6_n_0;
  wire wr_is_last_i_7_n_0;
  wire wr_is_last_i_8_n_0;
  wire wr_is_last_i_9_n_0;
  wire [2:0]\NLW_sat_cnt_reg[11]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_sat_cnt_reg[15]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_sat_cnt_reg[3]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_sat_cnt_reg[7]_i_1_CO_UNCONNECTED ;

  assign s_axis_tready = s_tready_r;
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_EXP:0010000,S_SUM:0001000,S_RECIP:0000100,S_OUT:0000010," *) 
  FDSE #(
    .INIT(1'b1)) 
    \FSM_onehot_state_reg[0] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_5 ),
        .D(st_out),
        .Q(p_0_in3_in),
        .S(u_fifo_n_1));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_EXP:0010000,S_SUM:0001000,S_RECIP:0000100,S_OUT:0000010," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[1] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_5 ),
        .D(p_0_in2_in),
        .Q(st_out),
        .R(u_fifo_n_1));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_EXP:0010000,S_SUM:0001000,S_RECIP:0000100,S_OUT:0000010," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[2] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_5 ),
        .D(recip_start),
        .Q(p_0_in2_in),
        .R(u_fifo_n_1));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_EXP:0010000,S_SUM:0001000,S_RECIP:0000100,S_OUT:0000010," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[3] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_5 ),
        .D(\FSM_onehot_state_reg_n_0_[4] ),
        .Q(recip_start),
        .R(u_fifo_n_1));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_EXP:0010000,S_SUM:0001000,S_RECIP:0000100,S_OUT:0000010," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[4] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_5 ),
        .D(acc),
        .Q(\FSM_onehot_state_reg_n_0_[4] ),
        .R(u_fifo_n_1));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_EXP:0010000,S_SUM:0001000,S_RECIP:0000100,S_OUT:0000010," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[5] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_5 ),
        .D(p_0_in13_in),
        .Q(acc),
        .R(u_fifo_n_1));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_EXP:0010000,S_SUM:0001000,S_RECIP:0000100,S_OUT:0000010," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[6] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_5 ),
        .D(p_0_in3_in),
        .Q(p_0_in13_in),
        .R(u_fifo_n_1));
  FDRE \acc_reg[0] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\g_exp.u_exp_n_30 ),
        .Q(\acc_reg_n_0_[0] ),
        .R(acc));
  FDRE \acc_reg[10] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\g_exp.u_exp_n_36 ),
        .Q(data8[0]),
        .R(acc));
  FDRE \acc_reg[11] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\g_exp.u_exp_n_35 ),
        .Q(data8[1]),
        .R(acc));
  FDRE \acc_reg[12] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\g_exp.u_exp_n_42 ),
        .Q(data8[2]),
        .R(acc));
  FDRE \acc_reg[13] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\g_exp.u_exp_n_41 ),
        .Q(data8[3]),
        .R(acc));
  FDRE \acc_reg[14] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\g_exp.u_exp_n_40 ),
        .Q(data8[4]),
        .R(acc));
  FDRE \acc_reg[15] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\g_exp.u_exp_n_39 ),
        .Q(data8[5]),
        .R(acc));
  FDRE \acc_reg[16] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\g_exp.u_exp_n_46 ),
        .Q(sel0__0[0]),
        .R(acc));
  FDRE \acc_reg[17] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\g_exp.u_exp_n_45 ),
        .Q(sel0__0[1]),
        .R(acc));
  FDRE \acc_reg[18] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\g_exp.u_exp_n_44 ),
        .Q(sel0__0[2]),
        .R(acc));
  FDRE \acc_reg[19] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\g_exp.u_exp_n_43 ),
        .Q(sel0__0[3]),
        .R(acc));
  FDRE \acc_reg[1] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\g_exp.u_exp_n_29 ),
        .Q(\acc_reg_n_0_[1] ),
        .R(acc));
  FDRE \acc_reg[20] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\g_exp.u_exp_n_50 ),
        .Q(sel0__0[4]),
        .R(acc));
  FDRE \acc_reg[21] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\g_exp.u_exp_n_49 ),
        .Q(sel0__0[5]),
        .R(acc));
  FDRE \acc_reg[22] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\g_exp.u_exp_n_48 ),
        .Q(sel0__0[6]),
        .R(acc));
  FDRE \acc_reg[23] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\g_exp.u_exp_n_47 ),
        .Q(sel0__0[7]),
        .R(acc));
  FDRE \acc_reg[24] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\g_exp.u_exp_n_51 ),
        .Q(sel0),
        .R(acc));
  FDRE \acc_reg[2] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\g_exp.u_exp_n_28 ),
        .Q(\acc_reg_n_0_[2] ),
        .R(acc));
  FDRE \acc_reg[3] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\g_exp.u_exp_n_27 ),
        .Q(\acc_reg_n_0_[3] ),
        .R(acc));
  FDRE \acc_reg[4] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\g_exp.u_exp_n_34 ),
        .Q(\acc_reg_n_0_[4] ),
        .R(acc));
  FDRE \acc_reg[5] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\g_exp.u_exp_n_33 ),
        .Q(\acc_reg_n_0_[5] ),
        .R(acc));
  FDRE \acc_reg[6] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\g_exp.u_exp_n_32 ),
        .Q(\acc_reg_n_0_[6] ),
        .R(acc));
  FDRE \acc_reg[7] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\g_exp.u_exp_n_31 ),
        .Q(\acc_reg_n_0_[7] ),
        .R(acc));
  FDRE \acc_reg[8] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\g_exp.u_exp_n_38 ),
        .Q(\acc_reg_n_0_[8] ),
        .R(acc));
  FDRE \acc_reg[9] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\g_exp.u_exp_n_37 ),
        .Q(\acc_reg_n_0_[9] ),
        .R(acc));
  FDRE busy_reg
       (.C(clk),
        .CE(1'b1),
        .D(u_fifo_n_19),
        .Q(busy),
        .R(u_fifo_n_1));
  LUT1 #(
    .INIT(2'h1)) 
    \credit[0]_i_1 
       (.I0(\credit_reg_n_0_[0] ),
        .O(\credit[0]_i_1_n_0 ));
  FDRE \credit_reg[0] 
       (.C(clk),
        .CE(u_fifo_n_13),
        .D(\credit[0]_i_1_n_0 ),
        .Q(\credit_reg_n_0_[0] ),
        .R(u_fifo_n_1));
  FDRE \credit_reg[1] 
       (.C(clk),
        .CE(u_fifo_n_13),
        .D(u_fifo_n_18),
        .Q(\credit_reg_n_0_[1] ),
        .R(u_fifo_n_1));
  FDRE \credit_reg[2] 
       (.C(clk),
        .CE(u_fifo_n_13),
        .D(u_fifo_n_17),
        .Q(\credit_reg_n_0_[2] ),
        .R(u_fifo_n_1));
  FDRE \credit_reg[3] 
       (.C(clk),
        .CE(u_fifo_n_13),
        .D(u_fifo_n_16),
        .Q(\credit_reg_n_0_[3] ),
        .R(u_fifo_n_1));
  FDRE \credit_reg[4] 
       (.C(clk),
        .CE(u_fifo_n_13),
        .D(u_fifo_n_15),
        .Q(\credit_reg_n_0_[4] ),
        .R(u_fifo_n_1));
  FDRE \credit_reg[5] 
       (.C(clk),
        .CE(u_fifo_n_13),
        .D(u_fifo_n_14),
        .Q(credit_reg),
        .R(u_fifo_n_1));
  FDRE done_reg
       (.C(clk),
        .CE(1'b1),
        .D(u_fifo_n_20),
        .Q(done),
        .R(u_fifo_n_1));
  FDRE err_sat_reg
       (.C(clk),
        .CE(1'b1),
        .D(u_requant_n_11),
        .Q(err_sat),
        .R(u_fifo_n_1));
  LUT6 #(
    .INIT(64'h0CC07FFF0CC00880)) 
    err_tlast_i_1
       (.I0(s_axis_tvalid),
        .I1(p_0_in13_in),
        .I2(s_axis_tlast),
        .I3(wr_is_last),
        .I4(u_fifo_n_12),
        .I5(err_tlast),
        .O(err_tlast_i_1_n_0));
  FDRE err_tlast_reg
       (.C(clk),
        .CE(1'b1),
        .D(err_tlast_i_1_n_0),
        .Q(err_tlast),
        .R(u_fifo_n_1));
  softmax_exp_unit \g_exp.u_exp 
       (.B(mul_b),
        .E(\g_exp.u_exp_n_5 ),
        .\FSM_onehot_state_reg[0] (u_fifo_n_2),
        .O({\g_dlut.u_dlut/d9__0 ,\g_dlut.u_dlut/d9 }),
        .Q(max_q),
        .S({u_max_n_13,u_max_n_14,u_max_n_15,u_max_n_16}),
        .\acc_reg[11] (\acc_reg_n_0_[8] ),
        .\acc_reg[11]_0 (\acc_reg_n_0_[9] ),
        .\acc_reg[19] ({\g_exp.u_exp_n_43 ,\g_exp.u_exp_n_44 ,\g_exp.u_exp_n_45 ,\g_exp.u_exp_n_46 }),
        .\acc_reg[23] ({\g_exp.u_exp_n_47 ,\g_exp.u_exp_n_48 ,\g_exp.u_exp_n_49 ,\g_exp.u_exp_n_50 }),
        .\acc_reg[24] (\g_exp.u_exp_n_51 ),
        .\acc_reg[3] (\acc_reg_n_0_[0] ),
        .\acc_reg[3]_0 (\acc_reg_n_0_[1] ),
        .\acc_reg[3]_1 (\acc_reg_n_0_[2] ),
        .\acc_reg[3]_2 (\acc_reg_n_0_[3] ),
        .\acc_reg[7] (\acc_reg_n_0_[4] ),
        .\acc_reg[7]_0 (\acc_reg_n_0_[5] ),
        .\acc_reg[7]_1 (\acc_reg_n_0_[6] ),
        .\acc_reg[7]_2 (\acc_reg_n_0_[7] ),
        .\b1_reg[16] ({u_recip_n_45,u_recip_n_46,u_recip_n_47,u_recip_n_48,u_recip_n_49,u_recip_n_50,u_recip_n_51,u_recip_n_52,u_recip_n_53,u_recip_n_54,u_recip_n_55,u_recip_n_56,u_recip_n_57,u_recip_n_58,u_recip_n_59,u_recip_n_60,u_recip_n_61}),
        .clk(clk),
        .\d1_reg[0] (\g_dlut.u_dlut/d1 ),
        .\d1_reg[6] ({u_max_n_9,u_max_n_10,u_max_n_11,u_max_n_12}),
        .data8(data8),
        .\e_q_reg[11] ({\g_exp.u_exp_n_35 ,\g_exp.u_exp_n_36 ,\g_exp.u_exp_n_37 ,\g_exp.u_exp_n_38 }),
        .\e_q_reg[15] ({\g_exp.u_exp_n_39 ,\g_exp.u_exp_n_40 ,\g_exp.u_exp_n_41 ,\g_exp.u_exp_n_42 }),
        .\e_q_reg[3] ({\g_exp.u_exp_n_27 ,\g_exp.u_exp_n_28 ,\g_exp.u_exp_n_29 ,\g_exp.u_exp_n_30 }),
        .\e_q_reg[7] ({\g_exp.u_exp_n_31 ,\g_exp.u_exp_n_32 ,\g_exp.u_exp_n_33 ,\g_exp.u_exp_n_34 }),
        .iss_run(iss_run),
        .l1(l1),
        .last_o_reg(u_fifo_n_1),
        .\max_q_reg[3] (\g_exp.u_exp_n_4 ),
        .mv0(mv0),
        .\n_last_reg[0] ({p_0_in13_in,\FSM_onehot_state_reg_n_0_[4] ,recip_start,st_out}),
        .p_2_out(p_2_out),
        .s_axis_tlast(s_axis_tlast),
        .s_axis_tvalid(s_axis_tvalid),
        .sel0(sel0),
        .sel0__0(sel0__0),
        .v1(v1),
        .vld_o_reg(\g_exp.u_exp_n_7 ),
        .wr_is_last(wr_is_last),
        .wr_is_last_reg(n_last),
        .zero1(\g_dlut.u_dlut/zero1 ),
        .zero1_reg(u_max_n_8));
  FDRE iss_run_reg
       (.C(clk),
        .CE(1'b1),
        .D(u_recip_n_28),
        .Q(iss_run_reg_n_0),
        .R(u_fifo_n_1));
  FDRE \iters_q_reg[0] 
       (.C(clk),
        .CE(u_fifo_n_12),
        .D(cfg_iters[0]),
        .Q(iters_q[0]),
        .R(1'b0));
  FDRE \iters_q_reg[1] 
       (.C(clk),
        .CE(u_fifo_n_12),
        .D(cfg_iters[1]),
        .Q(iters_q[1]),
        .R(1'b0));
  FDRE \iters_q_reg[2] 
       (.C(clk),
        .CE(u_fifo_n_12),
        .D(cfg_iters[2]),
        .Q(iters_q[2]),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h88A80000)) 
    l1_i_1__0
       (.I0(iss_run_reg_n_0),
        .I1(\FSM_onehot_state_reg_n_0_[4] ),
        .I2(st_out),
        .I3(credit_reg),
        .I4(rd_is_last_reg_n_0),
        .O(iss_run0));
  FDRE l1_reg
       (.C(clk),
        .CE(1'b1),
        .D(iss_run0),
        .Q(l1),
        .R(u_fifo_n_1));
  (* srl_bus_name = "\\ml_reg " *) 
  (* srl_name = "\\ml_reg[1]_srl2___mv_reg_r_0 " *) 
  SRL16E \ml_reg[1]_srl2___mv_reg_r_0 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(clk),
        .D(p_2_out),
        .Q(\ml_reg[1]_srl2___mv_reg_r_0_n_0 ));
  FDRE \ml_reg[2]_mv_reg_r_1 
       (.C(clk),
        .CE(1'b1),
        .D(\ml_reg[1]_srl2___mv_reg_r_0_n_0 ),
        .Q(\ml_reg[2]_mv_reg_r_1_n_0 ),
        .R(1'b0));
  FDRE \ml_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(ml_reg_gate_n_0),
        .Q(ml),
        .R(u_fifo_n_1));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT2 #(
    .INIT(4'h8)) 
    ml_reg_gate
       (.I0(\ml_reg[2]_mv_reg_r_1_n_0 ),
        .I1(mv_reg_r_1_n_0),
        .O(ml_reg_gate_n_0));
  (* srl_bus_name = "\\mv_reg " *) 
  (* srl_name = "\\mv_reg[1]_srl2___mv_reg_r_0 " *) 
  SRL16E \mv_reg[1]_srl2___mv_reg_r_0 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(clk),
        .D(mv0),
        .Q(\mv_reg[1]_srl2___mv_reg_r_0_n_0 ));
  FDRE \mv_reg[2]_mv_reg_r_1 
       (.C(clk),
        .CE(1'b1),
        .D(\mv_reg[1]_srl2___mv_reg_r_0_n_0 ),
        .Q(\mv_reg[2]_mv_reg_r_1_n_0 ),
        .R(1'b0));
  FDRE \mv_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(mv_reg_gate_n_0),
        .Q(mv),
        .R(u_fifo_n_1));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT2 #(
    .INIT(4'h8)) 
    mv_reg_gate
       (.I0(\mv_reg[2]_mv_reg_r_1_n_0 ),
        .I1(mv_reg_r_1_n_0),
        .O(mv_reg_gate_n_0));
  FDRE mv_reg_r
       (.C(clk),
        .CE(1'b1),
        .D(1'b1),
        .Q(mv_reg_r_n_0),
        .R(u_fifo_n_1));
  FDRE mv_reg_r_0
       (.C(clk),
        .CE(1'b1),
        .D(mv_reg_r_n_0),
        .Q(mv_reg_r_0_n_0),
        .R(u_fifo_n_1));
  FDRE mv_reg_r_1
       (.C(clk),
        .CE(1'b1),
        .D(mv_reg_r_0_n_0),
        .Q(mv_reg_r_1_n_0),
        .R(u_fifo_n_1));
  LUT5 #(
    .INIT(32'hFFFFFF54)) 
    \n_last_cfg[0]_i_1 
       (.I0(cfg_N[0]),
        .I1(\n_last_cfg[7]_i_3_n_0 ),
        .I2(cfg_N[7]),
        .I3(cfg_N[9]),
        .I4(cfg_N[8]),
        .O(n_last_c[0]));
  LUT3 #(
    .INIT(8'h82)) 
    \n_last_cfg[1]_i_1 
       (.I0(\n_last_cfg[4]_i_2_n_0 ),
        .I1(cfg_N[0]),
        .I2(cfg_N[1]),
        .O(\n_last_cfg[1]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hA802)) 
    \n_last_cfg[2]_i_1 
       (.I0(\n_last_cfg[4]_i_2_n_0 ),
        .I1(cfg_N[1]),
        .I2(cfg_N[0]),
        .I3(cfg_N[2]),
        .O(\n_last_cfg[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAAA80002)) 
    \n_last_cfg[3]_i_1 
       (.I0(\n_last_cfg[4]_i_2_n_0 ),
        .I1(cfg_N[2]),
        .I2(cfg_N[1]),
        .I3(cfg_N[0]),
        .I4(cfg_N[3]),
        .O(\n_last_cfg[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAA800000002)) 
    \n_last_cfg[4]_i_1 
       (.I0(\n_last_cfg[4]_i_2_n_0 ),
        .I1(cfg_N[3]),
        .I2(cfg_N[1]),
        .I3(cfg_N[2]),
        .I4(cfg_N[0]),
        .I5(cfg_N[4]),
        .O(\n_last_cfg[4]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \n_last_cfg[4]_i_2 
       (.I0(cfg_N[0]),
        .I1(\n_last_cfg[7]_i_3_n_0 ),
        .I2(cfg_N[7]),
        .I3(cfg_N[8]),
        .O(\n_last_cfg[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFF00000000FE)) 
    \n_last_cfg[5]_i_1 
       (.I0(cfg_N[8]),
        .I1(cfg_N[7]),
        .I2(cfg_N[6]),
        .I3(\n_last_cfg[5]_i_2_n_0 ),
        .I4(cfg_N[0]),
        .I5(cfg_N[5]),
        .O(\n_last_cfg[5]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \n_last_cfg[5]_i_2 
       (.I0(cfg_N[3]),
        .I1(cfg_N[1]),
        .I2(cfg_N[2]),
        .I3(cfg_N[4]),
        .O(\n_last_cfg[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFEAAAA00000000)) 
    \n_last_cfg[6]_i_1 
       (.I0(cfg_N[9]),
        .I1(cfg_N[0]),
        .I2(\n_last_cfg[7]_i_3_n_0 ),
        .I3(cfg_N[7]),
        .I4(cfg_N[8]),
        .I5(u_fifo_n_12),
        .O(\n_last_cfg[6]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFF0000E)) 
    \n_last_cfg[6]_i_2 
       (.I0(cfg_N[8]),
        .I1(cfg_N[7]),
        .I2(\n_last_cfg[6]_i_3_n_0 ),
        .I3(cfg_N[0]),
        .I4(cfg_N[6]),
        .O(\n_last_cfg[6]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \n_last_cfg[6]_i_3 
       (.I0(cfg_N[4]),
        .I1(cfg_N[2]),
        .I2(cfg_N[1]),
        .I3(cfg_N[3]),
        .I4(cfg_N[5]),
        .O(\n_last_cfg[6]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFFEEFEEE)) 
    \n_last_cfg[7]_i_2 
       (.I0(cfg_N[8]),
        .I1(cfg_N[9]),
        .I2(cfg_N[0]),
        .I3(cfg_N[7]),
        .I4(\n_last_cfg[7]_i_3_n_0 ),
        .O(n_last_c[7]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \n_last_cfg[7]_i_3 
       (.I0(cfg_N[5]),
        .I1(cfg_N[3]),
        .I2(cfg_N[1]),
        .I3(cfg_N[2]),
        .I4(cfg_N[4]),
        .I5(cfg_N[6]),
        .O(\n_last_cfg[7]_i_3_n_0 ));
  FDRE \n_last_cfg_reg[0] 
       (.C(clk),
        .CE(u_fifo_n_12),
        .D(n_last_c[0]),
        .Q(n_last_cfg[0]),
        .R(1'b0));
  FDSE \n_last_cfg_reg[1] 
       (.C(clk),
        .CE(u_fifo_n_12),
        .D(\n_last_cfg[1]_i_1_n_0 ),
        .Q(n_last_cfg[1]),
        .S(\n_last_cfg[6]_i_1_n_0 ));
  FDSE \n_last_cfg_reg[2] 
       (.C(clk),
        .CE(u_fifo_n_12),
        .D(\n_last_cfg[2]_i_1_n_0 ),
        .Q(n_last_cfg[2]),
        .S(\n_last_cfg[6]_i_1_n_0 ));
  FDSE \n_last_cfg_reg[3] 
       (.C(clk),
        .CE(u_fifo_n_12),
        .D(\n_last_cfg[3]_i_1_n_0 ),
        .Q(n_last_cfg[3]),
        .S(\n_last_cfg[6]_i_1_n_0 ));
  FDSE \n_last_cfg_reg[4] 
       (.C(clk),
        .CE(u_fifo_n_12),
        .D(\n_last_cfg[4]_i_1_n_0 ),
        .Q(n_last_cfg[4]),
        .S(\n_last_cfg[6]_i_1_n_0 ));
  FDSE \n_last_cfg_reg[5] 
       (.C(clk),
        .CE(u_fifo_n_12),
        .D(\n_last_cfg[5]_i_1_n_0 ),
        .Q(n_last_cfg[5]),
        .S(\n_last_cfg[6]_i_1_n_0 ));
  FDSE \n_last_cfg_reg[6] 
       (.C(clk),
        .CE(u_fifo_n_12),
        .D(\n_last_cfg[6]_i_2_n_0 ),
        .Q(n_last_cfg[6]),
        .S(\n_last_cfg[6]_i_1_n_0 ));
  FDRE \n_last_cfg_reg[7] 
       (.C(clk),
        .CE(u_fifo_n_12),
        .D(n_last_c[7]),
        .Q(n_last_cfg[7]),
        .R(1'b0));
  FDRE \n_last_reg[0] 
       (.C(clk),
        .CE(n_last),
        .D(waddr[0]),
        .Q(\n_last_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \n_last_reg[1] 
       (.C(clk),
        .CE(n_last),
        .D(waddr[1]),
        .Q(\n_last_reg_n_0_[1] ),
        .R(1'b0));
  FDRE \n_last_reg[2] 
       (.C(clk),
        .CE(n_last),
        .D(waddr[2]),
        .Q(\n_last_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \n_last_reg[3] 
       (.C(clk),
        .CE(n_last),
        .D(waddr[3]),
        .Q(\n_last_reg_n_0_[3] ),
        .R(1'b0));
  FDRE \n_last_reg[4] 
       (.C(clk),
        .CE(n_last),
        .D(waddr[4]),
        .Q(\n_last_reg_n_0_[4] ),
        .R(1'b0));
  FDRE \n_last_reg[5] 
       (.C(clk),
        .CE(n_last),
        .D(waddr[5]),
        .Q(\n_last_reg_n_0_[5] ),
        .R(1'b0));
  FDRE \n_last_reg[6] 
       (.C(clk),
        .CE(n_last),
        .D(waddr[6]),
        .Q(\n_last_reg_n_0_[6] ),
        .R(1'b0));
  FDRE \n_last_reg[7] 
       (.C(clk),
        .CE(n_last),
        .D(waddr[7]),
        .Q(\n_last_reg_n_0_[7] ),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \rd_cnt[0]_i_1 
       (.I0(raddr[0]),
        .O(\rd_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rd_cnt[1]_i_1 
       (.I0(raddr[0]),
        .I1(raddr[1]),
        .O(rd_cnt0__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \rd_cnt[3]_i_1 
       (.I0(raddr[3]),
        .I1(raddr[2]),
        .I2(raddr[0]),
        .I3(raddr[1]),
        .O(\rd_cnt[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \rd_cnt[4]_i_1 
       (.I0(raddr[4]),
        .I1(raddr[3]),
        .I2(raddr[1]),
        .I3(raddr[0]),
        .I4(raddr[2]),
        .O(\rd_cnt[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \rd_cnt[5]_i_1 
       (.I0(raddr[5]),
        .I1(raddr[4]),
        .I2(raddr[2]),
        .I3(raddr[0]),
        .I4(raddr[1]),
        .I5(raddr[3]),
        .O(\rd_cnt[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT3 #(
    .INIT(8'h9A)) 
    \rd_cnt[6]_i_1 
       (.I0(raddr[6]),
        .I1(u_recip_n_26),
        .I2(raddr[5]),
        .O(rd_cnt0__0[6]));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT4 #(
    .INIT(16'hF708)) 
    \rd_cnt[7]_i_2 
       (.I0(raddr[6]),
        .I1(raddr[5]),
        .I2(u_recip_n_26),
        .I3(raddr[7]),
        .O(rd_cnt0__0[7]));
  FDRE \rd_cnt_reg[0] 
       (.C(clk),
        .CE(issue),
        .D(\rd_cnt[0]_i_1_n_0 ),
        .Q(raddr[0]),
        .R(iss_run));
  FDRE \rd_cnt_reg[1] 
       (.C(clk),
        .CE(issue),
        .D(rd_cnt0__0[1]),
        .Q(raddr[1]),
        .R(iss_run));
  FDRE \rd_cnt_reg[2] 
       (.C(clk),
        .CE(issue),
        .D(u_recip_n_25),
        .Q(raddr[2]),
        .R(iss_run));
  FDRE \rd_cnt_reg[3] 
       (.C(clk),
        .CE(issue),
        .D(\rd_cnt[3]_i_1_n_0 ),
        .Q(raddr[3]),
        .R(iss_run));
  FDRE \rd_cnt_reg[4] 
       (.C(clk),
        .CE(issue),
        .D(\rd_cnt[4]_i_1_n_0 ),
        .Q(raddr[4]),
        .R(iss_run));
  FDRE \rd_cnt_reg[5] 
       (.C(clk),
        .CE(issue),
        .D(\rd_cnt[5]_i_1_n_0 ),
        .Q(raddr[5]),
        .R(iss_run));
  FDRE \rd_cnt_reg[6] 
       (.C(clk),
        .CE(issue),
        .D(rd_cnt0__0[6]),
        .Q(raddr[6]),
        .R(iss_run));
  FDRE \rd_cnt_reg[7] 
       (.C(clk),
        .CE(issue),
        .D(rd_cnt0__0[7]),
        .Q(raddr[7]),
        .R(iss_run));
  FDRE rd_is_last_reg
       (.C(clk),
        .CE(1'b1),
        .D(u_recip_n_27),
        .Q(rd_is_last_reg_n_0),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hFEFEF0FFFEFEF000)) 
    s_tready_r_i_1
       (.I0(start),
        .I1(s_tready_r_reg_rep_n_0),
        .I2(s_tready_r_i_2_n_0),
        .I3(p_0_in13_in),
        .I4(p_0_in3_in),
        .I5(s_tready_r_reg_rep__1_n_0),
        .O(s_tready_r_i_1_n_0));
  LUT5 #(
    .INIT(32'h08080888)) 
    s_tready_r_i_2
       (.I0(p_0_in13_in),
        .I1(s_tready_r_reg_rep__0_n_0),
        .I2(s_axis_tvalid),
        .I3(s_axis_tlast),
        .I4(wr_is_last),
        .O(s_tready_r_i_2_n_0));
  (* KEEP = "yes" *) 
  (* ORIG_CELL_NAME = "s_tready_r_reg" *) 
  (* RTL_MAX_FANOUT = "found" *) 
  FDRE s_tready_r_reg
       (.C(clk),
        .CE(1'b1),
        .D(s_tready_r_i_1_n_0),
        .Q(s_tready_r),
        .R(u_fifo_n_1));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* KEEP = "yes" *) 
  (* ORIG_CELL_NAME = "s_tready_r_reg" *) 
  (* RTL_MAX_FANOUT = "found" *) 
  FDRE s_tready_r_reg_rep
       (.C(clk),
        .CE(1'b1),
        .D(s_tready_r_i_1_n_0),
        .Q(s_tready_r_reg_rep_n_0),
        .R(u_fifo_n_1));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* KEEP = "yes" *) 
  (* ORIG_CELL_NAME = "s_tready_r_reg" *) 
  (* RTL_MAX_FANOUT = "found" *) 
  FDRE s_tready_r_reg_rep__0
       (.C(clk),
        .CE(1'b1),
        .D(s_tready_r_i_1_n_0),
        .Q(s_tready_r_reg_rep__0_n_0),
        .R(u_fifo_n_1));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* KEEP = "yes" *) 
  (* ORIG_CELL_NAME = "s_tready_r_reg" *) 
  (* RTL_MAX_FANOUT = "found" *) 
  FDRE s_tready_r_reg_rep__1
       (.C(clk),
        .CE(1'b1),
        .D(s_tready_r_i_1_n_0),
        .Q(s_tready_r_reg_rep__1_n_0),
        .R(u_fifo_n_1));
  LUT1 #(
    .INIT(2'h1)) 
    \sat_cnt[3]_i_2 
       (.I0(sat_cnt[0]),
        .O(\sat_cnt[3]_i_2_n_0 ));
  FDRE \sat_cnt_reg[0] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[3]_i_1_n_7 ),
        .Q(sat_cnt[0]),
        .R(u_fifo_n_1));
  FDRE \sat_cnt_reg[10] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[11]_i_1_n_5 ),
        .Q(sat_cnt[10]),
        .R(u_fifo_n_1));
  FDRE \sat_cnt_reg[11] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[11]_i_1_n_4 ),
        .Q(sat_cnt[11]),
        .R(u_fifo_n_1));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sat_cnt_reg[11]_i_1 
       (.CI(\sat_cnt_reg[7]_i_1_n_0 ),
        .CO({\sat_cnt_reg[11]_i_1_n_0 ,\NLW_sat_cnt_reg[11]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\sat_cnt_reg[11]_i_1_n_4 ,\sat_cnt_reg[11]_i_1_n_5 ,\sat_cnt_reg[11]_i_1_n_6 ,\sat_cnt_reg[11]_i_1_n_7 }),
        .S(sat_cnt[11:8]));
  FDRE \sat_cnt_reg[12] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[15]_i_2_n_7 ),
        .Q(sat_cnt[12]),
        .R(u_fifo_n_1));
  FDRE \sat_cnt_reg[13] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[15]_i_2_n_6 ),
        .Q(sat_cnt[13]),
        .R(u_fifo_n_1));
  FDRE \sat_cnt_reg[14] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[15]_i_2_n_5 ),
        .Q(sat_cnt[14]),
        .R(u_fifo_n_1));
  FDRE \sat_cnt_reg[15] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[15]_i_2_n_4 ),
        .Q(sat_cnt[15]),
        .R(u_fifo_n_1));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sat_cnt_reg[15]_i_2 
       (.CI(\sat_cnt_reg[11]_i_1_n_0 ),
        .CO(\NLW_sat_cnt_reg[15]_i_2_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\sat_cnt_reg[15]_i_2_n_4 ,\sat_cnt_reg[15]_i_2_n_5 ,\sat_cnt_reg[15]_i_2_n_6 ,\sat_cnt_reg[15]_i_2_n_7 }),
        .S(sat_cnt[15:12]));
  FDRE \sat_cnt_reg[1] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[3]_i_1_n_6 ),
        .Q(sat_cnt[1]),
        .R(u_fifo_n_1));
  FDRE \sat_cnt_reg[2] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[3]_i_1_n_5 ),
        .Q(sat_cnt[2]),
        .R(u_fifo_n_1));
  FDRE \sat_cnt_reg[3] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[3]_i_1_n_4 ),
        .Q(sat_cnt[3]),
        .R(u_fifo_n_1));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sat_cnt_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\sat_cnt_reg[3]_i_1_n_0 ,\NLW_sat_cnt_reg[3]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\sat_cnt_reg[3]_i_1_n_4 ,\sat_cnt_reg[3]_i_1_n_5 ,\sat_cnt_reg[3]_i_1_n_6 ,\sat_cnt_reg[3]_i_1_n_7 }),
        .S({sat_cnt[3:1],\sat_cnt[3]_i_2_n_0 }));
  FDRE \sat_cnt_reg[4] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[7]_i_1_n_7 ),
        .Q(sat_cnt[4]),
        .R(u_fifo_n_1));
  FDRE \sat_cnt_reg[5] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[7]_i_1_n_6 ),
        .Q(sat_cnt[5]),
        .R(u_fifo_n_1));
  FDRE \sat_cnt_reg[6] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[7]_i_1_n_5 ),
        .Q(sat_cnt[6]),
        .R(u_fifo_n_1));
  FDRE \sat_cnt_reg[7] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[7]_i_1_n_4 ),
        .Q(sat_cnt[7]),
        .R(u_fifo_n_1));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sat_cnt_reg[7]_i_1 
       (.CI(\sat_cnt_reg[3]_i_1_n_0 ),
        .CO({\sat_cnt_reg[7]_i_1_n_0 ,\NLW_sat_cnt_reg[7]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\sat_cnt_reg[7]_i_1_n_4 ,\sat_cnt_reg[7]_i_1_n_5 ,\sat_cnt_reg[7]_i_1_n_6 ,\sat_cnt_reg[7]_i_1_n_7 }),
        .S(sat_cnt[7:4]));
  FDRE \sat_cnt_reg[8] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[11]_i_1_n_7 ),
        .Q(sat_cnt[8]),
        .R(u_fifo_n_1));
  FDRE \sat_cnt_reg[9] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[11]_i_1_n_6 ),
        .Q(sat_cnt[9]),
        .R(u_fifo_n_1));
  softmax_out_fifo u_fifo
       (.D({u_fifo_n_14,u_fifo_n_15,u_fifo_n_16,u_fifo_n_17,u_fifo_n_18}),
        .E(u_fifo_n_13),
        .Q({\FSM_onehot_state_reg_n_0_[4] ,st_out,p_0_in3_in}),
        .busy(busy),
        .clk(clk),
        .\credit_reg[5] (iss_run_reg_n_0),
        .\credit_reg[5]_0 ({credit_reg,\credit_reg_n_0_[4] ,\credit_reg_n_0_[3] ,\credit_reg_n_0_[2] ,\credit_reg_n_0_[1] ,\credit_reg_n_0_[0] }),
        .done(done),
        .dout({m_axis_tlast,m_axis_tdata}),
        .dout_vld_reg_0(m_axis_tvalid),
        .m_axis_tready(m_axis_tready),
        .m_axis_tready_0(u_fifo_n_2),
        .m_axis_tready_1(u_fifo_n_19),
        .m_axis_tready_2(u_fifo_n_20),
        .rst_n(rst_n),
        .rst_n_0(u_fifo_n_1),
        .start(start),
        .start_0(u_fifo_n_12),
        .wr_data(wr_data),
        .\wr_ptr_reg[5]_0 (vld_o));
  softmax_in_buf u_in_buf
       (.E(issue),
        .Q(credit_reg),
        .clk(clk),
        .mem_reg_192_255_0_2_0({p_0_in13_in,\FSM_onehot_state_reg_n_0_[4] ,st_out}),
        .mem_reg_192_255_0_2_1(waddr),
        .rdata(rdata),
        .\rdata_reg[0]_0 (raddr),
        .\rdata_reg[7]_0 (iss_run_reg_n_0),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tvalid(s_axis_tvalid));
  softmax_max u_max
       (.O({\g_dlut.u_dlut/d9__0 ,\g_dlut.u_dlut/d9 }),
        .Q(p_0_in13_in),
        .S({u_max_n_13,u_max_n_14,u_max_n_15,u_max_n_16}),
        .clk(clk),
        .\max_q_reg[6]_0 (max_q),
        .\max_q_reg[7]_0 ({u_max_n_9,u_max_n_10,u_max_n_11,u_max_n_12}),
        .rdata(rdata),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tvalid(s_axis_tvalid),
        .v1(v1),
        .v1_reg(\g_dlut.u_dlut/d1 ),
        .v1_reg_0(u_max_n_8),
        .wr_first(wr_first),
        .zero1(\g_dlut.u_dlut/zero1 ),
        .zero1_reg(\g_exp.u_exp_n_4 ));
  softmax_mul25 u_mul
       (.\<const0>_alias (\<const0>_alias ),
        .\<const1>_alias (\<const1>_alias ),
        .B(mul_b),
        .P({u_mul_n_1,u_mul_n_2,u_mul_n_3,u_mul_n_4,u_mul_n_5,u_mul_n_6,u_mul_n_7,u_mul_n_8,p_0_in,u_mul_n_17,u_mul_n_18,u_mul_n_19,u_mul_n_20,u_mul_n_21,u_mul_n_22,u_mul_n_23,u_mul_n_24}),
        .\P[16]_alias (\P[16]_alias ),
        .\P[17]_alias (\P[17]_alias ),
        .\P[18]_alias (\P[18]_alias ),
        .\P[19]_alias (\P[19]_alias ),
        .\P[20]_alias (\P[20]_alias ),
        .\P[21]_alias (\P[21]_alias ),
        .\P[22]_alias (\P[22]_alias ),
        .\P[23]_alias (\P[23]_alias ),
        .Q(st_out),
        .SS(sat0),
        .\c1_reg[24]_0 ({u_recip_n_37,u_recip_n_38,u_recip_n_39,u_recip_n_40,u_recip_n_41,u_recip_n_42,u_recip_n_43,u_recip_n_44}),
        .clk(clk),
        .in6(in6),
        .mv(mv),
        .out(rm),
        .p_hi_reg_0({u_recip_n_29,u_recip_n_30,u_recip_n_31,u_recip_n_32,u_recip_n_33,u_recip_n_34,u_recip_n_35,u_recip_n_36}),
        .p_lo_d(p_lo_d),
        .rm0_carry__3_i_1_psdsp_n_alias(rm0_carry__3_i_1_psdsp_n_alias),
        .rm0_carry__3_i_2_psdsp_n_alias(rm0_carry__3_i_2_psdsp_n_alias),
        .rm0_carry__3_i_3_psdsp_n_alias(rm0_carry__3_i_3_psdsp_n_alias),
        .rm0_carry__3_i_4_psdsp_n_alias(rm0_carry__3_i_4_psdsp_n_alias),
        .rm0_carry__4_i_1_psdsp_n_alias(rm0_carry__4_i_1_psdsp_n_alias),
        .rm0_carry__4_i_2_psdsp_n_alias(rm0_carry__4_i_2_psdsp_n_alias),
        .rm0_carry__4_i_3_psdsp_n_alias(rm0_carry__4_i_3_psdsp_n_alias),
        .rm0_carry__4_i_4_psdsp_n_alias(rm0_carry__4_i_4_psdsp_n_alias));
  softmax_recip u_recip
       (.\<const0>_alias (\<const0>_alias ),
        .\<const1>_alias (\<const1>_alias ),
        .D(u_recip_n_25),
        .E(issue),
        .\FSM_sequential_st_reg[0]_0 (u_fifo_n_1),
        .P({u_mul_n_1,u_mul_n_2,u_mul_n_3,u_mul_n_4,u_mul_n_5,u_mul_n_6,u_mul_n_7,u_mul_n_8,p_0_in,u_mul_n_17,u_mul_n_18,u_mul_n_19,u_mul_n_20,u_mul_n_21,u_mul_n_22,u_mul_n_23,u_mul_n_24}),
        .\P[16]_alias (\P[16]_alias ),
        .\P[17]_alias (\P[17]_alias ),
        .\P[18]_alias (\P[18]_alias ),
        .\P[19]_alias (\P[19]_alias ),
        .\P[20]_alias (\P[20]_alias ),
        .\P[21]_alias (\P[21]_alias ),
        .\P[22]_alias (\P[22]_alias ),
        .\P[23]_alias (\P[23]_alias ),
        .Q({\n_last_reg_n_0_[7] ,\n_last_reg_n_0_[6] ,\n_last_reg_n_0_[5] ,\n_last_reg_n_0_[4] ,\n_last_reg_n_0_[3] ,\n_last_reg_n_0_[2] ,\n_last_reg_n_0_[1] ,\n_last_reg_n_0_[0] }),
        .clk(clk),
        .data8(data8),
        .in6(in6),
        .iss_run(iss_run),
        .iss_run_reg(credit_reg),
        .iss_run_reg_0(iss_run_reg_n_0),
        .\it_cnt_reg[2]_0 (iters_q),
        .\mul_b_reg[24]_0 ({u_recip_n_29,u_recip_n_30,u_recip_n_31,u_recip_n_32,u_recip_n_33,u_recip_n_34,u_recip_n_35,u_recip_n_36}),
        .\mul_b_reg[24]_1 ({u_recip_n_37,u_recip_n_38,u_recip_n_39,u_recip_n_40,u_recip_n_41,u_recip_n_42,u_recip_n_43,u_recip_n_44,u_recip_n_45,u_recip_n_46,u_recip_n_47,u_recip_n_48,u_recip_n_49,u_recip_n_50,u_recip_n_51,u_recip_n_52,u_recip_n_53,u_recip_n_54,u_recip_n_55,u_recip_n_56,u_recip_n_57,u_recip_n_58,u_recip_n_59,u_recip_n_60,u_recip_n_61}),
        .out(rm),
        .p_lo_d(p_lo_d),
        .\rd_cnt_reg[0] ({acc,\FSM_onehot_state_reg_n_0_[4] ,recip_start,p_0_in2_in,st_out}),
        .\rd_cnt_reg[3] (u_recip_n_26),
        .rd_is_last_i_4_0(raddr),
        .rd_is_last_reg(u_recip_n_27),
        .rd_is_last_reg_0(u_recip_n_28),
        .rd_is_last_reg_1(rd_is_last_reg_n_0),
        .rm0_carry__3_i_1_psdsp_n_alias(rm0_carry__3_i_1_psdsp_n_alias),
        .rm0_carry__3_i_2_psdsp_n_alias(rm0_carry__3_i_2_psdsp_n_alias),
        .rm0_carry__3_i_3_psdsp_n_alias(rm0_carry__3_i_3_psdsp_n_alias),
        .rm0_carry__3_i_4_psdsp_n_alias(rm0_carry__3_i_4_psdsp_n_alias),
        .rm0_carry__4_i_1_psdsp_n_alias(rm0_carry__4_i_1_psdsp_n_alias),
        .rm0_carry__4_i_2_psdsp_n_alias(rm0_carry__4_i_2_psdsp_n_alias),
        .rm0_carry__4_i_3_psdsp_n_alias(rm0_carry__4_i_3_psdsp_n_alias),
        .rm0_carry__4_i_4_psdsp_n_alias(rm0_carry__4_i_4_psdsp_n_alias),
        .\s_q_reg[0]_0 (\acc_reg_n_0_[0] ),
        .\s_q_reg[1]_0 (\acc_reg_n_0_[1] ),
        .\s_q_reg[2]_0 (\acc_reg_n_0_[2] ),
        .\s_q_reg[3]_0 (\acc_reg_n_0_[3] ),
        .\s_q_reg[4]_0 (\acc_reg_n_0_[4] ),
        .\s_q_reg[5]_0 (\acc_reg_n_0_[5] ),
        .\s_q_reg[6]_0 (\acc_reg_n_0_[6] ),
        .\s_q_reg[7]_0 (\acc_reg_n_0_[7] ),
        .\s_q_reg[8]_0 (\acc_reg_n_0_[8] ),
        .\s_q_reg[9]_0 (\acc_reg_n_0_[9] ),
        .sel0(sel0),
        .sel0__0(sel0__0));
  softmax_requant u_requant
       (.D(p_0_in),
        .E(mv),
        .Q({p_0_in13_in,acc,\FSM_onehot_state_reg_n_0_[4] ,recip_start,p_0_in2_in,st_out,p_0_in3_in}),
        .SS(sat0),
        .clk(clk),
        .err_sat(err_sat),
        .last_o_reg_0(u_fifo_n_1),
        .ml(ml),
        .sat_cnt(sat_cnt),
        .sat_reg_0(u_requant_n_10),
        .start(start),
        .start_0(u_requant_n_11),
        .vld_o_reg_0(vld_o),
        .wr_data(wr_data));
  FDRE v1_reg
       (.C(clk),
        .CE(1'b1),
        .D(issue),
        .Q(v1),
        .R(u_fifo_n_1));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \wr_cnt[0]_i_1 
       (.I0(waddr[0]),
        .O(\wr_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \wr_cnt[1]_i_1 
       (.I0(waddr[0]),
        .I1(waddr[1]),
        .O(wr_cnt0[1]));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \wr_cnt[2]_i_1 
       (.I0(waddr[1]),
        .I1(waddr[0]),
        .I2(waddr[2]),
        .O(\wr_cnt[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \wr_cnt[3]_i_1 
       (.I0(waddr[2]),
        .I1(waddr[0]),
        .I2(waddr[1]),
        .I3(waddr[3]),
        .O(\wr_cnt[3]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \wr_cnt[4]_i_1 
       (.I0(waddr[4]),
        .I1(waddr[3]),
        .I2(waddr[1]),
        .I3(waddr[0]),
        .I4(waddr[2]),
        .O(\wr_cnt[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \wr_cnt[5]_i_1 
       (.I0(waddr[5]),
        .I1(waddr[4]),
        .I2(waddr[2]),
        .I3(waddr[0]),
        .I4(waddr[1]),
        .I5(waddr[3]),
        .O(\wr_cnt[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT3 #(
    .INIT(8'h9A)) 
    \wr_cnt[6]_i_1 
       (.I0(waddr[6]),
        .I1(\wr_cnt[7]_i_4_n_0 ),
        .I2(waddr[5]),
        .O(wr_cnt0[6]));
  LUT4 #(
    .INIT(16'h0888)) 
    \wr_cnt[7]_i_1 
       (.I0(p_0_in3_in),
        .I1(start),
        .I2(p_0_in13_in),
        .I3(s_axis_tvalid),
        .O(wr_cnt));
  LUT2 #(
    .INIT(4'h8)) 
    \wr_cnt[7]_i_2 
       (.I0(p_0_in13_in),
        .I1(s_axis_tvalid),
        .O(in_valid));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT4 #(
    .INIT(16'hF708)) 
    \wr_cnt[7]_i_3 
       (.I0(waddr[6]),
        .I1(waddr[5]),
        .I2(\wr_cnt[7]_i_4_n_0 ),
        .I3(waddr[7]),
        .O(wr_cnt0[7]));
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \wr_cnt[7]_i_4 
       (.I0(waddr[3]),
        .I1(waddr[1]),
        .I2(waddr[0]),
        .I3(waddr[2]),
        .I4(waddr[4]),
        .O(\wr_cnt[7]_i_4_n_0 ));
  FDRE \wr_cnt_reg[0] 
       (.C(clk),
        .CE(in_valid),
        .D(\wr_cnt[0]_i_1_n_0 ),
        .Q(waddr[0]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[1] 
       (.C(clk),
        .CE(in_valid),
        .D(wr_cnt0[1]),
        .Q(waddr[1]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[2] 
       (.C(clk),
        .CE(in_valid),
        .D(\wr_cnt[2]_i_1_n_0 ),
        .Q(waddr[2]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[3] 
       (.C(clk),
        .CE(in_valid),
        .D(\wr_cnt[3]_i_1_n_0 ),
        .Q(waddr[3]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[4] 
       (.C(clk),
        .CE(in_valid),
        .D(\wr_cnt[4]_i_1_n_0 ),
        .Q(waddr[4]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[5] 
       (.C(clk),
        .CE(in_valid),
        .D(\wr_cnt[5]_i_1_n_0 ),
        .Q(waddr[5]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[6] 
       (.C(clk),
        .CE(in_valid),
        .D(wr_cnt0[6]),
        .Q(waddr[6]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[7] 
       (.C(clk),
        .CE(in_valid),
        .D(wr_cnt0[7]),
        .Q(waddr[7]),
        .R(wr_cnt));
  LUT5 #(
    .INIT(32'h00EAEAEA)) 
    wr_first_i_1
       (.I0(wr_first),
        .I1(start),
        .I2(p_0_in3_in),
        .I3(s_axis_tvalid),
        .I4(p_0_in13_in),
        .O(wr_first_i_1_n_0));
  FDRE wr_first_reg
       (.C(clk),
        .CE(1'b1),
        .D(wr_first_i_1_n_0),
        .Q(wr_first),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hEEEFEFEFEEE0E0E0)) 
    wr_is_last_i_1
       (.I0(wr_is_last_i_2_n_0),
        .I1(wr_is_last_i_3_n_0),
        .I2(u_fifo_n_12),
        .I3(p_0_in13_in),
        .I4(s_axis_tvalid),
        .I5(wr_is_last),
        .O(wr_is_last_i_1_n_0));
  LUT5 #(
    .INIT(32'h29404029)) 
    wr_is_last_i_10
       (.I0(n_last_cfg[1]),
        .I1(waddr[1]),
        .I2(waddr[0]),
        .I3(waddr[2]),
        .I4(n_last_cfg[2]),
        .O(wr_is_last_i_10_n_0));
  LUT3 #(
    .INIT(8'h7F)) 
    wr_is_last_i_11
       (.I0(waddr[1]),
        .I1(waddr[0]),
        .I2(waddr[2]),
        .O(wr_is_last_i_11_n_0));
  LUT3 #(
    .INIT(8'hFE)) 
    wr_is_last_i_12
       (.I0(cfg_N[2]),
        .I1(cfg_N[1]),
        .I2(cfg_N[3]),
        .O(wr_is_last_i_12_n_0));
  LUT6 #(
    .INIT(64'h11111111F0000000)) 
    wr_is_last_i_2
       (.I0(\n_last_cfg[4]_i_2_n_0 ),
        .I1(cfg_N[9]),
        .I2(wr_is_last_i_4_n_0),
        .I3(wr_is_last_i_5_n_0),
        .I4(wr_is_last_i_6_n_0),
        .I5(wr_is_last_i_7_n_0),
        .O(wr_is_last_i_2_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    wr_is_last_i_3
       (.I0(cfg_N[8]),
        .I1(cfg_N[9]),
        .I2(wr_is_last_i_8_n_0),
        .I3(cfg_N[0]),
        .I4(cfg_N[7]),
        .I5(wr_is_last_i_9_n_0),
        .O(wr_is_last_i_3_n_0));
  LUT6 #(
    .INIT(64'h6006066000000000)) 
    wr_is_last_i_4
       (.I0(waddr[0]),
        .I1(n_last_cfg[0]),
        .I2(n_last_cfg[5]),
        .I3(\wr_cnt[7]_i_4_n_0 ),
        .I4(waddr[5]),
        .I5(wr_is_last_i_10_n_0),
        .O(wr_is_last_i_4_n_0));
  LUT6 #(
    .INIT(64'h9009909009600909)) 
    wr_is_last_i_5
       (.I0(waddr[7]),
        .I1(n_last_cfg[7]),
        .I2(waddr[6]),
        .I3(\wr_cnt[7]_i_4_n_0 ),
        .I4(waddr[5]),
        .I5(n_last_cfg[6]),
        .O(wr_is_last_i_5_n_0));
  LUT5 #(
    .INIT(32'h84182142)) 
    wr_is_last_i_6
       (.I0(n_last_cfg[3]),
        .I1(waddr[4]),
        .I2(waddr[3]),
        .I3(wr_is_last_i_11_n_0),
        .I4(n_last_cfg[4]),
        .O(wr_is_last_i_6_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    wr_is_last_i_7
       (.I0(s_axis_tvalid),
        .I1(p_0_in13_in),
        .O(wr_is_last_i_7_n_0));
  LUT6 #(
    .INIT(64'h0000005600560056)) 
    wr_is_last_i_8
       (.I0(cfg_N[2]),
        .I1(cfg_N[0]),
        .I2(cfg_N[1]),
        .I3(cfg_N[3]),
        .I4(p_0_in13_in),
        .I5(s_axis_tvalid),
        .O(wr_is_last_i_8_n_0));
  LUT6 #(
    .INIT(64'h0000000000120210)) 
    wr_is_last_i_9
       (.I0(cfg_N[1]),
        .I1(cfg_N[6]),
        .I2(cfg_N[0]),
        .I3(cfg_N[4]),
        .I4(wr_is_last_i_12_n_0),
        .I5(cfg_N[5]),
        .O(wr_is_last_i_9_n_0));
  FDRE wr_is_last_reg
       (.C(clk),
        .CE(1'b1),
        .D(wr_is_last_i_1_n_0),
        .Q(wr_is_last),
        .R(1'b0));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
