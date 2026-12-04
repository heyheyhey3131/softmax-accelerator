// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Fri Dec  4 19:44:05 2026
// Host        : ILFONVTE running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               D:/Agent_Projects/xyf_final_proj/softmax_proj/syn/full_online_seed/softmax_top_funcsim.v
// Design      : softmax_top
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module softmax_exp_iexp
   (rst_n_0,
    last_5_reg_r_0,
    iexp_last,
    zero_1,
    s_axis_tvalid,
    acc0,
    p_2_out,
    mv0,
    \FSM_onehot_state_reg[1] ,
    \e_q_reg[3]_0 ,
    \e_q_reg[7]_0 ,
    \e_q_reg[11]_0 ,
    \e_q_reg[15]_0 ,
    \acc_reg[19] ,
    \acc_reg[23] ,
    \acc_reg[24] ,
    \mv_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r ,
    \ml_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r ,
    clk,
    last_10,
    vld_i0,
    E,
    D,
    zero_1_reg_0,
    rst_n,
    \acc_reg[3] ,
    \g_on.v2 ,
    \acc_reg[3]_0 ,
    out,
    \acc_reg[3]_1 ,
    \acc_reg[3]_2 ,
    \acc_reg[3]_3 ,
    \acc_reg[3]_4 ,
    \acc_reg[3]_5 ,
    \acc_reg[3]_6 ,
    \acc_reg[7] ,
    \acc_reg[7]_0 ,
    \acc_reg[7]_1 ,
    \acc_reg[7]_2 ,
    \acc_reg[7]_3 ,
    \acc_reg[7]_4 ,
    \acc_reg[7]_5 ,
    \acc_reg[7]_6 ,
    \acc_reg[11] ,
    \acc_reg[11]_0 ,
    \acc_reg[11]_1 ,
    \acc_reg[11]_2 ,
    \acc_reg[11]_3 ,
    \acc_reg[11]_4 ,
    \acc_reg[11]_5 ,
    \acc_reg[11]_6 ,
    \acc_reg[15] ,
    \acc_reg[15]_0 ,
    \acc_reg[15]_1 ,
    \acc_reg[15]_2 ,
    \acc_reg[15]_3 ,
    \acc_reg[15]_4 ,
    \acc_reg[15]_5 ,
    \acc_reg[15]_6 ,
    \acc_reg[19]_0 ,
    \acc_reg[19]_1 ,
    \FSM_onehot_state_reg[0] ,
    \FSM_onehot_state_reg[0]_0 ,
    \FSM_onehot_state_reg[0]_1 ,
    e_last__0,
    \FSM_onehot_state_reg[0]_2 ,
    \g_on.l2 ,
    pla_last,
    pla_vld,
    \acc_reg[0] ,
    \c1_reg[16] ,
    CO,
    \mv_reg[3] ,
    \ml_reg[3] ,
    \rem_1_reg[10]_0 );
  output rst_n_0;
  output last_5_reg_r_0;
  output iexp_last;
  output zero_1;
  output [0:0]s_axis_tvalid;
  output acc0;
  output [0:0]p_2_out;
  output mv0;
  output [16:0]\FSM_onehot_state_reg[1] ;
  output [3:0]\e_q_reg[3]_0 ;
  output [3:0]\e_q_reg[7]_0 ;
  output [3:0]\e_q_reg[11]_0 ;
  output [3:0]\e_q_reg[15]_0 ;
  output [3:0]\acc_reg[19] ;
  output [3:0]\acc_reg[23] ;
  output [0:0]\acc_reg[24] ;
  output \mv_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r ;
  output \ml_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r ;
  input clk;
  input last_10;
  input vld_i0;
  input [0:0]E;
  input [0:0]D;
  input zero_1_reg_0;
  input rst_n;
  input \acc_reg[3] ;
  input \g_on.v2 ;
  input \acc_reg[3]_0 ;
  input [24:0]out;
  input \acc_reg[3]_1 ;
  input \acc_reg[3]_2 ;
  input \acc_reg[3]_3 ;
  input \acc_reg[3]_4 ;
  input \acc_reg[3]_5 ;
  input \acc_reg[3]_6 ;
  input \acc_reg[7] ;
  input \acc_reg[7]_0 ;
  input \acc_reg[7]_1 ;
  input \acc_reg[7]_2 ;
  input \acc_reg[7]_3 ;
  input \acc_reg[7]_4 ;
  input \acc_reg[7]_5 ;
  input \acc_reg[7]_6 ;
  input \acc_reg[11] ;
  input \acc_reg[11]_0 ;
  input \acc_reg[11]_1 ;
  input \acc_reg[11]_2 ;
  input \acc_reg[11]_3 ;
  input \acc_reg[11]_4 ;
  input \acc_reg[11]_5 ;
  input \acc_reg[11]_6 ;
  input \acc_reg[15] ;
  input \acc_reg[15]_0 ;
  input \acc_reg[15]_1 ;
  input \acc_reg[15]_2 ;
  input \acc_reg[15]_3 ;
  input \acc_reg[15]_4 ;
  input \acc_reg[15]_5 ;
  input \acc_reg[15]_6 ;
  input \acc_reg[19]_0 ;
  input \acc_reg[19]_1 ;
  input [0:0]\FSM_onehot_state_reg[0] ;
  input \FSM_onehot_state_reg[0]_0 ;
  input \FSM_onehot_state_reg[0]_1 ;
  input e_last__0;
  input \FSM_onehot_state_reg[0]_2 ;
  input \g_on.l2 ;
  input pla_last;
  input pla_vld;
  input [1:0]\acc_reg[0] ;
  input [16:0]\c1_reg[16] ;
  input [0:0]CO;
  input \mv_reg[3] ;
  input \ml_reg[3] ;
  input [6:0]\rem_1_reg[10]_0 ;

  wire [0:0]CO;
  wire [0:0]D;
  wire [0:0]E;
  wire [0:0]\FSM_onehot_state_reg[0] ;
  wire \FSM_onehot_state_reg[0]_0 ;
  wire \FSM_onehot_state_reg[0]_1 ;
  wire \FSM_onehot_state_reg[0]_2 ;
  wire [16:0]\FSM_onehot_state_reg[1] ;
  wire acc0;
  wire \acc[0]_i_3_n_0 ;
  wire \acc[0]_i_4_n_0 ;
  wire \acc[0]_i_5_n_0 ;
  wire \acc[0]_i_6_n_0 ;
  wire \acc[12]_i_2_n_0 ;
  wire \acc[12]_i_3_n_0 ;
  wire \acc[12]_i_4_n_0 ;
  wire \acc[12]_i_5_n_0 ;
  wire \acc[16]_i_2_n_0 ;
  wire \acc[4]_i_2_n_0 ;
  wire \acc[4]_i_3_n_0 ;
  wire \acc[4]_i_4_n_0 ;
  wire \acc[4]_i_5_n_0 ;
  wire \acc[8]_i_2_n_0 ;
  wire \acc[8]_i_3_n_0 ;
  wire \acc[8]_i_4_n_0 ;
  wire \acc[8]_i_5_n_0 ;
  wire [1:0]\acc_reg[0] ;
  wire \acc_reg[0]_i_2_n_0 ;
  wire \acc_reg[11] ;
  wire \acc_reg[11]_0 ;
  wire \acc_reg[11]_1 ;
  wire \acc_reg[11]_2 ;
  wire \acc_reg[11]_3 ;
  wire \acc_reg[11]_4 ;
  wire \acc_reg[11]_5 ;
  wire \acc_reg[11]_6 ;
  wire \acc_reg[12]_i_1_n_0 ;
  wire \acc_reg[15] ;
  wire \acc_reg[15]_0 ;
  wire \acc_reg[15]_1 ;
  wire \acc_reg[15]_2 ;
  wire \acc_reg[15]_3 ;
  wire \acc_reg[15]_4 ;
  wire \acc_reg[15]_5 ;
  wire \acc_reg[15]_6 ;
  wire \acc_reg[16]_i_1_n_0 ;
  wire [3:0]\acc_reg[19] ;
  wire \acc_reg[19]_0 ;
  wire \acc_reg[19]_1 ;
  wire \acc_reg[20]_i_1_n_0 ;
  wire [3:0]\acc_reg[23] ;
  wire [0:0]\acc_reg[24] ;
  wire \acc_reg[3] ;
  wire \acc_reg[3]_0 ;
  wire \acc_reg[3]_1 ;
  wire \acc_reg[3]_2 ;
  wire \acc_reg[3]_3 ;
  wire \acc_reg[3]_4 ;
  wire \acc_reg[3]_5 ;
  wire \acc_reg[3]_6 ;
  wire \acc_reg[4]_i_1_n_0 ;
  wire \acc_reg[7] ;
  wire \acc_reg[7]_0 ;
  wire \acc_reg[7]_1 ;
  wire \acc_reg[7]_2 ;
  wire \acc_reg[7]_3 ;
  wire \acc_reg[7]_4 ;
  wire \acc_reg[7]_5 ;
  wire \acc_reg[7]_6 ;
  wire \acc_reg[8]_i_1_n_0 ;
  wire [16:0]\c1_reg[16] ;
  wire clk;
  wire [9:9]d3;
  wire e_last__0;
  wire [16:0]e_q;
  wire \e_q[14]_i_1_n_0 ;
  wire \e_q[15]_i_1__0_n_0 ;
  wire \e_q[16]_i_1_n_0 ;
  wire \e_q[16]_i_2__0_n_0 ;
  wire [3:0]\e_q_reg[11]_0 ;
  wire [3:0]\e_q_reg[15]_0 ;
  wire [3:0]\e_q_reg[3]_0 ;
  wire [3:0]\e_q_reg[7]_0 ;
  wire \g_on.l2 ;
  wire \g_on.v2 ;
  wire ge3;
  wire [7:0]hh_4;
  wire hh_40;
  wire \hh_4[2]_i_1_n_0 ;
  wire \hh_4[3]_i_1_n_0 ;
  wire \hh_4[4]_i_1_n_0 ;
  wire \hh_4[5]_i_1_n_0 ;
  wire \hh_4[6]_i_1_n_0 ;
  wire \hh_4[7]_i_1_n_0 ;
  wire [8:0]hl_4;
  wire \hl_4[3]_i_2_n_0 ;
  wire \hl_4[3]_i_3_n_0 ;
  wire \hl_4[3]_i_4_n_0 ;
  wire \hl_4[3]_i_5_n_0 ;
  wire \hl_4[3]_i_6_n_0 ;
  wire \hl_4[3]_i_7_n_0 ;
  wire \hl_4[3]_i_8_n_0 ;
  wire \hl_4[3]_i_9_n_0 ;
  wire \hl_4[7]_i_10_n_0 ;
  wire \hl_4[7]_i_11_n_0 ;
  wire \hl_4[7]_i_12_n_0 ;
  wire \hl_4[7]_i_13_n_0 ;
  wire \hl_4[7]_i_14_n_0 ;
  wire \hl_4[7]_i_15_n_0 ;
  wire \hl_4[7]_i_2_n_0 ;
  wire \hl_4[7]_i_3_n_0 ;
  wire \hl_4[7]_i_4_n_0 ;
  wire \hl_4[7]_i_5_n_0 ;
  wire \hl_4[7]_i_6_n_0 ;
  wire \hl_4[7]_i_7_n_0 ;
  wire \hl_4[7]_i_8_n_0 ;
  wire \hl_4[7]_i_9_n_0 ;
  wire \hl_4_reg[3]_i_1_n_0 ;
  wire \hl_4_reg[3]_i_1_n_4 ;
  wire \hl_4_reg[3]_i_1_n_5 ;
  wire \hl_4_reg[3]_i_1_n_6 ;
  wire \hl_4_reg[3]_i_1_n_7 ;
  wire \hl_4_reg[7]_i_1_n_0 ;
  wire \hl_4_reg[7]_i_1_n_4 ;
  wire \hl_4_reg[7]_i_1_n_5 ;
  wire \hl_4_reg[7]_i_1_n_6 ;
  wire \hl_4_reg[7]_i_1_n_7 ;
  wire \hl_4_reg[8]_i_1_n_3 ;
  wire [16:0]iexp_e;
  wire iexp_last;
  wire iexp_vld;
  wire [16:16]l_7;
  wire l_70;
  wire \l_7[11]_i_2_n_0 ;
  wire \l_7[11]_i_3_n_0 ;
  wire \l_7[11]_i_4_n_0 ;
  wire \l_7[11]_i_5_n_0 ;
  wire \l_7[15]_i_2_n_0 ;
  wire \l_7[15]_i_3_n_0 ;
  wire \l_7[3]_i_3_n_0 ;
  wire \l_7[3]_i_4_n_0 ;
  wire \l_7[3]_i_5_n_0 ;
  wire \l_7[3]_i_6_n_0 ;
  wire \l_7[3]_i_7_n_0 ;
  wire \l_7[3]_i_8_n_0 ;
  wire \l_7[3]_i_9_n_0 ;
  wire \l_7[7]_i_2_n_0 ;
  wire \l_7[7]_i_3_n_0 ;
  wire \l_7[7]_i_4_n_0 ;
  wire \l_7[7]_i_5_n_0 ;
  wire [15:0]l_7__0;
  wire \l_7_reg[11]_i_1_n_0 ;
  wire \l_7_reg[15]_i_1_n_0 ;
  wire \l_7_reg[3]_i_1_n_0 ;
  wire \l_7_reg[3]_i_2_n_0 ;
  wire \l_7_reg[7]_i_1_n_0 ;
  wire last_10;
  wire last_1_reg_r_n_0;
  wire last_2_reg_r_n_0;
  wire last_3_reg_r_n_0;
  wire last_4_reg_r_n_0;
  wire last_5_reg_r_0;
  wire last_6_reg_r_n_0;
  wire last_7_reg_r_n_0;
  wire \last_7_reg_srl7___u_exp_g_iexp.u_iexp_last_7_reg_r_n_0 ;
  wire last_8_reg_gate_n_0;
  wire last_8_reg_r_n_0;
  wire \last_8_reg_u_exp_g_iexp.u_iexp_last_8_reg_r_n_0 ;
  wire [9:0]ll_4;
  wire [9:2]ll_40;
  wire [16:0]ls_8;
  wire ls_80;
  wire \ls_8[0]_i_1_n_0 ;
  wire \ls_8[0]_i_2_n_0 ;
  wire \ls_8[10]_i_1_n_0 ;
  wire \ls_8[11]_i_1_n_0 ;
  wire \ls_8[12]_i_1_n_0 ;
  wire \ls_8[13]_i_1_n_0 ;
  wire \ls_8[14]_i_1_n_0 ;
  wire \ls_8[15]_i_1_n_0 ;
  wire \ls_8[16]_i_1_n_0 ;
  wire \ls_8[16]_i_2_n_0 ;
  wire \ls_8[1]_i_1_n_0 ;
  wire \ls_8[1]_i_2_n_0 ;
  wire \ls_8[2]_i_1_n_0 ;
  wire \ls_8[2]_i_2_n_0 ;
  wire \ls_8[3]_i_1_n_0 ;
  wire \ls_8[3]_i_2_n_0 ;
  wire \ls_8[4]_i_1_n_0 ;
  wire \ls_8[4]_i_2_n_0 ;
  wire \ls_8[5]_i_1_n_0 ;
  wire \ls_8[6]_i_1_n_0 ;
  wire \ls_8[7]_i_1_n_0 ;
  wire \ls_8[8]_i_1_n_0 ;
  wire \ls_8[9]_i_1_n_0 ;
  wire \ml_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r ;
  wire \ml_reg[3] ;
  wire mv0;
  wire \mv_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r ;
  wire \mv_reg[3] ;
  wire [24:0]out;
  wire ovf_8;
  wire ovf_80;
  wire ovf_82;
  wire ovf_8_i_4_n_0;
  wire ovf_8_i_5_n_0;
  wire ovf_8_i_6_n_0;
  wire ovf_8_i_7_n_0;
  wire [16:0]p_0_in;
  wire [14:0]p_1_in;
  wire [0:0]p_2_out;
  wire pla_last;
  wire pla_vld;
  wire \rem_1[3]_i_1_n_0 ;
  wire [6:0]\rem_1_reg[10]_0 ;
  wire \rem_1_reg_n_0_[10] ;
  wire \rem_1_reg_n_0_[3] ;
  wire \rem_1_reg_n_0_[4] ;
  wire \rem_1_reg_n_0_[5] ;
  wire \rem_1_reg_n_0_[6] ;
  wire \rem_1_reg_n_0_[7] ;
  wire \rem_1_reg_n_0_[8] ;
  wire \rem_1_reg_n_0_[9] ;
  wire [8:1]rem_2;
  wire rem_20;
  wire \rem_2[1]_i_1_n_0 ;
  wire \rem_2[2]_i_1_n_0 ;
  wire \rem_2[3]_i_1_n_0 ;
  wire \rem_2[4]_i_1_n_0 ;
  wire \rem_2[5]_i_1_n_0 ;
  wire \rem_2[6]_i_1_n_0 ;
  wire \rem_2[6]_i_2_n_0 ;
  wire \rem_2[6]_i_3_n_0 ;
  wire \rem_2[6]_i_4_n_0 ;
  wire \rem_2[7]_i_2_n_0 ;
  wire \rem_2[7]_i_3_n_0 ;
  wire \rem_2[7]_i_4_n_0 ;
  wire \rem_2[7]_i_5_n_0 ;
  wire \rem_2[8]_i_2_n_0 ;
  wire \rem_2[8]_i_3_n_0 ;
  wire \rem_2[8]_i_4_n_0 ;
  wire \rem_2[8]_i_5_n_0 ;
  wire \rem_2_reg[7]_i_1_n_0 ;
  wire rst_n;
  wire rst_n_0;
  wire [0:0]s_axis_tvalid;
  wire [17:0]sq_5;
  wire sq_50;
  wire \sq_5[12]_i_2_n_0 ;
  wire \sq_5[12]_i_3_n_0 ;
  wire \sq_5[12]_i_4_n_0 ;
  wire \sq_5[16]_i_2_n_0 ;
  wire \sq_5[16]_i_3_n_0 ;
  wire \sq_5[8]_i_2_n_0 ;
  wire \sq_5[8]_i_3_n_0 ;
  wire \sq_5[8]_i_4_n_0 ;
  wire \sq_5_reg[12]_i_1_n_0 ;
  wire \sq_5_reg[12]_i_1_n_4 ;
  wire \sq_5_reg[12]_i_1_n_5 ;
  wire \sq_5_reg[12]_i_1_n_6 ;
  wire \sq_5_reg[12]_i_1_n_7 ;
  wire \sq_5_reg[16]_i_1_n_0 ;
  wire \sq_5_reg[16]_i_1_n_4 ;
  wire \sq_5_reg[16]_i_1_n_5 ;
  wire \sq_5_reg[16]_i_1_n_6 ;
  wire \sq_5_reg[16]_i_1_n_7 ;
  wire \sq_5_reg[17]_i_1_n_7 ;
  wire \sq_5_reg[8]_i_1_n_0 ;
  wire \sq_5_reg[8]_i_1_n_4 ;
  wire \sq_5_reg[8]_i_1_n_5 ;
  wire \sq_5_reg[8]_i_1_n_6 ;
  wire \sq_5_reg[8]_i_1_n_7 ;
  wire [24:4]t1_6;
  wire t1_60;
  wire \t1_6[12]_i_2_n_0 ;
  wire \t1_6[12]_i_3_n_0 ;
  wire \t1_6[12]_i_4_n_0 ;
  wire \t1_6[12]_i_5_n_0 ;
  wire \t1_6[12]_i_6_n_0 ;
  wire \t1_6[12]_i_7_n_0 ;
  wire \t1_6[12]_i_8_n_0 ;
  wire \t1_6[12]_i_9_n_0 ;
  wire \t1_6[16]_i_2_n_0 ;
  wire \t1_6[16]_i_3_n_0 ;
  wire \t1_6[16]_i_4_n_0 ;
  wire \t1_6[16]_i_5_n_0 ;
  wire \t1_6[16]_i_6_n_0 ;
  wire \t1_6[16]_i_7_n_0 ;
  wire \t1_6[16]_i_8_n_0 ;
  wire \t1_6[16]_i_9_n_0 ;
  wire \t1_6[20]_i_2_n_0 ;
  wire \t1_6[20]_i_3_n_0 ;
  wire \t1_6[20]_i_4_n_0 ;
  wire \t1_6[20]_i_5_n_0 ;
  wire \t1_6[20]_i_6_n_0 ;
  wire \t1_6[20]_i_7_n_0 ;
  wire \t1_6[20]_i_8_n_0 ;
  wire \t1_6[20]_i_9_n_0 ;
  wire \t1_6[24]_i_2_n_0 ;
  wire \t1_6[24]_i_3_n_0 ;
  wire \t1_6[24]_i_4_n_0 ;
  wire \t1_6[24]_i_5_n_0 ;
  wire \t1_6[24]_i_6_n_0 ;
  wire \t1_6[8]_i_2_n_0 ;
  wire \t1_6[8]_i_3_n_0 ;
  wire \t1_6[8]_i_4_n_0 ;
  wire \t1_6[8]_i_5_n_0 ;
  wire \t1_6_reg[12]_i_1_n_0 ;
  wire \t1_6_reg[12]_i_1_n_4 ;
  wire \t1_6_reg[12]_i_1_n_5 ;
  wire \t1_6_reg[12]_i_1_n_6 ;
  wire \t1_6_reg[12]_i_1_n_7 ;
  wire \t1_6_reg[16]_i_1_n_0 ;
  wire \t1_6_reg[16]_i_1_n_4 ;
  wire \t1_6_reg[16]_i_1_n_5 ;
  wire \t1_6_reg[16]_i_1_n_6 ;
  wire \t1_6_reg[16]_i_1_n_7 ;
  wire \t1_6_reg[20]_i_1_n_0 ;
  wire \t1_6_reg[20]_i_1_n_4 ;
  wire \t1_6_reg[20]_i_1_n_5 ;
  wire \t1_6_reg[20]_i_1_n_6 ;
  wire \t1_6_reg[20]_i_1_n_7 ;
  wire \t1_6_reg[24]_i_1_n_0 ;
  wire \t1_6_reg[24]_i_1_n_5 ;
  wire \t1_6_reg[24]_i_1_n_6 ;
  wire \t1_6_reg[24]_i_1_n_7 ;
  wire \t1_6_reg[8]_i_1_n_0 ;
  wire \t1_6_reg[8]_i_1_n_4 ;
  wire \t1_6_reg[8]_i_1_n_5 ;
  wire \t1_6_reg[8]_i_1_n_6 ;
  wire [21:4]t2_6;
  wire \t2_6[10]_i_2_n_0 ;
  wire \t2_6[10]_i_3_n_0 ;
  wire \t2_6[10]_i_4_n_0 ;
  wire \t2_6[10]_i_5_n_0 ;
  wire \t2_6[14]_i_2_n_0 ;
  wire \t2_6[14]_i_3_n_0 ;
  wire \t2_6[14]_i_4_n_0 ;
  wire \t2_6[14]_i_5_n_0 ;
  wire \t2_6[18]_i_2_n_0 ;
  wire \t2_6[18]_i_3_n_0 ;
  wire \t2_6[18]_i_4_n_0 ;
  wire \t2_6[18]_i_5_n_0 ;
  wire \t2_6[21]_i_2_n_0 ;
  wire \t2_6[21]_i_3_n_0 ;
  wire \t2_6[21]_i_4_n_0 ;
  wire \t2_6[6]_i_2_n_0 ;
  wire \t2_6[6]_i_3_n_0 ;
  wire \t2_6[6]_i_4_n_0 ;
  wire \t2_6_reg[10]_i_1_n_0 ;
  wire \t2_6_reg[10]_i_1_n_4 ;
  wire \t2_6_reg[10]_i_1_n_5 ;
  wire \t2_6_reg[10]_i_1_n_6 ;
  wire \t2_6_reg[10]_i_1_n_7 ;
  wire \t2_6_reg[14]_i_1_n_0 ;
  wire \t2_6_reg[14]_i_1_n_4 ;
  wire \t2_6_reg[14]_i_1_n_5 ;
  wire \t2_6_reg[14]_i_1_n_6 ;
  wire \t2_6_reg[14]_i_1_n_7 ;
  wire \t2_6_reg[18]_i_1_n_0 ;
  wire \t2_6_reg[18]_i_1_n_4 ;
  wire \t2_6_reg[18]_i_1_n_5 ;
  wire \t2_6_reg[18]_i_1_n_6 ;
  wire \t2_6_reg[18]_i_1_n_7 ;
  wire \t2_6_reg[21]_i_1_n_5 ;
  wire \t2_6_reg[21]_i_1_n_6 ;
  wire \t2_6_reg[21]_i_1_n_7 ;
  wire \t2_6_reg[6]_i_1_n_0 ;
  wire \t2_6_reg[6]_i_1_n_4 ;
  wire \t2_6_reg[6]_i_1_n_5 ;
  wire \t2_6_reg[6]_i_1_n_6 ;
  wire u_30;
  wire \u_3[3]_i_2_n_0 ;
  wire \u_3[3]_i_3_n_0 ;
  wire \u_3[3]_i_4_n_0 ;
  wire \u_3[3]_i_5_n_0 ;
  wire \u_3[3]_i_6_n_0 ;
  wire \u_3[3]_i_7_n_0 ;
  wire \u_3[7]_i_3_n_0 ;
  wire \u_3[7]_i_4_n_0 ;
  wire \u_3[7]_i_5_n_0 ;
  wire \u_3[7]_i_6_n_0 ;
  wire \u_3[7]_i_7_n_0 ;
  wire \u_3[8]_i_2_n_0 ;
  wire \u_3_reg[3]_i_1_n_0 ;
  wire \u_3_reg[3]_i_1_n_4 ;
  wire \u_3_reg[3]_i_1_n_5 ;
  wire \u_3_reg[3]_i_1_n_6 ;
  wire \u_3_reg[3]_i_1_n_7 ;
  wire \u_3_reg[7]_i_1_n_0 ;
  wire \u_3_reg[7]_i_1_n_4 ;
  wire \u_3_reg[7]_i_1_n_5 ;
  wire \u_3_reg[7]_i_1_n_6 ;
  wire \u_3_reg[7]_i_1_n_7 ;
  wire \u_3_reg[8]_i_1_n_7 ;
  wire \u_3_reg_n_0_[0] ;
  wire \u_3_reg_n_0_[1] ;
  wire \u_3_reg_n_0_[2] ;
  wire \u_3_reg_n_0_[3] ;
  wire \u_3_reg_n_0_[4] ;
  wire [3:0]uh;
  wire vld_1;
  wire vld_2;
  wire vld_3;
  wire vld_4;
  wire vld_5;
  wire vld_6;
  wire vld_7;
  wire vld_8;
  wire vld_i0;
  wire [1:1]z_1;
  wire [3:0]z_2;
  wire \z_2[0]_i_1_n_0 ;
  wire \z_2[1]_i_1_n_0 ;
  wire [4:0]z_3;
  wire \z_3[0]_i_2_n_0 ;
  wire [4:0]z_4;
  wire [4:0]z_5;
  wire [4:0]z_6;
  wire [4:0]z_7;
  wire zero_1;
  wire zero_1_reg_0;
  wire zero_2;
  wire zero_2_i_1_n_0;
  wire zero_3;
  wire zero_3_i_1_n_0;
  wire zero_4;
  wire zero_4_i_1_n_0;
  wire zero_5;
  wire zero_5_i_1_n_0;
  wire zero_6;
  wire zero_6_i_1_n_0;
  wire zero_7;
  wire zero_7_i_1_n_0;
  wire zero_8;
  wire zero_8_i_1_n_0;
  wire [1:0]zf_8;
  wire [2:0]\NLW_acc_reg[0]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_acc_reg[12]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_acc_reg[16]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_acc_reg[20]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_acc_reg[24]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_acc_reg[24]_i_1_O_UNCONNECTED ;
  wire [2:0]\NLW_acc_reg[4]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_acc_reg[8]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_hl_4_reg[3]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_hl_4_reg[7]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_hl_4_reg[8]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_hl_4_reg[8]_i_1_O_UNCONNECTED ;
  wire [2:0]\NLW_l_7_reg[11]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_l_7_reg[15]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_l_7_reg[16]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_l_7_reg[16]_i_1_O_UNCONNECTED ;
  wire [2:0]\NLW_l_7_reg[3]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_l_7_reg[3]_i_2_CO_UNCONNECTED ;
  wire [3:0]\NLW_l_7_reg[3]_i_2_O_UNCONNECTED ;
  wire [2:0]\NLW_l_7_reg[7]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_sq_5_reg[12]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_sq_5_reg[16]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_sq_5_reg[17]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_sq_5_reg[17]_i_1_O_UNCONNECTED ;
  wire [2:0]\NLW_sq_5_reg[8]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_t1_6_reg[12]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_t1_6_reg[16]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_t1_6_reg[20]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_t1_6_reg[24]_i_1_CO_UNCONNECTED ;
  wire [3:3]\NLW_t1_6_reg[24]_i_1_O_UNCONNECTED ;
  wire [2:0]\NLW_t1_6_reg[8]_i_1_CO_UNCONNECTED ;
  wire [0:0]\NLW_t1_6_reg[8]_i_1_O_UNCONNECTED ;
  wire [2:0]\NLW_t2_6_reg[10]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_t2_6_reg[14]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_t2_6_reg[18]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_t2_6_reg[21]_i_1_CO_UNCONNECTED ;
  wire [3:3]\NLW_t2_6_reg[21]_i_1_O_UNCONNECTED ;
  wire [2:0]\NLW_t2_6_reg[6]_i_1_CO_UNCONNECTED ;
  wire [0:0]\NLW_t2_6_reg[6]_i_1_O_UNCONNECTED ;
  wire [2:0]\NLW_u_3_reg[3]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_u_3_reg[7]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_u_3_reg[8]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_u_3_reg[8]_i_1_O_UNCONNECTED ;

  LUT6 #(
    .INIT(64'hFFFFFFFFFFFEFEFE)) 
    \FSM_onehot_state[6]_i_1 
       (.I0(\FSM_onehot_state_reg[0] ),
        .I1(\FSM_onehot_state_reg[0]_0 ),
        .I2(\FSM_onehot_state_reg[0]_1 ),
        .I3(acc0),
        .I4(e_last__0),
        .I5(\FSM_onehot_state_reg[0]_2 ),
        .O(s_axis_tvalid));
  LUT4 #(
    .INIT(16'hFE00)) 
    \acc[0]_i_1 
       (.I0(\g_on.v2 ),
        .I1(iexp_vld),
        .I2(pla_vld),
        .I3(\acc_reg[0] [1]),
        .O(acc0));
  LUT6 #(
    .INIT(64'h001DFF1DFFE200E2)) 
    \acc[0]_i_3 
       (.I0(\acc_reg[3]_5 ),
        .I1(\g_on.v2 ),
        .I2(\acc_reg[3]_6 ),
        .I3(iexp_vld),
        .I4(iexp_e[3]),
        .I5(out[3]),
        .O(\acc[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h001DFF1DFFE200E2)) 
    \acc[0]_i_4 
       (.I0(\acc_reg[3]_3 ),
        .I1(\g_on.v2 ),
        .I2(\acc_reg[3]_4 ),
        .I3(iexp_vld),
        .I4(iexp_e[2]),
        .I5(out[2]),
        .O(\acc[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h001DFF1DFFE200E2)) 
    \acc[0]_i_5 
       (.I0(\acc_reg[3]_1 ),
        .I1(\g_on.v2 ),
        .I2(\acc_reg[3]_2 ),
        .I3(iexp_vld),
        .I4(iexp_e[1]),
        .I5(out[1]),
        .O(\acc[0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h001DFF1DFFE200E2)) 
    \acc[0]_i_6 
       (.I0(\acc_reg[3] ),
        .I1(\g_on.v2 ),
        .I2(\acc_reg[3]_0 ),
        .I3(iexp_vld),
        .I4(iexp_e[0]),
        .I5(out[0]),
        .O(\acc[0]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h001DFF1DFFE200E2)) 
    \acc[12]_i_2 
       (.I0(\acc_reg[15]_5 ),
        .I1(\g_on.v2 ),
        .I2(\acc_reg[15]_6 ),
        .I3(iexp_vld),
        .I4(iexp_e[15]),
        .I5(out[15]),
        .O(\acc[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h001DFF1DFFE200E2)) 
    \acc[12]_i_3 
       (.I0(\acc_reg[15]_3 ),
        .I1(\g_on.v2 ),
        .I2(\acc_reg[15]_4 ),
        .I3(iexp_vld),
        .I4(iexp_e[14]),
        .I5(out[14]),
        .O(\acc[12]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h001DFF1DFFE200E2)) 
    \acc[12]_i_4 
       (.I0(\acc_reg[15]_1 ),
        .I1(\g_on.v2 ),
        .I2(\acc_reg[15]_2 ),
        .I3(iexp_vld),
        .I4(iexp_e[13]),
        .I5(out[13]),
        .O(\acc[12]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h001DFF1DFFE200E2)) 
    \acc[12]_i_5 
       (.I0(\acc_reg[15] ),
        .I1(\g_on.v2 ),
        .I2(\acc_reg[15]_0 ),
        .I3(iexp_vld),
        .I4(iexp_e[12]),
        .I5(out[12]),
        .O(\acc[12]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h001DFF1DFFE200E2)) 
    \acc[16]_i_2 
       (.I0(\acc_reg[19]_0 ),
        .I1(\g_on.v2 ),
        .I2(\acc_reg[19]_1 ),
        .I3(iexp_vld),
        .I4(iexp_e[16]),
        .I5(out[16]),
        .O(\acc[16]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h001DFF1DFFE200E2)) 
    \acc[4]_i_2 
       (.I0(\acc_reg[7]_5 ),
        .I1(\g_on.v2 ),
        .I2(\acc_reg[7]_6 ),
        .I3(iexp_vld),
        .I4(iexp_e[7]),
        .I5(out[7]),
        .O(\acc[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h001DFF1DFFE200E2)) 
    \acc[4]_i_3 
       (.I0(\acc_reg[7]_3 ),
        .I1(\g_on.v2 ),
        .I2(\acc_reg[7]_4 ),
        .I3(iexp_vld),
        .I4(iexp_e[6]),
        .I5(out[6]),
        .O(\acc[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h001DFF1DFFE200E2)) 
    \acc[4]_i_4 
       (.I0(\acc_reg[7]_1 ),
        .I1(\g_on.v2 ),
        .I2(\acc_reg[7]_2 ),
        .I3(iexp_vld),
        .I4(iexp_e[5]),
        .I5(out[5]),
        .O(\acc[4]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h001DFF1DFFE200E2)) 
    \acc[4]_i_5 
       (.I0(\acc_reg[7] ),
        .I1(\g_on.v2 ),
        .I2(\acc_reg[7]_0 ),
        .I3(iexp_vld),
        .I4(iexp_e[4]),
        .I5(out[4]),
        .O(\acc[4]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h001DFF1DFFE200E2)) 
    \acc[8]_i_2 
       (.I0(\acc_reg[11]_5 ),
        .I1(\g_on.v2 ),
        .I2(\acc_reg[11]_6 ),
        .I3(iexp_vld),
        .I4(iexp_e[11]),
        .I5(out[11]),
        .O(\acc[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h001DFF1DFFE200E2)) 
    \acc[8]_i_3 
       (.I0(\acc_reg[11]_3 ),
        .I1(\g_on.v2 ),
        .I2(\acc_reg[11]_4 ),
        .I3(iexp_vld),
        .I4(iexp_e[10]),
        .I5(out[10]),
        .O(\acc[8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h001DFF1DFFE200E2)) 
    \acc[8]_i_4 
       (.I0(\acc_reg[11]_1 ),
        .I1(\g_on.v2 ),
        .I2(\acc_reg[11]_2 ),
        .I3(iexp_vld),
        .I4(iexp_e[9]),
        .I5(out[9]),
        .O(\acc[8]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h001DFF1DFFE200E2)) 
    \acc[8]_i_5 
       (.I0(\acc_reg[11] ),
        .I1(\g_on.v2 ),
        .I2(\acc_reg[11]_0 ),
        .I3(iexp_vld),
        .I4(iexp_e[8]),
        .I5(out[8]),
        .O(\acc[8]_i_5_n_0 ));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \acc_reg[0]_i_2 
       (.CI(1'b0),
        .CO({\acc_reg[0]_i_2_n_0 ,\NLW_acc_reg[0]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(e_q[3:0]),
        .O(\e_q_reg[3]_0 ),
        .S({\acc[0]_i_3_n_0 ,\acc[0]_i_4_n_0 ,\acc[0]_i_5_n_0 ,\acc[0]_i_6_n_0 }));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \acc_reg[12]_i_1 
       (.CI(\acc_reg[8]_i_1_n_0 ),
        .CO({\acc_reg[12]_i_1_n_0 ,\NLW_acc_reg[12]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(e_q[15:12]),
        .O(\e_q_reg[15]_0 ),
        .S({\acc[12]_i_2_n_0 ,\acc[12]_i_3_n_0 ,\acc[12]_i_4_n_0 ,\acc[12]_i_5_n_0 }));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \acc_reg[16]_i_1 
       (.CI(\acc_reg[12]_i_1_n_0 ),
        .CO({\acc_reg[16]_i_1_n_0 ,\NLW_acc_reg[16]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,e_q[16]}),
        .O(\acc_reg[19] ),
        .S({out[19:17],\acc[16]_i_2_n_0 }));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \acc_reg[20]_i_1 
       (.CI(\acc_reg[16]_i_1_n_0 ),
        .CO({\acc_reg[20]_i_1_n_0 ,\NLW_acc_reg[20]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\acc_reg[23] ),
        .S(out[23:20]));
  CARRY4 \acc_reg[24]_i_1 
       (.CI(\acc_reg[20]_i_1_n_0 ),
        .CO(\NLW_acc_reg[24]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_acc_reg[24]_i_1_O_UNCONNECTED [3:1],\acc_reg[24] }),
        .S({1'b0,1'b0,1'b0,out[24]}));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \acc_reg[4]_i_1 
       (.CI(\acc_reg[0]_i_2_n_0 ),
        .CO({\acc_reg[4]_i_1_n_0 ,\NLW_acc_reg[4]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(e_q[7:4]),
        .O(\e_q_reg[7]_0 ),
        .S({\acc[4]_i_2_n_0 ,\acc[4]_i_3_n_0 ,\acc[4]_i_4_n_0 ,\acc[4]_i_5_n_0 }));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \acc_reg[8]_i_1 
       (.CI(\acc_reg[4]_i_1_n_0 ),
        .CO({\acc_reg[8]_i_1_n_0 ,\NLW_acc_reg[8]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(e_q[11:8]),
        .O(\e_q_reg[11]_0 ),
        .S({\acc[8]_i_2_n_0 ,\acc[8]_i_3_n_0 ,\acc[8]_i_4_n_0 ,\acc[8]_i_5_n_0 }));
  LUT1 #(
    .INIT(2'h1)) 
    busy_i_1
       (.I0(rst_n),
        .O(rst_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    \c1[0]_i_1 
       (.I0(e_q[0]),
        .I1(\acc_reg[0] [0]),
        .I2(\c1_reg[16] [0]),
        .O(\FSM_onehot_state_reg[1] [0]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[0]_i_2 
       (.I0(iexp_e[0]),
        .I1(iexp_vld),
        .I2(\acc_reg[3]_0 ),
        .I3(\g_on.v2 ),
        .I4(\acc_reg[3] ),
        .O(e_q[0]));
  LUT3 #(
    .INIT(8'hB8)) 
    \c1[10]_i_1 
       (.I0(e_q[10]),
        .I1(\acc_reg[0] [0]),
        .I2(\c1_reg[16] [10]),
        .O(\FSM_onehot_state_reg[1] [10]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[10]_i_2 
       (.I0(iexp_e[10]),
        .I1(iexp_vld),
        .I2(\acc_reg[11]_4 ),
        .I3(\g_on.v2 ),
        .I4(\acc_reg[11]_3 ),
        .O(e_q[10]));
  LUT3 #(
    .INIT(8'hB8)) 
    \c1[11]_i_1 
       (.I0(e_q[11]),
        .I1(\acc_reg[0] [0]),
        .I2(\c1_reg[16] [11]),
        .O(\FSM_onehot_state_reg[1] [11]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[11]_i_2 
       (.I0(iexp_e[11]),
        .I1(iexp_vld),
        .I2(\acc_reg[11]_6 ),
        .I3(\g_on.v2 ),
        .I4(\acc_reg[11]_5 ),
        .O(e_q[11]));
  LUT3 #(
    .INIT(8'hB8)) 
    \c1[12]_i_1 
       (.I0(e_q[12]),
        .I1(\acc_reg[0] [0]),
        .I2(\c1_reg[16] [12]),
        .O(\FSM_onehot_state_reg[1] [12]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[12]_i_2 
       (.I0(iexp_e[12]),
        .I1(iexp_vld),
        .I2(\acc_reg[15]_0 ),
        .I3(\g_on.v2 ),
        .I4(\acc_reg[15] ),
        .O(e_q[12]));
  LUT3 #(
    .INIT(8'hB8)) 
    \c1[13]_i_1 
       (.I0(e_q[13]),
        .I1(\acc_reg[0] [0]),
        .I2(\c1_reg[16] [13]),
        .O(\FSM_onehot_state_reg[1] [13]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[13]_i_2 
       (.I0(iexp_e[13]),
        .I1(iexp_vld),
        .I2(\acc_reg[15]_2 ),
        .I3(\g_on.v2 ),
        .I4(\acc_reg[15]_1 ),
        .O(e_q[13]));
  LUT3 #(
    .INIT(8'hB8)) 
    \c1[14]_i_1 
       (.I0(e_q[14]),
        .I1(\acc_reg[0] [0]),
        .I2(\c1_reg[16] [14]),
        .O(\FSM_onehot_state_reg[1] [14]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[14]_i_2 
       (.I0(iexp_e[14]),
        .I1(iexp_vld),
        .I2(\acc_reg[15]_4 ),
        .I3(\g_on.v2 ),
        .I4(\acc_reg[15]_3 ),
        .O(e_q[14]));
  LUT3 #(
    .INIT(8'hB8)) 
    \c1[15]_i_1 
       (.I0(e_q[15]),
        .I1(\acc_reg[0] [0]),
        .I2(\c1_reg[16] [15]),
        .O(\FSM_onehot_state_reg[1] [15]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[15]_i_2 
       (.I0(iexp_e[15]),
        .I1(iexp_vld),
        .I2(\acc_reg[15]_6 ),
        .I3(\g_on.v2 ),
        .I4(\acc_reg[15]_5 ),
        .O(e_q[15]));
  LUT3 #(
    .INIT(8'hB8)) 
    \c1[16]_i_1 
       (.I0(e_q[16]),
        .I1(\acc_reg[0] [0]),
        .I2(\c1_reg[16] [16]),
        .O(\FSM_onehot_state_reg[1] [16]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[16]_i_2 
       (.I0(iexp_e[16]),
        .I1(iexp_vld),
        .I2(\acc_reg[19]_1 ),
        .I3(\g_on.v2 ),
        .I4(\acc_reg[19]_0 ),
        .O(e_q[16]));
  LUT3 #(
    .INIT(8'hB8)) 
    \c1[1]_i_1 
       (.I0(e_q[1]),
        .I1(\acc_reg[0] [0]),
        .I2(\c1_reg[16] [1]),
        .O(\FSM_onehot_state_reg[1] [1]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[1]_i_2 
       (.I0(iexp_e[1]),
        .I1(iexp_vld),
        .I2(\acc_reg[3]_2 ),
        .I3(\g_on.v2 ),
        .I4(\acc_reg[3]_1 ),
        .O(e_q[1]));
  LUT3 #(
    .INIT(8'hB8)) 
    \c1[2]_i_1 
       (.I0(e_q[2]),
        .I1(\acc_reg[0] [0]),
        .I2(\c1_reg[16] [2]),
        .O(\FSM_onehot_state_reg[1] [2]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[2]_i_2 
       (.I0(iexp_e[2]),
        .I1(iexp_vld),
        .I2(\acc_reg[3]_4 ),
        .I3(\g_on.v2 ),
        .I4(\acc_reg[3]_3 ),
        .O(e_q[2]));
  LUT3 #(
    .INIT(8'hB8)) 
    \c1[3]_i_1 
       (.I0(e_q[3]),
        .I1(\acc_reg[0] [0]),
        .I2(\c1_reg[16] [3]),
        .O(\FSM_onehot_state_reg[1] [3]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[3]_i_2 
       (.I0(iexp_e[3]),
        .I1(iexp_vld),
        .I2(\acc_reg[3]_6 ),
        .I3(\g_on.v2 ),
        .I4(\acc_reg[3]_5 ),
        .O(e_q[3]));
  LUT3 #(
    .INIT(8'hB8)) 
    \c1[4]_i_1 
       (.I0(e_q[4]),
        .I1(\acc_reg[0] [0]),
        .I2(\c1_reg[16] [4]),
        .O(\FSM_onehot_state_reg[1] [4]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[4]_i_2 
       (.I0(iexp_e[4]),
        .I1(iexp_vld),
        .I2(\acc_reg[7]_0 ),
        .I3(\g_on.v2 ),
        .I4(\acc_reg[7] ),
        .O(e_q[4]));
  LUT3 #(
    .INIT(8'hB8)) 
    \c1[5]_i_1 
       (.I0(e_q[5]),
        .I1(\acc_reg[0] [0]),
        .I2(\c1_reg[16] [5]),
        .O(\FSM_onehot_state_reg[1] [5]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[5]_i_2 
       (.I0(iexp_e[5]),
        .I1(iexp_vld),
        .I2(\acc_reg[7]_2 ),
        .I3(\g_on.v2 ),
        .I4(\acc_reg[7]_1 ),
        .O(e_q[5]));
  LUT3 #(
    .INIT(8'hB8)) 
    \c1[6]_i_1 
       (.I0(e_q[6]),
        .I1(\acc_reg[0] [0]),
        .I2(\c1_reg[16] [6]),
        .O(\FSM_onehot_state_reg[1] [6]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[6]_i_2 
       (.I0(iexp_e[6]),
        .I1(iexp_vld),
        .I2(\acc_reg[7]_4 ),
        .I3(\g_on.v2 ),
        .I4(\acc_reg[7]_3 ),
        .O(e_q[6]));
  LUT3 #(
    .INIT(8'hB8)) 
    \c1[7]_i_1 
       (.I0(e_q[7]),
        .I1(\acc_reg[0] [0]),
        .I2(\c1_reg[16] [7]),
        .O(\FSM_onehot_state_reg[1] [7]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[7]_i_2 
       (.I0(iexp_e[7]),
        .I1(iexp_vld),
        .I2(\acc_reg[7]_6 ),
        .I3(\g_on.v2 ),
        .I4(\acc_reg[7]_5 ),
        .O(e_q[7]));
  LUT3 #(
    .INIT(8'hB8)) 
    \c1[8]_i_1 
       (.I0(e_q[8]),
        .I1(\acc_reg[0] [0]),
        .I2(\c1_reg[16] [8]),
        .O(\FSM_onehot_state_reg[1] [8]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[8]_i_2 
       (.I0(iexp_e[8]),
        .I1(iexp_vld),
        .I2(\acc_reg[11]_0 ),
        .I3(\g_on.v2 ),
        .I4(\acc_reg[11] ),
        .O(e_q[8]));
  LUT3 #(
    .INIT(8'hB8)) 
    \c1[9]_i_1 
       (.I0(e_q[9]),
        .I1(\acc_reg[0] [0]),
        .I2(\c1_reg[16] [9]),
        .O(\FSM_onehot_state_reg[1] [9]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[9]_i_2 
       (.I0(iexp_e[9]),
        .I1(iexp_vld),
        .I2(\acc_reg[11]_2 ),
        .I3(\g_on.v2 ),
        .I4(\acc_reg[11]_1 ),
        .O(e_q[9]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \e_q[0]_i_1 
       (.I0(ls_8[3]),
        .I1(ls_8[1]),
        .I2(zf_8[0]),
        .I3(ls_8[2]),
        .I4(zf_8[1]),
        .I5(ls_8[0]),
        .O(p_1_in[0]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \e_q[10]_i_1 
       (.I0(ls_8[13]),
        .I1(ls_8[11]),
        .I2(zf_8[0]),
        .I3(ls_8[12]),
        .I4(zf_8[1]),
        .I5(ls_8[10]),
        .O(p_1_in[10]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \e_q[11]_i_1 
       (.I0(ls_8[14]),
        .I1(ls_8[12]),
        .I2(zf_8[0]),
        .I3(ls_8[13]),
        .I4(zf_8[1]),
        .I5(ls_8[11]),
        .O(p_1_in[11]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \e_q[12]_i_1 
       (.I0(ls_8[15]),
        .I1(ls_8[13]),
        .I2(zf_8[0]),
        .I3(ls_8[14]),
        .I4(zf_8[1]),
        .I5(ls_8[12]),
        .O(p_1_in[12]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \e_q[13]_i_1 
       (.I0(ls_8[16]),
        .I1(ls_8[14]),
        .I2(zf_8[0]),
        .I3(ls_8[15]),
        .I4(zf_8[1]),
        .I5(ls_8[13]),
        .O(p_1_in[13]));
  LUT3 #(
    .INIT(8'hA8)) 
    \e_q[14]_i_1 
       (.I0(vld_8),
        .I1(ovf_8),
        .I2(zero_8),
        .O(\e_q[14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \e_q[14]_i_2 
       (.I0(ls_8[15]),
        .I1(zf_8[0]),
        .I2(ls_8[16]),
        .I3(zf_8[1]),
        .I4(ls_8[14]),
        .O(p_1_in[14]));
  LUT6 #(
    .INIT(64'h0000000010111000)) 
    \e_q[15]_i_1__0 
       (.I0(ovf_8),
        .I1(zero_8),
        .I2(ls_8[16]),
        .I3(zf_8[0]),
        .I4(ls_8[15]),
        .I5(zf_8[1]),
        .O(\e_q[15]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCFCAAAAAAAA)) 
    \e_q[16]_i_1 
       (.I0(iexp_e[16]),
        .I1(ovf_8),
        .I2(\e_q[16]_i_2__0_n_0 ),
        .I3(zf_8[0]),
        .I4(zero_8),
        .I5(vld_8),
        .O(\e_q[16]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \e_q[16]_i_2__0 
       (.I0(ls_8[16]),
        .I1(zf_8[1]),
        .O(\e_q[16]_i_2__0_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \e_q[1]_i_1 
       (.I0(ls_8[4]),
        .I1(ls_8[2]),
        .I2(zf_8[0]),
        .I3(ls_8[3]),
        .I4(zf_8[1]),
        .I5(ls_8[1]),
        .O(p_1_in[1]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \e_q[2]_i_1 
       (.I0(ls_8[5]),
        .I1(ls_8[3]),
        .I2(zf_8[0]),
        .I3(ls_8[4]),
        .I4(zf_8[1]),
        .I5(ls_8[2]),
        .O(p_1_in[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \e_q[3]_i_1 
       (.I0(ls_8[6]),
        .I1(ls_8[4]),
        .I2(zf_8[0]),
        .I3(ls_8[5]),
        .I4(zf_8[1]),
        .I5(ls_8[3]),
        .O(p_1_in[3]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \e_q[4]_i_1 
       (.I0(ls_8[7]),
        .I1(ls_8[5]),
        .I2(zf_8[0]),
        .I3(ls_8[6]),
        .I4(zf_8[1]),
        .I5(ls_8[4]),
        .O(p_1_in[4]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \e_q[5]_i_1 
       (.I0(ls_8[8]),
        .I1(ls_8[6]),
        .I2(zf_8[0]),
        .I3(ls_8[7]),
        .I4(zf_8[1]),
        .I5(ls_8[5]),
        .O(p_1_in[5]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \e_q[6]_i_1 
       (.I0(ls_8[9]),
        .I1(ls_8[7]),
        .I2(zf_8[0]),
        .I3(ls_8[8]),
        .I4(zf_8[1]),
        .I5(ls_8[6]),
        .O(p_1_in[6]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \e_q[7]_i_1 
       (.I0(ls_8[10]),
        .I1(ls_8[8]),
        .I2(zf_8[0]),
        .I3(ls_8[9]),
        .I4(zf_8[1]),
        .I5(ls_8[7]),
        .O(p_1_in[7]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \e_q[8]_i_1 
       (.I0(ls_8[11]),
        .I1(ls_8[9]),
        .I2(zf_8[0]),
        .I3(ls_8[10]),
        .I4(zf_8[1]),
        .I5(ls_8[8]),
        .O(p_1_in[8]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \e_q[9]_i_1 
       (.I0(ls_8[12]),
        .I1(ls_8[10]),
        .I2(zf_8[0]),
        .I3(ls_8[11]),
        .I4(zf_8[1]),
        .I5(ls_8[9]),
        .O(p_1_in[9]));
  FDRE \e_q_reg[0] 
       (.C(clk),
        .CE(vld_8),
        .D(p_1_in[0]),
        .Q(iexp_e[0]),
        .R(\e_q[14]_i_1_n_0 ));
  FDRE \e_q_reg[10] 
       (.C(clk),
        .CE(vld_8),
        .D(p_1_in[10]),
        .Q(iexp_e[10]),
        .R(\e_q[14]_i_1_n_0 ));
  FDRE \e_q_reg[11] 
       (.C(clk),
        .CE(vld_8),
        .D(p_1_in[11]),
        .Q(iexp_e[11]),
        .R(\e_q[14]_i_1_n_0 ));
  FDRE \e_q_reg[12] 
       (.C(clk),
        .CE(vld_8),
        .D(p_1_in[12]),
        .Q(iexp_e[12]),
        .R(\e_q[14]_i_1_n_0 ));
  FDRE \e_q_reg[13] 
       (.C(clk),
        .CE(vld_8),
        .D(p_1_in[13]),
        .Q(iexp_e[13]),
        .R(\e_q[14]_i_1_n_0 ));
  FDRE \e_q_reg[14] 
       (.C(clk),
        .CE(vld_8),
        .D(p_1_in[14]),
        .Q(iexp_e[14]),
        .R(\e_q[14]_i_1_n_0 ));
  FDRE \e_q_reg[15] 
       (.C(clk),
        .CE(vld_8),
        .D(\e_q[15]_i_1__0_n_0 ),
        .Q(iexp_e[15]),
        .R(1'b0));
  FDRE \e_q_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(\e_q[16]_i_1_n_0 ),
        .Q(iexp_e[16]),
        .R(1'b0));
  FDRE \e_q_reg[1] 
       (.C(clk),
        .CE(vld_8),
        .D(p_1_in[1]),
        .Q(iexp_e[1]),
        .R(\e_q[14]_i_1_n_0 ));
  FDRE \e_q_reg[2] 
       (.C(clk),
        .CE(vld_8),
        .D(p_1_in[2]),
        .Q(iexp_e[2]),
        .R(\e_q[14]_i_1_n_0 ));
  FDRE \e_q_reg[3] 
       (.C(clk),
        .CE(vld_8),
        .D(p_1_in[3]),
        .Q(iexp_e[3]),
        .R(\e_q[14]_i_1_n_0 ));
  FDRE \e_q_reg[4] 
       (.C(clk),
        .CE(vld_8),
        .D(p_1_in[4]),
        .Q(iexp_e[4]),
        .R(\e_q[14]_i_1_n_0 ));
  FDRE \e_q_reg[5] 
       (.C(clk),
        .CE(vld_8),
        .D(p_1_in[5]),
        .Q(iexp_e[5]),
        .R(\e_q[14]_i_1_n_0 ));
  FDRE \e_q_reg[6] 
       (.C(clk),
        .CE(vld_8),
        .D(p_1_in[6]),
        .Q(iexp_e[6]),
        .R(\e_q[14]_i_1_n_0 ));
  FDRE \e_q_reg[7] 
       (.C(clk),
        .CE(vld_8),
        .D(p_1_in[7]),
        .Q(iexp_e[7]),
        .R(\e_q[14]_i_1_n_0 ));
  FDRE \e_q_reg[8] 
       (.C(clk),
        .CE(vld_8),
        .D(p_1_in[8]),
        .Q(iexp_e[8]),
        .R(\e_q[14]_i_1_n_0 ));
  FDRE \e_q_reg[9] 
       (.C(clk),
        .CE(vld_8),
        .D(p_1_in[9]),
        .Q(iexp_e[9]),
        .R(\e_q[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \hh_4[2]_i_1 
       (.I0(uh[1]),
        .I1(uh[0]),
        .O(\hh_4[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \hh_4[3]_i_1 
       (.I0(uh[0]),
        .I1(uh[1]),
        .I2(uh[2]),
        .O(\hh_4[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT4 #(
    .INIT(16'h2878)) 
    \hh_4[4]_i_1 
       (.I0(uh[0]),
        .I1(uh[3]),
        .I2(uh[2]),
        .I3(uh[1]),
        .O(\hh_4[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT4 #(
    .INIT(16'hB8C0)) 
    \hh_4[5]_i_1 
       (.I0(uh[0]),
        .I1(uh[2]),
        .I2(uh[1]),
        .I3(uh[3]),
        .O(\hh_4[5]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB0)) 
    \hh_4[6]_i_1 
       (.I0(uh[1]),
        .I1(uh[2]),
        .I2(uh[3]),
        .O(\hh_4[6]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \hh_4[7]_i_1 
       (.I0(uh[2]),
        .I1(uh[3]),
        .O(\hh_4[7]_i_1_n_0 ));
  FDRE \hh_4_reg[0] 
       (.C(clk),
        .CE(hh_40),
        .D(uh[0]),
        .Q(hh_4[0]),
        .R(1'b0));
  FDRE \hh_4_reg[2] 
       (.C(clk),
        .CE(hh_40),
        .D(\hh_4[2]_i_1_n_0 ),
        .Q(hh_4[2]),
        .R(1'b0));
  FDRE \hh_4_reg[3] 
       (.C(clk),
        .CE(hh_40),
        .D(\hh_4[3]_i_1_n_0 ),
        .Q(hh_4[3]),
        .R(1'b0));
  FDRE \hh_4_reg[4] 
       (.C(clk),
        .CE(hh_40),
        .D(\hh_4[4]_i_1_n_0 ),
        .Q(hh_4[4]),
        .R(1'b0));
  FDRE \hh_4_reg[5] 
       (.C(clk),
        .CE(hh_40),
        .D(\hh_4[5]_i_1_n_0 ),
        .Q(hh_4[5]),
        .R(1'b0));
  FDRE \hh_4_reg[6] 
       (.C(clk),
        .CE(hh_40),
        .D(\hh_4[6]_i_1_n_0 ),
        .Q(hh_4[6]),
        .R(1'b0));
  FDRE \hh_4_reg[7] 
       (.C(clk),
        .CE(hh_40),
        .D(\hh_4[7]_i_1_n_0 ),
        .Q(hh_4[7]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \hl_4[3]_i_2 
       (.I0(uh[1]),
        .I1(\u_3_reg_n_0_[2] ),
        .I2(uh[2]),
        .I3(\u_3_reg_n_0_[1] ),
        .I4(\u_3_reg_n_0_[0] ),
        .I5(uh[3]),
        .O(\hl_4[3]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h7888)) 
    \hl_4[3]_i_3 
       (.I0(uh[1]),
        .I1(\u_3_reg_n_0_[1] ),
        .I2(uh[2]),
        .I3(\u_3_reg_n_0_[0] ),
        .O(\hl_4[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \hl_4[3]_i_4 
       (.I0(\u_3_reg_n_0_[1] ),
        .I1(uh[0]),
        .O(\hl_4[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h5595AA6AAA6AAA6A)) 
    \hl_4[3]_i_5 
       (.I0(\hl_4[3]_i_2_n_0 ),
        .I1(\u_3_reg_n_0_[1] ),
        .I2(\u_3_reg_n_0_[0] ),
        .I3(\hl_4[3]_i_9_n_0 ),
        .I4(\u_3_reg_n_0_[3] ),
        .I5(uh[0]),
        .O(\hl_4[3]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \hl_4[3]_i_6 
       (.I0(\u_3_reg_n_0_[0] ),
        .I1(uh[2]),
        .I2(\u_3_reg_n_0_[1] ),
        .I3(uh[1]),
        .I4(uh[0]),
        .I5(\u_3_reg_n_0_[2] ),
        .O(\hl_4[3]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h7888)) 
    \hl_4[3]_i_7 
       (.I0(uh[0]),
        .I1(\u_3_reg_n_0_[1] ),
        .I2(uh[1]),
        .I3(\u_3_reg_n_0_[0] ),
        .O(\hl_4[3]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \hl_4[3]_i_8 
       (.I0(\u_3_reg_n_0_[0] ),
        .I1(uh[0]),
        .O(\hl_4[3]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \hl_4[3]_i_9 
       (.I0(uh[2]),
        .I1(uh[1]),
        .O(\hl_4[3]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \hl_4[7]_i_10 
       (.I0(uh[1]),
        .I1(\u_3_reg_n_0_[4] ),
        .I2(uh[2]),
        .I3(\u_3_reg_n_0_[3] ),
        .I4(uh[3]),
        .I5(\u_3_reg_n_0_[2] ),
        .O(\hl_4[7]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hF880808088000000)) 
    \hl_4[7]_i_11 
       (.I0(\u_3_reg_n_0_[2] ),
        .I1(uh[2]),
        .I2(uh[3]),
        .I3(uh[1]),
        .I4(\u_3_reg_n_0_[3] ),
        .I5(\u_3_reg_n_0_[1] ),
        .O(\hl_4[7]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \hl_4[7]_i_12 
       (.I0(uh[0]),
        .I1(\u_3_reg_n_0_[3] ),
        .I2(uh[2]),
        .I3(uh[1]),
        .I4(\u_3_reg_n_0_[0] ),
        .I5(\u_3_reg_n_0_[1] ),
        .O(\hl_4[7]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \hl_4[7]_i_13 
       (.I0(uh[1]),
        .I1(\u_3_reg_n_0_[3] ),
        .I2(uh[2]),
        .I3(\u_3_reg_n_0_[2] ),
        .I4(\u_3_reg_n_0_[1] ),
        .I5(uh[3]),
        .O(\hl_4[7]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hF880880080800000)) 
    \hl_4[7]_i_14 
       (.I0(\u_3_reg_n_0_[3] ),
        .I1(uh[2]),
        .I2(uh[3]),
        .I3(uh[1]),
        .I4(\u_3_reg_n_0_[2] ),
        .I5(\u_3_reg_n_0_[4] ),
        .O(\hl_4[7]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hF880808088000000)) 
    \hl_4[7]_i_15 
       (.I0(uh[2]),
        .I1(\u_3_reg_n_0_[1] ),
        .I2(uh[3]),
        .I3(uh[1]),
        .I4(\u_3_reg_n_0_[2] ),
        .I5(\u_3_reg_n_0_[0] ),
        .O(\hl_4[7]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hEE80A00080000000)) 
    \hl_4[7]_i_2 
       (.I0(\u_3_reg_n_0_[4] ),
        .I1(\u_3_reg_n_0_[2] ),
        .I2(uh[1]),
        .I3(uh[2]),
        .I4(uh[3]),
        .I5(\u_3_reg_n_0_[3] ),
        .O(\hl_4[7]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \hl_4[7]_i_3 
       (.I0(\hl_4[7]_i_10_n_0 ),
        .I1(\hl_4[7]_i_11_n_0 ),
        .O(\hl_4[7]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h8F0C)) 
    \hl_4[7]_i_4 
       (.I0(uh[0]),
        .I1(\u_3_reg_n_0_[4] ),
        .I2(\hl_4[7]_i_12_n_0 ),
        .I3(\hl_4[7]_i_13_n_0 ),
        .O(\hl_4[7]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h6999)) 
    \hl_4[7]_i_5 
       (.I0(\hl_4[7]_i_12_n_0 ),
        .I1(\hl_4[7]_i_13_n_0 ),
        .I2(\u_3_reg_n_0_[4] ),
        .I3(uh[0]),
        .O(\hl_4[7]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h1777808088000000)) 
    \hl_4[7]_i_6 
       (.I0(\u_3_reg_n_0_[3] ),
        .I1(uh[2]),
        .I2(uh[1]),
        .I3(\u_3_reg_n_0_[2] ),
        .I4(uh[3]),
        .I5(\u_3_reg_n_0_[4] ),
        .O(\hl_4[7]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h6A959595956A6A6A)) 
    \hl_4[7]_i_7 
       (.I0(\hl_4[7]_i_3_n_0 ),
        .I1(\u_3_reg_n_0_[3] ),
        .I2(uh[3]),
        .I3(\u_3_reg_n_0_[4] ),
        .I4(uh[2]),
        .I5(\hl_4[7]_i_14_n_0 ),
        .O(\hl_4[7]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hB2324DCD4DCDB232)) 
    \hl_4[7]_i_8 
       (.I0(\hl_4[7]_i_13_n_0 ),
        .I1(\hl_4[7]_i_12_n_0 ),
        .I2(\u_3_reg_n_0_[4] ),
        .I3(uh[0]),
        .I4(\hl_4[7]_i_10_n_0 ),
        .I5(\hl_4[7]_i_11_n_0 ),
        .O(\hl_4[7]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'h87787887)) 
    \hl_4[7]_i_9 
       (.I0(uh[0]),
        .I1(\u_3_reg_n_0_[4] ),
        .I2(\hl_4[7]_i_13_n_0 ),
        .I3(\hl_4[7]_i_12_n_0 ),
        .I4(\hl_4[7]_i_15_n_0 ),
        .O(\hl_4[7]_i_9_n_0 ));
  FDRE \hl_4_reg[0] 
       (.C(clk),
        .CE(hh_40),
        .D(\hl_4_reg[3]_i_1_n_7 ),
        .Q(hl_4[0]),
        .R(1'b0));
  FDRE \hl_4_reg[1] 
       (.C(clk),
        .CE(hh_40),
        .D(\hl_4_reg[3]_i_1_n_6 ),
        .Q(hl_4[1]),
        .R(1'b0));
  FDRE \hl_4_reg[2] 
       (.C(clk),
        .CE(hh_40),
        .D(\hl_4_reg[3]_i_1_n_5 ),
        .Q(hl_4[2]),
        .R(1'b0));
  FDRE \hl_4_reg[3] 
       (.C(clk),
        .CE(hh_40),
        .D(\hl_4_reg[3]_i_1_n_4 ),
        .Q(hl_4[3]),
        .R(1'b0));
  (* OPT_MODIFIED = "PROPCONST SWEEP" *) 
  CARRY4 \hl_4_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\hl_4_reg[3]_i_1_n_0 ,\NLW_hl_4_reg[3]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\hl_4[3]_i_2_n_0 ,\hl_4[3]_i_3_n_0 ,\hl_4[3]_i_4_n_0 ,1'b0}),
        .O({\hl_4_reg[3]_i_1_n_4 ,\hl_4_reg[3]_i_1_n_5 ,\hl_4_reg[3]_i_1_n_6 ,\hl_4_reg[3]_i_1_n_7 }),
        .S({\hl_4[3]_i_5_n_0 ,\hl_4[3]_i_6_n_0 ,\hl_4[3]_i_7_n_0 ,\hl_4[3]_i_8_n_0 }));
  FDRE \hl_4_reg[4] 
       (.C(clk),
        .CE(hh_40),
        .D(\hl_4_reg[7]_i_1_n_7 ),
        .Q(hl_4[4]),
        .R(1'b0));
  FDRE \hl_4_reg[5] 
       (.C(clk),
        .CE(hh_40),
        .D(\hl_4_reg[7]_i_1_n_6 ),
        .Q(hl_4[5]),
        .R(1'b0));
  FDRE \hl_4_reg[6] 
       (.C(clk),
        .CE(hh_40),
        .D(\hl_4_reg[7]_i_1_n_5 ),
        .Q(hl_4[6]),
        .R(1'b0));
  FDRE \hl_4_reg[7] 
       (.C(clk),
        .CE(hh_40),
        .D(\hl_4_reg[7]_i_1_n_4 ),
        .Q(hl_4[7]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \hl_4_reg[7]_i_1 
       (.CI(\hl_4_reg[3]_i_1_n_0 ),
        .CO({\hl_4_reg[7]_i_1_n_0 ,\NLW_hl_4_reg[7]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\hl_4[7]_i_2_n_0 ,\hl_4[7]_i_3_n_0 ,\hl_4[7]_i_4_n_0 ,\hl_4[7]_i_5_n_0 }),
        .O({\hl_4_reg[7]_i_1_n_4 ,\hl_4_reg[7]_i_1_n_5 ,\hl_4_reg[7]_i_1_n_6 ,\hl_4_reg[7]_i_1_n_7 }),
        .S({\hl_4[7]_i_6_n_0 ,\hl_4[7]_i_7_n_0 ,\hl_4[7]_i_8_n_0 ,\hl_4[7]_i_9_n_0 }));
  FDRE \hl_4_reg[8] 
       (.C(clk),
        .CE(hh_40),
        .D(\hl_4_reg[8]_i_1_n_3 ),
        .Q(hl_4[8]),
        .R(1'b0));
  CARRY4 \hl_4_reg[8]_i_1 
       (.CI(\hl_4_reg[7]_i_1_n_0 ),
        .CO({\NLW_hl_4_reg[8]_i_1_CO_UNCONNECTED [3:1],\hl_4_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\NLW_hl_4_reg[8]_i_1_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,1'b0,1'b1}));
  LUT2 #(
    .INIT(4'h6)) 
    \l_7[11]_i_2 
       (.I0(t1_6[19]),
        .I1(t2_6[19]),
        .O(\l_7[11]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \l_7[11]_i_3 
       (.I0(t1_6[18]),
        .I1(t2_6[18]),
        .O(\l_7[11]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \l_7[11]_i_4 
       (.I0(t1_6[17]),
        .I1(t2_6[17]),
        .O(\l_7[11]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \l_7[11]_i_5 
       (.I0(t1_6[16]),
        .I1(t2_6[16]),
        .O(\l_7[11]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \l_7[15]_i_2 
       (.I0(t1_6[21]),
        .I1(t2_6[21]),
        .O(\l_7[15]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \l_7[15]_i_3 
       (.I0(t1_6[20]),
        .I1(t2_6[20]),
        .O(\l_7[15]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \l_7[3]_i_3 
       (.I0(t1_6[11]),
        .I1(t2_6[11]),
        .O(\l_7[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \l_7[3]_i_4 
       (.I0(t1_6[10]),
        .I1(t2_6[10]),
        .O(\l_7[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \l_7[3]_i_5 
       (.I0(t1_6[9]),
        .I1(t2_6[9]),
        .O(\l_7[3]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \l_7[3]_i_6 
       (.I0(t1_6[8]),
        .I1(t2_6[8]),
        .O(\l_7[3]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \l_7[3]_i_7 
       (.I0(t1_6[7]),
        .I1(t2_6[7]),
        .O(\l_7[3]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \l_7[3]_i_8 
       (.I0(t1_6[6]),
        .I1(t2_6[6]),
        .O(\l_7[3]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \l_7[3]_i_9 
       (.I0(t1_6[4]),
        .I1(t2_6[4]),
        .O(\l_7[3]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \l_7[7]_i_2 
       (.I0(t1_6[15]),
        .I1(t2_6[15]),
        .O(\l_7[7]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \l_7[7]_i_3 
       (.I0(t1_6[14]),
        .I1(t2_6[14]),
        .O(\l_7[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \l_7[7]_i_4 
       (.I0(t1_6[13]),
        .I1(t2_6[13]),
        .O(\l_7[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \l_7[7]_i_5 
       (.I0(t1_6[12]),
        .I1(t2_6[12]),
        .O(\l_7[7]_i_5_n_0 ));
  FDRE \l_7_reg[0] 
       (.C(clk),
        .CE(l_70),
        .D(p_0_in[0]),
        .Q(l_7__0[0]),
        .R(1'b0));
  FDRE \l_7_reg[10] 
       (.C(clk),
        .CE(l_70),
        .D(p_0_in[10]),
        .Q(l_7__0[10]),
        .R(1'b0));
  FDRE \l_7_reg[11] 
       (.C(clk),
        .CE(l_70),
        .D(p_0_in[11]),
        .Q(l_7__0[11]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \l_7_reg[11]_i_1 
       (.CI(\l_7_reg[7]_i_1_n_0 ),
        .CO({\l_7_reg[11]_i_1_n_0 ,\NLW_l_7_reg[11]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(t1_6[19:16]),
        .O(p_0_in[11:8]),
        .S({\l_7[11]_i_2_n_0 ,\l_7[11]_i_3_n_0 ,\l_7[11]_i_4_n_0 ,\l_7[11]_i_5_n_0 }));
  FDRE \l_7_reg[12] 
       (.C(clk),
        .CE(l_70),
        .D(p_0_in[12]),
        .Q(l_7__0[12]),
        .R(1'b0));
  FDRE \l_7_reg[13] 
       (.C(clk),
        .CE(l_70),
        .D(p_0_in[13]),
        .Q(l_7__0[13]),
        .R(1'b0));
  FDRE \l_7_reg[14] 
       (.C(clk),
        .CE(l_70),
        .D(p_0_in[14]),
        .Q(l_7__0[14]),
        .R(1'b0));
  FDRE \l_7_reg[15] 
       (.C(clk),
        .CE(l_70),
        .D(p_0_in[15]),
        .Q(l_7__0[15]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \l_7_reg[15]_i_1 
       (.CI(\l_7_reg[11]_i_1_n_0 ),
        .CO({\l_7_reg[15]_i_1_n_0 ,\NLW_l_7_reg[15]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,t1_6[21:20]}),
        .O(p_0_in[15:12]),
        .S({t1_6[23:22],\l_7[15]_i_2_n_0 ,\l_7[15]_i_3_n_0 }));
  FDRE \l_7_reg[16] 
       (.C(clk),
        .CE(l_70),
        .D(p_0_in[16]),
        .Q(l_7),
        .R(1'b0));
  CARRY4 \l_7_reg[16]_i_1 
       (.CI(\l_7_reg[15]_i_1_n_0 ),
        .CO(\NLW_l_7_reg[16]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_l_7_reg[16]_i_1_O_UNCONNECTED [3:1],p_0_in[16]}),
        .S({1'b0,1'b0,1'b0,t1_6[24]}));
  FDRE \l_7_reg[1] 
       (.C(clk),
        .CE(l_70),
        .D(p_0_in[1]),
        .Q(l_7__0[1]),
        .R(1'b0));
  FDRE \l_7_reg[2] 
       (.C(clk),
        .CE(l_70),
        .D(p_0_in[2]),
        .Q(l_7__0[2]),
        .R(1'b0));
  FDRE \l_7_reg[3] 
       (.C(clk),
        .CE(l_70),
        .D(p_0_in[3]),
        .Q(l_7__0[3]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \l_7_reg[3]_i_1 
       (.CI(\l_7_reg[3]_i_2_n_0 ),
        .CO({\l_7_reg[3]_i_1_n_0 ,\NLW_l_7_reg[3]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(t1_6[11:8]),
        .O(p_0_in[3:0]),
        .S({\l_7[3]_i_3_n_0 ,\l_7[3]_i_4_n_0 ,\l_7[3]_i_5_n_0 ,\l_7[3]_i_6_n_0 }));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \l_7_reg[3]_i_2 
       (.CI(1'b0),
        .CO({\l_7_reg[3]_i_2_n_0 ,\NLW_l_7_reg[3]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({t1_6[7:6],1'b0,t1_6[4]}),
        .O(\NLW_l_7_reg[3]_i_2_O_UNCONNECTED [3:0]),
        .S({\l_7[3]_i_7_n_0 ,\l_7[3]_i_8_n_0 ,t2_6[5],\l_7[3]_i_9_n_0 }));
  FDRE \l_7_reg[4] 
       (.C(clk),
        .CE(l_70),
        .D(p_0_in[4]),
        .Q(l_7__0[4]),
        .R(1'b0));
  FDRE \l_7_reg[5] 
       (.C(clk),
        .CE(l_70),
        .D(p_0_in[5]),
        .Q(l_7__0[5]),
        .R(1'b0));
  FDRE \l_7_reg[6] 
       (.C(clk),
        .CE(l_70),
        .D(p_0_in[6]),
        .Q(l_7__0[6]),
        .R(1'b0));
  FDRE \l_7_reg[7] 
       (.C(clk),
        .CE(l_70),
        .D(p_0_in[7]),
        .Q(l_7__0[7]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \l_7_reg[7]_i_1 
       (.CI(\l_7_reg[3]_i_1_n_0 ),
        .CO({\l_7_reg[7]_i_1_n_0 ,\NLW_l_7_reg[7]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(t1_6[15:12]),
        .O(p_0_in[7:4]),
        .S({\l_7[7]_i_2_n_0 ,\l_7[7]_i_3_n_0 ,\l_7[7]_i_4_n_0 ,\l_7[7]_i_5_n_0 }));
  FDRE \l_7_reg[8] 
       (.C(clk),
        .CE(l_70),
        .D(p_0_in[8]),
        .Q(l_7__0[8]),
        .R(1'b0));
  FDRE \l_7_reg[9] 
       (.C(clk),
        .CE(l_70),
        .D(p_0_in[9]),
        .Q(l_7__0[9]),
        .R(1'b0));
  FDRE last_1_reg_r
       (.C(clk),
        .CE(1'b1),
        .D(1'b1),
        .Q(last_1_reg_r_n_0),
        .R(rst_n_0));
  FDRE last_2_reg_r
       (.C(clk),
        .CE(1'b1),
        .D(last_1_reg_r_n_0),
        .Q(last_2_reg_r_n_0),
        .R(rst_n_0));
  FDRE last_3_reg_r
       (.C(clk),
        .CE(1'b1),
        .D(last_2_reg_r_n_0),
        .Q(last_3_reg_r_n_0),
        .R(rst_n_0));
  FDRE last_4_reg_r
       (.C(clk),
        .CE(1'b1),
        .D(last_3_reg_r_n_0),
        .Q(last_4_reg_r_n_0),
        .R(rst_n_0));
  FDRE last_5_reg_r
       (.C(clk),
        .CE(1'b1),
        .D(last_4_reg_r_n_0),
        .Q(last_5_reg_r_0),
        .R(rst_n_0));
  FDRE last_6_reg_r
       (.C(clk),
        .CE(1'b1),
        .D(last_5_reg_r_0),
        .Q(last_6_reg_r_n_0),
        .R(rst_n_0));
  FDRE last_7_reg_r
       (.C(clk),
        .CE(1'b1),
        .D(last_6_reg_r_n_0),
        .Q(last_7_reg_r_n_0),
        .R(rst_n_0));
  (* srl_name = "\u_exp/g_iexp.u_iexp/last_7_reg_srl7___u_exp_g_iexp.u_iexp_last_7_reg_r " *) 
  SRL16E \last_7_reg_srl7___u_exp_g_iexp.u_iexp_last_7_reg_r 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(clk),
        .D(last_10),
        .Q(\last_7_reg_srl7___u_exp_g_iexp.u_iexp_last_7_reg_r_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    last_8_reg_gate
       (.I0(\last_8_reg_u_exp_g_iexp.u_iexp_last_8_reg_r_n_0 ),
        .I1(last_8_reg_r_n_0),
        .O(last_8_reg_gate_n_0));
  FDRE last_8_reg_r
       (.C(clk),
        .CE(1'b1),
        .D(last_7_reg_r_n_0),
        .Q(last_8_reg_r_n_0),
        .R(rst_n_0));
  FDRE \last_8_reg_u_exp_g_iexp.u_iexp_last_8_reg_r 
       (.C(clk),
        .CE(1'b1),
        .D(\last_7_reg_srl7___u_exp_g_iexp.u_iexp_last_7_reg_r_n_0 ),
        .Q(\last_8_reg_u_exp_g_iexp.u_iexp_last_8_reg_r_n_0 ),
        .R(1'b0));
  FDRE last_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(last_8_reg_gate_n_0),
        .Q(iexp_last),
        .R(rst_n_0));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \ll_4[2]_i_1 
       (.I0(\u_3_reg_n_0_[1] ),
        .I1(\u_3_reg_n_0_[0] ),
        .O(ll_40[2]));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT3 #(
    .INIT(8'h48)) 
    \ll_4[3]_i_1 
       (.I0(\u_3_reg_n_0_[2] ),
        .I1(\u_3_reg_n_0_[0] ),
        .I2(\u_3_reg_n_0_[1] ),
        .O(ll_40[3]));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT4 #(
    .INIT(16'h468A)) 
    \ll_4[4]_i_1 
       (.I0(\u_3_reg_n_0_[2] ),
        .I1(\u_3_reg_n_0_[0] ),
        .I2(\u_3_reg_n_0_[1] ),
        .I3(\u_3_reg_n_0_[3] ),
        .O(ll_40[4]));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT5 #(
    .INIT(32'h47784888)) 
    \ll_4[5]_i_1 
       (.I0(\u_3_reg_n_0_[4] ),
        .I1(\u_3_reg_n_0_[0] ),
        .I2(\u_3_reg_n_0_[2] ),
        .I3(\u_3_reg_n_0_[3] ),
        .I4(\u_3_reg_n_0_[1] ),
        .O(ll_40[5]));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT5 #(
    .INIT(32'hA7F0B030)) 
    \ll_4[6]_i_1 
       (.I0(\u_3_reg_n_0_[0] ),
        .I1(\u_3_reg_n_0_[2] ),
        .I2(\u_3_reg_n_0_[3] ),
        .I3(\u_3_reg_n_0_[4] ),
        .I4(\u_3_reg_n_0_[1] ),
        .O(ll_40[6]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT5 #(
    .INIT(32'hEE440888)) 
    \ll_4[7]_i_1 
       (.I0(\u_3_reg_n_0_[4] ),
        .I1(\u_3_reg_n_0_[2] ),
        .I2(\u_3_reg_n_0_[0] ),
        .I3(\u_3_reg_n_0_[1] ),
        .I4(\u_3_reg_n_0_[3] ),
        .O(ll_40[7]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT5 #(
    .INIT(32'h88882AAA)) 
    \ll_4[8]_i_1 
       (.I0(\u_3_reg_n_0_[4] ),
        .I1(\u_3_reg_n_0_[2] ),
        .I2(\u_3_reg_n_0_[0] ),
        .I3(\u_3_reg_n_0_[1] ),
        .I4(\u_3_reg_n_0_[3] ),
        .O(ll_40[8]));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT5 #(
    .INIT(32'hFF800000)) 
    \ll_4[9]_i_1 
       (.I0(\u_3_reg_n_0_[1] ),
        .I1(\u_3_reg_n_0_[0] ),
        .I2(\u_3_reg_n_0_[2] ),
        .I3(\u_3_reg_n_0_[3] ),
        .I4(\u_3_reg_n_0_[4] ),
        .O(ll_40[9]));
  FDRE \ll_4_reg[0] 
       (.C(clk),
        .CE(hh_40),
        .D(\u_3_reg_n_0_[0] ),
        .Q(ll_4[0]),
        .R(1'b0));
  FDRE \ll_4_reg[2] 
       (.C(clk),
        .CE(hh_40),
        .D(ll_40[2]),
        .Q(ll_4[2]),
        .R(1'b0));
  FDRE \ll_4_reg[3] 
       (.C(clk),
        .CE(hh_40),
        .D(ll_40[3]),
        .Q(ll_4[3]),
        .R(1'b0));
  FDRE \ll_4_reg[4] 
       (.C(clk),
        .CE(hh_40),
        .D(ll_40[4]),
        .Q(ll_4[4]),
        .R(1'b0));
  FDRE \ll_4_reg[5] 
       (.C(clk),
        .CE(hh_40),
        .D(ll_40[5]),
        .Q(ll_4[5]),
        .R(1'b0));
  FDRE \ll_4_reg[6] 
       (.C(clk),
        .CE(hh_40),
        .D(ll_40[6]),
        .Q(ll_4[6]),
        .R(1'b0));
  FDRE \ll_4_reg[7] 
       (.C(clk),
        .CE(hh_40),
        .D(ll_40[7]),
        .Q(ll_4[7]),
        .R(1'b0));
  FDRE \ll_4_reg[8] 
       (.C(clk),
        .CE(hh_40),
        .D(ll_40[8]),
        .Q(ll_4[8]),
        .R(1'b0));
  FDRE \ll_4_reg[9] 
       (.C(clk),
        .CE(hh_40),
        .D(ll_40[9]),
        .Q(ll_4[9]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    \ls_8[0]_i_1 
       (.I0(l_7__0[12]),
        .I1(z_7[3]),
        .I2(l_7__0[4]),
        .I3(z_7[4]),
        .I4(z_7[2]),
        .I5(\ls_8[0]_i_2_n_0 ),
        .O(\ls_8[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \ls_8[0]_i_2 
       (.I0(l_7__0[8]),
        .I1(z_7[3]),
        .I2(l_7),
        .I3(z_7[4]),
        .I4(l_7__0[0]),
        .O(\ls_8[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00000B08)) 
    \ls_8[10]_i_1 
       (.I0(l_7__0[14]),
        .I1(z_7[2]),
        .I2(z_7[4]),
        .I3(l_7__0[10]),
        .I4(z_7[3]),
        .O(\ls_8[10]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000B08)) 
    \ls_8[11]_i_1 
       (.I0(l_7__0[15]),
        .I1(z_7[2]),
        .I2(z_7[4]),
        .I3(l_7__0[11]),
        .I4(z_7[3]),
        .O(\ls_8[11]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000B08)) 
    \ls_8[12]_i_1 
       (.I0(l_7),
        .I1(z_7[2]),
        .I2(z_7[4]),
        .I3(l_7__0[12]),
        .I4(z_7[3]),
        .O(\ls_8[12]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h04)) 
    \ls_8[13]_i_1 
       (.I0(z_7[4]),
        .I1(l_7__0[13]),
        .I2(z_7[3]),
        .O(\ls_8[13]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h04)) 
    \ls_8[14]_i_1 
       (.I0(z_7[4]),
        .I1(l_7__0[14]),
        .I2(z_7[3]),
        .O(\ls_8[14]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h04)) 
    \ls_8[15]_i_1 
       (.I0(z_7[4]),
        .I1(l_7__0[15]),
        .I2(z_7[3]),
        .O(\ls_8[15]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h20)) 
    \ls_8[16]_i_1 
       (.I0(z_7[2]),
        .I1(zero_7),
        .I2(vld_7),
        .O(\ls_8[16]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h04)) 
    \ls_8[16]_i_2 
       (.I0(z_7[4]),
        .I1(l_7),
        .I2(z_7[3]),
        .O(\ls_8[16]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h88888888B8BBB888)) 
    \ls_8[1]_i_1 
       (.I0(\ls_8[1]_i_2_n_0 ),
        .I1(z_7[2]),
        .I2(l_7__0[9]),
        .I3(z_7[3]),
        .I4(l_7__0[1]),
        .I5(z_7[4]),
        .O(\ls_8[1]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h00B8)) 
    \ls_8[1]_i_2 
       (.I0(l_7__0[13]),
        .I1(z_7[3]),
        .I2(l_7__0[5]),
        .I3(z_7[4]),
        .O(\ls_8[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h88888888B8BBB888)) 
    \ls_8[2]_i_1 
       (.I0(\ls_8[2]_i_2_n_0 ),
        .I1(z_7[2]),
        .I2(l_7__0[10]),
        .I3(z_7[3]),
        .I4(l_7__0[2]),
        .I5(z_7[4]),
        .O(\ls_8[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h00B8)) 
    \ls_8[2]_i_2 
       (.I0(l_7__0[14]),
        .I1(z_7[3]),
        .I2(l_7__0[6]),
        .I3(z_7[4]),
        .O(\ls_8[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h88888888B8BBB888)) 
    \ls_8[3]_i_1 
       (.I0(\ls_8[3]_i_2_n_0 ),
        .I1(z_7[2]),
        .I2(l_7__0[11]),
        .I3(z_7[3]),
        .I4(l_7__0[3]),
        .I5(z_7[4]),
        .O(\ls_8[3]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h00B8)) 
    \ls_8[3]_i_2 
       (.I0(l_7__0[15]),
        .I1(z_7[3]),
        .I2(l_7__0[7]),
        .I3(z_7[4]),
        .O(\ls_8[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    \ls_8[4]_i_1 
       (.I0(l_7),
        .I1(z_7[3]),
        .I2(l_7__0[8]),
        .I3(z_7[4]),
        .I4(z_7[2]),
        .I5(\ls_8[4]_i_2_n_0 ),
        .O(\ls_8[4]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h00B8)) 
    \ls_8[4]_i_2 
       (.I0(l_7__0[12]),
        .I1(z_7[3]),
        .I2(l_7__0[4]),
        .I3(z_7[4]),
        .O(\ls_8[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    \ls_8[5]_i_1 
       (.I0(l_7__0[9]),
        .I1(z_7[2]),
        .I2(l_7__0[13]),
        .I3(z_7[3]),
        .I4(l_7__0[5]),
        .I5(z_7[4]),
        .O(\ls_8[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    \ls_8[6]_i_1 
       (.I0(l_7__0[10]),
        .I1(z_7[2]),
        .I2(l_7__0[14]),
        .I3(z_7[3]),
        .I4(l_7__0[6]),
        .I5(z_7[4]),
        .O(\ls_8[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    \ls_8[7]_i_1 
       (.I0(l_7__0[11]),
        .I1(z_7[2]),
        .I2(l_7__0[15]),
        .I3(z_7[3]),
        .I4(l_7__0[7]),
        .I5(z_7[4]),
        .O(\ls_8[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    \ls_8[8]_i_1 
       (.I0(l_7__0[12]),
        .I1(z_7[2]),
        .I2(l_7),
        .I3(z_7[3]),
        .I4(l_7__0[8]),
        .I5(z_7[4]),
        .O(\ls_8[8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000B08)) 
    \ls_8[9]_i_1 
       (.I0(l_7__0[13]),
        .I1(z_7[2]),
        .I2(z_7[4]),
        .I3(l_7__0[9]),
        .I4(z_7[3]),
        .O(\ls_8[9]_i_1_n_0 ));
  FDRE \ls_8_reg[0] 
       (.C(clk),
        .CE(ls_80),
        .D(\ls_8[0]_i_1_n_0 ),
        .Q(ls_8[0]),
        .R(1'b0));
  FDRE \ls_8_reg[10] 
       (.C(clk),
        .CE(ls_80),
        .D(\ls_8[10]_i_1_n_0 ),
        .Q(ls_8[10]),
        .R(1'b0));
  FDRE \ls_8_reg[11] 
       (.C(clk),
        .CE(ls_80),
        .D(\ls_8[11]_i_1_n_0 ),
        .Q(ls_8[11]),
        .R(1'b0));
  FDRE \ls_8_reg[12] 
       (.C(clk),
        .CE(ls_80),
        .D(\ls_8[12]_i_1_n_0 ),
        .Q(ls_8[12]),
        .R(1'b0));
  FDRE \ls_8_reg[13] 
       (.C(clk),
        .CE(ls_80),
        .D(\ls_8[13]_i_1_n_0 ),
        .Q(ls_8[13]),
        .R(\ls_8[16]_i_1_n_0 ));
  FDRE \ls_8_reg[14] 
       (.C(clk),
        .CE(ls_80),
        .D(\ls_8[14]_i_1_n_0 ),
        .Q(ls_8[14]),
        .R(\ls_8[16]_i_1_n_0 ));
  FDRE \ls_8_reg[15] 
       (.C(clk),
        .CE(ls_80),
        .D(\ls_8[15]_i_1_n_0 ),
        .Q(ls_8[15]),
        .R(\ls_8[16]_i_1_n_0 ));
  FDRE \ls_8_reg[16] 
       (.C(clk),
        .CE(ls_80),
        .D(\ls_8[16]_i_2_n_0 ),
        .Q(ls_8[16]),
        .R(\ls_8[16]_i_1_n_0 ));
  FDRE \ls_8_reg[1] 
       (.C(clk),
        .CE(ls_80),
        .D(\ls_8[1]_i_1_n_0 ),
        .Q(ls_8[1]),
        .R(1'b0));
  FDRE \ls_8_reg[2] 
       (.C(clk),
        .CE(ls_80),
        .D(\ls_8[2]_i_1_n_0 ),
        .Q(ls_8[2]),
        .R(1'b0));
  FDRE \ls_8_reg[3] 
       (.C(clk),
        .CE(ls_80),
        .D(\ls_8[3]_i_1_n_0 ),
        .Q(ls_8[3]),
        .R(1'b0));
  FDRE \ls_8_reg[4] 
       (.C(clk),
        .CE(ls_80),
        .D(\ls_8[4]_i_1_n_0 ),
        .Q(ls_8[4]),
        .R(1'b0));
  FDRE \ls_8_reg[5] 
       (.C(clk),
        .CE(ls_80),
        .D(\ls_8[5]_i_1_n_0 ),
        .Q(ls_8[5]),
        .R(1'b0));
  FDRE \ls_8_reg[6] 
       (.C(clk),
        .CE(ls_80),
        .D(\ls_8[6]_i_1_n_0 ),
        .Q(ls_8[6]),
        .R(1'b0));
  FDRE \ls_8_reg[7] 
       (.C(clk),
        .CE(ls_80),
        .D(\ls_8[7]_i_1_n_0 ),
        .Q(ls_8[7]),
        .R(1'b0));
  FDRE \ls_8_reg[8] 
       (.C(clk),
        .CE(ls_80),
        .D(\ls_8[8]_i_1_n_0 ),
        .Q(ls_8[8]),
        .R(1'b0));
  FDRE \ls_8_reg[9] 
       (.C(clk),
        .CE(ls_80),
        .D(\ls_8[9]_i_1_n_0 ),
        .Q(ls_8[9]),
        .R(1'b0));
  LUT4 #(
    .INIT(16'hFE00)) 
    \ml_reg[1]_srl2___u_exp_g_iexp.u_iexp_last_2_reg_r_i_1 
       (.I0(\g_on.l2 ),
        .I1(iexp_last),
        .I2(pla_last),
        .I3(mv0),
        .O(p_2_out));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT2 #(
    .INIT(4'h8)) 
    ml_reg_gate
       (.I0(\ml_reg[3] ),
        .I1(last_3_reg_r_n_0),
        .O(\ml_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r ));
  LUT4 #(
    .INIT(16'hFE00)) 
    \mv_reg[1]_srl2___u_exp_g_iexp.u_iexp_last_2_reg_r_i_1 
       (.I0(\g_on.v2 ),
        .I1(iexp_vld),
        .I2(pla_vld),
        .I3(\acc_reg[0] [0]),
        .O(mv0));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT2 #(
    .INIT(4'h8)) 
    mv_reg_gate
       (.I0(\mv_reg[3] ),
        .I1(last_3_reg_r_n_0),
        .O(\mv_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r ));
  LUT2 #(
    .INIT(4'h2)) 
    ovf_8_i_1
       (.I0(vld_7),
        .I1(zero_7),
        .O(ls_80));
  LUT6 #(
    .INIT(64'h8888888888888880)) 
    ovf_8_i_2
       (.I0(ovf_82),
        .I1(l_7),
        .I2(ovf_8_i_4_n_0),
        .I3(ovf_8_i_5_n_0),
        .I4(ovf_8_i_6_n_0),
        .I5(ovf_8_i_7_n_0),
        .O(ovf_80));
  LUT5 #(
    .INIT(32'h00000001)) 
    ovf_8_i_3
       (.I0(z_7[3]),
        .I1(z_7[1]),
        .I2(z_7[0]),
        .I3(z_7[4]),
        .I4(z_7[2]),
        .O(ovf_82));
  LUT4 #(
    .INIT(16'hFFFE)) 
    ovf_8_i_4
       (.I0(l_7__0[5]),
        .I1(l_7__0[4]),
        .I2(l_7__0[7]),
        .I3(l_7__0[6]),
        .O(ovf_8_i_4_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    ovf_8_i_5
       (.I0(l_7__0[1]),
        .I1(l_7__0[0]),
        .I2(l_7__0[3]),
        .I3(l_7__0[2]),
        .O(ovf_8_i_5_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    ovf_8_i_6
       (.I0(l_7__0[13]),
        .I1(l_7__0[12]),
        .I2(l_7__0[15]),
        .I3(l_7__0[14]),
        .O(ovf_8_i_6_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    ovf_8_i_7
       (.I0(l_7__0[9]),
        .I1(l_7__0[8]),
        .I2(l_7__0[11]),
        .I3(l_7__0[10]),
        .O(ovf_8_i_7_n_0));
  FDRE ovf_8_reg
       (.C(clk),
        .CE(ls_80),
        .D(ovf_80),
        .Q(ovf_8),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h2)) 
    \rem_1[3]_i_1 
       (.I0(CO),
        .I1(D),
        .O(\rem_1[3]_i_1_n_0 ));
  FDRE \rem_1_reg[10] 
       (.C(clk),
        .CE(E),
        .D(\rem_1_reg[10]_0 [6]),
        .Q(\rem_1_reg_n_0_[10] ),
        .R(1'b0));
  FDRE \rem_1_reg[3] 
       (.C(clk),
        .CE(E),
        .D(\rem_1[3]_i_1_n_0 ),
        .Q(\rem_1_reg_n_0_[3] ),
        .R(1'b0));
  FDRE \rem_1_reg[4] 
       (.C(clk),
        .CE(E),
        .D(\rem_1_reg[10]_0 [0]),
        .Q(\rem_1_reg_n_0_[4] ),
        .R(1'b0));
  FDRE \rem_1_reg[5] 
       (.C(clk),
        .CE(E),
        .D(\rem_1_reg[10]_0 [1]),
        .Q(\rem_1_reg_n_0_[5] ),
        .R(1'b0));
  FDRE \rem_1_reg[6] 
       (.C(clk),
        .CE(E),
        .D(\rem_1_reg[10]_0 [2]),
        .Q(\rem_1_reg_n_0_[6] ),
        .R(1'b0));
  FDRE \rem_1_reg[7] 
       (.C(clk),
        .CE(E),
        .D(\rem_1_reg[10]_0 [3]),
        .Q(\rem_1_reg_n_0_[7] ),
        .R(1'b0));
  FDRE \rem_1_reg[8] 
       (.C(clk),
        .CE(E),
        .D(\rem_1_reg[10]_0 [4]),
        .Q(\rem_1_reg_n_0_[8] ),
        .R(1'b0));
  FDRE \rem_1_reg[9] 
       (.C(clk),
        .CE(E),
        .D(\rem_1_reg[10]_0 [5]),
        .Q(\rem_1_reg_n_0_[9] ),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hAAAAFFAAAAAA30AA)) 
    \rem_2[1]_i_1 
       (.I0(rem_2[1]),
        .I1(\rem_2[6]_i_2_n_0 ),
        .I2(\rem_2[6]_i_4_n_0 ),
        .I3(vld_1),
        .I4(zero_1),
        .I5(\rem_2[7]_i_2_n_0 ),
        .O(\rem_2[1]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h0E)) 
    \rem_2[2]_i_1 
       (.I0(\rem_2[6]_i_4_n_0 ),
        .I1(\rem_2[6]_i_2_n_0 ),
        .I2(\rem_2[7]_i_2_n_0 ),
        .O(\rem_2[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT4 #(
    .INIT(16'h01FE)) 
    \rem_2[3]_i_1 
       (.I0(\rem_2[7]_i_2_n_0 ),
        .I1(\rem_2[6]_i_2_n_0 ),
        .I2(\rem_2[6]_i_4_n_0 ),
        .I3(\rem_1_reg_n_0_[3] ),
        .O(\rem_2[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT5 #(
    .INIT(32'hF0F10F0E)) 
    \rem_2[4]_i_1 
       (.I0(\rem_2[7]_i_2_n_0 ),
        .I1(\rem_2[6]_i_2_n_0 ),
        .I2(\rem_1_reg_n_0_[3] ),
        .I3(\rem_2[6]_i_4_n_0 ),
        .I4(\rem_1_reg_n_0_[4] ),
        .O(\rem_2[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h444B555BBBB4AAA4)) 
    \rem_2[5]_i_1 
       (.I0(\rem_2[7]_i_2_n_0 ),
        .I1(\rem_2[6]_i_2_n_0 ),
        .I2(\rem_1_reg_n_0_[4] ),
        .I3(\rem_1_reg_n_0_[3] ),
        .I4(\rem_2[6]_i_4_n_0 ),
        .I5(\rem_1_reg_n_0_[5] ),
        .O(\rem_2[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hA115B1155EEA4EEA)) 
    \rem_2[6]_i_1 
       (.I0(\rem_2[7]_i_2_n_0 ),
        .I1(\rem_2[6]_i_2_n_0 ),
        .I2(\rem_2[6]_i_3_n_0 ),
        .I3(\rem_1_reg_n_0_[5] ),
        .I4(\rem_2[6]_i_4_n_0 ),
        .I5(\rem_1_reg_n_0_[6] ),
        .O(\rem_2[6]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFFE0)) 
    \rem_2[6]_i_2 
       (.I0(\rem_2[8]_i_4_n_0 ),
        .I1(\rem_1_reg_n_0_[8] ),
        .I2(\rem_1_reg_n_0_[9] ),
        .I3(\rem_1_reg_n_0_[10] ),
        .O(\rem_2[6]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \rem_2[6]_i_3 
       (.I0(\rem_1_reg_n_0_[3] ),
        .I1(\rem_1_reg_n_0_[4] ),
        .O(\rem_2[6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFEEEAEAEA)) 
    \rem_2[6]_i_4 
       (.I0(\rem_1_reg_n_0_[9] ),
        .I1(\rem_1_reg_n_0_[8] ),
        .I2(\rem_1_reg_n_0_[7] ),
        .I3(\rem_1_reg_n_0_[6] ),
        .I4(\rem_2[7]_i_5_n_0 ),
        .I5(\rem_1_reg_n_0_[10] ),
        .O(\rem_2[6]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAAAA8)) 
    \rem_2[7]_i_2 
       (.I0(\rem_1_reg_n_0_[10] ),
        .I1(\rem_1_reg_n_0_[9] ),
        .I2(\rem_1_reg_n_0_[7] ),
        .I3(\rem_2[7]_i_5_n_0 ),
        .I4(\rem_1_reg_n_0_[6] ),
        .I5(\rem_1_reg_n_0_[8] ),
        .O(\rem_2[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h42AA57FFBD55A800)) 
    \rem_2[7]_i_3 
       (.I0(\rem_2[6]_i_2_n_0 ),
        .I1(\rem_1_reg_n_0_[5] ),
        .I2(\rem_2[6]_i_3_n_0 ),
        .I3(\rem_1_reg_n_0_[6] ),
        .I4(\rem_2[6]_i_4_n_0 ),
        .I5(\rem_1_reg_n_0_[7] ),
        .O(\rem_2[7]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hEEEA1115)) 
    \rem_2[7]_i_4 
       (.I0(\rem_1_reg_n_0_[6] ),
        .I1(\rem_1_reg_n_0_[5] ),
        .I2(\rem_1_reg_n_0_[4] ),
        .I3(\rem_1_reg_n_0_[3] ),
        .I4(\rem_1_reg_n_0_[7] ),
        .O(\rem_2[7]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hA8)) 
    \rem_2[7]_i_5 
       (.I0(\rem_1_reg_n_0_[5] ),
        .I1(\rem_1_reg_n_0_[4] ),
        .I2(\rem_1_reg_n_0_[3] ),
        .O(\rem_2[7]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \rem_2[8]_i_1 
       (.I0(vld_1),
        .I1(zero_1),
        .O(rem_20));
  LUT6 #(
    .INIT(64'hE408A04EF508B10A)) 
    \rem_2[8]_i_2 
       (.I0(\rem_1_reg_n_0_[10] ),
        .I1(\rem_1_reg_n_0_[9] ),
        .I2(\rem_2[8]_i_3_n_0 ),
        .I3(\rem_1_reg_n_0_[8] ),
        .I4(\rem_2[8]_i_4_n_0 ),
        .I5(\rem_2[8]_i_5_n_0 ),
        .O(\rem_2[8]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFEEEA)) 
    \rem_2[8]_i_3 
       (.I0(\rem_1_reg_n_0_[6] ),
        .I1(\rem_1_reg_n_0_[5] ),
        .I2(\rem_1_reg_n_0_[4] ),
        .I3(\rem_1_reg_n_0_[3] ),
        .I4(\rem_1_reg_n_0_[7] ),
        .O(\rem_2[8]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hAAA80000)) 
    \rem_2[8]_i_4 
       (.I0(\rem_1_reg_n_0_[7] ),
        .I1(\rem_1_reg_n_0_[4] ),
        .I2(\rem_1_reg_n_0_[3] ),
        .I3(\rem_1_reg_n_0_[5] ),
        .I4(\rem_1_reg_n_0_[6] ),
        .O(\rem_2[8]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFA800)) 
    \rem_2[8]_i_5 
       (.I0(\rem_1_reg_n_0_[5] ),
        .I1(\rem_1_reg_n_0_[4] ),
        .I2(\rem_1_reg_n_0_[3] ),
        .I3(\rem_1_reg_n_0_[6] ),
        .I4(\rem_1_reg_n_0_[7] ),
        .O(\rem_2[8]_i_5_n_0 ));
  FDRE \rem_2_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\rem_2[1]_i_1_n_0 ),
        .Q(rem_2[1]),
        .R(1'b0));
  FDRE \rem_2_reg[2] 
       (.C(clk),
        .CE(rem_20),
        .D(\rem_2[2]_i_1_n_0 ),
        .Q(rem_2[2]),
        .R(1'b0));
  FDRE \rem_2_reg[3] 
       (.C(clk),
        .CE(rem_20),
        .D(\rem_2[3]_i_1_n_0 ),
        .Q(rem_2[3]),
        .R(1'b0));
  FDRE \rem_2_reg[4] 
       (.C(clk),
        .CE(rem_20),
        .D(\rem_2[4]_i_1_n_0 ),
        .Q(rem_2[4]),
        .R(1'b0));
  FDRE \rem_2_reg[5] 
       (.C(clk),
        .CE(rem_20),
        .D(\rem_2[5]_i_1_n_0 ),
        .Q(rem_2[5]),
        .R(1'b0));
  FDRE \rem_2_reg[6] 
       (.C(clk),
        .CE(rem_20),
        .D(\rem_2[6]_i_1_n_0 ),
        .Q(rem_2[6]),
        .R(1'b0));
  FDRE \rem_2_reg[7] 
       (.C(clk),
        .CE(rem_20),
        .D(\rem_2_reg[7]_i_1_n_0 ),
        .Q(rem_2[7]),
        .R(1'b0));
  MUXF7 \rem_2_reg[7]_i_1 
       (.I0(\rem_2[7]_i_3_n_0 ),
        .I1(\rem_2[7]_i_4_n_0 ),
        .O(\rem_2_reg[7]_i_1_n_0 ),
        .S(\rem_2[7]_i_2_n_0 ));
  FDRE \rem_2_reg[8] 
       (.C(clk),
        .CE(rem_20),
        .D(\rem_2[8]_i_2_n_0 ),
        .Q(rem_2[8]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h6)) 
    \sq_5[12]_i_2 
       (.I0(hh_4[2]),
        .I1(hl_4[6]),
        .O(\sq_5[12]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sq_5[12]_i_3 
       (.I0(hh_4[0]),
        .I1(hl_4[4]),
        .O(\sq_5[12]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sq_5[12]_i_4 
       (.I0(ll_4[9]),
        .I1(hl_4[3]),
        .O(\sq_5[12]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sq_5[16]_i_2 
       (.I0(hh_4[4]),
        .I1(hl_4[8]),
        .O(\sq_5[16]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sq_5[16]_i_3 
       (.I0(hh_4[3]),
        .I1(hl_4[7]),
        .O(\sq_5[16]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sq_5[8]_i_2 
       (.I0(ll_4[8]),
        .I1(hl_4[2]),
        .O(\sq_5[8]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sq_5[8]_i_3 
       (.I0(ll_4[7]),
        .I1(hl_4[1]),
        .O(\sq_5[8]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sq_5[8]_i_4 
       (.I0(ll_4[6]),
        .I1(hl_4[0]),
        .O(\sq_5[8]_i_4_n_0 ));
  FDRE \sq_5_reg[0] 
       (.C(clk),
        .CE(sq_50),
        .D(ll_4[0]),
        .Q(sq_5[0]),
        .R(1'b0));
  FDRE \sq_5_reg[10] 
       (.C(clk),
        .CE(sq_50),
        .D(\sq_5_reg[12]_i_1_n_6 ),
        .Q(sq_5[10]),
        .R(1'b0));
  FDRE \sq_5_reg[11] 
       (.C(clk),
        .CE(sq_50),
        .D(\sq_5_reg[12]_i_1_n_5 ),
        .Q(sq_5[11]),
        .R(1'b0));
  FDRE \sq_5_reg[12] 
       (.C(clk),
        .CE(sq_50),
        .D(\sq_5_reg[12]_i_1_n_4 ),
        .Q(sq_5[12]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \sq_5_reg[12]_i_1 
       (.CI(\sq_5_reg[8]_i_1_n_0 ),
        .CO({\sq_5_reg[12]_i_1_n_0 ,\NLW_sq_5_reg[12]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({hh_4[2],1'b0,hh_4[0],ll_4[9]}),
        .O({\sq_5_reg[12]_i_1_n_4 ,\sq_5_reg[12]_i_1_n_5 ,\sq_5_reg[12]_i_1_n_6 ,\sq_5_reg[12]_i_1_n_7 }),
        .S({\sq_5[12]_i_2_n_0 ,hl_4[5],\sq_5[12]_i_3_n_0 ,\sq_5[12]_i_4_n_0 }));
  FDRE \sq_5_reg[13] 
       (.C(clk),
        .CE(sq_50),
        .D(\sq_5_reg[16]_i_1_n_7 ),
        .Q(sq_5[13]),
        .R(1'b0));
  FDRE \sq_5_reg[14] 
       (.C(clk),
        .CE(sq_50),
        .D(\sq_5_reg[16]_i_1_n_6 ),
        .Q(sq_5[14]),
        .R(1'b0));
  FDRE \sq_5_reg[15] 
       (.C(clk),
        .CE(sq_50),
        .D(\sq_5_reg[16]_i_1_n_5 ),
        .Q(sq_5[15]),
        .R(1'b0));
  FDRE \sq_5_reg[16] 
       (.C(clk),
        .CE(sq_50),
        .D(\sq_5_reg[16]_i_1_n_4 ),
        .Q(sq_5[16]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \sq_5_reg[16]_i_1 
       (.CI(\sq_5_reg[12]_i_1_n_0 ),
        .CO({\sq_5_reg[16]_i_1_n_0 ,\NLW_sq_5_reg[16]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,hh_4[4:3]}),
        .O({\sq_5_reg[16]_i_1_n_4 ,\sq_5_reg[16]_i_1_n_5 ,\sq_5_reg[16]_i_1_n_6 ,\sq_5_reg[16]_i_1_n_7 }),
        .S({hh_4[6:5],\sq_5[16]_i_2_n_0 ,\sq_5[16]_i_3_n_0 }));
  FDRE \sq_5_reg[17] 
       (.C(clk),
        .CE(sq_50),
        .D(\sq_5_reg[17]_i_1_n_7 ),
        .Q(sq_5[17]),
        .R(1'b0));
  CARRY4 \sq_5_reg[17]_i_1 
       (.CI(\sq_5_reg[16]_i_1_n_0 ),
        .CO(\NLW_sq_5_reg[17]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_sq_5_reg[17]_i_1_O_UNCONNECTED [3:1],\sq_5_reg[17]_i_1_n_7 }),
        .S({1'b0,1'b0,1'b0,hh_4[7]}));
  FDRE \sq_5_reg[2] 
       (.C(clk),
        .CE(sq_50),
        .D(ll_4[2]),
        .Q(sq_5[2]),
        .R(1'b0));
  FDRE \sq_5_reg[3] 
       (.C(clk),
        .CE(sq_50),
        .D(ll_4[3]),
        .Q(sq_5[3]),
        .R(1'b0));
  FDRE \sq_5_reg[4] 
       (.C(clk),
        .CE(sq_50),
        .D(ll_4[4]),
        .Q(sq_5[4]),
        .R(1'b0));
  FDRE \sq_5_reg[5] 
       (.C(clk),
        .CE(sq_50),
        .D(\sq_5_reg[8]_i_1_n_7 ),
        .Q(sq_5[5]),
        .R(1'b0));
  FDRE \sq_5_reg[6] 
       (.C(clk),
        .CE(sq_50),
        .D(\sq_5_reg[8]_i_1_n_6 ),
        .Q(sq_5[6]),
        .R(1'b0));
  FDRE \sq_5_reg[7] 
       (.C(clk),
        .CE(sq_50),
        .D(\sq_5_reg[8]_i_1_n_5 ),
        .Q(sq_5[7]),
        .R(1'b0));
  FDRE \sq_5_reg[8] 
       (.C(clk),
        .CE(sq_50),
        .D(\sq_5_reg[8]_i_1_n_4 ),
        .Q(sq_5[8]),
        .R(1'b0));
  (* OPT_MODIFIED = "PROPCONST SWEEP" *) 
  CARRY4 \sq_5_reg[8]_i_1 
       (.CI(1'b0),
        .CO({\sq_5_reg[8]_i_1_n_0 ,\NLW_sq_5_reg[8]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({ll_4[8:6],1'b0}),
        .O({\sq_5_reg[8]_i_1_n_4 ,\sq_5_reg[8]_i_1_n_5 ,\sq_5_reg[8]_i_1_n_6 ,\sq_5_reg[8]_i_1_n_7 }),
        .S({\sq_5[8]_i_2_n_0 ,\sq_5[8]_i_3_n_0 ,\sq_5[8]_i_4_n_0 ,ll_4[5]}));
  FDRE \sq_5_reg[9] 
       (.C(clk),
        .CE(sq_50),
        .D(\sq_5_reg[12]_i_1_n_7 ),
        .Q(sq_5[9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h9)) 
    \t1_6[12]_i_2 
       (.I0(sq_5[8]),
        .I1(sq_5[6]),
        .O(\t1_6[12]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \t1_6[12]_i_3 
       (.I0(sq_5[6]),
        .I1(sq_5[4]),
        .O(\t1_6[12]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \t1_6[12]_i_4 
       (.I0(sq_5[5]),
        .I1(sq_5[3]),
        .O(\t1_6[12]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \t1_6[12]_i_5 
       (.I0(sq_5[4]),
        .I1(sq_5[2]),
        .O(\t1_6[12]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h6999)) 
    \t1_6[12]_i_6 
       (.I0(sq_5[8]),
        .I1(sq_5[6]),
        .I2(sq_5[5]),
        .I3(sq_5[7]),
        .O(\t1_6[12]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \t1_6[12]_i_7 
       (.I0(sq_5[4]),
        .I1(sq_5[6]),
        .I2(sq_5[7]),
        .I3(sq_5[5]),
        .O(\t1_6[12]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \t1_6[12]_i_8 
       (.I0(sq_5[3]),
        .I1(sq_5[5]),
        .I2(sq_5[6]),
        .I3(sq_5[4]),
        .O(\t1_6[12]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \t1_6[12]_i_9 
       (.I0(sq_5[2]),
        .I1(sq_5[4]),
        .I2(sq_5[5]),
        .I3(sq_5[3]),
        .O(\t1_6[12]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \t1_6[16]_i_2 
       (.I0(sq_5[11]),
        .I1(sq_5[9]),
        .O(\t1_6[16]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \t1_6[16]_i_3 
       (.I0(sq_5[10]),
        .I1(sq_5[8]),
        .O(\t1_6[16]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \t1_6[16]_i_4 
       (.I0(sq_5[9]),
        .I1(sq_5[7]),
        .O(\t1_6[16]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \t1_6[16]_i_5 
       (.I0(sq_5[6]),
        .I1(sq_5[8]),
        .O(\t1_6[16]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \t1_6[16]_i_6 
       (.I0(sq_5[9]),
        .I1(sq_5[11]),
        .I2(sq_5[12]),
        .I3(sq_5[10]),
        .O(\t1_6[16]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \t1_6[16]_i_7 
       (.I0(sq_5[8]),
        .I1(sq_5[10]),
        .I2(sq_5[11]),
        .I3(sq_5[9]),
        .O(\t1_6[16]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \t1_6[16]_i_8 
       (.I0(sq_5[7]),
        .I1(sq_5[9]),
        .I2(sq_5[10]),
        .I3(sq_5[8]),
        .O(\t1_6[16]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'hE11E)) 
    \t1_6[16]_i_9 
       (.I0(sq_5[8]),
        .I1(sq_5[6]),
        .I2(sq_5[9]),
        .I3(sq_5[7]),
        .O(\t1_6[16]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \t1_6[20]_i_2 
       (.I0(sq_5[13]),
        .I1(sq_5[15]),
        .O(\t1_6[20]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \t1_6[20]_i_3 
       (.I0(sq_5[15]),
        .I1(sq_5[13]),
        .O(\t1_6[20]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \t1_6[20]_i_4 
       (.I0(sq_5[13]),
        .I1(sq_5[11]),
        .O(\t1_6[20]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \t1_6[20]_i_5 
       (.I0(sq_5[12]),
        .I1(sq_5[10]),
        .O(\t1_6[20]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h1EE1)) 
    \t1_6[20]_i_6 
       (.I0(sq_5[15]),
        .I1(sq_5[13]),
        .I2(sq_5[16]),
        .I3(sq_5[14]),
        .O(\t1_6[20]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h6999)) 
    \t1_6[20]_i_7 
       (.I0(sq_5[15]),
        .I1(sq_5[13]),
        .I2(sq_5[12]),
        .I3(sq_5[14]),
        .O(\t1_6[20]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \t1_6[20]_i_8 
       (.I0(sq_5[11]),
        .I1(sq_5[13]),
        .I2(sq_5[14]),
        .I3(sq_5[12]),
        .O(\t1_6[20]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \t1_6[20]_i_9 
       (.I0(sq_5[10]),
        .I1(sq_5[12]),
        .I2(sq_5[13]),
        .I3(sq_5[11]),
        .O(\t1_6[20]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \t1_6[24]_i_2 
       (.I0(sq_5[17]),
        .I1(sq_5[15]),
        .O(\t1_6[24]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \t1_6[24]_i_3 
       (.I0(sq_5[14]),
        .I1(sq_5[16]),
        .O(\t1_6[24]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \t1_6[24]_i_4 
       (.I0(sq_5[16]),
        .I1(sq_5[17]),
        .O(\t1_6[24]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h87)) 
    \t1_6[24]_i_5 
       (.I0(sq_5[15]),
        .I1(sq_5[17]),
        .I2(sq_5[16]),
        .O(\t1_6[24]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'hE11E)) 
    \t1_6[24]_i_6 
       (.I0(sq_5[16]),
        .I1(sq_5[14]),
        .I2(sq_5[17]),
        .I3(sq_5[15]),
        .O(\t1_6[24]_i_6_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \t1_6[8]_i_2 
       (.I0(sq_5[3]),
        .O(\t1_6[8]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \t1_6[8]_i_3 
       (.I0(sq_5[3]),
        .I1(sq_5[4]),
        .I2(sq_5[2]),
        .O(\t1_6[8]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \t1_6[8]_i_4 
       (.I0(sq_5[3]),
        .O(\t1_6[8]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \t1_6[8]_i_5 
       (.I0(sq_5[0]),
        .I1(sq_5[2]),
        .O(\t1_6[8]_i_5_n_0 ));
  FDRE \t1_6_reg[10] 
       (.C(clk),
        .CE(t1_60),
        .D(\t1_6_reg[12]_i_1_n_6 ),
        .Q(t1_6[10]),
        .R(1'b0));
  FDRE \t1_6_reg[11] 
       (.C(clk),
        .CE(t1_60),
        .D(\t1_6_reg[12]_i_1_n_5 ),
        .Q(t1_6[11]),
        .R(1'b0));
  FDRE \t1_6_reg[12] 
       (.C(clk),
        .CE(t1_60),
        .D(\t1_6_reg[12]_i_1_n_4 ),
        .Q(t1_6[12]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \t1_6_reg[12]_i_1 
       (.CI(\t1_6_reg[8]_i_1_n_0 ),
        .CO({\t1_6_reg[12]_i_1_n_0 ,\NLW_t1_6_reg[12]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\t1_6[12]_i_2_n_0 ,\t1_6[12]_i_3_n_0 ,\t1_6[12]_i_4_n_0 ,\t1_6[12]_i_5_n_0 }),
        .O({\t1_6_reg[12]_i_1_n_4 ,\t1_6_reg[12]_i_1_n_5 ,\t1_6_reg[12]_i_1_n_6 ,\t1_6_reg[12]_i_1_n_7 }),
        .S({\t1_6[12]_i_6_n_0 ,\t1_6[12]_i_7_n_0 ,\t1_6[12]_i_8_n_0 ,\t1_6[12]_i_9_n_0 }));
  FDRE \t1_6_reg[13] 
       (.C(clk),
        .CE(t1_60),
        .D(\t1_6_reg[16]_i_1_n_7 ),
        .Q(t1_6[13]),
        .R(1'b0));
  FDRE \t1_6_reg[14] 
       (.C(clk),
        .CE(t1_60),
        .D(\t1_6_reg[16]_i_1_n_6 ),
        .Q(t1_6[14]),
        .R(1'b0));
  FDRE \t1_6_reg[15] 
       (.C(clk),
        .CE(t1_60),
        .D(\t1_6_reg[16]_i_1_n_5 ),
        .Q(t1_6[15]),
        .R(1'b0));
  FDRE \t1_6_reg[16] 
       (.C(clk),
        .CE(t1_60),
        .D(\t1_6_reg[16]_i_1_n_4 ),
        .Q(t1_6[16]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \t1_6_reg[16]_i_1 
       (.CI(\t1_6_reg[12]_i_1_n_0 ),
        .CO({\t1_6_reg[16]_i_1_n_0 ,\NLW_t1_6_reg[16]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\t1_6[16]_i_2_n_0 ,\t1_6[16]_i_3_n_0 ,\t1_6[16]_i_4_n_0 ,\t1_6[16]_i_5_n_0 }),
        .O({\t1_6_reg[16]_i_1_n_4 ,\t1_6_reg[16]_i_1_n_5 ,\t1_6_reg[16]_i_1_n_6 ,\t1_6_reg[16]_i_1_n_7 }),
        .S({\t1_6[16]_i_6_n_0 ,\t1_6[16]_i_7_n_0 ,\t1_6[16]_i_8_n_0 ,\t1_6[16]_i_9_n_0 }));
  FDRE \t1_6_reg[17] 
       (.C(clk),
        .CE(t1_60),
        .D(\t1_6_reg[20]_i_1_n_7 ),
        .Q(t1_6[17]),
        .R(1'b0));
  FDRE \t1_6_reg[18] 
       (.C(clk),
        .CE(t1_60),
        .D(\t1_6_reg[20]_i_1_n_6 ),
        .Q(t1_6[18]),
        .R(1'b0));
  FDRE \t1_6_reg[19] 
       (.C(clk),
        .CE(t1_60),
        .D(\t1_6_reg[20]_i_1_n_5 ),
        .Q(t1_6[19]),
        .R(1'b0));
  FDRE \t1_6_reg[20] 
       (.C(clk),
        .CE(t1_60),
        .D(\t1_6_reg[20]_i_1_n_4 ),
        .Q(t1_6[20]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \t1_6_reg[20]_i_1 
       (.CI(\t1_6_reg[16]_i_1_n_0 ),
        .CO({\t1_6_reg[20]_i_1_n_0 ,\NLW_t1_6_reg[20]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\t1_6[20]_i_2_n_0 ,\t1_6[20]_i_3_n_0 ,\t1_6[20]_i_4_n_0 ,\t1_6[20]_i_5_n_0 }),
        .O({\t1_6_reg[20]_i_1_n_4 ,\t1_6_reg[20]_i_1_n_5 ,\t1_6_reg[20]_i_1_n_6 ,\t1_6_reg[20]_i_1_n_7 }),
        .S({\t1_6[20]_i_6_n_0 ,\t1_6[20]_i_7_n_0 ,\t1_6[20]_i_8_n_0 ,\t1_6[20]_i_9_n_0 }));
  FDRE \t1_6_reg[21] 
       (.C(clk),
        .CE(t1_60),
        .D(\t1_6_reg[24]_i_1_n_7 ),
        .Q(t1_6[21]),
        .R(1'b0));
  FDRE \t1_6_reg[22] 
       (.C(clk),
        .CE(t1_60),
        .D(\t1_6_reg[24]_i_1_n_6 ),
        .Q(t1_6[22]),
        .R(1'b0));
  FDRE \t1_6_reg[23] 
       (.C(clk),
        .CE(t1_60),
        .D(\t1_6_reg[24]_i_1_n_5 ),
        .Q(t1_6[23]),
        .R(1'b0));
  FDRE \t1_6_reg[24] 
       (.C(clk),
        .CE(t1_60),
        .D(\t1_6_reg[24]_i_1_n_0 ),
        .Q(t1_6[24]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \t1_6_reg[24]_i_1 
       (.CI(\t1_6_reg[20]_i_1_n_0 ),
        .CO({\t1_6_reg[24]_i_1_n_0 ,\NLW_t1_6_reg[24]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,sq_5[16],\t1_6[24]_i_2_n_0 ,\t1_6[24]_i_3_n_0 }),
        .O({\NLW_t1_6_reg[24]_i_1_O_UNCONNECTED [3],\t1_6_reg[24]_i_1_n_5 ,\t1_6_reg[24]_i_1_n_6 ,\t1_6_reg[24]_i_1_n_7 }),
        .S({1'b1,\t1_6[24]_i_4_n_0 ,\t1_6[24]_i_5_n_0 ,\t1_6[24]_i_6_n_0 }));
  FDRE \t1_6_reg[4] 
       (.C(clk),
        .CE(t1_60),
        .D(sq_5[0]),
        .Q(t1_6[4]),
        .R(1'b0));
  FDRE \t1_6_reg[6] 
       (.C(clk),
        .CE(t1_60),
        .D(\t1_6_reg[8]_i_1_n_6 ),
        .Q(t1_6[6]),
        .R(1'b0));
  FDRE \t1_6_reg[7] 
       (.C(clk),
        .CE(t1_60),
        .D(\t1_6_reg[8]_i_1_n_5 ),
        .Q(t1_6[7]),
        .R(1'b0));
  FDRE \t1_6_reg[8] 
       (.C(clk),
        .CE(t1_60),
        .D(\t1_6_reg[8]_i_1_n_4 ),
        .Q(t1_6[8]),
        .R(1'b0));
  (* OPT_MODIFIED = "PROPCONST SWEEP" *) 
  CARRY4 \t1_6_reg[8]_i_1 
       (.CI(1'b0),
        .CO({\t1_6_reg[8]_i_1_n_0 ,\NLW_t1_6_reg[8]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({sq_5[3],\t1_6[8]_i_2_n_0 ,sq_5[0],1'b0}),
        .O({\t1_6_reg[8]_i_1_n_4 ,\t1_6_reg[8]_i_1_n_5 ,\t1_6_reg[8]_i_1_n_6 ,\NLW_t1_6_reg[8]_i_1_O_UNCONNECTED [0]}),
        .S({\t1_6[8]_i_3_n_0 ,\t1_6[8]_i_4_n_0 ,\t1_6[8]_i_5_n_0 ,1'b0}));
  FDRE \t1_6_reg[9] 
       (.C(clk),
        .CE(t1_60),
        .D(\t1_6_reg[12]_i_1_n_7 ),
        .Q(t1_6[9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h9)) 
    \t2_6[10]_i_2 
       (.I0(sq_5[8]),
        .I1(sq_5[6]),
        .O(\t2_6[10]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \t2_6[10]_i_3 
       (.I0(sq_5[7]),
        .I1(sq_5[5]),
        .O(\t2_6[10]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \t2_6[10]_i_4 
       (.I0(sq_5[6]),
        .I1(sq_5[4]),
        .O(\t2_6[10]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \t2_6[10]_i_5 
       (.I0(sq_5[5]),
        .I1(sq_5[3]),
        .O(\t2_6[10]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \t2_6[14]_i_2 
       (.I0(sq_5[12]),
        .I1(sq_5[10]),
        .O(\t2_6[14]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \t2_6[14]_i_3 
       (.I0(sq_5[11]),
        .I1(sq_5[9]),
        .O(\t2_6[14]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \t2_6[14]_i_4 
       (.I0(sq_5[10]),
        .I1(sq_5[8]),
        .O(\t2_6[14]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \t2_6[14]_i_5 
       (.I0(sq_5[9]),
        .I1(sq_5[7]),
        .O(\t2_6[14]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \t2_6[18]_i_2 
       (.I0(sq_5[16]),
        .I1(sq_5[14]),
        .O(\t2_6[18]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \t2_6[18]_i_3 
       (.I0(sq_5[15]),
        .I1(sq_5[13]),
        .O(\t2_6[18]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \t2_6[18]_i_4 
       (.I0(sq_5[14]),
        .I1(sq_5[12]),
        .O(\t2_6[18]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \t2_6[18]_i_5 
       (.I0(sq_5[13]),
        .I1(sq_5[11]),
        .O(\t2_6[18]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \t2_6[21]_i_2 
       (.I0(sq_5[17]),
        .O(\t2_6[21]_i_2_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \t2_6[21]_i_3 
       (.I0(sq_5[16]),
        .O(\t2_6[21]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \t2_6[21]_i_4 
       (.I0(sq_5[17]),
        .I1(sq_5[15]),
        .O(\t2_6[21]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \t2_6[6]_i_2 
       (.I0(sq_5[4]),
        .I1(sq_5[2]),
        .O(\t2_6[6]_i_2_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \t2_6[6]_i_3 
       (.I0(sq_5[3]),
        .O(\t2_6[6]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \t2_6[6]_i_4 
       (.I0(sq_5[2]),
        .I1(sq_5[0]),
        .O(\t2_6[6]_i_4_n_0 ));
  FDRE \t2_6_reg[10] 
       (.C(clk),
        .CE(t1_60),
        .D(\t2_6_reg[10]_i_1_n_4 ),
        .Q(t2_6[10]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \t2_6_reg[10]_i_1 
       (.CI(\t2_6_reg[6]_i_1_n_0 ),
        .CO({\t2_6_reg[10]_i_1_n_0 ,\NLW_t2_6_reg[10]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(sq_5[6:3]),
        .O({\t2_6_reg[10]_i_1_n_4 ,\t2_6_reg[10]_i_1_n_5 ,\t2_6_reg[10]_i_1_n_6 ,\t2_6_reg[10]_i_1_n_7 }),
        .S({\t2_6[10]_i_2_n_0 ,\t2_6[10]_i_3_n_0 ,\t2_6[10]_i_4_n_0 ,\t2_6[10]_i_5_n_0 }));
  FDRE \t2_6_reg[11] 
       (.C(clk),
        .CE(t1_60),
        .D(\t2_6_reg[14]_i_1_n_7 ),
        .Q(t2_6[11]),
        .R(1'b0));
  FDRE \t2_6_reg[12] 
       (.C(clk),
        .CE(t1_60),
        .D(\t2_6_reg[14]_i_1_n_6 ),
        .Q(t2_6[12]),
        .R(1'b0));
  FDRE \t2_6_reg[13] 
       (.C(clk),
        .CE(t1_60),
        .D(\t2_6_reg[14]_i_1_n_5 ),
        .Q(t2_6[13]),
        .R(1'b0));
  FDRE \t2_6_reg[14] 
       (.C(clk),
        .CE(t1_60),
        .D(\t2_6_reg[14]_i_1_n_4 ),
        .Q(t2_6[14]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \t2_6_reg[14]_i_1 
       (.CI(\t2_6_reg[10]_i_1_n_0 ),
        .CO({\t2_6_reg[14]_i_1_n_0 ,\NLW_t2_6_reg[14]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(sq_5[10:7]),
        .O({\t2_6_reg[14]_i_1_n_4 ,\t2_6_reg[14]_i_1_n_5 ,\t2_6_reg[14]_i_1_n_6 ,\t2_6_reg[14]_i_1_n_7 }),
        .S({\t2_6[14]_i_2_n_0 ,\t2_6[14]_i_3_n_0 ,\t2_6[14]_i_4_n_0 ,\t2_6[14]_i_5_n_0 }));
  FDRE \t2_6_reg[15] 
       (.C(clk),
        .CE(t1_60),
        .D(\t2_6_reg[18]_i_1_n_7 ),
        .Q(t2_6[15]),
        .R(1'b0));
  FDRE \t2_6_reg[16] 
       (.C(clk),
        .CE(t1_60),
        .D(\t2_6_reg[18]_i_1_n_6 ),
        .Q(t2_6[16]),
        .R(1'b0));
  FDRE \t2_6_reg[17] 
       (.C(clk),
        .CE(t1_60),
        .D(\t2_6_reg[18]_i_1_n_5 ),
        .Q(t2_6[17]),
        .R(1'b0));
  FDRE \t2_6_reg[18] 
       (.C(clk),
        .CE(t1_60),
        .D(\t2_6_reg[18]_i_1_n_4 ),
        .Q(t2_6[18]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \t2_6_reg[18]_i_1 
       (.CI(\t2_6_reg[14]_i_1_n_0 ),
        .CO({\t2_6_reg[18]_i_1_n_0 ,\NLW_t2_6_reg[18]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(sq_5[14:11]),
        .O({\t2_6_reg[18]_i_1_n_4 ,\t2_6_reg[18]_i_1_n_5 ,\t2_6_reg[18]_i_1_n_6 ,\t2_6_reg[18]_i_1_n_7 }),
        .S({\t2_6[18]_i_2_n_0 ,\t2_6[18]_i_3_n_0 ,\t2_6[18]_i_4_n_0 ,\t2_6[18]_i_5_n_0 }));
  FDRE \t2_6_reg[19] 
       (.C(clk),
        .CE(t1_60),
        .D(\t2_6_reg[21]_i_1_n_7 ),
        .Q(t2_6[19]),
        .R(1'b0));
  FDRE \t2_6_reg[20] 
       (.C(clk),
        .CE(t1_60),
        .D(\t2_6_reg[21]_i_1_n_6 ),
        .Q(t2_6[20]),
        .R(1'b0));
  FDRE \t2_6_reg[21] 
       (.C(clk),
        .CE(t1_60),
        .D(\t2_6_reg[21]_i_1_n_5 ),
        .Q(t2_6[21]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \t2_6_reg[21]_i_1 
       (.CI(\t2_6_reg[18]_i_1_n_0 ),
        .CO(\NLW_t2_6_reg[21]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,sq_5[16:15]}),
        .O({\NLW_t2_6_reg[21]_i_1_O_UNCONNECTED [3],\t2_6_reg[21]_i_1_n_5 ,\t2_6_reg[21]_i_1_n_6 ,\t2_6_reg[21]_i_1_n_7 }),
        .S({1'b0,\t2_6[21]_i_2_n_0 ,\t2_6[21]_i_3_n_0 ,\t2_6[21]_i_4_n_0 }));
  FDRE \t2_6_reg[4] 
       (.C(clk),
        .CE(t1_60),
        .D(\t2_6_reg[6]_i_1_n_6 ),
        .Q(t2_6[4]),
        .R(1'b0));
  FDRE \t2_6_reg[5] 
       (.C(clk),
        .CE(t1_60),
        .D(\t2_6_reg[6]_i_1_n_5 ),
        .Q(t2_6[5]),
        .R(1'b0));
  FDRE \t2_6_reg[6] 
       (.C(clk),
        .CE(t1_60),
        .D(\t2_6_reg[6]_i_1_n_4 ),
        .Q(t2_6[6]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \t2_6_reg[6]_i_1 
       (.CI(1'b0),
        .CO({\t2_6_reg[6]_i_1_n_0 ,\NLW_t2_6_reg[6]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({sq_5[2],1'b0,sq_5[0],1'b1}),
        .O({\t2_6_reg[6]_i_1_n_4 ,\t2_6_reg[6]_i_1_n_5 ,\t2_6_reg[6]_i_1_n_6 ,\NLW_t2_6_reg[6]_i_1_O_UNCONNECTED [0]}),
        .S({\t2_6[6]_i_2_n_0 ,\t2_6[6]_i_3_n_0 ,\t2_6[6]_i_4_n_0 ,sq_5[0]}));
  FDRE \t2_6_reg[7] 
       (.C(clk),
        .CE(t1_60),
        .D(\t2_6_reg[10]_i_1_n_7 ),
        .Q(t2_6[7]),
        .R(1'b0));
  FDRE \t2_6_reg[8] 
       (.C(clk),
        .CE(t1_60),
        .D(\t2_6_reg[10]_i_1_n_6 ),
        .Q(t2_6[8]),
        .R(1'b0));
  FDRE \t2_6_reg[9] 
       (.C(clk),
        .CE(t1_60),
        .D(\t2_6_reg[10]_i_1_n_5 ),
        .Q(t2_6[9]),
        .R(1'b0));
  LUT4 #(
    .INIT(16'hF8FF)) 
    \u_3[3]_i_2 
       (.I0(\z_3[0]_i_2_n_0 ),
        .I1(rem_2[7]),
        .I2(rem_2[8]),
        .I3(rem_2[2]),
        .O(\u_3[3]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h07F8)) 
    \u_3[3]_i_3 
       (.I0(\z_3[0]_i_2_n_0 ),
        .I1(rem_2[7]),
        .I2(rem_2[8]),
        .I3(rem_2[2]),
        .O(\u_3[3]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \u_3[3]_i_4 
       (.I0(rem_2[1]),
        .O(\u_3[3]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hF8FF0700)) 
    \u_3[3]_i_5 
       (.I0(\z_3[0]_i_2_n_0 ),
        .I1(rem_2[7]),
        .I2(rem_2[8]),
        .I3(rem_2[2]),
        .I4(rem_2[3]),
        .O(\u_3[3]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \u_3[3]_i_6 
       (.I0(rem_2[2]),
        .O(\u_3[3]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'h07)) 
    \u_3[3]_i_7 
       (.I0(\z_3[0]_i_2_n_0 ),
        .I1(rem_2[7]),
        .I2(rem_2[8]),
        .O(\u_3[3]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'h07)) 
    \u_3[7]_i_2 
       (.I0(\z_3[0]_i_2_n_0 ),
        .I1(rem_2[7]),
        .I2(rem_2[8]),
        .O(d3));
  LUT3 #(
    .INIT(8'h07)) 
    \u_3[7]_i_3 
       (.I0(\z_3[0]_i_2_n_0 ),
        .I1(rem_2[7]),
        .I2(rem_2[8]),
        .O(\u_3[7]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \u_3[7]_i_4 
       (.I0(rem_2[7]),
        .O(\u_3[7]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h07F8)) 
    \u_3[7]_i_5 
       (.I0(\z_3[0]_i_2_n_0 ),
        .I1(rem_2[7]),
        .I2(rem_2[8]),
        .I3(rem_2[6]),
        .O(\u_3[7]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \u_3[7]_i_6 
       (.I0(rem_2[5]),
        .O(\u_3[7]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h07F8)) 
    \u_3[7]_i_7 
       (.I0(\z_3[0]_i_2_n_0 ),
        .I1(rem_2[7]),
        .I2(rem_2[8]),
        .I3(rem_2[4]),
        .O(\u_3[7]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \u_3[8]_i_2 
       (.I0(\z_3[0]_i_2_n_0 ),
        .I1(rem_2[7]),
        .I2(rem_2[8]),
        .O(\u_3[8]_i_2_n_0 ));
  FDRE \u_3_reg[0] 
       (.C(clk),
        .CE(u_30),
        .D(\u_3_reg[3]_i_1_n_7 ),
        .Q(\u_3_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \u_3_reg[1] 
       (.C(clk),
        .CE(u_30),
        .D(\u_3_reg[3]_i_1_n_6 ),
        .Q(\u_3_reg_n_0_[1] ),
        .R(1'b0));
  FDRE \u_3_reg[2] 
       (.C(clk),
        .CE(u_30),
        .D(\u_3_reg[3]_i_1_n_5 ),
        .Q(\u_3_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \u_3_reg[3] 
       (.C(clk),
        .CE(u_30),
        .D(\u_3_reg[3]_i_1_n_4 ),
        .Q(\u_3_reg_n_0_[3] ),
        .R(1'b0));
  (* OPT_MODIFIED = "PROPCONST SWEEP" *) 
  CARRY4 \u_3_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\u_3_reg[3]_i_1_n_0 ,\NLW_u_3_reg[3]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b1),
        .DI({\u_3[3]_i_2_n_0 ,\u_3[3]_i_3_n_0 ,\u_3[3]_i_4_n_0 ,1'b1}),
        .O({\u_3_reg[3]_i_1_n_4 ,\u_3_reg[3]_i_1_n_5 ,\u_3_reg[3]_i_1_n_6 ,\u_3_reg[3]_i_1_n_7 }),
        .S({\u_3[3]_i_5_n_0 ,\u_3[3]_i_6_n_0 ,rem_2[1],\u_3[3]_i_7_n_0 }));
  FDRE \u_3_reg[4] 
       (.C(clk),
        .CE(u_30),
        .D(\u_3_reg[7]_i_1_n_7 ),
        .Q(\u_3_reg_n_0_[4] ),
        .R(1'b0));
  FDRE \u_3_reg[5] 
       (.C(clk),
        .CE(u_30),
        .D(\u_3_reg[7]_i_1_n_6 ),
        .Q(uh[0]),
        .R(1'b0));
  FDRE \u_3_reg[6] 
       (.C(clk),
        .CE(u_30),
        .D(\u_3_reg[7]_i_1_n_5 ),
        .Q(uh[1]),
        .R(1'b0));
  FDRE \u_3_reg[7] 
       (.C(clk),
        .CE(u_30),
        .D(\u_3_reg[7]_i_1_n_4 ),
        .Q(uh[2]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \u_3_reg[7]_i_1 
       (.CI(\u_3_reg[3]_i_1_n_0 ),
        .CO({\u_3_reg[7]_i_1_n_0 ,\NLW_u_3_reg[7]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,d3,1'b0,\u_3[7]_i_3_n_0 }),
        .O({\u_3_reg[7]_i_1_n_4 ,\u_3_reg[7]_i_1_n_5 ,\u_3_reg[7]_i_1_n_6 ,\u_3_reg[7]_i_1_n_7 }),
        .S({\u_3[7]_i_4_n_0 ,\u_3[7]_i_5_n_0 ,\u_3[7]_i_6_n_0 ,\u_3[7]_i_7_n_0 }));
  FDRE \u_3_reg[8] 
       (.C(clk),
        .CE(u_30),
        .D(\u_3_reg[8]_i_1_n_7 ),
        .Q(uh[3]),
        .R(1'b0));
  CARRY4 \u_3_reg[8]_i_1 
       (.CI(\u_3_reg[7]_i_1_n_0 ),
        .CO(\NLW_u_3_reg[8]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_u_3_reg[8]_i_1_O_UNCONNECTED [3:1],\u_3_reg[8]_i_1_n_7 }),
        .S({1'b0,1'b0,1'b0,\u_3[8]_i_2_n_0 }));
  FDRE vld_1_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_i0),
        .Q(vld_1),
        .R(rst_n_0));
  FDRE vld_2_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_1),
        .Q(vld_2),
        .R(rst_n_0));
  FDRE vld_3_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_2),
        .Q(vld_3),
        .R(rst_n_0));
  FDRE vld_4_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_3),
        .Q(vld_4),
        .R(rst_n_0));
  FDRE vld_5_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_4),
        .Q(vld_5),
        .R(rst_n_0));
  FDRE vld_6_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_5),
        .Q(vld_6),
        .R(rst_n_0));
  FDRE vld_7_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_6),
        .Q(vld_7),
        .R(rst_n_0));
  FDRE vld_8_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_7),
        .Q(vld_8),
        .R(rst_n_0));
  FDRE vld_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_8),
        .Q(iexp_vld),
        .R(rst_n_0));
  FDRE \z_1_reg[1] 
       (.C(clk),
        .CE(E),
        .D(D),
        .Q(z_1),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hAAAAFFAAAAAA30AA)) 
    \z_2[0]_i_1 
       (.I0(z_2[0]),
        .I1(\rem_2[6]_i_2_n_0 ),
        .I2(\rem_2[6]_i_4_n_0 ),
        .I3(vld_1),
        .I4(zero_1),
        .I5(\rem_2[7]_i_2_n_0 ),
        .O(\z_2[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAAFAAACA)) 
    \z_2[1]_i_1 
       (.I0(z_2[1]),
        .I1(\rem_2[6]_i_2_n_0 ),
        .I2(vld_1),
        .I3(zero_1),
        .I4(\rem_2[7]_i_2_n_0 ),
        .O(\z_2[1]_i_1_n_0 ));
  FDRE \z_2_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\z_2[0]_i_1_n_0 ),
        .Q(z_2[0]),
        .R(1'b0));
  FDRE \z_2_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\z_2[1]_i_1_n_0 ),
        .Q(z_2[1]),
        .R(1'b0));
  FDRE \z_2_reg[2] 
       (.C(clk),
        .CE(rem_20),
        .D(\rem_1_reg_n_0_[3] ),
        .Q(z_2[2]),
        .R(1'b0));
  (* \PinAttr:D:HOLD_DETOUR  = "184" *) 
  FDRE \z_2_reg[3] 
       (.C(clk),
        .CE(rem_20),
        .D(z_1),
        .Q(z_2[3]),
        .R(1'b0));
  LUT3 #(
    .INIT(8'hF8)) 
    \z_3[0]_i_1 
       (.I0(\z_3[0]_i_2_n_0 ),
        .I1(rem_2[7]),
        .I2(rem_2[8]),
        .O(ge3));
  LUT6 #(
    .INIT(64'hFFFFFFFFAAA80000)) 
    \z_3[0]_i_2 
       (.I0(rem_2[4]),
        .I1(rem_2[3]),
        .I2(rem_2[1]),
        .I3(rem_2[2]),
        .I4(rem_2[5]),
        .I5(rem_2[6]),
        .O(\z_3[0]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \z_3[4]_i_1 
       (.I0(vld_2),
        .I1(zero_2),
        .O(u_30));
  FDRE \z_3_reg[0] 
       (.C(clk),
        .CE(u_30),
        .D(ge3),
        .Q(z_3[0]),
        .R(1'b0));
  FDRE \z_3_reg[1] 
       (.C(clk),
        .CE(u_30),
        .D(z_2[0]),
        .Q(z_3[1]),
        .R(1'b0));
  FDRE \z_3_reg[2] 
       (.C(clk),
        .CE(u_30),
        .D(z_2[1]),
        .Q(z_3[2]),
        .R(1'b0));
  FDRE \z_3_reg[3] 
       (.C(clk),
        .CE(u_30),
        .D(z_2[2]),
        .Q(z_3[3]),
        .R(1'b0));
  FDRE \z_3_reg[4] 
       (.C(clk),
        .CE(u_30),
        .D(z_2[3]),
        .Q(z_3[4]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h2)) 
    \z_4[4]_i_1 
       (.I0(vld_3),
        .I1(zero_3),
        .O(hh_40));
  FDRE \z_4_reg[0] 
       (.C(clk),
        .CE(hh_40),
        .D(z_3[0]),
        .Q(z_4[0]),
        .R(1'b0));
  FDRE \z_4_reg[1] 
       (.C(clk),
        .CE(hh_40),
        .D(z_3[1]),
        .Q(z_4[1]),
        .R(1'b0));
  FDRE \z_4_reg[2] 
       (.C(clk),
        .CE(hh_40),
        .D(z_3[2]),
        .Q(z_4[2]),
        .R(1'b0));
  FDRE \z_4_reg[3] 
       (.C(clk),
        .CE(hh_40),
        .D(z_3[3]),
        .Q(z_4[3]),
        .R(1'b0));
  FDRE \z_4_reg[4] 
       (.C(clk),
        .CE(hh_40),
        .D(z_3[4]),
        .Q(z_4[4]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h2)) 
    \z_5[4]_i_1 
       (.I0(vld_4),
        .I1(zero_4),
        .O(sq_50));
  FDRE \z_5_reg[0] 
       (.C(clk),
        .CE(sq_50),
        .D(z_4[0]),
        .Q(z_5[0]),
        .R(1'b0));
  FDRE \z_5_reg[1] 
       (.C(clk),
        .CE(sq_50),
        .D(z_4[1]),
        .Q(z_5[1]),
        .R(1'b0));
  FDRE \z_5_reg[2] 
       (.C(clk),
        .CE(sq_50),
        .D(z_4[2]),
        .Q(z_5[2]),
        .R(1'b0));
  FDRE \z_5_reg[3] 
       (.C(clk),
        .CE(sq_50),
        .D(z_4[3]),
        .Q(z_5[3]),
        .R(1'b0));
  FDRE \z_5_reg[4] 
       (.C(clk),
        .CE(sq_50),
        .D(z_4[4]),
        .Q(z_5[4]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h2)) 
    \z_6[4]_i_1 
       (.I0(vld_5),
        .I1(zero_5),
        .O(t1_60));
  FDRE \z_6_reg[0] 
       (.C(clk),
        .CE(t1_60),
        .D(z_5[0]),
        .Q(z_6[0]),
        .R(1'b0));
  FDRE \z_6_reg[1] 
       (.C(clk),
        .CE(t1_60),
        .D(z_5[1]),
        .Q(z_6[1]),
        .R(1'b0));
  FDRE \z_6_reg[2] 
       (.C(clk),
        .CE(t1_60),
        .D(z_5[2]),
        .Q(z_6[2]),
        .R(1'b0));
  FDRE \z_6_reg[3] 
       (.C(clk),
        .CE(t1_60),
        .D(z_5[3]),
        .Q(z_6[3]),
        .R(1'b0));
  FDRE \z_6_reg[4] 
       (.C(clk),
        .CE(t1_60),
        .D(z_5[4]),
        .Q(z_6[4]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h2)) 
    \z_7[4]_i_1 
       (.I0(vld_6),
        .I1(zero_6),
        .O(l_70));
  FDRE \z_7_reg[0] 
       (.C(clk),
        .CE(l_70),
        .D(z_6[0]),
        .Q(z_7[0]),
        .R(1'b0));
  FDRE \z_7_reg[1] 
       (.C(clk),
        .CE(l_70),
        .D(z_6[1]),
        .Q(z_7[1]),
        .R(1'b0));
  FDRE \z_7_reg[2] 
       (.C(clk),
        .CE(l_70),
        .D(z_6[2]),
        .Q(z_7[2]),
        .R(1'b0));
  FDRE \z_7_reg[3] 
       (.C(clk),
        .CE(l_70),
        .D(z_6[3]),
        .Q(z_7[3]),
        .R(1'b0));
  FDRE \z_7_reg[4] 
       (.C(clk),
        .CE(l_70),
        .D(z_6[4]),
        .Q(z_7[4]),
        .R(1'b0));
  FDRE zero_1_reg
       (.C(clk),
        .CE(1'b1),
        .D(zero_1_reg_0),
        .Q(zero_1),
        .R(1'b0));
  LUT3 #(
    .INIT(8'hB8)) 
    zero_2_i_1
       (.I0(zero_1),
        .I1(vld_1),
        .I2(zero_2),
        .O(zero_2_i_1_n_0));
  FDRE zero_2_reg
       (.C(clk),
        .CE(1'b1),
        .D(zero_2_i_1_n_0),
        .Q(zero_2),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    zero_3_i_1
       (.I0(zero_2),
        .I1(vld_2),
        .I2(zero_3),
        .O(zero_3_i_1_n_0));
  FDRE zero_3_reg
       (.C(clk),
        .CE(1'b1),
        .D(zero_3_i_1_n_0),
        .Q(zero_3),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    zero_4_i_1
       (.I0(zero_3),
        .I1(vld_3),
        .I2(zero_4),
        .O(zero_4_i_1_n_0));
  FDRE zero_4_reg
       (.C(clk),
        .CE(1'b1),
        .D(zero_4_i_1_n_0),
        .Q(zero_4),
        .R(1'b0));
  (* \PinAttr:I2:HOLD_DETOUR  = "189" *) 
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    zero_5_i_1
       (.I0(zero_4),
        .I1(vld_4),
        .I2(zero_5),
        .O(zero_5_i_1_n_0));
  FDRE zero_5_reg
       (.C(clk),
        .CE(1'b1),
        .D(zero_5_i_1_n_0),
        .Q(zero_5),
        .R(1'b0));
  (* \PinAttr:I0:HOLD_DETOUR  = "189" *) 
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    zero_6_i_1
       (.I0(zero_5),
        .I1(vld_5),
        .I2(zero_6),
        .O(zero_6_i_1_n_0));
  FDRE zero_6_reg
       (.C(clk),
        .CE(1'b1),
        .D(zero_6_i_1_n_0),
        .Q(zero_6),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    zero_7_i_1
       (.I0(zero_6),
        .I1(vld_6),
        .I2(zero_7),
        .O(zero_7_i_1_n_0));
  FDRE zero_7_reg
       (.C(clk),
        .CE(1'b1),
        .D(zero_7_i_1_n_0),
        .Q(zero_7),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    zero_8_i_1
       (.I0(zero_7),
        .I1(vld_7),
        .I2(zero_8),
        .O(zero_8_i_1_n_0));
  FDRE zero_8_reg
       (.C(clk),
        .CE(1'b1),
        .D(zero_8_i_1_n_0),
        .Q(zero_8),
        .R(1'b0));
  FDRE \zf_8_reg[0] 
       (.C(clk),
        .CE(ls_80),
        .D(z_7[0]),
        .Q(zf_8[0]),
        .R(1'b0));
  FDRE \zf_8_reg[1] 
       (.C(clk),
        .CE(ls_80),
        .D(z_7[1]),
        .Q(zf_8[1]),
        .R(1'b0));
endmodule

module softmax_exp_pla
   (pla_vld,
    \e_q_reg[15]_0 ,
    \e_q_reg[14]_0 ,
    \e_q_reg[13]_0 ,
    \e_q_reg[12]_0 ,
    \e_q_reg[11]_0 ,
    \e_q_reg[10]_0 ,
    \e_q_reg[9]_0 ,
    \e_q_reg[8]_0 ,
    \e_q_reg[7]_0 ,
    \e_q_reg[6]_0 ,
    \e_q_reg[5]_0 ,
    \e_q_reg[4]_0 ,
    \e_q_reg[3]_0 ,
    \e_q_reg[2]_0 ,
    \e_q_reg[1]_0 ,
    \e_q_reg[0]_0 ,
    zero_a,
    \e_q_reg[16]_0 ,
    pla_last,
    last_o_reg_0,
    vld_i03_out,
    clk,
    zero_a_reg_0,
    last_a0,
    last_o_reg_1,
    \w_b_reg[15]_0 ,
    E,
    D,
    \idx_a_reg[6]_0 );
  output pla_vld;
  output \e_q_reg[15]_0 ;
  output \e_q_reg[14]_0 ;
  output \e_q_reg[13]_0 ;
  output \e_q_reg[12]_0 ;
  output \e_q_reg[11]_0 ;
  output \e_q_reg[10]_0 ;
  output \e_q_reg[9]_0 ;
  output \e_q_reg[8]_0 ;
  output \e_q_reg[7]_0 ;
  output \e_q_reg[6]_0 ;
  output \e_q_reg[5]_0 ;
  output \e_q_reg[4]_0 ;
  output \e_q_reg[3]_0 ;
  output \e_q_reg[2]_0 ;
  output \e_q_reg[1]_0 ;
  output \e_q_reg[0]_0 ;
  output zero_a;
  output \e_q_reg[16]_0 ;
  output pla_last;
  input last_o_reg_0;
  input vld_i03_out;
  input clk;
  input zero_a_reg_0;
  input last_a0;
  input last_o_reg_1;
  input [1:0]\w_b_reg[15]_0 ;
  input [0:0]E;
  input [3:0]D;
  input [6:0]\idx_a_reg[6]_0 ;

  wire [23:8]C;
  wire [3:0]D;
  wire [0:0]E;
  (* RTL_KEEP = "true" *) wire [15:0]b_b;
  wire \b_b[0]_i_2_n_0 ;
  wire \b_b[0]_i_3_n_0 ;
  wire \b_b[0]_i_4_n_0 ;
  wire \b_b[0]_i_5_n_0 ;
  wire \b_b[0]_i_6_n_0 ;
  wire \b_b[0]_i_7_n_0 ;
  wire \b_b[10]_i_2_n_0 ;
  wire \b_b[10]_i_3_n_0 ;
  wire \b_b[10]_i_4_n_0 ;
  wire \b_b[10]_i_5_n_0 ;
  wire \b_b[11]_i_2_n_0 ;
  wire \b_b[11]_i_3_n_0 ;
  wire \b_b[11]_i_4_n_0 ;
  wire \b_b[11]_i_5_n_0 ;
  wire \b_b[11]_i_6_n_0 ;
  wire \b_b[12]_i_2_n_0 ;
  wire \b_b[12]_i_3_n_0 ;
  wire \b_b[12]_i_4_n_0 ;
  wire \b_b[12]_i_5_n_0 ;
  wire \b_b[12]_i_6_n_0 ;
  wire \b_b[13]_i_2_n_0 ;
  wire \b_b[13]_i_3_n_0 ;
  wire \b_b[13]_i_4_n_0 ;
  wire \b_b[13]_i_5_n_0 ;
  wire \b_b[13]_i_6_n_0 ;
  wire \b_b[14]_i_2_n_0 ;
  wire \b_b[14]_i_3_n_0 ;
  wire \b_b[14]_i_4_n_0 ;
  wire \b_b[14]_i_5_n_0 ;
  wire \b_b[14]_i_6_n_0 ;
  wire \b_b[15]_i_3_n_0 ;
  wire \b_b[15]_i_4_n_0 ;
  wire \b_b[15]_i_5_n_0 ;
  wire \b_b[1]_i_2_n_0 ;
  wire \b_b[1]_i_3_n_0 ;
  wire \b_b[1]_i_4_n_0 ;
  wire \b_b[1]_i_5_n_0 ;
  wire \b_b[1]_i_6_n_0 ;
  wire \b_b[1]_i_7_n_0 ;
  wire \b_b[2]_i_2_n_0 ;
  wire \b_b[2]_i_3_n_0 ;
  wire \b_b[2]_i_4_n_0 ;
  wire \b_b[2]_i_5_n_0 ;
  wire \b_b[2]_i_6_n_0 ;
  wire \b_b[2]_i_7_n_0 ;
  wire \b_b[3]_i_2_n_0 ;
  wire \b_b[3]_i_3_n_0 ;
  wire \b_b[3]_i_4_n_0 ;
  wire \b_b[3]_i_5_n_0 ;
  wire \b_b[3]_i_6_n_0 ;
  wire \b_b[4]_i_3_n_0 ;
  wire \b_b[4]_i_4_n_0 ;
  wire \b_b[4]_i_5_n_0 ;
  wire \b_b[4]_i_6_n_0 ;
  wire \b_b[4]_i_7_n_0 ;
  wire \b_b[5]_i_2_n_0 ;
  wire \b_b[5]_i_3_n_0 ;
  wire \b_b[5]_i_4_n_0 ;
  wire \b_b[5]_i_5_n_0 ;
  wire \b_b[6]_i_2_n_0 ;
  wire \b_b[6]_i_3_n_0 ;
  wire \b_b[6]_i_4_n_0 ;
  wire \b_b[7]_i_2_n_0 ;
  wire \b_b[7]_i_3_n_0 ;
  wire \b_b[7]_i_4_n_0 ;
  wire \b_b[7]_i_5_n_0 ;
  wire \b_b[8]_i_2_n_0 ;
  wire \b_b[8]_i_3_n_0 ;
  wire \b_b[8]_i_4_n_0 ;
  wire \b_b[8]_i_5_n_0 ;
  wire \b_b[9]_i_2_n_0 ;
  wire \b_b[9]_i_3_n_0 ;
  wire \b_b[9]_i_4_n_0 ;
  wire \b_b[9]_i_5_n_0 ;
  wire \b_b_reg[4]_i_2_n_0 ;
  wire [15:0]b_c;
  wire clk;
  wire \e_q[15]_i_1_n_0 ;
  wire \e_q[15]_i_2_n_0 ;
  wire \e_q[15]_i_3_n_0 ;
  wire \e_q[15]_i_4_n_0 ;
  wire \e_q[15]_i_5_n_0 ;
  wire \e_q[16]_i_1__0_n_0 ;
  wire \e_q[16]_i_2_n_0 ;
  wire \e_q[16]_i_3_n_0 ;
  wire \e_q[16]_i_4_n_0 ;
  wire \e_q_reg[0]_0 ;
  wire \e_q_reg[10]_0 ;
  wire \e_q_reg[11]_0 ;
  wire \e_q_reg[12]_0 ;
  wire \e_q_reg[13]_0 ;
  wire \e_q_reg[14]_0 ;
  wire \e_q_reg[15]_0 ;
  wire \e_q_reg[16]_0 ;
  wire \e_q_reg[1]_0 ;
  wire \e_q_reg[2]_0 ;
  wire \e_q_reg[3]_0 ;
  wire \e_q_reg[4]_0 ;
  wire \e_q_reg[5]_0 ;
  wire \e_q_reg[6]_0 ;
  wire \e_q_reg[7]_0 ;
  wire \e_q_reg[8]_0 ;
  wire \e_q_reg[9]_0 ;
  wire [6:0]idx_a;
  wire [6:0]\idx_a_reg[6]_0 ;
  wire last_a0;
  wire \last_d_reg_srl4___u_exp_g_iexp.u_iexp_last_4_reg_r_n_0 ;
  wire last_e_reg_gate_n_0;
  wire \last_e_reg_u_exp_g_iexp.u_iexp_last_5_reg_r_n_0 ;
  wire last_o_reg_0;
  wire last_o_reg_1;
  wire m_d0;
  wire pla_last;
  wire pla_vld;
  wire [15:0]rom_b;
  wire [15:0]rom_w;
  wire s_e0;
  wire s_e_reg_n_80;
  wire s_e_reg_n_81;
  wire s_e_reg_n_82;
  wire s_e_reg_n_83;
  wire s_e_reg_n_84;
  wire s_e_reg_n_85;
  wire s_e_reg_n_86;
  wire s_e_reg_n_87;
  wire s_e_reg_n_88;
  wire s_e_reg_n_89;
  wire s_e_reg_n_90;
  wire s_e_reg_n_91;
  wire s_e_reg_n_92;
  wire s_e_reg_n_93;
  wire s_e_reg_n_94;
  wire s_e_reg_n_95;
  wire s_e_reg_n_96;
  wire s_e_reg_n_97;
  wire [8:5]t_a;
  (* RTL_KEEP = "true" *) wire [8:0]t_b;
  wire vld_a;
  wire vld_b;
  wire vld_c;
  wire vld_d;
  wire vld_e;
  wire vld_i03_out;
  (* RTL_KEEP = "true" *) wire [15:0]w_b;
  wire \w_b[0]_i_2_n_0 ;
  wire \w_b[0]_i_3_n_0 ;
  wire \w_b[0]_i_4_n_0 ;
  wire \w_b[0]_i_5_n_0 ;
  wire \w_b[0]_i_6_n_0 ;
  wire \w_b[0]_i_7_n_0 ;
  wire \w_b[10]_i_2_n_0 ;
  wire \w_b[10]_i_3_n_0 ;
  wire \w_b[10]_i_4_n_0 ;
  wire \w_b[10]_i_5_n_0 ;
  wire \w_b[10]_i_6_n_0 ;
  wire \w_b[11]_i_2_n_0 ;
  wire \w_b[11]_i_3_n_0 ;
  wire \w_b[11]_i_4_n_0 ;
  wire \w_b[11]_i_5_n_0 ;
  wire \w_b[11]_i_6_n_0 ;
  wire \w_b[12]_i_2_n_0 ;
  wire \w_b[12]_i_3_n_0 ;
  wire \w_b[12]_i_4_n_0 ;
  wire \w_b[12]_i_5_n_0 ;
  wire \w_b[12]_i_6_n_0 ;
  wire \w_b[12]_i_7_n_0 ;
  wire \w_b[13]_i_2_n_0 ;
  wire \w_b[13]_i_3_n_0 ;
  wire \w_b[13]_i_4_n_0 ;
  wire \w_b[13]_i_5_n_0 ;
  wire \w_b[13]_i_6_n_0 ;
  wire \w_b[14]_i_2_n_0 ;
  wire \w_b[14]_i_3_n_0 ;
  wire \w_b[14]_i_4_n_0 ;
  wire \w_b[14]_i_5_n_0 ;
  wire \w_b[14]_i_6_n_0 ;
  wire \w_b[15]_i_2_n_0 ;
  wire \w_b[15]_i_3_n_0 ;
  wire \w_b[15]_i_4_n_0 ;
  wire \w_b[1]_i_2_n_0 ;
  wire \w_b[1]_i_3_n_0 ;
  wire \w_b[1]_i_4_n_0 ;
  wire \w_b[1]_i_5_n_0 ;
  wire \w_b[1]_i_6_n_0 ;
  wire \w_b[1]_i_7_n_0 ;
  wire \w_b[2]_i_2_n_0 ;
  wire \w_b[2]_i_3_n_0 ;
  wire \w_b[2]_i_4_n_0 ;
  wire \w_b[2]_i_5_n_0 ;
  wire \w_b[2]_i_6_n_0 ;
  wire \w_b[2]_i_7_n_0 ;
  wire \w_b[3]_i_2_n_0 ;
  wire \w_b[3]_i_3_n_0 ;
  wire \w_b[3]_i_4_n_0 ;
  wire \w_b[3]_i_5_n_0 ;
  wire \w_b[3]_i_6_n_0 ;
  wire \w_b[3]_i_7_n_0 ;
  wire \w_b[4]_i_2_n_0 ;
  wire \w_b[4]_i_3_n_0 ;
  wire \w_b[4]_i_4_n_0 ;
  wire \w_b[4]_i_5_n_0 ;
  wire \w_b[4]_i_6_n_0 ;
  wire \w_b[4]_i_7_n_0 ;
  wire \w_b[5]_i_2_n_0 ;
  wire \w_b[5]_i_3_n_0 ;
  wire \w_b[5]_i_4_n_0 ;
  wire \w_b[5]_i_5_n_0 ;
  wire \w_b[6]_i_2_n_0 ;
  wire \w_b[6]_i_3_n_0 ;
  wire \w_b[6]_i_4_n_0 ;
  wire \w_b[6]_i_5_n_0 ;
  wire \w_b[7]_i_2_n_0 ;
  wire \w_b[7]_i_3_n_0 ;
  wire \w_b[7]_i_4_n_0 ;
  wire \w_b[7]_i_5_n_0 ;
  wire \w_b[8]_i_2_n_0 ;
  wire \w_b[8]_i_3_n_0 ;
  wire \w_b[8]_i_4_n_0 ;
  wire \w_b[8]_i_5_n_0 ;
  wire \w_b[9]_i_2_n_0 ;
  wire \w_b[9]_i_3_n_0 ;
  wire \w_b[9]_i_4_n_0 ;
  wire \w_b[9]_i_5_n_0 ;
  wire w_b_reg0;
  wire [1:0]\w_b_reg[15]_0 ;
  wire w_c0;
  wire zero_a;
  wire zero_a_reg_0;
  wire zero_b;
  wire zero_b_i_1_n_0;
  wire zero_c;
  wire zero_c_i_1_n_0;
  wire zero_d;
  wire zero_d_i_1_n_0;
  wire zero_e;
  wire zero_e_i_1_n_0;
  wire NLW_s_e_reg_CARRYCASCOUT_UNCONNECTED;
  wire NLW_s_e_reg_MULTSIGNOUT_UNCONNECTED;
  wire NLW_s_e_reg_OVERFLOW_UNCONNECTED;
  wire NLW_s_e_reg_PATTERNBDETECT_UNCONNECTED;
  wire NLW_s_e_reg_PATTERNDETECT_UNCONNECTED;
  wire NLW_s_e_reg_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_s_e_reg_ACOUT_UNCONNECTED;
  wire [17:0]NLW_s_e_reg_BCOUT_UNCONNECTED;
  wire [3:0]NLW_s_e_reg_CARRYOUT_UNCONNECTED;
  wire [47:0]NLW_s_e_reg_P_UNCONNECTED;
  wire [47:0]NLW_s_e_reg_PCOUT_UNCONNECTED;

  LUT6 #(
    .INIT(64'hB8BBBB8888888888)) 
    \b_b[0]_i_2 
       (.I0(\b_b[0]_i_4_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[3]),
        .I3(idx_a[0]),
        .I4(idx_a[1]),
        .I5(idx_a[2]),
        .O(\b_b[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \b_b[0]_i_3 
       (.I0(\b_b[0]_i_5_n_0 ),
        .I1(idx_a[6]),
        .I2(\b_b[0]_i_6_n_0 ),
        .I3(\w_b_reg[15]_0 [1]),
        .I4(\b_b[0]_i_7_n_0 ),
        .O(\b_b[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hE06F9F3CA200A880)) 
    \b_b[0]_i_4 
       (.I0(idx_a[5]),
        .I1(idx_a[1]),
        .I2(idx_a[2]),
        .I3(idx_a[0]),
        .I4(idx_a[3]),
        .I5(idx_a[4]),
        .O(\b_b[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hF3F3471AB8D6A1A8)) 
    \b_b[0]_i_5 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[3]),
        .I3(idx_a[0]),
        .I4(idx_a[1]),
        .I5(idx_a[2]),
        .O(\b_b[0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hB9A39E5E00000000)) 
    \b_b[0]_i_6 
       (.I0(idx_a[2]),
        .I1(idx_a[1]),
        .I2(idx_a[3]),
        .I3(idx_a[0]),
        .I4(idx_a[4]),
        .I5(idx_a[5]),
        .O(\b_b[0]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h73BC0800)) 
    \b_b[0]_i_7 
       (.I0(idx_a[4]),
        .I1(idx_a[1]),
        .I2(idx_a[2]),
        .I3(idx_a[0]),
        .I4(idx_a[3]),
        .O(\b_b[0]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \b_b[10]_i_1 
       (.I0(\b_b[10]_i_2_n_0 ),
        .I1(idx_a[6]),
        .I2(\w_b_reg[15]_0 [1]),
        .I3(\b_b[10]_i_3_n_0 ),
        .I4(\w_b_reg[15]_0 [0]),
        .I5(\b_b[10]_i_4_n_0 ),
        .O(rom_b[10]));
  LUT6 #(
    .INIT(64'h40828208828A02AA)) 
    \b_b[10]_i_2 
       (.I0(idx_a[5]),
        .I1(idx_a[3]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
        .I5(idx_a[4]),
        .O(\b_b[10]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h20AA0000)) 
    \b_b[10]_i_3 
       (.I0(idx_a[3]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[4]),
        .O(\b_b[10]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBB888B8888888888)) 
    \b_b[10]_i_4 
       (.I0(\b_b[10]_i_5_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[0]),
        .I5(idx_a[3]),
        .O(\b_b[10]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h800A2A2200000000)) 
    \b_b[10]_i_5 
       (.I0(idx_a[4]),
        .I1(idx_a[3]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[0]),
        .I5(idx_a[5]),
        .O(\b_b[10]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hB8888888)) 
    \b_b[11]_i_2 
       (.I0(\b_b[11]_i_4_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[0]),
        .I3(idx_a[2]),
        .I4(idx_a[3]),
        .O(\b_b[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80808080808080)) 
    \b_b[11]_i_3 
       (.I0(\b_b[11]_i_5_n_0 ),
        .I1(idx_a[6]),
        .I2(\w_b_reg[15]_0 [1]),
        .I3(idx_a[3]),
        .I4(\b_b[11]_i_6_n_0 ),
        .I5(idx_a[4]),
        .O(\b_b[11]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h28A88A8000000000)) 
    \b_b[11]_i_4 
       (.I0(idx_a[4]),
        .I1(idx_a[3]),
        .I2(idx_a[0]),
        .I3(idx_a[2]),
        .I4(idx_a[1]),
        .I5(idx_a[5]),
        .O(\b_b[11]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h770E99A800000000)) 
    \b_b[11]_i_5 
       (.I0(idx_a[2]),
        .I1(idx_a[1]),
        .I2(idx_a[0]),
        .I3(idx_a[3]),
        .I4(idx_a[4]),
        .I5(idx_a[5]),
        .O(\b_b[11]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \b_b[11]_i_6 
       (.I0(idx_a[2]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .O(\b_b[11]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hB888888888888888)) 
    \b_b[12]_i_2 
       (.I0(\b_b[12]_i_4_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[0]),
        .I3(idx_a[1]),
        .I4(idx_a[2]),
        .I5(idx_a[3]),
        .O(\b_b[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80808080808080)) 
    \b_b[12]_i_3 
       (.I0(\b_b[12]_i_5_n_0 ),
        .I1(idx_a[6]),
        .I2(\w_b_reg[15]_0 [1]),
        .I3(idx_a[3]),
        .I4(\b_b[12]_i_6_n_0 ),
        .I5(idx_a[4]),
        .O(\b_b[12]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h2AA8080000000000)) 
    \b_b[12]_i_4 
       (.I0(idx_a[4]),
        .I1(idx_a[3]),
        .I2(idx_a[0]),
        .I3(idx_a[1]),
        .I4(idx_a[2]),
        .I5(idx_a[5]),
        .O(\b_b[12]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h44A83AA800000000)) 
    \b_b[12]_i_5 
       (.I0(idx_a[3]),
        .I1(idx_a[1]),
        .I2(idx_a[2]),
        .I3(idx_a[4]),
        .I4(idx_a[0]),
        .I5(idx_a[5]),
        .O(\b_b[12]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \b_b[12]_i_6 
       (.I0(idx_a[0]),
        .I1(idx_a[1]),
        .I2(idx_a[2]),
        .O(\b_b[12]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h8000FFFF80000000)) 
    \b_b[13]_i_2 
       (.I0(idx_a[4]),
        .I1(\b_b[13]_i_4_n_0 ),
        .I2(idx_a[3]),
        .I3(idx_a[5]),
        .I4(\w_b_reg[15]_0 [1]),
        .I5(\b_b[14]_i_6_n_0 ),
        .O(\b_b[13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80808080808080)) 
    \b_b[13]_i_3 
       (.I0(\b_b[13]_i_5_n_0 ),
        .I1(idx_a[6]),
        .I2(\w_b_reg[15]_0 [1]),
        .I3(idx_a[3]),
        .I4(\b_b[13]_i_6_n_0 ),
        .I5(idx_a[4]),
        .O(\b_b[13]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h47)) 
    \b_b[13]_i_4 
       (.I0(idx_a[1]),
        .I1(idx_a[0]),
        .I2(idx_a[2]),
        .O(\b_b[13]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h802A82A200000000)) 
    \b_b[13]_i_5 
       (.I0(idx_a[4]),
        .I1(idx_a[3]),
        .I2(idx_a[0]),
        .I3(idx_a[2]),
        .I4(idx_a[1]),
        .I5(idx_a[5]),
        .O(\b_b[13]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \b_b[13]_i_6 
       (.I0(idx_a[2]),
        .I1(idx_a[1]),
        .O(\b_b[13]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h8000FFFF80000000)) 
    \b_b[14]_i_2 
       (.I0(idx_a[4]),
        .I1(\b_b[14]_i_4_n_0 ),
        .I2(idx_a[3]),
        .I3(idx_a[5]),
        .I4(\w_b_reg[15]_0 [1]),
        .I5(\w_b[15]_i_4_n_0 ),
        .O(\b_b[14]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h8F808080)) 
    \b_b[14]_i_3 
       (.I0(\b_b[14]_i_5_n_0 ),
        .I1(idx_a[6]),
        .I2(\w_b_reg[15]_0 [1]),
        .I3(\b_b[14]_i_6_n_0 ),
        .I4(idx_a[4]),
        .O(\b_b[14]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hAC)) 
    \b_b[14]_i_4 
       (.I0(idx_a[0]),
        .I1(idx_a[2]),
        .I2(idx_a[1]),
        .O(\b_b[14]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAA20088800000000)) 
    \b_b[14]_i_5 
       (.I0(idx_a[4]),
        .I1(idx_a[3]),
        .I2(idx_a[0]),
        .I3(idx_a[1]),
        .I4(idx_a[2]),
        .I5(idx_a[5]),
        .O(\b_b[14]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h4000)) 
    \b_b[14]_i_6 
       (.I0(idx_a[0]),
        .I1(idx_a[1]),
        .I2(idx_a[2]),
        .I3(idx_a[3]),
        .O(\b_b[14]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \b_b[15]_i_1 
       (.I0(vld_a),
        .I1(zero_a),
        .O(w_b_reg0));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \b_b[15]_i_3 
       (.I0(idx_a[5]),
        .I1(idx_a[3]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[4]),
        .I5(\w_b_reg[15]_0 [1]),
        .O(\b_b[15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h80FF800000000000)) 
    \b_b[15]_i_4 
       (.I0(idx_a[5]),
        .I1(\b_b[15]_i_5_n_0 ),
        .I2(idx_a[6]),
        .I3(\w_b_reg[15]_0 [1]),
        .I4(\w_b[15]_i_4_n_0 ),
        .I5(idx_a[4]),
        .O(\b_b[15]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hEA00)) 
    \b_b[15]_i_5 
       (.I0(idx_a[2]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[3]),
        .O(\b_b[15]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h88B8B8888BB888B8)) 
    \b_b[1]_i_2 
       (.I0(\b_b[1]_i_4_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[3]),
        .I3(idx_a[2]),
        .I4(idx_a[1]),
        .I5(idx_a[0]),
        .O(\b_b[1]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \b_b[1]_i_3 
       (.I0(\b_b[1]_i_5_n_0 ),
        .I1(idx_a[6]),
        .I2(\b_b[1]_i_6_n_0 ),
        .I3(\w_b_reg[15]_0 [1]),
        .I4(\b_b[1]_i_7_n_0 ),
        .O(\b_b[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h94C8A16888A00A82)) 
    \b_b[1]_i_4 
       (.I0(idx_a[5]),
        .I1(idx_a[2]),
        .I2(idx_a[1]),
        .I3(idx_a[3]),
        .I4(idx_a[0]),
        .I5(idx_a[4]),
        .O(\b_b[1]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hF68EF288F19A6065)) 
    \b_b[1]_i_5 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[3]),
        .I3(idx_a[1]),
        .I4(idx_a[2]),
        .I5(idx_a[0]),
        .O(\b_b[1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hF419AA8000000000)) 
    \b_b[1]_i_6 
       (.I0(idx_a[3]),
        .I1(idx_a[1]),
        .I2(idx_a[0]),
        .I3(idx_a[2]),
        .I4(idx_a[4]),
        .I5(idx_a[5]),
        .O(\b_b[1]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hA61808A2)) 
    \b_b[1]_i_7 
       (.I0(idx_a[4]),
        .I1(idx_a[1]),
        .I2(idx_a[2]),
        .I3(idx_a[0]),
        .I4(idx_a[3]),
        .O(\b_b[1]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hBB8BB88B88888888)) 
    \b_b[2]_i_2 
       (.I0(\b_b[2]_i_4_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[0]),
        .I5(idx_a[3]),
        .O(\b_b[2]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \b_b[2]_i_3 
       (.I0(\b_b[2]_i_5_n_0 ),
        .I1(idx_a[6]),
        .I2(\b_b[2]_i_6_n_0 ),
        .I3(\w_b_reg[15]_0 [1]),
        .I4(\b_b[2]_i_7_n_0 ),
        .O(\b_b[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h86ECAEA8A20AA222)) 
    \b_b[2]_i_4 
       (.I0(idx_a[5]),
        .I1(idx_a[3]),
        .I2(idx_a[2]),
        .I3(idx_a[0]),
        .I4(idx_a[1]),
        .I5(idx_a[4]),
        .O(\b_b[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h1F9404D0D3FBADB9)) 
    \b_b[2]_i_5 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[3]),
        .I3(idx_a[2]),
        .I4(idx_a[1]),
        .I5(idx_a[0]),
        .O(\b_b[2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0AAA8A0000000000)) 
    \b_b[2]_i_6 
       (.I0(idx_a[4]),
        .I1(idx_a[0]),
        .I2(idx_a[3]),
        .I3(idx_a[1]),
        .I4(idx_a[2]),
        .I5(idx_a[5]),
        .O(\b_b[2]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hFC88404C)) 
    \b_b[2]_i_7 
       (.I0(idx_a[1]),
        .I1(idx_a[4]),
        .I2(idx_a[0]),
        .I3(idx_a[2]),
        .I4(idx_a[3]),
        .O(\b_b[2]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \b_b[3]_i_1 
       (.I0(\b_b[3]_i_2_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(\b_b[3]_i_3_n_0 ),
        .I3(\w_b_reg[15]_0 [0]),
        .I4(\b_b[3]_i_4_n_0 ),
        .O(rom_b[3]));
  LUT6 #(
    .INIT(64'h88B8888888888888)) 
    \b_b[3]_i_2 
       (.I0(\b_b[3]_i_5_n_0 ),
        .I1(idx_a[6]),
        .I2(idx_a[4]),
        .I3(\w_b[2]_i_4_n_0 ),
        .I4(idx_a[3]),
        .I5(idx_a[5]),
        .O(\b_b[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h7488C480)) 
    \b_b[3]_i_3 
       (.I0(idx_a[0]),
        .I1(idx_a[4]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[3]),
        .O(\b_b[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBBB8B8B888888888)) 
    \b_b[3]_i_4 
       (.I0(\b_b[3]_i_6_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[3]),
        .I3(idx_a[2]),
        .I4(idx_a[1]),
        .I5(idx_a[0]),
        .O(\b_b[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h92ACBBF940D54FE0)) 
    \b_b[3]_i_5 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[2]),
        .I3(idx_a[3]),
        .I4(idx_a[0]),
        .I5(idx_a[1]),
        .O(\b_b[3]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hAE4EA8A0228AA280)) 
    \b_b[3]_i_6 
       (.I0(idx_a[5]),
        .I1(idx_a[3]),
        .I2(idx_a[1]),
        .I3(idx_a[0]),
        .I4(idx_a[2]),
        .I5(idx_a[4]),
        .O(\b_b[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \b_b[4]_i_1 
       (.I0(\b_b_reg[4]_i_2_n_0 ),
        .I1(\w_b_reg[15]_0 [0]),
        .I2(\b_b[4]_i_3_n_0 ),
        .I3(\w_b_reg[15]_0 [1]),
        .I4(\b_b[4]_i_4_n_0 ),
        .I5(idx_a[3]),
        .O(rom_b[4]));
  LUT6 #(
    .INIT(64'hE8280A22288A80A2)) 
    \b_b[4]_i_3 
       (.I0(idx_a[5]),
        .I1(idx_a[3]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
        .I5(idx_a[4]),
        .O(\b_b[4]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h4F)) 
    \b_b[4]_i_4 
       (.I0(idx_a[2]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .O(\b_b[4]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h358D0000)) 
    \b_b[4]_i_5 
       (.I0(idx_a[2]),
        .I1(idx_a[1]),
        .I2(idx_a[0]),
        .I3(idx_a[3]),
        .I4(idx_a[4]),
        .O(\b_b[4]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hB888888888888888)) 
    \b_b[4]_i_6 
       (.I0(\b_b[4]_i_7_n_0 ),
        .I1(idx_a[6]),
        .I2(idx_a[4]),
        .I3(\w_b[2]_i_4_n_0 ),
        .I4(idx_a[3]),
        .I5(idx_a[5]),
        .O(\b_b[4]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h2BF8BC4A12E76D73)) 
    \b_b[4]_i_7 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[3]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
        .I5(idx_a[2]),
        .O(\b_b[4]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \b_b[5]_i_1 
       (.I0(\b_b[5]_i_2_n_0 ),
        .I1(idx_a[6]),
        .I2(\w_b_reg[15]_0 [1]),
        .I3(\b_b[5]_i_3_n_0 ),
        .I4(\w_b_reg[15]_0 [0]),
        .I5(\b_b[5]_i_4_n_0 ),
        .O(rom_b[5]));
  LUT6 #(
    .INIT(64'hC3DD73130DE4C8FE)) 
    \b_b[5]_i_2 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[3]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
        .I5(idx_a[2]),
        .O(\b_b[5]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h1F5E0000)) 
    \b_b[5]_i_3 
       (.I0(idx_a[2]),
        .I1(idx_a[1]),
        .I2(idx_a[0]),
        .I3(idx_a[3]),
        .I4(idx_a[4]),
        .O(\b_b[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBBB888888888)) 
    \b_b[5]_i_4 
       (.I0(\b_b[5]_i_5_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[0]),
        .I3(idx_a[1]),
        .I4(idx_a[2]),
        .I5(idx_a[3]),
        .O(\b_b[5]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h33C7A3CE00000000)) 
    \b_b[5]_i_5 
       (.I0(idx_a[2]),
        .I1(idx_a[1]),
        .I2(idx_a[0]),
        .I3(idx_a[3]),
        .I4(idx_a[4]),
        .I5(idx_a[5]),
        .O(\b_b[5]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h88FF8800F000F000)) 
    \b_b[6]_i_1 
       (.I0(\b_b[6]_i_2_n_0 ),
        .I1(idx_a[6]),
        .I2(\b_b[6]_i_3_n_0 ),
        .I3(\w_b_reg[15]_0 [0]),
        .I4(\b_b[6]_i_4_n_0 ),
        .I5(\w_b_reg[15]_0 [1]),
        .O(rom_b[6]));
  LUT6 #(
    .INIT(64'h81B7BBD00E2AEC00)) 
    \b_b[6]_i_2 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
        .I5(idx_a[3]),
        .O(\b_b[6]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h88080000)) 
    \b_b[6]_i_3 
       (.I0(idx_a[0]),
        .I1(idx_a[1]),
        .I2(idx_a[3]),
        .I3(idx_a[2]),
        .I4(idx_a[4]),
        .O(\b_b[6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hF8E058A800000000)) 
    \b_b[6]_i_4 
       (.I0(idx_a[2]),
        .I1(idx_a[1]),
        .I2(idx_a[0]),
        .I3(idx_a[3]),
        .I4(idx_a[4]),
        .I5(idx_a[5]),
        .O(\b_b[6]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \b_b[7]_i_1 
       (.I0(\b_b[7]_i_2_n_0 ),
        .I1(idx_a[6]),
        .I2(\w_b_reg[15]_0 [1]),
        .I3(\b_b[7]_i_3_n_0 ),
        .I4(\w_b_reg[15]_0 [0]),
        .I5(\b_b[7]_i_4_n_0 ),
        .O(rom_b[7]));
  LUT6 #(
    .INIT(64'hB6A468C642A2644E)) 
    \b_b[7]_i_2 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[0]),
        .I3(idx_a[1]),
        .I4(idx_a[2]),
        .I5(idx_a[3]),
        .O(\b_b[7]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h17A20000)) 
    \b_b[7]_i_3 
       (.I0(idx_a[2]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[3]),
        .I4(idx_a[4]),
        .O(\b_b[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8BB8BBB888888888)) 
    \b_b[7]_i_4 
       (.I0(\b_b[7]_i_5_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
        .I5(idx_a[3]),
        .O(\b_b[7]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h4593A02A00000000)) 
    \b_b[7]_i_5 
       (.I0(idx_a[3]),
        .I1(idx_a[0]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[4]),
        .I5(idx_a[5]),
        .O(\b_b[7]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \b_b[8]_i_1 
       (.I0(\b_b[8]_i_2_n_0 ),
        .I1(idx_a[6]),
        .I2(\w_b_reg[15]_0 [1]),
        .I3(\b_b[8]_i_3_n_0 ),
        .I4(\w_b_reg[15]_0 [0]),
        .I5(\b_b[8]_i_4_n_0 ),
        .O(rom_b[8]));
  LUT6 #(
    .INIT(64'hACD6CC9C08820888)) 
    \b_b[8]_i_2 
       (.I0(idx_a[5]),
        .I1(idx_a[2]),
        .I2(idx_a[3]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
        .I5(idx_a[4]),
        .O(\b_b[8]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hF0280000)) 
    \b_b[8]_i_3 
       (.I0(idx_a[2]),
        .I1(idx_a[1]),
        .I2(idx_a[0]),
        .I3(idx_a[3]),
        .I4(idx_a[4]),
        .O(\b_b[8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8888B88888888888)) 
    \b_b[8]_i_4 
       (.I0(\b_b[8]_i_5_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[0]),
        .I3(idx_a[1]),
        .I4(idx_a[2]),
        .I5(idx_a[3]),
        .O(\b_b[8]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hBF008A2000000000)) 
    \b_b[8]_i_5 
       (.I0(idx_a[3]),
        .I1(idx_a[0]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[4]),
        .I5(idx_a[5]),
        .O(\b_b[8]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \b_b[9]_i_1 
       (.I0(\b_b[9]_i_2_n_0 ),
        .I1(idx_a[6]),
        .I2(\w_b_reg[15]_0 [1]),
        .I3(\b_b[9]_i_3_n_0 ),
        .I4(\w_b_reg[15]_0 [0]),
        .I5(\b_b[9]_i_4_n_0 ),
        .O(rom_b[9]));
  LUT6 #(
    .INIT(64'h2CCC64AAA882A280)) 
    \b_b[9]_i_2 
       (.I0(idx_a[5]),
        .I1(idx_a[3]),
        .I2(idx_a[0]),
        .I3(idx_a[1]),
        .I4(idx_a[2]),
        .I5(idx_a[4]),
        .O(\b_b[9]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hD2800000)) 
    \b_b[9]_i_3 
       (.I0(idx_a[0]),
        .I1(idx_a[1]),
        .I2(idx_a[2]),
        .I3(idx_a[3]),
        .I4(idx_a[4]),
        .O(\b_b[9]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB8888888)) 
    \b_b[9]_i_4 
       (.I0(\b_b[9]_i_5_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[3]),
        .O(\b_b[9]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hE216A80000000000)) 
    \b_b[9]_i_5 
       (.I0(idx_a[3]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[4]),
        .I5(idx_a[5]),
        .O(\b_b[9]_i_5_n_0 ));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[0] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_b[0]),
        .Q(b_b[0]),
        .R(1'b0));
  MUXF7 \b_b_reg[0]_i_1 
       (.I0(\b_b[0]_i_2_n_0 ),
        .I1(\b_b[0]_i_3_n_0 ),
        .O(rom_b[0]),
        .S(\w_b_reg[15]_0 [0]));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[10] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_b[10]),
        .Q(b_b[10]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[11] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_b[11]),
        .Q(b_b[11]),
        .R(1'b0));
  MUXF7 \b_b_reg[11]_i_1 
       (.I0(\b_b[11]_i_2_n_0 ),
        .I1(\b_b[11]_i_3_n_0 ),
        .O(rom_b[11]),
        .S(\w_b_reg[15]_0 [0]));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[12] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_b[12]),
        .Q(b_b[12]),
        .R(1'b0));
  MUXF7 \b_b_reg[12]_i_1 
       (.I0(\b_b[12]_i_2_n_0 ),
        .I1(\b_b[12]_i_3_n_0 ),
        .O(rom_b[12]),
        .S(\w_b_reg[15]_0 [0]));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[13] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_b[13]),
        .Q(b_b[13]),
        .R(1'b0));
  MUXF7 \b_b_reg[13]_i_1 
       (.I0(\b_b[13]_i_2_n_0 ),
        .I1(\b_b[13]_i_3_n_0 ),
        .O(rom_b[13]),
        .S(\w_b_reg[15]_0 [0]));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[14] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_b[14]),
        .Q(b_b[14]),
        .R(1'b0));
  MUXF7 \b_b_reg[14]_i_1 
       (.I0(\b_b[14]_i_2_n_0 ),
        .I1(\b_b[14]_i_3_n_0 ),
        .O(rom_b[14]),
        .S(\w_b_reg[15]_0 [0]));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[15] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_b[15]),
        .Q(b_b[15]),
        .R(1'b0));
  MUXF7 \b_b_reg[15]_i_2 
       (.I0(\b_b[15]_i_3_n_0 ),
        .I1(\b_b[15]_i_4_n_0 ),
        .O(rom_b[15]),
        .S(\w_b_reg[15]_0 [0]));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[1] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_b[1]),
        .Q(b_b[1]),
        .R(1'b0));
  MUXF7 \b_b_reg[1]_i_1 
       (.I0(\b_b[1]_i_2_n_0 ),
        .I1(\b_b[1]_i_3_n_0 ),
        .O(rom_b[1]),
        .S(\w_b_reg[15]_0 [0]));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[2] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_b[2]),
        .Q(b_b[2]),
        .R(1'b0));
  MUXF7 \b_b_reg[2]_i_1 
       (.I0(\b_b[2]_i_2_n_0 ),
        .I1(\b_b[2]_i_3_n_0 ),
        .O(rom_b[2]),
        .S(\w_b_reg[15]_0 [0]));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[3] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_b[3]),
        .Q(b_b[3]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[4] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_b[4]),
        .Q(b_b[4]),
        .R(1'b0));
  MUXF7 \b_b_reg[4]_i_2 
       (.I0(\b_b[4]_i_5_n_0 ),
        .I1(\b_b[4]_i_6_n_0 ),
        .O(\b_b_reg[4]_i_2_n_0 ),
        .S(\w_b_reg[15]_0 [1]));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[5] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_b[5]),
        .Q(b_b[5]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[6] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_b[6]),
        .Q(b_b[6]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[7] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_b[7]),
        .Q(b_b[7]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[8] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_b[8]),
        .Q(b_b[8]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[9] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_b[9]),
        .Q(b_b[9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h2)) 
    \b_c[15]_i_1 
       (.I0(vld_b),
        .I1(zero_b),
        .O(w_c0));
  FDRE \b_c_reg[0] 
       (.C(clk),
        .CE(w_c0),
        .D(b_b[0]),
        .Q(b_c[0]),
        .R(1'b0));
  FDRE \b_c_reg[10] 
       (.C(clk),
        .CE(w_c0),
        .D(b_b[10]),
        .Q(b_c[10]),
        .R(1'b0));
  FDRE \b_c_reg[11] 
       (.C(clk),
        .CE(w_c0),
        .D(b_b[11]),
        .Q(b_c[11]),
        .R(1'b0));
  FDRE \b_c_reg[12] 
       (.C(clk),
        .CE(w_c0),
        .D(b_b[12]),
        .Q(b_c[12]),
        .R(1'b0));
  FDRE \b_c_reg[13] 
       (.C(clk),
        .CE(w_c0),
        .D(b_b[13]),
        .Q(b_c[13]),
        .R(1'b0));
  FDRE \b_c_reg[14] 
       (.C(clk),
        .CE(w_c0),
        .D(b_b[14]),
        .Q(b_c[14]),
        .R(1'b0));
  FDRE \b_c_reg[15] 
       (.C(clk),
        .CE(w_c0),
        .D(b_b[15]),
        .Q(b_c[15]),
        .R(1'b0));
  FDRE \b_c_reg[1] 
       (.C(clk),
        .CE(w_c0),
        .D(b_b[1]),
        .Q(b_c[1]),
        .R(1'b0));
  FDRE \b_c_reg[2] 
       (.C(clk),
        .CE(w_c0),
        .D(b_b[2]),
        .Q(b_c[2]),
        .R(1'b0));
  FDRE \b_c_reg[3] 
       (.C(clk),
        .CE(w_c0),
        .D(b_b[3]),
        .Q(b_c[3]),
        .R(1'b0));
  FDRE \b_c_reg[4] 
       (.C(clk),
        .CE(w_c0),
        .D(b_b[4]),
        .Q(b_c[4]),
        .R(1'b0));
  FDRE \b_c_reg[5] 
       (.C(clk),
        .CE(w_c0),
        .D(b_b[5]),
        .Q(b_c[5]),
        .R(1'b0));
  FDRE \b_c_reg[6] 
       (.C(clk),
        .CE(w_c0),
        .D(b_b[6]),
        .Q(b_c[6]),
        .R(1'b0));
  FDRE \b_c_reg[7] 
       (.C(clk),
        .CE(w_c0),
        .D(b_b[7]),
        .Q(b_c[7]),
        .R(1'b0));
  FDRE \b_c_reg[8] 
       (.C(clk),
        .CE(w_c0),
        .D(b_b[8]),
        .Q(b_c[8]),
        .R(1'b0));
  FDRE \b_c_reg[9] 
       (.C(clk),
        .CE(w_c0),
        .D(b_b[9]),
        .Q(b_c[9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h2)) 
    \b_d[15]_i_1 
       (.I0(vld_c),
        .I1(zero_c),
        .O(m_d0));
  FDRE \b_d_reg[0] 
       (.C(clk),
        .CE(m_d0),
        .D(b_c[0]),
        .Q(C[8]),
        .R(1'b0));
  FDRE \b_d_reg[10] 
       (.C(clk),
        .CE(m_d0),
        .D(b_c[10]),
        .Q(C[18]),
        .R(1'b0));
  FDRE \b_d_reg[11] 
       (.C(clk),
        .CE(m_d0),
        .D(b_c[11]),
        .Q(C[19]),
        .R(1'b0));
  FDRE \b_d_reg[12] 
       (.C(clk),
        .CE(m_d0),
        .D(b_c[12]),
        .Q(C[20]),
        .R(1'b0));
  FDRE \b_d_reg[13] 
       (.C(clk),
        .CE(m_d0),
        .D(b_c[13]),
        .Q(C[21]),
        .R(1'b0));
  FDRE \b_d_reg[14] 
       (.C(clk),
        .CE(m_d0),
        .D(b_c[14]),
        .Q(C[22]),
        .R(1'b0));
  FDRE \b_d_reg[15] 
       (.C(clk),
        .CE(m_d0),
        .D(b_c[15]),
        .Q(C[23]),
        .R(1'b0));
  FDRE \b_d_reg[1] 
       (.C(clk),
        .CE(m_d0),
        .D(b_c[1]),
        .Q(C[9]),
        .R(1'b0));
  FDRE \b_d_reg[2] 
       (.C(clk),
        .CE(m_d0),
        .D(b_c[2]),
        .Q(C[10]),
        .R(1'b0));
  FDRE \b_d_reg[3] 
       (.C(clk),
        .CE(m_d0),
        .D(b_c[3]),
        .Q(C[11]),
        .R(1'b0));
  FDRE \b_d_reg[4] 
       (.C(clk),
        .CE(m_d0),
        .D(b_c[4]),
        .Q(C[12]),
        .R(1'b0));
  FDRE \b_d_reg[5] 
       (.C(clk),
        .CE(m_d0),
        .D(b_c[5]),
        .Q(C[13]),
        .R(1'b0));
  FDRE \b_d_reg[6] 
       (.C(clk),
        .CE(m_d0),
        .D(b_c[6]),
        .Q(C[14]),
        .R(1'b0));
  FDRE \b_d_reg[7] 
       (.C(clk),
        .CE(m_d0),
        .D(b_c[7]),
        .Q(C[15]),
        .R(1'b0));
  FDRE \b_d_reg[8] 
       (.C(clk),
        .CE(m_d0),
        .D(b_c[8]),
        .Q(C[16]),
        .R(1'b0));
  FDRE \b_d_reg[9] 
       (.C(clk),
        .CE(m_d0),
        .D(b_c[9]),
        .Q(C[17]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hFFFFFBAA00000000)) 
    \e_q[15]_i_1 
       (.I0(s_e_reg_n_80),
        .I1(\e_q[15]_i_2_n_0 ),
        .I2(\e_q[15]_i_3_n_0 ),
        .I3(s_e_reg_n_81),
        .I4(zero_e),
        .I5(vld_e),
        .O(\e_q[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000001)) 
    \e_q[15]_i_2 
       (.I0(s_e_reg_n_82),
        .I1(s_e_reg_n_96),
        .I2(s_e_reg_n_89),
        .I3(s_e_reg_n_92),
        .I4(\e_q[15]_i_4_n_0 ),
        .O(\e_q[15]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \e_q[15]_i_3 
       (.I0(s_e_reg_n_88),
        .I1(s_e_reg_n_90),
        .I2(s_e_reg_n_83),
        .I3(s_e_reg_n_94),
        .I4(\e_q[15]_i_5_n_0 ),
        .O(\e_q[15]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \e_q[15]_i_4 
       (.I0(s_e_reg_n_97),
        .I1(s_e_reg_n_84),
        .I2(s_e_reg_n_93),
        .I3(s_e_reg_n_87),
        .O(\e_q[15]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \e_q[15]_i_5 
       (.I0(s_e_reg_n_91),
        .I1(s_e_reg_n_86),
        .I2(s_e_reg_n_95),
        .I3(s_e_reg_n_85),
        .O(\e_q[15]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'h00FCAAAA)) 
    \e_q[16]_i_1__0 
       (.I0(\e_q_reg[16]_0 ),
        .I1(\e_q[16]_i_2_n_0 ),
        .I2(s_e_reg_n_81),
        .I3(zero_e),
        .I4(vld_e),
        .O(\e_q[16]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFEFAAAAAAAA)) 
    \e_q[16]_i_2 
       (.I0(s_e_reg_n_80),
        .I1(\e_q[15]_i_4_n_0 ),
        .I2(\e_q[16]_i_3_n_0 ),
        .I3(\e_q[15]_i_5_n_0 ),
        .I4(\e_q[16]_i_4_n_0 ),
        .I5(s_e_reg_n_81),
        .O(\e_q[16]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h0001)) 
    \e_q[16]_i_3 
       (.I0(s_e_reg_n_92),
        .I1(s_e_reg_n_89),
        .I2(s_e_reg_n_96),
        .I3(s_e_reg_n_82),
        .O(\e_q[16]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \e_q[16]_i_4 
       (.I0(s_e_reg_n_94),
        .I1(s_e_reg_n_83),
        .I2(s_e_reg_n_90),
        .I3(s_e_reg_n_88),
        .O(\e_q[16]_i_4_n_0 ));
  FDRE \e_q_reg[0] 
       (.C(clk),
        .CE(vld_e),
        .D(s_e_reg_n_97),
        .Q(\e_q_reg[0]_0 ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[10] 
       (.C(clk),
        .CE(vld_e),
        .D(s_e_reg_n_87),
        .Q(\e_q_reg[10]_0 ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[11] 
       (.C(clk),
        .CE(vld_e),
        .D(s_e_reg_n_86),
        .Q(\e_q_reg[11]_0 ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[12] 
       (.C(clk),
        .CE(vld_e),
        .D(s_e_reg_n_85),
        .Q(\e_q_reg[12]_0 ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[13] 
       (.C(clk),
        .CE(vld_e),
        .D(s_e_reg_n_84),
        .Q(\e_q_reg[13]_0 ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[14] 
       (.C(clk),
        .CE(vld_e),
        .D(s_e_reg_n_83),
        .Q(\e_q_reg[14]_0 ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[15] 
       (.C(clk),
        .CE(vld_e),
        .D(s_e_reg_n_82),
        .Q(\e_q_reg[15]_0 ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(\e_q[16]_i_1__0_n_0 ),
        .Q(\e_q_reg[16]_0 ),
        .R(1'b0));
  FDRE \e_q_reg[1] 
       (.C(clk),
        .CE(vld_e),
        .D(s_e_reg_n_96),
        .Q(\e_q_reg[1]_0 ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[2] 
       (.C(clk),
        .CE(vld_e),
        .D(s_e_reg_n_95),
        .Q(\e_q_reg[2]_0 ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[3] 
       (.C(clk),
        .CE(vld_e),
        .D(s_e_reg_n_94),
        .Q(\e_q_reg[3]_0 ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[4] 
       (.C(clk),
        .CE(vld_e),
        .D(s_e_reg_n_93),
        .Q(\e_q_reg[4]_0 ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[5] 
       (.C(clk),
        .CE(vld_e),
        .D(s_e_reg_n_92),
        .Q(\e_q_reg[5]_0 ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[6] 
       (.C(clk),
        .CE(vld_e),
        .D(s_e_reg_n_91),
        .Q(\e_q_reg[6]_0 ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[7] 
       (.C(clk),
        .CE(vld_e),
        .D(s_e_reg_n_90),
        .Q(\e_q_reg[7]_0 ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[8] 
       (.C(clk),
        .CE(vld_e),
        .D(s_e_reg_n_89),
        .Q(\e_q_reg[8]_0 ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[9] 
       (.C(clk),
        .CE(vld_e),
        .D(s_e_reg_n_88),
        .Q(\e_q_reg[9]_0 ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \idx_a_reg[0] 
       (.C(clk),
        .CE(E),
        .D(\idx_a_reg[6]_0 [0]),
        .Q(idx_a[0]),
        .R(1'b0));
  FDRE \idx_a_reg[1] 
       (.C(clk),
        .CE(E),
        .D(\idx_a_reg[6]_0 [1]),
        .Q(idx_a[1]),
        .R(1'b0));
  FDRE \idx_a_reg[2] 
       (.C(clk),
        .CE(E),
        .D(\idx_a_reg[6]_0 [2]),
        .Q(idx_a[2]),
        .R(1'b0));
  FDRE \idx_a_reg[3] 
       (.C(clk),
        .CE(E),
        .D(\idx_a_reg[6]_0 [3]),
        .Q(idx_a[3]),
        .R(1'b0));
  FDRE \idx_a_reg[4] 
       (.C(clk),
        .CE(E),
        .D(\idx_a_reg[6]_0 [4]),
        .Q(idx_a[4]),
        .R(1'b0));
  FDRE \idx_a_reg[5] 
       (.C(clk),
        .CE(E),
        .D(\idx_a_reg[6]_0 [5]),
        .Q(idx_a[5]),
        .R(1'b0));
  FDRE \idx_a_reg[6] 
       (.C(clk),
        .CE(E),
        .D(\idx_a_reg[6]_0 [6]),
        .Q(idx_a[6]),
        .R(1'b0));
  (* srl_name = "\u_exp/g_pla.u_pla/last_d_reg_srl4___u_exp_g_iexp.u_iexp_last_4_reg_r " *) 
  SRL16E \last_d_reg_srl4___u_exp_g_iexp.u_iexp_last_4_reg_r 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(clk),
        .D(last_a0),
        .Q(\last_d_reg_srl4___u_exp_g_iexp.u_iexp_last_4_reg_r_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    last_e_reg_gate
       (.I0(\last_e_reg_u_exp_g_iexp.u_iexp_last_5_reg_r_n_0 ),
        .I1(last_o_reg_1),
        .O(last_e_reg_gate_n_0));
  FDRE \last_e_reg_u_exp_g_iexp.u_iexp_last_5_reg_r 
       (.C(clk),
        .CE(1'b1),
        .D(\last_d_reg_srl4___u_exp_g_iexp.u_iexp_last_4_reg_r_n_0 ),
        .Q(\last_e_reg_u_exp_g_iexp.u_iexp_last_5_reg_r_n_0 ),
        .R(1'b0));
  FDRE last_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(last_e_reg_gate_n_0),
        .Q(pla_last),
        .R(last_o_reg_0));
  (* OPT_MODIFIED = "PROPCONST SWEEP" *) 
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
    .CREG(0),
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
    s_e_reg
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,w_b}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_s_e_reg_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,t_b[8:5],1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_s_e_reg_BCOUT_UNCONNECTED[17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,C,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_s_e_reg_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_s_e_reg_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(w_c0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(w_c0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(m_d0),
        .CEP(s_e0),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_s_e_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_s_e_reg_OVERFLOW_UNCONNECTED),
        .P({NLW_s_e_reg_P_UNCONNECTED[47:26],s_e_reg_n_80,s_e_reg_n_81,s_e_reg_n_82,s_e_reg_n_83,s_e_reg_n_84,s_e_reg_n_85,s_e_reg_n_86,s_e_reg_n_87,s_e_reg_n_88,s_e_reg_n_89,s_e_reg_n_90,s_e_reg_n_91,s_e_reg_n_92,s_e_reg_n_93,s_e_reg_n_94,s_e_reg_n_95,s_e_reg_n_96,s_e_reg_n_97,NLW_s_e_reg_P_UNCONNECTED[7:0]}),
        .PATTERNBDETECT(NLW_s_e_reg_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_s_e_reg_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_s_e_reg_PCOUT_UNCONNECTED[47:0]),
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
        .UNDERFLOW(NLW_s_e_reg_UNDERFLOW_UNCONNECTED));
  LUT2 #(
    .INIT(4'h2)) 
    s_e_reg_i_1
       (.I0(vld_d),
        .I1(zero_d),
        .O(s_e0));
  FDRE \t_a_reg[5] 
       (.C(clk),
        .CE(E),
        .D(D[0]),
        .Q(t_a[5]),
        .R(1'b0));
  FDRE \t_a_reg[6] 
       (.C(clk),
        .CE(E),
        .D(D[1]),
        .Q(t_a[6]),
        .R(1'b0));
  FDRE \t_a_reg[7] 
       (.C(clk),
        .CE(E),
        .D(D[2]),
        .Q(t_a[7]),
        .R(1'b0));
  FDRE \t_a_reg[8] 
       (.C(clk),
        .CE(E),
        .D(D[3]),
        .Q(t_a[8]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \t_b_reg[5] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(t_a[5]),
        .Q(t_b[5]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \t_b_reg[6] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(t_a[6]),
        .Q(t_b[6]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \t_b_reg[7] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(t_a[7]),
        .Q(t_b[7]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \t_b_reg[8] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(t_a[8]),
        .Q(t_b[8]),
        .R(1'b0));
  FDRE vld_a_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_i03_out),
        .Q(vld_a),
        .R(last_o_reg_0));
  FDRE vld_b_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_a),
        .Q(vld_b),
        .R(last_o_reg_0));
  FDRE vld_c_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_b),
        .Q(vld_c),
        .R(last_o_reg_0));
  FDRE vld_d_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_c),
        .Q(vld_d),
        .R(last_o_reg_0));
  FDRE vld_e_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_d),
        .Q(vld_e),
        .R(last_o_reg_0));
  FDRE vld_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_e),
        .Q(pla_vld),
        .R(last_o_reg_0));
  LUT6 #(
    .INIT(64'hB888BB888BBBB888)) 
    \w_b[0]_i_2 
       (.I0(\w_b[0]_i_4_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[1]),
        .I3(idx_a[3]),
        .I4(idx_a[2]),
        .I5(idx_a[0]),
        .O(\w_b[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \w_b[0]_i_3 
       (.I0(\w_b[0]_i_5_n_0 ),
        .I1(idx_a[6]),
        .I2(\w_b[0]_i_6_n_0 ),
        .I3(\w_b_reg[15]_0 [1]),
        .I4(\w_b[0]_i_7_n_0 ),
        .O(\w_b[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h44794F340A82280A)) 
    \w_b[0]_i_4 
       (.I0(idx_a[5]),
        .I1(idx_a[1]),
        .I2(idx_a[2]),
        .I3(idx_a[0]),
        .I4(idx_a[3]),
        .I5(idx_a[4]),
        .O(\w_b[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hBE3092A8764BD587)) 
    \w_b[0]_i_5 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[3]),
        .I3(idx_a[2]),
        .I4(idx_a[0]),
        .I5(idx_a[1]),
        .O(\w_b[0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hC45B9E5E00000000)) 
    \w_b[0]_i_6 
       (.I0(idx_a[2]),
        .I1(idx_a[1]),
        .I2(idx_a[3]),
        .I3(idx_a[0]),
        .I4(idx_a[4]),
        .I5(idx_a[5]),
        .O(\w_b[0]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hC39B88AA)) 
    \w_b[0]_i_7 
       (.I0(idx_a[4]),
        .I1(idx_a[2]),
        .I2(idx_a[0]),
        .I3(idx_a[1]),
        .I4(idx_a[3]),
        .O(\w_b[0]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h8888B88888888888)) 
    \w_b[10]_i_2 
       (.I0(\w_b[10]_i_4_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[0]),
        .I3(idx_a[2]),
        .I4(idx_a[1]),
        .I5(idx_a[3]),
        .O(\w_b[10]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80808080808080)) 
    \w_b[10]_i_3 
       (.I0(\w_b[10]_i_5_n_0 ),
        .I1(idx_a[6]),
        .I2(\w_b_reg[15]_0 [1]),
        .I3(idx_a[3]),
        .I4(\w_b[10]_i_6_n_0 ),
        .I5(idx_a[4]),
        .O(\w_b[10]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h4147800000000000)) 
    \w_b[10]_i_4 
       (.I0(idx_a[3]),
        .I1(idx_a[2]),
        .I2(idx_a[1]),
        .I3(idx_a[0]),
        .I4(idx_a[4]),
        .I5(idx_a[5]),
        .O(\w_b[10]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h4220A2AA020A828A)) 
    \w_b[10]_i_5 
       (.I0(idx_a[5]),
        .I1(idx_a[3]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
        .I5(idx_a[4]),
        .O(\w_b[10]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \w_b[10]_i_6 
       (.I0(idx_a[1]),
        .I1(idx_a[0]),
        .O(\w_b[10]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h8B888888)) 
    \w_b[11]_i_2 
       (.I0(\w_b[11]_i_4_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[0]),
        .I3(idx_a[2]),
        .I4(idx_a[3]),
        .O(\w_b[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80808080808080)) 
    \w_b[11]_i_3 
       (.I0(\w_b[11]_i_5_n_0 ),
        .I1(idx_a[6]),
        .I2(\w_b_reg[15]_0 [1]),
        .I3(idx_a[3]),
        .I4(\w_b[11]_i_6_n_0 ),
        .I5(idx_a[4]),
        .O(\w_b[11]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h20228A0000000000)) 
    \w_b[11]_i_4 
       (.I0(idx_a[4]),
        .I1(idx_a[3]),
        .I2(idx_a[0]),
        .I3(idx_a[2]),
        .I4(idx_a[1]),
        .I5(idx_a[5]),
        .O(\w_b[11]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h29322EA600000000)) 
    \w_b[11]_i_5 
       (.I0(idx_a[2]),
        .I1(idx_a[3]),
        .I2(idx_a[1]),
        .I3(idx_a[0]),
        .I4(idx_a[4]),
        .I5(idx_a[5]),
        .O(\w_b[11]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \w_b[11]_i_6 
       (.I0(idx_a[2]),
        .I1(idx_a[0]),
        .O(\w_b[11]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h80FF800080008000)) 
    \w_b[12]_i_2 
       (.I0(idx_a[4]),
        .I1(\w_b[12]_i_4_n_0 ),
        .I2(idx_a[5]),
        .I3(\w_b_reg[15]_0 [1]),
        .I4(\w_b[12]_i_5_n_0 ),
        .I5(idx_a[3]),
        .O(\w_b[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80808080808080)) 
    \w_b[12]_i_3 
       (.I0(\w_b[12]_i_6_n_0 ),
        .I1(idx_a[6]),
        .I2(\w_b_reg[15]_0 [1]),
        .I3(idx_a[3]),
        .I4(\w_b[12]_i_7_n_0 ),
        .I5(idx_a[4]),
        .O(\w_b[12]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h7488)) 
    \w_b[12]_i_4 
       (.I0(idx_a[3]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .O(\w_b[12]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h60)) 
    \w_b[12]_i_5 
       (.I0(idx_a[0]),
        .I1(idx_a[1]),
        .I2(idx_a[2]),
        .O(\w_b[12]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hE9C82AA000000000)) 
    \w_b[12]_i_6 
       (.I0(idx_a[3]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[4]),
        .I5(idx_a[5]),
        .O(\w_b[12]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'h70)) 
    \w_b[12]_i_7 
       (.I0(idx_a[2]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .O(\w_b[12]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h80FF800080008000)) 
    \w_b[13]_i_2 
       (.I0(idx_a[4]),
        .I1(\w_b[13]_i_4_n_0 ),
        .I2(idx_a[5]),
        .I3(\w_b_reg[15]_0 [1]),
        .I4(\w_b[2]_i_4_n_0 ),
        .I5(idx_a[3]),
        .O(\w_b[13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80808080808080)) 
    \w_b[13]_i_3 
       (.I0(\w_b[13]_i_5_n_0 ),
        .I1(idx_a[6]),
        .I2(\w_b_reg[15]_0 [1]),
        .I3(idx_a[3]),
        .I4(\w_b[13]_i_6_n_0 ),
        .I5(idx_a[4]),
        .O(\w_b[13]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h9D00)) 
    \w_b[13]_i_4 
       (.I0(idx_a[1]),
        .I1(idx_a[2]),
        .I2(idx_a[0]),
        .I3(idx_a[3]),
        .O(\w_b[13]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h9B1F800000000000)) 
    \w_b[13]_i_5 
       (.I0(idx_a[3]),
        .I1(idx_a[2]),
        .I2(idx_a[1]),
        .I3(idx_a[0]),
        .I4(idx_a[4]),
        .I5(idx_a[5]),
        .O(\w_b[13]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \w_b[13]_i_6 
       (.I0(idx_a[2]),
        .I1(idx_a[0]),
        .O(\w_b[13]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h80000000)) 
    \w_b[14]_i_2 
       (.I0(idx_a[5]),
        .I1(idx_a[3]),
        .I2(\w_b[14]_i_4_n_0 ),
        .I3(idx_a[4]),
        .I4(\w_b_reg[15]_0 [1]),
        .O(\w_b[14]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8000FFFF80000000)) 
    \w_b[14]_i_3 
       (.I0(idx_a[5]),
        .I1(\w_b[14]_i_5_n_0 ),
        .I2(idx_a[4]),
        .I3(idx_a[6]),
        .I4(\w_b_reg[15]_0 [1]),
        .I5(\w_b[14]_i_6_n_0 ),
        .O(\w_b[14]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hB4)) 
    \w_b[14]_i_4 
       (.I0(idx_a[0]),
        .I1(idx_a[2]),
        .I2(idx_a[1]),
        .O(\w_b[14]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hF40A)) 
    \w_b[14]_i_5 
       (.I0(idx_a[3]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .O(\w_b[14]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hA8000000)) 
    \w_b[14]_i_6 
       (.I0(idx_a[3]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[4]),
        .O(\w_b[14]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA00000)) 
    \w_b[15]_i_1 
       (.I0(\w_b[15]_i_2_n_0 ),
        .I1(idx_a[4]),
        .I2(\w_b_reg[15]_0 [0]),
        .I3(\w_b[15]_i_3_n_0 ),
        .I4(\w_b_reg[15]_0 [1]),
        .I5(\w_b[15]_i_4_n_0 ),
        .O(rom_w[15]));
  LUT6 #(
    .INIT(64'h8880000000000000)) 
    \w_b[15]_i_2 
       (.I0(idx_a[5]),
        .I1(idx_a[3]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[4]),
        .I5(idx_a[6]),
        .O(\w_b[15]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8880000000000000)) 
    \w_b[15]_i_3 
       (.I0(idx_a[4]),
        .I1(idx_a[2]),
        .I2(idx_a[1]),
        .I3(idx_a[0]),
        .I4(idx_a[3]),
        .I5(idx_a[5]),
        .O(\w_b[15]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \w_b[15]_i_4 
       (.I0(idx_a[0]),
        .I1(idx_a[1]),
        .I2(idx_a[2]),
        .I3(idx_a[3]),
        .O(\w_b[15]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBB888B88BB88)) 
    \w_b[1]_i_2 
       (.I0(\w_b[1]_i_4_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[1]),
        .I3(idx_a[3]),
        .I4(idx_a[2]),
        .I5(idx_a[0]),
        .O(\w_b[1]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \w_b[1]_i_3 
       (.I0(\w_b[1]_i_5_n_0 ),
        .I1(idx_a[6]),
        .I2(\w_b[1]_i_6_n_0 ),
        .I3(\w_b_reg[15]_0 [1]),
        .I4(\w_b[1]_i_7_n_0 ),
        .O(\w_b[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hDA596648A0880800)) 
    \w_b[1]_i_4 
       (.I0(idx_a[5]),
        .I1(idx_a[2]),
        .I2(idx_a[1]),
        .I3(idx_a[0]),
        .I4(idx_a[3]),
        .I5(idx_a[4]),
        .O(\w_b[1]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0DECB6718291B4F3)) 
    \w_b[1]_i_5 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[1]),
        .I3(idx_a[3]),
        .I4(idx_a[0]),
        .I5(idx_a[2]),
        .O(\w_b[1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h1E29AA8000000000)) 
    \w_b[1]_i_6 
       (.I0(idx_a[3]),
        .I1(idx_a[1]),
        .I2(idx_a[0]),
        .I3(idx_a[2]),
        .I4(idx_a[4]),
        .I5(idx_a[5]),
        .O(\w_b[1]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h14480A28)) 
    \w_b[1]_i_7 
       (.I0(idx_a[4]),
        .I1(idx_a[2]),
        .I2(idx_a[1]),
        .I3(idx_a[0]),
        .I4(idx_a[3]),
        .O(\w_b[1]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hB888B8BBB8BBB888)) 
    \w_b[2]_i_1 
       (.I0(\w_b[2]_i_2_n_0 ),
        .I1(\w_b_reg[15]_0 [0]),
        .I2(\w_b[2]_i_3_n_0 ),
        .I3(\w_b_reg[15]_0 [1]),
        .I4(idx_a[3]),
        .I5(\w_b[2]_i_4_n_0 ),
        .O(rom_w[2]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \w_b[2]_i_2 
       (.I0(\w_b[2]_i_5_n_0 ),
        .I1(idx_a[6]),
        .I2(\w_b[2]_i_6_n_0 ),
        .I3(\w_b_reg[15]_0 [1]),
        .I4(\w_b[2]_i_7_n_0 ),
        .O(\w_b[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0E4C468A8A00A8A0)) 
    \w_b[2]_i_3 
       (.I0(idx_a[5]),
        .I1(idx_a[3]),
        .I2(idx_a[2]),
        .I3(idx_a[0]),
        .I4(idx_a[1]),
        .I5(idx_a[4]),
        .O(\w_b[2]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \w_b[2]_i_4 
       (.I0(idx_a[1]),
        .I1(idx_a[2]),
        .O(\w_b[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h8CF4D6E573C7C467)) 
    \w_b[2]_i_5 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[3]),
        .I3(idx_a[0]),
        .I4(idx_a[2]),
        .I5(idx_a[1]),
        .O(\w_b[2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h822AA22000000000)) 
    \w_b[2]_i_6 
       (.I0(idx_a[4]),
        .I1(idx_a[3]),
        .I2(idx_a[0]),
        .I3(idx_a[1]),
        .I4(idx_a[2]),
        .I5(idx_a[5]),
        .O(\w_b[2]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h8B84404C)) 
    \w_b[2]_i_7 
       (.I0(idx_a[0]),
        .I1(idx_a[4]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[3]),
        .O(\w_b[2]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h8B888888B888B888)) 
    \w_b[3]_i_2 
       (.I0(\w_b[3]_i_4_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[3]),
        .I3(idx_a[2]),
        .I4(idx_a[1]),
        .I5(idx_a[0]),
        .O(\w_b[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \w_b[3]_i_3 
       (.I0(\w_b[3]_i_5_n_0 ),
        .I1(idx_a[6]),
        .I2(\w_b[3]_i_6_n_0 ),
        .I3(\w_b_reg[15]_0 [1]),
        .I4(\w_b[3]_i_7_n_0 ),
        .O(\w_b[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h26CE08280080082A)) 
    \w_b[3]_i_4 
       (.I0(idx_a[5]),
        .I1(idx_a[3]),
        .I2(idx_a[1]),
        .I3(idx_a[0]),
        .I4(idx_a[2]),
        .I5(idx_a[4]),
        .O(\w_b[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h57A454E7E11E930E)) 
    \w_b[3]_i_5 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[3]),
        .I3(idx_a[0]),
        .I4(idx_a[2]),
        .I5(idx_a[1]),
        .O(\w_b[3]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h2808088800000000)) 
    \w_b[3]_i_6 
       (.I0(idx_a[4]),
        .I1(idx_a[3]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
        .I5(idx_a[5]),
        .O(\w_b[3]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h1828282A)) 
    \w_b[3]_i_7 
       (.I0(idx_a[4]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[3]),
        .O(\w_b[3]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \w_b[4]_i_1 
       (.I0(\w_b[4]_i_2_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(\w_b[4]_i_3_n_0 ),
        .I3(\w_b_reg[15]_0 [0]),
        .I4(\w_b[4]_i_4_n_0 ),
        .O(rom_w[4]));
  LUT6 #(
    .INIT(64'hB888888888888888)) 
    \w_b[4]_i_2 
       (.I0(\w_b[4]_i_5_n_0 ),
        .I1(idx_a[6]),
        .I2(idx_a[4]),
        .I3(\w_b[4]_i_6_n_0 ),
        .I4(idx_a[3]),
        .I5(idx_a[5]),
        .O(\w_b[4]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hEA02AA02)) 
    \w_b[4]_i_3 
       (.I0(idx_a[4]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[3]),
        .O(\w_b[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBB888B8888888888)) 
    \w_b[4]_i_4 
       (.I0(\w_b[4]_i_7_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
        .I5(idx_a[3]),
        .O(\w_b[4]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h37A33A0E9C5549E3)) 
    \w_b[4]_i_5 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[3]),
        .I3(idx_a[0]),
        .I4(idx_a[1]),
        .I5(idx_a[2]),
        .O(\w_b[4]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hE0)) 
    \w_b[4]_i_6 
       (.I0(idx_a[0]),
        .I1(idx_a[1]),
        .I2(idx_a[2]),
        .O(\w_b[4]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h482200AA2220A88A)) 
    \w_b[4]_i_7 
       (.I0(idx_a[5]),
        .I1(idx_a[3]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
        .I5(idx_a[4]),
        .O(\w_b[4]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \w_b[5]_i_1 
       (.I0(\w_b[5]_i_2_n_0 ),
        .I1(idx_a[6]),
        .I2(\w_b_reg[15]_0 [1]),
        .I3(\w_b[5]_i_3_n_0 ),
        .I4(\w_b_reg[15]_0 [0]),
        .I5(\w_b[5]_i_4_n_0 ),
        .O(rom_w[5]));
  LUT6 #(
    .INIT(64'hC3D96DB3CDA22A0E)) 
    \w_b[5]_i_2 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[3]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
        .I5(idx_a[2]),
        .O(\w_b[5]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h8A980000)) 
    \w_b[5]_i_3 
       (.I0(idx_a[2]),
        .I1(idx_a[1]),
        .I2(idx_a[0]),
        .I3(idx_a[3]),
        .I4(idx_a[4]),
        .O(\w_b[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8BBB888B88888888)) 
    \w_b[5]_i_4 
       (.I0(\w_b[5]_i_5_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[0]),
        .I5(idx_a[3]),
        .O(\w_b[5]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h72B0B72E00000000)) 
    \w_b[5]_i_5 
       (.I0(idx_a[1]),
        .I1(idx_a[0]),
        .I2(idx_a[2]),
        .I3(idx_a[3]),
        .I4(idx_a[4]),
        .I5(idx_a[5]),
        .O(\w_b[5]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \w_b[6]_i_1 
       (.I0(\w_b[6]_i_2_n_0 ),
        .I1(idx_a[6]),
        .I2(\w_b_reg[15]_0 [1]),
        .I3(\w_b[6]_i_3_n_0 ),
        .I4(\w_b_reg[15]_0 [0]),
        .I5(\w_b[6]_i_4_n_0 ),
        .O(rom_w[6]));
  LUT6 #(
    .INIT(64'h70EFBF3D18E87AE2)) 
    \w_b[6]_i_2 
       (.I0(idx_a[5]),
        .I1(idx_a[0]),
        .I2(idx_a[4]),
        .I3(idx_a[1]),
        .I4(idx_a[2]),
        .I5(idx_a[3]),
        .O(\w_b[6]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA4460000)) 
    \w_b[6]_i_3 
       (.I0(idx_a[1]),
        .I1(idx_a[2]),
        .I2(idx_a[0]),
        .I3(idx_a[3]),
        .I4(idx_a[4]),
        .O(\w_b[6]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hB888)) 
    \w_b[6]_i_4 
       (.I0(\w_b[6]_i_5_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[0]),
        .I3(idx_a[3]),
        .O(\w_b[6]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h7B77062A00000000)) 
    \w_b[6]_i_5 
       (.I0(idx_a[2]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[3]),
        .I4(idx_a[4]),
        .I5(idx_a[5]),
        .O(\w_b[6]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \w_b[7]_i_1 
       (.I0(\w_b[7]_i_2_n_0 ),
        .I1(idx_a[6]),
        .I2(\w_b_reg[15]_0 [1]),
        .I3(\w_b[7]_i_3_n_0 ),
        .I4(\w_b_reg[15]_0 [0]),
        .I5(\w_b[7]_i_4_n_0 ),
        .O(rom_w[7]));
  LUT6 #(
    .INIT(64'h9FE80092CAD0A0FA)) 
    \w_b[7]_i_2 
       (.I0(idx_a[5]),
        .I1(idx_a[0]),
        .I2(idx_a[4]),
        .I3(idx_a[2]),
        .I4(idx_a[1]),
        .I5(idx_a[3]),
        .O(\w_b[7]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h06A40000)) 
    \w_b[7]_i_3 
       (.I0(idx_a[1]),
        .I1(idx_a[2]),
        .I2(idx_a[0]),
        .I3(idx_a[3]),
        .I4(idx_a[4]),
        .O(\w_b[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBBB8B88888888888)) 
    \w_b[7]_i_4 
       (.I0(\w_b[7]_i_5_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
        .I5(idx_a[3]),
        .O(\w_b[7]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h96E63B8000000000)) 
    \w_b[7]_i_5 
       (.I0(idx_a[0]),
        .I1(idx_a[1]),
        .I2(idx_a[2]),
        .I3(idx_a[3]),
        .I4(idx_a[4]),
        .I5(idx_a[5]),
        .O(\w_b[7]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \w_b[8]_i_1 
       (.I0(\w_b[8]_i_2_n_0 ),
        .I1(idx_a[6]),
        .I2(\w_b_reg[15]_0 [1]),
        .I3(\w_b[8]_i_3_n_0 ),
        .I4(\w_b_reg[15]_0 [0]),
        .I5(\w_b[8]_i_4_n_0 ),
        .O(rom_w[8]));
  LUT6 #(
    .INIT(64'h26E646D42AAA2020)) 
    \w_b[8]_i_2 
       (.I0(idx_a[5]),
        .I1(idx_a[2]),
        .I2(idx_a[3]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
        .I5(idx_a[4]),
        .O(\w_b[8]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA8080000)) 
    \w_b[8]_i_3 
       (.I0(idx_a[0]),
        .I1(idx_a[2]),
        .I2(idx_a[3]),
        .I3(idx_a[1]),
        .I4(idx_a[4]),
        .O(\w_b[8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBBB888B888888888)) 
    \w_b[8]_i_4 
       (.I0(\w_b[8]_i_5_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[1]),
        .I3(idx_a[0]),
        .I4(idx_a[2]),
        .I5(idx_a[3]),
        .O(\w_b[8]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h18C322A000000000)) 
    \w_b[8]_i_5 
       (.I0(idx_a[3]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[4]),
        .I5(idx_a[5]),
        .O(\w_b[8]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8F80FFFF8F800000)) 
    \w_b[9]_i_1 
       (.I0(\w_b[9]_i_2_n_0 ),
        .I1(idx_a[6]),
        .I2(\w_b_reg[15]_0 [1]),
        .I3(\w_b[9]_i_3_n_0 ),
        .I4(\w_b_reg[15]_0 [0]),
        .I5(\w_b[9]_i_4_n_0 ),
        .O(rom_w[9]));
  LUT6 #(
    .INIT(64'h06C446402208A280)) 
    \w_b[9]_i_2 
       (.I0(idx_a[5]),
        .I1(idx_a[3]),
        .I2(idx_a[0]),
        .I3(idx_a[1]),
        .I4(idx_a[2]),
        .I5(idx_a[4]),
        .O(\w_b[9]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h78980000)) 
    \w_b[9]_i_3 
       (.I0(idx_a[2]),
        .I1(idx_a[1]),
        .I2(idx_a[3]),
        .I3(idx_a[0]),
        .I4(idx_a[4]),
        .O(\w_b[9]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8B88B88888888888)) 
    \w_b[9]_i_4 
       (.I0(\w_b[9]_i_5_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
        .I5(idx_a[3]),
        .O(\w_b[9]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hD7CE280000000000)) 
    \w_b[9]_i_5 
       (.I0(idx_a[3]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[4]),
        .I5(idx_a[5]),
        .O(\w_b[9]_i_5_n_0 ));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[0] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_w[0]),
        .Q(w_b[0]),
        .R(1'b0));
  MUXF7 \w_b_reg[0]_i_1 
       (.I0(\w_b[0]_i_2_n_0 ),
        .I1(\w_b[0]_i_3_n_0 ),
        .O(rom_w[0]),
        .S(\w_b_reg[15]_0 [0]));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[10] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_w[10]),
        .Q(w_b[10]),
        .R(1'b0));
  MUXF7 \w_b_reg[10]_i_1 
       (.I0(\w_b[10]_i_2_n_0 ),
        .I1(\w_b[10]_i_3_n_0 ),
        .O(rom_w[10]),
        .S(\w_b_reg[15]_0 [0]));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[11] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_w[11]),
        .Q(w_b[11]),
        .R(1'b0));
  MUXF7 \w_b_reg[11]_i_1 
       (.I0(\w_b[11]_i_2_n_0 ),
        .I1(\w_b[11]_i_3_n_0 ),
        .O(rom_w[11]),
        .S(\w_b_reg[15]_0 [0]));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[12] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_w[12]),
        .Q(w_b[12]),
        .R(1'b0));
  MUXF7 \w_b_reg[12]_i_1 
       (.I0(\w_b[12]_i_2_n_0 ),
        .I1(\w_b[12]_i_3_n_0 ),
        .O(rom_w[12]),
        .S(\w_b_reg[15]_0 [0]));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[13] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_w[13]),
        .Q(w_b[13]),
        .R(1'b0));
  MUXF7 \w_b_reg[13]_i_1 
       (.I0(\w_b[13]_i_2_n_0 ),
        .I1(\w_b[13]_i_3_n_0 ),
        .O(rom_w[13]),
        .S(\w_b_reg[15]_0 [0]));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[14] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_w[14]),
        .Q(w_b[14]),
        .R(1'b0));
  MUXF7 \w_b_reg[14]_i_1 
       (.I0(\w_b[14]_i_2_n_0 ),
        .I1(\w_b[14]_i_3_n_0 ),
        .O(rom_w[14]),
        .S(\w_b_reg[15]_0 [0]));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[15] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_w[15]),
        .Q(w_b[15]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[1] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_w[1]),
        .Q(w_b[1]),
        .R(1'b0));
  MUXF7 \w_b_reg[1]_i_1 
       (.I0(\w_b[1]_i_2_n_0 ),
        .I1(\w_b[1]_i_3_n_0 ),
        .O(rom_w[1]),
        .S(\w_b_reg[15]_0 [0]));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[2] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_w[2]),
        .Q(w_b[2]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[3] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_w[3]),
        .Q(w_b[3]),
        .R(1'b0));
  MUXF7 \w_b_reg[3]_i_1 
       (.I0(\w_b[3]_i_2_n_0 ),
        .I1(\w_b[3]_i_3_n_0 ),
        .O(rom_w[3]),
        .S(\w_b_reg[15]_0 [0]));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[4] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_w[4]),
        .Q(w_b[4]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[5] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_w[5]),
        .Q(w_b[5]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[6] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_w[6]),
        .Q(w_b[6]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[7] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_w[7]),
        .Q(w_b[7]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[8] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_w[8]),
        .Q(w_b[8]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[9] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(rom_w[9]),
        .Q(w_b[9]),
        .R(1'b0));
  FDRE zero_a_reg
       (.C(clk),
        .CE(1'b1),
        .D(zero_a_reg_0),
        .Q(zero_a),
        .R(1'b0));
  (* \PinAttr:I2:HOLD_DETOUR  = "188" *) 
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    zero_b_i_1
       (.I0(zero_a),
        .I1(vld_a),
        .I2(zero_b),
        .O(zero_b_i_1_n_0));
  FDRE zero_b_reg
       (.C(clk),
        .CE(1'b1),
        .D(zero_b_i_1_n_0),
        .Q(zero_b),
        .R(1'b0));
  (* \PinAttr:I0:HOLD_DETOUR  = "188" *) 
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    zero_c_i_1
       (.I0(zero_b),
        .I1(vld_b),
        .I2(zero_c),
        .O(zero_c_i_1_n_0));
  FDRE zero_c_reg
       (.C(clk),
        .CE(1'b1),
        .D(zero_c_i_1_n_0),
        .Q(zero_c),
        .R(1'b0));
  (* \PinAttr:I2:HOLD_DETOUR  = "187" *) 
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    zero_d_i_1
       (.I0(zero_c),
        .I1(vld_c),
        .I2(zero_d),
        .O(zero_d_i_1_n_0));
  FDRE zero_d_reg
       (.C(clk),
        .CE(1'b1),
        .D(zero_d_i_1_n_0),
        .Q(zero_d),
        .R(1'b0));
  (* \PinAttr:I0:HOLD_DETOUR  = "187" *) 
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    zero_e_i_1
       (.I0(zero_d),
        .I1(vld_d),
        .I2(zero_e),
        .O(zero_e_i_1_n_0));
  FDRE zero_e_reg
       (.C(clk),
        .CE(1'b1),
        .D(zero_e_i_1_n_0),
        .Q(zero_e),
        .R(1'b0));
endmodule

module softmax_exp_unit
   (p_0_in,
    CO,
    O,
    E,
    acc0,
    p_2_out,
    mv0,
    D,
    \e_q_reg[3] ,
    \e_q_reg[7] ,
    \e_q_reg[11] ,
    \e_q_reg[15] ,
    \acc_reg[19] ,
    \acc_reg[23] ,
    \acc_reg[24] ,
    \mv_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r ,
    \ml_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r ,
    clk,
    Q,
    S,
    \u_reg[11] ,
    \u_reg[11]_0 ,
    rst_n,
    mode_q,
    out,
    \FSM_onehot_state_reg[0] ,
    \FSM_onehot_state_reg[0]_0 ,
    \FSM_onehot_state_reg[0]_1 ,
    \FSM_onehot_state_reg[0]_2 ,
    \acc_reg[0] ,
    \c1_reg[16] ,
    zero_reg,
    \mv_reg[3] ,
    \ml_reg[3] ,
    \u_reg[12] ,
    \n_reg[12] ,
    \g_on.k1_reg[4]_0 ,
    \t_a_reg[5] ,
    on_q,
    v1,
    l1);
  output p_0_in;
  output [0:0]CO;
  output [0:0]O;
  output [0:0]E;
  output acc0;
  output [0:0]p_2_out;
  output mv0;
  output [16:0]D;
  output [3:0]\e_q_reg[3] ;
  output [3:0]\e_q_reg[7] ;
  output [3:0]\e_q_reg[11] ;
  output [3:0]\e_q_reg[15] ;
  output [3:0]\acc_reg[19] ;
  output [3:0]\acc_reg[23] ;
  output [0:0]\acc_reg[24] ;
  output \mv_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r ;
  output \ml_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r ;
  input clk;
  input [6:0]Q;
  input [3:0]S;
  input [0:0]\u_reg[11] ;
  input [3:0]\u_reg[11]_0 ;
  input rst_n;
  input mode_q;
  input [24:0]out;
  input [0:0]\FSM_onehot_state_reg[0] ;
  input \FSM_onehot_state_reg[0]_0 ;
  input \FSM_onehot_state_reg[0]_1 ;
  input \FSM_onehot_state_reg[0]_2 ;
  input [1:0]\acc_reg[0] ;
  input [16:0]\c1_reg[16] ;
  input [0:0]zero_reg;
  input \mv_reg[3] ;
  input \ml_reg[3] ;
  input [0:0]\u_reg[12] ;
  input [7:0]\n_reg[12] ;
  input [4:0]\g_on.k1_reg[4]_0 ;
  input [1:0]\t_a_reg[5] ;
  input on_q;
  input v1;
  input l1;

  wire [0:0]CO;
  wire [16:0]D;
  wire [0:0]E;
  wire [0:0]\FSM_onehot_state_reg[0] ;
  wire \FSM_onehot_state_reg[0]_0 ;
  wire \FSM_onehot_state_reg[0]_1 ;
  wire \FSM_onehot_state_reg[0]_2 ;
  wire [0:0]O;
  wire [6:0]Q;
  wire [3:0]S;
  wire acc0;
  wire [1:0]\acc_reg[0] ;
  wire [3:0]\acc_reg[19] ;
  wire [3:0]\acc_reg[23] ;
  wire [0:0]\acc_reg[24] ;
  wire [16:0]\c1_reg[16] ;
  wire clk;
  wire e_last__0;
  wire [3:0]\e_q_reg[11] ;
  wire [3:0]\e_q_reg[15] ;
  wire [3:0]\e_q_reg[3] ;
  wire [3:0]\e_q_reg[7] ;
  wire \g_iexp.u_iexp_n_1 ;
  wire \g_on.e2[0]_i_1_n_0 ;
  wire \g_on.e2[0]_i_2_n_0 ;
  wire \g_on.e2[10]_i_1_n_0 ;
  wire \g_on.e2[10]_i_2_n_0 ;
  wire \g_on.e2[11]_i_1_n_0 ;
  wire \g_on.e2[11]_i_2_n_0 ;
  wire \g_on.e2[12]_i_1_n_0 ;
  wire \g_on.e2[12]_i_2_n_0 ;
  wire \g_on.e2[12]_i_3_n_0 ;
  wire \g_on.e2[13]_i_1_n_0 ;
  wire \g_on.e2[13]_i_2_n_0 ;
  wire \g_on.e2[14]_i_1_n_0 ;
  wire \g_on.e2[14]_i_2_n_0 ;
  wire \g_on.e2[15]_i_1_n_0 ;
  wire \g_on.e2[15]_i_2_n_0 ;
  wire \g_on.e2[16]_i_1_n_0 ;
  wire \g_on.e2[1]_i_1_n_0 ;
  wire \g_on.e2[1]_i_2_n_0 ;
  wire \g_on.e2[2]_i_1_n_0 ;
  wire \g_on.e2[2]_i_2_n_0 ;
  wire \g_on.e2[3]_i_1_n_0 ;
  wire \g_on.e2[3]_i_2_n_0 ;
  wire \g_on.e2[4]_i_1_n_0 ;
  wire \g_on.e2[4]_i_2_n_0 ;
  wire \g_on.e2[5]_i_1_n_0 ;
  wire \g_on.e2[5]_i_2_n_0 ;
  wire \g_on.e2[6]_i_1_n_0 ;
  wire \g_on.e2[6]_i_2_n_0 ;
  wire \g_on.e2[7]_i_1_n_0 ;
  wire \g_on.e2[7]_i_2_n_0 ;
  wire \g_on.e2[8]_i_1_n_0 ;
  wire \g_on.e2[8]_i_2_n_0 ;
  wire \g_on.e2[9]_i_1_n_0 ;
  wire \g_on.e2[9]_i_2_n_0 ;
  wire \g_on.e2_reg_n_0_[0] ;
  wire \g_on.e2_reg_n_0_[10] ;
  wire \g_on.e2_reg_n_0_[11] ;
  wire \g_on.e2_reg_n_0_[12] ;
  wire \g_on.e2_reg_n_0_[13] ;
  wire \g_on.e2_reg_n_0_[14] ;
  wire \g_on.e2_reg_n_0_[15] ;
  wire \g_on.e2_reg_n_0_[16] ;
  wire \g_on.e2_reg_n_0_[1] ;
  wire \g_on.e2_reg_n_0_[2] ;
  wire \g_on.e2_reg_n_0_[3] ;
  wire \g_on.e2_reg_n_0_[4] ;
  wire \g_on.e2_reg_n_0_[5] ;
  wire \g_on.e2_reg_n_0_[6] ;
  wire \g_on.e2_reg_n_0_[7] ;
  wire \g_on.e2_reg_n_0_[8] ;
  wire \g_on.e2_reg_n_0_[9] ;
  wire [4:0]\g_on.k1 ;
  wire [4:0]\g_on.k1_reg[4]_0 ;
  wire \g_on.l1 ;
  wire \g_on.l10 ;
  wire \g_on.l2 ;
  wire [2:0]\g_on.lo1 ;
  wire \g_on.v1 ;
  wire \g_on.v10 ;
  wire \g_on.v2 ;
  wire \g_pla.u_pla_n_1 ;
  wire \g_pla.u_pla_n_10 ;
  wire \g_pla.u_pla_n_11 ;
  wire \g_pla.u_pla_n_12 ;
  wire \g_pla.u_pla_n_13 ;
  wire \g_pla.u_pla_n_14 ;
  wire \g_pla.u_pla_n_15 ;
  wire \g_pla.u_pla_n_16 ;
  wire \g_pla.u_pla_n_18 ;
  wire \g_pla.u_pla_n_2 ;
  wire \g_pla.u_pla_n_3 ;
  wire \g_pla.u_pla_n_4 ;
  wire \g_pla.u_pla_n_5 ;
  wire \g_pla.u_pla_n_6 ;
  wire \g_pla.u_pla_n_7 ;
  wire \g_pla.u_pla_n_8 ;
  wire \g_pla.u_pla_n_9 ;
  wire ge1b;
  wire idx_a0;
  wire [6:0]idx_c;
  wire iexp_last;
  wire l1;
  wire last_10;
  wire last_a0;
  wire \ml_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r ;
  wire \ml_reg[3] ;
  wire mode_q;
  wire mv0;
  wire \mv_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r ;
  wire \mv_reg[3] ;
  wire [7:0]\n_reg[12] ;
  wire on_q;
  wire [24:0]out;
  wire p_0_in;
  wire [0:0]p_2_out;
  wire pla_last;
  wire pla_vld;
  wire rem_10;
  wire rst_n;
  wire [1:0]\t_a_reg[5] ;
  wire [8:5]t_c;
  wire [0:0]\u_reg[11] ;
  wire [3:0]\u_reg[11]_0 ;
  wire [0:0]\u_reg[12] ;
  wire u_sub_n_14;
  wire u_sub_n_2;
  wire u_sub_n_21;
  wire u_sub_n_22;
  wire u_sub_n_23;
  wire u_sub_n_24;
  wire u_sub_n_25;
  wire u_sub_n_26;
  wire u_sub_n_27;
  wire u_sub_n_29;
  wire v1;
  wire vld_i0;
  wire vld_i03_out;
  wire zero_1;
  wire zero_a;
  wire [0:0]zero_reg;

  LUT3 #(
    .INIT(8'hFE)) 
    e_last
       (.I0(pla_last),
        .I1(iexp_last),
        .I2(\g_on.l2 ),
        .O(e_last__0));
  softmax_exp_iexp \g_iexp.u_iexp 
       (.CO(u_sub_n_29),
        .D(ge1b),
        .E(rem_10),
        .\FSM_onehot_state_reg[0] (\FSM_onehot_state_reg[0] ),
        .\FSM_onehot_state_reg[0]_0 (\FSM_onehot_state_reg[0]_0 ),
        .\FSM_onehot_state_reg[0]_1 (\FSM_onehot_state_reg[0]_1 ),
        .\FSM_onehot_state_reg[0]_2 (\FSM_onehot_state_reg[0]_2 ),
        .\FSM_onehot_state_reg[1] (D),
        .acc0(acc0),
        .\acc_reg[0] (\acc_reg[0] ),
        .\acc_reg[11] (\g_pla.u_pla_n_8 ),
        .\acc_reg[11]_0 (\g_on.e2_reg_n_0_[8] ),
        .\acc_reg[11]_1 (\g_pla.u_pla_n_7 ),
        .\acc_reg[11]_2 (\g_on.e2_reg_n_0_[9] ),
        .\acc_reg[11]_3 (\g_pla.u_pla_n_6 ),
        .\acc_reg[11]_4 (\g_on.e2_reg_n_0_[10] ),
        .\acc_reg[11]_5 (\g_pla.u_pla_n_5 ),
        .\acc_reg[11]_6 (\g_on.e2_reg_n_0_[11] ),
        .\acc_reg[15] (\g_pla.u_pla_n_4 ),
        .\acc_reg[15]_0 (\g_on.e2_reg_n_0_[12] ),
        .\acc_reg[15]_1 (\g_pla.u_pla_n_3 ),
        .\acc_reg[15]_2 (\g_on.e2_reg_n_0_[13] ),
        .\acc_reg[15]_3 (\g_pla.u_pla_n_2 ),
        .\acc_reg[15]_4 (\g_on.e2_reg_n_0_[14] ),
        .\acc_reg[15]_5 (\g_pla.u_pla_n_1 ),
        .\acc_reg[15]_6 (\g_on.e2_reg_n_0_[15] ),
        .\acc_reg[19] (\acc_reg[19] ),
        .\acc_reg[19]_0 (\g_pla.u_pla_n_18 ),
        .\acc_reg[19]_1 (\g_on.e2_reg_n_0_[16] ),
        .\acc_reg[23] (\acc_reg[23] ),
        .\acc_reg[24] (\acc_reg[24] ),
        .\acc_reg[3] (\g_pla.u_pla_n_16 ),
        .\acc_reg[3]_0 (\g_on.e2_reg_n_0_[0] ),
        .\acc_reg[3]_1 (\g_pla.u_pla_n_15 ),
        .\acc_reg[3]_2 (\g_on.e2_reg_n_0_[1] ),
        .\acc_reg[3]_3 (\g_pla.u_pla_n_14 ),
        .\acc_reg[3]_4 (\g_on.e2_reg_n_0_[2] ),
        .\acc_reg[3]_5 (\g_pla.u_pla_n_13 ),
        .\acc_reg[3]_6 (\g_on.e2_reg_n_0_[3] ),
        .\acc_reg[7] (\g_pla.u_pla_n_12 ),
        .\acc_reg[7]_0 (\g_on.e2_reg_n_0_[4] ),
        .\acc_reg[7]_1 (\g_pla.u_pla_n_11 ),
        .\acc_reg[7]_2 (\g_on.e2_reg_n_0_[5] ),
        .\acc_reg[7]_3 (\g_pla.u_pla_n_10 ),
        .\acc_reg[7]_4 (\g_on.e2_reg_n_0_[6] ),
        .\acc_reg[7]_5 (\g_pla.u_pla_n_9 ),
        .\acc_reg[7]_6 (\g_on.e2_reg_n_0_[7] ),
        .\c1_reg[16] (\c1_reg[16] ),
        .clk(clk),
        .e_last__0(e_last__0),
        .\e_q_reg[11]_0 (\e_q_reg[11] ),
        .\e_q_reg[15]_0 (\e_q_reg[15] ),
        .\e_q_reg[3]_0 (\e_q_reg[3] ),
        .\e_q_reg[7]_0 (\e_q_reg[7] ),
        .\g_on.l2 (\g_on.l2 ),
        .\g_on.v2 (\g_on.v2 ),
        .iexp_last(iexp_last),
        .last_10(last_10),
        .last_5_reg_r_0(\g_iexp.u_iexp_n_1 ),
        .\ml_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r (\ml_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r ),
        .\ml_reg[3] (\ml_reg[3] ),
        .mv0(mv0),
        .\mv_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r (\mv_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r ),
        .\mv_reg[3] (\mv_reg[3] ),
        .out(out),
        .p_2_out(p_2_out),
        .pla_last(pla_last),
        .pla_vld(pla_vld),
        .\rem_1_reg[10]_0 ({u_sub_n_21,u_sub_n_22,u_sub_n_23,u_sub_n_24,u_sub_n_25,u_sub_n_26,u_sub_n_27}),
        .rst_n(rst_n),
        .rst_n_0(p_0_in),
        .s_axis_tvalid(E),
        .vld_i0(vld_i0),
        .zero_1(zero_1),
        .zero_1_reg_0(u_sub_n_14));
  LUT6 #(
    .INIT(64'hB8FFB833B8CCB800)) 
    \g_on.e2[0]_i_1 
       (.I0(\g_on.e2[3]_i_2_n_0 ),
        .I1(\g_on.k1 [1]),
        .I2(\g_on.e2[1]_i_2_n_0 ),
        .I3(\g_on.k1 [0]),
        .I4(\g_on.e2[2]_i_2_n_0 ),
        .I5(\g_on.e2[0]_i_2_n_0 ),
        .O(\g_on.e2[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h11111111D70D0910)) 
    \g_on.e2[0]_i_2 
       (.I0(\g_on.k1 [2]),
        .I1(\g_on.k1 [3]),
        .I2(\g_on.lo1 [2]),
        .I3(\g_on.lo1 [1]),
        .I4(\g_on.lo1 [0]),
        .I5(\g_on.k1 [4]),
        .O(\g_on.e2[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \g_on.e2[10]_i_1 
       (.I0(\g_on.e2[13]_i_2_n_0 ),
        .I1(\g_on.e2[11]_i_2_n_0 ),
        .I2(\g_on.k1 [0]),
        .I3(\g_on.e2[12]_i_3_n_0 ),
        .I4(\g_on.k1 [1]),
        .I5(\g_on.e2[10]_i_2_n_0 ),
        .O(\g_on.e2[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000031200210)) 
    \g_on.e2[10]_i_2 
       (.I0(\g_on.k1 [2]),
        .I1(\g_on.k1 [4]),
        .I2(\g_on.lo1 [0]),
        .I3(\g_on.lo1 [2]),
        .I4(\g_on.lo1 [1]),
        .I5(\g_on.k1 [3]),
        .O(\g_on.e2[10]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \g_on.e2[11]_i_1 
       (.I0(\g_on.e2[12]_i_2_n_0 ),
        .I1(\g_on.e2[12]_i_3_n_0 ),
        .I2(\g_on.k1 [0]),
        .I3(\g_on.e2[13]_i_2_n_0 ),
        .I4(\g_on.k1 [1]),
        .I5(\g_on.e2[11]_i_2_n_0 ),
        .O(\g_on.e2[11]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000023311000)) 
    \g_on.e2[11]_i_2 
       (.I0(\g_on.k1 [2]),
        .I1(\g_on.k1 [4]),
        .I2(\g_on.lo1 [1]),
        .I3(\g_on.lo1 [0]),
        .I4(\g_on.lo1 [2]),
        .I5(\g_on.k1 [3]),
        .O(\g_on.e2[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \g_on.e2[12]_i_1 
       (.I0(\g_on.e2[15]_i_2_n_0 ),
        .I1(\g_on.e2[13]_i_2_n_0 ),
        .I2(\g_on.k1 [0]),
        .I3(\g_on.e2[12]_i_2_n_0 ),
        .I4(\g_on.k1 [1]),
        .I5(\g_on.e2[12]_i_3_n_0 ),
        .O(\g_on.e2[12]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000004410)) 
    \g_on.e2[12]_i_2 
       (.I0(\g_on.k1 [3]),
        .I1(\g_on.lo1 [1]),
        .I2(\g_on.lo1 [2]),
        .I3(\g_on.lo1 [0]),
        .I4(\g_on.k1 [4]),
        .I5(\g_on.k1 [2]),
        .O(\g_on.e2[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000032222332)) 
    \g_on.e2[12]_i_3 
       (.I0(\g_on.k1 [2]),
        .I1(\g_on.k1 [4]),
        .I2(\g_on.lo1 [0]),
        .I3(\g_on.lo1 [1]),
        .I4(\g_on.lo1 [2]),
        .I5(\g_on.k1 [3]),
        .O(\g_on.e2[12]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair86" *) 
  LUT5 #(
    .INIT(32'hFF00B8B8)) 
    \g_on.e2[13]_i_1 
       (.I0(\g_on.e2[15]_i_2_n_0 ),
        .I1(\g_on.k1 [1]),
        .I2(\g_on.e2[13]_i_2_n_0 ),
        .I3(\g_on.e2[14]_i_2_n_0 ),
        .I4(\g_on.k1 [0]),
        .O(\g_on.e2[13]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000001110)) 
    \g_on.e2[13]_i_2 
       (.I0(\g_on.k1 [3]),
        .I1(\g_on.lo1 [0]),
        .I2(\g_on.lo1 [2]),
        .I3(\g_on.lo1 [1]),
        .I4(\g_on.k1 [4]),
        .I5(\g_on.k1 [2]),
        .O(\g_on.e2[13]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair86" *) 
  LUT4 #(
    .INIT(16'h2F20)) 
    \g_on.e2[14]_i_1 
       (.I0(\g_on.e2[15]_i_2_n_0 ),
        .I1(\g_on.k1 [1]),
        .I2(\g_on.k1 [0]),
        .I3(\g_on.e2[14]_i_2_n_0 ),
        .O(\g_on.e2[14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h01FF0100)) 
    \g_on.e2[14]_i_2 
       (.I0(\g_on.k1 [3]),
        .I1(\g_on.k1 [4]),
        .I2(\g_on.k1 [2]),
        .I3(\g_on.k1 [1]),
        .I4(\g_on.e2[12]_i_2_n_0 ),
        .O(\g_on.e2[14]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000001FF0100)) 
    \g_on.e2[15]_i_1 
       (.I0(\g_on.k1 [2]),
        .I1(\g_on.k1 [4]),
        .I2(\g_on.k1 [3]),
        .I3(\g_on.k1 [0]),
        .I4(\g_on.e2[15]_i_2_n_0 ),
        .I5(\g_on.k1 [1]),
        .O(\g_on.e2[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000005040)) 
    \g_on.e2[15]_i_2 
       (.I0(\g_on.k1 [3]),
        .I1(\g_on.lo1 [1]),
        .I2(\g_on.lo1 [2]),
        .I3(\g_on.lo1 [0]),
        .I4(\g_on.k1 [4]),
        .I5(\g_on.k1 [2]),
        .O(\g_on.e2[15]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00000001)) 
    \g_on.e2[16]_i_1 
       (.I0(\g_on.k1 [1]),
        .I1(\g_on.k1 [3]),
        .I2(\g_on.k1 [4]),
        .I3(\g_on.k1 [2]),
        .I4(\g_on.k1 [0]),
        .O(\g_on.e2[16]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFF33CC00B8B8B8B8)) 
    \g_on.e2[1]_i_1 
       (.I0(\g_on.e2[3]_i_2_n_0 ),
        .I1(\g_on.k1 [1]),
        .I2(\g_on.e2[1]_i_2_n_0 ),
        .I3(\g_on.e2[4]_i_2_n_0 ),
        .I4(\g_on.e2[2]_i_2_n_0 ),
        .I5(\g_on.k1 [0]),
        .O(\g_on.e2[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000001257E7C0)) 
    \g_on.e2[1]_i_2 
       (.I0(\g_on.k1 [2]),
        .I1(\g_on.lo1 [2]),
        .I2(\g_on.k1 [3]),
        .I3(\g_on.lo1 [1]),
        .I4(\g_on.lo1 [0]),
        .I5(\g_on.k1 [4]),
        .O(\g_on.e2[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \g_on.e2[2]_i_1 
       (.I0(\g_on.e2[5]_i_2_n_0 ),
        .I1(\g_on.e2[3]_i_2_n_0 ),
        .I2(\g_on.k1 [0]),
        .I3(\g_on.e2[4]_i_2_n_0 ),
        .I4(\g_on.k1 [1]),
        .I5(\g_on.e2[2]_i_2_n_0 ),
        .O(\g_on.e2[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000000CB344380)) 
    \g_on.e2[2]_i_2 
       (.I0(\g_on.k1 [2]),
        .I1(\g_on.k1 [3]),
        .I2(\g_on.lo1 [2]),
        .I3(\g_on.lo1 [1]),
        .I4(\g_on.lo1 [0]),
        .I5(\g_on.k1 [4]),
        .O(\g_on.e2[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \g_on.e2[3]_i_1 
       (.I0(\g_on.e2[6]_i_2_n_0 ),
        .I1(\g_on.e2[4]_i_2_n_0 ),
        .I2(\g_on.k1 [0]),
        .I3(\g_on.e2[5]_i_2_n_0 ),
        .I4(\g_on.k1 [1]),
        .I5(\g_on.e2[3]_i_2_n_0 ),
        .O(\g_on.e2[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000000AF71F510)) 
    \g_on.e2[3]_i_2 
       (.I0(\g_on.k1 [2]),
        .I1(\g_on.k1 [3]),
        .I2(\g_on.lo1 [1]),
        .I3(\g_on.lo1 [2]),
        .I4(\g_on.lo1 [0]),
        .I5(\g_on.k1 [4]),
        .O(\g_on.e2[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \g_on.e2[4]_i_1 
       (.I0(\g_on.e2[7]_i_2_n_0 ),
        .I1(\g_on.e2[5]_i_2_n_0 ),
        .I2(\g_on.k1 [0]),
        .I3(\g_on.e2[6]_i_2_n_0 ),
        .I4(\g_on.k1 [1]),
        .I5(\g_on.e2[4]_i_2_n_0 ),
        .O(\g_on.e2[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000000E888BCE8)) 
    \g_on.e2[4]_i_2 
       (.I0(\g_on.k1 [2]),
        .I1(\g_on.k1 [3]),
        .I2(\g_on.lo1 [0]),
        .I3(\g_on.lo1 [1]),
        .I4(\g_on.lo1 [2]),
        .I5(\g_on.k1 [4]),
        .O(\g_on.e2[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \g_on.e2[5]_i_1 
       (.I0(\g_on.e2[8]_i_2_n_0 ),
        .I1(\g_on.e2[6]_i_2_n_0 ),
        .I2(\g_on.k1 [0]),
        .I3(\g_on.e2[7]_i_2_n_0 ),
        .I4(\g_on.k1 [1]),
        .I5(\g_on.e2[5]_i_2_n_0 ),
        .O(\g_on.e2[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000003236560)) 
    \g_on.e2[5]_i_2 
       (.I0(\g_on.k1 [2]),
        .I1(\g_on.k1 [3]),
        .I2(\g_on.lo1 [2]),
        .I3(\g_on.lo1 [1]),
        .I4(\g_on.lo1 [0]),
        .I5(\g_on.k1 [4]),
        .O(\g_on.e2[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \g_on.e2[6]_i_1 
       (.I0(\g_on.e2[9]_i_2_n_0 ),
        .I1(\g_on.e2[7]_i_2_n_0 ),
        .I2(\g_on.k1 [0]),
        .I3(\g_on.e2[8]_i_2_n_0 ),
        .I4(\g_on.k1 [1]),
        .I5(\g_on.e2[6]_i_2_n_0 ),
        .O(\g_on.e2[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000065122140)) 
    \g_on.e2[6]_i_2 
       (.I0(\g_on.k1 [2]),
        .I1(\g_on.k1 [3]),
        .I2(\g_on.lo1 [2]),
        .I3(\g_on.lo1 [1]),
        .I4(\g_on.lo1 [0]),
        .I5(\g_on.k1 [4]),
        .O(\g_on.e2[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \g_on.e2[7]_i_1 
       (.I0(\g_on.e2[10]_i_2_n_0 ),
        .I1(\g_on.e2[8]_i_2_n_0 ),
        .I2(\g_on.k1 [0]),
        .I3(\g_on.e2[9]_i_2_n_0 ),
        .I4(\g_on.k1 [1]),
        .I5(\g_on.e2[7]_i_2_n_0 ),
        .O(\g_on.e2[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000057307200)) 
    \g_on.e2[7]_i_2 
       (.I0(\g_on.k1 [2]),
        .I1(\g_on.k1 [3]),
        .I2(\g_on.lo1 [1]),
        .I3(\g_on.lo1 [2]),
        .I4(\g_on.lo1 [0]),
        .I5(\g_on.k1 [4]),
        .O(\g_on.e2[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \g_on.e2[8]_i_1 
       (.I0(\g_on.e2[11]_i_2_n_0 ),
        .I1(\g_on.e2[9]_i_2_n_0 ),
        .I2(\g_on.k1 [0]),
        .I3(\g_on.e2[10]_i_2_n_0 ),
        .I4(\g_on.k1 [1]),
        .I5(\g_on.e2[8]_i_2_n_0 ),
        .O(\g_on.e2[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000074445674)) 
    \g_on.e2[8]_i_2 
       (.I0(\g_on.k1 [2]),
        .I1(\g_on.k1 [3]),
        .I2(\g_on.lo1 [0]),
        .I3(\g_on.lo1 [1]),
        .I4(\g_on.lo1 [2]),
        .I5(\g_on.k1 [4]),
        .O(\g_on.e2[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \g_on.e2[9]_i_1 
       (.I0(\g_on.e2[12]_i_3_n_0 ),
        .I1(\g_on.e2[10]_i_2_n_0 ),
        .I2(\g_on.k1 [0]),
        .I3(\g_on.e2[11]_i_2_n_0 ),
        .I4(\g_on.k1 [1]),
        .I5(\g_on.e2[9]_i_2_n_0 ),
        .O(\g_on.e2[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000001331120)) 
    \g_on.e2[9]_i_2 
       (.I0(\g_on.k1 [2]),
        .I1(\g_on.k1 [4]),
        .I2(\g_on.lo1 [1]),
        .I3(\g_on.lo1 [0]),
        .I4(\g_on.lo1 [2]),
        .I5(\g_on.k1 [3]),
        .O(\g_on.e2[9]_i_2_n_0 ));
  FDRE \g_on.e2_reg[0] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[0]_i_1_n_0 ),
        .Q(\g_on.e2_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \g_on.e2_reg[10] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[10]_i_1_n_0 ),
        .Q(\g_on.e2_reg_n_0_[10] ),
        .R(1'b0));
  FDRE \g_on.e2_reg[11] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[11]_i_1_n_0 ),
        .Q(\g_on.e2_reg_n_0_[11] ),
        .R(1'b0));
  FDRE \g_on.e2_reg[12] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[12]_i_1_n_0 ),
        .Q(\g_on.e2_reg_n_0_[12] ),
        .R(1'b0));
  FDRE \g_on.e2_reg[13] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[13]_i_1_n_0 ),
        .Q(\g_on.e2_reg_n_0_[13] ),
        .R(1'b0));
  FDRE \g_on.e2_reg[14] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[14]_i_1_n_0 ),
        .Q(\g_on.e2_reg_n_0_[14] ),
        .R(1'b0));
  FDRE \g_on.e2_reg[15] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[15]_i_1_n_0 ),
        .Q(\g_on.e2_reg_n_0_[15] ),
        .R(1'b0));
  FDRE \g_on.e2_reg[16] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[16]_i_1_n_0 ),
        .Q(\g_on.e2_reg_n_0_[16] ),
        .R(1'b0));
  FDRE \g_on.e2_reg[1] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[1]_i_1_n_0 ),
        .Q(\g_on.e2_reg_n_0_[1] ),
        .R(1'b0));
  FDRE \g_on.e2_reg[2] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[2]_i_1_n_0 ),
        .Q(\g_on.e2_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \g_on.e2_reg[3] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[3]_i_1_n_0 ),
        .Q(\g_on.e2_reg_n_0_[3] ),
        .R(1'b0));
  FDRE \g_on.e2_reg[4] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[4]_i_1_n_0 ),
        .Q(\g_on.e2_reg_n_0_[4] ),
        .R(1'b0));
  FDRE \g_on.e2_reg[5] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[5]_i_1_n_0 ),
        .Q(\g_on.e2_reg_n_0_[5] ),
        .R(1'b0));
  FDRE \g_on.e2_reg[6] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[6]_i_1_n_0 ),
        .Q(\g_on.e2_reg_n_0_[6] ),
        .R(1'b0));
  FDRE \g_on.e2_reg[7] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[7]_i_1_n_0 ),
        .Q(\g_on.e2_reg_n_0_[7] ),
        .R(1'b0));
  FDRE \g_on.e2_reg[8] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[8]_i_1_n_0 ),
        .Q(\g_on.e2_reg_n_0_[8] ),
        .R(1'b0));
  FDRE \g_on.e2_reg[9] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[9]_i_1_n_0 ),
        .Q(\g_on.e2_reg_n_0_[9] ),
        .R(1'b0));
  FDRE \g_on.k1_reg[0] 
       (.C(clk),
        .CE(\g_on.v10 ),
        .D(\g_on.k1_reg[4]_0 [0]),
        .Q(\g_on.k1 [0]),
        .R(1'b0));
  FDRE \g_on.k1_reg[1] 
       (.C(clk),
        .CE(\g_on.v10 ),
        .D(\g_on.k1_reg[4]_0 [1]),
        .Q(\g_on.k1 [1]),
        .R(1'b0));
  FDRE \g_on.k1_reg[2] 
       (.C(clk),
        .CE(\g_on.v10 ),
        .D(\g_on.k1_reg[4]_0 [2]),
        .Q(\g_on.k1 [2]),
        .R(1'b0));
  FDRE \g_on.k1_reg[3] 
       (.C(clk),
        .CE(\g_on.v10 ),
        .D(\g_on.k1_reg[4]_0 [3]),
        .Q(\g_on.k1 [3]),
        .R(1'b0));
  FDRE \g_on.k1_reg[4] 
       (.C(clk),
        .CE(\g_on.v10 ),
        .D(\g_on.k1_reg[4]_0 [4]),
        .Q(\g_on.k1 [4]),
        .R(1'b0));
  LUT3 #(
    .INIT(8'h80)) 
    \g_on.l1_i_1 
       (.I0(on_q),
        .I1(v1),
        .I2(l1),
        .O(\g_on.l10 ));
  FDRE \g_on.l1_reg 
       (.C(clk),
        .CE(1'b1),
        .D(\g_on.l10 ),
        .Q(\g_on.l1 ),
        .R(p_0_in));
  FDRE \g_on.l2_reg 
       (.C(clk),
        .CE(1'b1),
        .D(\g_on.l1 ),
        .Q(\g_on.l2 ),
        .R(p_0_in));
  FDRE \g_on.lo1_reg[0] 
       (.C(clk),
        .CE(\g_on.v10 ),
        .D(Q[0]),
        .Q(\g_on.lo1 [0]),
        .R(1'b0));
  FDRE \g_on.lo1_reg[1] 
       (.C(clk),
        .CE(\g_on.v10 ),
        .D(Q[1]),
        .Q(\g_on.lo1 [1]),
        .R(1'b0));
  FDRE \g_on.lo1_reg[2] 
       (.C(clk),
        .CE(\g_on.v10 ),
        .D(Q[2]),
        .Q(\g_on.lo1 [2]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h8)) 
    \g_on.v1_i_1 
       (.I0(v1),
        .I1(on_q),
        .O(\g_on.v10 ));
  FDRE \g_on.v1_reg 
       (.C(clk),
        .CE(1'b1),
        .D(\g_on.v10 ),
        .Q(\g_on.v1 ),
        .R(p_0_in));
  FDRE \g_on.v2_reg 
       (.C(clk),
        .CE(1'b1),
        .D(\g_on.v1 ),
        .Q(\g_on.v2 ),
        .R(p_0_in));
  softmax_exp_pla \g_pla.u_pla 
       (.D(t_c),
        .E(idx_a0),
        .clk(clk),
        .\e_q_reg[0]_0 (\g_pla.u_pla_n_16 ),
        .\e_q_reg[10]_0 (\g_pla.u_pla_n_6 ),
        .\e_q_reg[11]_0 (\g_pla.u_pla_n_5 ),
        .\e_q_reg[12]_0 (\g_pla.u_pla_n_4 ),
        .\e_q_reg[13]_0 (\g_pla.u_pla_n_3 ),
        .\e_q_reg[14]_0 (\g_pla.u_pla_n_2 ),
        .\e_q_reg[15]_0 (\g_pla.u_pla_n_1 ),
        .\e_q_reg[16]_0 (\g_pla.u_pla_n_18 ),
        .\e_q_reg[1]_0 (\g_pla.u_pla_n_15 ),
        .\e_q_reg[2]_0 (\g_pla.u_pla_n_14 ),
        .\e_q_reg[3]_0 (\g_pla.u_pla_n_13 ),
        .\e_q_reg[4]_0 (\g_pla.u_pla_n_12 ),
        .\e_q_reg[5]_0 (\g_pla.u_pla_n_11 ),
        .\e_q_reg[6]_0 (\g_pla.u_pla_n_10 ),
        .\e_q_reg[7]_0 (\g_pla.u_pla_n_9 ),
        .\e_q_reg[8]_0 (\g_pla.u_pla_n_8 ),
        .\e_q_reg[9]_0 (\g_pla.u_pla_n_7 ),
        .\idx_a_reg[6]_0 (idx_c),
        .last_a0(last_a0),
        .last_o_reg_0(p_0_in),
        .last_o_reg_1(\g_iexp.u_iexp_n_1 ),
        .pla_last(pla_last),
        .pla_vld(pla_vld),
        .vld_i03_out(vld_i03_out),
        .\w_b_reg[15]_0 (\t_a_reg[5] ),
        .zero_a(zero_a),
        .zero_a_reg_0(u_sub_n_2));
  softmax_sub_clamp u_sub
       (.CO(CO),
        .D(t_c),
        .E(idx_a0),
        .O(O),
        .Q(Q),
        .S(S),
        .clk(clk),
        .\h_q_reg[1] (idx_c),
        .l1(l1),
        .last_10(last_10),
        .last_a0(last_a0),
        .mode_q(mode_q),
        .mode_q_reg(rem_10),
        .\n_reg[10]_0 ({u_sub_n_21,u_sub_n_22,u_sub_n_23,u_sub_n_24,u_sub_n_25,u_sub_n_26,u_sub_n_27}),
        .\n_reg[12]_0 (ge1b),
        .\n_reg[12]_1 (u_sub_n_29),
        .\n_reg[12]_2 (\n_reg[12] ),
        .on_q(on_q),
        .\t_a_reg[5] (\t_a_reg[5] ),
        .\u_reg[11]_0 (\u_reg[11] ),
        .\u_reg[11]_1 (\u_reg[11]_0 ),
        .\u_reg[12]_0 (\u_reg[12] ),
        .v1(v1),
        .vld_i0(vld_i0),
        .vld_i03_out(vld_i03_out),
        .vld_o_reg_0(p_0_in),
        .zero_1(zero_1),
        .zero_a(zero_a),
        .zero_reg_0(u_sub_n_2),
        .zero_reg_1(u_sub_n_14),
        .zero_reg_2(zero_reg));
endmodule

module softmax_in_buf
   (\max_q_reg[7] ,
    \max_q_reg[6] ,
    rdata,
    \max_q_reg[7]_0 ,
    E,
    S,
    \rdata_reg[7]_0 ,
    O,
    Q,
    CO,
    \rdata_reg[7]_1 ,
    mem_reg_192_255_7_7_0,
    \rdata_reg[7]_2 ,
    clk,
    s_axis_tdata,
    \rdata_reg[0]_0 ,
    mem_reg_192_255_7_7_1,
    s_axis_tvalid);
  output [0:0]\max_q_reg[7] ;
  output [3:0]\max_q_reg[6] ;
  output [7:0]rdata;
  output [0:0]\max_q_reg[7]_0 ;
  output [0:0]E;
  output [3:0]S;
  output [3:0]\rdata_reg[7]_0 ;
  input [0:0]O;
  input [7:0]Q;
  input [0:0]CO;
  input \rdata_reg[7]_1 ;
  input [2:0]mem_reg_192_255_7_7_0;
  input [0:0]\rdata_reg[7]_2 ;
  input clk;
  input [7:0]s_axis_tdata;
  input [7:0]\rdata_reg[0]_0 ;
  input [7:0]mem_reg_192_255_7_7_1;
  input s_axis_tvalid;

  wire [0:0]CO;
  wire [0:0]E;
  wire [0:0]O;
  wire [7:0]Q;
  wire [3:0]S;
  wire clk;
  wire \g_on.k1[4]_i_2_n_0 ;
  wire [3:0]\max_q_reg[6] ;
  wire [0:0]\max_q_reg[7] ;
  wire [0:0]\max_q_reg[7]_0 ;
  wire mem_reg_0_63_0_2_i_1_n_0;
  wire mem_reg_0_63_0_2_n_0;
  wire mem_reg_0_63_0_2_n_1;
  wire mem_reg_0_63_0_2_n_2;
  wire mem_reg_0_63_3_5_n_0;
  wire mem_reg_0_63_3_5_n_1;
  wire mem_reg_0_63_3_5_n_2;
  wire mem_reg_0_63_6_6_n_0;
  wire mem_reg_0_63_7_7_n_0;
  wire mem_reg_128_191_0_2_i_1_n_0;
  wire mem_reg_128_191_0_2_n_0;
  wire mem_reg_128_191_0_2_n_1;
  wire mem_reg_128_191_0_2_n_2;
  wire mem_reg_128_191_3_5_n_0;
  wire mem_reg_128_191_3_5_n_1;
  wire mem_reg_128_191_3_5_n_2;
  wire mem_reg_128_191_6_6_n_0;
  wire mem_reg_128_191_7_7_n_0;
  wire mem_reg_192_255_0_2_i_1_n_0;
  wire mem_reg_192_255_0_2_n_0;
  wire mem_reg_192_255_0_2_n_1;
  wire mem_reg_192_255_0_2_n_2;
  wire mem_reg_192_255_3_5_n_0;
  wire mem_reg_192_255_3_5_n_1;
  wire mem_reg_192_255_3_5_n_2;
  wire mem_reg_192_255_6_6_n_0;
  wire [2:0]mem_reg_192_255_7_7_0;
  wire [7:0]mem_reg_192_255_7_7_1;
  wire mem_reg_192_255_7_7_n_0;
  wire mem_reg_64_127_0_2_i_1_n_0;
  wire mem_reg_64_127_0_2_n_0;
  wire mem_reg_64_127_0_2_n_1;
  wire mem_reg_64_127_0_2_n_2;
  wire mem_reg_64_127_3_5_n_0;
  wire mem_reg_64_127_3_5_n_1;
  wire mem_reg_64_127_3_5_n_2;
  wire mem_reg_64_127_6_6_n_0;
  wire mem_reg_64_127_7_7_n_0;
  wire [7:0]rdata;
  wire [7:0]rdata0;
  wire [7:0]\rdata_reg[0]_0 ;
  wire [3:0]\rdata_reg[7]_0 ;
  wire \rdata_reg[7]_1 ;
  wire [0:0]\rdata_reg[7]_2 ;
  wire [7:0]s_axis_tdata;
  wire s_axis_tvalid;
  wire NLW_mem_reg_0_63_0_2_DOD_UNCONNECTED;
  wire NLW_mem_reg_0_63_3_5_DOD_UNCONNECTED;
  wire NLW_mem_reg_0_63_6_6_SPO_UNCONNECTED;
  wire NLW_mem_reg_0_63_7_7_SPO_UNCONNECTED;
  wire NLW_mem_reg_128_191_0_2_DOD_UNCONNECTED;
  wire NLW_mem_reg_128_191_3_5_DOD_UNCONNECTED;
  wire NLW_mem_reg_128_191_6_6_SPO_UNCONNECTED;
  wire NLW_mem_reg_128_191_7_7_SPO_UNCONNECTED;
  wire NLW_mem_reg_192_255_0_2_DOD_UNCONNECTED;
  wire NLW_mem_reg_192_255_3_5_DOD_UNCONNECTED;
  wire NLW_mem_reg_192_255_6_6_SPO_UNCONNECTED;
  wire NLW_mem_reg_192_255_7_7_SPO_UNCONNECTED;
  wire NLW_mem_reg_64_127_0_2_DOD_UNCONNECTED;
  wire NLW_mem_reg_64_127_3_5_DOD_UNCONNECTED;
  wire NLW_mem_reg_64_127_6_6_SPO_UNCONNECTED;
  wire NLW_mem_reg_64_127_7_7_SPO_UNCONNECTED;
  wire [3:1]NLW_zero_reg_i_3_CO_UNCONNECTED;
  wire [3:0]NLW_zero_reg_i_3_O_UNCONNECTED;

  (* SOFT_HLUTNM = "soft_lutpair94" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \g_on.k1[0]_i_1 
       (.I0(rdata[3]),
        .I1(Q[3]),
        .O(\max_q_reg[6] [0]));
  (* SOFT_HLUTNM = "soft_lutpair94" *) 
  LUT4 #(
    .INIT(16'h2DD2)) 
    \g_on.k1[1]_i_1 
       (.I0(rdata[3]),
        .I1(Q[3]),
        .I2(rdata[4]),
        .I3(Q[4]),
        .O(\max_q_reg[6] [1]));
  (* SOFT_HLUTNM = "soft_lutpair93" *) 
  LUT3 #(
    .INIT(8'h69)) 
    \g_on.k1[3]_i_1 
       (.I0(\g_on.k1[4]_i_2_n_0 ),
        .I1(rdata[6]),
        .I2(Q[6]),
        .O(\max_q_reg[6] [2]));
  (* SOFT_HLUTNM = "soft_lutpair93" *) 
  LUT5 #(
    .INIT(32'h718E8E71)) 
    \g_on.k1[4]_i_1 
       (.I0(\g_on.k1[4]_i_2_n_0 ),
        .I1(Q[6]),
        .I2(rdata[6]),
        .I3(rdata[7]),
        .I4(Q[7]),
        .O(\max_q_reg[6] [3]));
  LUT6 #(
    .INIT(64'hD4DD4444DDDDD4DD)) 
    \g_on.k1[4]_i_2 
       (.I0(rdata[5]),
        .I1(Q[5]),
        .I2(Q[3]),
        .I3(rdata[3]),
        .I4(Q[4]),
        .I5(rdata[4]),
        .O(\g_on.k1[4]_i_2_n_0 ));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_in_buf/mem" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "2" *) 
  RAM64M mem_reg_0_63_0_2
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_7_7_1[5:0]),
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
    .INIT(16'h0008)) 
    mem_reg_0_63_0_2_i_1
       (.I0(s_axis_tvalid),
        .I1(mem_reg_192_255_7_7_0[2]),
        .I2(mem_reg_192_255_7_7_1[6]),
        .I3(mem_reg_192_255_7_7_1[7]),
        .O(mem_reg_0_63_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_in_buf/mem" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "5" *) 
  RAM64M mem_reg_0_63_3_5
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_7_7_1[5:0]),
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
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_in_buf/mem" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "6" *) 
  RAM64X1D mem_reg_0_63_6_6
       (.A0(mem_reg_192_255_7_7_1[0]),
        .A1(mem_reg_192_255_7_7_1[1]),
        .A2(mem_reg_192_255_7_7_1[2]),
        .A3(mem_reg_192_255_7_7_1[3]),
        .A4(mem_reg_192_255_7_7_1[4]),
        .A5(mem_reg_192_255_7_7_1[5]),
        .D(s_axis_tdata[6]),
        .DPO(mem_reg_0_63_6_6_n_0),
        .DPRA0(\rdata_reg[0]_0 [0]),
        .DPRA1(\rdata_reg[0]_0 [1]),
        .DPRA2(\rdata_reg[0]_0 [2]),
        .DPRA3(\rdata_reg[0]_0 [3]),
        .DPRA4(\rdata_reg[0]_0 [4]),
        .DPRA5(\rdata_reg[0]_0 [5]),
        .SPO(NLW_mem_reg_0_63_6_6_SPO_UNCONNECTED),
        .WCLK(clk),
        .WE(mem_reg_0_63_0_2_i_1_n_0));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_in_buf/mem" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "7" *) 
  (* ram_slice_end = "7" *) 
  RAM64X1D mem_reg_0_63_7_7
       (.A0(mem_reg_192_255_7_7_1[0]),
        .A1(mem_reg_192_255_7_7_1[1]),
        .A2(mem_reg_192_255_7_7_1[2]),
        .A3(mem_reg_192_255_7_7_1[3]),
        .A4(mem_reg_192_255_7_7_1[4]),
        .A5(mem_reg_192_255_7_7_1[5]),
        .D(s_axis_tdata[7]),
        .DPO(mem_reg_0_63_7_7_n_0),
        .DPRA0(\rdata_reg[0]_0 [0]),
        .DPRA1(\rdata_reg[0]_0 [1]),
        .DPRA2(\rdata_reg[0]_0 [2]),
        .DPRA3(\rdata_reg[0]_0 [3]),
        .DPRA4(\rdata_reg[0]_0 [4]),
        .DPRA5(\rdata_reg[0]_0 [5]),
        .SPO(NLW_mem_reg_0_63_7_7_SPO_UNCONNECTED),
        .WCLK(clk),
        .WE(mem_reg_0_63_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_in_buf/mem" *) 
  (* ram_addr_begin = "128" *) 
  (* ram_addr_end = "191" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "2" *) 
  RAM64M mem_reg_128_191_0_2
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_7_7_1[5:0]),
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
       (.I0(mem_reg_192_255_7_7_1[6]),
        .I1(mem_reg_192_255_7_7_1[7]),
        .I2(mem_reg_192_255_7_7_0[2]),
        .I3(s_axis_tvalid),
        .O(mem_reg_128_191_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_in_buf/mem" *) 
  (* ram_addr_begin = "128" *) 
  (* ram_addr_end = "191" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "5" *) 
  RAM64M mem_reg_128_191_3_5
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_7_7_1[5:0]),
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
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_in_buf/mem" *) 
  (* ram_addr_begin = "128" *) 
  (* ram_addr_end = "191" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "6" *) 
  RAM64X1D mem_reg_128_191_6_6
       (.A0(mem_reg_192_255_7_7_1[0]),
        .A1(mem_reg_192_255_7_7_1[1]),
        .A2(mem_reg_192_255_7_7_1[2]),
        .A3(mem_reg_192_255_7_7_1[3]),
        .A4(mem_reg_192_255_7_7_1[4]),
        .A5(mem_reg_192_255_7_7_1[5]),
        .D(s_axis_tdata[6]),
        .DPO(mem_reg_128_191_6_6_n_0),
        .DPRA0(\rdata_reg[0]_0 [0]),
        .DPRA1(\rdata_reg[0]_0 [1]),
        .DPRA2(\rdata_reg[0]_0 [2]),
        .DPRA3(\rdata_reg[0]_0 [3]),
        .DPRA4(\rdata_reg[0]_0 [4]),
        .DPRA5(\rdata_reg[0]_0 [5]),
        .SPO(NLW_mem_reg_128_191_6_6_SPO_UNCONNECTED),
        .WCLK(clk),
        .WE(mem_reg_128_191_0_2_i_1_n_0));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_in_buf/mem" *) 
  (* ram_addr_begin = "128" *) 
  (* ram_addr_end = "191" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "7" *) 
  (* ram_slice_end = "7" *) 
  RAM64X1D mem_reg_128_191_7_7
       (.A0(mem_reg_192_255_7_7_1[0]),
        .A1(mem_reg_192_255_7_7_1[1]),
        .A2(mem_reg_192_255_7_7_1[2]),
        .A3(mem_reg_192_255_7_7_1[3]),
        .A4(mem_reg_192_255_7_7_1[4]),
        .A5(mem_reg_192_255_7_7_1[5]),
        .D(s_axis_tdata[7]),
        .DPO(mem_reg_128_191_7_7_n_0),
        .DPRA0(\rdata_reg[0]_0 [0]),
        .DPRA1(\rdata_reg[0]_0 [1]),
        .DPRA2(\rdata_reg[0]_0 [2]),
        .DPRA3(\rdata_reg[0]_0 [3]),
        .DPRA4(\rdata_reg[0]_0 [4]),
        .DPRA5(\rdata_reg[0]_0 [5]),
        .SPO(NLW_mem_reg_128_191_7_7_SPO_UNCONNECTED),
        .WCLK(clk),
        .WE(mem_reg_128_191_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_in_buf/mem" *) 
  (* ram_addr_begin = "192" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "2" *) 
  RAM64M mem_reg_192_255_0_2
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_7_7_1[5:0]),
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
       (.I0(s_axis_tvalid),
        .I1(mem_reg_192_255_7_7_0[2]),
        .I2(mem_reg_192_255_7_7_1[6]),
        .I3(mem_reg_192_255_7_7_1[7]),
        .O(mem_reg_192_255_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_in_buf/mem" *) 
  (* ram_addr_begin = "192" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "5" *) 
  RAM64M mem_reg_192_255_3_5
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_7_7_1[5:0]),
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
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_in_buf/mem" *) 
  (* ram_addr_begin = "192" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "6" *) 
  RAM64X1D mem_reg_192_255_6_6
       (.A0(mem_reg_192_255_7_7_1[0]),
        .A1(mem_reg_192_255_7_7_1[1]),
        .A2(mem_reg_192_255_7_7_1[2]),
        .A3(mem_reg_192_255_7_7_1[3]),
        .A4(mem_reg_192_255_7_7_1[4]),
        .A5(mem_reg_192_255_7_7_1[5]),
        .D(s_axis_tdata[6]),
        .DPO(mem_reg_192_255_6_6_n_0),
        .DPRA0(\rdata_reg[0]_0 [0]),
        .DPRA1(\rdata_reg[0]_0 [1]),
        .DPRA2(\rdata_reg[0]_0 [2]),
        .DPRA3(\rdata_reg[0]_0 [3]),
        .DPRA4(\rdata_reg[0]_0 [4]),
        .DPRA5(\rdata_reg[0]_0 [5]),
        .SPO(NLW_mem_reg_192_255_6_6_SPO_UNCONNECTED),
        .WCLK(clk),
        .WE(mem_reg_192_255_0_2_i_1_n_0));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_in_buf/mem" *) 
  (* ram_addr_begin = "192" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "7" *) 
  (* ram_slice_end = "7" *) 
  RAM64X1D mem_reg_192_255_7_7
       (.A0(mem_reg_192_255_7_7_1[0]),
        .A1(mem_reg_192_255_7_7_1[1]),
        .A2(mem_reg_192_255_7_7_1[2]),
        .A3(mem_reg_192_255_7_7_1[3]),
        .A4(mem_reg_192_255_7_7_1[4]),
        .A5(mem_reg_192_255_7_7_1[5]),
        .D(s_axis_tdata[7]),
        .DPO(mem_reg_192_255_7_7_n_0),
        .DPRA0(\rdata_reg[0]_0 [0]),
        .DPRA1(\rdata_reg[0]_0 [1]),
        .DPRA2(\rdata_reg[0]_0 [2]),
        .DPRA3(\rdata_reg[0]_0 [3]),
        .DPRA4(\rdata_reg[0]_0 [4]),
        .DPRA5(\rdata_reg[0]_0 [5]),
        .SPO(NLW_mem_reg_192_255_7_7_SPO_UNCONNECTED),
        .WCLK(clk),
        .WE(mem_reg_192_255_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_in_buf/mem" *) 
  (* ram_addr_begin = "64" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "2" *) 
  RAM64M mem_reg_64_127_0_2
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_7_7_1[5:0]),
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
       (.I0(mem_reg_192_255_7_7_1[7]),
        .I1(mem_reg_192_255_7_7_1[6]),
        .I2(mem_reg_192_255_7_7_0[2]),
        .I3(s_axis_tvalid),
        .O(mem_reg_64_127_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_in_buf/mem" *) 
  (* ram_addr_begin = "64" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "5" *) 
  RAM64M mem_reg_64_127_3_5
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_7_7_1[5:0]),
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
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_in_buf/mem" *) 
  (* ram_addr_begin = "64" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "6" *) 
  RAM64X1D mem_reg_64_127_6_6
       (.A0(mem_reg_192_255_7_7_1[0]),
        .A1(mem_reg_192_255_7_7_1[1]),
        .A2(mem_reg_192_255_7_7_1[2]),
        .A3(mem_reg_192_255_7_7_1[3]),
        .A4(mem_reg_192_255_7_7_1[4]),
        .A5(mem_reg_192_255_7_7_1[5]),
        .D(s_axis_tdata[6]),
        .DPO(mem_reg_64_127_6_6_n_0),
        .DPRA0(\rdata_reg[0]_0 [0]),
        .DPRA1(\rdata_reg[0]_0 [1]),
        .DPRA2(\rdata_reg[0]_0 [2]),
        .DPRA3(\rdata_reg[0]_0 [3]),
        .DPRA4(\rdata_reg[0]_0 [4]),
        .DPRA5(\rdata_reg[0]_0 [5]),
        .SPO(NLW_mem_reg_64_127_6_6_SPO_UNCONNECTED),
        .WCLK(clk),
        .WE(mem_reg_64_127_0_2_i_1_n_0));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_in_buf/mem" *) 
  (* ram_addr_begin = "64" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "7" *) 
  (* ram_slice_end = "7" *) 
  RAM64X1D mem_reg_64_127_7_7
       (.A0(mem_reg_192_255_7_7_1[0]),
        .A1(mem_reg_192_255_7_7_1[1]),
        .A2(mem_reg_192_255_7_7_1[2]),
        .A3(mem_reg_192_255_7_7_1[3]),
        .A4(mem_reg_192_255_7_7_1[4]),
        .A5(mem_reg_192_255_7_7_1[5]),
        .D(s_axis_tdata[7]),
        .DPO(mem_reg_64_127_7_7_n_0),
        .DPRA0(\rdata_reg[0]_0 [0]),
        .DPRA1(\rdata_reg[0]_0 [1]),
        .DPRA2(\rdata_reg[0]_0 [2]),
        .DPRA3(\rdata_reg[0]_0 [3]),
        .DPRA4(\rdata_reg[0]_0 [4]),
        .DPRA5(\rdata_reg[0]_0 [5]),
        .SPO(NLW_mem_reg_64_127_7_7_SPO_UNCONNECTED),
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
       (.I0(mem_reg_192_255_6_6_n_0),
        .I1(mem_reg_128_191_6_6_n_0),
        .I2(\rdata_reg[0]_0 [7]),
        .I3(mem_reg_64_127_6_6_n_0),
        .I4(\rdata_reg[0]_0 [6]),
        .I5(mem_reg_0_63_6_6_n_0),
        .O(rdata0[6]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[7]_i_1 
       (.I0(mem_reg_192_255_7_7_n_0),
        .I1(mem_reg_128_191_7_7_n_0),
        .I2(\rdata_reg[0]_0 [7]),
        .I3(mem_reg_64_127_7_7_n_0),
        .I4(\rdata_reg[0]_0 [6]),
        .I5(mem_reg_0_63_7_7_n_0),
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
  LUT2 #(
    .INIT(4'h9)) 
    s_carry__0_i_1
       (.I0(rdata[7]),
        .I1(Q[7]),
        .O(\rdata_reg[7]_0 [3]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry__0_i_2
       (.I0(rdata[6]),
        .I1(Q[6]),
        .O(\rdata_reg[7]_0 [2]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry__0_i_3
       (.I0(rdata[5]),
        .I1(Q[5]),
        .O(\rdata_reg[7]_0 [1]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry__0_i_4
       (.I0(rdata[4]),
        .I1(Q[4]),
        .O(\rdata_reg[7]_0 [0]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry_i_1
       (.I0(rdata[3]),
        .I1(Q[3]),
        .O(S[3]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry_i_2
       (.I0(rdata[2]),
        .I1(Q[2]),
        .O(S[2]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry_i_3
       (.I0(rdata[1]),
        .I1(Q[1]),
        .O(S[1]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry_i_4
       (.I0(rdata[0]),
        .I1(Q[0]),
        .O(S[0]));
  LUT1 #(
    .INIT(2'h1)) 
    \u[12]_i_1 
       (.I0(O),
        .O(\max_q_reg[7] ));
  LUT4 #(
    .INIT(16'h8A88)) 
    v1_i_1
       (.I0(\rdata_reg[7]_1 ),
        .I1(mem_reg_192_255_7_7_0[1]),
        .I2(\rdata_reg[7]_2 ),
        .I3(mem_reg_192_255_7_7_0[0]),
        .O(E));
  CARRY4 zero_reg_i_3
       (.CI(CO),
        .CO({NLW_zero_reg_i_3_CO_UNCONNECTED[3:1],\max_q_reg[7]_0 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_zero_reg_i_3_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,1'b1}));
endmodule

module softmax_max
   (\max_q_reg[3]_0 ,
    max_q,
    \max_q_reg[6]_0 ,
    D,
    \max_q_reg[7]_0 ,
    SR,
    wr_first_reg,
    rdata,
    s_axis_tdata,
    wr_first,
    E,
    clk,
    s_axis_tvalid,
    Q);
  output [0:0]\max_q_reg[3]_0 ;
  output [7:0]max_q;
  output [7:0]\max_q_reg[6]_0 ;
  output [4:0]D;
  output [3:0]\max_q_reg[7]_0 ;
  output [0:0]SR;
  output [0:0]wr_first_reg;
  input [7:0]rdata;
  input [7:0]s_axis_tdata;
  input wr_first;
  input [0:0]E;
  input clk;
  input s_axis_tvalid;
  input [0:0]Q;

  wire [4:0]D;
  wire [0:0]E;
  wire [0:0]Q;
  wire [0:0]SR;
  wire clk;
  wire \ds_a[4]_i_3_n_0 ;
  wire \ds_a[4]_i_4_n_0 ;
  wire \ds_a[4]_i_5_n_0 ;
  wire \k_a[4]_i_3_n_0 ;
  wire \k_a[4]_i_4_n_0 ;
  wire \k_a[4]_i_5_n_0 ;
  wire [7:0]max_q;
  wire \max_q[7]_i_10_n_0 ;
  wire \max_q[7]_i_1_n_0 ;
  wire \max_q[7]_i_3_n_0 ;
  wire \max_q[7]_i_4_n_0 ;
  wire \max_q[7]_i_5_n_0 ;
  wire \max_q[7]_i_6_n_0 ;
  wire \max_q[7]_i_7_n_0 ;
  wire \max_q[7]_i_8_n_0 ;
  wire \max_q[7]_i_9_n_0 ;
  wire [0:0]\max_q_reg[3]_0 ;
  wire [7:0]\max_q_reg[6]_0 ;
  wire [3:0]\max_q_reg[7]_0 ;
  wire \max_q_reg[7]_i_2_n_0 ;
  wire \n[12]_i_2_n_0 ;
  wire \n[12]_i_3_n_0 ;
  wire \n[12]_i_4_n_0 ;
  wire \n[12]_i_5_n_0 ;
  wire \n[8]_i_2_n_0 ;
  wire \n[8]_i_3_n_0 ;
  wire \n[8]_i_4_n_0 ;
  wire \n[8]_i_5_n_0 ;
  wire \n_reg[8]_i_1_n_0 ;
  wire [7:0]rdata;
  wire [7:0]s_axis_tdata;
  wire s_axis_tvalid;
  wire wr_first;
  wire [0:0]wr_first_reg;
  wire [2:0]\NLW_max_q_reg[7]_i_2_CO_UNCONNECTED ;
  wire [3:0]\NLW_max_q_reg[7]_i_2_O_UNCONNECTED ;
  wire [3:0]\NLW_n_reg[12]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_n_reg[8]_i_1_CO_UNCONNECTED ;

  LUT2 #(
    .INIT(4'h6)) 
    \ds_a[0]_i_1 
       (.I0(s_axis_tdata[3]),
        .I1(max_q[3]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT4 #(
    .INIT(16'h4BB4)) 
    \ds_a[1]_i_1 
       (.I0(s_axis_tdata[3]),
        .I1(max_q[3]),
        .I2(max_q[4]),
        .I3(s_axis_tdata[4]),
        .O(D[1]));
  LUT6 #(
    .INIT(64'h2F02D0FDD0FD2F02)) 
    \ds_a[2]_i_1 
       (.I0(max_q[3]),
        .I1(s_axis_tdata[3]),
        .I2(s_axis_tdata[4]),
        .I3(max_q[4]),
        .I4(max_q[5]),
        .I5(s_axis_tdata[5]),
        .O(D[2]));
  LUT4 #(
    .INIT(16'hACCA)) 
    \ds_a[3]_i_1 
       (.I0(\ds_a[4]_i_4_n_0 ),
        .I1(\ds_a[4]_i_5_n_0 ),
        .I2(s_axis_tdata[6]),
        .I3(max_q[6]),
        .O(D[3]));
  LUT5 #(
    .INIT(32'hEFAE0000)) 
    \ds_a[4]_i_1 
       (.I0(wr_first),
        .I1(\ds_a[4]_i_3_n_0 ),
        .I2(max_q[7]),
        .I3(s_axis_tdata[7]),
        .I4(E),
        .O(SR));
  LUT6 #(
    .INIT(64'hACCA0FF0F00FACCA)) 
    \ds_a[4]_i_2 
       (.I0(\ds_a[4]_i_4_n_0 ),
        .I1(\ds_a[4]_i_5_n_0 ),
        .I2(s_axis_tdata[7]),
        .I3(max_q[7]),
        .I4(max_q[6]),
        .I5(s_axis_tdata[6]),
        .O(D[4]));
  LUT3 #(
    .INIT(8'h8E)) 
    \ds_a[4]_i_3 
       (.I0(\k_a[4]_i_5_n_0 ),
        .I1(max_q[6]),
        .I2(s_axis_tdata[6]),
        .O(\ds_a[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h4F040F00FF0F4F04)) 
    \ds_a[4]_i_4 
       (.I0(s_axis_tdata[3]),
        .I1(max_q[3]),
        .I2(s_axis_tdata[5]),
        .I3(max_q[5]),
        .I4(max_q[4]),
        .I5(s_axis_tdata[4]),
        .O(\ds_a[4]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hB0FB0000FFFFB0FB)) 
    \ds_a[4]_i_5 
       (.I0(s_axis_tdata[3]),
        .I1(max_q[3]),
        .I2(s_axis_tdata[4]),
        .I3(max_q[4]),
        .I4(s_axis_tdata[5]),
        .I5(max_q[5]),
        .O(\ds_a[4]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h4F04B0FBB0FB4F04)) 
    \g_on.k1[2]_i_1 
       (.I0(max_q[3]),
        .I1(rdata[3]),
        .I2(max_q[4]),
        .I3(rdata[4]),
        .I4(rdata[5]),
        .I5(max_q[5]),
        .O(\max_q_reg[3]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT4 #(
    .INIT(16'h4BB4)) 
    \k_a[1]_i_1 
       (.I0(max_q[3]),
        .I1(s_axis_tdata[3]),
        .I2(max_q[4]),
        .I3(s_axis_tdata[4]),
        .O(\max_q_reg[7]_0 [0]));
  LUT6 #(
    .INIT(64'h40F4BF0BBF0B40F4)) 
    \k_a[2]_i_1 
       (.I0(max_q[3]),
        .I1(s_axis_tdata[3]),
        .I2(s_axis_tdata[4]),
        .I3(max_q[4]),
        .I4(max_q[5]),
        .I5(s_axis_tdata[5]),
        .O(\max_q_reg[7]_0 [1]));
  LUT4 #(
    .INIT(16'hACCA)) 
    \k_a[3]_i_1 
       (.I0(\k_a[4]_i_4_n_0 ),
        .I1(\k_a[4]_i_5_n_0 ),
        .I2(s_axis_tdata[6]),
        .I3(max_q[6]),
        .O(\max_q_reg[7]_0 [2]));
  LUT5 #(
    .INIT(32'hEFAE0000)) 
    \k_a[4]_i_1 
       (.I0(wr_first),
        .I1(\k_a[4]_i_3_n_0 ),
        .I2(s_axis_tdata[7]),
        .I3(max_q[7]),
        .I4(E),
        .O(wr_first_reg));
  LUT6 #(
    .INIT(64'hBE82C3C33C3CBE82)) 
    \k_a[4]_i_2 
       (.I0(\k_a[4]_i_4_n_0 ),
        .I1(max_q[7]),
        .I2(s_axis_tdata[7]),
        .I3(\k_a[4]_i_5_n_0 ),
        .I4(max_q[6]),
        .I5(s_axis_tdata[6]),
        .O(\max_q_reg[7]_0 [3]));
  LUT3 #(
    .INIT(8'h8E)) 
    \k_a[4]_i_3 
       (.I0(\k_a[4]_i_4_n_0 ),
        .I1(s_axis_tdata[6]),
        .I2(max_q[6]),
        .O(\k_a[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h40F40000FFFF40F4)) 
    \k_a[4]_i_4 
       (.I0(max_q[3]),
        .I1(s_axis_tdata[3]),
        .I2(s_axis_tdata[4]),
        .I3(max_q[4]),
        .I4(s_axis_tdata[5]),
        .I5(max_q[5]),
        .O(\k_a[4]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hBF0B0F00FF0FBF0B)) 
    \k_a[4]_i_5 
       (.I0(max_q[3]),
        .I1(s_axis_tdata[3]),
        .I2(s_axis_tdata[5]),
        .I3(max_q[5]),
        .I4(max_q[4]),
        .I5(s_axis_tdata[4]),
        .O(\k_a[4]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8880)) 
    \max_q[7]_i_1 
       (.I0(s_axis_tvalid),
        .I1(Q),
        .I2(\max_q_reg[7]_i_2_n_0 ),
        .I3(wr_first),
        .O(\max_q[7]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \max_q[7]_i_10 
       (.I0(s_axis_tdata[0]),
        .I1(max_q[0]),
        .I2(s_axis_tdata[1]),
        .I3(max_q[1]),
        .O(\max_q[7]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h2F02)) 
    \max_q[7]_i_3 
       (.I0(s_axis_tdata[6]),
        .I1(max_q[6]),
        .I2(s_axis_tdata[7]),
        .I3(max_q[7]),
        .O(\max_q[7]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2F02)) 
    \max_q[7]_i_4 
       (.I0(s_axis_tdata[4]),
        .I1(max_q[4]),
        .I2(max_q[5]),
        .I3(s_axis_tdata[5]),
        .O(\max_q[7]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h2F02)) 
    \max_q[7]_i_5 
       (.I0(s_axis_tdata[2]),
        .I1(max_q[2]),
        .I2(max_q[3]),
        .I3(s_axis_tdata[3]),
        .O(\max_q[7]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h2F02)) 
    \max_q[7]_i_6 
       (.I0(s_axis_tdata[0]),
        .I1(max_q[0]),
        .I2(max_q[1]),
        .I3(s_axis_tdata[1]),
        .O(\max_q[7]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \max_q[7]_i_7 
       (.I0(s_axis_tdata[6]),
        .I1(max_q[6]),
        .I2(max_q[7]),
        .I3(s_axis_tdata[7]),
        .O(\max_q[7]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \max_q[7]_i_8 
       (.I0(s_axis_tdata[4]),
        .I1(max_q[4]),
        .I2(s_axis_tdata[5]),
        .I3(max_q[5]),
        .O(\max_q[7]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \max_q[7]_i_9 
       (.I0(s_axis_tdata[2]),
        .I1(max_q[2]),
        .I2(s_axis_tdata[3]),
        .I3(max_q[3]),
        .O(\max_q[7]_i_9_n_0 ));
  FDRE \max_q_reg[0] 
       (.C(clk),
        .CE(\max_q[7]_i_1_n_0 ),
        .D(s_axis_tdata[0]),
        .Q(max_q[0]),
        .R(1'b0));
  FDRE \max_q_reg[1] 
       (.C(clk),
        .CE(\max_q[7]_i_1_n_0 ),
        .D(s_axis_tdata[1]),
        .Q(max_q[1]),
        .R(1'b0));
  FDRE \max_q_reg[2] 
       (.C(clk),
        .CE(\max_q[7]_i_1_n_0 ),
        .D(s_axis_tdata[2]),
        .Q(max_q[2]),
        .R(1'b0));
  FDRE \max_q_reg[3] 
       (.C(clk),
        .CE(\max_q[7]_i_1_n_0 ),
        .D(s_axis_tdata[3]),
        .Q(max_q[3]),
        .R(1'b0));
  FDRE \max_q_reg[4] 
       (.C(clk),
        .CE(\max_q[7]_i_1_n_0 ),
        .D(s_axis_tdata[4]),
        .Q(max_q[4]),
        .R(1'b0));
  FDRE \max_q_reg[5] 
       (.C(clk),
        .CE(\max_q[7]_i_1_n_0 ),
        .D(s_axis_tdata[5]),
        .Q(max_q[5]),
        .R(1'b0));
  FDRE \max_q_reg[6] 
       (.C(clk),
        .CE(\max_q[7]_i_1_n_0 ),
        .D(s_axis_tdata[6]),
        .Q(max_q[6]),
        .R(1'b0));
  FDRE \max_q_reg[7] 
       (.C(clk),
        .CE(\max_q[7]_i_1_n_0 ),
        .D(s_axis_tdata[7]),
        .Q(max_q[7]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \max_q_reg[7]_i_2 
       (.CI(1'b0),
        .CO({\max_q_reg[7]_i_2_n_0 ,\NLW_max_q_reg[7]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\max_q[7]_i_3_n_0 ,\max_q[7]_i_4_n_0 ,\max_q[7]_i_5_n_0 ,\max_q[7]_i_6_n_0 }),
        .O(\NLW_max_q_reg[7]_i_2_O_UNCONNECTED [3:0]),
        .S({\max_q[7]_i_7_n_0 ,\max_q[7]_i_8_n_0 ,\max_q[7]_i_9_n_0 ,\max_q[7]_i_10_n_0 }));
  LUT2 #(
    .INIT(4'h9)) 
    \n[12]_i_2 
       (.I0(max_q[7]),
        .I1(rdata[7]),
        .O(\n[12]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \n[12]_i_3 
       (.I0(max_q[6]),
        .I1(rdata[6]),
        .O(\n[12]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \n[12]_i_4 
       (.I0(max_q[5]),
        .I1(rdata[5]),
        .O(\n[12]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \n[12]_i_5 
       (.I0(max_q[4]),
        .I1(rdata[4]),
        .O(\n[12]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \n[8]_i_2 
       (.I0(max_q[3]),
        .I1(rdata[3]),
        .O(\n[8]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \n[8]_i_3 
       (.I0(max_q[2]),
        .I1(rdata[2]),
        .O(\n[8]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \n[8]_i_4 
       (.I0(max_q[1]),
        .I1(rdata[1]),
        .O(\n[8]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \n[8]_i_5 
       (.I0(max_q[0]),
        .I1(rdata[0]),
        .O(\n[8]_i_5_n_0 ));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \n_reg[12]_i_1 
       (.CI(\n_reg[8]_i_1_n_0 ),
        .CO(\NLW_n_reg[12]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,max_q[6:4]}),
        .O(\max_q_reg[6]_0 [7:4]),
        .S({\n[12]_i_2_n_0 ,\n[12]_i_3_n_0 ,\n[12]_i_4_n_0 ,\n[12]_i_5_n_0 }));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \n_reg[8]_i_1 
       (.CI(1'b0),
        .CO({\n_reg[8]_i_1_n_0 ,\NLW_n_reg[8]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b1),
        .DI(max_q[3:0]),
        .O(\max_q_reg[6]_0 [3:0]),
        .S({\n[8]_i_2_n_0 ,\n[8]_i_3_n_0 ,\n[8]_i_4_n_0 ,\n[8]_i_5_n_0 }));
endmodule

module softmax_mul25
   (p_hi_reg_0,
    in10,
    SS,
    clk,
    mul_b,
    out,
    E,
    Q,
    \c1_reg[24]_0 );
  output [24:0]p_hi_reg_0;
  output [23:0]in10;
  output [0:0]SS;
  input clk;
  input [24:0]mul_b;
  input [23:0]out;
  input [0:0]E;
  input [0:0]Q;
  input [7:0]\c1_reg[24]_0 ;

  wire [0:0]E;
  wire [0:0]Q;
  wire [0:0]SS;
  wire [31:0]c1;
  wire [7:0]\c1_reg[24]_0 ;
  wire clk;
  wire [23:0]in10;
  wire [24:0]mul_b;
  wire \mul_b[12]_i_3_n_0 ;
  wire \mul_b[12]_i_4_n_0 ;
  wire \mul_b[12]_i_5_n_0 ;
  wire \mul_b[12]_i_6_n_0 ;
  wire \mul_b[16]_i_3_n_0 ;
  wire \mul_b[16]_i_4_n_0 ;
  wire \mul_b[16]_i_5_n_0 ;
  wire \mul_b[16]_i_6_n_0 ;
  wire \mul_b[20]_i_3_n_0 ;
  wire \mul_b[20]_i_4_n_0 ;
  wire \mul_b[20]_i_5_n_0 ;
  wire \mul_b[20]_i_6_n_0 ;
  wire \mul_b[24]_i_4_n_0 ;
  wire \mul_b[24]_i_5_n_0 ;
  wire \mul_b[24]_i_6_n_0 ;
  wire \mul_b[4]_i_3_n_0 ;
  wire \mul_b[4]_i_4_n_0 ;
  wire \mul_b[4]_i_5_n_0 ;
  wire \mul_b[4]_i_6_n_0 ;
  wire \mul_b[4]_i_7_n_0 ;
  wire \mul_b[8]_i_3_n_0 ;
  wire \mul_b[8]_i_4_n_0 ;
  wire \mul_b[8]_i_5_n_0 ;
  wire \mul_b[8]_i_6_n_0 ;
  wire \mul_b_reg[12]_i_2_n_0 ;
  wire \mul_b_reg[16]_i_2_n_0 ;
  wire \mul_b_reg[20]_i_2_n_0 ;
  wire \mul_b_reg[4]_i_2_n_0 ;
  wire \mul_b_reg[8]_i_2_n_0 ;
  wire [49:17]mul_p;
  wire [23:0]out;
  wire [24:0]p_hi_reg_0;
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
  wire sat_i_2_n_0;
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

  FDRE \c1_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[0]),
        .Q(c1[0]),
        .R(1'b0));
  FDRE \c1_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[10]),
        .Q(c1[10]),
        .R(1'b0));
  FDRE \c1_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[11]),
        .Q(c1[11]),
        .R(1'b0));
  FDRE \c1_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[12]),
        .Q(c1[12]),
        .R(1'b0));
  FDRE \c1_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[13]),
        .Q(c1[13]),
        .R(1'b0));
  FDRE \c1_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[14]),
        .Q(c1[14]),
        .R(1'b0));
  FDRE \c1_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[15]),
        .Q(c1[15]),
        .R(1'b0));
  FDRE \c1_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[16]),
        .Q(c1[16]),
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
  FDRE \c1_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[1]),
        .Q(c1[1]),
        .R(1'b0));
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
  FDRE \c1_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[2]),
        .Q(c1[2]),
        .R(1'b0));
  FDRE \c1_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .D(Q),
        .Q(c1[31]),
        .R(1'b0));
  FDRE \c1_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[3]),
        .Q(c1[3]),
        .R(1'b0));
  FDRE \c1_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[4]),
        .Q(c1[4]),
        .R(1'b0));
  FDRE \c1_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[5]),
        .Q(c1[5]),
        .R(1'b0));
  FDRE \c1_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[6]),
        .Q(c1[6]),
        .R(1'b0));
  FDRE \c1_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[7]),
        .Q(c1[7]),
        .R(1'b0));
  FDRE \c1_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[8]),
        .Q(c1[8]),
        .R(1'b0));
  FDRE \c1_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[9]),
        .Q(c1[9]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[12]_i_3 
       (.I0(p_hi_reg_0[5]),
        .O(\mul_b[12]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[12]_i_4 
       (.I0(p_hi_reg_0[4]),
        .O(\mul_b[12]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[12]_i_5 
       (.I0(p_hi_reg_0[3]),
        .O(\mul_b[12]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[12]_i_6 
       (.I0(p_hi_reg_0[2]),
        .O(\mul_b[12]_i_6_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[16]_i_3 
       (.I0(p_hi_reg_0[9]),
        .O(\mul_b[16]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[16]_i_4 
       (.I0(p_hi_reg_0[8]),
        .O(\mul_b[16]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[16]_i_5 
       (.I0(p_hi_reg_0[7]),
        .O(\mul_b[16]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[16]_i_6 
       (.I0(p_hi_reg_0[6]),
        .O(\mul_b[16]_i_6_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[20]_i_3 
       (.I0(p_hi_reg_0[13]),
        .O(\mul_b[20]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[20]_i_4 
       (.I0(p_hi_reg_0[12]),
        .O(\mul_b[20]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[20]_i_5 
       (.I0(p_hi_reg_0[11]),
        .O(\mul_b[20]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[20]_i_6 
       (.I0(p_hi_reg_0[10]),
        .O(\mul_b[20]_i_6_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[24]_i_4 
       (.I0(p_hi_reg_0[16]),
        .O(\mul_b[24]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[24]_i_5 
       (.I0(p_hi_reg_0[15]),
        .O(\mul_b[24]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[24]_i_6 
       (.I0(p_hi_reg_0[14]),
        .O(\mul_b[24]_i_6_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[4]_i_3 
       (.I0(p_hi_reg_0[0]),
        .O(\mul_b[4]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[4]_i_4 
       (.I0(mul_p[20]),
        .O(\mul_b[4]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[4]_i_5 
       (.I0(mul_p[19]),
        .O(\mul_b[4]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[4]_i_6 
       (.I0(mul_p[18]),
        .O(\mul_b[4]_i_6_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[4]_i_7 
       (.I0(mul_p[17]),
        .O(\mul_b[4]_i_7_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[8]_i_3 
       (.I0(p_hi_reg_0[1]),
        .O(\mul_b[8]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[8]_i_4 
       (.I0(mul_p[23]),
        .O(\mul_b[8]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[8]_i_5 
       (.I0(mul_p[22]),
        .O(\mul_b[8]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[8]_i_6 
       (.I0(mul_p[21]),
        .O(\mul_b[8]_i_6_n_0 ));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \mul_b_reg[12]_i_2 
       (.CI(\mul_b_reg[8]_i_2_n_0 ),
        .CO({\mul_b_reg[12]_i_2_n_0 ,\NLW_mul_b_reg[12]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in10[11:8]),
        .S({\mul_b[12]_i_3_n_0 ,\mul_b[12]_i_4_n_0 ,\mul_b[12]_i_5_n_0 ,\mul_b[12]_i_6_n_0 }));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \mul_b_reg[16]_i_2 
       (.CI(\mul_b_reg[12]_i_2_n_0 ),
        .CO({\mul_b_reg[16]_i_2_n_0 ,\NLW_mul_b_reg[16]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in10[15:12]),
        .S({\mul_b[16]_i_3_n_0 ,\mul_b[16]_i_4_n_0 ,\mul_b[16]_i_5_n_0 ,\mul_b[16]_i_6_n_0 }));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \mul_b_reg[20]_i_2 
       (.CI(\mul_b_reg[16]_i_2_n_0 ),
        .CO({\mul_b_reg[20]_i_2_n_0 ,\NLW_mul_b_reg[20]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in10[19:16]),
        .S({\mul_b[20]_i_3_n_0 ,\mul_b[20]_i_4_n_0 ,\mul_b[20]_i_5_n_0 ,\mul_b[20]_i_6_n_0 }));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \mul_b_reg[24]_i_3 
       (.CI(\mul_b_reg[20]_i_2_n_0 ),
        .CO(\NLW_mul_b_reg[24]_i_3_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in10[23:20]),
        .S({p_hi_reg_0[17],\mul_b[24]_i_4_n_0 ,\mul_b[24]_i_5_n_0 ,\mul_b[24]_i_6_n_0 }));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \mul_b_reg[4]_i_2 
       (.CI(1'b0),
        .CO({\mul_b_reg[4]_i_2_n_0 ,\NLW_mul_b_reg[4]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(\mul_b[4]_i_3_n_0 ),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in10[3:0]),
        .S({\mul_b[4]_i_4_n_0 ,\mul_b[4]_i_5_n_0 ,\mul_b[4]_i_6_n_0 ,\mul_b[4]_i_7_n_0 }));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \mul_b_reg[8]_i_2 
       (.CI(\mul_b_reg[4]_i_2_n_0 ),
        .CO({\mul_b_reg[8]_i_2_n_0 ,\NLW_mul_b_reg[8]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in10[7:4]),
        .S({\mul_b[8]_i_3_n_0 ,\mul_b[8]_i_4_n_0 ,\mul_b[8]_i_5_n_0 ,\mul_b[8]_i_6_n_0 }));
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
    .PREG(1),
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,mul_b[24:17]}),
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
        .CEP(1'b1),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_p_hi_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b1,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_p_hi_reg_OVERFLOW_UNCONNECTED),
        .P({NLW_p_hi_reg_P_UNCONNECTED[47:33],mul_p[49:48],p_hi_reg_0[24:1],mul_p[23:17]}),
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
        .Q(p_hi_reg_0[0]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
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
        .B({1'b0,mul_b[16:0]}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_p_lo_reg_BCOUT_UNCONNECTED[17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,c1[31],1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,c1[24:0]}),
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
  LUT6 #(
    .INIT(64'hFFFFFFFE00000000)) 
    sat_i_1
       (.I0(mul_p[49]),
        .I1(p_hi_reg_0[24]),
        .I2(sat_i_2_n_0),
        .I3(p_hi_reg_0[23]),
        .I4(mul_p[48]),
        .I5(E),
        .O(SS));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    sat_i_2
       (.I0(p_hi_reg_0[22]),
        .I1(p_hi_reg_0[20]),
        .I2(p_hi_reg_0[18]),
        .I3(p_hi_reg_0[17]),
        .I4(p_hi_reg_0[19]),
        .I5(p_hi_reg_0[21]),
        .O(sat_i_2_n_0));
endmodule

module softmax_online_acc
   (E,
    on_q_reg,
    \s20_reg[28]_0 ,
    guard,
    \s20_reg[28]_1 ,
    \s20_reg[27]_0 ,
    \acc_reg[16] ,
    p_0_in,
    clk,
    wr_first,
    on_q,
    Q,
    \FSM_onehot_state_reg[0] ,
    s_axis_tvalid,
    out,
    SR,
    D,
    \k_a_reg[4]_0 ,
    \k_a_reg[4]_1 ,
    s_axis_tdata);
  output [0:0]E;
  output on_q_reg;
  output [23:0]\s20_reg[28]_0 ;
  output guard;
  output [3:0]\s20_reg[28]_1 ;
  output [5:0]\s20_reg[27]_0 ;
  output [0:0]\acc_reg[16] ;
  input p_0_in;
  input clk;
  input wr_first;
  input on_q;
  input [2:0]Q;
  input \FSM_onehot_state_reg[0] ;
  input s_axis_tvalid;
  input [24:0]out;
  input [0:0]SR;
  input [4:0]D;
  input [0:0]\k_a_reg[4]_0 ;
  input [3:0]\k_a_reg[4]_1 ;
  input [2:0]s_axis_tdata;

  wire [4:0]D;
  wire [0:0]E;
  wire \FSM_onehot_state_reg[0] ;
  wire [2:0]Q;
  wire [0:0]SR;
  wire [0:0]\acc_reg[16] ;
  wire [16:16]acc_sel;
  wire clk;
  wire clr_a;
  wire clr_b;
  wire \ds_a_reg_n_0_[0] ;
  wire \ds_a_reg_n_0_[1] ;
  wire \ds_a_reg_n_0_[2] ;
  wire \ds_a_reg_n_0_[3] ;
  wire \ds_a_reg_n_0_[4] ;
  wire [4:0]ds_b;
  wire guard;
  wire \idx_r[0]_i_2_n_0 ;
  wire \idx_r[0]_i_3_n_0 ;
  wire \idx_r[0]_i_4_n_0 ;
  wire \idx_r[0]_i_5_n_0 ;
  wire \idx_r[0]_i_6_n_0 ;
  wire \idx_r[0]_i_7_n_0 ;
  wire \idx_r[0]_i_8_n_0 ;
  wire \idx_r[1]_i_10_n_0 ;
  wire \idx_r[1]_i_2_n_0 ;
  wire \idx_r[1]_i_3_n_0 ;
  wire \idx_r[1]_i_4_n_0 ;
  wire \idx_r[1]_i_5_n_0 ;
  wire \idx_r[1]_i_6_n_0 ;
  wire \idx_r[1]_i_7_n_0 ;
  wire \idx_r[1]_i_8_n_0 ;
  wire \idx_r[1]_i_9_n_0 ;
  wire \idx_r[2]_i_10_n_0 ;
  wire \idx_r[2]_i_11_n_0 ;
  wire \idx_r[2]_i_12_n_0 ;
  wire \idx_r[2]_i_2_n_0 ;
  wire \idx_r[2]_i_3_n_0 ;
  wire \idx_r[2]_i_4_n_0 ;
  wire \idx_r[2]_i_5_n_0 ;
  wire \idx_r[2]_i_6_n_0 ;
  wire \idx_r[2]_i_7_n_0 ;
  wire \idx_r[2]_i_8_n_0 ;
  wire \idx_r[2]_i_9_n_0 ;
  wire \idx_r[3]_i_2_n_0 ;
  wire \idx_r[3]_i_3_n_0 ;
  wire \idx_r[3]_i_4_n_0 ;
  wire \idx_r[3]_i_5_n_0 ;
  wire \idx_r[3]_i_6_n_0 ;
  wire \idx_r[3]_i_7_n_0 ;
  wire \idx_r[3]_i_8_n_0 ;
  wire \idx_r[4]_i_2_n_0 ;
  wire \idx_r[4]_i_3_n_0 ;
  wire \idx_r[4]_i_4_n_0 ;
  wire \idx_r[4]_i_5_n_0 ;
  wire \idx_r[4]_i_6_n_0 ;
  wire \idx_r[4]_i_7_n_0 ;
  wire \idx_r[5]_i_2_n_0 ;
  wire \idx_r[5]_i_3_n_0 ;
  wire \idx_r[5]_i_4_n_0 ;
  wire \idx_r[5]_i_5_n_0 ;
  wire [0:0]\k_a_reg[4]_0 ;
  wire [3:0]\k_a_reg[4]_1 ;
  wire \k_a_reg_n_0_[0] ;
  wire \k_a_reg_n_0_[1] ;
  wire \k_a_reg_n_0_[2] ;
  wire \k_a_reg_n_0_[3] ;
  wire \k_a_reg_n_0_[4] ;
  wire \k_r[0]_i_2_n_0 ;
  wire \k_r[0]_i_3_n_0 ;
  wire \k_r[0]_i_4_n_0 ;
  wire \k_r[0]_i_5_n_0 ;
  wire \k_r[0]_i_6_n_0 ;
  wire \k_r[1]_i_2_n_0 ;
  wire \k_r[1]_i_3_n_0 ;
  wire \k_r[1]_i_4_n_0 ;
  wire \k_r[1]_i_5_n_0 ;
  wire \k_r[2]_i_10_n_0 ;
  wire \k_r[2]_i_11_n_0 ;
  wire \k_r[2]_i_12_n_0 ;
  wire \k_r[2]_i_13_n_0 ;
  wire \k_r[2]_i_2_n_0 ;
  wire \k_r[2]_i_3_n_0 ;
  wire \k_r[2]_i_4_n_0 ;
  wire \k_r[2]_i_5_n_0 ;
  wire \k_r[2]_i_6_n_0 ;
  wire \k_r[2]_i_7_n_0 ;
  wire \k_r[2]_i_8_n_0 ;
  wire \k_r[2]_i_9_n_0 ;
  wire \k_r[3]_i_3_n_0 ;
  wire \k_r[3]_i_4_n_0 ;
  wire \k_r[3]_i_5_n_0 ;
  wire \k_r[3]_i_6_n_0 ;
  wire [2:0]lo_a;
  wire on_q;
  wire on_q_reg;
  wire [28:4]on_s20;
  wire [24:0]out;
  wire p_0_in;
  wire [28:21]s201;
  wire \s20[11]_i_10_n_0 ;
  wire \s20[11]_i_11_n_0 ;
  wire \s20[11]_i_12_n_0 ;
  wire \s20[11]_i_13_n_0 ;
  wire \s20[11]_i_14_n_0 ;
  wire \s20[11]_i_2_n_0 ;
  wire \s20[11]_i_3_n_0 ;
  wire \s20[11]_i_4_n_0 ;
  wire \s20[11]_i_5_n_0 ;
  wire \s20[11]_i_6_n_0 ;
  wire \s20[11]_i_7_n_0 ;
  wire \s20[11]_i_8_n_0 ;
  wire \s20[11]_i_9_n_0 ;
  wire \s20[15]_i_10_n_0 ;
  wire \s20[15]_i_11_n_0 ;
  wire \s20[15]_i_12_n_0 ;
  wire \s20[15]_i_13_n_0 ;
  wire \s20[15]_i_14_n_0 ;
  wire \s20[15]_i_15_n_0 ;
  wire \s20[15]_i_16_n_0 ;
  wire \s20[15]_i_2_n_0 ;
  wire \s20[15]_i_3_n_0 ;
  wire \s20[15]_i_4_n_0 ;
  wire \s20[15]_i_5_n_0 ;
  wire \s20[15]_i_6_n_0 ;
  wire \s20[15]_i_7_n_0 ;
  wire \s20[15]_i_8_n_0 ;
  wire \s20[15]_i_9_n_0 ;
  wire \s20[19]_i_10_n_0 ;
  wire \s20[19]_i_11_n_0 ;
  wire \s20[19]_i_12_n_0 ;
  wire \s20[19]_i_13_n_0 ;
  wire \s20[19]_i_14_n_0 ;
  wire \s20[19]_i_2_n_0 ;
  wire \s20[19]_i_3_n_0 ;
  wire \s20[19]_i_4_n_0 ;
  wire \s20[19]_i_5_n_0 ;
  wire \s20[19]_i_6_n_0 ;
  wire \s20[19]_i_7_n_0 ;
  wire \s20[19]_i_8_n_0 ;
  wire \s20[19]_i_9_n_0 ;
  wire \s20[23]_i_10_n_0 ;
  wire \s20[23]_i_11_n_0 ;
  wire \s20[23]_i_12_n_0 ;
  wire \s20[23]_i_13_n_0 ;
  wire \s20[23]_i_5_n_0 ;
  wire \s20[23]_i_6_n_0 ;
  wire \s20[23]_i_7_n_0 ;
  wire \s20[23]_i_8_n_0 ;
  wire \s20[23]_i_9_n_0 ;
  wire \s20[27]_i_10_n_0 ;
  wire \s20[27]_i_6_n_0 ;
  wire \s20[27]_i_7_n_0 ;
  wire \s20[27]_i_8_n_0 ;
  wire \s20[27]_i_9_n_0 ;
  wire \s20[28]_i_3_n_0 ;
  wire \s20[3]_i_10_n_0 ;
  wire \s20[3]_i_11_n_0 ;
  wire \s20[3]_i_12_n_0 ;
  wire \s20[3]_i_13_n_0 ;
  wire \s20[3]_i_2_n_0 ;
  wire \s20[3]_i_3_n_0 ;
  wire \s20[3]_i_4_n_0 ;
  wire \s20[3]_i_5_n_0 ;
  wire \s20[3]_i_6_n_0 ;
  wire \s20[3]_i_7_n_0 ;
  wire \s20[3]_i_8_n_0 ;
  wire \s20[3]_i_9_n_0 ;
  wire \s20[7]_i_10_n_0 ;
  wire \s20[7]_i_11_n_0 ;
  wire \s20[7]_i_12_n_0 ;
  wire \s20[7]_i_13_n_0 ;
  wire \s20[7]_i_14_n_0 ;
  wire \s20[7]_i_15_n_0 ;
  wire \s20[7]_i_16_n_0 ;
  wire \s20[7]_i_2_n_0 ;
  wire \s20[7]_i_3_n_0 ;
  wire \s20[7]_i_4_n_0 ;
  wire \s20[7]_i_5_n_0 ;
  wire \s20[7]_i_6_n_0 ;
  wire \s20[7]_i_7_n_0 ;
  wire \s20[7]_i_8_n_0 ;
  wire \s20[7]_i_9_n_0 ;
  wire \s20_reg[11]_i_1_n_0 ;
  wire \s20_reg[11]_i_1_n_4 ;
  wire \s20_reg[11]_i_1_n_5 ;
  wire \s20_reg[11]_i_1_n_6 ;
  wire \s20_reg[11]_i_1_n_7 ;
  wire \s20_reg[15]_i_1_n_0 ;
  wire \s20_reg[15]_i_1_n_4 ;
  wire \s20_reg[15]_i_1_n_5 ;
  wire \s20_reg[15]_i_1_n_6 ;
  wire \s20_reg[15]_i_1_n_7 ;
  wire \s20_reg[19]_i_1_n_0 ;
  wire \s20_reg[19]_i_1_n_4 ;
  wire \s20_reg[19]_i_1_n_5 ;
  wire \s20_reg[19]_i_1_n_6 ;
  wire \s20_reg[19]_i_1_n_7 ;
  wire \s20_reg[23]_i_1_n_0 ;
  wire \s20_reg[23]_i_1_n_4 ;
  wire \s20_reg[23]_i_1_n_5 ;
  wire \s20_reg[23]_i_1_n_6 ;
  wire \s20_reg[23]_i_1_n_7 ;
  wire [5:0]\s20_reg[27]_0 ;
  wire \s20_reg[27]_i_1_n_0 ;
  wire \s20_reg[27]_i_1_n_4 ;
  wire \s20_reg[27]_i_1_n_5 ;
  wire \s20_reg[27]_i_1_n_6 ;
  wire \s20_reg[27]_i_1_n_7 ;
  wire [23:0]\s20_reg[28]_0 ;
  wire [3:0]\s20_reg[28]_1 ;
  wire \s20_reg[28]_i_1_n_7 ;
  wire \s20_reg[3]_i_1_n_0 ;
  wire \s20_reg[3]_i_1_n_4 ;
  wire \s20_reg[3]_i_1_n_5 ;
  wire \s20_reg[3]_i_1_n_6 ;
  wire \s20_reg[3]_i_1_n_7 ;
  wire \s20_reg[7]_i_1_n_0 ;
  wire \s20_reg[7]_i_1_n_4 ;
  wire \s20_reg[7]_i_1_n_5 ;
  wire \s20_reg[7]_i_1_n_6 ;
  wire \s20_reg[7]_i_1_n_7 ;
  wire \s20_reg_n_0_[0] ;
  wire \s20_reg_n_0_[1] ;
  wire \s20_reg_n_0_[2] ;
  wire \s20_reg_n_0_[3] ;
  wire [2:0]s_axis_tdata;
  wire s_axis_tvalid;
  wire [20:0]t_b;
  wire \t_b[0]_i_1_n_0 ;
  wire \t_b[0]_i_2_n_0 ;
  wire \t_b[10]_i_1_n_0 ;
  wire \t_b[10]_i_2_n_0 ;
  wire \t_b[11]_i_1_n_0 ;
  wire \t_b[11]_i_2_n_0 ;
  wire \t_b[12]_i_1_n_0 ;
  wire \t_b[12]_i_2_n_0 ;
  wire \t_b[13]_i_1_n_0 ;
  wire \t_b[13]_i_2_n_0 ;
  wire \t_b[14]_i_1_n_0 ;
  wire \t_b[14]_i_2_n_0 ;
  wire \t_b[15]_i_1_n_0 ;
  wire \t_b[15]_i_2_n_0 ;
  wire \t_b[16]_i_1_n_0 ;
  wire \t_b[16]_i_2_n_0 ;
  wire \t_b[16]_i_3_n_0 ;
  wire \t_b[17]_i_1_n_0 ;
  wire \t_b[17]_i_2_n_0 ;
  wire \t_b[18]_i_1_n_0 ;
  wire \t_b[18]_i_2_n_0 ;
  wire \t_b[19]_i_1_n_0 ;
  wire \t_b[19]_i_2_n_0 ;
  wire \t_b[1]_i_1_n_0 ;
  wire \t_b[1]_i_2_n_0 ;
  wire \t_b[20]_i_1_n_0 ;
  wire \t_b[2]_i_1_n_0 ;
  wire \t_b[2]_i_2_n_0 ;
  wire \t_b[3]_i_1_n_0 ;
  wire \t_b[3]_i_2_n_0 ;
  wire \t_b[4]_i_1_n_0 ;
  wire \t_b[4]_i_2_n_0 ;
  wire \t_b[5]_i_1_n_0 ;
  wire \t_b[5]_i_2_n_0 ;
  wire \t_b[6]_i_1_n_0 ;
  wire \t_b[6]_i_2_n_0 ;
  wire \t_b[7]_i_1_n_0 ;
  wire \t_b[7]_i_2_n_0 ;
  wire \t_b[8]_i_1_n_0 ;
  wire \t_b[8]_i_2_n_0 ;
  wire \t_b[9]_i_1_n_0 ;
  wire \t_b[9]_i_2_n_0 ;
  wire v_a;
  wire v_b;
  wire wr_first;
  wire zero_b;
  wire zero_b0_n_0;
  wire [2:0]\NLW_s20_reg[11]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_s20_reg[15]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_s20_reg[19]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_s20_reg[23]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_s20_reg[27]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_s20_reg[28]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_s20_reg[28]_i_1_O_UNCONNECTED ;
  wire [2:0]\NLW_s20_reg[3]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_s20_reg[7]_i_1_CO_UNCONNECTED ;

  LUT6 #(
    .INIT(64'hFFFFFFFFDCDCDCFC)) 
    \FSM_onehot_state[6]_i_3 
       (.I0(on_q),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(v_b),
        .I4(v_a),
        .I5(\FSM_onehot_state_reg[0] ),
        .O(on_q_reg));
  FDRE clr_a_reg
       (.C(clk),
        .CE(E),
        .D(wr_first),
        .Q(clr_a),
        .R(1'b0));
  FDRE clr_b_reg
       (.C(clk),
        .CE(v_a),
        .D(clr_a),
        .Q(clr_b),
        .R(1'b0));
  FDRE \ds_a_reg[0] 
       (.C(clk),
        .CE(E),
        .D(D[0]),
        .Q(\ds_a_reg_n_0_[0] ),
        .R(SR));
  FDRE \ds_a_reg[1] 
       (.C(clk),
        .CE(E),
        .D(D[1]),
        .Q(\ds_a_reg_n_0_[1] ),
        .R(SR));
  FDRE \ds_a_reg[2] 
       (.C(clk),
        .CE(E),
        .D(D[2]),
        .Q(\ds_a_reg_n_0_[2] ),
        .R(SR));
  FDRE \ds_a_reg[3] 
       (.C(clk),
        .CE(E),
        .D(D[3]),
        .Q(\ds_a_reg_n_0_[3] ),
        .R(SR));
  FDRE \ds_a_reg[4] 
       (.C(clk),
        .CE(E),
        .D(D[4]),
        .Q(\ds_a_reg_n_0_[4] ),
        .R(SR));
  FDRE \ds_b_reg[0] 
       (.C(clk),
        .CE(v_a),
        .D(\ds_a_reg_n_0_[0] ),
        .Q(ds_b[0]),
        .R(1'b0));
  FDRE \ds_b_reg[1] 
       (.C(clk),
        .CE(v_a),
        .D(\ds_a_reg_n_0_[1] ),
        .Q(ds_b[1]),
        .R(1'b0));
  FDRE \ds_b_reg[2] 
       (.C(clk),
        .CE(v_a),
        .D(\ds_a_reg_n_0_[2] ),
        .Q(ds_b[2]),
        .R(1'b0));
  FDRE \ds_b_reg[3] 
       (.C(clk),
        .CE(v_a),
        .D(\ds_a_reg_n_0_[3] ),
        .Q(ds_b[3]),
        .R(1'b0));
  FDRE \ds_b_reg[4] 
       (.C(clk),
        .CE(v_a),
        .D(\ds_a_reg_n_0_[4] ),
        .Q(ds_b[4]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h0FDD00DD0FDD0FDD)) 
    \idx_r[0]_i_1 
       (.I0(\idx_r[0]_i_2_n_0 ),
        .I1(\idx_r[0]_i_3_n_0 ),
        .I2(\idx_r[0]_i_4_n_0 ),
        .I3(\k_r[2]_i_3_n_0 ),
        .I4(\idx_r[0]_i_5_n_0 ),
        .I5(\idx_r[2]_i_6_n_0 ),
        .O(\s20_reg[27]_0 [0]));
  LUT6 #(
    .INIT(64'h505030FFFFFF30FF)) 
    \idx_r[0]_i_2 
       (.I0(on_s20[22]),
        .I1(out[18]),
        .I2(\idx_r[3]_i_7_n_0 ),
        .I3(out[24]),
        .I4(on_q),
        .I5(on_s20[28]),
        .O(\idx_r[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00000000AFAAFFCF)) 
    \idx_r[0]_i_3 
       (.I0(\s20_reg[28]_0 [16]),
        .I1(acc_sel),
        .I2(\s20_reg[28]_0 [21]),
        .I3(\k_r[0]_i_4_n_0 ),
        .I4(\s20_reg[28]_0 [22]),
        .I5(\s20_reg[28]_0 [23]),
        .O(\idx_r[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h1001101110011111)) 
    \idx_r[0]_i_4 
       (.I0(\k_r[2]_i_2_n_0 ),
        .I1(\idx_r[0]_i_6_n_0 ),
        .I2(\s20_reg[28]_0 [20]),
        .I3(\s20_reg[28]_0 [19]),
        .I4(\k_r[1]_i_5_n_0 ),
        .I5(\s20_reg[28]_0 [14]),
        .O(\idx_r[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFF0E0000FF0EFF0E)) 
    \idx_r[0]_i_5 
       (.I0(\idx_r[2]_i_8_n_0 ),
        .I1(\s20_reg[28]_0 [11]),
        .I2(\idx_r[0]_i_7_n_0 ),
        .I3(\idx_r[2]_i_10_n_0 ),
        .I4(\idx_r[0]_i_8_n_0 ),
        .I5(\idx_r[2]_i_12_n_0 ),
        .O(\idx_r[0]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'h8F888F8F)) 
    \idx_r[0]_i_6 
       (.I0(\s20_reg[28]_0 [15]),
        .I1(\s20_reg[28]_0 [20]),
        .I2(\k_r[2]_i_10_n_0 ),
        .I3(\s20_reg[28]_0 [13]),
        .I4(\s20_reg[28]_0 [18]),
        .O(\idx_r[0]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h00053305)) 
    \idx_r[0]_i_7 
       (.I0(out[17]),
        .I1(on_s20[21]),
        .I2(out[10]),
        .I3(on_q),
        .I4(on_s20[14]),
        .O(\idx_r[0]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hCCAFFFAF)) 
    \idx_r[0]_i_8 
       (.I0(out[12]),
        .I1(on_s20[16]),
        .I2(out[18]),
        .I3(on_q),
        .I4(on_s20[22]),
        .O(\idx_r[0]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hE0EEE0EEE0EEEEEE)) 
    \idx_r[1]_i_1 
       (.I0(\idx_r[1]_i_2_n_0 ),
        .I1(\idx_r[1]_i_3_n_0 ),
        .I2(\idx_r[1]_i_4_n_0 ),
        .I3(\k_r[2]_i_3_n_0 ),
        .I4(\idx_r[2]_i_6_n_0 ),
        .I5(\idx_r[1]_i_5_n_0 ),
        .O(\s20_reg[27]_0 [1]));
  LUT5 #(
    .INIT(32'hFFFACCFA)) 
    \idx_r[1]_i_10 
       (.I0(out[3]),
        .I1(on_s20[7]),
        .I2(out[0]),
        .I3(on_q),
        .I4(on_s20[4]),
        .O(\idx_r[1]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h00CF00FF00CA00CF)) 
    \idx_r[1]_i_2 
       (.I0(\s20_reg[28]_0 [16]),
        .I1(\s20_reg[28]_0 [17]),
        .I2(\s20_reg[28]_0 [22]),
        .I3(\s20_reg[28]_0 [23]),
        .I4(\s20_reg[28]_0 [21]),
        .I5(\k_r[0]_i_4_n_0 ),
        .O(\idx_r[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hC0AAC000CCAACCAA)) 
    \idx_r[1]_i_3 
       (.I0(out[24]),
        .I1(on_s20[28]),
        .I2(on_s20[23]),
        .I3(on_q),
        .I4(out[19]),
        .I5(\idx_r[3]_i_7_n_0 ),
        .O(\idx_r[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCCCC8C8C000C8C8C)) 
    \idx_r[1]_i_4 
       (.I0(\idx_r[1]_i_6_n_0 ),
        .I1(\idx_r[2]_i_6_n_0 ),
        .I2(\k_r[3]_i_5_n_0 ),
        .I3(\k_r[3]_i_4_n_0 ),
        .I4(\s20_reg[28]_0 [17]),
        .I5(\s20_reg[28]_0 [13]),
        .O(\idx_r[1]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h1003101310031313)) 
    \idx_r[1]_i_5 
       (.I0(acc_sel),
        .I1(\idx_r[1]_i_7_n_0 ),
        .I2(\s20_reg[28]_0 [20]),
        .I3(\s20_reg[28]_0 [19]),
        .I4(\k_r[1]_i_5_n_0 ),
        .I5(\s20_reg[28]_0 [15]),
        .O(\idx_r[1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBFBB8B88BFBB)) 
    \idx_r[1]_i_6 
       (.I0(\s20_reg[28]_0 [12]),
        .I1(\s20_reg[28]_0 [16]),
        .I2(\idx_r[1]_i_8_n_0 ),
        .I3(\k_r[2]_i_6_n_0 ),
        .I4(acc_sel),
        .I5(\s20_reg[28]_0 [11]),
        .O(\idx_r[1]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h0000FFFF000010FF)) 
    \idx_r[1]_i_7 
       (.I0(\k_r[2]_i_9_n_0 ),
        .I1(\idx_r[1]_i_8_n_0 ),
        .I2(\k_r[2]_i_6_n_0 ),
        .I3(\s20_reg[28]_0 [18]),
        .I4(\k_r[2]_i_10_n_0 ),
        .I5(\s20_reg[28]_0 [14]),
        .O(\idx_r[1]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \idx_r[1]_i_8 
       (.I0(\k_r[2]_i_12_n_0 ),
        .I1(\idx_r[1]_i_9_n_0 ),
        .I2(\k_r[2]_i_13_n_0 ),
        .I3(\idx_r[1]_i_10_n_0 ),
        .O(\idx_r[1]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hFFFACCFA)) 
    \idx_r[1]_i_9 
       (.I0(out[7]),
        .I1(on_s20[11]),
        .I2(out[4]),
        .I3(on_q),
        .I4(on_s20[8]),
        .O(\idx_r[1]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h0FDD00DD0FDD0FDD)) 
    \idx_r[2]_i_1 
       (.I0(\idx_r[2]_i_2_n_0 ),
        .I1(\idx_r[2]_i_3_n_0 ),
        .I2(\idx_r[2]_i_4_n_0 ),
        .I3(\k_r[2]_i_3_n_0 ),
        .I4(\idx_r[2]_i_5_n_0 ),
        .I5(\idx_r[2]_i_6_n_0 ),
        .O(\s20_reg[27]_0 [2]));
  LUT6 #(
    .INIT(64'hABABABABABABBBAB)) 
    \idx_r[2]_i_10 
       (.I0(\s20_reg[28]_0 [17]),
        .I1(\s20_reg[28]_0 [16]),
        .I2(acc_sel),
        .I3(\k_r[2]_i_6_n_0 ),
        .I4(\k_r[2]_i_7_n_0 ),
        .I5(\k_r[2]_i_8_n_0 ),
        .O(\idx_r[2]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'hCCAFFFAF)) 
    \idx_r[2]_i_11 
       (.I0(out[14]),
        .I1(on_s20[18]),
        .I2(out[18]),
        .I3(on_q),
        .I4(on_s20[22]),
        .O(\idx_r[2]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFD)) 
    \idx_r[2]_i_12 
       (.I0(\k_r[0]_i_5_n_0 ),
        .I1(\k_r[0]_i_6_n_0 ),
        .I2(\k_r[2]_i_7_n_0 ),
        .I3(\k_r[2]_i_8_n_0 ),
        .I4(\s20_reg[28]_0 [16]),
        .I5(acc_sel),
        .O(\idx_r[2]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h505030FFFFFF30FF)) 
    \idx_r[2]_i_2 
       (.I0(on_s20[24]),
        .I1(out[20]),
        .I2(\idx_r[3]_i_7_n_0 ),
        .I3(out[24]),
        .I4(on_q),
        .I5(on_s20[28]),
        .O(\idx_r[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00CF00FF00CA00CF)) 
    \idx_r[2]_i_3 
       (.I0(\s20_reg[28]_0 [17]),
        .I1(\s20_reg[28]_0 [18]),
        .I2(\s20_reg[28]_0 [22]),
        .I3(\s20_reg[28]_0 [23]),
        .I4(\s20_reg[28]_0 [21]),
        .I5(\k_r[0]_i_4_n_0 ),
        .O(\idx_r[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h4340535043405F5C)) 
    \idx_r[2]_i_4 
       (.I0(\s20_reg[28]_0 [16]),
        .I1(\s20_reg[28]_0 [19]),
        .I2(\s20_reg[28]_0 [20]),
        .I3(\idx_r[2]_i_7_n_0 ),
        .I4(\k_r[1]_i_5_n_0 ),
        .I5(acc_sel),
        .O(\idx_r[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFF0E0000FF0EFF0E)) 
    \idx_r[2]_i_5 
       (.I0(\idx_r[2]_i_8_n_0 ),
        .I1(\s20_reg[28]_0 [13]),
        .I2(\idx_r[2]_i_9_n_0 ),
        .I3(\idx_r[2]_i_10_n_0 ),
        .I4(\idx_r[2]_i_11_n_0 ),
        .I5(\idx_r[2]_i_12_n_0 ),
        .O(\idx_r[2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0000000003000355)) 
    \idx_r[2]_i_6 
       (.I0(out[19]),
        .I1(on_s20[23]),
        .I2(on_s20[24]),
        .I3(on_q),
        .I4(out[20]),
        .I5(\s20_reg[28]_0 [20]),
        .O(\idx_r[2]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h4444444444444404)) 
    \idx_r[2]_i_7 
       (.I0(\s20_reg[28]_0 [15]),
        .I1(\s20_reg[28]_0 [18]),
        .I2(\k_r[2]_i_6_n_0 ),
        .I3(\k_r[2]_i_7_n_0 ),
        .I4(\k_r[2]_i_8_n_0 ),
        .I5(\k_r[2]_i_9_n_0 ),
        .O(\idx_r[2]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h00000100FFFFFFFF)) 
    \idx_r[2]_i_8 
       (.I0(\k_r[2]_i_8_n_0 ),
        .I1(\k_r[2]_i_7_n_0 ),
        .I2(\k_r[0]_i_6_n_0 ),
        .I3(\k_r[0]_i_5_n_0 ),
        .I4(acc_sel),
        .I5(\s20_reg[28]_0 [16]),
        .O(\idx_r[2]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'h00053305)) 
    \idx_r[2]_i_9 
       (.I0(out[17]),
        .I1(on_s20[21]),
        .I2(out[12]),
        .I3(on_q),
        .I4(on_s20[16]),
        .O(\idx_r[2]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hF0FFDDDD0000DDDD)) 
    \idx_r[3]_i_1 
       (.I0(\idx_r[3]_i_2_n_0 ),
        .I1(\idx_r[3]_i_3_n_0 ),
        .I2(\idx_r[3]_i_4_n_0 ),
        .I3(\idx_r[3]_i_5_n_0 ),
        .I4(\k_r[2]_i_3_n_0 ),
        .I5(\idx_r[3]_i_6_n_0 ),
        .O(\s20_reg[27]_0 [3]));
  LUT6 #(
    .INIT(64'h505030FFFFFF30FF)) 
    \idx_r[3]_i_2 
       (.I0(on_s20[25]),
        .I1(out[21]),
        .I2(\idx_r[3]_i_7_n_0 ),
        .I3(out[24]),
        .I4(on_q),
        .I5(on_s20[28]),
        .O(\idx_r[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00CF00FF00CA00CF)) 
    \idx_r[3]_i_3 
       (.I0(\s20_reg[28]_0 [18]),
        .I1(\s20_reg[28]_0 [19]),
        .I2(\s20_reg[28]_0 [22]),
        .I3(\s20_reg[28]_0 [23]),
        .I4(\s20_reg[28]_0 [21]),
        .I5(\k_r[0]_i_4_n_0 ),
        .O(\idx_r[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF555757575757)) 
    \idx_r[3]_i_4 
       (.I0(\idx_r[2]_i_6_n_0 ),
        .I1(acc_sel),
        .I2(\s20_reg[28]_0 [16]),
        .I3(\k_r[3]_i_4_n_0 ),
        .I4(\s20_reg[28]_0 [15]),
        .I5(\s20_reg[28]_0 [17]),
        .O(\idx_r[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF55503000)) 
    \idx_r[3]_i_5 
       (.I0(\s20_reg[28]_0 [14]),
        .I1(\s20_reg[28]_0 [13]),
        .I2(acc_sel),
        .I3(\k_r[3]_i_4_n_0 ),
        .I4(\s20_reg[28]_0 [16]),
        .I5(\s20_reg[28]_0 [17]),
        .O(\idx_r[3]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hBCBFACAFBCBFA0A3)) 
    \idx_r[3]_i_6 
       (.I0(\s20_reg[28]_0 [17]),
        .I1(\s20_reg[28]_0 [19]),
        .I2(\s20_reg[28]_0 [20]),
        .I3(\idx_r[3]_i_8_n_0 ),
        .I4(\k_r[1]_i_5_n_0 ),
        .I5(\s20_reg[28]_0 [16]),
        .O(\idx_r[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFBF)) 
    \idx_r[3]_i_7 
       (.I0(\s20_reg[28]_0 [21]),
        .I1(\idx_r[5]_i_5_n_0 ),
        .I2(\k_r[2]_i_6_n_0 ),
        .I3(\k_r[2]_i_7_n_0 ),
        .I4(\k_r[2]_i_8_n_0 ),
        .I5(\s20_reg[28]_0 [22]),
        .O(\idx_r[3]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h4444444444444404)) 
    \idx_r[3]_i_8 
       (.I0(acc_sel),
        .I1(\s20_reg[28]_0 [18]),
        .I2(\k_r[2]_i_6_n_0 ),
        .I3(\k_r[2]_i_7_n_0 ),
        .I4(\k_r[2]_i_8_n_0 ),
        .I5(\k_r[2]_i_9_n_0 ),
        .O(\idx_r[3]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hEFAAEFAAEFAAAAAA)) 
    \idx_r[4]_i_1 
       (.I0(\idx_r[4]_i_2_n_0 ),
        .I1(\idx_r[4]_i_3_n_0 ),
        .I2(\idx_r[4]_i_4_n_0 ),
        .I3(\k_r[2]_i_3_n_0 ),
        .I4(\idx_r[4]_i_5_n_0 ),
        .I5(\idx_r[4]_i_6_n_0 ),
        .O(\s20_reg[27]_0 [4]));
  LUT6 #(
    .INIT(64'hFB66FB40FB66EA40)) 
    \idx_r[4]_i_2 
       (.I0(\s20_reg[28]_0 [23]),
        .I1(\s20_reg[28]_0 [22]),
        .I2(\s20_reg[28]_0 [20]),
        .I3(\s20_reg[28]_0 [21]),
        .I4(\k_r[0]_i_4_n_0 ),
        .I5(\s20_reg[28]_0 [19]),
        .O(\idx_r[4]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFF575577)) 
    \idx_r[4]_i_3 
       (.I0(\idx_r[2]_i_6_n_0 ),
        .I1(\s20_reg[28]_0 [16]),
        .I2(\k_r[3]_i_4_n_0 ),
        .I3(acc_sel),
        .I4(\s20_reg[28]_0 [17]),
        .O(\idx_r[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF55503000)) 
    \idx_r[4]_i_4 
       (.I0(\s20_reg[28]_0 [15]),
        .I1(\s20_reg[28]_0 [14]),
        .I2(acc_sel),
        .I3(\k_r[3]_i_4_n_0 ),
        .I4(\s20_reg[28]_0 [16]),
        .I5(\s20_reg[28]_0 [17]),
        .O(\idx_r[4]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA00088808)) 
    \idx_r[4]_i_5 
       (.I0(\s20_reg[28]_0 [20]),
        .I1(\k_r[1]_i_5_n_0 ),
        .I2(out[20]),
        .I3(on_q),
        .I4(on_s20[24]),
        .I5(\s20_reg[28]_0 [18]),
        .O(\idx_r[4]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0000EEEE0000FFF0)) 
    \idx_r[4]_i_6 
       (.I0(\s20_reg[28]_0 [17]),
        .I1(\k_r[1]_i_5_n_0 ),
        .I2(\s20_reg[28]_0 [16]),
        .I3(\idx_r[4]_i_7_n_0 ),
        .I4(\s20_reg[28]_0 [20]),
        .I5(\s20_reg[28]_0 [19]),
        .O(\idx_r[4]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h00010000FFFFFFFF)) 
    \idx_r[4]_i_7 
       (.I0(\k_r[2]_i_9_n_0 ),
        .I1(\k_r[2]_i_8_n_0 ),
        .I2(\k_r[2]_i_7_n_0 ),
        .I3(\k_r[0]_i_6_n_0 ),
        .I4(\k_r[0]_i_5_n_0 ),
        .I5(\s20_reg[28]_0 [18]),
        .O(\idx_r[4]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hFF40)) 
    \idx_r[5]_i_1 
       (.I0(\idx_r[5]_i_2_n_0 ),
        .I1(\k_r[2]_i_3_n_0 ),
        .I2(\idx_r[5]_i_3_n_0 ),
        .I3(\idx_r[5]_i_4_n_0 ),
        .O(\s20_reg[27]_0 [5]));
  LUT6 #(
    .INIT(64'h00F20AA000000000)) 
    \idx_r[5]_i_2 
       (.I0(\k_r[3]_i_4_n_0 ),
        .I1(\s20_reg[28]_0 [15]),
        .I2(\s20_reg[28]_0 [17]),
        .I3(\s20_reg[28]_0 [16]),
        .I4(acc_sel),
        .I5(\idx_r[2]_i_6_n_0 ),
        .O(\idx_r[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF0001FF01F1FF)) 
    \idx_r[5]_i_3 
       (.I0(\k_r[3]_i_4_n_0 ),
        .I1(\k_r[3]_i_5_n_0 ),
        .I2(\s20_reg[28]_0 [17]),
        .I3(\s20_reg[28]_0 [18]),
        .I4(\s20_reg[28]_0 [19]),
        .I5(\s20_reg[28]_0 [20]),
        .O(\idx_r[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hF2C0F2C0F3FCF2C0)) 
    \idx_r[5]_i_4 
       (.I0(\s20_reg[28]_0 [20]),
        .I1(\s20_reg[28]_0 [23]),
        .I2(\s20_reg[28]_0 [22]),
        .I3(\s20_reg[28]_0 [21]),
        .I4(\idx_r[5]_i_5_n_0 ),
        .I5(\k_r[3]_i_4_n_0 ),
        .O(\idx_r[5]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000001015)) 
    \idx_r[5]_i_5 
       (.I0(\k_r[2]_i_10_n_0 ),
        .I1(on_s20[23]),
        .I2(on_q),
        .I3(out[19]),
        .I4(\k_r[3]_i_5_n_0 ),
        .I5(\s20_reg[28]_0 [17]),
        .O(\idx_r[5]_i_5_n_0 ));
  FDRE \k_a_reg[0] 
       (.C(clk),
        .CE(E),
        .D(D[0]),
        .Q(\k_a_reg_n_0_[0] ),
        .R(\k_a_reg[4]_0 ));
  FDRE \k_a_reg[1] 
       (.C(clk),
        .CE(E),
        .D(\k_a_reg[4]_1 [0]),
        .Q(\k_a_reg_n_0_[1] ),
        .R(\k_a_reg[4]_0 ));
  FDRE \k_a_reg[2] 
       (.C(clk),
        .CE(E),
        .D(\k_a_reg[4]_1 [1]),
        .Q(\k_a_reg_n_0_[2] ),
        .R(\k_a_reg[4]_0 ));
  FDRE \k_a_reg[3] 
       (.C(clk),
        .CE(E),
        .D(\k_a_reg[4]_1 [2]),
        .Q(\k_a_reg_n_0_[3] ),
        .R(\k_a_reg[4]_0 ));
  FDRE \k_a_reg[4] 
       (.C(clk),
        .CE(E),
        .D(\k_a_reg[4]_1 [3]),
        .Q(\k_a_reg_n_0_[4] ),
        .R(\k_a_reg[4]_0 ));
  LUT6 #(
    .INIT(64'hFF00FF0FF0F4FF04)) 
    \k_r[0]_i_1 
       (.I0(\k_r[0]_i_2_n_0 ),
        .I1(\k_r[0]_i_3_n_0 ),
        .I2(\s20_reg[28]_0 [22]),
        .I3(\s20_reg[28]_0 [23]),
        .I4(\k_r[0]_i_4_n_0 ),
        .I5(\s20_reg[28]_0 [21]),
        .O(\s20_reg[28]_1 [0]));
  LUT5 #(
    .INIT(32'h080C0C44)) 
    \k_r[0]_i_2 
       (.I0(\s20_reg[28]_0 [16]),
        .I1(\idx_r[2]_i_6_n_0 ),
        .I2(\s20_reg[28]_0 [17]),
        .I3(\k_r[3]_i_4_n_0 ),
        .I4(acc_sel),
        .O(\k_r[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00000001AFAFAFBD)) 
    \k_r[0]_i_3 
       (.I0(\s20_reg[28]_0 [19]),
        .I1(\k_r[3]_i_4_n_0 ),
        .I2(\s20_reg[28]_0 [18]),
        .I3(\s20_reg[28]_0 [17]),
        .I4(\k_r[3]_i_5_n_0 ),
        .I5(\s20_reg[28]_0 [20]),
        .O(\k_r[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000040)) 
    \k_r[0]_i_4 
       (.I0(\k_r[2]_i_9_n_0 ),
        .I1(\idx_r[2]_i_6_n_0 ),
        .I2(\k_r[0]_i_5_n_0 ),
        .I3(\k_r[0]_i_6_n_0 ),
        .I4(\k_r[2]_i_7_n_0 ),
        .I5(\k_r[2]_i_8_n_0 ),
        .O(\k_r[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000440347)) 
    \k_r[0]_i_5 
       (.I0(on_s20[12]),
        .I1(on_q),
        .I2(out[8]),
        .I3(on_s20[15]),
        .I4(out[11]),
        .I5(\k_r[3]_i_6_n_0 ),
        .O(\k_r[0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFB8)) 
    \k_r[0]_i_6 
       (.I0(on_s20[16]),
        .I1(on_q),
        .I2(out[12]),
        .I3(\s20_reg[28]_0 [15]),
        .I4(\s20_reg[28]_0 [13]),
        .I5(\s20_reg[28]_0 [14]),
        .O(\k_r[0]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hFFAEAAAA)) 
    \k_r[1]_i_1 
       (.I0(\k_r[1]_i_2_n_0 ),
        .I1(\s20_reg[28]_0 [20]),
        .I2(\k_r[1]_i_3_n_0 ),
        .I3(\k_r[1]_i_4_n_0 ),
        .I4(\k_r[2]_i_3_n_0 ),
        .O(\s20_reg[28]_1 [1]));
  LUT6 #(
    .INIT(64'h000000000004FF00)) 
    \k_r[1]_i_2 
       (.I0(\k_r[3]_i_4_n_0 ),
        .I1(\idx_r[2]_i_6_n_0 ),
        .I2(\k_r[2]_i_9_n_0 ),
        .I3(\s20_reg[28]_0 [21]),
        .I4(\s20_reg[28]_0 [22]),
        .I5(\s20_reg[28]_0 [23]),
        .O(\k_r[1]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h02A2)) 
    \k_r[1]_i_3 
       (.I0(\k_r[1]_i_5_n_0 ),
        .I1(out[20]),
        .I2(on_q),
        .I3(on_s20[24]),
        .O(\k_r[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h1111111010101014)) 
    \k_r[1]_i_4 
       (.I0(\k_r[2]_i_10_n_0 ),
        .I1(\s20_reg[28]_0 [18]),
        .I2(\s20_reg[28]_0 [17]),
        .I3(\k_r[3]_i_4_n_0 ),
        .I4(acc_sel),
        .I5(\s20_reg[28]_0 [16]),
        .O(\k_r[1]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000002)) 
    \k_r[1]_i_5 
       (.I0(\k_r[2]_i_6_n_0 ),
        .I1(\k_r[2]_i_7_n_0 ),
        .I2(\k_r[2]_i_8_n_0 ),
        .I3(\s20_reg[28]_0 [18]),
        .I4(\s20_reg[28]_0 [17]),
        .I5(\k_r[3]_i_5_n_0 ),
        .O(\k_r[1]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \k_r[1]_i_6 
       (.I0(on_s20[20]),
        .I1(on_q),
        .I2(out[16]),
        .O(acc_sel));
  LUT5 #(
    .INIT(32'hFFFFF444)) 
    \k_r[2]_i_1 
       (.I0(\k_r[2]_i_2_n_0 ),
        .I1(\k_r[2]_i_3_n_0 ),
        .I2(\k_r[2]_i_4_n_0 ),
        .I3(\s20_reg[28]_0 [21]),
        .I4(\k_r[2]_i_5_n_0 ),
        .O(\s20_reg[28]_1 [2]));
  LUT5 #(
    .INIT(32'hFFFACCFA)) 
    \k_r[2]_i_10 
       (.I0(out[21]),
        .I1(on_s20[25]),
        .I2(out[20]),
        .I3(on_q),
        .I4(on_s20[24]),
        .O(\k_r[2]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'h00053305)) 
    \k_r[2]_i_11 
       (.I0(out[11]),
        .I1(on_s20[15]),
        .I2(out[8]),
        .I3(on_q),
        .I4(on_s20[12]),
        .O(\k_r[2]_i_11_n_0 ));
  LUT5 #(
    .INIT(32'hFFFACCFA)) 
    \k_r[2]_i_12 
       (.I0(out[6]),
        .I1(on_s20[10]),
        .I2(out[5]),
        .I3(on_q),
        .I4(on_s20[9]),
        .O(\k_r[2]_i_12_n_0 ));
  LUT5 #(
    .INIT(32'hFFFACCFA)) 
    \k_r[2]_i_13 
       (.I0(out[2]),
        .I1(on_s20[6]),
        .I2(out[1]),
        .I3(on_q),
        .I4(on_s20[5]),
        .O(\k_r[2]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h000000005555555D)) 
    \k_r[2]_i_2 
       (.I0(\s20_reg[28]_0 [18]),
        .I1(\k_r[2]_i_6_n_0 ),
        .I2(\k_r[2]_i_7_n_0 ),
        .I3(\k_r[2]_i_8_n_0 ),
        .I4(\k_r[2]_i_9_n_0 ),
        .I5(\k_r[2]_i_10_n_0 ),
        .O(\k_r[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000101000051015)) 
    \k_r[2]_i_3 
       (.I0(\s20_reg[28]_0 [23]),
        .I1(on_s20[27]),
        .I2(on_q),
        .I3(out[23]),
        .I4(on_s20[26]),
        .I5(out[22]),
        .O(\k_r[2]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h00053305)) 
    \k_r[2]_i_4 
       (.I0(out[23]),
        .I1(on_s20[27]),
        .I2(out[24]),
        .I3(on_q),
        .I4(on_s20[28]),
        .O(\k_r[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000020000)) 
    \k_r[2]_i_5 
       (.I0(\s20_reg[28]_0 [22]),
        .I1(\s20_reg[28]_0 [21]),
        .I2(\s20_reg[28]_0 [23]),
        .I3(\k_r[2]_i_9_n_0 ),
        .I4(\idx_r[2]_i_6_n_0 ),
        .I5(\k_r[3]_i_4_n_0 ),
        .O(\k_r[2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000004)) 
    \k_r[2]_i_6 
       (.I0(\k_r[3]_i_6_n_0 ),
        .I1(\k_r[2]_i_11_n_0 ),
        .I2(\s20_reg[28]_0 [14]),
        .I3(\s20_reg[28]_0 [13]),
        .I4(\s20_reg[28]_0 [15]),
        .I5(\s20_reg[28]_0 [12]),
        .O(\k_r[2]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFBBFCB8)) 
    \k_r[2]_i_7 
       (.I0(on_s20[8]),
        .I1(on_q),
        .I2(out[4]),
        .I3(on_s20[11]),
        .I4(out[7]),
        .I5(\k_r[2]_i_12_n_0 ),
        .O(\k_r[2]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFBBFCB8)) 
    \k_r[2]_i_8 
       (.I0(on_s20[4]),
        .I1(on_q),
        .I2(out[0]),
        .I3(on_s20[7]),
        .I4(out[3]),
        .I5(\k_r[2]_i_13_n_0 ),
        .O(\k_r[2]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFEFEFFFFAEFEA)) 
    \k_r[2]_i_9 
       (.I0(\s20_reg[28]_0 [17]),
        .I1(on_s20[21]),
        .I2(on_q),
        .I3(out[17]),
        .I4(on_s20[20]),
        .I5(out[16]),
        .O(\k_r[2]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hAAAA8A8AAAA08A80)) 
    \k_r[3]_i_2 
       (.I0(\k_r[3]_i_3_n_0 ),
        .I1(on_s20[28]),
        .I2(on_q),
        .I3(out[24]),
        .I4(on_s20[27]),
        .I5(out[23]),
        .O(\s20_reg[28]_1 [3]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFB)) 
    \k_r[3]_i_3 
       (.I0(\k_r[3]_i_4_n_0 ),
        .I1(\idx_r[2]_i_6_n_0 ),
        .I2(\k_r[3]_i_5_n_0 ),
        .I3(\s20_reg[28]_0 [17]),
        .I4(\s20_reg[28]_0 [23]),
        .I5(\s20_reg[28]_0 [21]),
        .O(\k_r[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \k_r[3]_i_4 
       (.I0(\k_r[2]_i_8_n_0 ),
        .I1(\k_r[2]_i_7_n_0 ),
        .I2(\k_r[0]_i_6_n_0 ),
        .I3(\s20_reg[28]_0 [8]),
        .I4(\s20_reg[28]_0 [11]),
        .I5(\k_r[3]_i_6_n_0 ),
        .O(\k_r[3]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFFACCFA)) 
    \k_r[3]_i_5 
       (.I0(out[16]),
        .I1(on_s20[20]),
        .I2(out[17]),
        .I3(on_q),
        .I4(on_s20[21]),
        .O(\k_r[3]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hFFFACCFA)) 
    \k_r[3]_i_6 
       (.I0(out[10]),
        .I1(on_s20[14]),
        .I2(out[9]),
        .I3(on_q),
        .I4(on_s20[13]),
        .O(\k_r[3]_i_6_n_0 ));
  FDRE \lo_a_reg[0] 
       (.C(clk),
        .CE(E),
        .D(s_axis_tdata[0]),
        .Q(lo_a[0]),
        .R(1'b0));
  FDRE \lo_a_reg[1] 
       (.C(clk),
        .CE(E),
        .D(s_axis_tdata[1]),
        .Q(lo_a[1]),
        .R(1'b0));
  FDRE \lo_a_reg[2] 
       (.C(clk),
        .CE(E),
        .D(s_axis_tdata[2]),
        .Q(lo_a[2]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    \s20[11]_i_10 
       (.I0(on_s20[23]),
        .I1(ds_b[3]),
        .I2(on_s20[15]),
        .I3(ds_b[4]),
        .I4(ds_b[2]),
        .I5(\s20[7]_i_10_n_0 ),
        .O(\s20[11]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    \s20[11]_i_11 
       (.I0(on_s20[22]),
        .I1(ds_b[3]),
        .I2(on_s20[14]),
        .I3(ds_b[4]),
        .I4(ds_b[2]),
        .I5(\s20[7]_i_12_n_0 ),
        .O(\s20[11]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    \s20[11]_i_12 
       (.I0(on_s20[21]),
        .I1(ds_b[3]),
        .I2(on_s20[13]),
        .I3(ds_b[4]),
        .I4(ds_b[2]),
        .I5(\s20[7]_i_14_n_0 ),
        .O(\s20[11]_i_12_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \s20[11]_i_13 
       (.I0(on_s20[20]),
        .I1(ds_b[3]),
        .I2(on_s20[28]),
        .I3(ds_b[4]),
        .I4(on_s20[12]),
        .O(\s20[11]_i_13_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \s20[11]_i_14 
       (.I0(on_s20[16]),
        .I1(ds_b[3]),
        .I2(on_s20[24]),
        .I3(ds_b[4]),
        .I4(on_s20[8]),
        .O(\s20[11]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFABFB00005404)) 
    \s20[11]_i_2 
       (.I0(zero_b),
        .I1(\s20[11]_i_6_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[15]_i_9_n_0 ),
        .I4(clr_b),
        .I5(t_b[11]),
        .O(\s20[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFABFB00005404)) 
    \s20[11]_i_3 
       (.I0(zero_b),
        .I1(\s20[11]_i_7_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[11]_i_6_n_0 ),
        .I4(clr_b),
        .I5(t_b[10]),
        .O(\s20[11]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFABFB00005404)) 
    \s20[11]_i_4 
       (.I0(zero_b),
        .I1(\s20[11]_i_8_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[11]_i_7_n_0 ),
        .I4(clr_b),
        .I5(t_b[9]),
        .O(\s20[11]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFABFB00005404)) 
    \s20[11]_i_5 
       (.I0(zero_b),
        .I1(\s20[11]_i_9_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[11]_i_8_n_0 ),
        .I4(clr_b),
        .I5(t_b[8]),
        .O(\s20[11]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \s20[11]_i_6 
       (.I0(\s20[15]_i_12_n_0 ),
        .I1(ds_b[1]),
        .I2(\s20[11]_i_10_n_0 ),
        .O(\s20[11]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \s20[11]_i_7 
       (.I0(\s20[15]_i_13_n_0 ),
        .I1(ds_b[1]),
        .I2(\s20[11]_i_11_n_0 ),
        .O(\s20[11]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \s20[11]_i_8 
       (.I0(\s20[11]_i_10_n_0 ),
        .I1(ds_b[1]),
        .I2(\s20[11]_i_12_n_0 ),
        .O(\s20[11]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hFF00B8B8)) 
    \s20[11]_i_9 
       (.I0(\s20[11]_i_13_n_0 ),
        .I1(ds_b[2]),
        .I2(\s20[11]_i_14_n_0 ),
        .I3(\s20[11]_i_11_n_0 ),
        .I4(ds_b[1]),
        .O(\s20[11]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    \s20[15]_i_10 
       (.I0(on_s20[27]),
        .I1(ds_b[3]),
        .I2(on_s20[19]),
        .I3(ds_b[4]),
        .I4(ds_b[2]),
        .I5(\s20[15]_i_14_n_0 ),
        .O(\s20[15]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    \s20[15]_i_11 
       (.I0(on_s20[26]),
        .I1(ds_b[3]),
        .I2(on_s20[18]),
        .I3(ds_b[4]),
        .I4(ds_b[2]),
        .I5(\s20[15]_i_15_n_0 ),
        .O(\s20[15]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    \s20[15]_i_12 
       (.I0(on_s20[25]),
        .I1(ds_b[3]),
        .I2(on_s20[17]),
        .I3(ds_b[4]),
        .I4(ds_b[2]),
        .I5(\s20[15]_i_16_n_0 ),
        .O(\s20[15]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    \s20[15]_i_13 
       (.I0(on_s20[24]),
        .I1(ds_b[3]),
        .I2(on_s20[16]),
        .I3(ds_b[4]),
        .I4(ds_b[2]),
        .I5(\s20[11]_i_13_n_0 ),
        .O(\s20[15]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'h00B8)) 
    \s20[15]_i_14 
       (.I0(on_s20[23]),
        .I1(ds_b[3]),
        .I2(on_s20[15]),
        .I3(ds_b[4]),
        .O(\s20[15]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'h00B8)) 
    \s20[15]_i_15 
       (.I0(on_s20[22]),
        .I1(ds_b[3]),
        .I2(on_s20[14]),
        .I3(ds_b[4]),
        .O(\s20[15]_i_15_n_0 ));
  LUT4 #(
    .INIT(16'h00B8)) 
    \s20[15]_i_16 
       (.I0(on_s20[21]),
        .I1(ds_b[3]),
        .I2(on_s20[13]),
        .I3(ds_b[4]),
        .O(\s20[15]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFABFB00005404)) 
    \s20[15]_i_2 
       (.I0(zero_b),
        .I1(\s20[15]_i_6_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[19]_i_9_n_0 ),
        .I4(clr_b),
        .I5(t_b[15]),
        .O(\s20[15]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFABFB00005404)) 
    \s20[15]_i_3 
       (.I0(zero_b),
        .I1(\s20[15]_i_7_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[15]_i_6_n_0 ),
        .I4(clr_b),
        .I5(t_b[14]),
        .O(\s20[15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFABFB00005404)) 
    \s20[15]_i_4 
       (.I0(zero_b),
        .I1(\s20[15]_i_8_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[15]_i_7_n_0 ),
        .I4(clr_b),
        .I5(t_b[13]),
        .O(\s20[15]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFABFB00005404)) 
    \s20[15]_i_5 
       (.I0(zero_b),
        .I1(\s20[15]_i_9_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[15]_i_8_n_0 ),
        .I4(clr_b),
        .I5(t_b[12]),
        .O(\s20[15]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \s20[15]_i_6 
       (.I0(\s20[19]_i_12_n_0 ),
        .I1(ds_b[1]),
        .I2(\s20[15]_i_10_n_0 ),
        .O(\s20[15]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \s20[15]_i_7 
       (.I0(\s20[19]_i_13_n_0 ),
        .I1(ds_b[1]),
        .I2(\s20[15]_i_11_n_0 ),
        .O(\s20[15]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \s20[15]_i_8 
       (.I0(\s20[15]_i_10_n_0 ),
        .I1(ds_b[1]),
        .I2(\s20[15]_i_12_n_0 ),
        .O(\s20[15]_i_8_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \s20[15]_i_9 
       (.I0(\s20[15]_i_11_n_0 ),
        .I1(ds_b[1]),
        .I2(\s20[15]_i_13_n_0 ),
        .O(\s20[15]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    \s20[19]_i_10 
       (.I0(on_s20[23]),
        .I1(ds_b[2]),
        .I2(on_s20[27]),
        .I3(ds_b[3]),
        .I4(on_s20[19]),
        .I5(ds_b[4]),
        .O(\s20[19]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    \s20[19]_i_11 
       (.I0(on_s20[22]),
        .I1(ds_b[2]),
        .I2(on_s20[26]),
        .I3(ds_b[3]),
        .I4(on_s20[18]),
        .I5(ds_b[4]),
        .O(\s20[19]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    \s20[19]_i_12 
       (.I0(on_s20[21]),
        .I1(ds_b[2]),
        .I2(on_s20[25]),
        .I3(ds_b[3]),
        .I4(on_s20[17]),
        .I5(ds_b[4]),
        .O(\s20[19]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    \s20[19]_i_13 
       (.I0(on_s20[28]),
        .I1(ds_b[3]),
        .I2(on_s20[20]),
        .I3(ds_b[4]),
        .I4(ds_b[2]),
        .I5(\s20[19]_i_14_n_0 ),
        .O(\s20[19]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'h00B8)) 
    \s20[19]_i_14 
       (.I0(on_s20[24]),
        .I1(ds_b[3]),
        .I2(on_s20[16]),
        .I3(ds_b[4]),
        .O(\s20[19]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFABFB00005404)) 
    \s20[19]_i_2 
       (.I0(zero_b),
        .I1(\s20[19]_i_6_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[23]_i_9_n_0 ),
        .I4(clr_b),
        .I5(t_b[19]),
        .O(\s20[19]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFABFB00005404)) 
    \s20[19]_i_3 
       (.I0(zero_b),
        .I1(\s20[19]_i_7_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[19]_i_6_n_0 ),
        .I4(clr_b),
        .I5(t_b[18]),
        .O(\s20[19]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFABFB00005404)) 
    \s20[19]_i_4 
       (.I0(zero_b),
        .I1(\s20[19]_i_8_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[19]_i_7_n_0 ),
        .I4(clr_b),
        .I5(t_b[17]),
        .O(\s20[19]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFABFB00005404)) 
    \s20[19]_i_5 
       (.I0(zero_b),
        .I1(\s20[19]_i_9_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[19]_i_8_n_0 ),
        .I4(clr_b),
        .I5(t_b[16]),
        .O(\s20[19]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \s20[19]_i_6 
       (.I0(\s20[23]_i_12_n_0 ),
        .I1(ds_b[1]),
        .I2(\s20[19]_i_10_n_0 ),
        .O(\s20[19]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \s20[19]_i_7 
       (.I0(\s20[23]_i_13_n_0 ),
        .I1(ds_b[1]),
        .I2(\s20[19]_i_11_n_0 ),
        .O(\s20[19]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \s20[19]_i_8 
       (.I0(\s20[19]_i_10_n_0 ),
        .I1(ds_b[1]),
        .I2(\s20[19]_i_12_n_0 ),
        .O(\s20[19]_i_8_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \s20[19]_i_9 
       (.I0(\s20[19]_i_11_n_0 ),
        .I1(ds_b[1]),
        .I2(\s20[19]_i_13_n_0 ),
        .O(\s20[19]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'h00000B08)) 
    \s20[23]_i_10 
       (.I0(on_s20[27]),
        .I1(ds_b[2]),
        .I2(ds_b[4]),
        .I3(on_s20[23]),
        .I4(ds_b[3]),
        .O(\s20[23]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'h00000B08)) 
    \s20[23]_i_11 
       (.I0(on_s20[26]),
        .I1(ds_b[2]),
        .I2(ds_b[4]),
        .I3(on_s20[22]),
        .I4(ds_b[3]),
        .O(\s20[23]_i_11_n_0 ));
  LUT5 #(
    .INIT(32'h00000B08)) 
    \s20[23]_i_12 
       (.I0(on_s20[25]),
        .I1(ds_b[2]),
        .I2(ds_b[4]),
        .I3(on_s20[21]),
        .I4(ds_b[3]),
        .O(\s20[23]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    \s20[23]_i_13 
       (.I0(on_s20[24]),
        .I1(ds_b[2]),
        .I2(on_s20[28]),
        .I3(ds_b[3]),
        .I4(on_s20[20]),
        .I5(ds_b[4]),
        .O(\s20[23]_i_13_n_0 ));
  LUT5 #(
    .INIT(32'h00004540)) 
    \s20[23]_i_2 
       (.I0(clr_b),
        .I1(\s20[27]_i_9_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[23]_i_6_n_0 ),
        .I4(zero_b),
        .O(s201[23]));
  LUT5 #(
    .INIT(32'h00004540)) 
    \s20[23]_i_3 
       (.I0(clr_b),
        .I1(\s20[23]_i_6_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[23]_i_7_n_0 ),
        .I4(zero_b),
        .O(s201[22]));
  LUT5 #(
    .INIT(32'h00004540)) 
    \s20[23]_i_4 
       (.I0(clr_b),
        .I1(\s20[23]_i_7_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[23]_i_8_n_0 ),
        .I4(zero_b),
        .O(s201[21]));
  LUT6 #(
    .INIT(64'hFFFFABFB00005404)) 
    \s20[23]_i_5 
       (.I0(zero_b),
        .I1(\s20[23]_i_9_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[23]_i_8_n_0 ),
        .I4(clr_b),
        .I5(t_b[20]),
        .O(\s20[23]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0004FFFF00040000)) 
    \s20[23]_i_6 
       (.I0(ds_b[3]),
        .I1(on_s20[25]),
        .I2(ds_b[4]),
        .I3(ds_b[2]),
        .I4(ds_b[1]),
        .I5(\s20[23]_i_10_n_0 ),
        .O(\s20[23]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \s20[23]_i_7 
       (.I0(\s20[27]_i_10_n_0 ),
        .I1(ds_b[1]),
        .I2(\s20[23]_i_11_n_0 ),
        .O(\s20[23]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \s20[23]_i_8 
       (.I0(\s20[23]_i_10_n_0 ),
        .I1(ds_b[1]),
        .I2(\s20[23]_i_12_n_0 ),
        .O(\s20[23]_i_8_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \s20[23]_i_9 
       (.I0(\s20[23]_i_11_n_0 ),
        .I1(ds_b[1]),
        .I2(\s20[23]_i_13_n_0 ),
        .O(\s20[23]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'h00000B08)) 
    \s20[27]_i_10 
       (.I0(on_s20[28]),
        .I1(ds_b[2]),
        .I2(ds_b[4]),
        .I3(on_s20[24]),
        .I4(ds_b[3]),
        .O(\s20[27]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'h00004540)) 
    \s20[27]_i_2 
       (.I0(clr_b),
        .I1(\s20[28]_i_3_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[27]_i_6_n_0 ),
        .I4(zero_b),
        .O(s201[27]));
  LUT5 #(
    .INIT(32'h00004540)) 
    \s20[27]_i_3 
       (.I0(clr_b),
        .I1(\s20[27]_i_6_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[27]_i_7_n_0 ),
        .I4(zero_b),
        .O(s201[26]));
  LUT5 #(
    .INIT(32'h00004540)) 
    \s20[27]_i_4 
       (.I0(clr_b),
        .I1(\s20[27]_i_7_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[27]_i_8_n_0 ),
        .I4(zero_b),
        .O(s201[25]));
  LUT5 #(
    .INIT(32'h00004540)) 
    \s20[27]_i_5 
       (.I0(clr_b),
        .I1(\s20[27]_i_8_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[27]_i_9_n_0 ),
        .I4(zero_b),
        .O(s201[24]));
  LUT5 #(
    .INIT(32'h00000010)) 
    \s20[27]_i_6 
       (.I0(ds_b[2]),
        .I1(ds_b[4]),
        .I2(on_s20[27]),
        .I3(ds_b[3]),
        .I4(ds_b[1]),
        .O(\s20[27]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000B08)) 
    \s20[27]_i_7 
       (.I0(on_s20[28]),
        .I1(ds_b[1]),
        .I2(ds_b[3]),
        .I3(on_s20[26]),
        .I4(ds_b[4]),
        .I5(ds_b[2]),
        .O(\s20[27]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000B08)) 
    \s20[27]_i_8 
       (.I0(on_s20[27]),
        .I1(ds_b[1]),
        .I2(ds_b[3]),
        .I3(on_s20[25]),
        .I4(ds_b[4]),
        .I5(ds_b[2]),
        .O(\s20[27]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h0004FFFF00040000)) 
    \s20[27]_i_9 
       (.I0(ds_b[3]),
        .I1(on_s20[26]),
        .I2(ds_b[4]),
        .I3(ds_b[2]),
        .I4(ds_b[1]),
        .I5(\s20[27]_i_10_n_0 ),
        .O(\s20[27]_i_9_n_0 ));
  LUT4 #(
    .INIT(16'h0004)) 
    \s20[28]_i_2 
       (.I0(clr_b),
        .I1(\s20[28]_i_3_n_0 ),
        .I2(ds_b[0]),
        .I3(zero_b),
        .O(s201[28]));
  LUT5 #(
    .INIT(32'h00000010)) 
    \s20[28]_i_3 
       (.I0(ds_b[2]),
        .I1(ds_b[4]),
        .I2(on_s20[28]),
        .I3(ds_b[3]),
        .I4(ds_b[1]),
        .O(\s20[28]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s20[3]_i_10 
       (.I0(on_s20[27]),
        .I1(on_s20[11]),
        .I2(ds_b[3]),
        .I3(on_s20[19]),
        .I4(ds_b[4]),
        .I5(\s20_reg_n_0_[3] ),
        .O(\s20[3]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s20[3]_i_11 
       (.I0(on_s20[26]),
        .I1(on_s20[10]),
        .I2(ds_b[3]),
        .I3(on_s20[18]),
        .I4(ds_b[4]),
        .I5(\s20_reg_n_0_[2] ),
        .O(\s20[3]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s20[3]_i_12 
       (.I0(on_s20[25]),
        .I1(on_s20[9]),
        .I2(ds_b[3]),
        .I3(on_s20[17]),
        .I4(ds_b[4]),
        .I5(\s20_reg_n_0_[1] ),
        .O(\s20[3]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s20[3]_i_13 
       (.I0(on_s20[24]),
        .I1(on_s20[8]),
        .I2(ds_b[3]),
        .I3(on_s20[16]),
        .I4(ds_b[4]),
        .I5(\s20_reg_n_0_[0] ),
        .O(\s20[3]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFABFB00005404)) 
    \s20[3]_i_2 
       (.I0(zero_b),
        .I1(\s20[3]_i_6_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[7]_i_9_n_0 ),
        .I4(clr_b),
        .I5(t_b[3]),
        .O(\s20[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFABFB00005404)) 
    \s20[3]_i_3 
       (.I0(zero_b),
        .I1(\s20[3]_i_7_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[3]_i_6_n_0 ),
        .I4(clr_b),
        .I5(t_b[2]),
        .O(\s20[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFABFB00005404)) 
    \s20[3]_i_4 
       (.I0(zero_b),
        .I1(\s20[3]_i_8_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[3]_i_7_n_0 ),
        .I4(clr_b),
        .I5(t_b[1]),
        .O(\s20[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFABFB00005404)) 
    \s20[3]_i_5 
       (.I0(zero_b),
        .I1(\s20[3]_i_9_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[3]_i_8_n_0 ),
        .I4(clr_b),
        .I5(t_b[0]),
        .O(\s20[3]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFF33CC00B8B8B8B8)) 
    \s20[3]_i_6 
       (.I0(\s20[7]_i_11_n_0 ),
        .I1(ds_b[2]),
        .I2(\s20[3]_i_10_n_0 ),
        .I3(\s20[7]_i_14_n_0 ),
        .I4(\s20[7]_i_15_n_0 ),
        .I5(ds_b[1]),
        .O(\s20[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFF33CC00B8B8B8B8)) 
    \s20[3]_i_7 
       (.I0(\s20[7]_i_13_n_0 ),
        .I1(ds_b[2]),
        .I2(\s20[3]_i_11_n_0 ),
        .I3(\s20[11]_i_14_n_0 ),
        .I4(\s20[7]_i_16_n_0 ),
        .I5(ds_b[1]),
        .O(\s20[3]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hB8FFB833B8CCB800)) 
    \s20[3]_i_8 
       (.I0(\s20[7]_i_11_n_0 ),
        .I1(ds_b[2]),
        .I2(\s20[3]_i_10_n_0 ),
        .I3(ds_b[1]),
        .I4(\s20[7]_i_15_n_0 ),
        .I5(\s20[3]_i_12_n_0 ),
        .O(\s20[3]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hB8FFB833B8CCB800)) 
    \s20[3]_i_9 
       (.I0(\s20[7]_i_13_n_0 ),
        .I1(ds_b[2]),
        .I2(\s20[3]_i_11_n_0 ),
        .I3(ds_b[1]),
        .I4(\s20[7]_i_16_n_0 ),
        .I5(\s20[3]_i_13_n_0 ),
        .O(\s20[3]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \s20[7]_i_10 
       (.I0(on_s20[19]),
        .I1(ds_b[3]),
        .I2(on_s20[27]),
        .I3(ds_b[4]),
        .I4(on_s20[11]),
        .O(\s20[7]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \s20[7]_i_11 
       (.I0(on_s20[15]),
        .I1(ds_b[3]),
        .I2(on_s20[23]),
        .I3(ds_b[4]),
        .I4(on_s20[7]),
        .O(\s20[7]_i_11_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \s20[7]_i_12 
       (.I0(on_s20[18]),
        .I1(ds_b[3]),
        .I2(on_s20[26]),
        .I3(ds_b[4]),
        .I4(on_s20[10]),
        .O(\s20[7]_i_12_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \s20[7]_i_13 
       (.I0(on_s20[14]),
        .I1(ds_b[3]),
        .I2(on_s20[22]),
        .I3(ds_b[4]),
        .I4(on_s20[6]),
        .O(\s20[7]_i_13_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \s20[7]_i_14 
       (.I0(on_s20[17]),
        .I1(ds_b[3]),
        .I2(on_s20[25]),
        .I3(ds_b[4]),
        .I4(on_s20[9]),
        .O(\s20[7]_i_14_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \s20[7]_i_15 
       (.I0(on_s20[13]),
        .I1(ds_b[3]),
        .I2(on_s20[21]),
        .I3(ds_b[4]),
        .I4(on_s20[5]),
        .O(\s20[7]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s20[7]_i_16 
       (.I0(on_s20[28]),
        .I1(on_s20[12]),
        .I2(ds_b[3]),
        .I3(on_s20[20]),
        .I4(ds_b[4]),
        .I5(on_s20[4]),
        .O(\s20[7]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFABFB00005404)) 
    \s20[7]_i_2 
       (.I0(zero_b),
        .I1(\s20[7]_i_6_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[11]_i_9_n_0 ),
        .I4(clr_b),
        .I5(t_b[7]),
        .O(\s20[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFABFB00005404)) 
    \s20[7]_i_3 
       (.I0(zero_b),
        .I1(\s20[7]_i_7_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[7]_i_6_n_0 ),
        .I4(clr_b),
        .I5(t_b[6]),
        .O(\s20[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFABFB00005404)) 
    \s20[7]_i_4 
       (.I0(zero_b),
        .I1(\s20[7]_i_8_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[7]_i_7_n_0 ),
        .I4(clr_b),
        .I5(t_b[5]),
        .O(\s20[7]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFABFB00005404)) 
    \s20[7]_i_5 
       (.I0(zero_b),
        .I1(\s20[7]_i_9_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[7]_i_8_n_0 ),
        .I4(clr_b),
        .I5(t_b[4]),
        .O(\s20[7]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hFF00B8B8)) 
    \s20[7]_i_6 
       (.I0(\s20[7]_i_10_n_0 ),
        .I1(ds_b[2]),
        .I2(\s20[7]_i_11_n_0 ),
        .I3(\s20[11]_i_12_n_0 ),
        .I4(ds_b[1]),
        .O(\s20[7]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s20[7]_i_7 
       (.I0(\s20[11]_i_13_n_0 ),
        .I1(\s20[11]_i_14_n_0 ),
        .I2(ds_b[1]),
        .I3(\s20[7]_i_12_n_0 ),
        .I4(ds_b[2]),
        .I5(\s20[7]_i_13_n_0 ),
        .O(\s20[7]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s20[7]_i_8 
       (.I0(\s20[7]_i_10_n_0 ),
        .I1(\s20[7]_i_11_n_0 ),
        .I2(ds_b[1]),
        .I3(\s20[7]_i_14_n_0 ),
        .I4(ds_b[2]),
        .I5(\s20[7]_i_15_n_0 ),
        .O(\s20[7]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s20[7]_i_9 
       (.I0(\s20[7]_i_12_n_0 ),
        .I1(\s20[7]_i_13_n_0 ),
        .I2(ds_b[1]),
        .I3(\s20[11]_i_14_n_0 ),
        .I4(ds_b[2]),
        .I5(\s20[7]_i_16_n_0 ),
        .O(\s20[7]_i_9_n_0 ));
  FDRE \s20_reg[0] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[3]_i_1_n_7 ),
        .Q(\s20_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \s20_reg[10] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[11]_i_1_n_5 ),
        .Q(on_s20[10]),
        .R(1'b0));
  FDRE \s20_reg[11] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[11]_i_1_n_4 ),
        .Q(on_s20[11]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \s20_reg[11]_i_1 
       (.CI(\s20_reg[7]_i_1_n_0 ),
        .CO({\s20_reg[11]_i_1_n_0 ,\NLW_s20_reg[11]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(t_b[11:8]),
        .O({\s20_reg[11]_i_1_n_4 ,\s20_reg[11]_i_1_n_5 ,\s20_reg[11]_i_1_n_6 ,\s20_reg[11]_i_1_n_7 }),
        .S({\s20[11]_i_2_n_0 ,\s20[11]_i_3_n_0 ,\s20[11]_i_4_n_0 ,\s20[11]_i_5_n_0 }));
  FDRE \s20_reg[12] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[15]_i_1_n_7 ),
        .Q(on_s20[12]),
        .R(1'b0));
  FDRE \s20_reg[13] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[15]_i_1_n_6 ),
        .Q(on_s20[13]),
        .R(1'b0));
  FDRE \s20_reg[14] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[15]_i_1_n_5 ),
        .Q(on_s20[14]),
        .R(1'b0));
  FDRE \s20_reg[15] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[15]_i_1_n_4 ),
        .Q(on_s20[15]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \s20_reg[15]_i_1 
       (.CI(\s20_reg[11]_i_1_n_0 ),
        .CO({\s20_reg[15]_i_1_n_0 ,\NLW_s20_reg[15]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(t_b[15:12]),
        .O({\s20_reg[15]_i_1_n_4 ,\s20_reg[15]_i_1_n_5 ,\s20_reg[15]_i_1_n_6 ,\s20_reg[15]_i_1_n_7 }),
        .S({\s20[15]_i_2_n_0 ,\s20[15]_i_3_n_0 ,\s20[15]_i_4_n_0 ,\s20[15]_i_5_n_0 }));
  FDRE \s20_reg[16] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[19]_i_1_n_7 ),
        .Q(on_s20[16]),
        .R(1'b0));
  FDRE \s20_reg[17] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[19]_i_1_n_6 ),
        .Q(on_s20[17]),
        .R(1'b0));
  FDRE \s20_reg[18] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[19]_i_1_n_5 ),
        .Q(on_s20[18]),
        .R(1'b0));
  FDRE \s20_reg[19] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[19]_i_1_n_4 ),
        .Q(on_s20[19]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \s20_reg[19]_i_1 
       (.CI(\s20_reg[15]_i_1_n_0 ),
        .CO({\s20_reg[19]_i_1_n_0 ,\NLW_s20_reg[19]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(t_b[19:16]),
        .O({\s20_reg[19]_i_1_n_4 ,\s20_reg[19]_i_1_n_5 ,\s20_reg[19]_i_1_n_6 ,\s20_reg[19]_i_1_n_7 }),
        .S({\s20[19]_i_2_n_0 ,\s20[19]_i_3_n_0 ,\s20[19]_i_4_n_0 ,\s20[19]_i_5_n_0 }));
  FDRE \s20_reg[1] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[3]_i_1_n_6 ),
        .Q(\s20_reg_n_0_[1] ),
        .R(1'b0));
  FDRE \s20_reg[20] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[23]_i_1_n_7 ),
        .Q(on_s20[20]),
        .R(1'b0));
  FDRE \s20_reg[21] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[23]_i_1_n_6 ),
        .Q(on_s20[21]),
        .R(1'b0));
  FDRE \s20_reg[22] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[23]_i_1_n_5 ),
        .Q(on_s20[22]),
        .R(1'b0));
  FDRE \s20_reg[23] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[23]_i_1_n_4 ),
        .Q(on_s20[23]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \s20_reg[23]_i_1 
       (.CI(\s20_reg[19]_i_1_n_0 ),
        .CO({\s20_reg[23]_i_1_n_0 ,\NLW_s20_reg[23]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,t_b[20]}),
        .O({\s20_reg[23]_i_1_n_4 ,\s20_reg[23]_i_1_n_5 ,\s20_reg[23]_i_1_n_6 ,\s20_reg[23]_i_1_n_7 }),
        .S({s201[23:21],\s20[23]_i_5_n_0 }));
  FDRE \s20_reg[24] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[27]_i_1_n_7 ),
        .Q(on_s20[24]),
        .R(1'b0));
  FDRE \s20_reg[25] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[27]_i_1_n_6 ),
        .Q(on_s20[25]),
        .R(1'b0));
  FDRE \s20_reg[26] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[27]_i_1_n_5 ),
        .Q(on_s20[26]),
        .R(1'b0));
  FDRE \s20_reg[27] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[27]_i_1_n_4 ),
        .Q(on_s20[27]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \s20_reg[27]_i_1 
       (.CI(\s20_reg[23]_i_1_n_0 ),
        .CO({\s20_reg[27]_i_1_n_0 ,\NLW_s20_reg[27]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\s20_reg[27]_i_1_n_4 ,\s20_reg[27]_i_1_n_5 ,\s20_reg[27]_i_1_n_6 ,\s20_reg[27]_i_1_n_7 }),
        .S(s201[27:24]));
  FDRE \s20_reg[28] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[28]_i_1_n_7 ),
        .Q(on_s20[28]),
        .R(1'b0));
  CARRY4 \s20_reg[28]_i_1 
       (.CI(\s20_reg[27]_i_1_n_0 ),
        .CO(\NLW_s20_reg[28]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_s20_reg[28]_i_1_O_UNCONNECTED [3:1],\s20_reg[28]_i_1_n_7 }),
        .S({1'b0,1'b0,1'b0,s201[28]}));
  FDRE \s20_reg[2] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[3]_i_1_n_5 ),
        .Q(\s20_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \s20_reg[3] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[3]_i_1_n_4 ),
        .Q(\s20_reg_n_0_[3] ),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \s20_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\s20_reg[3]_i_1_n_0 ,\NLW_s20_reg[3]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(t_b[3:0]),
        .O({\s20_reg[3]_i_1_n_4 ,\s20_reg[3]_i_1_n_5 ,\s20_reg[3]_i_1_n_6 ,\s20_reg[3]_i_1_n_7 }),
        .S({\s20[3]_i_2_n_0 ,\s20[3]_i_3_n_0 ,\s20[3]_i_4_n_0 ,\s20[3]_i_5_n_0 }));
  FDRE \s20_reg[4] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[7]_i_1_n_7 ),
        .Q(on_s20[4]),
        .R(1'b0));
  FDRE \s20_reg[5] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[7]_i_1_n_6 ),
        .Q(on_s20[5]),
        .R(1'b0));
  FDRE \s20_reg[6] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[7]_i_1_n_5 ),
        .Q(on_s20[6]),
        .R(1'b0));
  FDRE \s20_reg[7] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[7]_i_1_n_4 ),
        .Q(on_s20[7]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \s20_reg[7]_i_1 
       (.CI(\s20_reg[3]_i_1_n_0 ),
        .CO({\s20_reg[7]_i_1_n_0 ,\NLW_s20_reg[7]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(t_b[7:4]),
        .O({\s20_reg[7]_i_1_n_4 ,\s20_reg[7]_i_1_n_5 ,\s20_reg[7]_i_1_n_6 ,\s20_reg[7]_i_1_n_7 }),
        .S({\s20[7]_i_2_n_0 ,\s20[7]_i_3_n_0 ,\s20[7]_i_4_n_0 ,\s20[7]_i_5_n_0 }));
  FDRE \s20_reg[8] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[11]_i_1_n_7 ),
        .Q(on_s20[8]),
        .R(1'b0));
  FDRE \s20_reg[9] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[11]_i_1_n_6 ),
        .Q(on_s20[9]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \s_q[0]_i_1 
       (.I0(on_s20[4]),
        .I1(on_q),
        .I2(out[0]),
        .O(\s20_reg[28]_0 [0]));
  LUT3 #(
    .INIT(8'hB8)) 
    \s_q[10]_i_1 
       (.I0(on_s20[14]),
        .I1(on_q),
        .I2(out[10]),
        .O(\s20_reg[28]_0 [10]));
  LUT3 #(
    .INIT(8'hB8)) 
    \s_q[11]_i_1 
       (.I0(on_s20[15]),
        .I1(on_q),
        .I2(out[11]),
        .O(\s20_reg[28]_0 [11]));
  LUT3 #(
    .INIT(8'hB8)) 
    \s_q[12]_i_1 
       (.I0(on_s20[16]),
        .I1(on_q),
        .I2(out[12]),
        .O(\s20_reg[28]_0 [12]));
  LUT3 #(
    .INIT(8'hB8)) 
    \s_q[13]_i_1 
       (.I0(on_s20[17]),
        .I1(on_q),
        .I2(out[13]),
        .O(\s20_reg[28]_0 [13]));
  LUT3 #(
    .INIT(8'hB8)) 
    \s_q[14]_i_1 
       (.I0(on_s20[18]),
        .I1(on_q),
        .I2(out[14]),
        .O(\s20_reg[28]_0 [14]));
  LUT3 #(
    .INIT(8'hB8)) 
    \s_q[15]_i_1 
       (.I0(on_s20[19]),
        .I1(on_q),
        .I2(out[15]),
        .O(\s20_reg[28]_0 [15]));
  LUT4 #(
    .INIT(16'hFFE2)) 
    \s_q[16]_i_1 
       (.I0(out[16]),
        .I1(on_q),
        .I2(on_s20[20]),
        .I3(guard),
        .O(\acc_reg[16] ));
  LUT5 #(
    .INIT(32'h01000000)) 
    \s_q[16]_i_2 
       (.I0(\s20_reg[28]_0 [17]),
        .I1(\s20_reg[28]_0 [16]),
        .I2(acc_sel),
        .I3(\idx_r[2]_i_6_n_0 ),
        .I4(\k_r[2]_i_3_n_0 ),
        .O(guard));
  LUT3 #(
    .INIT(8'hB8)) 
    \s_q[17]_i_1 
       (.I0(on_s20[21]),
        .I1(on_q),
        .I2(out[17]),
        .O(\s20_reg[28]_0 [16]));
  LUT3 #(
    .INIT(8'hB8)) 
    \s_q[18]_i_1 
       (.I0(on_s20[22]),
        .I1(on_q),
        .I2(out[18]),
        .O(\s20_reg[28]_0 [17]));
  LUT3 #(
    .INIT(8'hB8)) 
    \s_q[19]_i_1 
       (.I0(on_s20[23]),
        .I1(on_q),
        .I2(out[19]),
        .O(\s20_reg[28]_0 [18]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \s_q[1]_i_1 
       (.I0(on_s20[5]),
        .I1(on_q),
        .I2(out[1]),
        .O(\s20_reg[28]_0 [1]));
  LUT3 #(
    .INIT(8'hB8)) 
    \s_q[20]_i_1 
       (.I0(on_s20[24]),
        .I1(on_q),
        .I2(out[20]),
        .O(\s20_reg[28]_0 [19]));
  LUT3 #(
    .INIT(8'hB8)) 
    \s_q[21]_i_1 
       (.I0(on_s20[25]),
        .I1(on_q),
        .I2(out[21]),
        .O(\s20_reg[28]_0 [20]));
  LUT3 #(
    .INIT(8'hB8)) 
    \s_q[22]_i_1 
       (.I0(on_s20[26]),
        .I1(on_q),
        .I2(out[22]),
        .O(\s20_reg[28]_0 [21]));
  LUT3 #(
    .INIT(8'hB8)) 
    \s_q[23]_i_1 
       (.I0(on_s20[27]),
        .I1(on_q),
        .I2(out[23]),
        .O(\s20_reg[28]_0 [22]));
  LUT3 #(
    .INIT(8'hB8)) 
    \s_q[24]_i_2 
       (.I0(on_s20[28]),
        .I1(on_q),
        .I2(out[24]),
        .O(\s20_reg[28]_0 [23]));
  LUT3 #(
    .INIT(8'hB8)) 
    \s_q[2]_i_1 
       (.I0(on_s20[6]),
        .I1(on_q),
        .I2(out[2]),
        .O(\s20_reg[28]_0 [2]));
  LUT3 #(
    .INIT(8'hB8)) 
    \s_q[3]_i_1 
       (.I0(on_s20[7]),
        .I1(on_q),
        .I2(out[3]),
        .O(\s20_reg[28]_0 [3]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \s_q[4]_i_1 
       (.I0(on_s20[8]),
        .I1(on_q),
        .I2(out[4]),
        .O(\s20_reg[28]_0 [4]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \s_q[5]_i_1 
       (.I0(on_s20[9]),
        .I1(on_q),
        .I2(out[5]),
        .O(\s20_reg[28]_0 [5]));
  LUT3 #(
    .INIT(8'hB8)) 
    \s_q[6]_i_1 
       (.I0(on_s20[10]),
        .I1(on_q),
        .I2(out[6]),
        .O(\s20_reg[28]_0 [6]));
  LUT3 #(
    .INIT(8'hB8)) 
    \s_q[7]_i_1 
       (.I0(on_s20[11]),
        .I1(on_q),
        .I2(out[7]),
        .O(\s20_reg[28]_0 [7]));
  LUT3 #(
    .INIT(8'hB8)) 
    \s_q[8]_i_1 
       (.I0(on_s20[12]),
        .I1(on_q),
        .I2(out[8]),
        .O(\s20_reg[28]_0 [8]));
  LUT3 #(
    .INIT(8'hB8)) 
    \s_q[9]_i_1 
       (.I0(on_s20[13]),
        .I1(on_q),
        .I2(out[9]),
        .O(\s20_reg[28]_0 [9]));
  LUT6 #(
    .INIT(64'hB8FFB833B8CCB800)) 
    \t_b[0]_i_1 
       (.I0(\t_b[3]_i_2_n_0 ),
        .I1(\k_a_reg_n_0_[1] ),
        .I2(\t_b[1]_i_2_n_0 ),
        .I3(\k_a_reg_n_0_[0] ),
        .I4(\t_b[2]_i_2_n_0 ),
        .I5(\t_b[0]_i_2_n_0 ),
        .O(\t_b[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h3B202F3221223A20)) 
    \t_b[0]_i_2 
       (.I0(\k_a_reg_n_0_[2] ),
        .I1(\k_a_reg_n_0_[3] ),
        .I2(\k_a_reg_n_0_[4] ),
        .I3(lo_a[0]),
        .I4(lo_a[2]),
        .I5(lo_a[1]),
        .O(\t_b[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[10]_i_1 
       (.I0(\t_b[13]_i_2_n_0 ),
        .I1(\t_b[11]_i_2_n_0 ),
        .I2(\k_a_reg_n_0_[0] ),
        .I3(\t_b[12]_i_2_n_0 ),
        .I4(\k_a_reg_n_0_[1] ),
        .I5(\t_b[10]_i_2_n_0 ),
        .O(\t_b[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000065211240)) 
    \t_b[10]_i_2 
       (.I0(\k_a_reg_n_0_[2] ),
        .I1(\k_a_reg_n_0_[3] ),
        .I2(lo_a[2]),
        .I3(lo_a[0]),
        .I4(lo_a[1]),
        .I5(\k_a_reg_n_0_[4] ),
        .O(\t_b[10]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[11]_i_1 
       (.I0(\t_b[14]_i_2_n_0 ),
        .I1(\t_b[12]_i_2_n_0 ),
        .I2(\k_a_reg_n_0_[0] ),
        .I3(\t_b[13]_i_2_n_0 ),
        .I4(\k_a_reg_n_0_[1] ),
        .I5(\t_b[11]_i_2_n_0 ),
        .O(\t_b[11]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000057307200)) 
    \t_b[11]_i_2 
       (.I0(\k_a_reg_n_0_[2] ),
        .I1(\k_a_reg_n_0_[3] ),
        .I2(lo_a[1]),
        .I3(lo_a[2]),
        .I4(lo_a[0]),
        .I5(\k_a_reg_n_0_[4] ),
        .O(\t_b[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[12]_i_1 
       (.I0(\t_b[15]_i_2_n_0 ),
        .I1(\t_b[13]_i_2_n_0 ),
        .I2(\k_a_reg_n_0_[0] ),
        .I3(\t_b[14]_i_2_n_0 ),
        .I4(\k_a_reg_n_0_[1] ),
        .I5(\t_b[12]_i_2_n_0 ),
        .O(\t_b[12]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000075474644)) 
    \t_b[12]_i_2 
       (.I0(\k_a_reg_n_0_[2] ),
        .I1(\k_a_reg_n_0_[3] ),
        .I2(lo_a[2]),
        .I3(lo_a[1]),
        .I4(lo_a[0]),
        .I5(\k_a_reg_n_0_[4] ),
        .O(\t_b[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[13]_i_1 
       (.I0(\t_b[16]_i_3_n_0 ),
        .I1(\t_b[14]_i_2_n_0 ),
        .I2(\k_a_reg_n_0_[0] ),
        .I3(\t_b[15]_i_2_n_0 ),
        .I4(\k_a_reg_n_0_[1] ),
        .I5(\t_b[13]_i_2_n_0 ),
        .O(\t_b[13]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000001331120)) 
    \t_b[13]_i_2 
       (.I0(\k_a_reg_n_0_[2] ),
        .I1(\k_a_reg_n_0_[4] ),
        .I2(lo_a[1]),
        .I3(lo_a[0]),
        .I4(lo_a[2]),
        .I5(\k_a_reg_n_0_[3] ),
        .O(\t_b[13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[14]_i_1 
       (.I0(\t_b[17]_i_2_n_0 ),
        .I1(\t_b[15]_i_2_n_0 ),
        .I2(\k_a_reg_n_0_[0] ),
        .I3(\t_b[16]_i_3_n_0 ),
        .I4(\k_a_reg_n_0_[1] ),
        .I5(\t_b[14]_i_2_n_0 ),
        .O(\t_b[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000030122100)) 
    \t_b[14]_i_2 
       (.I0(\k_a_reg_n_0_[2] ),
        .I1(\k_a_reg_n_0_[4] ),
        .I2(lo_a[1]),
        .I3(lo_a[0]),
        .I4(lo_a[2]),
        .I5(\k_a_reg_n_0_[3] ),
        .O(\t_b[14]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[15]_i_1 
       (.I0(\t_b[16]_i_2_n_0 ),
        .I1(\t_b[16]_i_3_n_0 ),
        .I2(\k_a_reg_n_0_[0] ),
        .I3(\t_b[17]_i_2_n_0 ),
        .I4(\k_a_reg_n_0_[1] ),
        .I5(\t_b[15]_i_2_n_0 ),
        .O(\t_b[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000023311000)) 
    \t_b[15]_i_2 
       (.I0(\k_a_reg_n_0_[2] ),
        .I1(\k_a_reg_n_0_[4] ),
        .I2(lo_a[1]),
        .I3(lo_a[0]),
        .I4(lo_a[2]),
        .I5(\k_a_reg_n_0_[3] ),
        .O(\t_b[15]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[16]_i_1 
       (.I0(\t_b[19]_i_2_n_0 ),
        .I1(\t_b[17]_i_2_n_0 ),
        .I2(\k_a_reg_n_0_[0] ),
        .I3(\t_b[16]_i_2_n_0 ),
        .I4(\k_a_reg_n_0_[1] ),
        .I5(\t_b[16]_i_3_n_0 ),
        .O(\t_b[16]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000004410)) 
    \t_b[16]_i_2 
       (.I0(\k_a_reg_n_0_[3] ),
        .I1(lo_a[1]),
        .I2(lo_a[2]),
        .I3(lo_a[0]),
        .I4(\k_a_reg_n_0_[4] ),
        .I5(\k_a_reg_n_0_[2] ),
        .O(\t_b[16]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000032222332)) 
    \t_b[16]_i_3 
       (.I0(\k_a_reg_n_0_[2] ),
        .I1(\k_a_reg_n_0_[4] ),
        .I2(lo_a[0]),
        .I3(lo_a[1]),
        .I4(lo_a[2]),
        .I5(\k_a_reg_n_0_[3] ),
        .O(\t_b[16]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT5 #(
    .INIT(32'hFF00B8B8)) 
    \t_b[17]_i_1 
       (.I0(\t_b[19]_i_2_n_0 ),
        .I1(\k_a_reg_n_0_[1] ),
        .I2(\t_b[17]_i_2_n_0 ),
        .I3(\t_b[18]_i_2_n_0 ),
        .I4(\k_a_reg_n_0_[0] ),
        .O(\t_b[17]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000054)) 
    \t_b[17]_i_2 
       (.I0(\k_a_reg_n_0_[3] ),
        .I1(lo_a[1]),
        .I2(lo_a[2]),
        .I3(lo_a[0]),
        .I4(\k_a_reg_n_0_[4] ),
        .I5(\k_a_reg_n_0_[2] ),
        .O(\t_b[17]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'h2F20)) 
    \t_b[18]_i_1 
       (.I0(\t_b[19]_i_2_n_0 ),
        .I1(\k_a_reg_n_0_[1] ),
        .I2(\k_a_reg_n_0_[0] ),
        .I3(\t_b[18]_i_2_n_0 ),
        .O(\t_b[18]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h01FF0100)) 
    \t_b[18]_i_2 
       (.I0(\k_a_reg_n_0_[3] ),
        .I1(\k_a_reg_n_0_[4] ),
        .I2(\k_a_reg_n_0_[2] ),
        .I3(\k_a_reg_n_0_[1] ),
        .I4(\t_b[16]_i_2_n_0 ),
        .O(\t_b[18]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000001FF0100)) 
    \t_b[19]_i_1 
       (.I0(\k_a_reg_n_0_[2] ),
        .I1(\k_a_reg_n_0_[4] ),
        .I2(\k_a_reg_n_0_[3] ),
        .I3(\k_a_reg_n_0_[0] ),
        .I4(\t_b[19]_i_2_n_0 ),
        .I5(\k_a_reg_n_0_[1] ),
        .O(\t_b[19]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000005400)) 
    \t_b[19]_i_2 
       (.I0(\k_a_reg_n_0_[3] ),
        .I1(lo_a[0]),
        .I2(lo_a[1]),
        .I3(lo_a[2]),
        .I4(\k_a_reg_n_0_[4] ),
        .I5(\k_a_reg_n_0_[2] ),
        .O(\t_b[19]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hB8B8B8B8FF33CC00)) 
    \t_b[1]_i_1 
       (.I0(\t_b[4]_i_2_n_0 ),
        .I1(\k_a_reg_n_0_[1] ),
        .I2(\t_b[2]_i_2_n_0 ),
        .I3(\t_b[3]_i_2_n_0 ),
        .I4(\t_b[1]_i_2_n_0 ),
        .I5(\k_a_reg_n_0_[0] ),
        .O(\t_b[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000A0D0E1A191700)) 
    \t_b[1]_i_2 
       (.I0(\k_a_reg_n_0_[2] ),
        .I1(\k_a_reg_n_0_[3] ),
        .I2(\k_a_reg_n_0_[4] ),
        .I3(lo_a[1]),
        .I4(lo_a[2]),
        .I5(lo_a[0]),
        .O(\t_b[1]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00000001)) 
    \t_b[20]_i_1 
       (.I0(\k_a_reg_n_0_[1] ),
        .I1(\k_a_reg_n_0_[3] ),
        .I2(\k_a_reg_n_0_[4] ),
        .I3(\k_a_reg_n_0_[2] ),
        .I4(\k_a_reg_n_0_[0] ),
        .O(\t_b[20]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[2]_i_1 
       (.I0(\t_b[5]_i_2_n_0 ),
        .I1(\t_b[3]_i_2_n_0 ),
        .I2(\k_a_reg_n_0_[0] ),
        .I3(\t_b[4]_i_2_n_0 ),
        .I4(\k_a_reg_n_0_[1] ),
        .I5(\t_b[2]_i_2_n_0 ),
        .O(\t_b[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h1808071116070800)) 
    \t_b[2]_i_2 
       (.I0(\k_a_reg_n_0_[2] ),
        .I1(\k_a_reg_n_0_[3] ),
        .I2(\k_a_reg_n_0_[4] ),
        .I3(lo_a[0]),
        .I4(lo_a[1]),
        .I5(lo_a[2]),
        .O(\t_b[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[3]_i_1 
       (.I0(\t_b[6]_i_2_n_0 ),
        .I1(\t_b[4]_i_2_n_0 ),
        .I2(\k_a_reg_n_0_[0] ),
        .I3(\t_b[5]_i_2_n_0 ),
        .I4(\k_a_reg_n_0_[1] ),
        .I5(\t_b[3]_i_2_n_0 ),
        .O(\t_b[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h151E0F031E0B0300)) 
    \t_b[3]_i_2 
       (.I0(\k_a_reg_n_0_[2] ),
        .I1(\k_a_reg_n_0_[3] ),
        .I2(\k_a_reg_n_0_[4] ),
        .I3(lo_a[0]),
        .I4(lo_a[2]),
        .I5(lo_a[1]),
        .O(\t_b[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[4]_i_1 
       (.I0(\t_b[7]_i_2_n_0 ),
        .I1(\t_b[5]_i_2_n_0 ),
        .I2(\k_a_reg_n_0_[0] ),
        .I3(\t_b[6]_i_2_n_0 ),
        .I4(\k_a_reg_n_0_[1] ),
        .I5(\t_b[4]_i_2_n_0 ),
        .O(\t_b[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h11111111D07D0190)) 
    \t_b[4]_i_2 
       (.I0(\k_a_reg_n_0_[2] ),
        .I1(\k_a_reg_n_0_[3] ),
        .I2(lo_a[1]),
        .I3(lo_a[2]),
        .I4(lo_a[0]),
        .I5(\k_a_reg_n_0_[4] ),
        .O(\t_b[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[5]_i_1 
       (.I0(\t_b[8]_i_2_n_0 ),
        .I1(\t_b[6]_i_2_n_0 ),
        .I2(\k_a_reg_n_0_[0] ),
        .I3(\t_b[7]_i_2_n_0 ),
        .I4(\k_a_reg_n_0_[1] ),
        .I5(\t_b[5]_i_2_n_0 ),
        .O(\t_b[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000001257E7C0)) 
    \t_b[5]_i_2 
       (.I0(\k_a_reg_n_0_[2] ),
        .I1(lo_a[2]),
        .I2(\k_a_reg_n_0_[3] ),
        .I3(lo_a[1]),
        .I4(lo_a[0]),
        .I5(\k_a_reg_n_0_[4] ),
        .O(\t_b[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[6]_i_1 
       (.I0(\t_b[9]_i_2_n_0 ),
        .I1(\t_b[7]_i_2_n_0 ),
        .I2(\k_a_reg_n_0_[0] ),
        .I3(\t_b[8]_i_2_n_0 ),
        .I4(\k_a_reg_n_0_[1] ),
        .I5(\t_b[6]_i_2_n_0 ),
        .O(\t_b[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000000CB433480)) 
    \t_b[6]_i_2 
       (.I0(\k_a_reg_n_0_[2] ),
        .I1(\k_a_reg_n_0_[3] ),
        .I2(lo_a[2]),
        .I3(lo_a[0]),
        .I4(lo_a[1]),
        .I5(\k_a_reg_n_0_[4] ),
        .O(\t_b[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[7]_i_1 
       (.I0(\t_b[10]_i_2_n_0 ),
        .I1(\t_b[8]_i_2_n_0 ),
        .I2(\k_a_reg_n_0_[0] ),
        .I3(\t_b[9]_i_2_n_0 ),
        .I4(\k_a_reg_n_0_[1] ),
        .I5(\t_b[7]_i_2_n_0 ),
        .O(\t_b[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000000AF71F510)) 
    \t_b[7]_i_2 
       (.I0(\k_a_reg_n_0_[2] ),
        .I1(\k_a_reg_n_0_[3] ),
        .I2(lo_a[1]),
        .I3(lo_a[2]),
        .I4(lo_a[0]),
        .I5(\k_a_reg_n_0_[4] ),
        .O(\t_b[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[8]_i_1 
       (.I0(\t_b[11]_i_2_n_0 ),
        .I1(\t_b[9]_i_2_n_0 ),
        .I2(\k_a_reg_n_0_[0] ),
        .I3(\t_b[10]_i_2_n_0 ),
        .I4(\k_a_reg_n_0_[1] ),
        .I5(\t_b[8]_i_2_n_0 ),
        .O(\t_b[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000000E888BEC8)) 
    \t_b[8]_i_2 
       (.I0(\k_a_reg_n_0_[2] ),
        .I1(\k_a_reg_n_0_[3] ),
        .I2(lo_a[1]),
        .I3(lo_a[0]),
        .I4(lo_a[2]),
        .I5(\k_a_reg_n_0_[4] ),
        .O(\t_b[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[9]_i_1 
       (.I0(\t_b[12]_i_2_n_0 ),
        .I1(\t_b[10]_i_2_n_0 ),
        .I2(\k_a_reg_n_0_[0] ),
        .I3(\t_b[11]_i_2_n_0 ),
        .I4(\k_a_reg_n_0_[1] ),
        .I5(\t_b[9]_i_2_n_0 ),
        .O(\t_b[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000003652360)) 
    \t_b[9]_i_2 
       (.I0(\k_a_reg_n_0_[2] ),
        .I1(\k_a_reg_n_0_[3] ),
        .I2(lo_a[2]),
        .I3(lo_a[0]),
        .I4(lo_a[1]),
        .I5(\k_a_reg_n_0_[4] ),
        .O(\t_b[9]_i_2_n_0 ));
  FDRE \t_b_reg[0] 
       (.C(clk),
        .CE(v_a),
        .D(\t_b[0]_i_1_n_0 ),
        .Q(t_b[0]),
        .R(1'b0));
  FDRE \t_b_reg[10] 
       (.C(clk),
        .CE(v_a),
        .D(\t_b[10]_i_1_n_0 ),
        .Q(t_b[10]),
        .R(1'b0));
  FDRE \t_b_reg[11] 
       (.C(clk),
        .CE(v_a),
        .D(\t_b[11]_i_1_n_0 ),
        .Q(t_b[11]),
        .R(1'b0));
  FDRE \t_b_reg[12] 
       (.C(clk),
        .CE(v_a),
        .D(\t_b[12]_i_1_n_0 ),
        .Q(t_b[12]),
        .R(1'b0));
  FDRE \t_b_reg[13] 
       (.C(clk),
        .CE(v_a),
        .D(\t_b[13]_i_1_n_0 ),
        .Q(t_b[13]),
        .R(1'b0));
  FDRE \t_b_reg[14] 
       (.C(clk),
        .CE(v_a),
        .D(\t_b[14]_i_1_n_0 ),
        .Q(t_b[14]),
        .R(1'b0));
  FDRE \t_b_reg[15] 
       (.C(clk),
        .CE(v_a),
        .D(\t_b[15]_i_1_n_0 ),
        .Q(t_b[15]),
        .R(1'b0));
  FDRE \t_b_reg[16] 
       (.C(clk),
        .CE(v_a),
        .D(\t_b[16]_i_1_n_0 ),
        .Q(t_b[16]),
        .R(1'b0));
  FDRE \t_b_reg[17] 
       (.C(clk),
        .CE(v_a),
        .D(\t_b[17]_i_1_n_0 ),
        .Q(t_b[17]),
        .R(1'b0));
  FDRE \t_b_reg[18] 
       (.C(clk),
        .CE(v_a),
        .D(\t_b[18]_i_1_n_0 ),
        .Q(t_b[18]),
        .R(1'b0));
  FDRE \t_b_reg[19] 
       (.C(clk),
        .CE(v_a),
        .D(\t_b[19]_i_1_n_0 ),
        .Q(t_b[19]),
        .R(1'b0));
  FDRE \t_b_reg[1] 
       (.C(clk),
        .CE(v_a),
        .D(\t_b[1]_i_1_n_0 ),
        .Q(t_b[1]),
        .R(1'b0));
  FDRE \t_b_reg[20] 
       (.C(clk),
        .CE(v_a),
        .D(\t_b[20]_i_1_n_0 ),
        .Q(t_b[20]),
        .R(1'b0));
  FDRE \t_b_reg[2] 
       (.C(clk),
        .CE(v_a),
        .D(\t_b[2]_i_1_n_0 ),
        .Q(t_b[2]),
        .R(1'b0));
  FDRE \t_b_reg[3] 
       (.C(clk),
        .CE(v_a),
        .D(\t_b[3]_i_1_n_0 ),
        .Q(t_b[3]),
        .R(1'b0));
  FDRE \t_b_reg[4] 
       (.C(clk),
        .CE(v_a),
        .D(\t_b[4]_i_1_n_0 ),
        .Q(t_b[4]),
        .R(1'b0));
  FDRE \t_b_reg[5] 
       (.C(clk),
        .CE(v_a),
        .D(\t_b[5]_i_1_n_0 ),
        .Q(t_b[5]),
        .R(1'b0));
  FDRE \t_b_reg[6] 
       (.C(clk),
        .CE(v_a),
        .D(\t_b[6]_i_1_n_0 ),
        .Q(t_b[6]),
        .R(1'b0));
  FDRE \t_b_reg[7] 
       (.C(clk),
        .CE(v_a),
        .D(\t_b[7]_i_1_n_0 ),
        .Q(t_b[7]),
        .R(1'b0));
  FDRE \t_b_reg[8] 
       (.C(clk),
        .CE(v_a),
        .D(\t_b[8]_i_1_n_0 ),
        .Q(t_b[8]),
        .R(1'b0));
  FDRE \t_b_reg[9] 
       (.C(clk),
        .CE(v_a),
        .D(\t_b[9]_i_1_n_0 ),
        .Q(t_b[9]),
        .R(1'b0));
  LUT3 #(
    .INIT(8'h80)) 
    v_a_i_1
       (.I0(on_q),
        .I1(s_axis_tvalid),
        .I2(Q[2]),
        .O(E));
  FDRE v_a_reg
       (.C(clk),
        .CE(1'b1),
        .D(E),
        .Q(v_a),
        .R(p_0_in));
  FDRE v_b_reg
       (.C(clk),
        .CE(1'b1),
        .D(v_a),
        .Q(v_b),
        .R(p_0_in));
  LUT5 #(
    .INIT(32'h88800000)) 
    zero_b0
       (.I0(\ds_a_reg_n_0_[3] ),
        .I1(\ds_a_reg_n_0_[2] ),
        .I2(\ds_a_reg_n_0_[1] ),
        .I3(\ds_a_reg_n_0_[0] ),
        .I4(\ds_a_reg_n_0_[4] ),
        .O(zero_b0_n_0));
  FDRE zero_b_reg
       (.C(clk),
        .CE(v_a),
        .D(zero_b0_n_0),
        .Q(zero_b),
        .R(1'b0));
endmodule

module softmax_out_fifo
   (dout_vld_reg_0,
    D,
    E,
    m_axis_tready_0,
    dout,
    \dout_reg[8]_0 ,
    \dout_reg[8]_1 ,
    p_0_in,
    clk,
    m_axis_tready,
    Q,
    \credit_reg[0] ,
    \credit_reg[0]_0 ,
    busy_reg,
    busy,
    done,
    \wr_ptr_reg[5]_0 ,
    wr_data);
  output dout_vld_reg_0;
  output [4:0]D;
  output [0:0]E;
  output m_axis_tready_0;
  output [8:0]dout;
  output \dout_reg[8]_0 ;
  output \dout_reg[8]_1 ;
  input p_0_in;
  input clk;
  input m_axis_tready;
  input [5:0]Q;
  input \credit_reg[0] ;
  input [1:0]\credit_reg[0]_0 ;
  input busy_reg;
  input busy;
  input done;
  input [0:0]\wr_ptr_reg[5]_0 ;
  input [8:0]wr_data;

  wire [4:0]D;
  wire [0:0]E;
  wire [5:0]Q;
  wire busy;
  wire busy_reg;
  wire clk;
  wire \credit[4]_i_2_n_0 ;
  wire \credit[5]_i_3_n_0 ;
  wire \credit_reg[0] ;
  wire [1:0]\credit_reg[0]_0 ;
  wire done;
  wire [8:0]dout;
  wire [8:0]dout0;
  wire \dout[7]_i_1_n_0 ;
  wire \dout[7]_i_2_n_0 ;
  wire \dout[7]_i_3_n_0 ;
  wire \dout_reg[8]_0 ;
  wire \dout_reg[8]_1 ;
  wire dout_vld_i_1_n_0;
  wire dout_vld_reg_0;
  wire m_axis_tready;
  wire m_axis_tready_0;
  wire p_0_in;
  wire [5:0]p_0_in__0;
  wire [5:0]p_0_in__0__0;
  wire [4:0]rd_ptr_reg;
  wire \rd_ptr_reg_n_0_[5] ;
  wire [8:0]wr_data;
  wire [4:0]wr_ptr_reg;
  wire [0:0]\wr_ptr_reg[5]_0 ;
  wire \wr_ptr_reg_n_0_[5] ;
  wire [1:0]NLW_mem_reg_0_31_0_5_DOD_UNCONNECTED;
  wire [1:1]NLW_mem_reg_0_31_6_8_DOB_UNCONNECTED;
  wire [1:0]NLW_mem_reg_0_31_6_8_DOC_UNCONNECTED;
  wire [1:0]NLW_mem_reg_0_31_6_8_DOD_UNCONNECTED;

  LUT4 #(
    .INIT(16'h8000)) 
    \FSM_onehot_state[6]_i_2 
       (.I0(m_axis_tready),
        .I1(dout_vld_reg_0),
        .I2(\credit_reg[0]_0 [0]),
        .I3(dout[8]),
        .O(m_axis_tready_0));
  LUT6 #(
    .INIT(64'hBFFFFFFFAAAAAAAA)) 
    busy_i_2
       (.I0(busy_reg),
        .I1(dout[8]),
        .I2(\credit_reg[0]_0 [0]),
        .I3(dout_vld_reg_0),
        .I4(m_axis_tready),
        .I5(busy),
        .O(\dout_reg[8]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair90" *) 
  LUT3 #(
    .INIT(8'h69)) 
    \credit[1]_i_1 
       (.I0(Q[0]),
        .I1(\credit[4]_i_2_n_0 ),
        .I2(Q[1]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair90" *) 
  LUT4 #(
    .INIT(16'h78E1)) 
    \credit[2]_i_1 
       (.I0(Q[0]),
        .I1(\credit[4]_i_2_n_0 ),
        .I2(Q[2]),
        .I3(Q[1]),
        .O(D[1]));
  LUT5 #(
    .INIT(32'h7F80FE01)) 
    \credit[3]_i_1 
       (.I0(Q[0]),
        .I1(\credit[4]_i_2_n_0 ),
        .I2(Q[1]),
        .I3(Q[3]),
        .I4(Q[2]),
        .O(D[2]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAA9)) 
    \credit[4]_i_1 
       (.I0(Q[4]),
        .I1(Q[0]),
        .I2(\credit[4]_i_2_n_0 ),
        .I3(Q[1]),
        .I4(Q[3]),
        .I5(Q[2]),
        .O(D[3]));
  LUT6 #(
    .INIT(64'h7070007000000000)) 
    \credit[4]_i_2 
       (.I0(m_axis_tready),
        .I1(dout_vld_reg_0),
        .I2(\credit_reg[0]_0 [0]),
        .I3(Q[5]),
        .I4(\credit_reg[0]_0 [1]),
        .I5(\credit_reg[0] ),
        .O(\credit[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h75FF8A008A008A00)) 
    \credit[5]_i_1 
       (.I0(\credit_reg[0] ),
        .I1(\credit_reg[0]_0 [1]),
        .I2(Q[5]),
        .I3(\credit_reg[0]_0 [0]),
        .I4(dout_vld_reg_0),
        .I5(m_axis_tready),
        .O(E));
  LUT5 #(
    .INIT(32'h6AAAAAA9)) 
    \credit[5]_i_2 
       (.I0(Q[5]),
        .I1(Q[4]),
        .I2(Q[2]),
        .I3(Q[3]),
        .I4(\credit[5]_i_3_n_0 ),
        .O(D[4]));
  LUT4 #(
    .INIT(16'hD554)) 
    \credit[5]_i_3 
       (.I0(Q[2]),
        .I1(Q[1]),
        .I2(\credit[4]_i_2_n_0 ),
        .I3(Q[0]),
        .O(\credit[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hD5555555C0000000)) 
    done_i_1
       (.I0(busy_reg),
        .I1(dout[8]),
        .I2(\credit_reg[0]_0 [0]),
        .I3(dout_vld_reg_0),
        .I4(m_axis_tready),
        .I5(done),
        .O(\dout_reg[8]_1 ));
  LUT4 #(
    .INIT(16'hD0DD)) 
    \dout[7]_i_1 
       (.I0(dout_vld_reg_0),
        .I1(m_axis_tready),
        .I2(\dout[7]_i_2_n_0 ),
        .I3(\dout[7]_i_3_n_0 ),
        .O(\dout[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6FF6FFFFFFFF6FF6)) 
    \dout[7]_i_2 
       (.I0(wr_ptr_reg[0]),
        .I1(rd_ptr_reg[0]),
        .I2(rd_ptr_reg[2]),
        .I3(wr_ptr_reg[2]),
        .I4(rd_ptr_reg[1]),
        .I5(wr_ptr_reg[1]),
        .O(\dout[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    \dout[7]_i_3 
       (.I0(\rd_ptr_reg_n_0_[5] ),
        .I1(\wr_ptr_reg_n_0_[5] ),
        .I2(rd_ptr_reg[4]),
        .I3(wr_ptr_reg[4]),
        .I4(wr_ptr_reg[3]),
        .I5(rd_ptr_reg[3]),
        .O(\dout[7]_i_3_n_0 ));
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
  LUT4 #(
    .INIT(16'hF2FF)) 
    dout_vld_i_1
       (.I0(dout_vld_reg_0),
        .I1(m_axis_tready),
        .I2(\dout[7]_i_2_n_0 ),
        .I3(\dout[7]_i_3_n_0 ),
        .O(dout_vld_i_1_n_0));
  FDRE dout_vld_reg
       (.C(clk),
        .CE(1'b1),
        .D(dout_vld_i_1_n_0),
        .Q(dout_vld_reg_0),
        .R(p_0_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "288" *) 
  (* RTL_RAM_NAME = "u_fifo/mem" *) 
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
  (* RTL_RAM_NAME = "u_fifo/mem" *) 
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
  LUT1 #(
    .INIT(2'h1)) 
    \rd_ptr[0]_i_1 
       (.I0(rd_ptr_reg[0]),
        .O(p_0_in__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair91" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rd_ptr[1]_i_1 
       (.I0(rd_ptr_reg[0]),
        .I1(rd_ptr_reg[1]),
        .O(p_0_in__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair91" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \rd_ptr[2]_i_1 
       (.I0(rd_ptr_reg[2]),
        .I1(rd_ptr_reg[1]),
        .I2(rd_ptr_reg[0]),
        .O(p_0_in__0[2]));
  (* SOFT_HLUTNM = "soft_lutpair88" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \rd_ptr[3]_i_1 
       (.I0(rd_ptr_reg[3]),
        .I1(rd_ptr_reg[0]),
        .I2(rd_ptr_reg[1]),
        .I3(rd_ptr_reg[2]),
        .O(p_0_in__0[3]));
  (* SOFT_HLUTNM = "soft_lutpair88" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \rd_ptr[4]_i_1 
       (.I0(rd_ptr_reg[4]),
        .I1(rd_ptr_reg[2]),
        .I2(rd_ptr_reg[1]),
        .I3(rd_ptr_reg[0]),
        .I4(rd_ptr_reg[3]),
        .O(p_0_in__0[4]));
  (* \PinAttr:I4:HOLD_DETOUR  = "149" *) 
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \rd_ptr[5]_i_1 
       (.I0(\rd_ptr_reg_n_0_[5] ),
        .I1(rd_ptr_reg[3]),
        .I2(rd_ptr_reg[0]),
        .I3(rd_ptr_reg[1]),
        .I4(rd_ptr_reg[2]),
        .I5(rd_ptr_reg[4]),
        .O(p_0_in__0[5]));
  FDRE \rd_ptr_reg[0] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in__0[0]),
        .Q(rd_ptr_reg[0]),
        .R(p_0_in));
  FDRE \rd_ptr_reg[1] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in__0[1]),
        .Q(rd_ptr_reg[1]),
        .R(p_0_in));
  FDRE \rd_ptr_reg[2] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in__0[2]),
        .Q(rd_ptr_reg[2]),
        .R(p_0_in));
  FDRE \rd_ptr_reg[3] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in__0[3]),
        .Q(rd_ptr_reg[3]),
        .R(p_0_in));
  FDRE \rd_ptr_reg[4] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in__0[4]),
        .Q(rd_ptr_reg[4]),
        .R(p_0_in));
  FDRE \rd_ptr_reg[5] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in__0[5]),
        .Q(\rd_ptr_reg_n_0_[5] ),
        .R(p_0_in));
  LUT1 #(
    .INIT(2'h1)) 
    \wr_ptr[0]_i_1 
       (.I0(wr_ptr_reg[0]),
        .O(p_0_in__0__0[0]));
  (* \PinAttr:I1:HOLD_DETOUR  = "192" *) 
  (* SOFT_HLUTNM = "soft_lutpair92" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \wr_ptr[1]_i_1 
       (.I0(wr_ptr_reg[0]),
        .I1(wr_ptr_reg[1]),
        .O(p_0_in__0__0[1]));
  (* \PinAttr:I1:HOLD_DETOUR  = "192" *) 
  (* SOFT_HLUTNM = "soft_lutpair92" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \wr_ptr[2]_i_1 
       (.I0(wr_ptr_reg[2]),
        .I1(wr_ptr_reg[1]),
        .I2(wr_ptr_reg[0]),
        .O(p_0_in__0__0[2]));
  (* \PinAttr:I0:HOLD_DETOUR  = "196" *) 
  (* SOFT_HLUTNM = "soft_lutpair89" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \wr_ptr[3]_i_1 
       (.I0(wr_ptr_reg[3]),
        .I1(wr_ptr_reg[0]),
        .I2(wr_ptr_reg[1]),
        .I3(wr_ptr_reg[2]),
        .O(p_0_in__0__0[3]));
  (* \PinAttr:I4:HOLD_DETOUR  = "196" *) 
  (* SOFT_HLUTNM = "soft_lutpair89" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \wr_ptr[4]_i_1 
       (.I0(wr_ptr_reg[4]),
        .I1(wr_ptr_reg[2]),
        .I2(wr_ptr_reg[1]),
        .I3(wr_ptr_reg[0]),
        .I4(wr_ptr_reg[3]),
        .O(p_0_in__0__0[4]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \wr_ptr[5]_i_1 
       (.I0(\wr_ptr_reg_n_0_[5] ),
        .I1(wr_ptr_reg[3]),
        .I2(wr_ptr_reg[0]),
        .I3(wr_ptr_reg[1]),
        .I4(wr_ptr_reg[2]),
        .I5(wr_ptr_reg[4]),
        .O(p_0_in__0__0[5]));
  FDRE \wr_ptr_reg[0] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0__0[0]),
        .Q(wr_ptr_reg[0]),
        .R(p_0_in));
  FDRE \wr_ptr_reg[1] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0__0[1]),
        .Q(wr_ptr_reg[1]),
        .R(p_0_in));
  FDRE \wr_ptr_reg[2] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0__0[2]),
        .Q(wr_ptr_reg[2]),
        .R(p_0_in));
  FDRE \wr_ptr_reg[3] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0__0[3]),
        .Q(wr_ptr_reg[3]),
        .R(p_0_in));
  FDRE \wr_ptr_reg[4] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0__0[4]),
        .Q(wr_ptr_reg[4]),
        .R(p_0_in));
  FDRE \wr_ptr_reg[5] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0__0[5]),
        .Q(\wr_ptr_reg_n_0_[5] ),
        .R(p_0_in));
endmodule

module softmax_recip
   (out,
    SR,
    \FSM_sequential_st_reg[1]_0 ,
    mul_b,
    \mul_b_reg[24]_0 ,
    \FSM_onehot_state_reg[5] ,
    rd_is_last_reg,
    \rm_reg[23]_i_3_0 ,
    Q,
    in10,
    on_q,
    rd_is_last,
    iss_run_reg,
    iss_run_reg_0,
    rd_is_last_reg_0,
    rd_is_last_reg_1,
    rd_is_last_reg_2,
    p_0_in,
    clk,
    \it_cnt_reg[2]_0 ,
    D,
    \idx_r_reg[5]_0 ,
    \s_q_reg[16]_0 ,
    \s_q_reg[24]_0 ,
    guard);
  output [23:0]out;
  output [0:0]SR;
  output \FSM_sequential_st_reg[1]_0 ;
  output [7:0]mul_b;
  output [24:0]\mul_b_reg[24]_0 ;
  output \FSM_onehot_state_reg[5] ;
  output rd_is_last_reg;
  input [24:0]\rm_reg[23]_i_3_0 ;
  input [3:0]Q;
  input [23:0]in10;
  input on_q;
  input rd_is_last;
  input iss_run_reg;
  input iss_run_reg_0;
  input rd_is_last_reg_0;
  input rd_is_last_reg_1;
  input rd_is_last_reg_2;
  input p_0_in;
  input clk;
  input [2:0]\it_cnt_reg[2]_0 ;
  input [3:0]D;
  input [5:0]\idx_r_reg[5]_0 ;
  input [0:0]\s_q_reg[16]_0 ;
  input [23:0]\s_q_reg[24]_0 ;
  input guard;

  wire [3:0]D;
  wire \FSM_onehot_state_reg[5] ;
  wire \FSM_sequential_st[0]_i_1_n_0 ;
  wire \FSM_sequential_st[1]_i_1_n_0 ;
  wire \FSM_sequential_st[2]_i_1_n_0 ;
  wire \FSM_sequential_st_reg[1]_0 ;
  wire [3:0]Q;
  wire [0:0]SR;
  wire clk;
  wire \g_seed.u_seed_n_0 ;
  wire \g_seed.u_seed_n_1 ;
  wire \g_seed.u_seed_n_10 ;
  wire \g_seed.u_seed_n_11 ;
  wire \g_seed.u_seed_n_12 ;
  wire \g_seed.u_seed_n_13 ;
  wire \g_seed.u_seed_n_14 ;
  wire \g_seed.u_seed_n_15 ;
  wire \g_seed.u_seed_n_2 ;
  wire \g_seed.u_seed_n_3 ;
  wire \g_seed.u_seed_n_4 ;
  wire \g_seed.u_seed_n_5 ;
  wire \g_seed.u_seed_n_6 ;
  wire \g_seed.u_seed_n_7 ;
  wire \g_seed.u_seed_n_8 ;
  wire \g_seed.u_seed_n_9 ;
  wire guard;
  wire [5:0]idx_r;
  wire [5:0]\idx_r_reg[5]_0 ;
  wire [23:0]in10;
  wire [23:0]in8;
  wire iss_run_reg;
  wire iss_run_reg_0;
  wire \it_cnt[0]_i_1_n_0 ;
  wire \it_cnt[1]_i_1_n_0 ;
  wire \it_cnt[2]_i_1_n_0 ;
  wire \it_cnt[2]_i_2_n_0 ;
  wire [2:0]\it_cnt_reg[2]_0 ;
  wire \it_cnt_reg_n_0_[0] ;
  wire \it_cnt_reg_n_0_[1] ;
  wire \it_cnt_reg_n_0_[2] ;
  wire [3:0]k_r;
  wire \k_r[3]_i_1_n_0 ;
  wire [7:0]mul_b;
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
  wire [24:0]\mul_b_reg[24]_0 ;
  wire on_q;
  (* RTL_KEEP = "true" *) wire [23:0]out;
  wire p_0_in;
  wire rd_is_last;
  wire rd_is_last_reg;
  wire rd_is_last_reg_0;
  wire rd_is_last_reg_1;
  wire rd_is_last_reg_2;
  wire \rm[0]_i_1_n_0 ;
  wire \rm[0]_i_2_n_0 ;
  wire \rm[10]_i_1_n_0 ;
  wire \rm[10]_i_2_n_0 ;
  wire \rm[10]_i_3_n_0 ;
  wire \rm[11]_i_1_n_0 ;
  wire \rm[11]_i_3_n_0 ;
  wire \rm[11]_i_4_n_0 ;
  wire \rm[11]_i_5_n_0 ;
  wire \rm[11]_i_6_n_0 ;
  wire \rm[11]_i_7_n_0 ;
  wire \rm[11]_i_8_n_0 ;
  wire \rm[12]_i_1_n_0 ;
  wire \rm[12]_i_2_n_0 ;
  wire \rm[12]_i_3_n_0 ;
  wire \rm[13]_i_1_n_0 ;
  wire \rm[13]_i_2_n_0 ;
  wire \rm[13]_i_3_n_0 ;
  wire \rm[14]_i_1_n_0 ;
  wire \rm[14]_i_2_n_0 ;
  wire \rm[14]_i_3_n_0 ;
  wire \rm[15]_i_1_n_0 ;
  wire \rm[15]_i_3_n_0 ;
  wire \rm[15]_i_4_n_0 ;
  wire \rm[15]_i_5_n_0 ;
  wire \rm[15]_i_6_n_0 ;
  wire \rm[15]_i_7_n_0 ;
  wire \rm[15]_i_8_n_0 ;
  wire \rm[16]_i_1_n_0 ;
  wire \rm[16]_i_2_n_0 ;
  wire \rm[16]_i_3_n_0 ;
  wire \rm[17]_i_1_n_0 ;
  wire \rm[17]_i_2_n_0 ;
  wire \rm[17]_i_4_n_0 ;
  wire \rm[18]_i_1_n_0 ;
  wire \rm[18]_i_2_n_0 ;
  wire \rm[18]_i_3_n_0 ;
  wire \rm[19]_i_1_n_0 ;
  wire \rm[19]_i_3_n_0 ;
  wire \rm[19]_i_4_n_0 ;
  wire \rm[19]_i_5_n_0 ;
  wire \rm[19]_i_6_n_0 ;
  wire \rm[19]_i_7_n_0 ;
  wire \rm[1]_i_1_n_0 ;
  wire \rm[1]_i_2_n_0 ;
  wire \rm[20]_i_1_n_0 ;
  wire \rm[20]_i_2_n_0 ;
  wire \rm[21]_i_1_n_0 ;
  wire \rm[21]_i_2_n_0 ;
  wire \rm[22]_i_1_n_0 ;
  wire \rm[22]_i_2_n_0 ;
  wire \rm[23]_i_1_n_0 ;
  wire \rm[23]_i_2_n_0 ;
  wire \rm[23]_i_4_n_0 ;
  wire \rm[23]_i_5_n_0 ;
  wire \rm[23]_i_6_n_0 ;
  wire \rm[23]_i_7_n_0 ;
  wire \rm[23]_i_8_n_0 ;
  wire \rm[23]_i_9_n_0 ;
  wire \rm[2]_i_1_n_0 ;
  wire \rm[2]_i_2_n_0 ;
  wire \rm[3]_i_1_n_0 ;
  wire \rm[3]_i_3_n_0 ;
  wire \rm[3]_i_4_n_0 ;
  wire \rm[3]_i_5_n_0 ;
  wire \rm[3]_i_6_n_0 ;
  wire \rm[3]_i_7_n_0 ;
  wire \rm[3]_i_8_n_0 ;
  wire \rm[4]_i_1_n_0 ;
  wire \rm[4]_i_2_n_0 ;
  wire \rm[4]_i_3_n_0 ;
  wire \rm[5]_i_1_n_0 ;
  wire \rm[5]_i_2_n_0 ;
  wire \rm[5]_i_3_n_0 ;
  wire \rm[6]_i_1_n_0 ;
  wire \rm[6]_i_2_n_0 ;
  wire \rm[6]_i_3_n_0 ;
  wire \rm[7]_i_1_n_0 ;
  wire \rm[7]_i_3_n_0 ;
  wire \rm[7]_i_4_n_0 ;
  wire \rm[7]_i_5_n_0 ;
  wire \rm[7]_i_6_n_0 ;
  wire \rm[7]_i_7_n_0 ;
  wire \rm[7]_i_8_n_0 ;
  wire \rm[8]_i_1_n_0 ;
  wire \rm[8]_i_2_n_0 ;
  wire \rm[8]_i_3_n_0 ;
  wire \rm[9]_i_1_n_0 ;
  wire \rm[9]_i_2_n_0 ;
  wire \rm[9]_i_3_n_0 ;
  wire \rm_reg[11]_i_2_n_0 ;
  wire \rm_reg[15]_i_2_n_0 ;
  wire \rm_reg[19]_i_2_n_0 ;
  wire [24:0]\rm_reg[23]_i_3_0 ;
  wire \rm_reg[3]_i_2_n_0 ;
  wire \rm_reg[7]_i_2_n_0 ;
  wire \s_q[24]_i_1_n_0 ;
  wire [0:0]\s_q_reg[16]_0 ;
  wire [23:0]\s_q_reg[24]_0 ;
  wire \s_q_reg_n_0_[0] ;
  wire \s_q_reg_n_0_[10] ;
  wire \s_q_reg_n_0_[11] ;
  wire \s_q_reg_n_0_[12] ;
  wire \s_q_reg_n_0_[13] ;
  wire \s_q_reg_n_0_[14] ;
  wire \s_q_reg_n_0_[15] ;
  wire \s_q_reg_n_0_[16] ;
  wire \s_q_reg_n_0_[17] ;
  wire \s_q_reg_n_0_[18] ;
  wire \s_q_reg_n_0_[19] ;
  wire \s_q_reg_n_0_[1] ;
  wire \s_q_reg_n_0_[20] ;
  wire \s_q_reg_n_0_[21] ;
  wire \s_q_reg_n_0_[22] ;
  wire \s_q_reg_n_0_[23] ;
  wire \s_q_reg_n_0_[24] ;
  wire \s_q_reg_n_0_[2] ;
  wire \s_q_reg_n_0_[3] ;
  wire \s_q_reg_n_0_[4] ;
  wire \s_q_reg_n_0_[5] ;
  wire \s_q_reg_n_0_[6] ;
  wire \s_q_reg_n_0_[7] ;
  wire \s_q_reg_n_0_[8] ;
  wire \s_q_reg_n_0_[9] ;
  wire [2:0]st;
  wire [2:1]st__0;
  wire wait_done;
  wire \wcnt[0]_i_1_n_0 ;
  wire \wcnt[1]_i_1_n_0 ;
  wire \wcnt[2]_i_1_n_0 ;
  wire \wcnt_reg_n_0_[0] ;
  wire \wcnt_reg_n_0_[1] ;
  wire \wcnt_reg_n_0_[2] ;
  wire [2:0]\NLW_rm_reg[11]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_rm_reg[15]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_rm_reg[19]_i_2_CO_UNCONNECTED ;
  wire [3:0]\NLW_rm_reg[23]_i_3_CO_UNCONNECTED ;
  wire [2:0]\NLW_rm_reg[3]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_rm_reg[7]_i_2_CO_UNCONNECTED ;

  LUT5 #(
    .INIT(32'hFF4400B8)) 
    \FSM_sequential_st[0]_i_1 
       (.I0(wait_done),
        .I1(st[1]),
        .I2(Q[2]),
        .I3(st[2]),
        .I4(st[0]),
        .O(\FSM_sequential_st[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hF0F0BABAFAFABAB0)) 
    \FSM_sequential_st[1]_i_1 
       (.I0(st__0[1]),
        .I1(wait_done),
        .I2(st[1]),
        .I3(Q[2]),
        .I4(st[2]),
        .I5(st[0]),
        .O(\FSM_sequential_st[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h5545555555540000)) 
    \FSM_sequential_st[1]_i_2 
       (.I0(st[2]),
        .I1(\it_cnt_reg_n_0_[1] ),
        .I2(\it_cnt_reg_n_0_[0] ),
        .I3(\it_cnt_reg_n_0_[2] ),
        .I4(st[0]),
        .I5(st[1]),
        .O(st__0[1]));
  LUT6 #(
    .INIT(64'hFFFF8A8AFAFA8A80)) 
    \FSM_sequential_st[2]_i_1 
       (.I0(st__0[2]),
        .I1(wait_done),
        .I2(st[1]),
        .I3(Q[2]),
        .I4(st[2]),
        .I5(st[0]),
        .O(\FSM_sequential_st[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000040000000004)) 
    \FSM_sequential_st[2]_i_2 
       (.I0(st[2]),
        .I1(st[0]),
        .I2(\it_cnt_reg_n_0_[1] ),
        .I3(\it_cnt_reg_n_0_[0] ),
        .I4(\it_cnt_reg_n_0_[2] ),
        .I5(st[1]),
        .O(st__0[2]));
  LUT3 #(
    .INIT(8'h04)) 
    \FSM_sequential_st[2]_i_3 
       (.I0(\wcnt_reg_n_0_[0] ),
        .I1(\wcnt_reg_n_0_[2] ),
        .I2(\wcnt_reg_n_0_[1] ),
        .O(wait_done));
  (* FSM_ENCODED_STATES = "R_IDLE:000,R_LOD:001,R_M2:011,R_M1:010,R_DONE:100" *) 
  FDRE \FSM_sequential_st_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_st[0]_i_1_n_0 ),
        .Q(st[0]),
        .R(p_0_in));
  (* FSM_ENCODED_STATES = "R_IDLE:000,R_LOD:001,R_M2:011,R_M1:010,R_DONE:100" *) 
  FDRE \FSM_sequential_st_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_st[1]_i_1_n_0 ),
        .Q(st[1]),
        .R(p_0_in));
  (* FSM_ENCODED_STATES = "R_IDLE:000,R_LOD:001,R_M2:011,R_M1:010,R_DONE:100" *) 
  FDRE \FSM_sequential_st_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_st[2]_i_1_n_0 ),
        .Q(st[2]),
        .R(p_0_in));
  softmax_seed_rom \g_seed.u_seed 
       (.Q(idx_r),
        .\idx_r_reg[4] (\g_seed.u_seed_n_13 ),
        .\idx_r_reg[5] (\g_seed.u_seed_n_0 ),
        .\idx_r_reg[5]_0 (\g_seed.u_seed_n_1 ),
        .\idx_r_reg[5]_1 (\g_seed.u_seed_n_2 ),
        .\idx_r_reg[5]_10 (\g_seed.u_seed_n_11 ),
        .\idx_r_reg[5]_11 (\g_seed.u_seed_n_12 ),
        .\idx_r_reg[5]_12 (\g_seed.u_seed_n_14 ),
        .\idx_r_reg[5]_13 (\g_seed.u_seed_n_15 ),
        .\idx_r_reg[5]_2 (\g_seed.u_seed_n_3 ),
        .\idx_r_reg[5]_3 (\g_seed.u_seed_n_4 ),
        .\idx_r_reg[5]_4 (\g_seed.u_seed_n_5 ),
        .\idx_r_reg[5]_5 (\g_seed.u_seed_n_6 ),
        .\idx_r_reg[5]_6 (\g_seed.u_seed_n_7 ),
        .\idx_r_reg[5]_7 (\g_seed.u_seed_n_8 ),
        .\idx_r_reg[5]_8 (\g_seed.u_seed_n_9 ),
        .\idx_r_reg[5]_9 (\g_seed.u_seed_n_10 ));
  FDRE \idx_r_reg[0] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\idx_r_reg[5]_0 [0]),
        .Q(idx_r[0]),
        .R(1'b0));
  FDRE \idx_r_reg[1] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\idx_r_reg[5]_0 [1]),
        .Q(idx_r[1]),
        .R(1'b0));
  FDRE \idx_r_reg[2] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\idx_r_reg[5]_0 [2]),
        .Q(idx_r[2]),
        .R(1'b0));
  FDRE \idx_r_reg[3] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\idx_r_reg[5]_0 [3]),
        .Q(idx_r[3]),
        .R(1'b0));
  FDRE \idx_r_reg[4] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\idx_r_reg[5]_0 [4]),
        .Q(idx_r[4]),
        .R(1'b0));
  FDRE \idx_r_reg[5] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\idx_r_reg[5]_0 [5]),
        .Q(idx_r[5]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hFFFFAEFFAEAEAEAE)) 
    iss_run_i_1
       (.I0(\FSM_sequential_st_reg[1]_0 ),
        .I1(Q[3]),
        .I2(on_q),
        .I3(rd_is_last),
        .I4(iss_run_reg),
        .I5(iss_run_reg_0),
        .O(\FSM_onehot_state_reg[5] ));
  LUT4 #(
    .INIT(16'h1000)) 
    iss_run_i_2
       (.I0(st[1]),
        .I1(st[0]),
        .I2(st[2]),
        .I3(Q[1]),
        .O(\FSM_sequential_st_reg[1]_0 ));
  LUT4 #(
    .INIT(16'h4FE0)) 
    \it_cnt[0]_i_1 
       (.I0(st[0]),
        .I1(\it_cnt_reg[2]_0 [0]),
        .I2(\it_cnt[2]_i_2_n_0 ),
        .I3(\it_cnt_reg_n_0_[0] ),
        .O(\it_cnt[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8FF7400)) 
    \it_cnt[1]_i_1 
       (.I0(\it_cnt_reg_n_0_[0] ),
        .I1(st[0]),
        .I2(\it_cnt_reg[2]_0 [1]),
        .I3(\it_cnt[2]_i_2_n_0 ),
        .I4(\it_cnt_reg_n_0_[1] ),
        .O(\it_cnt[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEFE0FFFF1F100000)) 
    \it_cnt[2]_i_1 
       (.I0(\it_cnt_reg_n_0_[1] ),
        .I1(\it_cnt_reg_n_0_[0] ),
        .I2(st[0]),
        .I3(\it_cnt_reg[2]_0 [2]),
        .I4(\it_cnt[2]_i_2_n_0 ),
        .I5(\it_cnt_reg_n_0_[2] ),
        .O(\it_cnt[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00008830)) 
    \it_cnt[2]_i_2 
       (.I0(wait_done),
        .I1(st[0]),
        .I2(Q[2]),
        .I3(st[1]),
        .I4(st[2]),
        .O(\it_cnt[2]_i_2_n_0 ));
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
  LUT4 #(
    .INIT(16'h0010)) 
    \k_r[3]_i_1 
       (.I0(st[2]),
        .I1(st[0]),
        .I2(Q[2]),
        .I3(st[1]),
        .O(\k_r[3]_i_1_n_0 ));
  FDRE \k_r_reg[0] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(D[0]),
        .Q(k_r[0]),
        .R(1'b0));
  FDRE \k_r_reg[1] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(D[1]),
        .Q(k_r[1]),
        .R(1'b0));
  FDRE \k_r_reg[2] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(D[2]),
        .Q(k_r[2]),
        .R(1'b0));
  FDRE \k_r_reg[3] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(D[3]),
        .Q(k_r[3]),
        .R(1'b0));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[0]_i_1 
       (.I0(\s_q_reg_n_0_[0] ),
        .I1(st[0]),
        .I2(\rm_reg[23]_i_3_0 [0]),
        .O(\mul_b[0]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[10]_i_1 
       (.I0(\s_q_reg_n_0_[10] ),
        .I1(st[0]),
        .I2(in10[9]),
        .O(\mul_b[10]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[11]_i_1 
       (.I0(\s_q_reg_n_0_[11] ),
        .I1(st[0]),
        .I2(in10[10]),
        .O(\mul_b[11]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[12]_i_1 
       (.I0(\s_q_reg_n_0_[12] ),
        .I1(st[0]),
        .I2(in10[11]),
        .O(\mul_b[12]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[13]_i_1 
       (.I0(\s_q_reg_n_0_[13] ),
        .I1(st[0]),
        .I2(in10[12]),
        .O(\mul_b[13]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[14]_i_1 
       (.I0(\s_q_reg_n_0_[14] ),
        .I1(st[0]),
        .I2(in10[13]),
        .O(\mul_b[14]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[15]_i_1 
       (.I0(\s_q_reg_n_0_[15] ),
        .I1(st[0]),
        .I2(in10[14]),
        .O(\mul_b[15]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[16]_i_1 
       (.I0(\s_q_reg_n_0_[16] ),
        .I1(st[0]),
        .I2(in10[15]),
        .O(\mul_b[16]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[17]_i_1 
       (.I0(\s_q_reg_n_0_[17] ),
        .I1(st[0]),
        .I2(in10[16]),
        .O(\mul_b[17]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[18]_i_1 
       (.I0(\s_q_reg_n_0_[18] ),
        .I1(st[0]),
        .I2(in10[17]),
        .O(\mul_b[18]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[19]_i_1 
       (.I0(\s_q_reg_n_0_[19] ),
        .I1(st[0]),
        .I2(in10[18]),
        .O(\mul_b[19]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[1]_i_1 
       (.I0(\s_q_reg_n_0_[1] ),
        .I1(st[0]),
        .I2(in10[0]),
        .O(\mul_b[1]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[20]_i_1 
       (.I0(\s_q_reg_n_0_[20] ),
        .I1(st[0]),
        .I2(in10[19]),
        .O(\mul_b[20]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[21]_i_1 
       (.I0(\s_q_reg_n_0_[21] ),
        .I1(st[0]),
        .I2(in10[20]),
        .O(\mul_b[21]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[22]_i_1 
       (.I0(\s_q_reg_n_0_[22] ),
        .I1(st[0]),
        .I2(in10[21]),
        .O(\mul_b[22]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[23]_i_1 
       (.I0(\s_q_reg_n_0_[23] ),
        .I1(st[0]),
        .I2(in10[22]),
        .O(\mul_b[23]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000022222E22)) 
    \mul_b[24]_i_1 
       (.I0(st[0]),
        .I1(st[1]),
        .I2(\wcnt_reg_n_0_[1] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .I5(st[2]),
        .O(\mul_b[24]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[24]_i_2 
       (.I0(\s_q_reg_n_0_[24] ),
        .I1(st[0]),
        .I2(in10[23]),
        .O(\mul_b[24]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[2]_i_1 
       (.I0(\s_q_reg_n_0_[2] ),
        .I1(st[0]),
        .I2(in10[1]),
        .O(\mul_b[2]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[3]_i_1 
       (.I0(\s_q_reg_n_0_[3] ),
        .I1(st[0]),
        .I2(in10[2]),
        .O(\mul_b[3]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[4]_i_1 
       (.I0(\s_q_reg_n_0_[4] ),
        .I1(st[0]),
        .I2(in10[3]),
        .O(\mul_b[4]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[5]_i_1 
       (.I0(\s_q_reg_n_0_[5] ),
        .I1(st[0]),
        .I2(in10[4]),
        .O(\mul_b[5]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[6]_i_1 
       (.I0(\s_q_reg_n_0_[6] ),
        .I1(st[0]),
        .I2(in10[5]),
        .O(\mul_b[6]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[7]_i_1 
       (.I0(\s_q_reg_n_0_[7] ),
        .I1(st[0]),
        .I2(in10[6]),
        .O(\mul_b[7]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[8]_i_1 
       (.I0(\s_q_reg_n_0_[8] ),
        .I1(st[0]),
        .I2(in10[7]),
        .O(\mul_b[8]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[9]_i_1 
       (.I0(\s_q_reg_n_0_[9] ),
        .I1(st[0]),
        .I2(in10[8]),
        .O(\mul_b[9]_i_1_n_0 ));
  FDRE \mul_b_reg[0] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[0]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_0 [0]),
        .R(1'b0));
  FDRE \mul_b_reg[10] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[10]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_0 [10]),
        .R(1'b0));
  FDRE \mul_b_reg[11] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[11]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_0 [11]),
        .R(1'b0));
  FDRE \mul_b_reg[12] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[12]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_0 [12]),
        .R(1'b0));
  FDRE \mul_b_reg[13] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[13]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_0 [13]),
        .R(1'b0));
  FDRE \mul_b_reg[14] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[14]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_0 [14]),
        .R(1'b0));
  FDRE \mul_b_reg[15] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[15]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_0 [15]),
        .R(1'b0));
  FDRE \mul_b_reg[16] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[16]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_0 [16]),
        .R(1'b0));
  FDRE \mul_b_reg[17] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[17]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_0 [17]),
        .R(1'b0));
  FDRE \mul_b_reg[18] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[18]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_0 [18]),
        .R(1'b0));
  FDRE \mul_b_reg[19] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[19]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_0 [19]),
        .R(1'b0));
  FDRE \mul_b_reg[1] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[1]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_0 [1]),
        .R(1'b0));
  FDRE \mul_b_reg[20] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[20]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_0 [20]),
        .R(1'b0));
  FDRE \mul_b_reg[21] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[21]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_0 [21]),
        .R(1'b0));
  FDRE \mul_b_reg[22] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[22]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_0 [22]),
        .R(1'b0));
  FDRE \mul_b_reg[23] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[23]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_0 [23]),
        .R(1'b0));
  FDRE \mul_b_reg[24] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[24]_i_2_n_0 ),
        .Q(\mul_b_reg[24]_0 [24]),
        .R(1'b0));
  FDRE \mul_b_reg[2] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[2]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_0 [2]),
        .R(1'b0));
  FDRE \mul_b_reg[3] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[3]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_0 [3]),
        .R(1'b0));
  FDRE \mul_b_reg[4] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[4]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_0 [4]),
        .R(1'b0));
  FDRE \mul_b_reg[5] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[5]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_0 [5]),
        .R(1'b0));
  FDRE \mul_b_reg[6] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[6]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_0 [6]),
        .R(1'b0));
  FDRE \mul_b_reg[7] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[7]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_0 [7]),
        .R(1'b0));
  FDRE \mul_b_reg[8] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[8]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_0 [8]),
        .R(1'b0));
  FDRE \mul_b_reg[9] 
       (.C(clk),
        .CE(\mul_b[24]_i_1_n_0 ),
        .D(\mul_b[9]_i_1_n_0 ),
        .Q(\mul_b_reg[24]_0 [9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h2)) 
    p_hi_reg_i_1
       (.I0(\mul_b_reg[24]_0 [24]),
        .I1(Q[0]),
        .O(mul_b[7]));
  LUT2 #(
    .INIT(4'h2)) 
    p_hi_reg_i_2
       (.I0(\mul_b_reg[24]_0 [23]),
        .I1(Q[0]),
        .O(mul_b[6]));
  LUT2 #(
    .INIT(4'h2)) 
    p_hi_reg_i_3
       (.I0(\mul_b_reg[24]_0 [22]),
        .I1(Q[0]),
        .O(mul_b[5]));
  LUT2 #(
    .INIT(4'h2)) 
    p_hi_reg_i_4
       (.I0(\mul_b_reg[24]_0 [21]),
        .I1(Q[0]),
        .O(mul_b[4]));
  LUT2 #(
    .INIT(4'h2)) 
    p_hi_reg_i_5
       (.I0(\mul_b_reg[24]_0 [20]),
        .I1(Q[0]),
        .O(mul_b[3]));
  LUT2 #(
    .INIT(4'h2)) 
    p_hi_reg_i_6
       (.I0(\mul_b_reg[24]_0 [19]),
        .I1(Q[0]),
        .O(mul_b[2]));
  LUT2 #(
    .INIT(4'h2)) 
    p_hi_reg_i_7
       (.I0(\mul_b_reg[24]_0 [18]),
        .I1(Q[0]),
        .O(mul_b[1]));
  LUT2 #(
    .INIT(4'h2)) 
    p_hi_reg_i_8
       (.I0(\mul_b_reg[24]_0 [17]),
        .I1(Q[0]),
        .O(mul_b[0]));
  LUT5 #(
    .INIT(32'hAAAAAAEA)) 
    \rd_cnt[7]_i_1 
       (.I0(Q[3]),
        .I1(Q[1]),
        .I2(st[2]),
        .I3(st[0]),
        .I4(st[1]),
        .O(SR));
  LUT6 #(
    .INIT(64'hAAFFAA0CAA00AA0C)) 
    rd_is_last_i_1
       (.I0(rd_is_last_reg_0),
        .I1(rd_is_last_reg_1),
        .I2(rd_is_last_reg_2),
        .I3(SR),
        .I4(iss_run_reg),
        .I5(rd_is_last),
        .O(rd_is_last_reg));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[0]_i_1 
       (.I0(in8[0]),
        .I1(st[1]),
        .I2(\rm[1]_i_2_n_0 ),
        .I3(k_r[0]),
        .I4(\rm[0]_i_2_n_0 ),
        .O(\rm[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFFFA0FFCFFFCFFF)) 
    \rm[0]_i_2 
       (.I0(\g_seed.u_seed_n_4 ),
        .I1(\g_seed.u_seed_n_0 ),
        .I2(k_r[1]),
        .I3(k_r[3]),
        .I4(\g_seed.u_seed_n_2 ),
        .I5(k_r[2]),
        .O(\rm[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[10]_i_1 
       (.I0(in8[10]),
        .I1(st[1]),
        .I2(\rm[11]_i_3_n_0 ),
        .I3(k_r[0]),
        .I4(\rm[10]_i_2_n_0 ),
        .O(\rm[10]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rm[10]_i_2 
       (.I0(\rm[12]_i_3_n_0 ),
        .I1(k_r[1]),
        .I2(\rm[10]_i_3_n_0 ),
        .O(\rm[10]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rm[10]_i_3 
       (.I0(\g_seed.u_seed_n_14 ),
        .I1(\g_seed.u_seed_n_4 ),
        .I2(k_r[2]),
        .I3(\g_seed.u_seed_n_15 ),
        .I4(k_r[3]),
        .I5(\g_seed.u_seed_n_0 ),
        .O(\rm[10]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[11]_i_1 
       (.I0(in8[11]),
        .I1(st[1]),
        .I2(\rm[12]_i_2_n_0 ),
        .I3(k_r[0]),
        .I4(\rm[11]_i_3_n_0 ),
        .O(\rm[11]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rm[11]_i_3 
       (.I0(\rm[13]_i_3_n_0 ),
        .I1(k_r[1]),
        .I2(\rm[11]_i_8_n_0 ),
        .O(\rm[11]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAA6AA)) 
    \rm[11]_i_4 
       (.I0(out[11]),
        .I1(\rm_reg[23]_i_3_0 [12]),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\wcnt_reg_n_0_[1] ),
        .O(\rm[11]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAA6AA)) 
    \rm[11]_i_5 
       (.I0(out[10]),
        .I1(\rm_reg[23]_i_3_0 [11]),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\wcnt_reg_n_0_[1] ),
        .O(\rm[11]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAA6AA)) 
    \rm[11]_i_6 
       (.I0(out[9]),
        .I1(\rm_reg[23]_i_3_0 [10]),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\wcnt_reg_n_0_[1] ),
        .O(\rm[11]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAA6AA)) 
    \rm[11]_i_7 
       (.I0(out[8]),
        .I1(\rm_reg[23]_i_3_0 [9]),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\wcnt_reg_n_0_[1] ),
        .O(\rm[11]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rm[11]_i_8 
       (.I0(\g_seed.u_seed_n_12 ),
        .I1(\g_seed.u_seed_n_6 ),
        .I2(k_r[2]),
        .I3(\g_seed.u_seed_n_10 ),
        .I4(k_r[3]),
        .I5(\g_seed.u_seed_n_1 ),
        .O(\rm[11]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[12]_i_1 
       (.I0(in8[12]),
        .I1(st[1]),
        .I2(\rm[13]_i_2_n_0 ),
        .I3(k_r[0]),
        .I4(\rm[12]_i_2_n_0 ),
        .O(\rm[12]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rm[12]_i_2 
       (.I0(\rm[14]_i_3_n_0 ),
        .I1(k_r[1]),
        .I2(\rm[12]_i_3_n_0 ),
        .O(\rm[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rm[12]_i_3 
       (.I0(\g_seed.u_seed_n_13 ),
        .I1(\g_seed.u_seed_n_7 ),
        .I2(k_r[2]),
        .I3(\g_seed.u_seed_n_8 ),
        .I4(k_r[3]),
        .I5(\g_seed.u_seed_n_2 ),
        .O(\rm[12]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[13]_i_1 
       (.I0(in8[13]),
        .I1(st[1]),
        .I2(\rm[14]_i_2_n_0 ),
        .I3(k_r[0]),
        .I4(\rm[13]_i_2_n_0 ),
        .O(\rm[13]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rm[13]_i_2 
       (.I0(\rm[15]_i_8_n_0 ),
        .I1(k_r[1]),
        .I2(\rm[13]_i_3_n_0 ),
        .O(\rm[13]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \rm[13]_i_3 
       (.I0(\g_seed.u_seed_n_9 ),
        .I1(k_r[2]),
        .I2(\g_seed.u_seed_n_11 ),
        .I3(k_r[3]),
        .I4(\g_seed.u_seed_n_3 ),
        .O(\rm[13]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[14]_i_1 
       (.I0(in8[14]),
        .I1(st[1]),
        .I2(\rm[15]_i_3_n_0 ),
        .I3(k_r[0]),
        .I4(\rm[14]_i_2_n_0 ),
        .O(\rm[14]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rm[14]_i_2 
       (.I0(\rm[16]_i_3_n_0 ),
        .I1(k_r[1]),
        .I2(\rm[14]_i_3_n_0 ),
        .O(\rm[14]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \rm[14]_i_3 
       (.I0(\g_seed.u_seed_n_15 ),
        .I1(k_r[2]),
        .I2(\g_seed.u_seed_n_14 ),
        .I3(k_r[3]),
        .I4(\g_seed.u_seed_n_4 ),
        .O(\rm[14]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[15]_i_1 
       (.I0(in8[15]),
        .I1(st[1]),
        .I2(\rm[16]_i_2_n_0 ),
        .I3(k_r[0]),
        .I4(\rm[15]_i_3_n_0 ),
        .O(\rm[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    \rm[15]_i_3 
       (.I0(\g_seed.u_seed_n_11 ),
        .I1(k_r[2]),
        .I2(\g_seed.u_seed_n_9 ),
        .I3(k_r[3]),
        .I4(k_r[1]),
        .I5(\rm[15]_i_8_n_0 ),
        .O(\rm[15]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAA6AA)) 
    \rm[15]_i_4 
       (.I0(out[15]),
        .I1(\rm_reg[23]_i_3_0 [16]),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\wcnt_reg_n_0_[1] ),
        .O(\rm[15]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAA6AA)) 
    \rm[15]_i_5 
       (.I0(out[14]),
        .I1(\rm_reg[23]_i_3_0 [15]),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\wcnt_reg_n_0_[1] ),
        .O(\rm[15]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAA6AA)) 
    \rm[15]_i_6 
       (.I0(out[13]),
        .I1(\rm_reg[23]_i_3_0 [14]),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\wcnt_reg_n_0_[1] ),
        .O(\rm[15]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAA6AA)) 
    \rm[15]_i_7 
       (.I0(out[12]),
        .I1(\rm_reg[23]_i_3_0 [13]),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\wcnt_reg_n_0_[1] ),
        .O(\rm[15]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \rm[15]_i_8 
       (.I0(\g_seed.u_seed_n_10 ),
        .I1(k_r[2]),
        .I2(\g_seed.u_seed_n_12 ),
        .I3(k_r[3]),
        .I4(\g_seed.u_seed_n_6 ),
        .O(\rm[15]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[16]_i_1 
       (.I0(in8[16]),
        .I1(st[1]),
        .I2(\rm[17]_i_2_n_0 ),
        .I3(k_r[0]),
        .I4(\rm[16]_i_2_n_0 ),
        .O(\rm[16]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rm[16]_i_2 
       (.I0(\rm[18]_i_3_n_0 ),
        .I1(k_r[1]),
        .I2(\rm[16]_i_3_n_0 ),
        .O(\rm[16]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \rm[16]_i_3 
       (.I0(\g_seed.u_seed_n_8 ),
        .I1(k_r[2]),
        .I2(\g_seed.u_seed_n_13 ),
        .I3(k_r[3]),
        .I4(\g_seed.u_seed_n_7 ),
        .O(\rm[16]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[17]_i_1 
       (.I0(in8[17]),
        .I1(st[1]),
        .I2(\rm[18]_i_2_n_0 ),
        .I3(k_r[0]),
        .I4(\rm[17]_i_2_n_0 ),
        .O(\rm[17]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF000000B800B8)) 
    \rm[17]_i_2 
       (.I0(\g_seed.u_seed_n_11 ),
        .I1(k_r[2]),
        .I2(\g_seed.u_seed_n_9 ),
        .I3(k_r[3]),
        .I4(\rm[17]_i_4_n_0 ),
        .I5(k_r[1]),
        .O(\rm[17]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h00B8)) 
    \rm[17]_i_4 
       (.I0(\g_seed.u_seed_n_12 ),
        .I1(k_r[2]),
        .I2(\g_seed.u_seed_n_10 ),
        .I3(k_r[3]),
        .O(\rm[17]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[18]_i_1 
       (.I0(in8[18]),
        .I1(st[1]),
        .I2(\rm[19]_i_3_n_0 ),
        .I3(k_r[0]),
        .I4(\rm[18]_i_2_n_0 ),
        .O(\rm[18]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    \rm[18]_i_2 
       (.I0(\g_seed.u_seed_n_13 ),
        .I1(k_r[2]),
        .I2(\g_seed.u_seed_n_8 ),
        .I3(k_r[3]),
        .I4(k_r[1]),
        .I5(\rm[18]_i_3_n_0 ),
        .O(\rm[18]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h00B8)) 
    \rm[18]_i_3 
       (.I0(\g_seed.u_seed_n_14 ),
        .I1(k_r[2]),
        .I2(\g_seed.u_seed_n_15 ),
        .I3(k_r[3]),
        .O(\rm[18]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[19]_i_1 
       (.I0(in8[19]),
        .I1(st[1]),
        .I2(\rm[20]_i_2_n_0 ),
        .I3(k_r[0]),
        .I4(\rm[19]_i_3_n_0 ),
        .O(\rm[19]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    \rm[19]_i_3 
       (.I0(\g_seed.u_seed_n_11 ),
        .I1(k_r[1]),
        .I2(\g_seed.u_seed_n_12 ),
        .I3(k_r[2]),
        .I4(\g_seed.u_seed_n_10 ),
        .I5(k_r[3]),
        .O(\rm[19]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAA6AA)) 
    \rm[19]_i_4 
       (.I0(out[19]),
        .I1(\rm_reg[23]_i_3_0 [20]),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\wcnt_reg_n_0_[1] ),
        .O(\rm[19]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAA6AA)) 
    \rm[19]_i_5 
       (.I0(out[18]),
        .I1(\rm_reg[23]_i_3_0 [19]),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\wcnt_reg_n_0_[1] ),
        .O(\rm[19]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAA6AA)) 
    \rm[19]_i_6 
       (.I0(out[17]),
        .I1(\rm_reg[23]_i_3_0 [18]),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\wcnt_reg_n_0_[1] ),
        .O(\rm[19]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAA6AA)) 
    \rm[19]_i_7 
       (.I0(out[16]),
        .I1(\rm_reg[23]_i_3_0 [17]),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\wcnt_reg_n_0_[1] ),
        .O(\rm[19]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[1]_i_1 
       (.I0(in8[1]),
        .I1(st[1]),
        .I2(\rm[2]_i_2_n_0 ),
        .I3(k_r[0]),
        .I4(\rm[1]_i_2_n_0 ),
        .O(\rm[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hB8BBB888BBBBBBBB)) 
    \rm[1]_i_2 
       (.I0(\rm[3]_i_8_n_0 ),
        .I1(k_r[1]),
        .I2(\g_seed.u_seed_n_3 ),
        .I3(k_r[2]),
        .I4(\g_seed.u_seed_n_5 ),
        .I5(k_r[3]),
        .O(\rm[1]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[20]_i_1 
       (.I0(in8[20]),
        .I1(st[1]),
        .I2(\rm[21]_i_2_n_0 ),
        .I3(k_r[0]),
        .I4(\rm[20]_i_2_n_0 ),
        .O(\rm[20]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    \rm[20]_i_2 
       (.I0(\g_seed.u_seed_n_14 ),
        .I1(k_r[1]),
        .I2(\g_seed.u_seed_n_13 ),
        .I3(k_r[2]),
        .I4(\g_seed.u_seed_n_8 ),
        .I5(k_r[3]),
        .O(\rm[20]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[21]_i_1 
       (.I0(in8[21]),
        .I1(st[1]),
        .I2(\rm[22]_i_2_n_0 ),
        .I3(k_r[0]),
        .I4(\rm[21]_i_2_n_0 ),
        .O(\rm[21]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000B08)) 
    \rm[21]_i_2 
       (.I0(\g_seed.u_seed_n_12 ),
        .I1(k_r[1]),
        .I2(k_r[3]),
        .I3(\g_seed.u_seed_n_11 ),
        .I4(k_r[2]),
        .O(\rm[21]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[22]_i_1 
       (.I0(in8[22]),
        .I1(st[1]),
        .I2(\rm[23]_i_5_n_0 ),
        .I3(k_r[0]),
        .I4(\rm[22]_i_2_n_0 ),
        .O(\rm[22]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000B08)) 
    \rm[22]_i_2 
       (.I0(\g_seed.u_seed_n_13 ),
        .I1(k_r[1]),
        .I2(k_r[3]),
        .I3(\g_seed.u_seed_n_14 ),
        .I4(k_r[2]),
        .O(\rm[22]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \rm[23]_i_1 
       (.I0(st[0]),
        .I1(st[2]),
        .O(\rm[23]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h88B8BBBB88B88888)) 
    \rm[23]_i_2 
       (.I0(in8[23]),
        .I1(st[1]),
        .I2(\rm[23]_i_4_n_0 ),
        .I3(k_r[1]),
        .I4(k_r[0]),
        .I5(\rm[23]_i_5_n_0 ),
        .O(\rm[23]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h04)) 
    \rm[23]_i_4 
       (.I0(k_r[3]),
        .I1(\g_seed.u_seed_n_13 ),
        .I2(k_r[2]),
        .O(\rm[23]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h0004)) 
    \rm[23]_i_5 
       (.I0(k_r[2]),
        .I1(\g_seed.u_seed_n_12 ),
        .I2(k_r[3]),
        .I3(k_r[1]),
        .O(\rm[23]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAA6AA)) 
    \rm[23]_i_6 
       (.I0(out[23]),
        .I1(\rm_reg[23]_i_3_0 [24]),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\wcnt_reg_n_0_[1] ),
        .O(\rm[23]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAA6AA)) 
    \rm[23]_i_7 
       (.I0(out[22]),
        .I1(\rm_reg[23]_i_3_0 [23]),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\wcnt_reg_n_0_[1] ),
        .O(\rm[23]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAA6AA)) 
    \rm[23]_i_8 
       (.I0(out[21]),
        .I1(\rm_reg[23]_i_3_0 [22]),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\wcnt_reg_n_0_[1] ),
        .O(\rm[23]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAA6AA)) 
    \rm[23]_i_9 
       (.I0(out[20]),
        .I1(\rm_reg[23]_i_3_0 [21]),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\wcnt_reg_n_0_[1] ),
        .O(\rm[23]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[2]_i_1 
       (.I0(in8[2]),
        .I1(st[1]),
        .I2(\rm[3]_i_3_n_0 ),
        .I3(k_r[0]),
        .I4(\rm[2]_i_2_n_0 ),
        .O(\rm[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF0000B8FFB8FF)) 
    \rm[2]_i_2 
       (.I0(\g_seed.u_seed_n_4 ),
        .I1(k_r[2]),
        .I2(\g_seed.u_seed_n_0 ),
        .I3(k_r[3]),
        .I4(\rm[4]_i_3_n_0 ),
        .I5(k_r[1]),
        .O(\rm[2]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[3]_i_1 
       (.I0(in8[3]),
        .I1(st[1]),
        .I2(\rm[4]_i_2_n_0 ),
        .I3(k_r[0]),
        .I4(\rm[3]_i_3_n_0 ),
        .O(\rm[3]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rm[3]_i_3 
       (.I0(\rm[5]_i_3_n_0 ),
        .I1(k_r[1]),
        .I2(\rm[3]_i_8_n_0 ),
        .O(\rm[3]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAA6AA)) 
    \rm[3]_i_4 
       (.I0(out[3]),
        .I1(\rm_reg[23]_i_3_0 [4]),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\wcnt_reg_n_0_[1] ),
        .O(\rm[3]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAA6AA)) 
    \rm[3]_i_5 
       (.I0(out[2]),
        .I1(\rm_reg[23]_i_3_0 [3]),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\wcnt_reg_n_0_[1] ),
        .O(\rm[3]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAA6AA)) 
    \rm[3]_i_6 
       (.I0(out[1]),
        .I1(\rm_reg[23]_i_3_0 [2]),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\wcnt_reg_n_0_[1] ),
        .O(\rm[3]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAA6AA)) 
    \rm[3]_i_7 
       (.I0(out[0]),
        .I1(\rm_reg[23]_i_3_0 [1]),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\wcnt_reg_n_0_[1] ),
        .O(\rm[3]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hB8FF)) 
    \rm[3]_i_8 
       (.I0(\g_seed.u_seed_n_6 ),
        .I1(k_r[2]),
        .I2(\g_seed.u_seed_n_1 ),
        .I3(k_r[3]),
        .O(\rm[3]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[4]_i_1 
       (.I0(in8[4]),
        .I1(st[1]),
        .I2(\rm[5]_i_2_n_0 ),
        .I3(k_r[0]),
        .I4(\rm[4]_i_2_n_0 ),
        .O(\rm[4]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rm[4]_i_2 
       (.I0(\rm[6]_i_3_n_0 ),
        .I1(k_r[1]),
        .I2(\rm[4]_i_3_n_0 ),
        .O(\rm[4]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hB8FF)) 
    \rm[4]_i_3 
       (.I0(\g_seed.u_seed_n_7 ),
        .I1(k_r[2]),
        .I2(\g_seed.u_seed_n_2 ),
        .I3(k_r[3]),
        .O(\rm[4]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[5]_i_1 
       (.I0(in8[5]),
        .I1(st[1]),
        .I2(\rm[6]_i_2_n_0 ),
        .I3(k_r[0]),
        .I4(\rm[5]_i_2_n_0 ),
        .O(\rm[5]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rm[5]_i_2 
       (.I0(\rm[7]_i_8_n_0 ),
        .I1(k_r[1]),
        .I2(\rm[5]_i_3_n_0 ),
        .O(\rm[5]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAFA0CFCF)) 
    \rm[5]_i_3 
       (.I0(\g_seed.u_seed_n_9 ),
        .I1(\g_seed.u_seed_n_5 ),
        .I2(k_r[2]),
        .I3(\g_seed.u_seed_n_3 ),
        .I4(k_r[3]),
        .O(\rm[5]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[6]_i_1 
       (.I0(in8[6]),
        .I1(st[1]),
        .I2(\rm[7]_i_3_n_0 ),
        .I3(k_r[0]),
        .I4(\rm[6]_i_2_n_0 ),
        .O(\rm[6]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rm[6]_i_2 
       (.I0(\rm[8]_i_3_n_0 ),
        .I1(k_r[1]),
        .I2(\rm[6]_i_3_n_0 ),
        .O(\rm[6]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAFA0CFCF)) 
    \rm[6]_i_3 
       (.I0(\g_seed.u_seed_n_15 ),
        .I1(\g_seed.u_seed_n_0 ),
        .I2(k_r[2]),
        .I3(\g_seed.u_seed_n_4 ),
        .I4(k_r[3]),
        .O(\rm[6]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[7]_i_1 
       (.I0(in8[7]),
        .I1(st[1]),
        .I2(\rm[8]_i_2_n_0 ),
        .I3(k_r[0]),
        .I4(\rm[7]_i_3_n_0 ),
        .O(\rm[7]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rm[7]_i_3 
       (.I0(\rm[9]_i_3_n_0 ),
        .I1(k_r[1]),
        .I2(\rm[7]_i_8_n_0 ),
        .O(\rm[7]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAA6AA)) 
    \rm[7]_i_4 
       (.I0(out[7]),
        .I1(\rm_reg[23]_i_3_0 [8]),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\wcnt_reg_n_0_[1] ),
        .O(\rm[7]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAA6AA)) 
    \rm[7]_i_5 
       (.I0(out[6]),
        .I1(\rm_reg[23]_i_3_0 [7]),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\wcnt_reg_n_0_[1] ),
        .O(\rm[7]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAA6AA)) 
    \rm[7]_i_6 
       (.I0(out[5]),
        .I1(\rm_reg[23]_i_3_0 [6]),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\wcnt_reg_n_0_[1] ),
        .O(\rm[7]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAA6AA)) 
    \rm[7]_i_7 
       (.I0(out[4]),
        .I1(\rm_reg[23]_i_3_0 [5]),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\wcnt_reg_n_0_[1] ),
        .O(\rm[7]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hAFA0CFCF)) 
    \rm[7]_i_8 
       (.I0(\g_seed.u_seed_n_10 ),
        .I1(\g_seed.u_seed_n_1 ),
        .I2(k_r[2]),
        .I3(\g_seed.u_seed_n_6 ),
        .I4(k_r[3]),
        .O(\rm[7]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[8]_i_1 
       (.I0(in8[8]),
        .I1(st[1]),
        .I2(\rm[9]_i_2_n_0 ),
        .I3(k_r[0]),
        .I4(\rm[8]_i_2_n_0 ),
        .O(\rm[8]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rm[8]_i_2 
       (.I0(\rm[10]_i_3_n_0 ),
        .I1(k_r[1]),
        .I2(\rm[8]_i_3_n_0 ),
        .O(\rm[8]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAFA0CFCF)) 
    \rm[8]_i_3 
       (.I0(\g_seed.u_seed_n_8 ),
        .I1(\g_seed.u_seed_n_2 ),
        .I2(k_r[2]),
        .I3(\g_seed.u_seed_n_7 ),
        .I4(k_r[3]),
        .O(\rm[8]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[9]_i_1 
       (.I0(in8[9]),
        .I1(st[1]),
        .I2(\rm[10]_i_2_n_0 ),
        .I3(k_r[0]),
        .I4(\rm[9]_i_2_n_0 ),
        .O(\rm[9]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rm[9]_i_2 
       (.I0(\rm[11]_i_8_n_0 ),
        .I1(k_r[1]),
        .I2(\rm[9]_i_3_n_0 ),
        .O(\rm[9]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rm[9]_i_3 
       (.I0(\g_seed.u_seed_n_11 ),
        .I1(\g_seed.u_seed_n_3 ),
        .I2(k_r[2]),
        .I3(\g_seed.u_seed_n_9 ),
        .I4(k_r[3]),
        .I5(\g_seed.u_seed_n_5 ),
        .O(\rm[9]_i_3_n_0 ));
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
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \rm_reg[11]_i_2 
       (.CI(\rm_reg[7]_i_2_n_0 ),
        .CO({\rm_reg[11]_i_2_n_0 ,\NLW_rm_reg[11]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(out[11:8]),
        .O(in8[11:8]),
        .S({\rm[11]_i_4_n_0 ,\rm[11]_i_5_n_0 ,\rm[11]_i_6_n_0 ,\rm[11]_i_7_n_0 }));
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
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \rm_reg[15]_i_2 
       (.CI(\rm_reg[11]_i_2_n_0 ),
        .CO({\rm_reg[15]_i_2_n_0 ,\NLW_rm_reg[15]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(out[15:12]),
        .O(in8[15:12]),
        .S({\rm[15]_i_4_n_0 ,\rm[15]_i_5_n_0 ,\rm[15]_i_6_n_0 ,\rm[15]_i_7_n_0 }));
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
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \rm_reg[19]_i_2 
       (.CI(\rm_reg[15]_i_2_n_0 ),
        .CO({\rm_reg[19]_i_2_n_0 ,\NLW_rm_reg[19]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(out[19:16]),
        .O(in8[19:16]),
        .S({\rm[19]_i_4_n_0 ,\rm[19]_i_5_n_0 ,\rm[19]_i_6_n_0 ,\rm[19]_i_7_n_0 }));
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
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \rm_reg[23]_i_3 
       (.CI(\rm_reg[19]_i_2_n_0 ),
        .CO(\NLW_rm_reg[23]_i_3_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,out[22:20]}),
        .O(in8[23:20]),
        .S({\rm[23]_i_6_n_0 ,\rm[23]_i_7_n_0 ,\rm[23]_i_8_n_0 ,\rm[23]_i_9_n_0 }));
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
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \rm_reg[3]_i_2 
       (.CI(1'b0),
        .CO({\rm_reg[3]_i_2_n_0 ,\NLW_rm_reg[3]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(out[3:0]),
        .O(in8[3:0]),
        .S({\rm[3]_i_4_n_0 ,\rm[3]_i_5_n_0 ,\rm[3]_i_6_n_0 ,\rm[3]_i_7_n_0 }));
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
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \rm_reg[7]_i_2 
       (.CI(\rm_reg[3]_i_2_n_0 ),
        .CO({\rm_reg[7]_i_2_n_0 ,\NLW_rm_reg[7]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(out[7:4]),
        .O(in8[7:4]),
        .S({\rm[7]_i_4_n_0 ,\rm[7]_i_5_n_0 ,\rm[7]_i_6_n_0 ,\rm[7]_i_7_n_0 }));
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
  LUT5 #(
    .INIT(32'h00000020)) 
    \s_q[24]_i_1 
       (.I0(guard),
        .I1(st[1]),
        .I2(Q[2]),
        .I3(st[0]),
        .I4(st[2]),
        .O(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[0] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\s_q_reg[24]_0 [0]),
        .Q(\s_q_reg_n_0_[0] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[10] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\s_q_reg[24]_0 [10]),
        .Q(\s_q_reg_n_0_[10] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[11] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\s_q_reg[24]_0 [11]),
        .Q(\s_q_reg_n_0_[11] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[12] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\s_q_reg[24]_0 [12]),
        .Q(\s_q_reg_n_0_[12] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[13] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\s_q_reg[24]_0 [13]),
        .Q(\s_q_reg_n_0_[13] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[14] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\s_q_reg[24]_0 [14]),
        .Q(\s_q_reg_n_0_[14] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[15] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\s_q_reg[24]_0 [15]),
        .Q(\s_q_reg_n_0_[15] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[16] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\s_q_reg[16]_0 ),
        .Q(\s_q_reg_n_0_[16] ),
        .R(1'b0));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[17] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\s_q_reg[24]_0 [16]),
        .Q(\s_q_reg_n_0_[17] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[18] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\s_q_reg[24]_0 [17]),
        .Q(\s_q_reg_n_0_[18] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[19] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\s_q_reg[24]_0 [18]),
        .Q(\s_q_reg_n_0_[19] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[1] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\s_q_reg[24]_0 [1]),
        .Q(\s_q_reg_n_0_[1] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[20] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\s_q_reg[24]_0 [19]),
        .Q(\s_q_reg_n_0_[20] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[21] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\s_q_reg[24]_0 [20]),
        .Q(\s_q_reg_n_0_[21] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[22] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\s_q_reg[24]_0 [21]),
        .Q(\s_q_reg_n_0_[22] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[23] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\s_q_reg[24]_0 [22]),
        .Q(\s_q_reg_n_0_[23] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[24] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\s_q_reg[24]_0 [23]),
        .Q(\s_q_reg_n_0_[24] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[2] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\s_q_reg[24]_0 [2]),
        .Q(\s_q_reg_n_0_[2] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[3] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\s_q_reg[24]_0 [3]),
        .Q(\s_q_reg_n_0_[3] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[4] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\s_q_reg[24]_0 [4]),
        .Q(\s_q_reg_n_0_[4] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[5] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\s_q_reg[24]_0 [5]),
        .Q(\s_q_reg_n_0_[5] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[6] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\s_q_reg[24]_0 [6]),
        .Q(\s_q_reg_n_0_[6] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[7] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\s_q_reg[24]_0 [7]),
        .Q(\s_q_reg_n_0_[7] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[8] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\s_q_reg[24]_0 [8]),
        .Q(\s_q_reg_n_0_[8] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[9] 
       (.C(clk),
        .CE(\k_r[3]_i_1_n_0 ),
        .D(\s_q_reg[24]_0 [9]),
        .Q(\s_q_reg_n_0_[9] ),
        .R(\s_q[24]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAA5100AAAA51AA)) 
    \wcnt[0]_i_1 
       (.I0(\wcnt_reg_n_0_[0] ),
        .I1(\wcnt_reg_n_0_[2] ),
        .I2(\wcnt_reg_n_0_[1] ),
        .I3(st[1]),
        .I4(st[2]),
        .I5(st[0]),
        .O(\wcnt[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAA60AA6A)) 
    \wcnt[1]_i_1 
       (.I0(\wcnt_reg_n_0_[1] ),
        .I1(\wcnt_reg_n_0_[0] ),
        .I2(st[1]),
        .I3(st[2]),
        .I4(st[0]),
        .O(\wcnt[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAA6800AAAA68AA)) 
    \wcnt[2]_i_1 
       (.I0(\wcnt_reg_n_0_[2] ),
        .I1(\wcnt_reg_n_0_[0] ),
        .I2(\wcnt_reg_n_0_[1] ),
        .I3(st[1]),
        .I4(st[2]),
        .I5(st[0]),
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
    p_0_in,
    SS,
    clk,
    E,
    ml,
    \sat_cnt_reg[0] ,
    \sat_cnt_reg[0]_0 ,
    \sat_cnt_reg[0]_1 ,
    \sat_cnt_reg[0]_2 ,
    start,
    err_sat_reg,
    Q,
    err_sat_reg_0,
    err_sat,
    D);
  output [0:0]vld_o_reg_0;
  output [8:0]wr_data;
  output sat_reg_0;
  output start_0;
  input p_0_in;
  input [0:0]SS;
  input clk;
  input [0:0]E;
  input [0:0]ml;
  input \sat_cnt_reg[0] ;
  input \sat_cnt_reg[0]_0 ;
  input \sat_cnt_reg[0]_1 ;
  input \sat_cnt_reg[0]_2 ;
  input start;
  input err_sat_reg;
  input [0:0]Q;
  input err_sat_reg_0;
  input err_sat;
  input [7:0]D;

  wire [7:0]D;
  wire [0:0]E;
  wire [0:0]Q;
  wire [0:0]SS;
  wire clk;
  wire err_sat;
  wire err_sat_reg;
  wire err_sat_reg_0;
  wire last_o0;
  wire [0:0]ml;
  wire p_0_in;
  wire rq_sat;
  wire \sat_cnt_reg[0] ;
  wire \sat_cnt_reg[0]_0 ;
  wire \sat_cnt_reg[0]_1 ;
  wire \sat_cnt_reg[0]_2 ;
  wire sat_reg_0;
  wire start;
  wire start_0;
  wire [0:0]vld_o_reg_0;
  wire [8:0]wr_data;

  LUT6 #(
    .INIT(64'h7FFF5F5F73FF0000)) 
    err_sat_i_1
       (.I0(start),
        .I1(err_sat_reg),
        .I2(Q),
        .I3(err_sat_reg_0),
        .I4(rq_sat),
        .I5(err_sat),
        .O(start_0));
  LUT2 #(
    .INIT(4'h8)) 
    last_o_i_1__0
       (.I0(E),
        .I1(ml),
        .O(last_o0));
  FDRE last_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(last_o0),
        .Q(wr_data[8]),
        .R(p_0_in));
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
    .INIT(32'hAAAAA8AA)) 
    \sat_cnt[15]_i_1 
       (.I0(rq_sat),
        .I1(\sat_cnt_reg[0] ),
        .I2(\sat_cnt_reg[0]_0 ),
        .I3(\sat_cnt_reg[0]_1 ),
        .I4(\sat_cnt_reg[0]_2 ),
        .O(sat_reg_0));
  FDRE sat_reg
       (.C(clk),
        .CE(1'b1),
        .D(SS),
        .Q(rq_sat),
        .R(p_0_in));
  FDRE vld_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(E),
        .Q(vld_o_reg_0),
        .R(p_0_in));
endmodule

module softmax_seed_rom
   (\idx_r_reg[5] ,
    \idx_r_reg[5]_0 ,
    \idx_r_reg[5]_1 ,
    \idx_r_reg[5]_2 ,
    \idx_r_reg[5]_3 ,
    \idx_r_reg[5]_4 ,
    \idx_r_reg[5]_5 ,
    \idx_r_reg[5]_6 ,
    \idx_r_reg[5]_7 ,
    \idx_r_reg[5]_8 ,
    \idx_r_reg[5]_9 ,
    \idx_r_reg[5]_10 ,
    \idx_r_reg[5]_11 ,
    \idx_r_reg[4] ,
    \idx_r_reg[5]_12 ,
    \idx_r_reg[5]_13 ,
    Q);
  output \idx_r_reg[5] ;
  output \idx_r_reg[5]_0 ;
  output \idx_r_reg[5]_1 ;
  output \idx_r_reg[5]_2 ;
  output \idx_r_reg[5]_3 ;
  output \idx_r_reg[5]_4 ;
  output \idx_r_reg[5]_5 ;
  output \idx_r_reg[5]_6 ;
  output \idx_r_reg[5]_7 ;
  output \idx_r_reg[5]_8 ;
  output \idx_r_reg[5]_9 ;
  output \idx_r_reg[5]_10 ;
  output \idx_r_reg[5]_11 ;
  output \idx_r_reg[4] ;
  output \idx_r_reg[5]_12 ;
  output \idx_r_reg[5]_13 ;
  input [5:0]Q;

  wire [5:0]Q;
  wire \idx_r_reg[4] ;
  wire \idx_r_reg[5] ;
  wire \idx_r_reg[5]_0 ;
  wire \idx_r_reg[5]_1 ;
  wire \idx_r_reg[5]_10 ;
  wire \idx_r_reg[5]_11 ;
  wire \idx_r_reg[5]_12 ;
  wire \idx_r_reg[5]_13 ;
  wire \idx_r_reg[5]_2 ;
  wire \idx_r_reg[5]_3 ;
  wire \idx_r_reg[5]_4 ;
  wire \idx_r_reg[5]_5 ;
  wire \idx_r_reg[5]_6 ;
  wire \idx_r_reg[5]_7 ;
  wire \idx_r_reg[5]_8 ;
  wire \idx_r_reg[5]_9 ;

  LUT6 #(
    .INIT(64'hF57326840ED76339)) 
    \rm[0]_i_3 
       (.I0(Q[5]),
        .I1(Q[4]),
        .I2(Q[1]),
        .I3(Q[3]),
        .I4(Q[0]),
        .I5(Q[2]),
        .O(\idx_r_reg[5]_1 ));
  LUT6 #(
    .INIT(64'h8D9B483E4B3F2EDF)) 
    \rm[11]_i_9 
       (.I0(Q[5]),
        .I1(Q[4]),
        .I2(Q[3]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(Q[2]),
        .O(\idx_r_reg[5]_0 ));
  LUT6 #(
    .INIT(64'hB068039455311E9E)) 
    \rm[15]_i_9 
       (.I0(Q[5]),
        .I1(Q[4]),
        .I2(Q[3]),
        .I3(Q[1]),
        .I4(Q[2]),
        .I5(Q[0]),
        .O(\idx_r_reg[5]_5 ));
  LUT6 #(
    .INIT(64'hD320B3912210EC4A)) 
    \rm[16]_i_4 
       (.I0(Q[5]),
        .I1(Q[4]),
        .I2(Q[2]),
        .I3(Q[0]),
        .I4(Q[3]),
        .I5(Q[1]),
        .O(\idx_r_reg[5]_6 ));
  LUT6 #(
    .INIT(64'h83003E1EBA81A680)) 
    \rm[17]_i_3 
       (.I0(Q[5]),
        .I1(Q[4]),
        .I2(Q[3]),
        .I3(Q[1]),
        .I4(Q[2]),
        .I5(Q[0]),
        .O(\idx_r_reg[5]_8 ));
  LUT6 #(
    .INIT(64'hE5DD33A276EE1884)) 
    \rm[18]_i_4 
       (.I0(Q[5]),
        .I1(Q[4]),
        .I2(Q[3]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(Q[2]),
        .O(\idx_r_reg[5]_13 ));
  LUT6 #(
    .INIT(64'h96BD248E53CA79F1)) 
    \rm[19]_i_8 
       (.I0(Q[5]),
        .I1(Q[4]),
        .I2(Q[1]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(Q[0]),
        .O(\idx_r_reg[5]_9 ));
  LUT6 #(
    .INIT(64'h807A66BA2A098748)) 
    \rm[1]_i_3 
       (.I0(Q[5]),
        .I1(Q[4]),
        .I2(Q[3]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[1]),
        .O(\idx_r_reg[5]_2 ));
  LUT6 #(
    .INIT(64'hDD75EF2DFD9ACC12)) 
    \rm[1]_i_4 
       (.I0(Q[5]),
        .I1(Q[4]),
        .I2(Q[3]),
        .I3(Q[2]),
        .I4(Q[1]),
        .I5(Q[0]),
        .O(\idx_r_reg[5]_4 ));
  LUT6 #(
    .INIT(64'hD053E8E84306D997)) 
    \rm[20]_i_3 
       (.I0(Q[5]),
        .I1(Q[4]),
        .I2(Q[2]),
        .I3(Q[0]),
        .I4(Q[3]),
        .I5(Q[1]),
        .O(\idx_r_reg[5]_7 ));
  LUT6 #(
    .INIT(64'hA327646077761119)) 
    \rm[21]_i_3 
       (.I0(Q[5]),
        .I1(Q[4]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(Q[3]),
        .I5(Q[2]),
        .O(\idx_r_reg[5]_10 ));
  LUT6 #(
    .INIT(64'hC444444557335333)) 
    \rm[22]_i_3 
       (.I0(Q[5]),
        .I1(Q[4]),
        .I2(Q[1]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(\idx_r_reg[5]_12 ));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \rm[23]_i_10 
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[2]),
        .I3(Q[0]),
        .I4(Q[3]),
        .I5(Q[5]),
        .O(\idx_r_reg[4] ));
  LUT6 #(
    .INIT(64'h8011011155555555)) 
    \rm[23]_i_11 
       (.I0(Q[5]),
        .I1(Q[3]),
        .I2(Q[1]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[4]),
        .O(\idx_r_reg[5]_11 ));
  LUT6 #(
    .INIT(64'hC4205847A91B9E9A)) 
    \rm[2]_i_3 
       (.I0(Q[5]),
        .I1(Q[4]),
        .I2(Q[3]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(Q[2]),
        .O(\idx_r_reg[5]_3 ));
  LUT6 #(
    .INIT(64'h9837CAFA10F87FD3)) 
    \rm[2]_i_4 
       (.I0(Q[5]),
        .I1(Q[4]),
        .I2(Q[3]),
        .I3(Q[2]),
        .I4(Q[1]),
        .I5(Q[0]),
        .O(\idx_r_reg[5] ));
endmodule

module softmax_sub_clamp
   (CO,
    O,
    zero_reg_0,
    \h_q_reg[1] ,
    D,
    zero_reg_1,
    last_a0,
    E,
    vld_i0,
    vld_i03_out,
    last_10,
    mode_q_reg,
    \n_reg[10]_0 ,
    \n_reg[12]_0 ,
    \n_reg[12]_1 ,
    clk,
    vld_o_reg_0,
    Q,
    S,
    \u_reg[11]_0 ,
    \u_reg[11]_1 ,
    mode_q,
    zero_a,
    zero_reg_2,
    \t_a_reg[5] ,
    on_q,
    v1,
    l1,
    zero_1,
    \u_reg[12]_0 ,
    \n_reg[12]_2 );
  output [0:0]CO;
  output [0:0]O;
  output zero_reg_0;
  output [6:0]\h_q_reg[1] ;
  output [3:0]D;
  output zero_reg_1;
  output last_a0;
  output [0:0]E;
  output vld_i0;
  output vld_i03_out;
  output last_10;
  output [0:0]mode_q_reg;
  output [6:0]\n_reg[10]_0 ;
  output [0:0]\n_reg[12]_0 ;
  output [0:0]\n_reg[12]_1 ;
  input clk;
  input vld_o_reg_0;
  input [6:0]Q;
  input [3:0]S;
  input [0:0]\u_reg[11]_0 ;
  input [3:0]\u_reg[11]_1 ;
  input mode_q;
  input zero_a;
  input [0:0]zero_reg_2;
  input [1:0]\t_a_reg[5] ;
  input on_q;
  input v1;
  input l1;
  input zero_1;
  input [0:0]\u_reg[12]_0 ;
  input [7:0]\n_reg[12]_2 ;

  wire [0:0]CO;
  wire [3:0]D;
  wire [0:0]E;
  wire [0:0]O;
  wire [6:0]Q;
  wire [3:0]S;
  wire clk;
  wire [6:0]\h_q_reg[1] ;
  wire \idx_a[0]_i_2_n_0 ;
  wire \idx_a[1]_i_2_n_0 ;
  wire \idx_a[2]_i_2_n_0 ;
  wire \idx_a[3]_i_2_n_0 ;
  wire l1;
  wire last_10;
  wire last_a0;
  wire last_o0;
  wire mode_q;
  wire [0:0]mode_q_reg;
  wire [6:0]\n_reg[10]_0 ;
  wire [0:0]\n_reg[12]_0 ;
  wire [0:0]\n_reg[12]_1 ;
  wire [7:0]\n_reg[12]_2 ;
  wire on_q;
  wire \rem_1[10]_i_10_n_0 ;
  wire \rem_1[10]_i_6_n_0 ;
  wire \rem_1[10]_i_7_n_0 ;
  wire \rem_1[10]_i_8_n_0 ;
  wire \rem_1[10]_i_9_n_0 ;
  wire \rem_1[6]_i_3_n_0 ;
  wire \rem_1[6]_i_4_n_0 ;
  wire \rem_1[7]_i_3_n_0 ;
  wire \rem_1[7]_i_4_n_0 ;
  wire \rem_1_reg[10]_i_3_n_0 ;
  wire \rem_1_reg[10]_i_3_n_4 ;
  wire \rem_1_reg[10]_i_3_n_5 ;
  wire \rem_1_reg[10]_i_3_n_6 ;
  wire \rem_1_reg[10]_i_3_n_7 ;
  wire \rem_1_reg[10]_i_4_n_0 ;
  wire \rem_1_reg[10]_i_4_n_5 ;
  wire \rem_1_reg[10]_i_4_n_6 ;
  wire \rem_1_reg[10]_i_4_n_7 ;
  wire \rem_1_reg[6]_i_2_n_0 ;
  wire \rem_1_reg[6]_i_2_n_4 ;
  wire \rem_1_reg[6]_i_2_n_5 ;
  wire \rem_1_reg[7]_i_2_n_0 ;
  wire \rem_1_reg[7]_i_2_n_4 ;
  wire \rem_1_reg[7]_i_2_n_5 ;
  wire \rem_1_reg[7]_i_2_n_6 ;
  wire s_carry__0_n_5;
  wire s_carry__0_n_6;
  wire s_carry__0_n_7;
  wire s_carry_n_0;
  wire s_carry_n_4;
  wire s_carry_n_5;
  wire s_carry_n_6;
  wire s_carry_n_7;
  wire sc_last;
  wire [12:5]sc_n;
  wire [12:5]sc_u;
  wire sc_vld;
  wire sc_zero;
  wire [1:0]\t_a_reg[5] ;
  wire [0:0]\u_reg[11]_0 ;
  wire [3:0]\u_reg[11]_1 ;
  wire [0:0]\u_reg[12]_0 ;
  wire v1;
  wire vld_i0;
  wire vld_i01_out;
  wire vld_i03_out;
  wire vld_o_reg_0;
  wire \z_1[1]_i_2_n_0 ;
  wire zero_1;
  wire zero_a;
  wire zero_i_2_n_0;
  wire zero_reg_0;
  wire zero_reg_1;
  wire [0:0]zero_reg_2;
  wire [2:0]\NLW_rem_1_reg[10]_i_3_CO_UNCONNECTED ;
  wire [2:0]\NLW_rem_1_reg[10]_i_4_CO_UNCONNECTED ;
  wire [3:3]\NLW_rem_1_reg[10]_i_4_O_UNCONNECTED ;
  wire [3:1]\NLW_rem_1_reg[10]_i_5_CO_UNCONNECTED ;
  wire [3:0]\NLW_rem_1_reg[10]_i_5_O_UNCONNECTED ;
  wire [2:0]\NLW_rem_1_reg[6]_i_2_CO_UNCONNECTED ;
  wire [1:0]\NLW_rem_1_reg[6]_i_2_O_UNCONNECTED ;
  wire [2:0]\NLW_rem_1_reg[7]_i_2_CO_UNCONNECTED ;
  wire [0:0]\NLW_rem_1_reg[7]_i_2_O_UNCONNECTED ;
  wire [2:0]NLW_s_carry_CO_UNCONNECTED;
  wire [2:0]NLW_s_carry__0_CO_UNCONNECTED;
  wire [3:0]\NLW_z_1_reg[1]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_z_1_reg[1]_i_1_O_UNCONNECTED ;

  LUT6 #(
    .INIT(64'hFFB8FFFFFFB80000)) 
    \idx_a[0]_i_1 
       (.I0(sc_u[5]),
        .I1(\t_a_reg[5] [1]),
        .I2(sc_u[7]),
        .I3(sc_u[12]),
        .I4(\t_a_reg[5] [0]),
        .I5(\idx_a[0]_i_2_n_0 ),
        .O(\h_q_reg[1] [0]));
  LUT4 #(
    .INIT(16'hFFB8)) 
    \idx_a[0]_i_2 
       (.I0(sc_u[6]),
        .I1(\t_a_reg[5] [1]),
        .I2(sc_u[8]),
        .I3(sc_u[12]),
        .O(\idx_a[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFB8FFFFFFB80000)) 
    \idx_a[1]_i_1 
       (.I0(sc_u[6]),
        .I1(\t_a_reg[5] [1]),
        .I2(sc_u[8]),
        .I3(sc_u[12]),
        .I4(\t_a_reg[5] [0]),
        .I5(\idx_a[1]_i_2_n_0 ),
        .O(\h_q_reg[1] [1]));
  LUT4 #(
    .INIT(16'hFFB8)) 
    \idx_a[1]_i_2 
       (.I0(sc_u[7]),
        .I1(\t_a_reg[5] [1]),
        .I2(sc_u[9]),
        .I3(sc_u[12]),
        .O(\idx_a[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFB8FFFFFFB80000)) 
    \idx_a[2]_i_1 
       (.I0(sc_u[7]),
        .I1(\t_a_reg[5] [1]),
        .I2(sc_u[9]),
        .I3(sc_u[12]),
        .I4(\t_a_reg[5] [0]),
        .I5(\idx_a[2]_i_2_n_0 ),
        .O(\h_q_reg[1] [2]));
  LUT4 #(
    .INIT(16'hFFB8)) 
    \idx_a[2]_i_2 
       (.I0(sc_u[8]),
        .I1(\t_a_reg[5] [1]),
        .I2(sc_u[10]),
        .I3(sc_u[12]),
        .O(\idx_a[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFB8FFFFFFB80000)) 
    \idx_a[3]_i_1 
       (.I0(sc_u[8]),
        .I1(\t_a_reg[5] [1]),
        .I2(sc_u[10]),
        .I3(sc_u[12]),
        .I4(\t_a_reg[5] [0]),
        .I5(\idx_a[3]_i_2_n_0 ),
        .O(\h_q_reg[1] [3]));
  LUT4 #(
    .INIT(16'hFFB8)) 
    \idx_a[3]_i_2 
       (.I0(sc_u[9]),
        .I1(\t_a_reg[5] [1]),
        .I2(sc_u[11]),
        .I3(sc_u[12]),
        .O(\idx_a[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFAFFFA0F0C0F0C0)) 
    \idx_a[4]_i_1 
       (.I0(sc_u[9]),
        .I1(sc_u[11]),
        .I2(\t_a_reg[5] [0]),
        .I3(sc_u[12]),
        .I4(sc_u[10]),
        .I5(\t_a_reg[5] [1]),
        .O(\h_q_reg[1] [4]));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT5 #(
    .INIT(32'hFBF80000)) 
    \idx_a[5]_i_1 
       (.I0(sc_u[10]),
        .I1(\t_a_reg[5] [0]),
        .I2(sc_u[12]),
        .I3(sc_u[11]),
        .I4(\t_a_reg[5] [1]),
        .O(\h_q_reg[1] [5]));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT4 #(
    .INIT(16'hA800)) 
    \idx_a[6]_i_1 
       (.I0(\t_a_reg[5] [1]),
        .I1(sc_u[11]),
        .I2(sc_u[12]),
        .I3(\t_a_reg[5] [0]),
        .O(\h_q_reg[1] [6]));
  LUT3 #(
    .INIT(8'h80)) 
    \last_7_reg_srl7___u_exp_g_iexp.u_iexp_last_7_reg_r_i_1 
       (.I0(mode_q),
        .I1(sc_vld),
        .I2(sc_last),
        .O(last_10));
  LUT3 #(
    .INIT(8'h40)) 
    \last_d_reg_srl4___u_exp_g_iexp.u_iexp_last_4_reg_r_i_1 
       (.I0(mode_q),
        .I1(sc_vld),
        .I2(sc_last),
        .O(last_a0));
  LUT3 #(
    .INIT(8'h40)) 
    last_o_i_1
       (.I0(on_q),
        .I1(v1),
        .I2(l1),
        .O(last_o0));
  FDRE last_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(last_o0),
        .Q(sc_last),
        .R(vld_o_reg_0));
  FDRE \n_reg[10] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(\n_reg[12]_2 [5]),
        .Q(sc_n[10]),
        .R(1'b0));
  FDRE \n_reg[11] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(\n_reg[12]_2 [6]),
        .Q(sc_n[11]),
        .R(1'b0));
  FDRE \n_reg[12] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(\n_reg[12]_2 [7]),
        .Q(sc_n[12]),
        .R(1'b0));
  FDRE \n_reg[5] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(\n_reg[12]_2 [0]),
        .Q(sc_n[5]),
        .R(1'b0));
  FDRE \n_reg[6] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(\n_reg[12]_2 [1]),
        .Q(sc_n[6]),
        .R(1'b0));
  FDRE \n_reg[7] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(\n_reg[12]_2 [2]),
        .Q(sc_n[7]),
        .R(1'b0));
  FDRE \n_reg[8] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(\n_reg[12]_2 [3]),
        .Q(sc_n[8]),
        .R(1'b0));
  FDRE \n_reg[9] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(\n_reg[12]_2 [4]),
        .Q(sc_n[9]),
        .R(1'b0));
  LUT3 #(
    .INIT(8'h08)) 
    \rem_1[10]_i_1 
       (.I0(mode_q),
        .I1(sc_vld),
        .I2(sc_zero),
        .O(mode_q_reg));
  LUT1 #(
    .INIT(2'h1)) 
    \rem_1[10]_i_10 
       (.I0(sc_n[12]),
        .O(\rem_1[10]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rem_1[10]_i_2 
       (.I0(\rem_1_reg[10]_i_3_n_4 ),
        .I1(\n_reg[12]_0 ),
        .I2(\rem_1_reg[10]_i_4_n_5 ),
        .I3(\n_reg[12]_1 ),
        .I4(sc_n[10]),
        .O(\n_reg[10]_0 [6]));
  LUT1 #(
    .INIT(2'h1)) 
    \rem_1[10]_i_6 
       (.I0(sc_n[10]),
        .O(\rem_1[10]_i_6_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \rem_1[10]_i_7 
       (.I0(sc_n[7]),
        .O(\rem_1[10]_i_7_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \rem_1[10]_i_8 
       (.I0(sc_n[11]),
        .O(\rem_1[10]_i_8_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \rem_1[10]_i_9 
       (.I0(sc_n[9]),
        .O(\rem_1[10]_i_9_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \rem_1[4]_i_1 
       (.I0(\n_reg[12]_0 ),
        .I1(\n_reg[12]_1 ),
        .O(\n_reg[10]_0 [0]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rem_1[5]_i_1 
       (.I0(\rem_1_reg[6]_i_2_n_5 ),
        .I1(\n_reg[12]_0 ),
        .I2(\rem_1_reg[7]_i_2_n_6 ),
        .I3(\n_reg[12]_1 ),
        .I4(sc_n[5]),
        .O(\n_reg[10]_0 [1]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rem_1[6]_i_1 
       (.I0(\rem_1_reg[6]_i_2_n_4 ),
        .I1(\n_reg[12]_0 ),
        .I2(\rem_1_reg[7]_i_2_n_5 ),
        .I3(\n_reg[12]_1 ),
        .I4(sc_n[6]),
        .O(\n_reg[10]_0 [2]));
  LUT1 #(
    .INIT(2'h1)) 
    \rem_1[6]_i_3 
       (.I0(sc_n[6]),
        .O(\rem_1[6]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \rem_1[6]_i_4 
       (.I0(sc_n[5]),
        .O(\rem_1[6]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rem_1[7]_i_1 
       (.I0(\rem_1_reg[10]_i_3_n_7 ),
        .I1(\n_reg[12]_0 ),
        .I2(\rem_1_reg[7]_i_2_n_4 ),
        .I3(\n_reg[12]_1 ),
        .I4(sc_n[7]),
        .O(\n_reg[10]_0 [3]));
  LUT1 #(
    .INIT(2'h1)) 
    \rem_1[7]_i_3 
       (.I0(sc_n[6]),
        .O(\rem_1[7]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \rem_1[7]_i_4 
       (.I0(sc_n[5]),
        .O(\rem_1[7]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rem_1[8]_i_1 
       (.I0(\rem_1_reg[10]_i_3_n_6 ),
        .I1(\n_reg[12]_0 ),
        .I2(\rem_1_reg[10]_i_4_n_7 ),
        .I3(\n_reg[12]_1 ),
        .I4(sc_n[8]),
        .O(\n_reg[10]_0 [4]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rem_1[9]_i_1 
       (.I0(\rem_1_reg[10]_i_3_n_5 ),
        .I1(\n_reg[12]_0 ),
        .I2(\rem_1_reg[10]_i_4_n_6 ),
        .I3(\n_reg[12]_1 ),
        .I4(sc_n[9]),
        .O(\n_reg[10]_0 [5]));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \rem_1_reg[10]_i_3 
       (.CI(\rem_1_reg[6]_i_2_n_0 ),
        .CO({\rem_1_reg[10]_i_3_n_0 ,\NLW_rem_1_reg[10]_i_3_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({sc_n[10],1'b0,1'b0,sc_n[7]}),
        .O({\rem_1_reg[10]_i_3_n_4 ,\rem_1_reg[10]_i_3_n_5 ,\rem_1_reg[10]_i_3_n_6 ,\rem_1_reg[10]_i_3_n_7 }),
        .S({\rem_1[10]_i_6_n_0 ,sc_n[9:8],\rem_1[10]_i_7_n_0 }));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \rem_1_reg[10]_i_4 
       (.CI(\rem_1_reg[7]_i_2_n_0 ),
        .CO({\rem_1_reg[10]_i_4_n_0 ,\NLW_rem_1_reg[10]_i_4_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({sc_n[11],1'b0,sc_n[9],1'b0}),
        .O({\NLW_rem_1_reg[10]_i_4_O_UNCONNECTED [3],\rem_1_reg[10]_i_4_n_5 ,\rem_1_reg[10]_i_4_n_6 ,\rem_1_reg[10]_i_4_n_7 }),
        .S({\rem_1[10]_i_8_n_0 ,sc_n[10],\rem_1[10]_i_9_n_0 ,sc_n[8]}));
  CARRY4 \rem_1_reg[10]_i_5 
       (.CI(\rem_1_reg[10]_i_4_n_0 ),
        .CO({\NLW_rem_1_reg[10]_i_5_CO_UNCONNECTED [3:1],\n_reg[12]_1 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,sc_n[12]}),
        .O(\NLW_rem_1_reg[10]_i_5_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,1'b0,\rem_1[10]_i_10_n_0 }));
  (* OPT_MODIFIED = "PROPCONST SWEEP" *) 
  CARRY4 \rem_1_reg[6]_i_2 
       (.CI(1'b0),
        .CO({\rem_1_reg[6]_i_2_n_0 ,\NLW_rem_1_reg[6]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({sc_n[6:5],1'b0,1'b0}),
        .O({\rem_1_reg[6]_i_2_n_4 ,\rem_1_reg[6]_i_2_n_5 ,\NLW_rem_1_reg[6]_i_2_O_UNCONNECTED [1:0]}),
        .S({\rem_1[6]_i_3_n_0 ,\rem_1[6]_i_4_n_0 ,1'b1,1'b0}));
  (* OPT_MODIFIED = "PROPCONST SWEEP" *) 
  CARRY4 \rem_1_reg[7]_i_2 
       (.CI(1'b0),
        .CO({\rem_1_reg[7]_i_2_n_0 ,\NLW_rem_1_reg[7]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,sc_n[6:5],1'b0}),
        .O({\rem_1_reg[7]_i_2_n_4 ,\rem_1_reg[7]_i_2_n_5 ,\rem_1_reg[7]_i_2_n_6 ,\NLW_rem_1_reg[7]_i_2_O_UNCONNECTED [0]}),
        .S({sc_n[7],\rem_1[7]_i_3_n_0 ,\rem_1[7]_i_4_n_0 ,1'b1}));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 s_carry
       (.CI(1'b0),
        .CO({s_carry_n_0,NLW_s_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b1),
        .DI(Q[3:0]),
        .O({s_carry_n_4,s_carry_n_5,s_carry_n_6,s_carry_n_7}),
        .S(S));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 s_carry__0
       (.CI(s_carry_n_0),
        .CO({CO,NLW_s_carry__0_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({\u_reg[11]_0 ,Q[6:4]}),
        .O({O,s_carry__0_n_5,s_carry__0_n_6,s_carry__0_n_7}),
        .S(\u_reg[11]_1 ));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT4 #(
    .INIT(16'h8870)) 
    \t_a[5]_i_1 
       (.I0(\t_a_reg[5] [1]),
        .I1(\t_a_reg[5] [0]),
        .I2(sc_u[5]),
        .I3(sc_u[12]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair83" *) 
  LUT4 #(
    .INIT(16'h4430)) 
    \t_a[6]_i_1 
       (.I0(\t_a_reg[5] [0]),
        .I1(\t_a_reg[5] [1]),
        .I2(sc_u[6]),
        .I3(sc_u[12]),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT4 #(
    .INIT(16'h0098)) 
    \t_a[7]_i_1 
       (.I0(\t_a_reg[5] [0]),
        .I1(sc_u[12]),
        .I2(sc_u[7]),
        .I3(\t_a_reg[5] [1]),
        .O(D[2]));
  LUT3 #(
    .INIT(8'h04)) 
    \t_a[8]_i_1 
       (.I0(mode_q),
        .I1(sc_vld),
        .I2(sc_zero),
        .O(E));
  (* SOFT_HLUTNM = "soft_lutpair83" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \t_a[8]_i_2 
       (.I0(\t_a_reg[5] [1]),
        .I1(sc_u[12]),
        .I2(\t_a_reg[5] [0]),
        .O(D[3]));
  FDRE \u_reg[10] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(s_carry__0_n_6),
        .Q(sc_u[10]),
        .R(1'b0));
  FDRE \u_reg[11] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(s_carry__0_n_5),
        .Q(sc_u[11]),
        .R(1'b0));
  FDRE \u_reg[12] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(\u_reg[12]_0 ),
        .Q(sc_u[12]),
        .R(1'b0));
  FDRE \u_reg[5] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(s_carry_n_7),
        .Q(sc_u[5]),
        .R(1'b0));
  FDRE \u_reg[6] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(s_carry_n_6),
        .Q(sc_u[6]),
        .R(1'b0));
  FDRE \u_reg[7] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(s_carry_n_5),
        .Q(sc_u[7]),
        .R(1'b0));
  FDRE \u_reg[8] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(s_carry_n_4),
        .Q(sc_u[8]),
        .R(1'b0));
  FDRE \u_reg[9] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(s_carry__0_n_7),
        .Q(sc_u[9]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair85" *) 
  LUT2 #(
    .INIT(4'h8)) 
    vld_1_i_1
       (.I0(sc_vld),
        .I1(mode_q),
        .O(vld_i0));
  (* SOFT_HLUTNM = "soft_lutpair85" *) 
  LUT2 #(
    .INIT(4'h2)) 
    vld_a_i_1
       (.I0(sc_vld),
        .I1(mode_q),
        .O(vld_i03_out));
  FDRE vld_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_i01_out),
        .Q(sc_vld),
        .R(vld_o_reg_0));
  LUT1 #(
    .INIT(2'h1)) 
    \z_1[1]_i_2 
       (.I0(sc_n[12]),
        .O(\z_1[1]_i_2_n_0 ));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \z_1_reg[1]_i_1 
       (.CI(\rem_1_reg[10]_i_3_n_0 ),
        .CO({\NLW_z_1_reg[1]_i_1_CO_UNCONNECTED [3:2],\n_reg[12]_0 ,\NLW_z_1_reg[1]_i_1_CO_UNCONNECTED [0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,sc_n[12],1'b0}),
        .O(\NLW_z_1_reg[1]_i_1_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,\z_1[1]_i_2_n_0 ,sc_n[11]}));
  LUT4 #(
    .INIT(16'hBF80)) 
    zero_1_i_1
       (.I0(sc_zero),
        .I1(sc_vld),
        .I2(mode_q),
        .I3(zero_1),
        .O(zero_reg_1));
  LUT4 #(
    .INIT(16'hFB08)) 
    zero_a_i_1
       (.I0(sc_zero),
        .I1(sc_vld),
        .I2(mode_q),
        .I3(zero_a),
        .O(zero_reg_0));
  LUT2 #(
    .INIT(4'h2)) 
    zero_i_1
       (.I0(v1),
        .I1(on_q),
        .O(vld_i01_out));
  LUT2 #(
    .INIT(4'h1)) 
    zero_i_2
       (.I0(zero_reg_2),
        .I1(O),
        .O(zero_i_2_n_0));
  FDRE zero_reg
       (.C(clk),
        .CE(vld_i01_out),
        .D(zero_i_2_n_0),
        .Q(sc_zero),
        .R(1'b0));
endmodule

(* ECO_CHECKSUM = "2c19de3a" *) (* EN_IEXP = "1'b1" *) (* EN_MASK = "0" *) 
(* EN_ONLINE = "1" *) (* EN_PLA = "1'b1" *) (* FIFO_AW = "5" *) 
(* FIX_H = "-1" *) (* FIX_H_V = "2'b01" *) (* FIX_MODE = "-1" *) 
(* IB_DW = "8" *) (* IN_BUF_STYLE = "distributed" *) (* LM = "4" *) 
(* SEED_LUT = "1" *) (* S_EXP = "3'b011" *) (* S_IDLE = "3'b000" *) 
(* S_LOAD = "3'b001" *) (* S_MAX = "3'b010" *) (* S_OUT = "3'b110" *) 
(* S_RECIP = "3'b101" *) (* S_SUM = "3'b100" *) 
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

  wire \FSM_onehot_state[3]_i_1_n_0 ;
  wire \FSM_onehot_state[4]_i_1_n_0 ;
  wire \FSM_onehot_state_reg_n_0_[4] ;
  wire acc;
  wire acc0;
  wire [16:16]acc_p;
  wire [24:0]acc_reg;
  wire [24:0]acc_sel;
  wire [7:0]buf_q;
  wire busy;
  wire [9:0]cfg_N;
  wire [2:0]cfg_h;
  wire [2:0]cfg_iters;
  wire [1:0]cfg_mode;
  wire clk;
  wire \credit[0]_i_1_n_0 ;
  wire [5:5]credit_reg;
  wire \credit_reg_n_0_[0] ;
  wire \credit_reg_n_0_[1] ;
  wire \credit_reg_n_0_[2] ;
  wire \credit_reg_n_0_[3] ;
  wire \credit_reg_n_0_[4] ;
  wire [7:0]d;
  wire [4:1]dn0_out;
  wire done;
  wire ds_a;
  wire en0;
  wire err_sat;
  wire err_sat_i_2_n_0;
  wire err_sat_i_3_n_0;
  wire err_tlast;
  wire err_tlast_i_1_n_0;
  wire [4:0]\g_on.kdiff ;
  wire \g_online.u_on_n_1 ;
  (* MAX_FANOUT = "12" *) (* RTL_MAX_FANOUT = "found" *) wire guard;
  wire [1:0]h_q;
  wire [5:0]idx_c;
  wire [24:1]in10;
  wire iss_run0;
  wire iss_run_i_3_n_0;
  wire iss_run_reg_n_0;
  wire issue;
  wire [2:0]iters_q;
  wire [3:0]k;
  wire k_a;
  wire l1;
  wire [7:0]m_axis_tdata;
  wire m_axis_tlast;
  wire m_axis_tready;
  wire m_axis_tvalid;
  wire [3:3]ml;
  wire \ml_reg[1]_srl2___u_exp_g_iexp.u_iexp_last_2_reg_r_n_0 ;
  wire \ml_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r_n_0 ;
  wire mode_q;
  wire [24:0]mul_b;
  wire [47:16]mul_p;
  wire [3:3]mv;
  wire mv0;
  wire \mv_reg[1]_srl2___u_exp_g_iexp.u_iexp_last_2_reg_r_n_0 ;
  wire \mv_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r_n_0 ;
  wire n_last;
  wire [7:0]n_last_c;
  wire [7:0]n_last_cfg;
  wire \n_last_cfg[5]_i_2_n_0 ;
  wire \n_last_cfg[6]_i_2_n_0 ;
  wire \n_last_cfg[6]_i_3_n_0 ;
  wire \n_last_cfg[6]_i_4_n_0 ;
  wire \n_last_cfg[6]_i_5_n_0 ;
  wire \n_last_cfg[7]_i_1_n_0 ;
  wire \n_last_cfg[7]_i_3_n_0 ;
  wire \n_last_reg_n_0_[0] ;
  wire \n_last_reg_n_0_[1] ;
  wire \n_last_reg_n_0_[2] ;
  wire \n_last_reg_n_0_[3] ;
  wire \n_last_reg_n_0_[4] ;
  wire \n_last_reg_n_0_[5] ;
  wire \n_last_reg_n_0_[6] ;
  wire \n_last_reg_n_0_[7] ;
  wire on_q;
  wire on_q_i_1_n_0;
  wire p_0_in;
  wire p_0_in1_in;
  wire p_0_in2_in;
  wire p_12_in;
  wire [0:0]p_2_out;
  wire [7:0]raddr;
  wire rd_cnt0;
  wire \rd_cnt[0]_i_1_n_0 ;
  wire \rd_cnt[1]_i_1_n_0 ;
  wire \rd_cnt[2]_i_1_n_0 ;
  wire \rd_cnt[3]_i_1_n_0 ;
  wire \rd_cnt[4]_i_1_n_0 ;
  wire \rd_cnt[5]_i_1_n_0 ;
  wire \rd_cnt[6]_i_1_n_0 ;
  wire \rd_cnt[7]_i_2_n_0 ;
  wire \rd_cnt[7]_i_3_n_0 ;
  wire rd_is_last;
  wire rd_is_last_i_2_n_0;
  wire rd_is_last_i_3_n_0;
  wire rd_is_last_i_4_n_0;
  wire rd_is_last_i_5_n_0;
  wire rd_is_last_i_6_n_0;
  wire rd_is_last_i_7_n_0;
  wire [24:0]recip_b;
  wire recip_start;
  wire [23:0]rm;
  wire rst_n;
  wire [7:0]s_axis_tdata;
  wire s_axis_tlast;
  wire s_axis_tready;
  wire s_axis_tvalid;
  wire sat0;
  wire [15:0]sat_cnt;
  wire \sat_cnt[15]_i_3_n_0 ;
  wire \sat_cnt[15]_i_4_n_0 ;
  wire \sat_cnt[15]_i_5_n_0 ;
  wire \sat_cnt[15]_i_6_n_0 ;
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
  wire st_out;
  wire start;
  wire u_exp_n_1;
  wire u_exp_n_2;
  wire u_exp_n_24;
  wire u_exp_n_25;
  wire u_exp_n_26;
  wire u_exp_n_27;
  wire u_exp_n_28;
  wire u_exp_n_29;
  wire u_exp_n_3;
  wire u_exp_n_30;
  wire u_exp_n_31;
  wire u_exp_n_32;
  wire u_exp_n_33;
  wire u_exp_n_34;
  wire u_exp_n_35;
  wire u_exp_n_36;
  wire u_exp_n_37;
  wire u_exp_n_38;
  wire u_exp_n_39;
  wire u_exp_n_40;
  wire u_exp_n_41;
  wire u_exp_n_42;
  wire u_exp_n_43;
  wire u_exp_n_44;
  wire u_exp_n_45;
  wire u_exp_n_46;
  wire u_exp_n_47;
  wire u_exp_n_48;
  wire u_exp_n_49;
  wire u_exp_n_50;
  wire u_fifo_n_1;
  wire u_fifo_n_17;
  wire u_fifo_n_18;
  wire u_fifo_n_2;
  wire u_fifo_n_3;
  wire u_fifo_n_4;
  wire u_fifo_n_5;
  wire u_fifo_n_6;
  wire u_fifo_n_7;
  wire u_in_buf_n_13;
  wire u_in_buf_n_15;
  wire u_in_buf_n_16;
  wire u_in_buf_n_17;
  wire u_in_buf_n_18;
  wire u_in_buf_n_19;
  wire u_in_buf_n_20;
  wire u_in_buf_n_21;
  wire u_in_buf_n_22;
  wire u_recip_n_25;
  wire u_recip_n_59;
  wire u_recip_n_60;
  wire u_requant_n_10;
  wire u_requant_n_11;
  wire \u_sub/u0 ;
  wire [4:0]up1_out;
  wire v1;
  wire vld_o;
  wire [7:0]waddr;
  wire wr_cnt;
  wire [7:0]wr_cnt0;
  wire \wr_cnt[7]_i_4_n_0 ;
  wire [8:0]wr_data;
  wire wr_first;
  wire wr_first_i_1_n_0;
  wire wr_is_last;
  wire wr_is_last_i_10_n_0;
  wire wr_is_last_i_11_n_0;
  wire wr_is_last_i_1_n_0;
  wire wr_is_last_i_2_n_0;
  wire wr_is_last_i_3_n_0;
  wire wr_is_last_i_4_n_0;
  wire wr_is_last_i_5_n_0;
  wire wr_is_last_i_6_n_0;
  wire wr_is_last_i_7_n_0;
  wire wr_is_last_i_8_n_0;
  wire wr_is_last_i_9_n_0;
  wire [7:0]x_max;
  wire [2:0]\NLW_sat_cnt_reg[11]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_sat_cnt_reg[15]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_sat_cnt_reg[3]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_sat_cnt_reg[7]_i_1_CO_UNCONNECTED ;

  (* SOFT_HLUTNM = "soft_lutpair123" *) 
  LUT3 #(
    .INIT(8'hEA)) 
    \FSM_onehot_state[3]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[4] ),
        .I1(acc),
        .I2(on_q),
        .O(\FSM_onehot_state[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair123" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \FSM_onehot_state[4]_i_1 
       (.I0(acc),
        .I1(on_q),
        .O(\FSM_onehot_state[4]_i_1_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDSE #(
    .INIT(1'b1)) 
    \FSM_onehot_state_reg[0] 
       (.C(clk),
        .CE(u_exp_n_3),
        .D(st_out),
        .Q(p_0_in2_in),
        .S(p_0_in));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[1] 
       (.C(clk),
        .CE(u_exp_n_3),
        .D(p_0_in1_in),
        .Q(st_out),
        .R(p_0_in));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[2] 
       (.C(clk),
        .CE(u_exp_n_3),
        .D(recip_start),
        .Q(p_0_in1_in),
        .R(p_0_in));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[3] 
       (.C(clk),
        .CE(u_exp_n_3),
        .D(\FSM_onehot_state[3]_i_1_n_0 ),
        .Q(recip_start),
        .R(p_0_in));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[4] 
       (.C(clk),
        .CE(u_exp_n_3),
        .D(\FSM_onehot_state[4]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[4] ),
        .R(p_0_in));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[5] 
       (.C(clk),
        .CE(u_exp_n_3),
        .D(s_axis_tready),
        .Q(acc),
        .R(p_0_in));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[6] 
       (.C(clk),
        .CE(u_exp_n_3),
        .D(p_0_in2_in),
        .Q(s_axis_tready),
        .R(p_0_in));
  FDRE \acc_reg[0] 
       (.C(clk),
        .CE(acc0),
        .D(u_exp_n_27),
        .Q(acc_reg[0]),
        .R(acc));
  FDRE \acc_reg[10] 
       (.C(clk),
        .CE(acc0),
        .D(u_exp_n_33),
        .Q(acc_reg[10]),
        .R(acc));
  FDRE \acc_reg[11] 
       (.C(clk),
        .CE(acc0),
        .D(u_exp_n_32),
        .Q(acc_reg[11]),
        .R(acc));
  FDRE \acc_reg[12] 
       (.C(clk),
        .CE(acc0),
        .D(u_exp_n_39),
        .Q(acc_reg[12]),
        .R(acc));
  FDRE \acc_reg[13] 
       (.C(clk),
        .CE(acc0),
        .D(u_exp_n_38),
        .Q(acc_reg[13]),
        .R(acc));
  FDRE \acc_reg[14] 
       (.C(clk),
        .CE(acc0),
        .D(u_exp_n_37),
        .Q(acc_reg[14]),
        .R(acc));
  FDRE \acc_reg[15] 
       (.C(clk),
        .CE(acc0),
        .D(u_exp_n_36),
        .Q(acc_reg[15]),
        .R(acc));
  FDRE \acc_reg[16] 
       (.C(clk),
        .CE(acc0),
        .D(u_exp_n_43),
        .Q(acc_reg[16]),
        .R(acc));
  FDRE \acc_reg[17] 
       (.C(clk),
        .CE(acc0),
        .D(u_exp_n_42),
        .Q(acc_reg[17]),
        .R(acc));
  FDRE \acc_reg[18] 
       (.C(clk),
        .CE(acc0),
        .D(u_exp_n_41),
        .Q(acc_reg[18]),
        .R(acc));
  FDRE \acc_reg[19] 
       (.C(clk),
        .CE(acc0),
        .D(u_exp_n_40),
        .Q(acc_reg[19]),
        .R(acc));
  FDRE \acc_reg[1] 
       (.C(clk),
        .CE(acc0),
        .D(u_exp_n_26),
        .Q(acc_reg[1]),
        .R(acc));
  FDRE \acc_reg[20] 
       (.C(clk),
        .CE(acc0),
        .D(u_exp_n_47),
        .Q(acc_reg[20]),
        .R(acc));
  FDRE \acc_reg[21] 
       (.C(clk),
        .CE(acc0),
        .D(u_exp_n_46),
        .Q(acc_reg[21]),
        .R(acc));
  FDRE \acc_reg[22] 
       (.C(clk),
        .CE(acc0),
        .D(u_exp_n_45),
        .Q(acc_reg[22]),
        .R(acc));
  FDRE \acc_reg[23] 
       (.C(clk),
        .CE(acc0),
        .D(u_exp_n_44),
        .Q(acc_reg[23]),
        .R(acc));
  FDRE \acc_reg[24] 
       (.C(clk),
        .CE(acc0),
        .D(u_exp_n_48),
        .Q(acc_reg[24]),
        .R(acc));
  FDRE \acc_reg[2] 
       (.C(clk),
        .CE(acc0),
        .D(u_exp_n_25),
        .Q(acc_reg[2]),
        .R(acc));
  FDRE \acc_reg[3] 
       (.C(clk),
        .CE(acc0),
        .D(u_exp_n_24),
        .Q(acc_reg[3]),
        .R(acc));
  FDRE \acc_reg[4] 
       (.C(clk),
        .CE(acc0),
        .D(u_exp_n_31),
        .Q(acc_reg[4]),
        .R(acc));
  FDRE \acc_reg[5] 
       (.C(clk),
        .CE(acc0),
        .D(u_exp_n_30),
        .Q(acc_reg[5]),
        .R(acc));
  FDRE \acc_reg[6] 
       (.C(clk),
        .CE(acc0),
        .D(u_exp_n_29),
        .Q(acc_reg[6]),
        .R(acc));
  FDRE \acc_reg[7] 
       (.C(clk),
        .CE(acc0),
        .D(u_exp_n_28),
        .Q(acc_reg[7]),
        .R(acc));
  FDRE \acc_reg[8] 
       (.C(clk),
        .CE(acc0),
        .D(u_exp_n_35),
        .Q(acc_reg[8]),
        .R(acc));
  FDRE \acc_reg[9] 
       (.C(clk),
        .CE(acc0),
        .D(u_exp_n_34),
        .Q(acc_reg[9]),
        .R(acc));
  FDRE busy_reg
       (.C(clk),
        .CE(1'b1),
        .D(u_fifo_n_17),
        .Q(busy),
        .R(p_0_in));
  LUT1 #(
    .INIT(2'h1)) 
    \credit[0]_i_1 
       (.I0(\credit_reg_n_0_[0] ),
        .O(\credit[0]_i_1_n_0 ));
  FDRE \credit_reg[0] 
       (.C(clk),
        .CE(u_fifo_n_6),
        .D(\credit[0]_i_1_n_0 ),
        .Q(\credit_reg_n_0_[0] ),
        .R(p_0_in));
  FDRE \credit_reg[1] 
       (.C(clk),
        .CE(u_fifo_n_6),
        .D(u_fifo_n_5),
        .Q(\credit_reg_n_0_[1] ),
        .R(p_0_in));
  FDRE \credit_reg[2] 
       (.C(clk),
        .CE(u_fifo_n_6),
        .D(u_fifo_n_4),
        .Q(\credit_reg_n_0_[2] ),
        .R(p_0_in));
  FDRE \credit_reg[3] 
       (.C(clk),
        .CE(u_fifo_n_6),
        .D(u_fifo_n_3),
        .Q(\credit_reg_n_0_[3] ),
        .R(p_0_in));
  FDRE \credit_reg[4] 
       (.C(clk),
        .CE(u_fifo_n_6),
        .D(u_fifo_n_2),
        .Q(\credit_reg_n_0_[4] ),
        .R(p_0_in));
  FDRE \credit_reg[5] 
       (.C(clk),
        .CE(u_fifo_n_6),
        .D(u_fifo_n_1),
        .Q(credit_reg),
        .R(p_0_in));
  FDRE done_reg
       (.C(clk),
        .CE(1'b1),
        .D(u_fifo_n_18),
        .Q(done),
        .R(p_0_in));
  LUT4 #(
    .INIT(16'h0001)) 
    err_sat_i_2
       (.I0(\FSM_onehot_state_reg_n_0_[4] ),
        .I1(st_out),
        .I2(p_0_in1_in),
        .I3(recip_start),
        .O(err_sat_i_2_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    err_sat_i_3
       (.I0(s_axis_tready),
        .I1(acc),
        .O(err_sat_i_3_n_0));
  FDRE err_sat_reg
       (.C(clk),
        .CE(1'b1),
        .D(u_requant_n_11),
        .Q(err_sat),
        .R(p_0_in));
  LUT6 #(
    .INIT(64'h3D557D553C002800)) 
    err_tlast_i_1
       (.I0(\n_last_cfg[7]_i_1_n_0 ),
        .I1(s_axis_tlast),
        .I2(wr_is_last),
        .I3(s_axis_tready),
        .I4(s_axis_tvalid),
        .I5(err_tlast),
        .O(err_tlast_i_1_n_0));
  FDRE err_tlast_reg
       (.C(clk),
        .CE(1'b1),
        .D(err_tlast_i_1_n_0),
        .Q(err_tlast),
        .R(p_0_in));
  softmax_online_acc \g_online.u_on 
       (.D(up1_out),
        .E(en0),
        .\FSM_onehot_state_reg[0] (u_recip_n_25),
        .Q({s_axis_tready,acc,recip_start}),
        .SR(ds_a),
        .\acc_reg[16] (acc_p),
        .clk(clk),
        .guard(guard),
        .\k_a_reg[4]_0 (k_a),
        .\k_a_reg[4]_1 (dn0_out),
        .on_q(on_q),
        .on_q_reg(\g_online.u_on_n_1 ),
        .out(acc_reg),
        .p_0_in(p_0_in),
        .\s20_reg[27]_0 (idx_c),
        .\s20_reg[28]_0 ({acc_sel[24:17],acc_sel[15:0]}),
        .\s20_reg[28]_1 (k),
        .s_axis_tdata(s_axis_tdata[2:0]),
        .s_axis_tvalid(s_axis_tvalid),
        .wr_first(wr_first));
  FDRE \h_q_reg[0] 
       (.C(clk),
        .CE(\n_last_cfg[7]_i_1_n_0 ),
        .D(cfg_h[0]),
        .Q(h_q[0]),
        .R(1'b0));
  FDRE \h_q_reg[1] 
       (.C(clk),
        .CE(\n_last_cfg[7]_i_1_n_0 ),
        .D(cfg_h[1]),
        .Q(h_q[1]),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h0DFF)) 
    iss_run_i_3
       (.I0(st_out),
        .I1(credit_reg),
        .I2(\FSM_onehot_state_reg_n_0_[4] ),
        .I3(iss_run_reg_n_0),
        .O(iss_run_i_3_n_0));
  FDRE iss_run_reg
       (.C(clk),
        .CE(1'b1),
        .D(u_recip_n_59),
        .Q(iss_run_reg_n_0),
        .R(p_0_in));
  FDRE \iters_q_reg[0] 
       (.C(clk),
        .CE(\n_last_cfg[7]_i_1_n_0 ),
        .D(cfg_iters[0]),
        .Q(iters_q[0]),
        .R(1'b0));
  FDRE \iters_q_reg[1] 
       (.C(clk),
        .CE(\n_last_cfg[7]_i_1_n_0 ),
        .D(cfg_iters[1]),
        .Q(iters_q[1]),
        .R(1'b0));
  FDRE \iters_q_reg[2] 
       (.C(clk),
        .CE(\n_last_cfg[7]_i_1_n_0 ),
        .D(cfg_iters[2]),
        .Q(iters_q[2]),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h80888080)) 
    l1_i_1
       (.I0(rd_is_last),
        .I1(iss_run_reg_n_0),
        .I2(\FSM_onehot_state_reg_n_0_[4] ),
        .I3(credit_reg),
        .I4(st_out),
        .O(iss_run0));
  FDRE l1_reg
       (.C(clk),
        .CE(1'b1),
        .D(iss_run0),
        .Q(l1),
        .R(p_0_in));
  (* srl_bus_name = "\ml_reg " *) 
  (* srl_name = "\ml_reg[1]_srl2___u_exp_g_iexp.u_iexp_last_2_reg_r " *) 
  SRL16E \ml_reg[1]_srl2___u_exp_g_iexp.u_iexp_last_2_reg_r 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(clk),
        .D(p_2_out),
        .Q(\ml_reg[1]_srl2___u_exp_g_iexp.u_iexp_last_2_reg_r_n_0 ));
  FDRE \ml_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r 
       (.C(clk),
        .CE(1'b1),
        .D(\ml_reg[1]_srl2___u_exp_g_iexp.u_iexp_last_2_reg_r_n_0 ),
        .Q(\ml_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r_n_0 ),
        .R(1'b0));
  FDRE \ml_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(u_exp_n_50),
        .Q(ml),
        .R(p_0_in));
  FDRE mode_q_reg
       (.C(clk),
        .CE(\n_last_cfg[7]_i_1_n_0 ),
        .D(cfg_mode[0]),
        .Q(mode_q),
        .R(1'b0));
  (* srl_bus_name = "\mv_reg " *) 
  (* srl_name = "\mv_reg[1]_srl2___u_exp_g_iexp.u_iexp_last_2_reg_r " *) 
  SRL16E \mv_reg[1]_srl2___u_exp_g_iexp.u_iexp_last_2_reg_r 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(clk),
        .D(mv0),
        .Q(\mv_reg[1]_srl2___u_exp_g_iexp.u_iexp_last_2_reg_r_n_0 ));
  FDRE \mv_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r 
       (.C(clk),
        .CE(1'b1),
        .D(\mv_reg[1]_srl2___u_exp_g_iexp.u_iexp_last_2_reg_r_n_0 ),
        .Q(\mv_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r_n_0 ),
        .R(1'b0));
  FDRE \mv_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(u_exp_n_49),
        .Q(mv),
        .R(p_0_in));
  LUT4 #(
    .INIT(16'h8880)) 
    \n_last[7]_i_1 
       (.I0(s_axis_tvalid),
        .I1(s_axis_tready),
        .I2(wr_is_last),
        .I3(s_axis_tlast),
        .O(n_last));
  (* SOFT_HLUTNM = "soft_lutpair120" *) 
  LUT3 #(
    .INIT(8'h5D)) 
    \n_last_cfg[0]_i_1 
       (.I0(\n_last_cfg[6]_i_3_n_0 ),
        .I1(\n_last_cfg[6]_i_2_n_0 ),
        .I2(cfg_N[0]),
        .O(n_last_c[0]));
  (* SOFT_HLUTNM = "soft_lutpair113" *) 
  LUT4 #(
    .INIT(16'h82AA)) 
    \n_last_cfg[1]_i_1 
       (.I0(\n_last_cfg[6]_i_2_n_0 ),
        .I1(cfg_N[1]),
        .I2(cfg_N[0]),
        .I3(\n_last_cfg[6]_i_3_n_0 ),
        .O(n_last_c[1]));
  (* SOFT_HLUTNM = "soft_lutpair113" *) 
  LUT5 #(
    .INIT(32'h8882AAAA)) 
    \n_last_cfg[2]_i_1 
       (.I0(\n_last_cfg[6]_i_2_n_0 ),
        .I1(cfg_N[2]),
        .I2(cfg_N[0]),
        .I3(cfg_N[1]),
        .I4(\n_last_cfg[6]_i_3_n_0 ),
        .O(n_last_c[2]));
  LUT6 #(
    .INIT(64'hAAAAAAA22222222A)) 
    \n_last_cfg[3]_i_1 
       (.I0(\n_last_cfg[6]_i_2_n_0 ),
        .I1(\n_last_cfg[6]_i_3_n_0 ),
        .I2(cfg_N[0]),
        .I3(cfg_N[1]),
        .I4(cfg_N[2]),
        .I5(cfg_N[3]),
        .O(n_last_c[3]));
  LUT5 #(
    .INIT(32'h8288AAAA)) 
    \n_last_cfg[4]_i_1 
       (.I0(\n_last_cfg[6]_i_2_n_0 ),
        .I1(cfg_N[4]),
        .I2(cfg_N[3]),
        .I3(\n_last_cfg[5]_i_2_n_0 ),
        .I4(\n_last_cfg[6]_i_3_n_0 ),
        .O(n_last_c[4]));
  LUT6 #(
    .INIT(64'h88828888AAAAAAAA)) 
    \n_last_cfg[5]_i_1 
       (.I0(\n_last_cfg[6]_i_2_n_0 ),
        .I1(cfg_N[5]),
        .I2(cfg_N[4]),
        .I3(cfg_N[3]),
        .I4(\n_last_cfg[5]_i_2_n_0 ),
        .I5(\n_last_cfg[6]_i_3_n_0 ),
        .O(n_last_c[5]));
  LUT3 #(
    .INIT(8'h01)) 
    \n_last_cfg[5]_i_2 
       (.I0(cfg_N[0]),
        .I1(cfg_N[1]),
        .I2(cfg_N[2]),
        .O(\n_last_cfg[5]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair120" *) 
  LUT4 #(
    .INIT(16'h28AA)) 
    \n_last_cfg[6]_i_1 
       (.I0(\n_last_cfg[6]_i_2_n_0 ),
        .I1(cfg_N[6]),
        .I2(\n_last_cfg[7]_i_3_n_0 ),
        .I3(\n_last_cfg[6]_i_3_n_0 ),
        .O(n_last_c[6]));
  LUT3 #(
    .INIT(8'hEF)) 
    \n_last_cfg[6]_i_2 
       (.I0(cfg_N[9]),
        .I1(cfg_N[8]),
        .I2(\n_last_cfg[6]_i_4_n_0 ),
        .O(\n_last_cfg[6]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h45)) 
    \n_last_cfg[6]_i_3 
       (.I0(cfg_N[9]),
        .I1(\n_last_cfg[6]_i_4_n_0 ),
        .I2(cfg_N[8]),
        .O(\n_last_cfg[6]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h00000001)) 
    \n_last_cfg[6]_i_4 
       (.I0(cfg_N[0]),
        .I1(cfg_N[5]),
        .I2(cfg_N[7]),
        .I3(cfg_N[6]),
        .I4(\n_last_cfg[6]_i_5_n_0 ),
        .O(\n_last_cfg[6]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \n_last_cfg[6]_i_5 
       (.I0(cfg_N[1]),
        .I1(cfg_N[2]),
        .I2(cfg_N[3]),
        .I3(cfg_N[4]),
        .O(\n_last_cfg[6]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \n_last_cfg[7]_i_1 
       (.I0(start),
        .I1(p_0_in2_in),
        .O(\n_last_cfg[7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFEFEEEE)) 
    \n_last_cfg[7]_i_2 
       (.I0(cfg_N[9]),
        .I1(cfg_N[8]),
        .I2(\n_last_cfg[7]_i_3_n_0 ),
        .I3(cfg_N[6]),
        .I4(cfg_N[7]),
        .O(n_last_c[7]));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \n_last_cfg[7]_i_3 
       (.I0(cfg_N[4]),
        .I1(cfg_N[3]),
        .I2(cfg_N[0]),
        .I3(cfg_N[1]),
        .I4(cfg_N[2]),
        .I5(cfg_N[5]),
        .O(\n_last_cfg[7]_i_3_n_0 ));
  FDRE \n_last_cfg_reg[0] 
       (.C(clk),
        .CE(\n_last_cfg[7]_i_1_n_0 ),
        .D(n_last_c[0]),
        .Q(n_last_cfg[0]),
        .R(1'b0));
  FDRE \n_last_cfg_reg[1] 
       (.C(clk),
        .CE(\n_last_cfg[7]_i_1_n_0 ),
        .D(n_last_c[1]),
        .Q(n_last_cfg[1]),
        .R(1'b0));
  FDRE \n_last_cfg_reg[2] 
       (.C(clk),
        .CE(\n_last_cfg[7]_i_1_n_0 ),
        .D(n_last_c[2]),
        .Q(n_last_cfg[2]),
        .R(1'b0));
  FDRE \n_last_cfg_reg[3] 
       (.C(clk),
        .CE(\n_last_cfg[7]_i_1_n_0 ),
        .D(n_last_c[3]),
        .Q(n_last_cfg[3]),
        .R(1'b0));
  FDRE \n_last_cfg_reg[4] 
       (.C(clk),
        .CE(\n_last_cfg[7]_i_1_n_0 ),
        .D(n_last_c[4]),
        .Q(n_last_cfg[4]),
        .R(1'b0));
  FDRE \n_last_cfg_reg[5] 
       (.C(clk),
        .CE(\n_last_cfg[7]_i_1_n_0 ),
        .D(n_last_c[5]),
        .Q(n_last_cfg[5]),
        .R(1'b0));
  FDRE \n_last_cfg_reg[6] 
       (.C(clk),
        .CE(\n_last_cfg[7]_i_1_n_0 ),
        .D(n_last_c[6]),
        .Q(n_last_cfg[6]),
        .R(1'b0));
  FDRE \n_last_cfg_reg[7] 
       (.C(clk),
        .CE(\n_last_cfg[7]_i_1_n_0 ),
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
  LUT2 #(
    .INIT(4'h8)) 
    on_q_i_1
       (.I0(cfg_mode[0]),
        .I1(cfg_mode[1]),
        .O(on_q_i_1_n_0));
  FDRE on_q_reg
       (.C(clk),
        .CE(\n_last_cfg[7]_i_1_n_0 ),
        .D(on_q_i_1_n_0),
        .Q(on_q),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair126" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \rd_cnt[0]_i_1 
       (.I0(raddr[0]),
        .O(\rd_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair126" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rd_cnt[1]_i_1 
       (.I0(raddr[0]),
        .I1(raddr[1]),
        .O(\rd_cnt[1]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h6A)) 
    \rd_cnt[2]_i_1 
       (.I0(raddr[2]),
        .I1(raddr[1]),
        .I2(raddr[0]),
        .O(\rd_cnt[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h6AAA)) 
    \rd_cnt[3]_i_1 
       (.I0(raddr[3]),
        .I1(raddr[0]),
        .I2(raddr[1]),
        .I3(raddr[2]),
        .O(\rd_cnt[3]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \rd_cnt[4]_i_1 
       (.I0(raddr[4]),
        .I1(raddr[2]),
        .I2(raddr[1]),
        .I3(raddr[0]),
        .I4(raddr[3]),
        .O(\rd_cnt[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \rd_cnt[5]_i_1 
       (.I0(raddr[5]),
        .I1(raddr[3]),
        .I2(raddr[0]),
        .I3(raddr[1]),
        .I4(raddr[2]),
        .I5(raddr[4]),
        .O(\rd_cnt[5]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \rd_cnt[6]_i_1 
       (.I0(raddr[6]),
        .I1(\rd_cnt[7]_i_3_n_0 ),
        .O(\rd_cnt[6]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h6A)) 
    \rd_cnt[7]_i_2 
       (.I0(raddr[7]),
        .I1(\rd_cnt[7]_i_3_n_0 ),
        .I2(raddr[6]),
        .O(\rd_cnt[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \rd_cnt[7]_i_3 
       (.I0(raddr[5]),
        .I1(raddr[3]),
        .I2(raddr[0]),
        .I3(raddr[1]),
        .I4(raddr[2]),
        .I5(raddr[4]),
        .O(\rd_cnt[7]_i_3_n_0 ));
  FDRE \rd_cnt_reg[0] 
       (.C(clk),
        .CE(issue),
        .D(\rd_cnt[0]_i_1_n_0 ),
        .Q(raddr[0]),
        .R(rd_cnt0));
  FDRE \rd_cnt_reg[1] 
       (.C(clk),
        .CE(issue),
        .D(\rd_cnt[1]_i_1_n_0 ),
        .Q(raddr[1]),
        .R(rd_cnt0));
  FDRE \rd_cnt_reg[2] 
       (.C(clk),
        .CE(issue),
        .D(\rd_cnt[2]_i_1_n_0 ),
        .Q(raddr[2]),
        .R(rd_cnt0));
  FDRE \rd_cnt_reg[3] 
       (.C(clk),
        .CE(issue),
        .D(\rd_cnt[3]_i_1_n_0 ),
        .Q(raddr[3]),
        .R(rd_cnt0));
  FDRE \rd_cnt_reg[4] 
       (.C(clk),
        .CE(issue),
        .D(\rd_cnt[4]_i_1_n_0 ),
        .Q(raddr[4]),
        .R(rd_cnt0));
  FDRE \rd_cnt_reg[5] 
       (.C(clk),
        .CE(issue),
        .D(\rd_cnt[5]_i_1_n_0 ),
        .Q(raddr[5]),
        .R(rd_cnt0));
  FDRE \rd_cnt_reg[6] 
       (.C(clk),
        .CE(issue),
        .D(\rd_cnt[6]_i_1_n_0 ),
        .Q(raddr[6]),
        .R(rd_cnt0));
  FDRE \rd_cnt_reg[7] 
       (.C(clk),
        .CE(issue),
        .D(\rd_cnt[7]_i_2_n_0 ),
        .Q(raddr[7]),
        .R(rd_cnt0));
  LUT5 #(
    .INIT(32'h00000001)) 
    rd_is_last_i_2
       (.I0(\n_last_reg_n_0_[0] ),
        .I1(\n_last_reg_n_0_[3] ),
        .I2(\n_last_reg_n_0_[1] ),
        .I3(\n_last_reg_n_0_[2] ),
        .I4(rd_is_last_i_5_n_0),
        .O(rd_is_last_i_2_n_0));
  LUT6 #(
    .INIT(64'h0000000041000041)) 
    rd_is_last_i_3
       (.I0(rd_is_last_i_6_n_0),
        .I1(\rd_cnt[4]_i_1_n_0 ),
        .I2(\n_last_reg_n_0_[4] ),
        .I3(\rd_cnt[5]_i_1_n_0 ),
        .I4(\n_last_reg_n_0_[5] ),
        .I5(rd_is_last_i_7_n_0),
        .O(rd_is_last_i_3_n_0));
  LUT5 #(
    .INIT(32'hE77BBDDE)) 
    rd_is_last_i_4
       (.I0(\n_last_reg_n_0_[6] ),
        .I1(raddr[7]),
        .I2(\rd_cnt[7]_i_3_n_0 ),
        .I3(raddr[6]),
        .I4(\n_last_reg_n_0_[7] ),
        .O(rd_is_last_i_4_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    rd_is_last_i_5
       (.I0(\n_last_reg_n_0_[5] ),
        .I1(\n_last_reg_n_0_[4] ),
        .I2(\n_last_reg_n_0_[7] ),
        .I3(\n_last_reg_n_0_[6] ),
        .O(rd_is_last_i_5_n_0));
  LUT5 #(
    .INIT(32'h95556AAA)) 
    rd_is_last_i_6
       (.I0(\n_last_reg_n_0_[3] ),
        .I1(raddr[2]),
        .I2(raddr[1]),
        .I3(raddr[0]),
        .I4(raddr[3]),
        .O(rd_is_last_i_6_n_0));
  LUT6 #(
    .INIT(64'hFB7DEFFFEFFFFB7D)) 
    rd_is_last_i_7
       (.I0(\n_last_reg_n_0_[0] ),
        .I1(\n_last_reg_n_0_[1] ),
        .I2(raddr[1]),
        .I3(raddr[0]),
        .I4(\n_last_reg_n_0_[2] ),
        .I5(raddr[2]),
        .O(rd_is_last_i_7_n_0));
  FDRE rd_is_last_reg
       (.C(clk),
        .CE(1'b1),
        .D(u_recip_n_60),
        .Q(rd_is_last),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \sat_cnt[15]_i_3 
       (.I0(sat_cnt[11]),
        .I1(sat_cnt[2]),
        .I2(sat_cnt[15]),
        .I3(sat_cnt[4]),
        .O(\sat_cnt[15]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \sat_cnt[15]_i_4 
       (.I0(sat_cnt[14]),
        .I1(sat_cnt[0]),
        .I2(sat_cnt[12]),
        .I3(sat_cnt[3]),
        .O(\sat_cnt[15]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \sat_cnt[15]_i_5 
       (.I0(sat_cnt[6]),
        .I1(sat_cnt[5]),
        .I2(sat_cnt[9]),
        .I3(sat_cnt[8]),
        .O(\sat_cnt[15]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \sat_cnt[15]_i_6 
       (.I0(sat_cnt[13]),
        .I1(sat_cnt[10]),
        .I2(sat_cnt[7]),
        .I3(sat_cnt[1]),
        .O(\sat_cnt[15]_i_6_n_0 ));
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
        .R(p_0_in));
  FDRE \sat_cnt_reg[10] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[11]_i_1_n_5 ),
        .Q(sat_cnt[10]),
        .R(p_0_in));
  FDRE \sat_cnt_reg[11] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[11]_i_1_n_4 ),
        .Q(sat_cnt[11]),
        .R(p_0_in));
  (* OPT_MODIFIED = "SWEEP" *) 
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
        .R(p_0_in));
  FDRE \sat_cnt_reg[13] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[15]_i_2_n_6 ),
        .Q(sat_cnt[13]),
        .R(p_0_in));
  FDRE \sat_cnt_reg[14] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[15]_i_2_n_5 ),
        .Q(sat_cnt[14]),
        .R(p_0_in));
  FDRE \sat_cnt_reg[15] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[15]_i_2_n_4 ),
        .Q(sat_cnt[15]),
        .R(p_0_in));
  (* OPT_MODIFIED = "SWEEP" *) 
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
        .R(p_0_in));
  FDRE \sat_cnt_reg[2] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[3]_i_1_n_5 ),
        .Q(sat_cnt[2]),
        .R(p_0_in));
  FDRE \sat_cnt_reg[3] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[3]_i_1_n_4 ),
        .Q(sat_cnt[3]),
        .R(p_0_in));
  (* OPT_MODIFIED = "SWEEP" *) 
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
        .R(p_0_in));
  FDRE \sat_cnt_reg[5] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[7]_i_1_n_6 ),
        .Q(sat_cnt[5]),
        .R(p_0_in));
  FDRE \sat_cnt_reg[6] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[7]_i_1_n_5 ),
        .Q(sat_cnt[6]),
        .R(p_0_in));
  FDRE \sat_cnt_reg[7] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[7]_i_1_n_4 ),
        .Q(sat_cnt[7]),
        .R(p_0_in));
  (* OPT_MODIFIED = "SWEEP" *) 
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
        .R(p_0_in));
  FDRE \sat_cnt_reg[9] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[11]_i_1_n_6 ),
        .Q(sat_cnt[9]),
        .R(p_0_in));
  softmax_exp_unit u_exp
       (.CO(u_exp_n_1),
        .D(mul_b[16:0]),
        .E(u_exp_n_3),
        .\FSM_onehot_state_reg[0] (n_last),
        .\FSM_onehot_state_reg[0]_0 (\n_last_cfg[7]_i_1_n_0 ),
        .\FSM_onehot_state_reg[0]_1 (u_fifo_n_7),
        .\FSM_onehot_state_reg[0]_2 (\g_online.u_on_n_1 ),
        .O(u_exp_n_2),
        .Q(buf_q[6:0]),
        .S({u_in_buf_n_15,u_in_buf_n_16,u_in_buf_n_17,u_in_buf_n_18}),
        .acc0(acc0),
        .\acc_reg[0] ({\FSM_onehot_state_reg_n_0_[4] ,st_out}),
        .\acc_reg[19] ({u_exp_n_40,u_exp_n_41,u_exp_n_42,u_exp_n_43}),
        .\acc_reg[23] ({u_exp_n_44,u_exp_n_45,u_exp_n_46,u_exp_n_47}),
        .\acc_reg[24] (u_exp_n_48),
        .\c1_reg[16] (recip_b[16:0]),
        .clk(clk),
        .\e_q_reg[11] ({u_exp_n_32,u_exp_n_33,u_exp_n_34,u_exp_n_35}),
        .\e_q_reg[15] ({u_exp_n_36,u_exp_n_37,u_exp_n_38,u_exp_n_39}),
        .\e_q_reg[3] ({u_exp_n_24,u_exp_n_25,u_exp_n_26,u_exp_n_27}),
        .\e_q_reg[7] ({u_exp_n_28,u_exp_n_29,u_exp_n_30,u_exp_n_31}),
        .\g_on.k1_reg[4]_0 (\g_on.kdiff ),
        .l1(l1),
        .\ml_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r (u_exp_n_50),
        .\ml_reg[3] (\ml_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r_n_0 ),
        .mode_q(mode_q),
        .mv0(mv0),
        .\mv_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r (u_exp_n_49),
        .\mv_reg[3] (\mv_reg[2]_u_exp_g_iexp.u_iexp_last_3_reg_r_n_0 ),
        .\n_reg[12] (d),
        .on_q(on_q),
        .out(acc_reg),
        .p_0_in(p_0_in),
        .p_2_out(p_2_out),
        .rst_n(rst_n),
        .\t_a_reg[5] (h_q),
        .\u_reg[11] (x_max[7]),
        .\u_reg[11]_0 ({u_in_buf_n_19,u_in_buf_n_20,u_in_buf_n_21,u_in_buf_n_22}),
        .\u_reg[12] (\u_sub/u0 ),
        .v1(v1),
        .zero_reg(u_in_buf_n_13));
  softmax_out_fifo u_fifo
       (.D({u_fifo_n_1,u_fifo_n_2,u_fifo_n_3,u_fifo_n_4,u_fifo_n_5}),
        .E(u_fifo_n_6),
        .Q({credit_reg,\credit_reg_n_0_[4] ,\credit_reg_n_0_[3] ,\credit_reg_n_0_[2] ,\credit_reg_n_0_[1] ,\credit_reg_n_0_[0] }),
        .busy(busy),
        .busy_reg(\n_last_cfg[7]_i_1_n_0 ),
        .clk(clk),
        .\credit_reg[0] (iss_run_reg_n_0),
        .\credit_reg[0]_0 ({\FSM_onehot_state_reg_n_0_[4] ,st_out}),
        .done(done),
        .dout({m_axis_tlast,m_axis_tdata}),
        .\dout_reg[8]_0 (u_fifo_n_17),
        .\dout_reg[8]_1 (u_fifo_n_18),
        .dout_vld_reg_0(m_axis_tvalid),
        .m_axis_tready(m_axis_tready),
        .m_axis_tready_0(u_fifo_n_7),
        .p_0_in(p_0_in),
        .wr_data(wr_data),
        .\wr_ptr_reg[5]_0 (vld_o));
  softmax_in_buf u_in_buf
       (.CO(u_exp_n_1),
        .E(issue),
        .O(u_exp_n_2),
        .Q(x_max),
        .S({u_in_buf_n_15,u_in_buf_n_16,u_in_buf_n_17,u_in_buf_n_18}),
        .clk(clk),
        .\max_q_reg[6] ({\g_on.kdiff [4:3],\g_on.kdiff [1:0]}),
        .\max_q_reg[7] (\u_sub/u0 ),
        .\max_q_reg[7]_0 (u_in_buf_n_13),
        .mem_reg_192_255_7_7_0({s_axis_tready,\FSM_onehot_state_reg_n_0_[4] ,st_out}),
        .mem_reg_192_255_7_7_1(waddr),
        .rdata(buf_q),
        .\rdata_reg[0]_0 (raddr),
        .\rdata_reg[7]_0 ({u_in_buf_n_19,u_in_buf_n_20,u_in_buf_n_21,u_in_buf_n_22}),
        .\rdata_reg[7]_1 (iss_run_reg_n_0),
        .\rdata_reg[7]_2 (credit_reg),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tvalid(s_axis_tvalid));
  softmax_max u_max
       (.D(up1_out),
        .E(en0),
        .Q(s_axis_tready),
        .SR(ds_a),
        .clk(clk),
        .max_q(x_max),
        .\max_q_reg[3]_0 (\g_on.kdiff [2]),
        .\max_q_reg[6]_0 (d),
        .\max_q_reg[7]_0 (dn0_out),
        .rdata(buf_q),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tvalid(s_axis_tvalid),
        .wr_first(wr_first),
        .wr_first_reg(k_a));
  softmax_mul25 u_mul
       (.E(mv),
        .Q(st_out),
        .SS(sat0),
        .\c1_reg[24]_0 (recip_b[24:17]),
        .clk(clk),
        .in10(in10),
        .mul_b(mul_b),
        .out(rm),
        .p_hi_reg_0({mul_p[47:24],mul_p[16]}));
  softmax_recip u_recip
       (.D(k),
        .\FSM_onehot_state_reg[5] (u_recip_n_59),
        .\FSM_sequential_st_reg[1]_0 (u_recip_n_25),
        .Q({acc,recip_start,p_0_in1_in,st_out}),
        .SR(rd_cnt0),
        .clk(clk),
        .guard(guard),
        .\idx_r_reg[5]_0 (idx_c),
        .in10(in10),
        .iss_run_reg(iss_run_i_3_n_0),
        .iss_run_reg_0(iss_run_reg_n_0),
        .\it_cnt_reg[2]_0 (iters_q),
        .mul_b(mul_b[24:17]),
        .\mul_b_reg[24]_0 (recip_b),
        .on_q(on_q),
        .out(rm),
        .p_0_in(p_0_in),
        .rd_is_last(rd_is_last),
        .rd_is_last_reg(u_recip_n_60),
        .rd_is_last_reg_0(rd_is_last_i_2_n_0),
        .rd_is_last_reg_1(rd_is_last_i_3_n_0),
        .rd_is_last_reg_2(rd_is_last_i_4_n_0),
        .\rm_reg[23]_i_3_0 ({mul_p[47:24],mul_p[16]}),
        .\s_q_reg[16]_0 (acc_p),
        .\s_q_reg[24]_0 ({acc_sel[24:17],acc_sel[15:0]}));
  softmax_requant u_requant
       (.D(mul_p[39:32]),
        .E(mv),
        .Q(p_0_in2_in),
        .SS(sat0),
        .clk(clk),
        .err_sat(err_sat),
        .err_sat_reg(err_sat_i_2_n_0),
        .err_sat_reg_0(err_sat_i_3_n_0),
        .ml(ml),
        .p_0_in(p_0_in),
        .\sat_cnt_reg[0] (\sat_cnt[15]_i_3_n_0 ),
        .\sat_cnt_reg[0]_0 (\sat_cnt[15]_i_4_n_0 ),
        .\sat_cnt_reg[0]_1 (\sat_cnt[15]_i_5_n_0 ),
        .\sat_cnt_reg[0]_2 (\sat_cnt[15]_i_6_n_0 ),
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
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair125" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \wr_cnt[0]_i_1 
       (.I0(waddr[0]),
        .O(wr_cnt0[0]));
  (* SOFT_HLUTNM = "soft_lutpair125" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \wr_cnt[1]_i_1 
       (.I0(waddr[0]),
        .I1(waddr[1]),
        .O(wr_cnt0[1]));
  LUT3 #(
    .INIT(8'h6A)) 
    \wr_cnt[2]_i_1 
       (.I0(waddr[2]),
        .I1(waddr[1]),
        .I2(waddr[0]),
        .O(wr_cnt0[2]));
  LUT4 #(
    .INIT(16'h6AAA)) 
    \wr_cnt[3]_i_1 
       (.I0(waddr[3]),
        .I1(waddr[0]),
        .I2(waddr[1]),
        .I3(waddr[2]),
        .O(wr_cnt0[3]));
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \wr_cnt[4]_i_1 
       (.I0(waddr[4]),
        .I1(waddr[2]),
        .I2(waddr[1]),
        .I3(waddr[0]),
        .I4(waddr[3]),
        .O(wr_cnt0[4]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \wr_cnt[5]_i_1 
       (.I0(waddr[5]),
        .I1(waddr[3]),
        .I2(waddr[0]),
        .I3(waddr[1]),
        .I4(waddr[2]),
        .I5(waddr[4]),
        .O(wr_cnt0[5]));
  LUT2 #(
    .INIT(4'h6)) 
    \wr_cnt[6]_i_1 
       (.I0(waddr[6]),
        .I1(\wr_cnt[7]_i_4_n_0 ),
        .O(wr_cnt0[6]));
  LUT4 #(
    .INIT(16'h0888)) 
    \wr_cnt[7]_i_1 
       (.I0(p_0_in2_in),
        .I1(start),
        .I2(s_axis_tvalid),
        .I3(s_axis_tready),
        .O(wr_cnt));
  LUT2 #(
    .INIT(4'h8)) 
    \wr_cnt[7]_i_2 
       (.I0(s_axis_tready),
        .I1(s_axis_tvalid),
        .O(p_12_in));
  LUT3 #(
    .INIT(8'h78)) 
    \wr_cnt[7]_i_3 
       (.I0(waddr[6]),
        .I1(\wr_cnt[7]_i_4_n_0 ),
        .I2(waddr[7]),
        .O(wr_cnt0[7]));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \wr_cnt[7]_i_4 
       (.I0(waddr[5]),
        .I1(waddr[3]),
        .I2(waddr[0]),
        .I3(waddr[1]),
        .I4(waddr[2]),
        .I5(waddr[4]),
        .O(\wr_cnt[7]_i_4_n_0 ));
  FDRE \wr_cnt_reg[0] 
       (.C(clk),
        .CE(p_12_in),
        .D(wr_cnt0[0]),
        .Q(waddr[0]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[1] 
       (.C(clk),
        .CE(p_12_in),
        .D(wr_cnt0[1]),
        .Q(waddr[1]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[2] 
       (.C(clk),
        .CE(p_12_in),
        .D(wr_cnt0[2]),
        .Q(waddr[2]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[3] 
       (.C(clk),
        .CE(p_12_in),
        .D(wr_cnt0[3]),
        .Q(waddr[3]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[4] 
       (.C(clk),
        .CE(p_12_in),
        .D(wr_cnt0[4]),
        .Q(waddr[4]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[5] 
       (.C(clk),
        .CE(p_12_in),
        .D(wr_cnt0[5]),
        .Q(waddr[5]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[6] 
       (.C(clk),
        .CE(p_12_in),
        .D(wr_cnt0[6]),
        .Q(waddr[6]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[7] 
       (.C(clk),
        .CE(p_12_in),
        .D(wr_cnt0[7]),
        .Q(waddr[7]),
        .R(wr_cnt));
  LUT5 #(
    .INIT(32'h00EAEAEA)) 
    wr_first_i_1
       (.I0(wr_first),
        .I1(start),
        .I2(p_0_in2_in),
        .I3(s_axis_tvalid),
        .I4(s_axis_tready),
        .O(wr_first_i_1_n_0));
  FDRE wr_first_reg
       (.C(clk),
        .CE(1'b1),
        .D(wr_first_i_1_n_0),
        .Q(wr_first),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hAA0CAAFFAA0CAA00)) 
    wr_is_last_i_1
       (.I0(wr_is_last_i_2_n_0),
        .I1(wr_is_last_i_3_n_0),
        .I2(wr_is_last_i_4_n_0),
        .I3(p_12_in),
        .I4(\n_last_cfg[7]_i_1_n_0 ),
        .I5(wr_is_last),
        .O(wr_is_last_i_1_n_0));
  LUT6 #(
    .INIT(64'hFFEEFFEFFFCFFFEE)) 
    wr_is_last_i_10
       (.I0(cfg_N[7]),
        .I1(cfg_N[8]),
        .I2(\n_last_cfg[6]_i_4_n_0 ),
        .I3(cfg_N[9]),
        .I4(\n_last_cfg[7]_i_3_n_0 ),
        .I5(cfg_N[6]),
        .O(wr_is_last_i_10_n_0));
  LUT4 #(
    .INIT(16'h8000)) 
    wr_is_last_i_11
       (.I0(waddr[3]),
        .I1(waddr[0]),
        .I2(waddr[1]),
        .I3(waddr[2]),
        .O(wr_is_last_i_11_n_0));
  LUT5 #(
    .INIT(32'h00004004)) 
    wr_is_last_i_2
       (.I0(wr_is_last_i_5_n_0),
        .I1(wr_is_last_i_6_n_0),
        .I2(wr_cnt0[3]),
        .I3(n_last_cfg[3]),
        .I4(wr_is_last_i_7_n_0),
        .O(wr_is_last_i_2_n_0));
  LUT6 #(
    .INIT(64'h00F000F010F000F0)) 
    wr_is_last_i_3
       (.I0(cfg_N[2]),
        .I1(cfg_N[3]),
        .I2(\n_last_cfg[6]_i_3_n_0 ),
        .I3(\n_last_cfg[6]_i_2_n_0 ),
        .I4(cfg_N[0]),
        .I5(cfg_N[1]),
        .O(wr_is_last_i_3_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFAAAA28AA)) 
    wr_is_last_i_4
       (.I0(\n_last_cfg[6]_i_2_n_0 ),
        .I1(cfg_N[5]),
        .I2(wr_is_last_i_8_n_0),
        .I3(\n_last_cfg[6]_i_3_n_0 ),
        .I4(wr_is_last_i_9_n_0),
        .I5(wr_is_last_i_10_n_0),
        .O(wr_is_last_i_4_n_0));
  LUT6 #(
    .INIT(64'hF7BFFDEFEFF7BFFD)) 
    wr_is_last_i_5
       (.I0(n_last_cfg[0]),
        .I1(n_last_cfg[2]),
        .I2(waddr[0]),
        .I3(waddr[1]),
        .I4(waddr[2]),
        .I5(n_last_cfg[1]),
        .O(wr_is_last_i_5_n_0));
  LUT5 #(
    .INIT(32'h09906009)) 
    wr_is_last_i_6
       (.I0(waddr[5]),
        .I1(n_last_cfg[5]),
        .I2(waddr[4]),
        .I3(wr_is_last_i_11_n_0),
        .I4(n_last_cfg[4]),
        .O(wr_is_last_i_6_n_0));
  LUT5 #(
    .INIT(32'hE77BBDDE)) 
    wr_is_last_i_7
       (.I0(n_last_cfg[6]),
        .I1(waddr[7]),
        .I2(\wr_cnt[7]_i_4_n_0 ),
        .I3(waddr[6]),
        .I4(n_last_cfg[7]),
        .O(wr_is_last_i_7_n_0));
  LUT5 #(
    .INIT(32'h00000001)) 
    wr_is_last_i_8
       (.I0(cfg_N[2]),
        .I1(cfg_N[1]),
        .I2(cfg_N[0]),
        .I3(cfg_N[3]),
        .I4(cfg_N[4]),
        .O(wr_is_last_i_8_n_0));
  LUT5 #(
    .INIT(32'hAAAAAAA9)) 
    wr_is_last_i_9
       (.I0(cfg_N[4]),
        .I1(cfg_N[3]),
        .I2(cfg_N[0]),
        .I3(cfg_N[1]),
        .I4(cfg_N[2]),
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

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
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

endmodule
`endif
