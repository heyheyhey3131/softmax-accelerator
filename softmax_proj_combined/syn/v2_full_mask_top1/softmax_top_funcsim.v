// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Mon Dec  7 11:16:48 2026
// Host        : ILFONVTE running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               D:/Agent_Projects/xyf_final_proj/softmax_proj_combined/syn/v2_full_mask_top1/softmax_top_funcsim.v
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
    vld_o,
    zero_1,
    \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ,
    \ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ,
    exp_e_q,
    clk,
    last_10,
    vld_i00_out,
    E,
    D,
    zero_1_reg_0,
    CO,
    \mv_reg[3] ,
    \ml_reg[3] ,
    rst_n,
    \rem_1_reg[10]_0 ,
    DOADO,
    dlut_vld,
    \c1_reg[0] ,
    \c1_reg[1] ,
    \c1_reg[2] ,
    \c1_reg[3] ,
    \c1_reg[4] ,
    \c1_reg[5] ,
    \c1_reg[6] ,
    \c1_reg[7] ,
    \c1_reg[8] ,
    \c1_reg[9] ,
    \c1_reg[10] ,
    \c1_reg[11] ,
    \c1_reg[12] ,
    \c1_reg[13] ,
    \c1_reg[14] ,
    \c1_reg[15] ,
    DOPADOP,
    \c1_reg[16] ,
    pwropt);
  output rst_n_0;
  output last_5_reg_r_0;
  output iexp_last;
  output vld_o;
  output zero_1;
  output \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ;
  output \ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ;
  output [16:0]exp_e_q;
  input clk;
  input last_10;
  input vld_i00_out;
  input [0:0]E;
  input [0:0]D;
  input zero_1_reg_0;
  input [0:0]CO;
  input \mv_reg[3] ;
  input \ml_reg[3] ;
  input rst_n;
  input [6:0]\rem_1_reg[10]_0 ;
  input [15:0]DOADO;
  input dlut_vld;
  input \c1_reg[0] ;
  input \c1_reg[1] ;
  input \c1_reg[2] ;
  input \c1_reg[3] ;
  input \c1_reg[4] ;
  input \c1_reg[5] ;
  input \c1_reg[6] ;
  input \c1_reg[7] ;
  input \c1_reg[8] ;
  input \c1_reg[9] ;
  input \c1_reg[10] ;
  input \c1_reg[11] ;
  input \c1_reg[12] ;
  input \c1_reg[13] ;
  input \c1_reg[14] ;
  input \c1_reg[15] ;
  input [0:0]DOPADOP;
  input \c1_reg[16] ;
  output pwropt;

  wire [0:0]CO;
  wire [0:0]D;
  wire [15:0]DOADO;
  wire [0:0]DOPADOP;
  wire [0:0]E;
  wire \c1_reg[0] ;
  wire \c1_reg[10] ;
  wire \c1_reg[11] ;
  wire \c1_reg[12] ;
  wire \c1_reg[13] ;
  wire \c1_reg[14] ;
  wire \c1_reg[15] ;
  wire \c1_reg[16] ;
  wire \c1_reg[1] ;
  wire \c1_reg[2] ;
  wire \c1_reg[3] ;
  wire \c1_reg[4] ;
  wire \c1_reg[5] ;
  wire \c1_reg[6] ;
  wire \c1_reg[7] ;
  wire \c1_reg[8] ;
  wire \c1_reg[9] ;
  wire clk;
  wire [9:9]d3;
  wire dlut_vld;
  wire \e_q[14]_i_1_n_0 ;
  wire \e_q[15]_i_1__0_n_0 ;
  wire \e_q[16]_i_1_n_0 ;
  wire \e_q[16]_i_2__0_n_0 ;
  wire [16:0]exp_e_q;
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
  wire \last_7_reg_srl7___g_exp.u_exp_g_iexp.u_iexp_last_7_reg_r_n_0 ;
  wire \last_8_reg_g_exp.u_exp_g_iexp.u_iexp_last_8_reg_r_n_0 ;
  wire last_8_reg_gate_n_0;
  wire last_8_reg_r_n_0;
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
  wire \ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ;
  wire \ml_reg[3] ;
  wire \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ;
  wire \mv_reg[3] ;
  wire ovf_8;
  wire ovf_80;
  wire ovf_82;
  wire ovf_8_i_4_n_0;
  wire ovf_8_i_5_n_0;
  wire ovf_8_i_6_n_0;
  wire ovf_8_i_7_n_0;
  wire [16:0]p_0_in;
  wire [14:0]p_1_in;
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
  wire vld_i00_out;
  wire vld_o;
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

  assign pwropt = vld_8;
  LUT1 #(
    .INIT(2'h1)) 
    busy_i_1
       (.I0(rst_n),
        .O(rst_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[0]_i_2 
       (.I0(iexp_e[0]),
        .I1(vld_o),
        .I2(DOADO[0]),
        .I3(dlut_vld),
        .I4(\c1_reg[0] ),
        .O(exp_e_q[0]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[10]_i_2 
       (.I0(iexp_e[10]),
        .I1(vld_o),
        .I2(DOADO[10]),
        .I3(dlut_vld),
        .I4(\c1_reg[10] ),
        .O(exp_e_q[10]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[11]_i_2 
       (.I0(iexp_e[11]),
        .I1(vld_o),
        .I2(DOADO[11]),
        .I3(dlut_vld),
        .I4(\c1_reg[11] ),
        .O(exp_e_q[11]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[12]_i_2 
       (.I0(iexp_e[12]),
        .I1(vld_o),
        .I2(DOADO[12]),
        .I3(dlut_vld),
        .I4(\c1_reg[12] ),
        .O(exp_e_q[12]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[13]_i_2 
       (.I0(iexp_e[13]),
        .I1(vld_o),
        .I2(DOADO[13]),
        .I3(dlut_vld),
        .I4(\c1_reg[13] ),
        .O(exp_e_q[13]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[14]_i_2 
       (.I0(iexp_e[14]),
        .I1(vld_o),
        .I2(DOADO[14]),
        .I3(dlut_vld),
        .I4(\c1_reg[14] ),
        .O(exp_e_q[14]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[15]_i_2 
       (.I0(iexp_e[15]),
        .I1(vld_o),
        .I2(DOADO[15]),
        .I3(dlut_vld),
        .I4(\c1_reg[15] ),
        .O(exp_e_q[15]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[16]_i_2 
       (.I0(iexp_e[16]),
        .I1(vld_o),
        .I2(DOPADOP),
        .I3(dlut_vld),
        .I4(\c1_reg[16] ),
        .O(exp_e_q[16]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[1]_i_2 
       (.I0(iexp_e[1]),
        .I1(vld_o),
        .I2(DOADO[1]),
        .I3(dlut_vld),
        .I4(\c1_reg[1] ),
        .O(exp_e_q[1]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[2]_i_2 
       (.I0(iexp_e[2]),
        .I1(vld_o),
        .I2(DOADO[2]),
        .I3(dlut_vld),
        .I4(\c1_reg[2] ),
        .O(exp_e_q[2]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[3]_i_2 
       (.I0(iexp_e[3]),
        .I1(vld_o),
        .I2(DOADO[3]),
        .I3(dlut_vld),
        .I4(\c1_reg[3] ),
        .O(exp_e_q[3]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[4]_i_2 
       (.I0(iexp_e[4]),
        .I1(vld_o),
        .I2(DOADO[4]),
        .I3(dlut_vld),
        .I4(\c1_reg[4] ),
        .O(exp_e_q[4]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[5]_i_2 
       (.I0(iexp_e[5]),
        .I1(vld_o),
        .I2(DOADO[5]),
        .I3(dlut_vld),
        .I4(\c1_reg[5] ),
        .O(exp_e_q[5]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[6]_i_2 
       (.I0(iexp_e[6]),
        .I1(vld_o),
        .I2(DOADO[6]),
        .I3(dlut_vld),
        .I4(\c1_reg[6] ),
        .O(exp_e_q[6]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[7]_i_2 
       (.I0(iexp_e[7]),
        .I1(vld_o),
        .I2(DOADO[7]),
        .I3(dlut_vld),
        .I4(\c1_reg[7] ),
        .O(exp_e_q[7]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[8]_i_2 
       (.I0(iexp_e[8]),
        .I1(vld_o),
        .I2(DOADO[8]),
        .I3(dlut_vld),
        .I4(\c1_reg[8] ),
        .O(exp_e_q[8]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \c1[9]_i_2 
       (.I0(iexp_e[9]),
        .I1(vld_o),
        .I2(DOADO[9]),
        .I3(dlut_vld),
        .I4(\c1_reg[9] ),
        .O(exp_e_q[9]));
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
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \hh_4[2]_i_1 
       (.I0(uh[1]),
        .I1(uh[0]),
        .O(\hh_4[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \hh_4[3]_i_1 
       (.I0(uh[0]),
        .I1(uh[1]),
        .I2(uh[2]),
        .O(\hh_4[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT4 #(
    .INIT(16'h2878)) 
    \hh_4[4]_i_1 
       (.I0(uh[0]),
        .I1(uh[3]),
        .I2(uh[2]),
        .I3(uh[1]),
        .O(\hh_4[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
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
  (* srl_name = "\g_exp.u_exp/g_iexp.u_iexp/last_7_reg_srl7___g_exp.u_exp_g_iexp.u_iexp_last_7_reg_r " *) 
  SRL16E \last_7_reg_srl7___g_exp.u_exp_g_iexp.u_iexp_last_7_reg_r 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(clk),
        .D(last_10),
        .Q(\last_7_reg_srl7___g_exp.u_exp_g_iexp.u_iexp_last_7_reg_r_n_0 ));
  FDRE \last_8_reg_g_exp.u_exp_g_iexp.u_iexp_last_8_reg_r 
       (.C(clk),
        .CE(1'b1),
        .D(\last_7_reg_srl7___g_exp.u_exp_g_iexp.u_iexp_last_7_reg_r_n_0 ),
        .Q(\last_8_reg_g_exp.u_exp_g_iexp.u_iexp_last_8_reg_r_n_0 ),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h8)) 
    last_8_reg_gate
       (.I0(\last_8_reg_g_exp.u_exp_g_iexp.u_iexp_last_8_reg_r_n_0 ),
        .I1(last_8_reg_r_n_0),
        .O(last_8_reg_gate_n_0));
  FDRE last_8_reg_r
       (.C(clk),
        .CE(1'b1),
        .D(last_7_reg_r_n_0),
        .Q(last_8_reg_r_n_0),
        .R(rst_n_0));
  FDRE last_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(last_8_reg_gate_n_0),
        .Q(iexp_last),
        .R(rst_n_0));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \ll_4[2]_i_1 
       (.I0(\u_3_reg_n_0_[1] ),
        .I1(\u_3_reg_n_0_[0] ),
        .O(ll_40[2]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'h48)) 
    \ll_4[3]_i_1 
       (.I0(\u_3_reg_n_0_[2] ),
        .I1(\u_3_reg_n_0_[0] ),
        .I2(\u_3_reg_n_0_[1] ),
        .O(ll_40[3]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'h468A)) 
    \ll_4[4]_i_1 
       (.I0(\u_3_reg_n_0_[2] ),
        .I1(\u_3_reg_n_0_[0] ),
        .I2(\u_3_reg_n_0_[1] ),
        .I3(\u_3_reg_n_0_[3] ),
        .O(ll_40[4]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h47784888)) 
    \ll_4[5]_i_1 
       (.I0(\u_3_reg_n_0_[4] ),
        .I1(\u_3_reg_n_0_[0] ),
        .I2(\u_3_reg_n_0_[2] ),
        .I3(\u_3_reg_n_0_[3] ),
        .I4(\u_3_reg_n_0_[1] ),
        .O(ll_40[5]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'hA7F0B030)) 
    \ll_4[6]_i_1 
       (.I0(\u_3_reg_n_0_[0] ),
        .I1(\u_3_reg_n_0_[2] ),
        .I2(\u_3_reg_n_0_[3] ),
        .I3(\u_3_reg_n_0_[4] ),
        .I4(\u_3_reg_n_0_[1] ),
        .O(ll_40[6]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hEE440888)) 
    \ll_4[7]_i_1 
       (.I0(\u_3_reg_n_0_[4] ),
        .I1(\u_3_reg_n_0_[2] ),
        .I2(\u_3_reg_n_0_[0] ),
        .I3(\u_3_reg_n_0_[1] ),
        .I4(\u_3_reg_n_0_[3] ),
        .O(ll_40[7]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h88882AAA)) 
    \ll_4[8]_i_1 
       (.I0(\u_3_reg_n_0_[4] ),
        .I1(\u_3_reg_n_0_[2] ),
        .I2(\u_3_reg_n_0_[0] ),
        .I3(\u_3_reg_n_0_[1] ),
        .I4(\u_3_reg_n_0_[3] ),
        .O(ll_40[8]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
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
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    ml_reg_gate
       (.I0(\ml_reg[3] ),
        .I1(last_3_reg_r_n_0),
        .O(\ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    mv_reg_gate
       (.I0(\mv_reg[3] ),
        .I1(last_3_reg_r_n_0),
        .O(\mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ));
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
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h01FE)) 
    \rem_2[3]_i_1 
       (.I0(\rem_2[7]_i_2_n_0 ),
        .I1(\rem_2[6]_i_2_n_0 ),
        .I2(\rem_2[6]_i_4_n_0 ),
        .I3(\rem_1_reg_n_0_[3] ),
        .O(\rem_2[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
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
        .D(vld_i00_out),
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
        .Q(vld_o),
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
  (* \PinAttr:I2:HOLD_DETOUR  = "190" *) 
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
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
  (* \PinAttr:I0:HOLD_DETOUR  = "190" *) 
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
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
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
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
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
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
  (* \PinAttr:I2:HOLD_DETOUR  = "188" *) 
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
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
  (* \PinAttr:I0:HOLD_DETOUR  = "188" *) 
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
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

module softmax_exp_lut
   (dlut_vld,
    dlut_last,
    DOADO,
    DOPADOP,
    zero1,
    D,
    \max_q_reg[6] ,
    p_2_out,
    mv0,
    acc0,
    last_o_reg_0,
    clk,
    d1,
    Q,
    S,
    \n_reg[12] ,
    zero1_reg_0,
    v1_reg_0,
    v1,
    l1,
    iexp_last,
    pla_last,
    \acc_reg[0] ,
    out_last_o,
    \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ,
    vld_o,
    pla_vld,
    out_vld_o,
    \acc_reg[0]_0 ,
    pwropt,
    pwropt_1);
  output dlut_vld;
  output dlut_last;
  output [15:0]DOADO;
  output [0:0]DOPADOP;
  output zero1;
  output [7:0]D;
  output \max_q_reg[6] ;
  output [0:0]p_2_out;
  output mv0;
  output acc0;
  input last_o_reg_0;
  input clk;
  input d1;
  input [6:0]Q;
  input [3:0]S;
  input [3:0]\n_reg[12] ;
  input zero1_reg_0;
  input [1:0]v1_reg_0;
  input v1;
  input l1;
  input iexp_last;
  input pla_last;
  input \acc_reg[0] ;
  input out_last_o;
  input [0:0]\mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ;
  input vld_o;
  input pla_vld;
  input out_vld_o;
  input [0:0]\acc_reg[0]_0 ;
  input pwropt;
  input pwropt_1;

  wire [7:0]D;
  wire [15:0]DOADO;
  wire [0:0]DOPADOP;
  wire [6:0]Q;
  wire [3:0]S;
  wire acc0;
  wire \acc_reg[0] ;
  wire [0:0]\acc_reg[0]_0 ;
  wire clk;
  wire d1;
  wire d1_reg_REGCEAREGCE_cooolgate_en_sig_1;
  wire d9_carry_n_0;
  wire dlut_last;
  wire dlut_vld;
  wire iexp_last;
  wire l1;
  wire l1_0;
  wire l1_i_1_n_0;
  wire last_o_reg_0;
  wire \max_q_reg[6] ;
  wire mv0;
  wire [0:0]\mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ;
  wire [3:0]\n_reg[12] ;
  wire out_last_o;
  wire out_vld_o;
  wire [0:0]p_2_out;
  wire pla_last;
  wire pla_vld;
  wire pwropt;
  wire pwropt_1;
  wire v1;
  wire v1_0;
  wire [1:0]v1_reg_0;
  wire vld_i0;
  wire vld_o;
  wire zero1;
  wire zero1_reg_0;
  wire [15:0]NLW_d1_reg_DOBDO_UNCONNECTED;
  wire [1:1]NLW_d1_reg_DOPADOP_UNCONNECTED;
  wire [1:0]NLW_d1_reg_DOPBDOP_UNCONNECTED;
  wire [2:0]NLW_d9_carry_CO_UNCONNECTED;
  wire [3:0]NLW_d9_carry__0_CO_UNCONNECTED;

  LUT6 #(
    .INIT(64'hAAAAAAA80000AAA8)) 
    \acc[0]_i_1 
       (.I0(\acc_reg[0]_0 ),
        .I1(dlut_vld),
        .I2(vld_o),
        .I3(pla_vld),
        .I4(\acc_reg[0] ),
        .I5(out_vld_o),
        .O(acc0));
  (* IS_CLOCK_GATED *) 
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p1_d16" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* POWER_OPTED_CE = "REGCEAREGCE=AUG" *) 
  (* RTL_RAM_BITS = "2176" *) 
  (* RTL_RAM_NAME = "g_dlut.u_dlut/d1" *) 
  (* bram_addr_begin = "0" *) 
  (* bram_addr_end = "1023" *) 
  (* bram_slice_begin = "0" *) 
  (* bram_slice_end = "16" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "16" *) 
  RAMB18E1 #(
    .DOA_REG(1),
    .DOB_REG(0),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000001),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h27422C7C3269391F40BA4958531C5E2D6AB778ED89079B46AFF2C75FE1EB0000),
    .INIT_01(256'h0550060506D207BB08C309ED0B3F0CBF0E71105E128B150417D01AFB1E9322A5),
    .INIT_02(256'h00B800D100EC010C012F0158018601BA01F40237028202D8033903A7042304B0),
    .INIT_03(256'h0019001C002000240029002F0035003C0044004D005700630070007F008F00A2),
    .INIT_04(256'h000300040004000500060006000700080009000A000C000D000F001100130016),
    .INIT_05(256'h0000000100010001000100010001000100010001000200020002000200030003),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(18'h00000),
    .INIT_B(18'h00000),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("PERFORMANCE"),
    .READ_WIDTH_A(18),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("REGCE"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(18'h00000),
    .SRVAL_B(18'h00000),
    .WRITE_MODE_A("WRITE_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(18),
    .WRITE_WIDTH_B(0)) 
    d1_reg
       (.ADDRARDADDR({1'b0,1'b0,1'b0,D[6:0],1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CLKARDCLK(clk),
        .CLKBWRCLK(1'b0),
        .DIADI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP({1'b0,1'b1}),
        .DIPBDIP({1'b1,1'b1}),
        .DOADO(DOADO),
        .DOBDO(NLW_d1_reg_DOBDO_UNCONNECTED[15:0]),
        .DOPADOP({NLW_d1_reg_DOPADOP_UNCONNECTED[1],DOPADOP}),
        .DOPBDOP(NLW_d1_reg_DOPBDOP_UNCONNECTED[1:0]),
        .ENARDEN(d1),
        .ENBWREN(1'b0),
        .REGCEAREGCE(d1_reg_REGCEAREGCE_cooolgate_en_sig_1),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(zero1),
        .RSTREGB(1'b0),
        .WEA({1'b0,1'b0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0}));
  (* OPT_MODIFIED = "POST_PROCESS_NETLIST" *) 
  LUT6 #(
    .INIT(64'hDFFFFFFF00000000)) 
    d1_reg_REGCEAREGCE_cooolgate_en_gate_1_LOPT_REMAP
       (.I0(v1),
        .I1(v1_reg_0[0]),
        .I2(v1_reg_0[1]),
        .I3(pwropt_1),
        .I4(pwropt),
        .I5(v1_0),
        .O(d1_reg_REGCEAREGCE_cooolgate_en_sig_1));
  LUT6 #(
    .INIT(64'hEAAAAAAAAAAAAAAA)) 
    d1_reg_i_3
       (.I0(D[5]),
        .I1(D[3]),
        .I2(D[2]),
        .I3(D[0]),
        .I4(D[4]),
        .I5(D[1]),
        .O(\max_q_reg[6] ));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 d9_carry
       (.CI(1'b0),
        .CO({d9_carry_n_0,NLW_d9_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b1),
        .DI(Q[3:0]),
        .O(D[3:0]),
        .S(S));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 d9_carry__0
       (.CI(d9_carry_n_0),
        .CO(NLW_d9_carry__0_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,Q[6:4]}),
        .O(D[7:4]),
        .S(\n_reg[12] ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h2000)) 
    l1_i_1
       (.I0(v1_reg_0[1]),
        .I1(v1_reg_0[0]),
        .I2(v1),
        .I3(l1),
        .O(l1_i_1_n_0));
  FDRE l1_reg
       (.C(clk),
        .CE(1'b1),
        .D(l1_i_1_n_0),
        .Q(l1_0),
        .R(last_o_reg_0));
  FDRE last_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(l1_0),
        .Q(dlut_last),
        .R(last_o_reg_0));
  LUT6 #(
    .INIT(64'hAAAAAAA80000AAA8)) 
    \ml_reg[1]_srl2___g_exp.u_exp_g_iexp.u_iexp_last_2_reg_r_i_1 
       (.I0(mv0),
        .I1(dlut_last),
        .I2(iexp_last),
        .I3(pla_last),
        .I4(\acc_reg[0] ),
        .I5(out_last_o),
        .O(p_2_out));
  LUT6 #(
    .INIT(64'hAAAAAAA80000AAA8)) 
    \mv_reg[1]_srl2___g_exp.u_exp_g_iexp.u_iexp_last_2_reg_r_i_1 
       (.I0(\mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ),
        .I1(dlut_vld),
        .I2(vld_o),
        .I3(pla_vld),
        .I4(\acc_reg[0] ),
        .I5(out_vld_o),
        .O(mv0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h20)) 
    v1_i_1
       (.I0(v1),
        .I1(v1_reg_0[0]),
        .I2(v1_reg_0[1]),
        .O(vld_i0));
  FDRE v1_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_i0),
        .Q(v1_0),
        .R(last_o_reg_0));
  FDRE vld_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(v1_0),
        .Q(dlut_vld),
        .R(last_o_reg_0));
  FDRE zero1_reg
       (.C(clk),
        .CE(1'b1),
        .D(zero1_reg_0),
        .Q(zero1),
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
    E,
    last_o_reg_0,
    vld_i03_out,
    clk,
    zero_a_reg_0,
    last_a0,
    last_o_reg_1,
    acc0,
    \FSM_onehot_state_reg[0] ,
    \FSM_onehot_state_reg[0]_0 ,
    t1_start,
    \FSM_onehot_state_reg[0]_1 ,
    out_last_o,
    \FSM_onehot_state_reg[0]_2 ,
    iexp_last,
    dlut_last,
    \w_b_reg[15]_0 ,
    \t_a_reg[8]_0 ,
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
  output [0:0]E;
  input last_o_reg_0;
  input vld_i03_out;
  input clk;
  input zero_a_reg_0;
  input last_a0;
  input last_o_reg_1;
  input acc0;
  input \FSM_onehot_state_reg[0] ;
  input [0:0]\FSM_onehot_state_reg[0]_0 ;
  input t1_start;
  input \FSM_onehot_state_reg[0]_1 ;
  input out_last_o;
  input [1:0]\FSM_onehot_state_reg[0]_2 ;
  input iexp_last;
  input dlut_last;
  input [1:0]\w_b_reg[15]_0 ;
  input [0:0]\t_a_reg[8]_0 ;
  input [3:0]D;
  input [6:0]\idx_a_reg[6]_0 ;

  wire [23:8]C;
  wire [3:0]D;
  wire [0:0]E;
  wire \FSM_onehot_state[6]_i_2_n_0 ;
  wire \FSM_onehot_state_reg[0] ;
  wire [0:0]\FSM_onehot_state_reg[0]_0 ;
  wire \FSM_onehot_state_reg[0]_1 ;
  wire [1:0]\FSM_onehot_state_reg[0]_2 ;
  wire acc0;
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
  wire dlut_last;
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
  wire iexp_last;
  wire last_a0;
  wire \last_d_reg_srl4___g_exp.u_exp_g_iexp.u_iexp_last_4_reg_r_n_0 ;
  wire \last_e_reg_g_exp.u_exp_g_iexp.u_iexp_last_5_reg_r_n_0 ;
  wire last_e_reg_gate_n_0;
  wire last_o_reg_0;
  wire last_o_reg_1;
  wire m_d0;
  wire out_last_o;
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
  wire t1_start;
  wire [8:5]t_a;
  wire [0:0]\t_a_reg[8]_0 ;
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
    .INIT(64'hFFFFFFFFFFFFFFF4)) 
    \FSM_onehot_state[6]_i_1 
       (.I0(\FSM_onehot_state[6]_i_2_n_0 ),
        .I1(acc0),
        .I2(\FSM_onehot_state_reg[0] ),
        .I3(\FSM_onehot_state_reg[0]_0 ),
        .I4(t1_start),
        .I5(\FSM_onehot_state_reg[0]_1 ),
        .O(E));
  LUT6 #(
    .INIT(64'h404040404040407F)) 
    \FSM_onehot_state[6]_i_2 
       (.I0(out_last_o),
        .I1(\FSM_onehot_state_reg[0]_2 [1]),
        .I2(\FSM_onehot_state_reg[0]_2 [0]),
        .I3(pla_last),
        .I4(iexp_last),
        .I5(dlut_last),
        .O(\FSM_onehot_state[6]_i_2_n_0 ));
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
        .CE(\t_a_reg[8]_0 ),
        .D(\idx_a_reg[6]_0 [0]),
        .Q(idx_a[0]),
        .R(1'b0));
  FDRE \idx_a_reg[1] 
       (.C(clk),
        .CE(\t_a_reg[8]_0 ),
        .D(\idx_a_reg[6]_0 [1]),
        .Q(idx_a[1]),
        .R(1'b0));
  FDRE \idx_a_reg[2] 
       (.C(clk),
        .CE(\t_a_reg[8]_0 ),
        .D(\idx_a_reg[6]_0 [2]),
        .Q(idx_a[2]),
        .R(1'b0));
  FDRE \idx_a_reg[3] 
       (.C(clk),
        .CE(\t_a_reg[8]_0 ),
        .D(\idx_a_reg[6]_0 [3]),
        .Q(idx_a[3]),
        .R(1'b0));
  FDRE \idx_a_reg[4] 
       (.C(clk),
        .CE(\t_a_reg[8]_0 ),
        .D(\idx_a_reg[6]_0 [4]),
        .Q(idx_a[4]),
        .R(1'b0));
  FDRE \idx_a_reg[5] 
       (.C(clk),
        .CE(\t_a_reg[8]_0 ),
        .D(\idx_a_reg[6]_0 [5]),
        .Q(idx_a[5]),
        .R(1'b0));
  FDRE \idx_a_reg[6] 
       (.C(clk),
        .CE(\t_a_reg[8]_0 ),
        .D(\idx_a_reg[6]_0 [6]),
        .Q(idx_a[6]),
        .R(1'b0));
  (* srl_name = "\g_exp.u_exp/g_pla.u_pla/last_d_reg_srl4___g_exp.u_exp_g_iexp.u_iexp_last_4_reg_r " *) 
  SRL16E \last_d_reg_srl4___g_exp.u_exp_g_iexp.u_iexp_last_4_reg_r 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(clk),
        .D(last_a0),
        .Q(\last_d_reg_srl4___g_exp.u_exp_g_iexp.u_iexp_last_4_reg_r_n_0 ));
  FDRE \last_e_reg_g_exp.u_exp_g_iexp.u_iexp_last_5_reg_r 
       (.C(clk),
        .CE(1'b1),
        .D(\last_d_reg_srl4___g_exp.u_exp_g_iexp.u_iexp_last_4_reg_r_n_0 ),
        .Q(\last_e_reg_g_exp.u_exp_g_iexp.u_iexp_last_5_reg_r_n_0 ),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h8)) 
    last_e_reg_gate
       (.I0(\last_e_reg_g_exp.u_exp_g_iexp.u_iexp_last_5_reg_r_n_0 ),
        .I1(last_o_reg_1),
        .O(last_e_reg_gate_n_0));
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
        .CE(\t_a_reg[8]_0 ),
        .D(D[0]),
        .Q(t_a[5]),
        .R(1'b0));
  FDRE \t_a_reg[6] 
       (.C(clk),
        .CE(\t_a_reg[8]_0 ),
        .D(D[1]),
        .Q(t_a[6]),
        .R(1'b0));
  FDRE \t_a_reg[7] 
       (.C(clk),
        .CE(\t_a_reg[8]_0 ),
        .D(D[2]),
        .Q(t_a[7]),
        .R(1'b0));
  FDRE \t_a_reg[8] 
       (.C(clk),
        .CE(\t_a_reg[8]_0 ),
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
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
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
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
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
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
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
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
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
   (p_0_in__0,
    zero1,
    D,
    CO,
    O,
    \max_q_reg[6] ,
    E,
    acc0,
    p_2_out,
    mv0,
    \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ,
    \ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ,
    exp_e_q,
    clk,
    d1,
    Q,
    S,
    \n_reg[12] ,
    zero_reg,
    \u_reg[8] ,
    \u_reg[11] ,
    zero1_reg,
    vld_o_reg,
    v1,
    l1,
    \FSM_onehot_state_reg[0] ,
    \FSM_onehot_state_reg[0]_0 ,
    t1_start,
    \FSM_onehot_state_reg[0]_1 ,
    \acc_reg[0] ,
    out_last_o,
    out_vld_o,
    \acc_reg[0]_0 ,
    zero_reg_0,
    any_valid,
    \mv_reg[3] ,
    \ml_reg[3] ,
    \u_reg[12] ,
    \t_a_reg[5] ,
    rst_n);
  output p_0_in__0;
  output zero1;
  output [1:0]D;
  output [0:0]CO;
  output [0:0]O;
  output \max_q_reg[6] ;
  output [0:0]E;
  output acc0;
  output [0:0]p_2_out;
  output mv0;
  output \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ;
  output \ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ;
  output [16:0]exp_e_q;
  input clk;
  input d1;
  input [7:0]Q;
  input [3:0]S;
  input [3:0]\n_reg[12] ;
  input [7:0]zero_reg;
  input [3:0]\u_reg[8] ;
  input [3:0]\u_reg[11] ;
  input zero1_reg;
  input [1:0]vld_o_reg;
  input v1;
  input l1;
  input \FSM_onehot_state_reg[0] ;
  input [1:0]\FSM_onehot_state_reg[0]_0 ;
  input t1_start;
  input \FSM_onehot_state_reg[0]_1 ;
  input \acc_reg[0] ;
  input out_last_o;
  input out_vld_o;
  input [0:0]\acc_reg[0]_0 ;
  input [0:0]zero_reg_0;
  input any_valid;
  input \mv_reg[3] ;
  input \ml_reg[3] ;
  input [0:0]\u_reg[12] ;
  input [1:0]\t_a_reg[5] ;
  input rst_n;

  wire [0:0]CO;
  wire [1:0]D;
  wire [0:0]E;
  wire \FSM_onehot_state_reg[0] ;
  wire [1:0]\FSM_onehot_state_reg[0]_0 ;
  wire \FSM_onehot_state_reg[0]_1 ;
  wire [0:0]O;
  wire [7:0]Q;
  wire [3:0]S;
  wire acc0;
  wire \acc_reg[0] ;
  wire [0:0]\acc_reg[0]_0 ;
  wire any_valid;
  wire clk;
  wire d1;
  wire [5:0]d9;
  wire dlut_last;
  wire dlut_vld;
  wire [16:0]exp_e_q;
  wire \g_dlut.u_dlut_n_10 ;
  wire \g_dlut.u_dlut_n_11 ;
  wire \g_dlut.u_dlut_n_12 ;
  wire \g_dlut.u_dlut_n_13 ;
  wire \g_dlut.u_dlut_n_14 ;
  wire \g_dlut.u_dlut_n_15 ;
  wire \g_dlut.u_dlut_n_16 ;
  wire \g_dlut.u_dlut_n_17 ;
  wire \g_dlut.u_dlut_n_18 ;
  wire \g_dlut.u_dlut_n_2 ;
  wire \g_dlut.u_dlut_n_3 ;
  wire \g_dlut.u_dlut_n_4 ;
  wire \g_dlut.u_dlut_n_5 ;
  wire \g_dlut.u_dlut_n_6 ;
  wire \g_dlut.u_dlut_n_7 ;
  wire \g_dlut.u_dlut_n_8 ;
  wire \g_dlut.u_dlut_n_9 ;
  wire \g_iexp.u_iexp_n_1 ;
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
  wire \g_sub.u_sub_n_14 ;
  wire \g_sub.u_sub_n_2 ;
  wire \g_sub.u_sub_n_21 ;
  wire \g_sub.u_sub_n_22 ;
  wire \g_sub.u_sub_n_23 ;
  wire \g_sub.u_sub_n_24 ;
  wire \g_sub.u_sub_n_25 ;
  wire \g_sub.u_sub_n_26 ;
  wire \g_sub.u_sub_n_27 ;
  wire \g_sub.u_sub_n_29 ;
  wire ge1b;
  wire idx_a0;
  wire [6:0]idx_c;
  wire iexp_last;
  wire iexp_vld;
  wire l1;
  wire last_10;
  wire last_a0;
  wire \max_q_reg[6] ;
  wire \ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ;
  wire \ml_reg[3] ;
  wire mv0;
  wire \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ;
  wire \mv_reg[3] ;
  wire [3:0]\n_reg[12] ;
  wire out_last_o;
  wire out_vld_o;
  wire p_0_in__0;
  wire [0:0]p_2_out;
  wire pla_last;
  wire pla_vld;
  wire pwropt;
  wire rem_10;
  wire rst_n;
  wire t1_start;
  wire [1:0]\t_a_reg[5] ;
  wire [8:5]t_c;
  wire [3:0]\u_reg[11] ;
  wire [0:0]\u_reg[12] ;
  wire [3:0]\u_reg[8] ;
  wire v1;
  wire vld_i00_out;
  wire vld_i03_out;
  wire [1:0]vld_o_reg;
  wire zero1;
  wire zero1_reg;
  wire zero_1;
  wire zero_a;
  wire [7:0]zero_reg;
  wire [0:0]zero_reg_0;

  softmax_exp_lut \g_dlut.u_dlut 
       (.D({D,d9}),
        .DOADO({\g_dlut.u_dlut_n_2 ,\g_dlut.u_dlut_n_3 ,\g_dlut.u_dlut_n_4 ,\g_dlut.u_dlut_n_5 ,\g_dlut.u_dlut_n_6 ,\g_dlut.u_dlut_n_7 ,\g_dlut.u_dlut_n_8 ,\g_dlut.u_dlut_n_9 ,\g_dlut.u_dlut_n_10 ,\g_dlut.u_dlut_n_11 ,\g_dlut.u_dlut_n_12 ,\g_dlut.u_dlut_n_13 ,\g_dlut.u_dlut_n_14 ,\g_dlut.u_dlut_n_15 ,\g_dlut.u_dlut_n_16 ,\g_dlut.u_dlut_n_17 }),
        .DOPADOP(\g_dlut.u_dlut_n_18 ),
        .Q(Q[6:0]),
        .S(S),
        .acc0(acc0),
        .\acc_reg[0] (\acc_reg[0] ),
        .\acc_reg[0]_0 (\acc_reg[0]_0 ),
        .clk(clk),
        .d1(d1),
        .dlut_last(dlut_last),
        .dlut_vld(dlut_vld),
        .iexp_last(iexp_last),
        .l1(l1),
        .last_o_reg_0(p_0_in__0),
        .\max_q_reg[6] (\max_q_reg[6] ),
        .mv0(mv0),
        .\mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r (\FSM_onehot_state_reg[0]_0 [0]),
        .\n_reg[12] (\n_reg[12] ),
        .out_last_o(out_last_o),
        .out_vld_o(out_vld_o),
        .p_2_out(p_2_out),
        .pla_last(pla_last),
        .pla_vld(pla_vld),
        .pwropt(pwropt),
        .pwropt_1(rst_n),
        .v1(v1),
        .v1_reg_0(vld_o_reg),
        .vld_o(iexp_vld),
        .zero1(zero1),
        .zero1_reg_0(zero1_reg));
  softmax_exp_iexp \g_iexp.u_iexp 
       (.CO(\g_sub.u_sub_n_29 ),
        .D(ge1b),
        .DOADO({\g_dlut.u_dlut_n_2 ,\g_dlut.u_dlut_n_3 ,\g_dlut.u_dlut_n_4 ,\g_dlut.u_dlut_n_5 ,\g_dlut.u_dlut_n_6 ,\g_dlut.u_dlut_n_7 ,\g_dlut.u_dlut_n_8 ,\g_dlut.u_dlut_n_9 ,\g_dlut.u_dlut_n_10 ,\g_dlut.u_dlut_n_11 ,\g_dlut.u_dlut_n_12 ,\g_dlut.u_dlut_n_13 ,\g_dlut.u_dlut_n_14 ,\g_dlut.u_dlut_n_15 ,\g_dlut.u_dlut_n_16 ,\g_dlut.u_dlut_n_17 }),
        .DOPADOP(\g_dlut.u_dlut_n_18 ),
        .E(rem_10),
        .\c1_reg[0] (\g_pla.u_pla_n_16 ),
        .\c1_reg[10] (\g_pla.u_pla_n_6 ),
        .\c1_reg[11] (\g_pla.u_pla_n_5 ),
        .\c1_reg[12] (\g_pla.u_pla_n_4 ),
        .\c1_reg[13] (\g_pla.u_pla_n_3 ),
        .\c1_reg[14] (\g_pla.u_pla_n_2 ),
        .\c1_reg[15] (\g_pla.u_pla_n_1 ),
        .\c1_reg[16] (\g_pla.u_pla_n_18 ),
        .\c1_reg[1] (\g_pla.u_pla_n_15 ),
        .\c1_reg[2] (\g_pla.u_pla_n_14 ),
        .\c1_reg[3] (\g_pla.u_pla_n_13 ),
        .\c1_reg[4] (\g_pla.u_pla_n_12 ),
        .\c1_reg[5] (\g_pla.u_pla_n_11 ),
        .\c1_reg[6] (\g_pla.u_pla_n_10 ),
        .\c1_reg[7] (\g_pla.u_pla_n_9 ),
        .\c1_reg[8] (\g_pla.u_pla_n_8 ),
        .\c1_reg[9] (\g_pla.u_pla_n_7 ),
        .clk(clk),
        .dlut_vld(dlut_vld),
        .exp_e_q(exp_e_q),
        .iexp_last(iexp_last),
        .last_10(last_10),
        .last_5_reg_r_0(\g_iexp.u_iexp_n_1 ),
        .\ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r (\ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ),
        .\ml_reg[3] (\ml_reg[3] ),
        .\mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r (\mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ),
        .\mv_reg[3] (\mv_reg[3] ),
        .pwropt(pwropt),
        .\rem_1_reg[10]_0 ({\g_sub.u_sub_n_21 ,\g_sub.u_sub_n_22 ,\g_sub.u_sub_n_23 ,\g_sub.u_sub_n_24 ,\g_sub.u_sub_n_25 ,\g_sub.u_sub_n_26 ,\g_sub.u_sub_n_27 }),
        .rst_n(rst_n),
        .rst_n_0(p_0_in__0),
        .vld_i00_out(vld_i00_out),
        .vld_o(iexp_vld),
        .zero_1(zero_1),
        .zero_1_reg_0(\g_sub.u_sub_n_14 ));
  softmax_exp_pla \g_pla.u_pla 
       (.D(t_c),
        .E(E),
        .\FSM_onehot_state_reg[0] (\FSM_onehot_state_reg[0] ),
        .\FSM_onehot_state_reg[0]_0 (\FSM_onehot_state_reg[0]_0 [1]),
        .\FSM_onehot_state_reg[0]_1 (\FSM_onehot_state_reg[0]_1 ),
        .\FSM_onehot_state_reg[0]_2 (vld_o_reg),
        .acc0(acc0),
        .clk(clk),
        .dlut_last(dlut_last),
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
        .iexp_last(iexp_last),
        .last_a0(last_a0),
        .last_o_reg_0(p_0_in__0),
        .last_o_reg_1(\g_iexp.u_iexp_n_1 ),
        .out_last_o(out_last_o),
        .pla_last(pla_last),
        .pla_vld(pla_vld),
        .t1_start(t1_start),
        .\t_a_reg[8]_0 (idx_a0),
        .vld_i03_out(vld_i03_out),
        .\w_b_reg[15]_0 (\t_a_reg[5] ),
        .zero_a(zero_a),
        .zero_a_reg_0(\g_sub.u_sub_n_2 ));
  softmax_sub_clamp \g_sub.u_sub 
       (.CO(CO),
        .D(t_c),
        .E(rem_10),
        .O(O),
        .Q(Q[7]),
        .any_valid(any_valid),
        .clk(clk),
        .\h_q_reg[1] (idx_c),
        .l1(l1),
        .last_10(last_10),
        .last_a0(last_a0),
        .last_o_reg_0(p_0_in__0),
        .\mode_full_q_reg[0] (idx_a0),
        .\n_reg[10]_0 ({\g_sub.u_sub_n_21 ,\g_sub.u_sub_n_22 ,\g_sub.u_sub_n_23 ,\g_sub.u_sub_n_24 ,\g_sub.u_sub_n_25 ,\g_sub.u_sub_n_26 ,\g_sub.u_sub_n_27 }),
        .\n_reg[12]_0 (ge1b),
        .\n_reg[12]_1 (\g_sub.u_sub_n_29 ),
        .\n_reg[12]_2 ({D,d9}),
        .\t_a_reg[5] (\t_a_reg[5] ),
        .\u_reg[11]_0 (\u_reg[11] ),
        .\u_reg[12]_0 (\u_reg[12] ),
        .\u_reg[8]_0 (\u_reg[8] ),
        .v1(v1),
        .vld_i00_out(vld_i00_out),
        .vld_i03_out(vld_i03_out),
        .vld_o_reg_0(vld_o_reg),
        .zero_1(zero_1),
        .zero_a(zero_a),
        .zero_reg_0(\g_sub.u_sub_n_2 ),
        .zero_reg_1(\g_sub.u_sub_n_14 ),
        .zero_reg_2(zero_reg),
        .zero_reg_3(zero_reg_0));
endmodule

module softmax_in_buf
   (\max_q_reg[7] ,
    \max_q_reg[7]_0 ,
    any_valid_reg,
    rdata,
    issue,
    \rdata_reg[7]_0 ,
    \rdata_reg[3]_0 ,
    O,
    CO,
    any_valid,
    v1,
    Q,
    out_m0,
    \rdata_reg[8]_0 ,
    mem_reg_192_255_3_5_0,
    \rdata_reg[8]_1 ,
    \u_reg[11] ,
    clk,
    s_axis_tdata,
    \rdata_reg[0]_0 ,
    mem_reg_192_255_3_5_1,
    s_axis_tuser,
    s_axis_tvalid);
  output [0:0]\max_q_reg[7] ;
  output [0:0]\max_q_reg[7]_0 ;
  output any_valid_reg;
  output [8:0]rdata;
  output issue;
  output [3:0]\rdata_reg[7]_0 ;
  output [3:0]\rdata_reg[3]_0 ;
  input [0:0]O;
  input [0:0]CO;
  input any_valid;
  input v1;
  input [1:0]Q;
  input out_m0;
  input \rdata_reg[8]_0 ;
  input [2:0]mem_reg_192_255_3_5_0;
  input [0:0]\rdata_reg[8]_1 ;
  input [7:0]\u_reg[11] ;
  input clk;
  input [7:0]s_axis_tdata;
  input [7:0]\rdata_reg[0]_0 ;
  input [7:0]mem_reg_192_255_3_5_1;
  input s_axis_tuser;
  input s_axis_tvalid;

  wire [0:0]CO;
  wire [0:0]O;
  wire [1:0]Q;
  wire any_valid;
  wire any_valid_reg;
  wire clk;
  wire issue;
  wire [0:0]\max_q_reg[7] ;
  wire [0:0]\max_q_reg[7]_0 ;
  wire mem_reg_0_63_0_2_i_1_n_0;
  wire mem_reg_0_63_0_2_n_0;
  wire mem_reg_0_63_0_2_n_1;
  wire mem_reg_0_63_0_2_n_2;
  wire mem_reg_0_63_3_5_n_0;
  wire mem_reg_0_63_3_5_n_1;
  wire mem_reg_0_63_3_5_n_2;
  wire mem_reg_0_63_6_8_n_0;
  wire mem_reg_0_63_6_8_n_1;
  wire mem_reg_0_63_6_8_n_2;
  wire mem_reg_128_191_0_2_i_1_n_0;
  wire mem_reg_128_191_0_2_n_0;
  wire mem_reg_128_191_0_2_n_1;
  wire mem_reg_128_191_0_2_n_2;
  wire mem_reg_128_191_3_5_n_0;
  wire mem_reg_128_191_3_5_n_1;
  wire mem_reg_128_191_3_5_n_2;
  wire mem_reg_128_191_6_8_n_0;
  wire mem_reg_128_191_6_8_n_1;
  wire mem_reg_128_191_6_8_n_2;
  wire mem_reg_192_255_0_2_i_1_n_0;
  wire mem_reg_192_255_0_2_n_0;
  wire mem_reg_192_255_0_2_n_1;
  wire mem_reg_192_255_0_2_n_2;
  wire [2:0]mem_reg_192_255_3_5_0;
  wire [7:0]mem_reg_192_255_3_5_1;
  wire mem_reg_192_255_3_5_n_0;
  wire mem_reg_192_255_3_5_n_1;
  wire mem_reg_192_255_3_5_n_2;
  wire mem_reg_192_255_6_8_n_0;
  wire mem_reg_192_255_6_8_n_1;
  wire mem_reg_192_255_6_8_n_2;
  wire mem_reg_64_127_0_2_i_1_n_0;
  wire mem_reg_64_127_0_2_n_0;
  wire mem_reg_64_127_0_2_n_1;
  wire mem_reg_64_127_0_2_n_2;
  wire mem_reg_64_127_3_5_n_0;
  wire mem_reg_64_127_3_5_n_1;
  wire mem_reg_64_127_3_5_n_2;
  wire mem_reg_64_127_6_8_n_0;
  wire mem_reg_64_127_6_8_n_1;
  wire mem_reg_64_127_6_8_n_2;
  wire out_m0;
  wire [8:0]rdata;
  wire [8:0]rdata0;
  wire [7:0]\rdata_reg[0]_0 ;
  wire [3:0]\rdata_reg[3]_0 ;
  wire [3:0]\rdata_reg[7]_0 ;
  wire \rdata_reg[8]_0 ;
  wire [0:0]\rdata_reg[8]_1 ;
  wire [7:0]s_axis_tdata;
  wire s_axis_tuser;
  wire s_axis_tvalid;
  wire [7:0]\u_reg[11] ;
  wire v1;
  wire NLW_mem_reg_0_63_0_2_DOD_UNCONNECTED;
  wire NLW_mem_reg_0_63_3_5_DOD_UNCONNECTED;
  wire NLW_mem_reg_0_63_6_8_DOD_UNCONNECTED;
  wire NLW_mem_reg_128_191_0_2_DOD_UNCONNECTED;
  wire NLW_mem_reg_128_191_3_5_DOD_UNCONNECTED;
  wire NLW_mem_reg_128_191_6_8_DOD_UNCONNECTED;
  wire NLW_mem_reg_192_255_0_2_DOD_UNCONNECTED;
  wire NLW_mem_reg_192_255_3_5_DOD_UNCONNECTED;
  wire NLW_mem_reg_192_255_6_8_DOD_UNCONNECTED;
  wire NLW_mem_reg_64_127_0_2_DOD_UNCONNECTED;
  wire NLW_mem_reg_64_127_3_5_DOD_UNCONNECTED;
  wire NLW_mem_reg_64_127_6_8_DOD_UNCONNECTED;
  wire [3:1]NLW_zero_reg_i_2_CO_UNCONNECTED;
  wire [3:0]NLW_zero_reg_i_2_O_UNCONNECTED;

  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2304" *) 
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
        .ADDRD(mem_reg_192_255_3_5_1[5:0]),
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
        .I1(mem_reg_192_255_3_5_0[2]),
        .I2(mem_reg_192_255_3_5_1[6]),
        .I3(mem_reg_192_255_3_5_1[7]),
        .O(mem_reg_0_63_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2304" *) 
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
        .ADDRD(mem_reg_192_255_3_5_1[5:0]),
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
  (* RTL_RAM_BITS = "2304" *) 
  (* RTL_RAM_NAME = "u_in_buf/mem" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "8" *) 
  RAM64M mem_reg_0_63_6_8
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_3_5_1[5:0]),
        .DIA(s_axis_tdata[6]),
        .DIB(s_axis_tdata[7]),
        .DIC(s_axis_tuser),
        .DID(1'b0),
        .DOA(mem_reg_0_63_6_8_n_0),
        .DOB(mem_reg_0_63_6_8_n_1),
        .DOC(mem_reg_0_63_6_8_n_2),
        .DOD(NLW_mem_reg_0_63_6_8_DOD_UNCONNECTED),
        .WCLK(clk),
        .WE(mem_reg_0_63_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2304" *) 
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
        .ADDRD(mem_reg_192_255_3_5_1[5:0]),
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
       (.I0(mem_reg_192_255_3_5_1[6]),
        .I1(mem_reg_192_255_3_5_1[7]),
        .I2(mem_reg_192_255_3_5_0[2]),
        .I3(s_axis_tvalid),
        .O(mem_reg_128_191_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2304" *) 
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
        .ADDRD(mem_reg_192_255_3_5_1[5:0]),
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
  (* RTL_RAM_BITS = "2304" *) 
  (* RTL_RAM_NAME = "u_in_buf/mem" *) 
  (* ram_addr_begin = "128" *) 
  (* ram_addr_end = "191" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "8" *) 
  RAM64M mem_reg_128_191_6_8
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_3_5_1[5:0]),
        .DIA(s_axis_tdata[6]),
        .DIB(s_axis_tdata[7]),
        .DIC(s_axis_tuser),
        .DID(1'b0),
        .DOA(mem_reg_128_191_6_8_n_0),
        .DOB(mem_reg_128_191_6_8_n_1),
        .DOC(mem_reg_128_191_6_8_n_2),
        .DOD(NLW_mem_reg_128_191_6_8_DOD_UNCONNECTED),
        .WCLK(clk),
        .WE(mem_reg_128_191_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2304" *) 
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
        .ADDRD(mem_reg_192_255_3_5_1[5:0]),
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
        .I1(mem_reg_192_255_3_5_0[2]),
        .I2(mem_reg_192_255_3_5_1[6]),
        .I3(mem_reg_192_255_3_5_1[7]),
        .O(mem_reg_192_255_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2304" *) 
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
        .ADDRD(mem_reg_192_255_3_5_1[5:0]),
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
  (* RTL_RAM_BITS = "2304" *) 
  (* RTL_RAM_NAME = "u_in_buf/mem" *) 
  (* ram_addr_begin = "192" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "8" *) 
  RAM64M mem_reg_192_255_6_8
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_3_5_1[5:0]),
        .DIA(s_axis_tdata[6]),
        .DIB(s_axis_tdata[7]),
        .DIC(s_axis_tuser),
        .DID(1'b0),
        .DOA(mem_reg_192_255_6_8_n_0),
        .DOB(mem_reg_192_255_6_8_n_1),
        .DOC(mem_reg_192_255_6_8_n_2),
        .DOD(NLW_mem_reg_192_255_6_8_DOD_UNCONNECTED),
        .WCLK(clk),
        .WE(mem_reg_192_255_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2304" *) 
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
        .ADDRD(mem_reg_192_255_3_5_1[5:0]),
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
       (.I0(mem_reg_192_255_3_5_1[7]),
        .I1(mem_reg_192_255_3_5_1[6]),
        .I2(mem_reg_192_255_3_5_0[2]),
        .I3(s_axis_tvalid),
        .O(mem_reg_64_127_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2304" *) 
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
        .ADDRD(mem_reg_192_255_3_5_1[5:0]),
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
  (* RTL_RAM_BITS = "2304" *) 
  (* RTL_RAM_NAME = "u_in_buf/mem" *) 
  (* ram_addr_begin = "64" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "8" *) 
  RAM64M mem_reg_64_127_6_8
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_3_5_1[5:0]),
        .DIA(s_axis_tdata[6]),
        .DIB(s_axis_tdata[7]),
        .DIC(s_axis_tuser),
        .DID(1'b0),
        .DOA(mem_reg_64_127_6_8_n_0),
        .DOB(mem_reg_64_127_6_8_n_1),
        .DOC(mem_reg_64_127_6_8_n_2),
        .DOD(NLW_mem_reg_64_127_6_8_DOD_UNCONNECTED),
        .WCLK(clk),
        .WE(mem_reg_64_127_0_2_i_1_n_0));
  LUT6 #(
    .INIT(64'h8FFFFFFF80000000)) 
    out_m0_i_1
       (.I0(any_valid),
        .I1(rdata[8]),
        .I2(v1),
        .I3(Q[0]),
        .I4(Q[1]),
        .I5(out_m0),
        .O(any_valid_reg));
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
       (.I0(mem_reg_192_255_6_8_n_0),
        .I1(mem_reg_128_191_6_8_n_0),
        .I2(\rdata_reg[0]_0 [7]),
        .I3(mem_reg_64_127_6_8_n_0),
        .I4(\rdata_reg[0]_0 [6]),
        .I5(mem_reg_0_63_6_8_n_0),
        .O(rdata0[6]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[7]_i_1 
       (.I0(mem_reg_192_255_6_8_n_1),
        .I1(mem_reg_128_191_6_8_n_1),
        .I2(\rdata_reg[0]_0 [7]),
        .I3(mem_reg_64_127_6_8_n_1),
        .I4(\rdata_reg[0]_0 [6]),
        .I5(mem_reg_0_63_6_8_n_1),
        .O(rdata0[7]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[8]_i_1 
       (.I0(mem_reg_192_255_6_8_n_2),
        .I1(mem_reg_128_191_6_8_n_2),
        .I2(\rdata_reg[0]_0 [7]),
        .I3(mem_reg_64_127_6_8_n_2),
        .I4(\rdata_reg[0]_0 [6]),
        .I5(mem_reg_0_63_6_8_n_2),
        .O(rdata0[8]));
  FDRE \rdata_reg[0] 
       (.C(clk),
        .CE(issue),
        .D(rdata0[0]),
        .Q(rdata[0]),
        .R(1'b0));
  FDRE \rdata_reg[1] 
       (.C(clk),
        .CE(issue),
        .D(rdata0[1]),
        .Q(rdata[1]),
        .R(1'b0));
  FDRE \rdata_reg[2] 
       (.C(clk),
        .CE(issue),
        .D(rdata0[2]),
        .Q(rdata[2]),
        .R(1'b0));
  FDRE \rdata_reg[3] 
       (.C(clk),
        .CE(issue),
        .D(rdata0[3]),
        .Q(rdata[3]),
        .R(1'b0));
  FDRE \rdata_reg[4] 
       (.C(clk),
        .CE(issue),
        .D(rdata0[4]),
        .Q(rdata[4]),
        .R(1'b0));
  FDRE \rdata_reg[5] 
       (.C(clk),
        .CE(issue),
        .D(rdata0[5]),
        .Q(rdata[5]),
        .R(1'b0));
  FDRE \rdata_reg[6] 
       (.C(clk),
        .CE(issue),
        .D(rdata0[6]),
        .Q(rdata[6]),
        .R(1'b0));
  FDRE \rdata_reg[7] 
       (.C(clk),
        .CE(issue),
        .D(rdata0[7]),
        .Q(rdata[7]),
        .R(1'b0));
  FDRE \rdata_reg[8] 
       (.C(clk),
        .CE(issue),
        .D(rdata0[8]),
        .Q(rdata[8]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry__0_i_1
       (.I0(rdata[7]),
        .I1(\u_reg[11] [7]),
        .O(\rdata_reg[7]_0 [3]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry__0_i_2
       (.I0(rdata[6]),
        .I1(\u_reg[11] [6]),
        .O(\rdata_reg[7]_0 [2]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry__0_i_3
       (.I0(rdata[5]),
        .I1(\u_reg[11] [5]),
        .O(\rdata_reg[7]_0 [1]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry__0_i_4
       (.I0(rdata[4]),
        .I1(\u_reg[11] [4]),
        .O(\rdata_reg[7]_0 [0]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry_i_1
       (.I0(rdata[3]),
        .I1(\u_reg[11] [3]),
        .O(\rdata_reg[3]_0 [3]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry_i_2
       (.I0(rdata[2]),
        .I1(\u_reg[11] [2]),
        .O(\rdata_reg[3]_0 [2]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry_i_3
       (.I0(rdata[1]),
        .I1(\u_reg[11] [1]),
        .O(\rdata_reg[3]_0 [1]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry_i_4
       (.I0(rdata[0]),
        .I1(\u_reg[11] [0]),
        .O(\rdata_reg[3]_0 [0]));
  LUT1 #(
    .INIT(2'h1)) 
    \u[12]_i_1 
       (.I0(O),
        .O(\max_q_reg[7] ));
  LUT4 #(
    .INIT(16'h8A88)) 
    v1_i_1__0
       (.I0(\rdata_reg[8]_0 ),
        .I1(mem_reg_192_255_3_5_0[1]),
        .I2(\rdata_reg[8]_1 ),
        .I3(mem_reg_192_255_3_5_0[0]),
        .O(issue));
  CARRY4 zero_reg_i_2
       (.CI(CO),
        .CO({NLW_zero_reg_i_2_CO_UNCONNECTED[3:1],\max_q_reg[7]_0 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_zero_reg_i_2_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,1'b1}));
endmodule

module softmax_max
   (d1,
    v1_reg,
    E,
    max_q,
    \max_q_reg[7]_0 ,
    S,
    Q,
    v1,
    zero1,
    \max_q_reg[0]_0 ,
    s_axis_tvalid,
    s_axis_tuser,
    any_valid,
    s_axis_tdata,
    D,
    d1_reg,
    rdata,
    clk);
  output d1;
  output v1_reg;
  output [0:0]E;
  output [7:0]max_q;
  output [3:0]\max_q_reg[7]_0 ;
  output [3:0]S;
  input [1:0]Q;
  input v1;
  input zero1;
  input [0:0]\max_q_reg[0]_0 ;
  input s_axis_tvalid;
  input s_axis_tuser;
  input any_valid;
  input [7:0]s_axis_tdata;
  input [1:0]D;
  input d1_reg;
  input [8:0]rdata;
  input clk;

  wire [1:0]D;
  wire [0:0]E;
  wire [1:0]Q;
  wire [3:0]S;
  wire any_valid;
  wire clk;
  wire d1;
  wire d1_reg;
  wire d1_reg_i_2_n_0;
  wire \g_top1.m_idx2 ;
  wire \g_top1.m_idx[7]_i_10_n_0 ;
  wire \g_top1.m_idx[7]_i_3_n_0 ;
  wire \g_top1.m_idx[7]_i_4_n_0 ;
  wire \g_top1.m_idx[7]_i_5_n_0 ;
  wire \g_top1.m_idx[7]_i_6_n_0 ;
  wire \g_top1.m_idx[7]_i_7_n_0 ;
  wire \g_top1.m_idx[7]_i_8_n_0 ;
  wire \g_top1.m_idx[7]_i_9_n_0 ;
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
  wire [0:0]\max_q_reg[0]_0 ;
  wire [3:0]\max_q_reg[7]_0 ;
  wire \max_q_reg[7]_i_2_n_0 ;
  wire [8:0]rdata;
  wire [7:0]s_axis_tdata;
  wire s_axis_tuser;
  wire s_axis_tvalid;
  wire v1;
  wire v1_reg;
  wire zero1;
  wire [2:0]\NLW_g_top1.m_idx_reg[7]_i_2_CO_UNCONNECTED ;
  wire [3:0]\NLW_g_top1.m_idx_reg[7]_i_2_O_UNCONNECTED ;
  wire [2:0]\NLW_max_q_reg[7]_i_2_CO_UNCONNECTED ;
  wire [3:0]\NLW_max_q_reg[7]_i_2_O_UNCONNECTED ;

  LUT4 #(
    .INIT(16'h0020)) 
    d1_reg_i_1
       (.I0(Q[1]),
        .I1(Q[0]),
        .I2(v1),
        .I3(d1_reg_i_2_n_0),
        .O(d1));
  LUT5 #(
    .INIT(32'hF8FFFFFF)) 
    d1_reg_i_2
       (.I0(D[0]),
        .I1(d1_reg),
        .I2(D[1]),
        .I3(rdata[8]),
        .I4(any_valid),
        .O(d1_reg_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d9_carry__0_i_1
       (.I0(max_q[7]),
        .I1(rdata[7]),
        .O(\max_q_reg[7]_0 [3]));
  LUT2 #(
    .INIT(4'h9)) 
    d9_carry__0_i_2
       (.I0(max_q[6]),
        .I1(rdata[6]),
        .O(\max_q_reg[7]_0 [2]));
  LUT2 #(
    .INIT(4'h9)) 
    d9_carry__0_i_3
       (.I0(max_q[5]),
        .I1(rdata[5]),
        .O(\max_q_reg[7]_0 [1]));
  LUT2 #(
    .INIT(4'h9)) 
    d9_carry__0_i_4
       (.I0(max_q[4]),
        .I1(rdata[4]),
        .O(\max_q_reg[7]_0 [0]));
  LUT2 #(
    .INIT(4'h9)) 
    d9_carry_i_1
       (.I0(max_q[3]),
        .I1(rdata[3]),
        .O(S[3]));
  LUT2 #(
    .INIT(4'h9)) 
    d9_carry_i_2
       (.I0(max_q[2]),
        .I1(rdata[2]),
        .O(S[2]));
  LUT2 #(
    .INIT(4'h9)) 
    d9_carry_i_3
       (.I0(max_q[1]),
        .I1(rdata[1]),
        .O(S[1]));
  LUT2 #(
    .INIT(4'h9)) 
    d9_carry_i_4
       (.I0(max_q[0]),
        .I1(rdata[0]),
        .O(S[0]));
  LUT5 #(
    .INIT(32'h80008080)) 
    \g_top1.m_idx[7]_i_1 
       (.I0(\max_q_reg[0]_0 ),
        .I1(s_axis_tvalid),
        .I2(s_axis_tuser),
        .I3(\g_top1.m_idx2 ),
        .I4(any_valid),
        .O(E));
  LUT4 #(
    .INIT(16'h9009)) 
    \g_top1.m_idx[7]_i_10 
       (.I0(max_q[1]),
        .I1(s_axis_tdata[1]),
        .I2(max_q[0]),
        .I3(s_axis_tdata[0]),
        .O(\g_top1.m_idx[7]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \g_top1.m_idx[7]_i_3 
       (.I0(max_q[7]),
        .I1(s_axis_tdata[7]),
        .I2(s_axis_tdata[6]),
        .I3(max_q[6]),
        .O(\g_top1.m_idx[7]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \g_top1.m_idx[7]_i_4 
       (.I0(s_axis_tdata[5]),
        .I1(max_q[5]),
        .I2(s_axis_tdata[4]),
        .I3(max_q[4]),
        .O(\g_top1.m_idx[7]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \g_top1.m_idx[7]_i_5 
       (.I0(s_axis_tdata[3]),
        .I1(max_q[3]),
        .I2(s_axis_tdata[2]),
        .I3(max_q[2]),
        .O(\g_top1.m_idx[7]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \g_top1.m_idx[7]_i_6 
       (.I0(s_axis_tdata[1]),
        .I1(max_q[1]),
        .I2(s_axis_tdata[0]),
        .I3(max_q[0]),
        .O(\g_top1.m_idx[7]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \g_top1.m_idx[7]_i_7 
       (.I0(s_axis_tdata[7]),
        .I1(max_q[7]),
        .I2(max_q[6]),
        .I3(s_axis_tdata[6]),
        .O(\g_top1.m_idx[7]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \g_top1.m_idx[7]_i_8 
       (.I0(max_q[5]),
        .I1(s_axis_tdata[5]),
        .I2(max_q[4]),
        .I3(s_axis_tdata[4]),
        .O(\g_top1.m_idx[7]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \g_top1.m_idx[7]_i_9 
       (.I0(max_q[3]),
        .I1(s_axis_tdata[3]),
        .I2(max_q[2]),
        .I3(s_axis_tdata[2]),
        .O(\g_top1.m_idx[7]_i_9_n_0 ));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \g_top1.m_idx_reg[7]_i_2 
       (.CI(1'b0),
        .CO({\g_top1.m_idx2 ,\NLW_g_top1.m_idx_reg[7]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\g_top1.m_idx[7]_i_3_n_0 ,\g_top1.m_idx[7]_i_4_n_0 ,\g_top1.m_idx[7]_i_5_n_0 ,\g_top1.m_idx[7]_i_6_n_0 }),
        .O(\NLW_g_top1.m_idx_reg[7]_i_2_O_UNCONNECTED [3:0]),
        .S({\g_top1.m_idx[7]_i_7_n_0 ,\g_top1.m_idx[7]_i_8_n_0 ,\g_top1.m_idx[7]_i_9_n_0 ,\g_top1.m_idx[7]_i_10_n_0 }));
  LUT5 #(
    .INIT(32'h80800080)) 
    \max_q[7]_i_1 
       (.I0(\max_q_reg[0]_0 ),
        .I1(s_axis_tvalid),
        .I2(s_axis_tuser),
        .I3(any_valid),
        .I4(\max_q_reg[7]_i_2_n_0 ),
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
  LUT5 #(
    .INIT(32'hFBFF0800)) 
    zero1_i_1
       (.I0(d1_reg_i_2_n_0),
        .I1(v1),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(zero1),
        .O(v1_reg));
endmodule

module softmax_mul25
   (p_hi_reg_0,
    in6,
    SS,
    clk,
    mul_b,
    out,
    sat_reg,
    Q,
    \c1_reg[24]_0 ,
    \c1[16]_i_1_psdsp_n_alias ,
    \<const1>_alias ,
    \<const0>_alias ,
    \c1[15]_i_1_psdsp_n_alias ,
    \c1[14]_i_1_psdsp_n_alias ,
    \c1[13]_i_1_psdsp_n_alias ,
    \c1[12]_i_1_psdsp_n_alias ,
    \c1[11]_i_1_psdsp_n_alias ,
    \c1[10]_i_1_psdsp_n_alias ,
    \c1[9]_i_1_psdsp_n_alias ,
    \c1[8]_i_1_psdsp_n_alias ,
    \c1[7]_i_1_psdsp_n_alias ,
    \c1[6]_i_1_psdsp_n_alias ,
    \c1[5]_i_1_psdsp_n_alias ,
    \c1[4]_i_1_psdsp_n_alias ,
    \c1[3]_i_1_psdsp_n_alias ,
    \c1[2]_i_1_psdsp_n_alias ,
    \c1[1]_i_1_psdsp_n_alias ,
    \c1[0]_i_1_psdsp_n_alias );
  output [24:0]p_hi_reg_0;
  output [23:0]in6;
  output [0:0]SS;
  input clk;
  input [24:0]mul_b;
  input [23:0]out;
  input [0:0]sat_reg;
  input [0:0]Q;
  input [7:0]\c1_reg[24]_0 ;
  input \c1[16]_i_1_psdsp_n_alias ;
  output \<const1>_alias ;
  output \<const0>_alias ;
  input \c1[15]_i_1_psdsp_n_alias ;
  input \c1[14]_i_1_psdsp_n_alias ;
  input \c1[13]_i_1_psdsp_n_alias ;
  input \c1[12]_i_1_psdsp_n_alias ;
  input \c1[11]_i_1_psdsp_n_alias ;
  input \c1[10]_i_1_psdsp_n_alias ;
  input \c1[9]_i_1_psdsp_n_alias ;
  input \c1[8]_i_1_psdsp_n_alias ;
  input \c1[7]_i_1_psdsp_n_alias ;
  input \c1[6]_i_1_psdsp_n_alias ;
  input \c1[5]_i_1_psdsp_n_alias ;
  input \c1[4]_i_1_psdsp_n_alias ;
  input \c1[3]_i_1_psdsp_n_alias ;
  input \c1[2]_i_1_psdsp_n_alias ;
  input \c1[1]_i_1_psdsp_n_alias ;
  input \c1[0]_i_1_psdsp_n_alias ;

  wire \<const0> ;
  wire \<const1> ;
  wire [0:0]Q;
  wire [0:0]SS;
  wire [31:0]c1;
  wire \c1[0]_i_1_psdsp_n_alias ;
  wire \c1[10]_i_1_psdsp_n_alias ;
  wire \c1[11]_i_1_psdsp_n_alias ;
  wire \c1[12]_i_1_psdsp_n_alias ;
  wire \c1[13]_i_1_psdsp_n_alias ;
  wire \c1[14]_i_1_psdsp_n_alias ;
  wire \c1[15]_i_1_psdsp_n_alias ;
  wire \c1[16]_i_1_psdsp_n_alias ;
  wire \c1[1]_i_1_psdsp_n_alias ;
  wire \c1[2]_i_1_psdsp_n_alias ;
  wire \c1[3]_i_1_psdsp_n_alias ;
  wire \c1[4]_i_1_psdsp_n_alias ;
  wire \c1[5]_i_1_psdsp_n_alias ;
  wire \c1[6]_i_1_psdsp_n_alias ;
  wire \c1[7]_i_1_psdsp_n_alias ;
  wire \c1[8]_i_1_psdsp_n_alias ;
  wire \c1[9]_i_1_psdsp_n_alias ;
  wire [7:0]\c1_reg[24]_0 ;
  wire clk;
  wire [23:0]in6;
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
  wire \q[7]_i_2_n_0 ;
  wire [0:0]sat_reg;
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
  GND GND
       (.G(\<const0> ));
  VCC VCC
       (.P(\<const1> ));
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
        .O(in6[11:8]),
        .S({\mul_b[12]_i_3_n_0 ,\mul_b[12]_i_4_n_0 ,\mul_b[12]_i_5_n_0 ,\mul_b[12]_i_6_n_0 }));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \mul_b_reg[16]_i_2 
       (.CI(\mul_b_reg[12]_i_2_n_0 ),
        .CO({\mul_b_reg[16]_i_2_n_0 ,\NLW_mul_b_reg[16]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in6[15:12]),
        .S({\mul_b[16]_i_3_n_0 ,\mul_b[16]_i_4_n_0 ,\mul_b[16]_i_5_n_0 ,\mul_b[16]_i_6_n_0 }));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \mul_b_reg[20]_i_2 
       (.CI(\mul_b_reg[16]_i_2_n_0 ),
        .CO({\mul_b_reg[20]_i_2_n_0 ,\NLW_mul_b_reg[20]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in6[19:16]),
        .S({\mul_b[20]_i_3_n_0 ,\mul_b[20]_i_4_n_0 ,\mul_b[20]_i_5_n_0 ,\mul_b[20]_i_6_n_0 }));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \mul_b_reg[24]_i_3 
       (.CI(\mul_b_reg[20]_i_2_n_0 ),
        .CO(\NLW_mul_b_reg[24]_i_3_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in6[23:20]),
        .S({p_hi_reg_0[17],\mul_b[24]_i_4_n_0 ,\mul_b[24]_i_5_n_0 ,\mul_b[24]_i_6_n_0 }));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \mul_b_reg[4]_i_2 
       (.CI(1'b0),
        .CO({\mul_b_reg[4]_i_2_n_0 ,\NLW_mul_b_reg[4]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(\mul_b[4]_i_3_n_0 ),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in6[3:0]),
        .S({\mul_b[4]_i_4_n_0 ,\mul_b[4]_i_5_n_0 ,\mul_b[4]_i_6_n_0 ,\mul_b[4]_i_7_n_0 }));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \mul_b_reg[8]_i_2 
       (.CI(\mul_b_reg[4]_i_2_n_0 ),
        .CO({\mul_b_reg[8]_i_2_n_0 ,\NLW_mul_b_reg[8]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in6[7:4]),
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
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  DSP48E1 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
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
        .B({1'b0,\c1[16]_i_1_psdsp_n_alias ,\c1[15]_i_1_psdsp_n_alias ,\c1[14]_i_1_psdsp_n_alias ,\c1[13]_i_1_psdsp_n_alias ,\c1[12]_i_1_psdsp_n_alias ,\c1[11]_i_1_psdsp_n_alias ,\c1[10]_i_1_psdsp_n_alias ,\c1[9]_i_1_psdsp_n_alias ,\c1[8]_i_1_psdsp_n_alias ,\c1[7]_i_1_psdsp_n_alias ,\c1[6]_i_1_psdsp_n_alias ,\c1[5]_i_1_psdsp_n_alias ,\c1[4]_i_1_psdsp_n_alias ,\c1[3]_i_1_psdsp_n_alias ,\c1[2]_i_1_psdsp_n_alias ,\c1[1]_i_1_psdsp_n_alias ,\c1[0]_i_1_psdsp_n_alias }),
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
    \q[7]_i_1 
       (.I0(mul_p[49]),
        .I1(p_hi_reg_0[24]),
        .I2(\q[7]_i_2_n_0 ),
        .I3(p_hi_reg_0[23]),
        .I4(mul_p[48]),
        .I5(sat_reg),
        .O(SS));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \q[7]_i_2 
       (.I0(p_hi_reg_0[22]),
        .I1(p_hi_reg_0[20]),
        .I2(p_hi_reg_0[18]),
        .I3(p_hi_reg_0[17]),
        .I4(p_hi_reg_0[19]),
        .I5(p_hi_reg_0[21]),
        .O(\q[7]_i_2_n_0 ));
endmodule

module softmax_nat_rom
   (D,
    rom_addr,
    \rom_k_q_reg[3] ,
    \rom_k_q_reg[3]_0 ,
    \rom_k_q_reg[3]_1 );
  output [4:0]D;
  input [7:0]rom_addr;
  input \rom_k_q_reg[3] ;
  input \rom_k_q_reg[3]_0 ;
  input \rom_k_q_reg[3]_1 ;

  wire [4:0]D;
  wire [7:0]rom_addr;
  wire \rom_k_q[0]_i_2_n_0 ;
  wire \rom_k_q[0]_i_3_n_0 ;
  wire \rom_k_q[0]_i_4_n_0 ;
  wire \rom_k_q[1]_i_4_n_0 ;
  wire \rom_k_q[1]_i_5_n_0 ;
  wire \rom_k_q[1]_i_6_n_0 ;
  wire \rom_k_q[1]_i_7_n_0 ;
  wire \rom_k_q[2]_i_2_n_0 ;
  wire \rom_k_q[2]_i_3_n_0 ;
  wire \rom_k_q[2]_i_4_n_0 ;
  wire \rom_k_q[3]_i_2_n_0 ;
  wire \rom_k_q[3]_i_3_n_0 ;
  wire \rom_k_q[3]_i_4_n_0 ;
  wire \rom_k_q[4]_i_3_n_0 ;
  wire \rom_k_q_reg[1]_i_2_n_0 ;
  wire \rom_k_q_reg[1]_i_3_n_0 ;
  wire \rom_k_q_reg[3] ;
  wire \rom_k_q_reg[3]_0 ;
  wire \rom_k_q_reg[3]_1 ;

  LUT5 #(
    .INIT(32'hB8F3B8C0)) 
    \rom_k_q[0]_i_1 
       (.I0(\rom_k_q[0]_i_2_n_0 ),
        .I1(rom_addr[7]),
        .I2(\rom_k_q[0]_i_3_n_0 ),
        .I3(rom_addr[4]),
        .I4(\rom_k_q[0]_i_4_n_0 ),
        .O(D[0]));
  LUT6 #(
    .INIT(64'hB004FB20DFF20FFF)) 
    \rom_k_q[0]_i_2 
       (.I0(\rom_k_q_reg[3]_0 ),
        .I1(rom_addr[0]),
        .I2(\rom_k_q_reg[3]_1 ),
        .I3(\rom_k_q_reg[3] ),
        .I4(rom_addr[1]),
        .I5(rom_addr[2]),
        .O(\rom_k_q[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h4FFB000F0DDFB004)) 
    \rom_k_q[0]_i_3 
       (.I0(\rom_k_q_reg[3]_0 ),
        .I1(rom_addr[0]),
        .I2(\rom_k_q_reg[3]_1 ),
        .I3(\rom_k_q_reg[3] ),
        .I4(rom_addr[2]),
        .I5(rom_addr[1]),
        .O(\rom_k_q[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h200DF200FFB04FFA)) 
    \rom_k_q[0]_i_4 
       (.I0(\rom_k_q_reg[3]_0 ),
        .I1(rom_addr[0]),
        .I2(\rom_k_q_reg[3]_1 ),
        .I3(\rom_k_q_reg[3] ),
        .I4(rom_addr[1]),
        .I5(rom_addr[2]),
        .O(\rom_k_q[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h7A57AAAAAAAA15A0)) 
    \rom_k_q[1]_i_4 
       (.I0(rom_addr[5]),
        .I1(rom_addr[0]),
        .I2(rom_addr[1]),
        .I3(rom_addr[6]),
        .I4(rom_addr[2]),
        .I5(rom_addr[3]),
        .O(\rom_k_q[1]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAAA1AAAA55551555)) 
    \rom_k_q[1]_i_5 
       (.I0(rom_addr[5]),
        .I1(rom_addr[0]),
        .I2(rom_addr[2]),
        .I3(rom_addr[1]),
        .I4(rom_addr[6]),
        .I5(rom_addr[3]),
        .O(\rom_k_q[1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h555E5555AAAAEAAA)) 
    \rom_k_q[1]_i_6 
       (.I0(rom_addr[5]),
        .I1(rom_addr[0]),
        .I2(rom_addr[1]),
        .I3(rom_addr[2]),
        .I4(rom_addr[6]),
        .I5(rom_addr[3]),
        .O(\rom_k_q[1]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hE5AAAE8AAA58AA55)) 
    \rom_k_q[1]_i_7 
       (.I0(rom_addr[5]),
        .I1(rom_addr[0]),
        .I2(rom_addr[6]),
        .I3(rom_addr[3]),
        .I4(rom_addr[1]),
        .I5(rom_addr[2]),
        .O(\rom_k_q[1]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rom_k_q[2]_i_1 
       (.I0(\rom_k_q[2]_i_2_n_0 ),
        .I1(rom_addr[7]),
        .I2(\rom_k_q[2]_i_3_n_0 ),
        .I3(rom_addr[4]),
        .I4(\rom_k_q[2]_i_4_n_0 ),
        .O(D[2]));
  LUT6 #(
    .INIT(64'hFEAA555F8055AAA8)) 
    \rom_k_q[2]_i_2 
       (.I0(rom_addr[4]),
        .I1(rom_addr[1]),
        .I2(rom_addr[2]),
        .I3(rom_addr[3]),
        .I4(rom_addr[5]),
        .I5(rom_addr[6]),
        .O(\rom_k_q[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAB5555FFFF4000)) 
    \rom_k_q[2]_i_3 
       (.I0(\rom_k_q_reg[3]_0 ),
        .I1(rom_addr[0]),
        .I2(rom_addr[2]),
        .I3(rom_addr[1]),
        .I4(\rom_k_q_reg[3]_1 ),
        .I5(\rom_k_q_reg[3] ),
        .O(\rom_k_q[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hD555554002AAAAAA)) 
    \rom_k_q[2]_i_4 
       (.I0(rom_addr[5]),
        .I1(rom_addr[1]),
        .I2(rom_addr[0]),
        .I3(rom_addr[3]),
        .I4(rom_addr[2]),
        .I5(rom_addr[6]),
        .O(\rom_k_q[2]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rom_k_q[3]_i_1 
       (.I0(\rom_k_q[3]_i_2_n_0 ),
        .I1(rom_addr[7]),
        .I2(\rom_k_q[3]_i_3_n_0 ),
        .I3(rom_addr[4]),
        .I4(\rom_k_q[3]_i_4_n_0 ),
        .O(D[3]));
  LUT5 #(
    .INIT(32'hFFC803FF)) 
    \rom_k_q[3]_i_2 
       (.I0(rom_addr[2]),
        .I1(rom_addr[4]),
        .I2(\rom_k_q_reg[3] ),
        .I3(\rom_k_q_reg[3]_0 ),
        .I4(\rom_k_q_reg[3]_1 ),
        .O(\rom_k_q[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h05050515AAAAAAAA)) 
    \rom_k_q[3]_i_3 
       (.I0(\rom_k_q_reg[3]_0 ),
        .I1(rom_addr[0]),
        .I2(\rom_k_q_reg[3] ),
        .I3(rom_addr[1]),
        .I4(rom_addr[2]),
        .I5(\rom_k_q_reg[3]_1 ),
        .O(\rom_k_q[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000FFFFC8000000)) 
    \rom_k_q[3]_i_4 
       (.I0(rom_addr[0]),
        .I1(\rom_k_q_reg[3] ),
        .I2(rom_addr[1]),
        .I3(rom_addr[2]),
        .I4(\rom_k_q_reg[3]_0 ),
        .I5(\rom_k_q_reg[3]_1 ),
        .O(\rom_k_q[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFCFFFC88FCCC3000)) 
    \rom_k_q[4]_i_1 
       (.I0(rom_addr[3]),
        .I1(rom_addr[7]),
        .I2(\rom_k_q[4]_i_3_n_0 ),
        .I3(rom_addr[4]),
        .I4(rom_addr[6]),
        .I5(rom_addr[5]),
        .O(D[4]));
  LUT6 #(
    .INIT(64'hFAFAFAEA00000000)) 
    \rom_k_q[4]_i_3 
       (.I0(rom_addr[5]),
        .I1(rom_addr[0]),
        .I2(rom_addr[3]),
        .I3(rom_addr[2]),
        .I4(rom_addr[1]),
        .I5(rom_addr[6]),
        .O(\rom_k_q[4]_i_3_n_0 ));
  MUXF8 \rom_k_q_reg[1]_i_1 
       (.I0(\rom_k_q_reg[1]_i_2_n_0 ),
        .I1(\rom_k_q_reg[1]_i_3_n_0 ),
        .O(D[1]),
        .S(rom_addr[7]));
  MUXF7 \rom_k_q_reg[1]_i_2 
       (.I0(\rom_k_q[1]_i_4_n_0 ),
        .I1(\rom_k_q[1]_i_5_n_0 ),
        .O(\rom_k_q_reg[1]_i_2_n_0 ),
        .S(rom_addr[4]));
  MUXF7 \rom_k_q_reg[1]_i_3 
       (.I0(\rom_k_q[1]_i_6_n_0 ),
        .I1(\rom_k_q[1]_i_7_n_0 ),
        .O(\rom_k_q_reg[1]_i_3_n_0 ),
        .S(rom_addr[4]));
endmodule

module softmax_online_nat
   (out_vld_o,
    out_last_o,
    out_m0,
    \FSM_onehot_state_reg[5] ,
    any_valid_reg,
    O,
    \out_e_q_reg[7]_0 ,
    \out_e_q_reg[11]_0 ,
    \out_e_q_reg[15]_0 ,
    \acc_reg[19] ,
    \acc_reg[23] ,
    \acc_reg[24] ,
    D,
    any_valid_reg_0,
    any_valid_reg_1,
    guard,
    \acc_reg[16] ,
    p_0_in__0,
    clk,
    Q,
    out_m0_reg_0,
    any_valid,
    s_axis_tvalid,
    s_axis_tuser,
    first_a_reg_0,
    rom_mf_q_reg_0,
    exp_e_q,
    E,
    out,
    v1,
    \c1_reg[16] ,
    \rom_k_q_reg[5]_0 ,
    s_axis_tdata,
    l1,
    \c1[16]_i_1_psdsp_n_alias ,
    \mul_b[16]_alias ,
    \<const1>_alias ,
    \<const0>_alias ,
    \c1[15]_i_1_psdsp_n_alias ,
    \mul_b[15]_alias ,
    \c1[14]_i_1_psdsp_n_alias ,
    \mul_b[14]_alias ,
    \c1[13]_i_1_psdsp_n_alias ,
    \mul_b[13]_alias ,
    \c1[12]_i_1_psdsp_n_alias ,
    \mul_b[12]_alias ,
    \c1[11]_i_1_psdsp_n_alias ,
    \mul_b[11]_alias ,
    \c1[10]_i_1_psdsp_n_alias ,
    \mul_b[10]_alias ,
    \c1[9]_i_1_psdsp_n_alias ,
    \mul_b[9]_alias ,
    \c1[8]_i_1_psdsp_n_alias ,
    \mul_b[8]_alias ,
    \c1[7]_i_1_psdsp_n_alias ,
    \mul_b[7]_alias ,
    \c1[6]_i_1_psdsp_n_alias ,
    \mul_b[6]_alias ,
    \c1[5]_i_1_psdsp_n_alias ,
    \mul_b[5]_alias ,
    \c1[4]_i_1_psdsp_n_alias ,
    \mul_b[4]_alias ,
    \c1[3]_i_1_psdsp_n_alias ,
    \mul_b[3]_alias ,
    \c1[2]_i_1_psdsp_n_alias ,
    \mul_b[2]_alias ,
    \c1[1]_i_1_psdsp_n_alias ,
    \mul_b[1]_alias ,
    \c1[0]_i_1_psdsp_n_alias ,
    \mul_b[0]_alias );
  output out_vld_o;
  output out_last_o;
  output out_m0;
  output \FSM_onehot_state_reg[5] ;
  output [23:0]any_valid_reg;
  output [3:0]O;
  output [3:0]\out_e_q_reg[7]_0 ;
  output [3:0]\out_e_q_reg[11]_0 ;
  output [3:0]\out_e_q_reg[15]_0 ;
  output [3:0]\acc_reg[19] ;
  output [3:0]\acc_reg[23] ;
  output [0:0]\acc_reg[24] ;
  output [16:0]D;
  output [2:0]any_valid_reg_0;
  output [5:0]any_valid_reg_1;
  output guard;
  output [0:0]\acc_reg[16] ;
  input p_0_in__0;
  input clk;
  input [3:0]Q;
  input out_m0_reg_0;
  input any_valid;
  input s_axis_tvalid;
  input s_axis_tuser;
  input first_a_reg_0;
  input [1:0]rom_mf_q_reg_0;
  input [16:0]exp_e_q;
  input [0:0]E;
  input [24:0]out;
  input v1;
  input [16:0]\c1_reg[16] ;
  input [7:0]\rom_k_q_reg[5]_0 ;
  input [7:0]s_axis_tdata;
  input l1;
  output \c1[16]_i_1_psdsp_n_alias ;
  input \mul_b[16]_alias ;
  input \<const1>_alias ;
  input \<const0>_alias ;
  output \c1[15]_i_1_psdsp_n_alias ;
  input \mul_b[15]_alias ;
  output \c1[14]_i_1_psdsp_n_alias ;
  input \mul_b[14]_alias ;
  output \c1[13]_i_1_psdsp_n_alias ;
  input \mul_b[13]_alias ;
  output \c1[12]_i_1_psdsp_n_alias ;
  input \mul_b[12]_alias ;
  output \c1[11]_i_1_psdsp_n_alias ;
  input \mul_b[11]_alias ;
  output \c1[10]_i_1_psdsp_n_alias ;
  input \mul_b[10]_alias ;
  output \c1[9]_i_1_psdsp_n_alias ;
  input \mul_b[9]_alias ;
  output \c1[8]_i_1_psdsp_n_alias ;
  input \mul_b[8]_alias ;
  output \c1[7]_i_1_psdsp_n_alias ;
  input \mul_b[7]_alias ;
  output \c1[6]_i_1_psdsp_n_alias ;
  input \mul_b[6]_alias ;
  output \c1[5]_i_1_psdsp_n_alias ;
  input \mul_b[5]_alias ;
  output \c1[4]_i_1_psdsp_n_alias ;
  input \mul_b[4]_alias ;
  output \c1[3]_i_1_psdsp_n_alias ;
  input \mul_b[3]_alias ;
  output \c1[2]_i_1_psdsp_n_alias ;
  input \mul_b[2]_alias ;
  output \c1[1]_i_1_psdsp_n_alias ;
  input \mul_b[1]_alias ;
  output \c1[0]_i_1_psdsp_n_alias ;
  input \mul_b[0]_alias ;

  wire \<const0>_alias ;
  wire \<const1>_alias ;
  wire [16:0]D;
  wire [0:0]E;
  wire \FSM_onehot_state_reg[5] ;
  wire [3:0]O;
  wire [3:0]Q;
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
  wire \acc_reg[12]_i_1_n_0 ;
  wire [0:0]\acc_reg[16] ;
  wire \acc_reg[16]_i_1_n_0 ;
  wire [3:0]\acc_reg[19] ;
  wire \acc_reg[20]_i_1_n_0 ;
  wire [3:0]\acc_reg[23] ;
  wire [0:0]\acc_reg[24] ;
  wire \acc_reg[4]_i_1_n_0 ;
  wire \acc_reg[8]_i_1_n_0 ;
  wire [16:16]acc_sel;
  wire any_valid;
  wire [23:0]any_valid_reg;
  wire [2:0]any_valid_reg_0;
  wire [5:0]any_valid_reg_1;
  wire \c1[0]_i_1_psdsp_n ;
  wire \c1[10]_i_1_psdsp_n ;
  wire \c1[11]_i_1_psdsp_n ;
  wire \c1[12]_i_1_psdsp_n ;
  wire \c1[13]_i_1_psdsp_n ;
  wire \c1[14]_i_1_psdsp_n ;
  wire \c1[15]_i_1_psdsp_n ;
  wire \c1[16]_i_1_psdsp_n ;
  wire \c1[1]_i_1_psdsp_n ;
  wire \c1[2]_i_1_psdsp_n ;
  wire \c1[3]_i_1_psdsp_n ;
  wire \c1[4]_i_1_psdsp_n ;
  wire \c1[5]_i_1_psdsp_n ;
  wire \c1[6]_i_1_psdsp_n ;
  wire \c1[7]_i_1_psdsp_n ;
  wire \c1[8]_i_1_psdsp_n ;
  wire \c1[9]_i_1_psdsp_n ;
  wire [16:0]\c1_reg[16] ;
  wire clk;
  wire dn_b;
  wire \dn_b[3]_i_2_n_0 ;
  wire \dn_b[3]_i_3_n_0 ;
  wire \dn_b[3]_i_4_n_0 ;
  wire \dn_b[3]_i_5_n_0 ;
  wire \dn_b[4]_i_2_n_0 ;
  wire \dn_b[4]_i_3_n_0 ;
  wire \dn_b_reg[3]_i_1_n_0 ;
  wire \dn_b_reg_n_0_[0] ;
  wire \dn_b_reg_n_0_[1] ;
  wire \dn_b_reg_n_0_[2] ;
  wire \dn_b_reg_n_0_[3] ;
  wire \dn_b_reg_n_0_[4] ;
  wire dn_zero;
  wire dn_zero_b;
  wire dn_zero_b_i_1_n_0;
  wire [4:0]ds_b2;
  wire \ds_b2_reg[0]_rep_n_0 ;
  wire \ds_b2_reg[1]_rep_n_0 ;
  wire \ds_b2_reg[2]_rep_n_0 ;
  wire \ds_b2_reg[3]_rep_n_0 ;
  wire \ds_b2_reg[4]_rep_n_0 ;
  wire \ds_b[3]_i_2_n_0 ;
  wire \ds_b[3]_i_3_n_0 ;
  wire \ds_b[3]_i_4_n_0 ;
  wire \ds_b[3]_i_5_n_0 ;
  wire \ds_b[4]_i_1_n_0 ;
  wire \ds_b[4]_i_3_n_0 ;
  wire \ds_b[4]_i_4_n_0 ;
  wire \ds_b_reg[3]_i_1_n_0 ;
  wire \ds_b_reg_n_0_[0] ;
  wire \ds_b_reg_n_0_[1] ;
  wire \ds_b_reg_n_0_[2] ;
  wire \ds_b_reg_n_0_[3] ;
  wire \ds_b_reg_n_0_[4] ;
  wire ds_zero_b;
  wire ds_zero_b0;
  (* MAX_FANOUT = "16" *) (* RTL_MAX_FANOUT = "found" *) wire ds_zero_b2;
  (* MAX_FANOUT = "16" *) (* RTL_MAX_FANOUT = "found" *) wire ds_zero_b2_reg_rep_n_0;
  wire en0;
  wire [16:0]exp_e_q;
  wire first_a;
  wire first_a_i_1_n_0;
  wire first_a_reg_0;
  wire \g_seed_lut.idx_r[0]_i_2_n_0 ;
  wire \g_seed_lut.idx_r[0]_i_3_n_0 ;
  wire \g_seed_lut.idx_r[0]_i_4_n_0 ;
  wire \g_seed_lut.idx_r[1]_i_2_n_0 ;
  wire \g_seed_lut.idx_r[1]_i_3_n_0 ;
  wire \g_seed_lut.idx_r[1]_i_4_n_0 ;
  wire \g_seed_lut.idx_r[2]_i_2_n_0 ;
  wire \g_seed_lut.idx_r[2]_i_3_n_0 ;
  wire \g_seed_lut.idx_r[2]_i_4_n_0 ;
  wire \g_seed_lut.idx_r[3]_i_2_n_0 ;
  wire \g_seed_lut.idx_r[3]_i_3_n_0 ;
  wire \g_seed_lut.idx_r[3]_i_4_n_0 ;
  wire \g_seed_lut.idx_r[4]_i_2_n_0 ;
  wire \g_seed_lut.idx_r[4]_i_3_n_0 ;
  wire \g_seed_lut.idx_r[4]_i_4_n_0 ;
  wire \g_seed_lut.idx_r[4]_i_5_n_0 ;
  wire \g_seed_lut.idx_r[4]_i_6_n_0 ;
  wire \g_seed_lut.idx_r[5]_i_2_n_0 ;
  wire \g_seed_lut.idx_r[5]_i_3_n_0 ;
  wire \g_seed_lut.sh_r[0]_i_2_n_0 ;
  wire \g_seed_lut.sh_r[1]_i_2_n_0 ;
  wire guard;
  wire [16:0]in;
  wire [5:0]k_max;
  wire \k_max[5]_i_2_n_0 ;
  wire \k_max[5]_i_3_n_0 ;
  wire [4:0]kdiff70_out;
  wire [5:5]kdiff70_out__0;
  wire l1;
  wire [19:0]m_b;
  wire \mul_b[0]_alias ;
  wire \mul_b[10]_alias ;
  wire \mul_b[11]_alias ;
  wire \mul_b[12]_alias ;
  wire \mul_b[13]_alias ;
  wire \mul_b[14]_alias ;
  wire \mul_b[15]_alias ;
  wire \mul_b[16]_alias ;
  wire \mul_b[1]_alias ;
  wire \mul_b[2]_alias ;
  wire \mul_b[3]_alias ;
  wire \mul_b[4]_alias ;
  wire \mul_b[5]_alias ;
  wire \mul_b[6]_alias ;
  wire \mul_b[7]_alias ;
  wire \mul_b[8]_alias ;
  wire \mul_b[9]_alias ;
  wire [16:0]nat_e_q;
  wire o_zero;
  wire [28:4]on_s20;
  wire [24:0]out;
  wire \out_e_q[0]_i_1_n_0 ;
  wire \out_e_q[0]_i_2_n_0 ;
  wire \out_e_q[0]_i_3_n_0 ;
  wire \out_e_q[0]_i_4_n_0 ;
  wire \out_e_q[10]_i_1_n_0 ;
  wire \out_e_q[10]_i_2_n_0 ;
  wire \out_e_q[10]_i_3_n_0 ;
  wire \out_e_q[11]_i_1_n_0 ;
  wire \out_e_q[11]_i_2_n_0 ;
  wire \out_e_q[11]_i_3_n_0 ;
  wire \out_e_q[12]_i_1_n_0 ;
  wire \out_e_q[12]_i_2_n_0 ;
  wire \out_e_q[12]_i_3_n_0 ;
  wire \out_e_q[13]_i_1_n_0 ;
  wire \out_e_q[14]_i_1_n_0 ;
  wire \out_e_q[14]_i_2_n_0 ;
  wire \out_e_q[15]_i_1_n_0 ;
  wire \out_e_q[15]_i_2_n_0 ;
  wire \out_e_q[16]_i_1_n_0 ;
  wire \out_e_q[1]_i_1_n_0 ;
  wire \out_e_q[1]_i_2_n_0 ;
  wire \out_e_q[1]_i_3_n_0 ;
  wire \out_e_q[1]_i_4_n_0 ;
  wire \out_e_q[1]_i_5_n_0 ;
  wire \out_e_q[1]_i_6_n_0 ;
  wire \out_e_q[2]_i_1_n_0 ;
  wire \out_e_q[2]_i_2_n_0 ;
  wire \out_e_q[2]_i_3_n_0 ;
  wire \out_e_q[3]_i_1_n_0 ;
  wire \out_e_q[3]_i_2_n_0 ;
  wire \out_e_q[3]_i_3_n_0 ;
  wire \out_e_q[4]_i_1_n_0 ;
  wire \out_e_q[4]_i_2_n_0 ;
  wire \out_e_q[5]_i_1_n_0 ;
  wire \out_e_q[5]_i_2_n_0 ;
  wire \out_e_q[6]_i_1_n_0 ;
  wire \out_e_q[6]_i_2_n_0 ;
  wire \out_e_q[7]_i_1_n_0 ;
  wire \out_e_q[7]_i_2_n_0 ;
  wire \out_e_q[8]_i_1_n_0 ;
  wire \out_e_q[8]_i_2_n_0 ;
  wire \out_e_q[9]_i_1_n_0 ;
  wire \out_e_q[9]_i_2_n_0 ;
  wire [3:0]\out_e_q_reg[11]_0 ;
  wire [3:0]\out_e_q_reg[15]_0 ;
  wire [3:0]\out_e_q_reg[7]_0 ;
  wire [4:0]out_kdiff1;
  wire out_l0;
  wire out_l00;
  wire out_l1;
  wire out_last_o;
  wire out_m0;
  wire out_m0_reg_0;
  wire [15:0]out_m16_1;
  (* MAX_FANOUT = "8" *) (* RTL_MAX_FANOUT = "found" *) wire out_sel_q;
  (* MAX_FANOUT = "8" *) (* RTL_MAX_FANOUT = "found" *) wire out_sel_q_reg_rep_n_0;
  wire out_v0;
  wire out_v1;
  wire out_vld_i0;
  wire out_vld_o;
  wire out_zero1;
  wire out_zero10;
  wire p_0_in__0;
  wire [7:0]rom_addr;
  wire rom_k_q0;
  wire \rom_k_q[3]_i_5_n_0 ;
  wire \rom_k_q[3]_i_6_n_0 ;
  wire \rom_k_q[3]_i_7_n_0 ;
  wire [5:0]rom_k_q_reg;
  wire [7:0]\rom_k_q_reg[5]_0 ;
  wire [1:0]rom_mf_q_reg_0;
  wire [19:0]rom_mf_q_reg__0;
  wire rom_mf_q_reg_i_1_n_0;
  wire rom_mf_q_reg_i_2_n_0;
  wire rom_mf_q_reg_i_4_n_0;
  wire \s20[11]_i_2_n_0 ;
  wire \s20[11]_i_3_n_0 ;
  wire \s20[11]_i_4_n_0 ;
  wire \s20[11]_i_5_n_0 ;
  wire \s20[15]_i_2_n_0 ;
  wire \s20[15]_i_3_n_0 ;
  wire \s20[15]_i_4_n_0 ;
  wire \s20[15]_i_5_n_0 ;
  wire \s20[19]_i_2_n_0 ;
  wire \s20[19]_i_3_n_0 ;
  wire \s20[19]_i_4_n_0 ;
  wire \s20[19]_i_5_n_0 ;
  wire \s20[23]_i_5_n_0 ;
  wire \s20[3]_i_2_n_0 ;
  wire \s20[3]_i_3_n_0 ;
  wire \s20[3]_i_4_n_0 ;
  wire \s20[3]_i_5_n_0 ;
  wire \s20[7]_i_2_n_0 ;
  wire \s20[7]_i_3_n_0 ;
  wire \s20[7]_i_4_n_0 ;
  wire \s20[7]_i_5_n_0 ;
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
  wire \s20_reg[27]_i_1_n_0 ;
  wire \s20_reg[27]_i_1_n_4 ;
  wire \s20_reg[27]_i_1_n_5 ;
  wire \s20_reg[27]_i_1_n_6 ;
  wire \s20_reg[27]_i_1_n_7 ;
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
  wire [7:0]s_axis_tdata;
  wire s_axis_tuser;
  wire s_axis_tvalid;
  wire \s_q[16]_i_3_n_0 ;
  wire \s_q[16]_i_4_n_0 ;
  wire [28:21]s_sh;
  (* RTL_KEEP = "true" *) wire [28:0]s_st1;
  (* RTL_KEEP = "true" *) wire [28:0]s_st2;
  wire t_b2;
  wire \t_b2[0]_i_1_n_0 ;
  wire \t_b2[0]_i_2_n_0 ;
  wire \t_b2[0]_i_3_n_0 ;
  wire \t_b2[0]_i_4_n_0 ;
  wire \t_b2[10]_i_1_n_0 ;
  wire \t_b2[10]_i_2_n_0 ;
  wire \t_b2[11]_i_1_n_0 ;
  wire \t_b2[11]_i_2_n_0 ;
  wire \t_b2[12]_i_1_n_0 ;
  wire \t_b2[12]_i_2_n_0 ;
  wire \t_b2[13]_i_1_n_0 ;
  wire \t_b2[13]_i_2_n_0 ;
  wire \t_b2[13]_i_3_n_0 ;
  wire \t_b2[14]_i_1_n_0 ;
  wire \t_b2[14]_i_2_n_0 ;
  wire \t_b2[14]_i_3_n_0 ;
  wire \t_b2[14]_i_4_n_0 ;
  wire \t_b2[15]_i_1_n_0 ;
  wire \t_b2[15]_i_2_n_0 ;
  wire \t_b2[16]_i_1_n_0 ;
  wire \t_b2[16]_i_2_n_0 ;
  wire \t_b2[16]_i_3_n_0 ;
  wire \t_b2[17]_i_1_n_0 ;
  wire \t_b2[18]_i_1_n_0 ;
  wire \t_b2[18]_i_2_n_0 ;
  wire \t_b2[19]_i_2_n_0 ;
  wire \t_b2[1]_i_1_n_0 ;
  wire \t_b2[1]_i_2_n_0 ;
  wire \t_b2[1]_i_3_n_0 ;
  wire \t_b2[1]_i_4_n_0 ;
  wire \t_b2[1]_i_5_n_0 ;
  wire \t_b2[20]_i_1_n_0 ;
  wire \t_b2[2]_i_1_n_0 ;
  wire \t_b2[2]_i_2_n_0 ;
  wire \t_b2[2]_i_3_n_0 ;
  wire \t_b2[3]_i_1_n_0 ;
  wire \t_b2[3]_i_2_n_0 ;
  wire \t_b2[3]_i_3_n_0 ;
  wire \t_b2[4]_i_1_n_0 ;
  wire \t_b2[4]_i_2_n_0 ;
  wire \t_b2[4]_i_3_n_0 ;
  wire \t_b2[5]_i_1_n_0 ;
  wire \t_b2[5]_i_2_n_0 ;
  wire \t_b2[5]_i_3_n_0 ;
  wire \t_b2[6]_i_1_n_0 ;
  wire \t_b2[6]_i_2_n_0 ;
  wire \t_b2[6]_i_3_n_0 ;
  wire \t_b2[7]_i_1_n_0 ;
  wire \t_b2[7]_i_2_n_0 ;
  wire \t_b2[7]_i_3_n_0 ;
  wire \t_b2[8]_i_1_n_0 ;
  wire \t_b2[8]_i_2_n_0 ;
  wire \t_b2[9]_i_1_n_0 ;
  wire \t_b2[9]_i_2_n_0 ;
  wire \t_b2_reg_n_0_[0] ;
  wire \t_b2_reg_n_0_[10] ;
  wire \t_b2_reg_n_0_[11] ;
  wire \t_b2_reg_n_0_[12] ;
  wire \t_b2_reg_n_0_[13] ;
  wire \t_b2_reg_n_0_[14] ;
  wire \t_b2_reg_n_0_[15] ;
  wire \t_b2_reg_n_0_[16] ;
  wire \t_b2_reg_n_0_[17] ;
  wire \t_b2_reg_n_0_[18] ;
  wire \t_b2_reg_n_0_[19] ;
  wire \t_b2_reg_n_0_[1] ;
  wire \t_b2_reg_n_0_[20] ;
  wire \t_b2_reg_n_0_[2] ;
  wire \t_b2_reg_n_0_[3] ;
  wire \t_b2_reg_n_0_[4] ;
  wire \t_b2_reg_n_0_[5] ;
  wire \t_b2_reg_n_0_[6] ;
  wire \t_b2_reg_n_0_[7] ;
  wire \t_b2_reg_n_0_[8] ;
  wire \t_b2_reg_n_0_[9] ;
  wire u_nat_rom_n_0;
  wire u_nat_rom_n_1;
  wire u_nat_rom_n_2;
  wire u_nat_rom_n_3;
  wire u_nat_rom_n_4;
  wire [4:0]up71_out;
  wire [5:5]up71_out__0;
  wire up_zero;
  wire v1;
  wire v_a;
  wire v_b;
  wire v_b2;
  wire [2:0]\NLW_acc_reg[0]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_acc_reg[12]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_acc_reg[16]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_acc_reg[20]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_acc_reg[24]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_acc_reg[24]_i_1_O_UNCONNECTED ;
  wire [2:0]\NLW_acc_reg[4]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_acc_reg[8]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_dn_b_reg[3]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_dn_b_reg[4]_i_1_CO_UNCONNECTED ;
  wire [3:2]\NLW_dn_b_reg[4]_i_1_O_UNCONNECTED ;
  wire [2:0]\NLW_ds_b_reg[3]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_ds_b_reg[4]_i_2_CO_UNCONNECTED ;
  wire [3:2]\NLW_ds_b_reg[4]_i_2_O_UNCONNECTED ;
  wire [15:2]NLW_rom_mf_q_reg_DOBDO_UNCONNECTED;
  wire [1:0]NLW_rom_mf_q_reg_DOPBDOP_UNCONNECTED;
  wire [2:0]\NLW_s20_reg[11]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_s20_reg[15]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_s20_reg[19]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_s20_reg[23]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_s20_reg[27]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_s20_reg[28]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_s20_reg[28]_i_1_O_UNCONNECTED ;
  wire [2:0]\NLW_s20_reg[3]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_s20_reg[7]_i_1_CO_UNCONNECTED ;

  assign \c1[0]_i_1_psdsp_n_alias  = \c1[0]_i_1_psdsp_n ;
  assign \c1[10]_i_1_psdsp_n_alias  = \c1[10]_i_1_psdsp_n ;
  assign \c1[11]_i_1_psdsp_n_alias  = \c1[11]_i_1_psdsp_n ;
  assign \c1[12]_i_1_psdsp_n_alias  = \c1[12]_i_1_psdsp_n ;
  assign \c1[13]_i_1_psdsp_n_alias  = \c1[13]_i_1_psdsp_n ;
  assign \c1[14]_i_1_psdsp_n_alias  = \c1[14]_i_1_psdsp_n ;
  assign \c1[15]_i_1_psdsp_n_alias  = \c1[15]_i_1_psdsp_n ;
  assign \c1[16]_i_1_psdsp_n_alias  = \c1[16]_i_1_psdsp_n ;
  assign \c1[1]_i_1_psdsp_n_alias  = \c1[1]_i_1_psdsp_n ;
  assign \c1[2]_i_1_psdsp_n_alias  = \c1[2]_i_1_psdsp_n ;
  assign \c1[3]_i_1_psdsp_n_alias  = \c1[3]_i_1_psdsp_n ;
  assign \c1[4]_i_1_psdsp_n_alias  = \c1[4]_i_1_psdsp_n ;
  assign \c1[5]_i_1_psdsp_n_alias  = \c1[5]_i_1_psdsp_n ;
  assign \c1[6]_i_1_psdsp_n_alias  = \c1[6]_i_1_psdsp_n ;
  assign \c1[7]_i_1_psdsp_n_alias  = \c1[7]_i_1_psdsp_n ;
  assign \c1[8]_i_1_psdsp_n_alias  = \c1[8]_i_1_psdsp_n ;
  assign \c1[9]_i_1_psdsp_n_alias  = \c1[9]_i_1_psdsp_n ;
  LUT6 #(
    .INIT(64'hFFFFFFFFAAAAAAAE)) 
    \FSM_onehot_state[6]_i_5 
       (.I0(E),
        .I1(Q[2]),
        .I2(v_b2),
        .I3(v_b),
        .I4(v_a),
        .I5(Q[1]),
        .O(\FSM_onehot_state_reg[5] ));
  LUT5 #(
    .INIT(32'h407FBF80)) 
    \acc[0]_i_10 
       (.I0(nat_e_q[0]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[0]),
        .I4(out[0]),
        .O(\acc[0]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'hBF80)) 
    \acc[0]_i_3 
       (.I0(nat_e_q[3]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[3]),
        .O(in[3]));
  LUT4 #(
    .INIT(16'hBF80)) 
    \acc[0]_i_4 
       (.I0(nat_e_q[2]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[2]),
        .O(in[2]));
  LUT4 #(
    .INIT(16'hBF80)) 
    \acc[0]_i_5 
       (.I0(nat_e_q[1]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[1]),
        .O(in[1]));
  LUT4 #(
    .INIT(16'hBF80)) 
    \acc[0]_i_6 
       (.I0(nat_e_q[0]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[0]),
        .O(in[0]));
  LUT5 #(
    .INIT(32'h407FBF80)) 
    \acc[0]_i_7 
       (.I0(nat_e_q[3]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[3]),
        .I4(out[3]),
        .O(\acc[0]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h407FBF80)) 
    \acc[0]_i_8 
       (.I0(nat_e_q[2]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[2]),
        .I4(out[2]),
        .O(\acc[0]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'h407FBF80)) 
    \acc[0]_i_9 
       (.I0(nat_e_q[1]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[1]),
        .I4(out[1]),
        .O(\acc[0]_i_9_n_0 ));
  LUT4 #(
    .INIT(16'hBF80)) 
    \acc[12]_i_2 
       (.I0(nat_e_q[15]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[15]),
        .O(in[15]));
  LUT4 #(
    .INIT(16'hBF80)) 
    \acc[12]_i_3 
       (.I0(nat_e_q[14]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[14]),
        .O(in[14]));
  LUT4 #(
    .INIT(16'hBF80)) 
    \acc[12]_i_4 
       (.I0(nat_e_q[13]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[13]),
        .O(in[13]));
  LUT4 #(
    .INIT(16'hBF80)) 
    \acc[12]_i_5 
       (.I0(nat_e_q[12]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[12]),
        .O(in[12]));
  LUT5 #(
    .INIT(32'h407FBF80)) 
    \acc[12]_i_6 
       (.I0(nat_e_q[15]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[15]),
        .I4(out[15]),
        .O(\acc[12]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h407FBF80)) 
    \acc[12]_i_7 
       (.I0(nat_e_q[14]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[14]),
        .I4(out[14]),
        .O(\acc[12]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h407FBF80)) 
    \acc[12]_i_8 
       (.I0(nat_e_q[13]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[13]),
        .I4(out[13]),
        .O(\acc[12]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'h407FBF80)) 
    \acc[12]_i_9 
       (.I0(nat_e_q[12]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[12]),
        .I4(out[12]),
        .O(\acc[12]_i_9_n_0 ));
  LUT4 #(
    .INIT(16'hBF80)) 
    \acc[16]_i_2 
       (.I0(nat_e_q[16]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[16]),
        .O(in[16]));
  LUT5 #(
    .INIT(32'h407FBF80)) 
    \acc[16]_i_3 
       (.I0(nat_e_q[16]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[16]),
        .I4(out[16]),
        .O(\acc[16]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hBF80)) 
    \acc[4]_i_2 
       (.I0(nat_e_q[7]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[7]),
        .O(in[7]));
  LUT4 #(
    .INIT(16'hBF80)) 
    \acc[4]_i_3 
       (.I0(nat_e_q[6]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[6]),
        .O(in[6]));
  LUT4 #(
    .INIT(16'hBF80)) 
    \acc[4]_i_4 
       (.I0(nat_e_q[5]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[5]),
        .O(in[5]));
  LUT4 #(
    .INIT(16'hBF80)) 
    \acc[4]_i_5 
       (.I0(nat_e_q[4]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[4]),
        .O(in[4]));
  LUT5 #(
    .INIT(32'h407FBF80)) 
    \acc[4]_i_6 
       (.I0(nat_e_q[7]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[7]),
        .I4(out[7]),
        .O(\acc[4]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h407FBF80)) 
    \acc[4]_i_7 
       (.I0(nat_e_q[6]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[6]),
        .I4(out[6]),
        .O(\acc[4]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h407FBF80)) 
    \acc[4]_i_8 
       (.I0(nat_e_q[5]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[5]),
        .I4(out[5]),
        .O(\acc[4]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'h407FBF80)) 
    \acc[4]_i_9 
       (.I0(nat_e_q[4]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[4]),
        .I4(out[4]),
        .O(\acc[4]_i_9_n_0 ));
  LUT4 #(
    .INIT(16'hBF80)) 
    \acc[8]_i_2 
       (.I0(nat_e_q[11]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[11]),
        .O(in[11]));
  LUT4 #(
    .INIT(16'hBF80)) 
    \acc[8]_i_3 
       (.I0(nat_e_q[10]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[10]),
        .O(in[10]));
  LUT4 #(
    .INIT(16'hBF80)) 
    \acc[8]_i_4 
       (.I0(nat_e_q[9]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[9]),
        .O(in[9]));
  LUT4 #(
    .INIT(16'hBF80)) 
    \acc[8]_i_5 
       (.I0(nat_e_q[8]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[8]),
        .O(in[8]));
  LUT5 #(
    .INIT(32'h407FBF80)) 
    \acc[8]_i_6 
       (.I0(nat_e_q[11]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[11]),
        .I4(out[11]),
        .O(\acc[8]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h407FBF80)) 
    \acc[8]_i_7 
       (.I0(nat_e_q[10]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[10]),
        .I4(out[10]),
        .O(\acc[8]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h407FBF80)) 
    \acc[8]_i_8 
       (.I0(nat_e_q[9]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[9]),
        .I4(out[9]),
        .O(\acc[8]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'h407FBF80)) 
    \acc[8]_i_9 
       (.I0(nat_e_q[8]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[8]),
        .I4(out[8]),
        .O(\acc[8]_i_9_n_0 ));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \acc_reg[0]_i_2 
       (.CI(1'b0),
        .CO({\acc_reg[0]_i_2_n_0 ,\NLW_acc_reg[0]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(in[3:0]),
        .O(O),
        .S({\acc[0]_i_7_n_0 ,\acc[0]_i_8_n_0 ,\acc[0]_i_9_n_0 ,\acc[0]_i_10_n_0 }));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \acc_reg[12]_i_1 
       (.CI(\acc_reg[8]_i_1_n_0 ),
        .CO({\acc_reg[12]_i_1_n_0 ,\NLW_acc_reg[12]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(in[15:12]),
        .O(\out_e_q_reg[15]_0 ),
        .S({\acc[12]_i_6_n_0 ,\acc[12]_i_7_n_0 ,\acc[12]_i_8_n_0 ,\acc[12]_i_9_n_0 }));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \acc_reg[16]_i_1 
       (.CI(\acc_reg[12]_i_1_n_0 ),
        .CO({\acc_reg[16]_i_1_n_0 ,\NLW_acc_reg[16]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,in[16]}),
        .O(\acc_reg[19] ),
        .S({out[19:17],\acc[16]_i_3_n_0 }));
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
        .DI(in[7:4]),
        .O(\out_e_q_reg[7]_0 ),
        .S({\acc[4]_i_6_n_0 ,\acc[4]_i_7_n_0 ,\acc[4]_i_8_n_0 ,\acc[4]_i_9_n_0 }));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \acc_reg[8]_i_1 
       (.CI(\acc_reg[4]_i_1_n_0 ),
        .CO({\acc_reg[8]_i_1_n_0 ,\NLW_acc_reg[8]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(in[11:8]),
        .O(\out_e_q_reg[11]_0 ),
        .S({\acc[8]_i_6_n_0 ,\acc[8]_i_7_n_0 ,\acc[8]_i_8_n_0 ,\acc[8]_i_9_n_0 }));
  LUT6 #(
    .INIT(64'hBF80FFFFBF800000)) 
    \c1[0]_i_1 
       (.I0(nat_e_q[0]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[0]),
        .I4(Q[0]),
        .I5(\c1_reg[16] [0]),
        .O(D[0]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \c1[0]_i_1_psdsp 
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(\mul_b[0]_alias ),
        .Q(\c1[0]_i_1_psdsp_n ),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hBF80FFFFBF800000)) 
    \c1[10]_i_1 
       (.I0(nat_e_q[10]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[10]),
        .I4(Q[0]),
        .I5(\c1_reg[16] [10]),
        .O(D[10]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \c1[10]_i_1_psdsp 
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(\mul_b[10]_alias ),
        .Q(\c1[10]_i_1_psdsp_n ),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hBF80FFFFBF800000)) 
    \c1[11]_i_1 
       (.I0(nat_e_q[11]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[11]),
        .I4(Q[0]),
        .I5(\c1_reg[16] [11]),
        .O(D[11]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \c1[11]_i_1_psdsp 
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(\mul_b[11]_alias ),
        .Q(\c1[11]_i_1_psdsp_n ),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hBF80FFFFBF800000)) 
    \c1[12]_i_1 
       (.I0(nat_e_q[12]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[12]),
        .I4(Q[0]),
        .I5(\c1_reg[16] [12]),
        .O(D[12]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \c1[12]_i_1_psdsp 
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(\mul_b[12]_alias ),
        .Q(\c1[12]_i_1_psdsp_n ),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hBF80FFFFBF800000)) 
    \c1[13]_i_1 
       (.I0(nat_e_q[13]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[13]),
        .I4(Q[0]),
        .I5(\c1_reg[16] [13]),
        .O(D[13]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \c1[13]_i_1_psdsp 
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(\mul_b[13]_alias ),
        .Q(\c1[13]_i_1_psdsp_n ),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hBF80FFFFBF800000)) 
    \c1[14]_i_1 
       (.I0(nat_e_q[14]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[14]),
        .I4(Q[0]),
        .I5(\c1_reg[16] [14]),
        .O(D[14]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \c1[14]_i_1_psdsp 
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(\mul_b[14]_alias ),
        .Q(\c1[14]_i_1_psdsp_n ),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hBF80FFFFBF800000)) 
    \c1[15]_i_1 
       (.I0(nat_e_q[15]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[15]),
        .I4(Q[0]),
        .I5(\c1_reg[16] [15]),
        .O(D[15]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \c1[15]_i_1_psdsp 
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(\mul_b[15]_alias ),
        .Q(\c1[15]_i_1_psdsp_n ),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hBF80FFFFBF800000)) 
    \c1[16]_i_1 
       (.I0(nat_e_q[16]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[16]),
        .I4(Q[0]),
        .I5(\c1_reg[16] [16]),
        .O(D[16]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \c1[16]_i_1_psdsp 
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(\mul_b[16]_alias ),
        .Q(\c1[16]_i_1_psdsp_n ),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hBF80FFFFBF800000)) 
    \c1[1]_i_1 
       (.I0(nat_e_q[1]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[1]),
        .I4(Q[0]),
        .I5(\c1_reg[16] [1]),
        .O(D[1]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \c1[1]_i_1_psdsp 
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(\mul_b[1]_alias ),
        .Q(\c1[1]_i_1_psdsp_n ),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hBF80FFFFBF800000)) 
    \c1[2]_i_1 
       (.I0(nat_e_q[2]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[2]),
        .I4(Q[0]),
        .I5(\c1_reg[16] [2]),
        .O(D[2]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \c1[2]_i_1_psdsp 
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(\mul_b[2]_alias ),
        .Q(\c1[2]_i_1_psdsp_n ),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hBF80FFFFBF800000)) 
    \c1[3]_i_1 
       (.I0(nat_e_q[3]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[3]),
        .I4(Q[0]),
        .I5(\c1_reg[16] [3]),
        .O(D[3]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \c1[3]_i_1_psdsp 
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(\mul_b[3]_alias ),
        .Q(\c1[3]_i_1_psdsp_n ),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hBF80FFFFBF800000)) 
    \c1[4]_i_1 
       (.I0(nat_e_q[4]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[4]),
        .I4(Q[0]),
        .I5(\c1_reg[16] [4]),
        .O(D[4]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \c1[4]_i_1_psdsp 
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(\mul_b[4]_alias ),
        .Q(\c1[4]_i_1_psdsp_n ),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hBF80FFFFBF800000)) 
    \c1[5]_i_1 
       (.I0(nat_e_q[5]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[5]),
        .I4(Q[0]),
        .I5(\c1_reg[16] [5]),
        .O(D[5]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \c1[5]_i_1_psdsp 
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(\mul_b[5]_alias ),
        .Q(\c1[5]_i_1_psdsp_n ),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hBF80FFFFBF800000)) 
    \c1[6]_i_1 
       (.I0(nat_e_q[6]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[6]),
        .I4(Q[0]),
        .I5(\c1_reg[16] [6]),
        .O(D[6]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \c1[6]_i_1_psdsp 
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(\mul_b[6]_alias ),
        .Q(\c1[6]_i_1_psdsp_n ),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hBF80FFFFBF800000)) 
    \c1[7]_i_1 
       (.I0(nat_e_q[7]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[7]),
        .I4(Q[0]),
        .I5(\c1_reg[16] [7]),
        .O(D[7]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \c1[7]_i_1_psdsp 
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(\mul_b[7]_alias ),
        .Q(\c1[7]_i_1_psdsp_n ),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hBF80FFFFBF800000)) 
    \c1[8]_i_1 
       (.I0(nat_e_q[8]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[8]),
        .I4(Q[0]),
        .I5(\c1_reg[16] [8]),
        .O(D[8]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \c1[8]_i_1_psdsp 
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(\mul_b[8]_alias ),
        .Q(\c1[8]_i_1_psdsp_n ),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hBF80FFFFBF800000)) 
    \c1[9]_i_1 
       (.I0(nat_e_q[9]),
        .I1(rom_mf_q_reg_0[1]),
        .I2(rom_mf_q_reg_0[0]),
        .I3(exp_e_q[9]),
        .I4(Q[0]),
        .I5(\c1_reg[16] [9]),
        .O(D[9]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \c1[9]_i_1_psdsp 
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(\mul_b[9]_alias ),
        .Q(\c1[9]_i_1_psdsp_n ),
        .R(\<const0>_alias ));
  LUT2 #(
    .INIT(4'h9)) 
    \dn_b[3]_i_2 
       (.I0(k_max[3]),
        .I1(rom_k_q_reg[3]),
        .O(\dn_b[3]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dn_b[3]_i_3 
       (.I0(k_max[2]),
        .I1(rom_k_q_reg[2]),
        .O(\dn_b[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dn_b[3]_i_4 
       (.I0(k_max[1]),
        .I1(rom_k_q_reg[1]),
        .O(\dn_b[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dn_b[3]_i_5 
       (.I0(k_max[0]),
        .I1(rom_k_q_reg[0]),
        .O(\dn_b[3]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dn_b[4]_i_2 
       (.I0(k_max[5]),
        .I1(rom_k_q_reg[5]),
        .O(\dn_b[4]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dn_b[4]_i_3 
       (.I0(k_max[4]),
        .I1(rom_k_q_reg[4]),
        .O(\dn_b[4]_i_3_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \dn_b_reg[0] 
       (.C(clk),
        .CE(v_a),
        .D(kdiff70_out[0]),
        .Q(\dn_b_reg_n_0_[0] ),
        .R(dn_b));
  (* direct_reset = "no" *) 
  FDRE \dn_b_reg[1] 
       (.C(clk),
        .CE(v_a),
        .D(kdiff70_out[1]),
        .Q(\dn_b_reg_n_0_[1] ),
        .R(dn_b));
  (* direct_reset = "no" *) 
  FDRE \dn_b_reg[2] 
       (.C(clk),
        .CE(v_a),
        .D(kdiff70_out[2]),
        .Q(\dn_b_reg_n_0_[2] ),
        .R(dn_b));
  (* direct_reset = "no" *) 
  FDRE \dn_b_reg[3] 
       (.C(clk),
        .CE(v_a),
        .D(kdiff70_out[3]),
        .Q(\dn_b_reg_n_0_[3] ),
        .R(dn_b));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \dn_b_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\dn_b_reg[3]_i_1_n_0 ,\NLW_dn_b_reg[3]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b1),
        .DI(k_max[3:0]),
        .O(kdiff70_out[3:0]),
        .S({\dn_b[3]_i_2_n_0 ,\dn_b[3]_i_3_n_0 ,\dn_b[3]_i_4_n_0 ,\dn_b[3]_i_5_n_0 }));
  (* direct_reset = "no" *) 
  FDRE \dn_b_reg[4] 
       (.C(clk),
        .CE(v_a),
        .D(kdiff70_out[4]),
        .Q(\dn_b_reg_n_0_[4] ),
        .R(dn_b));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \dn_b_reg[4]_i_1 
       (.CI(\dn_b_reg[3]_i_1_n_0 ),
        .CO(\NLW_dn_b_reg[4]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,k_max[4]}),
        .O({\NLW_dn_b_reg[4]_i_1_O_UNCONNECTED [3:2],kdiff70_out__0,kdiff70_out[4]}),
        .S({1'b0,1'b0,\dn_b[4]_i_2_n_0 ,\dn_b[4]_i_3_n_0 }));
  LUT5 #(
    .INIT(32'h10510000)) 
    dn_zero_b_i_1
       (.I0(first_a),
        .I1(k_max[5]),
        .I2(rom_k_q_reg[5]),
        .I3(\k_max[5]_i_2_n_0 ),
        .I4(dn_zero),
        .O(dn_zero_b_i_1_n_0));
  LUT6 #(
    .INIT(64'hFFFEEEEEAAAAAAAA)) 
    dn_zero_b_i_2
       (.I0(kdiff70_out__0),
        .I1(kdiff70_out[3]),
        .I2(kdiff70_out[1]),
        .I3(kdiff70_out[0]),
        .I4(kdiff70_out[2]),
        .I5(kdiff70_out[4]),
        .O(dn_zero));
  FDRE dn_zero_b_reg
       (.C(clk),
        .CE(v_a),
        .D(dn_zero_b_i_1_n_0),
        .Q(dn_zero_b),
        .R(1'b0));
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b2_reg[0]" *) 
  FDRE \ds_b2_reg[0] 
       (.C(clk),
        .CE(v_b),
        .D(\ds_b_reg_n_0_[0] ),
        .Q(ds_b2[0]),
        .R(1'b0));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b2_reg[0]" *) 
  FDRE \ds_b2_reg[0]_rep 
       (.C(clk),
        .CE(v_b),
        .D(\ds_b_reg_n_0_[0] ),
        .Q(\ds_b2_reg[0]_rep_n_0 ),
        .R(1'b0));
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b2_reg[1]" *) 
  FDRE \ds_b2_reg[1] 
       (.C(clk),
        .CE(v_b),
        .D(\ds_b_reg_n_0_[1] ),
        .Q(ds_b2[1]),
        .R(1'b0));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b2_reg[1]" *) 
  FDRE \ds_b2_reg[1]_rep 
       (.C(clk),
        .CE(v_b),
        .D(\ds_b_reg_n_0_[1] ),
        .Q(\ds_b2_reg[1]_rep_n_0 ),
        .R(1'b0));
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b2_reg[2]" *) 
  FDRE \ds_b2_reg[2] 
       (.C(clk),
        .CE(v_b),
        .D(\ds_b_reg_n_0_[2] ),
        .Q(ds_b2[2]),
        .R(1'b0));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b2_reg[2]" *) 
  FDRE \ds_b2_reg[2]_rep 
       (.C(clk),
        .CE(v_b),
        .D(\ds_b_reg_n_0_[2] ),
        .Q(\ds_b2_reg[2]_rep_n_0 ),
        .R(1'b0));
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b2_reg[3]" *) 
  FDRE \ds_b2_reg[3] 
       (.C(clk),
        .CE(v_b),
        .D(\ds_b_reg_n_0_[3] ),
        .Q(ds_b2[3]),
        .R(1'b0));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b2_reg[3]" *) 
  FDRE \ds_b2_reg[3]_rep 
       (.C(clk),
        .CE(v_b),
        .D(\ds_b_reg_n_0_[3] ),
        .Q(\ds_b2_reg[3]_rep_n_0 ),
        .R(1'b0));
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b2_reg[4]" *) 
  FDRE \ds_b2_reg[4] 
       (.C(clk),
        .CE(v_b),
        .D(\ds_b_reg_n_0_[4] ),
        .Q(ds_b2[4]),
        .R(1'b0));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b2_reg[4]" *) 
  FDRE \ds_b2_reg[4]_rep 
       (.C(clk),
        .CE(v_b),
        .D(\ds_b_reg_n_0_[4] ),
        .Q(\ds_b2_reg[4]_rep_n_0 ),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h9)) 
    \ds_b[3]_i_2 
       (.I0(rom_k_q_reg[3]),
        .I1(k_max[3]),
        .O(\ds_b[3]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \ds_b[3]_i_3 
       (.I0(rom_k_q_reg[2]),
        .I1(k_max[2]),
        .O(\ds_b[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \ds_b[3]_i_4 
       (.I0(rom_k_q_reg[1]),
        .I1(k_max[1]),
        .O(\ds_b[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \ds_b[3]_i_5 
       (.I0(rom_k_q_reg[0]),
        .I1(k_max[0]),
        .O(\ds_b[3]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'h10510000)) 
    \ds_b[4]_i_1 
       (.I0(first_a),
        .I1(k_max[5]),
        .I2(rom_k_q_reg[5]),
        .I3(\k_max[5]_i_2_n_0 ),
        .I4(v_a),
        .O(\ds_b[4]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \ds_b[4]_i_3 
       (.I0(rom_k_q_reg[5]),
        .I1(k_max[5]),
        .O(\ds_b[4]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \ds_b[4]_i_4 
       (.I0(rom_k_q_reg[4]),
        .I1(k_max[4]),
        .O(\ds_b[4]_i_4_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[0] 
       (.C(clk),
        .CE(v_a),
        .D(up71_out[0]),
        .Q(\ds_b_reg_n_0_[0] ),
        .R(\ds_b[4]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[1] 
       (.C(clk),
        .CE(v_a),
        .D(up71_out[1]),
        .Q(\ds_b_reg_n_0_[1] ),
        .R(\ds_b[4]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[2] 
       (.C(clk),
        .CE(v_a),
        .D(up71_out[2]),
        .Q(\ds_b_reg_n_0_[2] ),
        .R(\ds_b[4]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[3] 
       (.C(clk),
        .CE(v_a),
        .D(up71_out[3]),
        .Q(\ds_b_reg_n_0_[3] ),
        .R(\ds_b[4]_i_1_n_0 ));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \ds_b_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\ds_b_reg[3]_i_1_n_0 ,\NLW_ds_b_reg[3]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b1),
        .DI(rom_k_q_reg[3:0]),
        .O(up71_out[3:0]),
        .S({\ds_b[3]_i_2_n_0 ,\ds_b[3]_i_3_n_0 ,\ds_b[3]_i_4_n_0 ,\ds_b[3]_i_5_n_0 }));
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[4] 
       (.C(clk),
        .CE(v_a),
        .D(up71_out[4]),
        .Q(\ds_b_reg_n_0_[4] ),
        .R(\ds_b[4]_i_1_n_0 ));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \ds_b_reg[4]_i_2 
       (.CI(\ds_b_reg[3]_i_1_n_0 ),
        .CO(\NLW_ds_b_reg[4]_i_2_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,rom_k_q_reg[4]}),
        .O({\NLW_ds_b_reg[4]_i_2_O_UNCONNECTED [3:2],up71_out__0,up71_out[4]}),
        .S({1'b0,1'b0,\ds_b[4]_i_3_n_0 ,\ds_b[4]_i_4_n_0 }));
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_zero_b2_reg" *) 
  (* RTL_MAX_FANOUT = "found" *) 
  FDRE ds_zero_b2_reg
       (.C(clk),
        .CE(v_b),
        .D(ds_zero_b),
        .Q(ds_zero_b2),
        .R(1'b0));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_zero_b2_reg" *) 
  (* RTL_MAX_FANOUT = "found" *) 
  FDRE ds_zero_b2_reg_rep
       (.C(clk),
        .CE(v_b),
        .D(ds_zero_b),
        .Q(ds_zero_b2_reg_rep_n_0),
        .R(1'b0));
  LUT5 #(
    .INIT(32'hEFAEAAAA)) 
    ds_zero_b_i_1
       (.I0(first_a),
        .I1(k_max[5]),
        .I2(rom_k_q_reg[5]),
        .I3(\k_max[5]_i_2_n_0 ),
        .I4(up_zero),
        .O(ds_zero_b0));
  LUT6 #(
    .INIT(64'hEEEAAAAAAAAAAAAA)) 
    ds_zero_b_i_2
       (.I0(up71_out__0),
        .I1(up71_out[4]),
        .I2(up71_out[0]),
        .I3(up71_out[1]),
        .I4(up71_out[2]),
        .I5(up71_out[3]),
        .O(up_zero));
  FDRE ds_zero_b_reg
       (.C(clk),
        .CE(v_a),
        .D(ds_zero_b0),
        .Q(ds_zero_b),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h7FFFFFFF40000000)) 
    first_a_i_1
       (.I0(any_valid),
        .I1(Q[3]),
        .I2(s_axis_tvalid),
        .I3(s_axis_tuser),
        .I4(first_a_reg_0),
        .I5(first_a),
        .O(first_a_i_1_n_0));
  FDRE first_a_reg
       (.C(clk),
        .CE(1'b1),
        .D(first_a_i_1_n_0),
        .Q(first_a),
        .R(1'b0));
  LUT5 #(
    .INIT(32'hFFFF2322)) 
    \g_seed_lut.idx_r[0]_i_1 
       (.I0(\g_seed_lut.idx_r[0]_i_2_n_0 ),
        .I1(\g_seed_lut.idx_r[4]_i_3_n_0 ),
        .I2(\g_seed_lut.idx_r[4]_i_4_n_0 ),
        .I3(\g_seed_lut.idx_r[0]_i_3_n_0 ),
        .I4(\g_seed_lut.idx_r[0]_i_4_n_0 ),
        .O(any_valid_reg_1[0]));
  LUT6 #(
    .INIT(64'hAAAAAAAAF0F0CC00)) 
    \g_seed_lut.idx_r[0]_i_2 
       (.I0(any_valid_reg[15]),
        .I1(any_valid_reg[13]),
        .I2(any_valid_reg[14]),
        .I3(any_valid_reg[18]),
        .I4(any_valid_reg[19]),
        .I5(any_valid_reg[20]),
        .O(\g_seed_lut.idx_r[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAF0CCF000)) 
    \g_seed_lut.idx_r[0]_i_3 
       (.I0(any_valid_reg[12]),
        .I1(any_valid_reg[10]),
        .I2(any_valid_reg[11]),
        .I3(any_valid_reg[16]),
        .I4(acc_sel),
        .I5(any_valid_reg[17]),
        .O(\g_seed_lut.idx_r[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    \g_seed_lut.idx_r[0]_i_4 
       (.I0(any_valid_reg[17]),
        .I1(acc_sel),
        .I2(any_valid_reg[16]),
        .I3(any_valid_reg[23]),
        .I4(any_valid_reg[21]),
        .I5(any_valid_reg[22]),
        .O(\g_seed_lut.idx_r[0]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF2322)) 
    \g_seed_lut.idx_r[1]_i_1 
       (.I0(\g_seed_lut.idx_r[1]_i_2_n_0 ),
        .I1(\g_seed_lut.idx_r[4]_i_3_n_0 ),
        .I2(\g_seed_lut.idx_r[4]_i_4_n_0 ),
        .I3(\g_seed_lut.idx_r[1]_i_3_n_0 ),
        .I4(\g_seed_lut.idx_r[1]_i_4_n_0 ),
        .O(any_valid_reg_1[1]));
  LUT6 #(
    .INIT(64'hAAAAAAAAF0F0CC00)) 
    \g_seed_lut.idx_r[1]_i_2 
       (.I0(acc_sel),
        .I1(any_valid_reg[14]),
        .I2(any_valid_reg[15]),
        .I3(any_valid_reg[18]),
        .I4(any_valid_reg[19]),
        .I5(any_valid_reg[20]),
        .O(\g_seed_lut.idx_r[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAF0CCF000)) 
    \g_seed_lut.idx_r[1]_i_3 
       (.I0(any_valid_reg[13]),
        .I1(any_valid_reg[11]),
        .I2(any_valid_reg[12]),
        .I3(any_valid_reg[16]),
        .I4(acc_sel),
        .I5(any_valid_reg[17]),
        .O(\g_seed_lut.idx_r[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    \g_seed_lut.idx_r[1]_i_4 
       (.I0(any_valid_reg[18]),
        .I1(any_valid_reg[16]),
        .I2(any_valid_reg[17]),
        .I3(any_valid_reg[23]),
        .I4(any_valid_reg[21]),
        .I5(any_valid_reg[22]),
        .O(\g_seed_lut.idx_r[1]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF2322)) 
    \g_seed_lut.idx_r[2]_i_1 
       (.I0(\g_seed_lut.idx_r[2]_i_2_n_0 ),
        .I1(\g_seed_lut.idx_r[4]_i_3_n_0 ),
        .I2(\g_seed_lut.idx_r[4]_i_4_n_0 ),
        .I3(\g_seed_lut.idx_r[2]_i_3_n_0 ),
        .I4(\g_seed_lut.idx_r[2]_i_4_n_0 ),
        .O(any_valid_reg_1[2]));
  LUT6 #(
    .INIT(64'hAAAAAAAAF0F0CC00)) 
    \g_seed_lut.idx_r[2]_i_2 
       (.I0(any_valid_reg[16]),
        .I1(any_valid_reg[15]),
        .I2(acc_sel),
        .I3(any_valid_reg[18]),
        .I4(any_valid_reg[19]),
        .I5(any_valid_reg[20]),
        .O(\g_seed_lut.idx_r[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAF0CCF000)) 
    \g_seed_lut.idx_r[2]_i_3 
       (.I0(any_valid_reg[14]),
        .I1(any_valid_reg[12]),
        .I2(any_valid_reg[13]),
        .I3(any_valid_reg[16]),
        .I4(acc_sel),
        .I5(any_valid_reg[17]),
        .O(\g_seed_lut.idx_r[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    \g_seed_lut.idx_r[2]_i_4 
       (.I0(any_valid_reg[19]),
        .I1(any_valid_reg[17]),
        .I2(any_valid_reg[18]),
        .I3(any_valid_reg[23]),
        .I4(any_valid_reg[21]),
        .I5(any_valid_reg[22]),
        .O(\g_seed_lut.idx_r[2]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF2322)) 
    \g_seed_lut.idx_r[3]_i_1 
       (.I0(\g_seed_lut.idx_r[3]_i_2_n_0 ),
        .I1(\g_seed_lut.idx_r[4]_i_3_n_0 ),
        .I2(\g_seed_lut.idx_r[4]_i_4_n_0 ),
        .I3(\g_seed_lut.idx_r[3]_i_3_n_0 ),
        .I4(\g_seed_lut.idx_r[3]_i_4_n_0 ),
        .O(any_valid_reg_1[3]));
  LUT6 #(
    .INIT(64'hAAAAAAAAF0F0CC00)) 
    \g_seed_lut.idx_r[3]_i_2 
       (.I0(any_valid_reg[17]),
        .I1(acc_sel),
        .I2(any_valid_reg[16]),
        .I3(any_valid_reg[18]),
        .I4(any_valid_reg[19]),
        .I5(any_valid_reg[20]),
        .O(\g_seed_lut.idx_r[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAF0CCF000)) 
    \g_seed_lut.idx_r[3]_i_3 
       (.I0(any_valid_reg[15]),
        .I1(any_valid_reg[13]),
        .I2(any_valid_reg[14]),
        .I3(any_valid_reg[16]),
        .I4(acc_sel),
        .I5(any_valid_reg[17]),
        .O(\g_seed_lut.idx_r[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    \g_seed_lut.idx_r[3]_i_4 
       (.I0(any_valid_reg[20]),
        .I1(any_valid_reg[18]),
        .I2(any_valid_reg[19]),
        .I3(any_valid_reg[23]),
        .I4(any_valid_reg[21]),
        .I5(any_valid_reg[22]),
        .O(\g_seed_lut.idx_r[3]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF2322)) 
    \g_seed_lut.idx_r[4]_i_1 
       (.I0(\g_seed_lut.idx_r[4]_i_2_n_0 ),
        .I1(\g_seed_lut.idx_r[4]_i_3_n_0 ),
        .I2(\g_seed_lut.idx_r[4]_i_4_n_0 ),
        .I3(\g_seed_lut.idx_r[4]_i_5_n_0 ),
        .I4(\g_seed_lut.idx_r[4]_i_6_n_0 ),
        .O(any_valid_reg_1[4]));
  LUT5 #(
    .INIT(32'hF0F0CCA0)) 
    \g_seed_lut.idx_r[4]_i_2 
       (.I0(any_valid_reg[16]),
        .I1(any_valid_reg[17]),
        .I2(any_valid_reg[18]),
        .I3(any_valid_reg[19]),
        .I4(any_valid_reg[20]),
        .O(\g_seed_lut.idx_r[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFEAFFEAAA)) 
    \g_seed_lut.idx_r[4]_i_3 
       (.I0(any_valid_reg[22]),
        .I1(any_valid),
        .I2(on_s20[26]),
        .I3(first_a_reg_0),
        .I4(out[22]),
        .I5(any_valid_reg[23]),
        .O(\g_seed_lut.idx_r[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFEEEFFFFFEEEEEEE)) 
    \g_seed_lut.idx_r[4]_i_4 
       (.I0(any_valid_reg[20]),
        .I1(any_valid_reg[19]),
        .I2(any_valid),
        .I3(on_s20[23]),
        .I4(first_a_reg_0),
        .I5(out[19]),
        .O(\g_seed_lut.idx_r[4]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFF00CAC0)) 
    \g_seed_lut.idx_r[4]_i_5 
       (.I0(any_valid_reg[14]),
        .I1(any_valid_reg[15]),
        .I2(any_valid_reg[16]),
        .I3(acc_sel),
        .I4(any_valid_reg[17]),
        .O(\g_seed_lut.idx_r[4]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hFC0CFA00)) 
    \g_seed_lut.idx_r[4]_i_6 
       (.I0(any_valid_reg[19]),
        .I1(any_valid_reg[20]),
        .I2(any_valid_reg[23]),
        .I3(any_valid_reg[21]),
        .I4(any_valid_reg[22]),
        .O(\g_seed_lut.idx_r[4]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    \g_seed_lut.idx_r[4]_i_7 
       (.I0(any_valid),
        .I1(on_s20[20]),
        .I2(rom_mf_q_reg_0[1]),
        .I3(rom_mf_q_reg_0[0]),
        .I4(out[16]),
        .O(acc_sel));
  LUT5 #(
    .INIT(32'hEEFAEEEA)) 
    \g_seed_lut.idx_r[5]_i_1 
       (.I0(\g_seed_lut.idx_r[5]_i_2_n_0 ),
        .I1(any_valid_reg[22]),
        .I2(any_valid_reg[21]),
        .I3(any_valid_reg[23]),
        .I4(any_valid_reg[20]),
        .O(any_valid_reg_1[5]));
  LUT6 #(
    .INIT(64'h3333000033003022)) 
    \g_seed_lut.idx_r[5]_i_2 
       (.I0(\g_seed_lut.idx_r[5]_i_3_n_0 ),
        .I1(\g_seed_lut.idx_r[4]_i_3_n_0 ),
        .I2(any_valid_reg[17]),
        .I3(any_valid_reg[18]),
        .I4(any_valid_reg[19]),
        .I5(any_valid_reg[20]),
        .O(\g_seed_lut.idx_r[5]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hCCE0)) 
    \g_seed_lut.idx_r[5]_i_3 
       (.I0(any_valid_reg[15]),
        .I1(any_valid_reg[16]),
        .I2(acc_sel),
        .I3(any_valid_reg[17]),
        .O(\g_seed_lut.idx_r[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h1111111100001101)) 
    \g_seed_lut.sh_r[0]_i_1 
       (.I0(any_valid_reg[23]),
        .I1(\g_seed_lut.sh_r[0]_i_2_n_0 ),
        .I2(any_valid_reg[19]),
        .I3(any_valid_reg[20]),
        .I4(any_valid_reg[21]),
        .I5(any_valid_reg[22]),
        .O(any_valid_reg_0[0]));
  LUT6 #(
    .INIT(64'h1101110100001101)) 
    \g_seed_lut.sh_r[0]_i_2 
       (.I0(any_valid_reg[22]),
        .I1(any_valid_reg[18]),
        .I2(any_valid_reg[20]),
        .I3(any_valid_reg[21]),
        .I4(any_valid_reg[16]),
        .I5(any_valid_reg[17]),
        .O(\g_seed_lut.sh_r[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h5050505050505554)) 
    \g_seed_lut.sh_r[1]_i_1 
       (.I0(any_valid_reg[23]),
        .I1(any_valid_reg[17]),
        .I2(\g_seed_lut.sh_r[1]_i_2_n_0 ),
        .I3(any_valid_reg[18]),
        .I4(any_valid_reg[20]),
        .I5(any_valid_reg[19]),
        .O(any_valid_reg_0[1]));
  LUT6 #(
    .INIT(64'hFFFACCFA00FA00FA)) 
    \g_seed_lut.sh_r[1]_i_2 
       (.I0(out[22]),
        .I1(on_s20[26]),
        .I2(out[23]),
        .I3(first_a_reg_0),
        .I4(on_s20[27]),
        .I5(any_valid),
        .O(\g_seed_lut.sh_r[1]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h55555554)) 
    \g_seed_lut.sh_r[2]_i_1 
       (.I0(any_valid_reg[23]),
        .I1(any_valid_reg[21]),
        .I2(any_valid_reg[22]),
        .I3(any_valid_reg[19]),
        .I4(any_valid_reg[20]),
        .O(any_valid_reg_0[2]));
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    \g_seed_lut.sh_r[3]_i_2 
       (.I0(any_valid),
        .I1(on_s20[28]),
        .I2(rom_mf_q_reg_0[1]),
        .I3(rom_mf_q_reg_0[0]),
        .I4(out[24]),
        .O(any_valid_reg[23]));
  LUT5 #(
    .INIT(32'hEFAE0000)) 
    \k_max[5]_i_1 
       (.I0(first_a),
        .I1(k_max[5]),
        .I2(rom_k_q_reg[5]),
        .I3(\k_max[5]_i_2_n_0 ),
        .I4(v_a),
        .O(dn_b));
  LUT5 #(
    .INIT(32'hB2FF00B2)) 
    \k_max[5]_i_2 
       (.I0(\k_max[5]_i_3_n_0 ),
        .I1(k_max[3]),
        .I2(rom_k_q_reg[3]),
        .I3(k_max[4]),
        .I4(rom_k_q_reg[4]),
        .O(\k_max[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h2F02FFFF00002F02)) 
    \k_max[5]_i_3 
       (.I0(rom_k_q_reg[0]),
        .I1(k_max[0]),
        .I2(k_max[1]),
        .I3(rom_k_q_reg[1]),
        .I4(k_max[2]),
        .I5(rom_k_q_reg[2]),
        .O(\k_max[5]_i_3_n_0 ));
  FDRE \k_max_reg[0] 
       (.C(clk),
        .CE(dn_b),
        .D(rom_k_q_reg[0]),
        .Q(k_max[0]),
        .R(1'b0));
  FDRE \k_max_reg[1] 
       (.C(clk),
        .CE(dn_b),
        .D(rom_k_q_reg[1]),
        .Q(k_max[1]),
        .R(1'b0));
  FDRE \k_max_reg[2] 
       (.C(clk),
        .CE(dn_b),
        .D(rom_k_q_reg[2]),
        .Q(k_max[2]),
        .R(1'b0));
  FDRE \k_max_reg[3] 
       (.C(clk),
        .CE(dn_b),
        .D(rom_k_q_reg[3]),
        .Q(k_max[3]),
        .R(1'b0));
  FDRE \k_max_reg[4] 
       (.C(clk),
        .CE(dn_b),
        .D(rom_k_q_reg[4]),
        .Q(k_max[4]),
        .R(1'b0));
  FDRE \k_max_reg[5] 
       (.C(clk),
        .CE(dn_b),
        .D(rom_k_q_reg[5]),
        .Q(k_max[5]),
        .R(1'b0));
  FDRE \m_b_reg[0] 
       (.C(clk),
        .CE(v_a),
        .D(rom_mf_q_reg__0[0]),
        .Q(m_b[0]),
        .R(1'b0));
  FDRE \m_b_reg[10] 
       (.C(clk),
        .CE(v_a),
        .D(rom_mf_q_reg__0[10]),
        .Q(m_b[10]),
        .R(1'b0));
  FDRE \m_b_reg[11] 
       (.C(clk),
        .CE(v_a),
        .D(rom_mf_q_reg__0[11]),
        .Q(m_b[11]),
        .R(1'b0));
  FDRE \m_b_reg[12] 
       (.C(clk),
        .CE(v_a),
        .D(rom_mf_q_reg__0[12]),
        .Q(m_b[12]),
        .R(1'b0));
  FDRE \m_b_reg[13] 
       (.C(clk),
        .CE(v_a),
        .D(rom_mf_q_reg__0[13]),
        .Q(m_b[13]),
        .R(1'b0));
  FDRE \m_b_reg[14] 
       (.C(clk),
        .CE(v_a),
        .D(rom_mf_q_reg__0[14]),
        .Q(m_b[14]),
        .R(1'b0));
  FDRE \m_b_reg[15] 
       (.C(clk),
        .CE(v_a),
        .D(rom_mf_q_reg__0[15]),
        .Q(m_b[15]),
        .R(1'b0));
  FDRE \m_b_reg[16] 
       (.C(clk),
        .CE(v_a),
        .D(rom_mf_q_reg__0[16]),
        .Q(m_b[16]),
        .R(1'b0));
  FDRE \m_b_reg[17] 
       (.C(clk),
        .CE(v_a),
        .D(rom_mf_q_reg__0[17]),
        .Q(m_b[17]),
        .R(1'b0));
  FDRE \m_b_reg[18] 
       (.C(clk),
        .CE(v_a),
        .D(rom_mf_q_reg__0[18]),
        .Q(m_b[18]),
        .R(1'b0));
  FDRE \m_b_reg[19] 
       (.C(clk),
        .CE(v_a),
        .D(rom_mf_q_reg__0[19]),
        .Q(m_b[19]),
        .R(1'b0));
  FDRE \m_b_reg[1] 
       (.C(clk),
        .CE(v_a),
        .D(rom_mf_q_reg__0[1]),
        .Q(m_b[1]),
        .R(1'b0));
  FDRE \m_b_reg[2] 
       (.C(clk),
        .CE(v_a),
        .D(rom_mf_q_reg__0[2]),
        .Q(m_b[2]),
        .R(1'b0));
  FDRE \m_b_reg[3] 
       (.C(clk),
        .CE(v_a),
        .D(rom_mf_q_reg__0[3]),
        .Q(m_b[3]),
        .R(1'b0));
  FDRE \m_b_reg[4] 
       (.C(clk),
        .CE(v_a),
        .D(rom_mf_q_reg__0[4]),
        .Q(m_b[4]),
        .R(1'b0));
  FDRE \m_b_reg[5] 
       (.C(clk),
        .CE(v_a),
        .D(rom_mf_q_reg__0[5]),
        .Q(m_b[5]),
        .R(1'b0));
  FDRE \m_b_reg[6] 
       (.C(clk),
        .CE(v_a),
        .D(rom_mf_q_reg__0[6]),
        .Q(m_b[6]),
        .R(1'b0));
  FDRE \m_b_reg[7] 
       (.C(clk),
        .CE(v_a),
        .D(rom_mf_q_reg__0[7]),
        .Q(m_b[7]),
        .R(1'b0));
  FDRE \m_b_reg[8] 
       (.C(clk),
        .CE(v_a),
        .D(rom_mf_q_reg__0[8]),
        .Q(m_b[8]),
        .R(1'b0));
  FDRE \m_b_reg[9] 
       (.C(clk),
        .CE(v_a),
        .D(rom_mf_q_reg__0[9]),
        .Q(m_b[9]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hFFFFFFFFEFECECEC)) 
    \out_e_q[0]_i_1 
       (.I0(\out_e_q[1]_i_2_n_0 ),
        .I1(\out_e_q[0]_i_2_n_0 ),
        .I2(out_kdiff1[0]),
        .I3(out_kdiff1[1]),
        .I4(\out_e_q[2]_i_2_n_0 ),
        .I5(\out_e_q[0]_i_3_n_0 ),
        .O(\out_e_q[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2030000020000000)) 
    \out_e_q[0]_i_2 
       (.I0(out_m16_1[12]),
        .I1(out_kdiff1[4]),
        .I2(out_kdiff1[3]),
        .I3(out_kdiff1[2]),
        .I4(\out_e_q[0]_i_4_n_0 ),
        .I5(out_m16_1[8]),
        .O(\out_e_q[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h000C080C000C0800)) 
    \out_e_q[0]_i_3 
       (.I0(out_m16_1[4]),
        .I1(\out_e_q[0]_i_4_n_0 ),
        .I2(out_kdiff1[3]),
        .I3(out_kdiff1[2]),
        .I4(out_kdiff1[4]),
        .I5(out_m16_1[0]),
        .O(\out_e_q[0]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \out_e_q[0]_i_4 
       (.I0(out_kdiff1[0]),
        .I1(out_kdiff1[1]),
        .O(\out_e_q[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hCFEFCFECCCEFCCEC)) 
    \out_e_q[10]_i_1 
       (.I0(\out_e_q[12]_i_2_n_0 ),
        .I1(\out_e_q[10]_i_2_n_0 ),
        .I2(out_kdiff1[1]),
        .I3(out_kdiff1[0]),
        .I4(\out_e_q[10]_i_3_n_0 ),
        .I5(\out_e_q[11]_i_3_n_0 ),
        .O(\out_e_q[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000080)) 
    \out_e_q[10]_i_2 
       (.I0(out_m16_1[13]),
        .I1(out_kdiff1[0]),
        .I2(out_kdiff1[1]),
        .I3(out_kdiff1[2]),
        .I4(out_kdiff1[4]),
        .I5(out_kdiff1[3]),
        .O(\out_e_q[10]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h000A000C)) 
    \out_e_q[10]_i_3 
       (.I0(out_m16_1[14]),
        .I1(out_m16_1[10]),
        .I2(out_kdiff1[3]),
        .I3(out_kdiff1[4]),
        .I4(out_kdiff1[2]),
        .O(\out_e_q[10]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h4545454444454444)) 
    \out_e_q[11]_i_1 
       (.I0(out_zero1),
        .I1(\out_e_q[11]_i_2_n_0 ),
        .I2(out_kdiff1[1]),
        .I3(out_kdiff1[0]),
        .I4(\out_e_q[11]_i_3_n_0 ),
        .I5(\out_e_q[12]_i_2_n_0 ),
        .O(\out_e_q[11]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h8C008000)) 
    \out_e_q[11]_i_2 
       (.I0(out_m16_1[14]),
        .I1(\out_e_q[14]_i_2_n_0 ),
        .I2(out_kdiff1[0]),
        .I3(out_kdiff1[1]),
        .I4(out_m16_1[13]),
        .O(\out_e_q[11]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h000A000C)) 
    \out_e_q[11]_i_3 
       (.I0(out_m16_1[15]),
        .I1(out_m16_1[11]),
        .I2(out_kdiff1[3]),
        .I3(out_kdiff1[4]),
        .I4(out_kdiff1[2]),
        .O(\out_e_q[11]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFE4440000E444)) 
    \out_e_q[12]_i_1 
       (.I0(out_kdiff1[1]),
        .I1(\out_e_q[12]_i_2_n_0 ),
        .I2(out_m16_1[14]),
        .I3(\out_e_q[14]_i_2_n_0 ),
        .I4(out_kdiff1[0]),
        .I5(\out_e_q[12]_i_3_n_0 ),
        .O(\out_e_q[12]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h000E)) 
    \out_e_q[12]_i_2 
       (.I0(out_m16_1[12]),
        .I1(out_kdiff1[2]),
        .I2(out_kdiff1[4]),
        .I3(out_kdiff1[3]),
        .O(\out_e_q[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0002000200030000)) 
    \out_e_q[12]_i_3 
       (.I0(out_m16_1[15]),
        .I1(out_kdiff1[3]),
        .I2(out_kdiff1[4]),
        .I3(out_kdiff1[2]),
        .I4(out_m16_1[13]),
        .I5(out_kdiff1[1]),
        .O(\out_e_q[12]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFF00CC00F000AA00)) 
    \out_e_q[13]_i_1 
       (.I0(out_m16_1[13]),
        .I1(out_m16_1[15]),
        .I2(out_m16_1[14]),
        .I3(\out_e_q[14]_i_2_n_0 ),
        .I4(out_kdiff1[0]),
        .I5(out_kdiff1[1]),
        .O(\out_e_q[13]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0050504000005040)) 
    \out_e_q[14]_i_1 
       (.I0(out_zero1),
        .I1(out_m16_1[14]),
        .I2(\out_e_q[14]_i_2_n_0 ),
        .I3(out_kdiff1[1]),
        .I4(out_kdiff1[0]),
        .I5(out_m16_1[15]),
        .O(\out_e_q[14]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h01)) 
    \out_e_q[14]_i_2 
       (.I0(out_kdiff1[3]),
        .I1(out_kdiff1[4]),
        .I2(out_kdiff1[2]),
        .O(\out_e_q[14]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \out_e_q[15]_i_1 
       (.I0(out_v1),
        .I1(out_zero1),
        .O(\out_e_q[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000030002)) 
    \out_e_q[15]_i_2 
       (.I0(out_kdiff1[0]),
        .I1(out_kdiff1[3]),
        .I2(out_kdiff1[4]),
        .I3(out_kdiff1[2]),
        .I4(out_m16_1[15]),
        .I5(out_kdiff1[1]),
        .O(\out_e_q[15]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \out_e_q[16]_i_1 
       (.I0(out_zero1),
        .I1(out_kdiff1[1]),
        .I2(out_kdiff1[0]),
        .I3(out_kdiff1[2]),
        .I4(out_kdiff1[4]),
        .I5(out_kdiff1[3]),
        .O(\out_e_q[16]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h5500444450504444)) 
    \out_e_q[1]_i_1 
       (.I0(out_zero1),
        .I1(\out_e_q[1]_i_2_n_0 ),
        .I2(\out_e_q[2]_i_2_n_0 ),
        .I3(\out_e_q[4]_i_2_n_0 ),
        .I4(out_kdiff1[0]),
        .I5(out_kdiff1[1]),
        .O(\out_e_q[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBAAABAAABAAA)) 
    \out_e_q[1]_i_2 
       (.I0(\out_e_q[1]_i_3_n_0 ),
        .I1(out_kdiff1[1]),
        .I2(out_m16_1[9]),
        .I3(\out_e_q[1]_i_4_n_0 ),
        .I4(out_m16_1[13]),
        .I5(\out_e_q[1]_i_5_n_0 ),
        .O(\out_e_q[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF8880000F888)) 
    \out_e_q[1]_i_3 
       (.I0(out_m16_1[1]),
        .I1(\out_e_q[14]_i_2_n_0 ),
        .I2(out_m16_1[5]),
        .I3(\out_e_q[1]_i_6_n_0 ),
        .I4(out_kdiff1[1]),
        .I5(\out_e_q[3]_i_2_n_0 ),
        .O(\out_e_q[1]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h04)) 
    \out_e_q[1]_i_4 
       (.I0(out_kdiff1[4]),
        .I1(out_kdiff1[3]),
        .I2(out_kdiff1[2]),
        .O(\out_e_q[1]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h40)) 
    \out_e_q[1]_i_5 
       (.I0(out_kdiff1[4]),
        .I1(out_kdiff1[3]),
        .I2(out_kdiff1[2]),
        .O(\out_e_q[1]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'h10)) 
    \out_e_q[1]_i_6 
       (.I0(out_kdiff1[3]),
        .I1(out_kdiff1[4]),
        .I2(out_kdiff1[2]),
        .O(\out_e_q[1]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \out_e_q[2]_i_1 
       (.I0(\out_e_q[4]_i_2_n_0 ),
        .I1(\out_e_q[5]_i_2_n_0 ),
        .I2(out_kdiff1[1]),
        .I3(out_kdiff1[0]),
        .I4(\out_e_q[2]_i_2_n_0 ),
        .I5(\out_e_q[3]_i_2_n_0 ),
        .O(\out_e_q[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF0C080400)) 
    \out_e_q[2]_i_2 
       (.I0(out_kdiff1[2]),
        .I1(out_kdiff1[3]),
        .I2(out_kdiff1[4]),
        .I3(out_m16_1[10]),
        .I4(out_m16_1[14]),
        .I5(\out_e_q[2]_i_3_n_0 ),
        .O(\out_e_q[2]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h000A000C)) 
    \out_e_q[2]_i_3 
       (.I0(out_m16_1[6]),
        .I1(out_m16_1[2]),
        .I2(out_kdiff1[3]),
        .I3(out_kdiff1[4]),
        .I4(out_kdiff1[2]),
        .O(\out_e_q[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \out_e_q[3]_i_1 
       (.I0(\out_e_q[5]_i_2_n_0 ),
        .I1(\out_e_q[6]_i_2_n_0 ),
        .I2(out_kdiff1[1]),
        .I3(out_kdiff1[0]),
        .I4(\out_e_q[3]_i_2_n_0 ),
        .I5(\out_e_q[4]_i_2_n_0 ),
        .O(\out_e_q[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF0C080400)) 
    \out_e_q[3]_i_2 
       (.I0(out_kdiff1[2]),
        .I1(out_kdiff1[3]),
        .I2(out_kdiff1[4]),
        .I3(out_m16_1[11]),
        .I4(out_m16_1[15]),
        .I5(\out_e_q[3]_i_3_n_0 ),
        .O(\out_e_q[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h000A000C)) 
    \out_e_q[3]_i_3 
       (.I0(out_m16_1[7]),
        .I1(out_m16_1[3]),
        .I2(out_kdiff1[3]),
        .I3(out_kdiff1[4]),
        .I4(out_kdiff1[2]),
        .O(\out_e_q[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \out_e_q[4]_i_1 
       (.I0(\out_e_q[6]_i_2_n_0 ),
        .I1(\out_e_q[7]_i_2_n_0 ),
        .I2(out_kdiff1[1]),
        .I3(out_kdiff1[0]),
        .I4(\out_e_q[4]_i_2_n_0 ),
        .I5(\out_e_q[5]_i_2_n_0 ),
        .O(\out_e_q[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0F0C0F0A0F0C000A)) 
    \out_e_q[4]_i_2 
       (.I0(out_m16_1[4]),
        .I1(out_m16_1[8]),
        .I2(out_kdiff1[4]),
        .I3(out_kdiff1[3]),
        .I4(out_kdiff1[2]),
        .I5(out_m16_1[12]),
        .O(\out_e_q[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \out_e_q[5]_i_1 
       (.I0(\out_e_q[7]_i_2_n_0 ),
        .I1(\out_e_q[8]_i_2_n_0 ),
        .I2(out_kdiff1[1]),
        .I3(out_kdiff1[0]),
        .I4(\out_e_q[5]_i_2_n_0 ),
        .I5(\out_e_q[6]_i_2_n_0 ),
        .O(\out_e_q[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000CC00F000AA)) 
    \out_e_q[5]_i_2 
       (.I0(out_m16_1[5]),
        .I1(out_m16_1[9]),
        .I2(out_m16_1[13]),
        .I3(out_kdiff1[4]),
        .I4(out_kdiff1[3]),
        .I5(out_kdiff1[2]),
        .O(\out_e_q[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \out_e_q[6]_i_1 
       (.I0(\out_e_q[8]_i_2_n_0 ),
        .I1(\out_e_q[9]_i_2_n_0 ),
        .I2(out_kdiff1[1]),
        .I3(out_kdiff1[0]),
        .I4(\out_e_q[6]_i_2_n_0 ),
        .I5(\out_e_q[7]_i_2_n_0 ),
        .O(\out_e_q[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000CC00F000AA)) 
    \out_e_q[6]_i_2 
       (.I0(out_m16_1[6]),
        .I1(out_m16_1[10]),
        .I2(out_m16_1[14]),
        .I3(out_kdiff1[4]),
        .I4(out_kdiff1[3]),
        .I5(out_kdiff1[2]),
        .O(\out_e_q[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \out_e_q[7]_i_1 
       (.I0(\out_e_q[9]_i_2_n_0 ),
        .I1(\out_e_q[10]_i_3_n_0 ),
        .I2(out_kdiff1[1]),
        .I3(out_kdiff1[0]),
        .I4(\out_e_q[7]_i_2_n_0 ),
        .I5(\out_e_q[8]_i_2_n_0 ),
        .O(\out_e_q[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000CC00F000AA)) 
    \out_e_q[7]_i_2 
       (.I0(out_m16_1[7]),
        .I1(out_m16_1[11]),
        .I2(out_m16_1[15]),
        .I3(out_kdiff1[4]),
        .I4(out_kdiff1[3]),
        .I5(out_kdiff1[2]),
        .O(\out_e_q[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \out_e_q[8]_i_1 
       (.I0(\out_e_q[10]_i_3_n_0 ),
        .I1(\out_e_q[11]_i_3_n_0 ),
        .I2(out_kdiff1[1]),
        .I3(out_kdiff1[0]),
        .I4(\out_e_q[8]_i_2_n_0 ),
        .I5(\out_e_q[9]_i_2_n_0 ),
        .O(\out_e_q[8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h000C00FA)) 
    \out_e_q[8]_i_2 
       (.I0(out_m16_1[8]),
        .I1(out_m16_1[12]),
        .I2(out_kdiff1[3]),
        .I3(out_kdiff1[4]),
        .I4(out_kdiff1[2]),
        .O(\out_e_q[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \out_e_q[9]_i_1 
       (.I0(\out_e_q[11]_i_3_n_0 ),
        .I1(\out_e_q[12]_i_2_n_0 ),
        .I2(out_kdiff1[1]),
        .I3(out_kdiff1[0]),
        .I4(\out_e_q[9]_i_2_n_0 ),
        .I5(\out_e_q[10]_i_3_n_0 ),
        .O(\out_e_q[9]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h000A000C)) 
    \out_e_q[9]_i_2 
       (.I0(out_m16_1[13]),
        .I1(out_m16_1[9]),
        .I2(out_kdiff1[3]),
        .I3(out_kdiff1[4]),
        .I4(out_kdiff1[2]),
        .O(\out_e_q[9]_i_2_n_0 ));
  FDRE \out_e_q_reg[0] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[0]_i_1_n_0 ),
        .Q(nat_e_q[0]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[10] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[10]_i_1_n_0 ),
        .Q(nat_e_q[10]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[11] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[11]_i_1_n_0 ),
        .Q(nat_e_q[11]),
        .R(1'b0));
  FDRE \out_e_q_reg[12] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[12]_i_1_n_0 ),
        .Q(nat_e_q[12]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[13] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[13]_i_1_n_0 ),
        .Q(nat_e_q[13]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[14] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[14]_i_1_n_0 ),
        .Q(nat_e_q[14]),
        .R(1'b0));
  FDRE \out_e_q_reg[15] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[15]_i_2_n_0 ),
        .Q(nat_e_q[15]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[16] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[16]_i_1_n_0 ),
        .Q(nat_e_q[16]),
        .R(1'b0));
  FDRE \out_e_q_reg[1] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[1]_i_1_n_0 ),
        .Q(nat_e_q[1]),
        .R(1'b0));
  FDRE \out_e_q_reg[2] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[2]_i_1_n_0 ),
        .Q(nat_e_q[2]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[3] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[3]_i_1_n_0 ),
        .Q(nat_e_q[3]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[4] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[4]_i_1_n_0 ),
        .Q(nat_e_q[4]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[5] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[5]_i_1_n_0 ),
        .Q(nat_e_q[5]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[6] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[6]_i_1_n_0 ),
        .Q(nat_e_q[6]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[7] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[7]_i_1_n_0 ),
        .Q(nat_e_q[7]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[8] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[8]_i_1_n_0 ),
        .Q(nat_e_q[8]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[9] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[9]_i_1_n_0 ),
        .Q(nat_e_q[9]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_kdiff1_reg[0] 
       (.C(clk),
        .CE(out_v0),
        .D(kdiff70_out[0]),
        .Q(out_kdiff1[0]),
        .R(1'b0));
  FDRE \out_kdiff1_reg[1] 
       (.C(clk),
        .CE(out_v0),
        .D(kdiff70_out[1]),
        .Q(out_kdiff1[1]),
        .R(1'b0));
  FDRE \out_kdiff1_reg[2] 
       (.C(clk),
        .CE(out_v0),
        .D(kdiff70_out[2]),
        .Q(out_kdiff1[2]),
        .R(1'b0));
  FDRE \out_kdiff1_reg[3] 
       (.C(clk),
        .CE(out_v0),
        .D(kdiff70_out[3]),
        .Q(out_kdiff1[3]),
        .R(1'b0));
  FDRE \out_kdiff1_reg[4] 
       (.C(clk),
        .CE(out_v0),
        .D(kdiff70_out[4]),
        .Q(out_kdiff1[4]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    out_l0_i_1
       (.I0(rom_mf_q_reg_0[1]),
        .I1(rom_mf_q_reg_0[0]),
        .I2(v1),
        .I3(l1),
        .O(out_l00));
  FDRE out_l0_reg
       (.C(clk),
        .CE(1'b1),
        .D(out_l00),
        .Q(out_l0),
        .R(p_0_in__0));
  FDRE out_l1_reg
       (.C(clk),
        .CE(1'b1),
        .D(out_l0),
        .Q(out_l1),
        .R(p_0_in__0));
  FDRE out_last_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(out_l1),
        .Q(out_last_o),
        .R(p_0_in__0));
  FDSE out_m0_reg
       (.C(clk),
        .CE(1'b1),
        .D(out_m0_reg_0),
        .Q(out_m0),
        .S(p_0_in__0));
  FDRE \out_m16_1_reg[0] 
       (.C(clk),
        .CE(out_v0),
        .D(rom_mf_q_reg__0[4]),
        .Q(out_m16_1[0]),
        .R(1'b0));
  FDRE \out_m16_1_reg[10] 
       (.C(clk),
        .CE(out_v0),
        .D(rom_mf_q_reg__0[14]),
        .Q(out_m16_1[10]),
        .R(1'b0));
  FDRE \out_m16_1_reg[11] 
       (.C(clk),
        .CE(out_v0),
        .D(rom_mf_q_reg__0[15]),
        .Q(out_m16_1[11]),
        .R(1'b0));
  FDRE \out_m16_1_reg[12] 
       (.C(clk),
        .CE(out_v0),
        .D(rom_mf_q_reg__0[16]),
        .Q(out_m16_1[12]),
        .R(1'b0));
  FDRE \out_m16_1_reg[13] 
       (.C(clk),
        .CE(out_v0),
        .D(rom_mf_q_reg__0[17]),
        .Q(out_m16_1[13]),
        .R(1'b0));
  FDRE \out_m16_1_reg[14] 
       (.C(clk),
        .CE(out_v0),
        .D(rom_mf_q_reg__0[18]),
        .Q(out_m16_1[14]),
        .R(1'b0));
  FDRE \out_m16_1_reg[15] 
       (.C(clk),
        .CE(out_v0),
        .D(rom_mf_q_reg__0[19]),
        .Q(out_m16_1[15]),
        .R(1'b0));
  FDRE \out_m16_1_reg[1] 
       (.C(clk),
        .CE(out_v0),
        .D(rom_mf_q_reg__0[5]),
        .Q(out_m16_1[1]),
        .R(1'b0));
  FDRE \out_m16_1_reg[2] 
       (.C(clk),
        .CE(out_v0),
        .D(rom_mf_q_reg__0[6]),
        .Q(out_m16_1[2]),
        .R(1'b0));
  FDRE \out_m16_1_reg[3] 
       (.C(clk),
        .CE(out_v0),
        .D(rom_mf_q_reg__0[7]),
        .Q(out_m16_1[3]),
        .R(1'b0));
  FDRE \out_m16_1_reg[4] 
       (.C(clk),
        .CE(out_v0),
        .D(rom_mf_q_reg__0[8]),
        .Q(out_m16_1[4]),
        .R(1'b0));
  FDRE \out_m16_1_reg[5] 
       (.C(clk),
        .CE(out_v0),
        .D(rom_mf_q_reg__0[9]),
        .Q(out_m16_1[5]),
        .R(1'b0));
  FDRE \out_m16_1_reg[6] 
       (.C(clk),
        .CE(out_v0),
        .D(rom_mf_q_reg__0[10]),
        .Q(out_m16_1[6]),
        .R(1'b0));
  FDRE \out_m16_1_reg[7] 
       (.C(clk),
        .CE(out_v0),
        .D(rom_mf_q_reg__0[11]),
        .Q(out_m16_1[7]),
        .R(1'b0));
  FDRE \out_m16_1_reg[8] 
       (.C(clk),
        .CE(out_v0),
        .D(rom_mf_q_reg__0[12]),
        .Q(out_m16_1[8]),
        .R(1'b0));
  FDRE \out_m16_1_reg[9] 
       (.C(clk),
        .CE(out_v0),
        .D(rom_mf_q_reg__0[13]),
        .Q(out_m16_1[9]),
        .R(1'b0));
  (* ORIG_CELL_NAME = "out_sel_q_reg" *) 
  (* RTL_MAX_FANOUT = "found" *) 
  FDRE out_sel_q_reg
       (.C(clk),
        .CE(1'b1),
        .D(Q[0]),
        .Q(out_sel_q),
        .R(p_0_in__0));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* ORIG_CELL_NAME = "out_sel_q_reg" *) 
  (* RTL_MAX_FANOUT = "found" *) 
  FDRE out_sel_q_reg_rep
       (.C(clk),
        .CE(1'b1),
        .D(Q[0]),
        .Q(out_sel_q_reg_rep_n_0),
        .R(p_0_in__0));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT3 #(
    .INIT(8'h80)) 
    out_v0_i_1
       (.I0(v1),
        .I1(rom_mf_q_reg_0[0]),
        .I2(rom_mf_q_reg_0[1]),
        .O(out_vld_i0));
  FDRE out_v0_reg
       (.C(clk),
        .CE(1'b1),
        .D(out_vld_i0),
        .Q(out_v0),
        .R(p_0_in__0));
  FDRE out_v1_reg
       (.C(clk),
        .CE(1'b1),
        .D(out_v0),
        .Q(out_v1),
        .R(p_0_in__0));
  FDRE out_vld_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(out_v1),
        .Q(out_vld_o),
        .R(p_0_in__0));
  LUT2 #(
    .INIT(4'hB)) 
    out_zero1_i_1
       (.I0(o_zero),
        .I1(out_m0),
        .O(out_zero10));
  LUT6 #(
    .INIT(64'hFFFFFFFEAAAAAAAA)) 
    out_zero1_i_2
       (.I0(kdiff70_out__0),
        .I1(kdiff70_out[2]),
        .I2(kdiff70_out[1]),
        .I3(kdiff70_out[0]),
        .I4(kdiff70_out[3]),
        .I5(kdiff70_out[4]),
        .O(o_zero));
  FDRE out_zero1_reg
       (.C(clk),
        .CE(out_v0),
        .D(out_zero10),
        .Q(out_zero1),
        .R(1'b0));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \rom_k_q[3]_i_5 
       (.I0(\rom_k_q_reg[5]_0 [3]),
        .I1(s_axis_tdata[3]),
        .I2(out_sel_q),
        .O(\rom_k_q[3]_i_5_n_0 ));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \rom_k_q[3]_i_6 
       (.I0(\rom_k_q_reg[5]_0 [5]),
        .I1(s_axis_tdata[5]),
        .I2(out_sel_q),
        .O(\rom_k_q[3]_i_6_n_0 ));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \rom_k_q[3]_i_7 
       (.I0(\rom_k_q_reg[5]_0 [6]),
        .I1(s_axis_tdata[6]),
        .I2(out_sel_q),
        .O(\rom_k_q[3]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'hAC)) 
    \rom_k_q[4]_i_2 
       (.I0(\rom_k_q_reg[5]_0 [3]),
        .I1(s_axis_tdata[3]),
        .I2(out_sel_q_reg_rep_n_0),
        .O(rom_addr[3]));
  LUT3 #(
    .INIT(8'hAC)) 
    \rom_k_q[4]_i_4 
       (.I0(\rom_k_q_reg[5]_0 [6]),
        .I1(s_axis_tdata[6]),
        .I2(out_sel_q_reg_rep_n_0),
        .O(rom_addr[6]));
  LUT3 #(
    .INIT(8'hAC)) 
    \rom_k_q[4]_i_5 
       (.I0(\rom_k_q_reg[5]_0 [5]),
        .I1(s_axis_tdata[5]),
        .I2(out_sel_q_reg_rep_n_0),
        .O(rom_addr[5]));
  LUT6 #(
    .INIT(64'hFF00000080000000)) 
    \rom_k_q[5]_i_1 
       (.I0(s_axis_tuser),
        .I1(s_axis_tvalid),
        .I2(Q[3]),
        .I3(rom_mf_q_reg_0[1]),
        .I4(rom_mf_q_reg_0[0]),
        .I5(v1),
        .O(rom_k_q0));
  LUT3 #(
    .INIT(8'hAC)) 
    \rom_k_q[5]_i_2 
       (.I0(\rom_k_q_reg[5]_0 [7]),
        .I1(s_axis_tdata[7]),
        .I2(out_sel_q_reg_rep_n_0),
        .O(rom_addr[7]));
  FDRE \rom_k_q_reg[0] 
       (.C(clk),
        .CE(rom_k_q0),
        .D(u_nat_rom_n_4),
        .Q(rom_k_q_reg[0]),
        .R(1'b0));
  FDRE \rom_k_q_reg[1] 
       (.C(clk),
        .CE(rom_k_q0),
        .D(u_nat_rom_n_3),
        .Q(rom_k_q_reg[1]),
        .R(1'b0));
  FDRE \rom_k_q_reg[2] 
       (.C(clk),
        .CE(rom_k_q0),
        .D(u_nat_rom_n_2),
        .Q(rom_k_q_reg[2]),
        .R(1'b0));
  FDRE \rom_k_q_reg[3] 
       (.C(clk),
        .CE(rom_k_q0),
        .D(u_nat_rom_n_1),
        .Q(rom_k_q_reg[3]),
        .R(1'b0));
  FDRE \rom_k_q_reg[4] 
       (.C(clk),
        .CE(rom_k_q0),
        .D(u_nat_rom_n_0),
        .Q(rom_k_q_reg[4]),
        .R(1'b0));
  FDRE \rom_k_q_reg[5] 
       (.C(clk),
        .CE(rom_k_q0),
        .D(rom_addr[7]),
        .Q(rom_k_q_reg[5]),
        .R(1'b0));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p2_d16" *) 
  (* \MEM.PORTB.DATA_BIT_LAYOUT  = "p0_d2" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "5120" *) 
  (* RTL_RAM_NAME = "rom_mf_q" *) 
  (* bram_addr_begin = "0" *) 
  (* bram_addr_end = "255" *) 
  (* bram_slice_begin = "0" *) 
  (* bram_slice_end = "17" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_ext_slice_begin = "18" *) 
  (* ram_ext_slice_end = "19" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "17" *) 
  RAMB18E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .INITP_00(256'h6C80B6B206DBD81B6C6161F186C7C71B202DAC81B6B606DB18587C61B1F1C6C8),
    .INITP_01(256'h076B206DAD81B6C6161F186C7C71B2C1DAC81B6B606DB18587C61B1F1C6CB076),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h155204B7504DED40A3FFEC39A449BF0B30E6EF9EE456612A47A58B5E21600000),
    .INIT_01(256'h176342B3C32A8EC7396BCA54C28815E6B9B549079BF15D708085F9B9BEEC8E65),
    .INIT_02(256'h4065A30D545B9624FE13D21F05938D395F2CE565802D8119DC2686BFEF144C90),
    .INIT_03(256'h8D5F23250190402BEE5E006B6A9822883E34B0788DA2C92257E2301A925136DC),
    .INIT_04(256'hFB92C08F914717DD06F55248EF00A715EEF2A6B0C12A32C5F145E74063BC49EA),
    .INIT_05(256'h8875F2194F3A19BC44C6C4FF90653C45CCD8C4C117DBBB704C149EA35FD0829E),
    .INIT_06(256'h31AF951A39524291A4F7560C992000B6D47207A08F0860C5E83782AA834BDE16),
    .INIT_07(256'hEA2B664F4C308F6124EA031F42EDF0CD02916C7D24344127B3138FEECB2959AC),
    .INIT_08(256'h9F7BBACD2D27EC50DE825C05431B875D1DD7F9C337E8E714F9FC64EA1D86355C),
    .INIT_09(256'hBE1811FBB64142ED968F58B07C53F605BBA888A1103B00394C57E9C19DD4E6C7),
    .INIT_0A(256'h0179899A5BFBDFC27B347CB5D8478354E90C473D12B03E8DBF818B8D33B8C54C),
    .INIT_0B(256'h66CE1F31384EAB44890AC514544E2CF28CBE31F23C0E9F3950FA902DF8D0CD7A),
    .INIT_0C(256'hEB80A0E9E980A1E2BCEC2F06EDF7E16C5E974560895D1F9CFCE13AA9E981FC21),
    .INIT_0D(256'h8D2A3691C7D0C05013F0B7FB45FA99405B107E6CF7DFBD4A8B8312C602784E52),
    .INIT_0E(256'h9329FB72CFCC03868B695D94E2947DB17EE7DA37850AEC1049E7150940A0C156),
    .INIT_0F(256'h3D6AEBF0FE4668B320DD3B41ADDE8B56C71B56182E868F8734673E39A12352AB),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0002000100010000000300020002000100000000000300020001000100000000),
    .INIT_21(256'h0002000100000000000300020001000100000003000200020001000000000003),
    .INIT_22(256'h0001000000000003000200010001000000000003000200010000000000030002),
    .INIT_23(256'h0001000000000003000200010000000000030002000100010000000000030002),
    .INIT_24(256'h0000000000030002000100010000000300020002000100000000000300020001),
    .INIT_25(256'h0000000300020002000100000000000300020001000100000003000200020001),
    .INIT_26(256'h0000000300020001000000000003000200010001000000000003000200010000),
    .INIT_27(256'h0003000200010001000000000003000200010000000000030002000100010000),
    .INIT_28(256'h0002000100000000000300020001000100000003000300020001000000000003),
    .INIT_29(256'h0001000100000003000200020001000000000003000200010001000000030002),
    .INIT_2A(256'h0001000000000003000200010000000000030002000200010000000000030002),
    .INIT_2B(256'h0000000000030002000100010000000000030002000100000000000300020001),
    .INIT_2C(256'h0000000300020002000100000000000300020001000100000003000300020001),
    .INIT_2D(256'h0000000300020001000100000003000200020001000000000003000200010001),
    .INIT_2E(256'h0003000200010001000000000003000200010000000000030002000200010000),
    .INIT_2F(256'h0003000200010000000000030002000100010000000000030002000100000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(18'h00000),
    .INIT_B(18'h00000),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("DELAYED_WRITE"),
    .READ_WIDTH_A(18),
    .READ_WIDTH_B(18),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(18'h00000),
    .SRVAL_B(18'h00000),
    .WRITE_MODE_A("WRITE_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(18),
    .WRITE_WIDTH_B(18)) 
    rom_mf_q_reg
       (.ADDRARDADDR({1'b0,1'b0,rom_addr[7],rom_mf_q_reg_i_1_n_0,rom_mf_q_reg_i_2_n_0,rom_addr[4],rom_mf_q_reg_i_4_n_0,rom_addr[2:0],1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b0,rom_addr[7],rom_mf_q_reg_i_1_n_0,rom_mf_q_reg_i_2_n_0,rom_addr[4],rom_mf_q_reg_i_4_n_0,rom_addr[2:0],1'b0,1'b0,1'b0,1'b0}),
        .CLKARDCLK(clk),
        .CLKBWRCLK(clk),
        .DIADI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP({1'b1,1'b1}),
        .DIPBDIP({1'b1,1'b1}),
        .DOADO(rom_mf_q_reg__0[15:0]),
        .DOBDO({NLW_rom_mf_q_reg_DOBDO_UNCONNECTED[15:2],rom_mf_q_reg__0[19:18]}),
        .DOPADOP(rom_mf_q_reg__0[17:16]),
        .DOPBDOP(NLW_rom_mf_q_reg_DOPBDOP_UNCONNECTED[1:0]),
        .ENARDEN(rom_k_q0),
        .ENBWREN(rom_k_q0),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .WEA({1'b0,1'b0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0}));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    rom_mf_q_reg_i_1
       (.I0(\rom_k_q_reg[5]_0 [6]),
        .I1(s_axis_tdata[6]),
        .I2(out_sel_q),
        .O(rom_mf_q_reg_i_1_n_0));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    rom_mf_q_reg_i_2
       (.I0(\rom_k_q_reg[5]_0 [5]),
        .I1(s_axis_tdata[5]),
        .I2(out_sel_q),
        .O(rom_mf_q_reg_i_2_n_0));
  LUT3 #(
    .INIT(8'hAC)) 
    rom_mf_q_reg_i_3
       (.I0(\rom_k_q_reg[5]_0 [4]),
        .I1(s_axis_tdata[4]),
        .I2(out_sel_q_reg_rep_n_0),
        .O(rom_addr[4]));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    rom_mf_q_reg_i_4
       (.I0(\rom_k_q_reg[5]_0 [3]),
        .I1(s_axis_tdata[3]),
        .I2(out_sel_q),
        .O(rom_mf_q_reg_i_4_n_0));
  LUT3 #(
    .INIT(8'hAC)) 
    rom_mf_q_reg_i_5
       (.I0(\rom_k_q_reg[5]_0 [2]),
        .I1(s_axis_tdata[2]),
        .I2(out_sel_q_reg_rep_n_0),
        .O(rom_addr[2]));
  LUT3 #(
    .INIT(8'hAC)) 
    rom_mf_q_reg_i_6
       (.I0(\rom_k_q_reg[5]_0 [1]),
        .I1(s_axis_tdata[1]),
        .I2(out_sel_q_reg_rep_n_0),
        .O(rom_addr[1]));
  LUT3 #(
    .INIT(8'hAC)) 
    rom_mf_q_reg_i_7
       (.I0(\rom_k_q_reg[5]_0 [0]),
        .I1(s_axis_tdata[0]),
        .I2(out_sel_q),
        .O(rom_addr[0]));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[11]_i_2 
       (.I0(ds_zero_b2),
        .I1(s_st2[12]),
        .I2(ds_b2[0]),
        .I3(s_st2[11]),
        .I4(\t_b2_reg_n_0_[11] ),
        .O(\s20[11]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[11]_i_3 
       (.I0(ds_zero_b2),
        .I1(s_st2[11]),
        .I2(ds_b2[0]),
        .I3(s_st2[10]),
        .I4(\t_b2_reg_n_0_[10] ),
        .O(\s20[11]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[11]_i_4 
       (.I0(ds_zero_b2),
        .I1(s_st2[10]),
        .I2(ds_b2[0]),
        .I3(s_st2[9]),
        .I4(\t_b2_reg_n_0_[9] ),
        .O(\s20[11]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[11]_i_5 
       (.I0(ds_zero_b2),
        .I1(s_st2[9]),
        .I2(ds_b2[0]),
        .I3(s_st2[8]),
        .I4(\t_b2_reg_n_0_[8] ),
        .O(\s20[11]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[15]_i_2 
       (.I0(ds_zero_b2_reg_rep_n_0),
        .I1(s_st2[16]),
        .I2(\ds_b2_reg[0]_rep_n_0 ),
        .I3(s_st2[15]),
        .I4(\t_b2_reg_n_0_[15] ),
        .O(\s20[15]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[15]_i_3 
       (.I0(ds_zero_b2),
        .I1(s_st2[15]),
        .I2(ds_b2[0]),
        .I3(s_st2[14]),
        .I4(\t_b2_reg_n_0_[14] ),
        .O(\s20[15]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[15]_i_4 
       (.I0(ds_zero_b2),
        .I1(s_st2[14]),
        .I2(ds_b2[0]),
        .I3(s_st2[13]),
        .I4(\t_b2_reg_n_0_[13] ),
        .O(\s20[15]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[15]_i_5 
       (.I0(ds_zero_b2),
        .I1(s_st2[13]),
        .I2(ds_b2[0]),
        .I3(s_st2[12]),
        .I4(\t_b2_reg_n_0_[12] ),
        .O(\s20[15]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[19]_i_2 
       (.I0(ds_zero_b2_reg_rep_n_0),
        .I1(s_st2[20]),
        .I2(\ds_b2_reg[0]_rep_n_0 ),
        .I3(s_st2[19]),
        .I4(\t_b2_reg_n_0_[19] ),
        .O(\s20[19]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[19]_i_3 
       (.I0(ds_zero_b2_reg_rep_n_0),
        .I1(s_st2[19]),
        .I2(\ds_b2_reg[0]_rep_n_0 ),
        .I3(s_st2[18]),
        .I4(\t_b2_reg_n_0_[18] ),
        .O(\s20[19]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[19]_i_4 
       (.I0(ds_zero_b2_reg_rep_n_0),
        .I1(s_st2[18]),
        .I2(\ds_b2_reg[0]_rep_n_0 ),
        .I3(s_st2[17]),
        .I4(\t_b2_reg_n_0_[17] ),
        .O(\s20[19]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[19]_i_5 
       (.I0(ds_zero_b2_reg_rep_n_0),
        .I1(s_st2[17]),
        .I2(\ds_b2_reg[0]_rep_n_0 ),
        .I3(s_st2[16]),
        .I4(\t_b2_reg_n_0_[16] ),
        .O(\s20[19]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h00E2)) 
    \s20[23]_i_2 
       (.I0(s_st2[23]),
        .I1(\ds_b2_reg[0]_rep_n_0 ),
        .I2(s_st2[24]),
        .I3(ds_zero_b2_reg_rep_n_0),
        .O(s_sh[23]));
  LUT4 #(
    .INIT(16'h00E2)) 
    \s20[23]_i_3 
       (.I0(s_st2[22]),
        .I1(\ds_b2_reg[0]_rep_n_0 ),
        .I2(s_st2[23]),
        .I3(ds_zero_b2_reg_rep_n_0),
        .O(s_sh[22]));
  LUT4 #(
    .INIT(16'h00E2)) 
    \s20[23]_i_4 
       (.I0(s_st2[21]),
        .I1(\ds_b2_reg[0]_rep_n_0 ),
        .I2(s_st2[22]),
        .I3(ds_zero_b2_reg_rep_n_0),
        .O(s_sh[21]));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[23]_i_5 
       (.I0(ds_zero_b2_reg_rep_n_0),
        .I1(s_st2[21]),
        .I2(\ds_b2_reg[0]_rep_n_0 ),
        .I3(s_st2[20]),
        .I4(\t_b2_reg_n_0_[20] ),
        .O(\s20[23]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h00E2)) 
    \s20[27]_i_2 
       (.I0(s_st2[27]),
        .I1(\ds_b2_reg[0]_rep_n_0 ),
        .I2(s_st2[28]),
        .I3(ds_zero_b2_reg_rep_n_0),
        .O(s_sh[27]));
  LUT4 #(
    .INIT(16'h00E2)) 
    \s20[27]_i_3 
       (.I0(s_st2[26]),
        .I1(\ds_b2_reg[0]_rep_n_0 ),
        .I2(s_st2[27]),
        .I3(ds_zero_b2_reg_rep_n_0),
        .O(s_sh[26]));
  LUT4 #(
    .INIT(16'h00E2)) 
    \s20[27]_i_4 
       (.I0(s_st2[25]),
        .I1(\ds_b2_reg[0]_rep_n_0 ),
        .I2(s_st2[26]),
        .I3(ds_zero_b2_reg_rep_n_0),
        .O(s_sh[25]));
  LUT4 #(
    .INIT(16'h00E2)) 
    \s20[27]_i_5 
       (.I0(s_st2[24]),
        .I1(\ds_b2_reg[0]_rep_n_0 ),
        .I2(s_st2[25]),
        .I3(ds_zero_b2_reg_rep_n_0),
        .O(s_sh[24]));
  LUT3 #(
    .INIT(8'h04)) 
    \s20[28]_i_2 
       (.I0(\ds_b2_reg[0]_rep_n_0 ),
        .I1(s_st2[28]),
        .I2(ds_zero_b2_reg_rep_n_0),
        .O(s_sh[28]));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[3]_i_2 
       (.I0(ds_zero_b2),
        .I1(s_st2[4]),
        .I2(ds_b2[0]),
        .I3(s_st2[3]),
        .I4(\t_b2_reg_n_0_[3] ),
        .O(\s20[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[3]_i_3 
       (.I0(ds_zero_b2),
        .I1(s_st2[3]),
        .I2(ds_b2[0]),
        .I3(s_st2[2]),
        .I4(\t_b2_reg_n_0_[2] ),
        .O(\s20[3]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[3]_i_4 
       (.I0(ds_zero_b2),
        .I1(s_st2[2]),
        .I2(ds_b2[0]),
        .I3(s_st2[1]),
        .I4(\t_b2_reg_n_0_[1] ),
        .O(\s20[3]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[3]_i_5 
       (.I0(ds_zero_b2),
        .I1(s_st2[1]),
        .I2(ds_b2[0]),
        .I3(s_st2[0]),
        .I4(\t_b2_reg_n_0_[0] ),
        .O(\s20[3]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[7]_i_2 
       (.I0(ds_zero_b2),
        .I1(s_st2[8]),
        .I2(ds_b2[0]),
        .I3(s_st2[7]),
        .I4(\t_b2_reg_n_0_[7] ),
        .O(\s20[7]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[7]_i_3 
       (.I0(ds_zero_b2),
        .I1(s_st2[7]),
        .I2(ds_b2[0]),
        .I3(s_st2[6]),
        .I4(\t_b2_reg_n_0_[6] ),
        .O(\s20[7]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[7]_i_4 
       (.I0(ds_zero_b2),
        .I1(s_st2[6]),
        .I2(ds_b2[0]),
        .I3(s_st2[5]),
        .I4(\t_b2_reg_n_0_[5] ),
        .O(\s20[7]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[7]_i_5 
       (.I0(ds_zero_b2),
        .I1(s_st2[5]),
        .I2(ds_b2[0]),
        .I3(s_st2[4]),
        .I4(\t_b2_reg_n_0_[4] ),
        .O(\s20[7]_i_5_n_0 ));
  FDRE \s20_reg[0] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[3]_i_1_n_7 ),
        .Q(\s20_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \s20_reg[10] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[11]_i_1_n_5 ),
        .Q(on_s20[10]),
        .R(1'b0));
  FDRE \s20_reg[11] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[11]_i_1_n_4 ),
        .Q(on_s20[11]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \s20_reg[11]_i_1 
       (.CI(\s20_reg[7]_i_1_n_0 ),
        .CO({\s20_reg[11]_i_1_n_0 ,\NLW_s20_reg[11]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\t_b2_reg_n_0_[11] ,\t_b2_reg_n_0_[10] ,\t_b2_reg_n_0_[9] ,\t_b2_reg_n_0_[8] }),
        .O({\s20_reg[11]_i_1_n_4 ,\s20_reg[11]_i_1_n_5 ,\s20_reg[11]_i_1_n_6 ,\s20_reg[11]_i_1_n_7 }),
        .S({\s20[11]_i_2_n_0 ,\s20[11]_i_3_n_0 ,\s20[11]_i_4_n_0 ,\s20[11]_i_5_n_0 }));
  FDRE \s20_reg[12] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[15]_i_1_n_7 ),
        .Q(on_s20[12]),
        .R(1'b0));
  FDRE \s20_reg[13] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[15]_i_1_n_6 ),
        .Q(on_s20[13]),
        .R(1'b0));
  FDRE \s20_reg[14] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[15]_i_1_n_5 ),
        .Q(on_s20[14]),
        .R(1'b0));
  FDRE \s20_reg[15] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[15]_i_1_n_4 ),
        .Q(on_s20[15]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \s20_reg[15]_i_1 
       (.CI(\s20_reg[11]_i_1_n_0 ),
        .CO({\s20_reg[15]_i_1_n_0 ,\NLW_s20_reg[15]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\t_b2_reg_n_0_[15] ,\t_b2_reg_n_0_[14] ,\t_b2_reg_n_0_[13] ,\t_b2_reg_n_0_[12] }),
        .O({\s20_reg[15]_i_1_n_4 ,\s20_reg[15]_i_1_n_5 ,\s20_reg[15]_i_1_n_6 ,\s20_reg[15]_i_1_n_7 }),
        .S({\s20[15]_i_2_n_0 ,\s20[15]_i_3_n_0 ,\s20[15]_i_4_n_0 ,\s20[15]_i_5_n_0 }));
  FDRE \s20_reg[16] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[19]_i_1_n_7 ),
        .Q(on_s20[16]),
        .R(1'b0));
  FDRE \s20_reg[17] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[19]_i_1_n_6 ),
        .Q(on_s20[17]),
        .R(1'b0));
  FDRE \s20_reg[18] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[19]_i_1_n_5 ),
        .Q(on_s20[18]),
        .R(1'b0));
  FDRE \s20_reg[19] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[19]_i_1_n_4 ),
        .Q(on_s20[19]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \s20_reg[19]_i_1 
       (.CI(\s20_reg[15]_i_1_n_0 ),
        .CO({\s20_reg[19]_i_1_n_0 ,\NLW_s20_reg[19]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\t_b2_reg_n_0_[19] ,\t_b2_reg_n_0_[18] ,\t_b2_reg_n_0_[17] ,\t_b2_reg_n_0_[16] }),
        .O({\s20_reg[19]_i_1_n_4 ,\s20_reg[19]_i_1_n_5 ,\s20_reg[19]_i_1_n_6 ,\s20_reg[19]_i_1_n_7 }),
        .S({\s20[19]_i_2_n_0 ,\s20[19]_i_3_n_0 ,\s20[19]_i_4_n_0 ,\s20[19]_i_5_n_0 }));
  FDRE \s20_reg[1] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[3]_i_1_n_6 ),
        .Q(\s20_reg_n_0_[1] ),
        .R(1'b0));
  FDRE \s20_reg[20] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[23]_i_1_n_7 ),
        .Q(on_s20[20]),
        .R(1'b0));
  FDRE \s20_reg[21] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[23]_i_1_n_6 ),
        .Q(on_s20[21]),
        .R(1'b0));
  FDRE \s20_reg[22] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[23]_i_1_n_5 ),
        .Q(on_s20[22]),
        .R(1'b0));
  FDRE \s20_reg[23] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[23]_i_1_n_4 ),
        .Q(on_s20[23]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \s20_reg[23]_i_1 
       (.CI(\s20_reg[19]_i_1_n_0 ),
        .CO({\s20_reg[23]_i_1_n_0 ,\NLW_s20_reg[23]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\t_b2_reg_n_0_[20] }),
        .O({\s20_reg[23]_i_1_n_4 ,\s20_reg[23]_i_1_n_5 ,\s20_reg[23]_i_1_n_6 ,\s20_reg[23]_i_1_n_7 }),
        .S({s_sh[23:21],\s20[23]_i_5_n_0 }));
  FDRE \s20_reg[24] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[27]_i_1_n_7 ),
        .Q(on_s20[24]),
        .R(1'b0));
  FDRE \s20_reg[25] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[27]_i_1_n_6 ),
        .Q(on_s20[25]),
        .R(1'b0));
  FDRE \s20_reg[26] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[27]_i_1_n_5 ),
        .Q(on_s20[26]),
        .R(1'b0));
  FDRE \s20_reg[27] 
       (.C(clk),
        .CE(v_b2),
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
        .S(s_sh[27:24]));
  FDRE \s20_reg[28] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[28]_i_1_n_7 ),
        .Q(on_s20[28]),
        .R(1'b0));
  CARRY4 \s20_reg[28]_i_1 
       (.CI(\s20_reg[27]_i_1_n_0 ),
        .CO(\NLW_s20_reg[28]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_s20_reg[28]_i_1_O_UNCONNECTED [3:1],\s20_reg[28]_i_1_n_7 }),
        .S({1'b0,1'b0,1'b0,s_sh[28]}));
  FDRE \s20_reg[2] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[3]_i_1_n_5 ),
        .Q(\s20_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \s20_reg[3] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[3]_i_1_n_4 ),
        .Q(\s20_reg_n_0_[3] ),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \s20_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\s20_reg[3]_i_1_n_0 ,\NLW_s20_reg[3]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\t_b2_reg_n_0_[3] ,\t_b2_reg_n_0_[2] ,\t_b2_reg_n_0_[1] ,\t_b2_reg_n_0_[0] }),
        .O({\s20_reg[3]_i_1_n_4 ,\s20_reg[3]_i_1_n_5 ,\s20_reg[3]_i_1_n_6 ,\s20_reg[3]_i_1_n_7 }),
        .S({\s20[3]_i_2_n_0 ,\s20[3]_i_3_n_0 ,\s20[3]_i_4_n_0 ,\s20[3]_i_5_n_0 }));
  FDRE \s20_reg[4] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[7]_i_1_n_7 ),
        .Q(on_s20[4]),
        .R(1'b0));
  FDRE \s20_reg[5] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[7]_i_1_n_6 ),
        .Q(on_s20[5]),
        .R(1'b0));
  FDRE \s20_reg[6] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[7]_i_1_n_5 ),
        .Q(on_s20[6]),
        .R(1'b0));
  FDRE \s20_reg[7] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[7]_i_1_n_4 ),
        .Q(on_s20[7]),
        .R(1'b0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \s20_reg[7]_i_1 
       (.CI(\s20_reg[3]_i_1_n_0 ),
        .CO({\s20_reg[7]_i_1_n_0 ,\NLW_s20_reg[7]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\t_b2_reg_n_0_[7] ,\t_b2_reg_n_0_[6] ,\t_b2_reg_n_0_[5] ,\t_b2_reg_n_0_[4] }),
        .O({\s20_reg[7]_i_1_n_4 ,\s20_reg[7]_i_1_n_5 ,\s20_reg[7]_i_1_n_6 ,\s20_reg[7]_i_1_n_7 }),
        .S({\s20[7]_i_2_n_0 ,\s20[7]_i_3_n_0 ,\s20[7]_i_4_n_0 ,\s20[7]_i_5_n_0 }));
  FDRE \s20_reg[8] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[11]_i_1_n_7 ),
        .Q(on_s20[8]),
        .R(1'b0));
  FDRE \s20_reg[9] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[11]_i_1_n_6 ),
        .Q(on_s20[9]),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    \s_q[0]_i_1 
       (.I0(any_valid),
        .I1(on_s20[4]),
        .I2(rom_mf_q_reg_0[1]),
        .I3(rom_mf_q_reg_0[0]),
        .I4(out[0]),
        .O(any_valid_reg[0]));
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    \s_q[10]_i_1 
       (.I0(any_valid),
        .I1(on_s20[14]),
        .I2(rom_mf_q_reg_0[1]),
        .I3(rom_mf_q_reg_0[0]),
        .I4(out[10]),
        .O(any_valid_reg[10]));
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    \s_q[11]_i_1 
       (.I0(any_valid),
        .I1(on_s20[15]),
        .I2(rom_mf_q_reg_0[1]),
        .I3(rom_mf_q_reg_0[0]),
        .I4(out[11]),
        .O(any_valid_reg[11]));
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    \s_q[12]_i_1 
       (.I0(any_valid),
        .I1(on_s20[16]),
        .I2(rom_mf_q_reg_0[1]),
        .I3(rom_mf_q_reg_0[0]),
        .I4(out[12]),
        .O(any_valid_reg[12]));
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    \s_q[13]_i_1 
       (.I0(any_valid),
        .I1(on_s20[17]),
        .I2(rom_mf_q_reg_0[1]),
        .I3(rom_mf_q_reg_0[0]),
        .I4(out[13]),
        .O(any_valid_reg[13]));
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    \s_q[14]_i_1 
       (.I0(any_valid),
        .I1(on_s20[18]),
        .I2(rom_mf_q_reg_0[1]),
        .I3(rom_mf_q_reg_0[0]),
        .I4(out[14]),
        .O(any_valid_reg[14]));
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    \s_q[15]_i_1 
       (.I0(any_valid),
        .I1(on_s20[19]),
        .I2(rom_mf_q_reg_0[1]),
        .I3(rom_mf_q_reg_0[0]),
        .I4(out[15]),
        .O(any_valid_reg[15]));
  LUT6 #(
    .INIT(64'hFFFFFFFFEA2A2A2A)) 
    \s_q[16]_i_1 
       (.I0(out[16]),
        .I1(rom_mf_q_reg_0[0]),
        .I2(rom_mf_q_reg_0[1]),
        .I3(on_s20[20]),
        .I4(any_valid),
        .I5(guard),
        .O(\acc_reg[16] ));
  LUT6 #(
    .INIT(64'h0001000000000000)) 
    \s_q[16]_i_2 
       (.I0(any_valid_reg[20]),
        .I1(any_valid_reg[21]),
        .I2(any_valid_reg[23]),
        .I3(any_valid_reg[22]),
        .I4(\s_q[16]_i_3_n_0 ),
        .I5(\s_q[16]_i_4_n_0 ),
        .O(guard));
  LUT6 #(
    .INIT(64'h00053305FF05FF05)) 
    \s_q[16]_i_3 
       (.I0(out[19]),
        .I1(on_s20[23]),
        .I2(out[20]),
        .I3(first_a_reg_0),
        .I4(on_s20[24]),
        .I5(any_valid),
        .O(\s_q[16]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000015001555)) 
    \s_q[16]_i_4 
       (.I0(any_valid_reg[16]),
        .I1(any_valid),
        .I2(on_s20[20]),
        .I3(first_a_reg_0),
        .I4(out[16]),
        .I5(any_valid_reg[17]),
        .O(\s_q[16]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    \s_q[17]_i_1 
       (.I0(any_valid),
        .I1(on_s20[21]),
        .I2(rom_mf_q_reg_0[1]),
        .I3(rom_mf_q_reg_0[0]),
        .I4(out[17]),
        .O(any_valid_reg[16]));
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    \s_q[18]_i_1 
       (.I0(any_valid),
        .I1(on_s20[22]),
        .I2(rom_mf_q_reg_0[1]),
        .I3(rom_mf_q_reg_0[0]),
        .I4(out[18]),
        .O(any_valid_reg[17]));
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    \s_q[19]_i_1 
       (.I0(any_valid),
        .I1(on_s20[23]),
        .I2(rom_mf_q_reg_0[1]),
        .I3(rom_mf_q_reg_0[0]),
        .I4(out[19]),
        .O(any_valid_reg[18]));
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    \s_q[1]_i_1 
       (.I0(any_valid),
        .I1(on_s20[5]),
        .I2(rom_mf_q_reg_0[1]),
        .I3(rom_mf_q_reg_0[0]),
        .I4(out[1]),
        .O(any_valid_reg[1]));
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    \s_q[20]_i_1 
       (.I0(any_valid),
        .I1(on_s20[24]),
        .I2(rom_mf_q_reg_0[1]),
        .I3(rom_mf_q_reg_0[0]),
        .I4(out[20]),
        .O(any_valid_reg[19]));
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    \s_q[21]_i_1 
       (.I0(any_valid),
        .I1(on_s20[25]),
        .I2(rom_mf_q_reg_0[1]),
        .I3(rom_mf_q_reg_0[0]),
        .I4(out[21]),
        .O(any_valid_reg[20]));
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    \s_q[22]_i_1 
       (.I0(any_valid),
        .I1(on_s20[26]),
        .I2(rom_mf_q_reg_0[1]),
        .I3(rom_mf_q_reg_0[0]),
        .I4(out[22]),
        .O(any_valid_reg[21]));
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    \s_q[23]_i_1 
       (.I0(any_valid),
        .I1(on_s20[27]),
        .I2(rom_mf_q_reg_0[1]),
        .I3(rom_mf_q_reg_0[0]),
        .I4(out[23]),
        .O(any_valid_reg[22]));
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    \s_q[2]_i_1 
       (.I0(any_valid),
        .I1(on_s20[6]),
        .I2(rom_mf_q_reg_0[1]),
        .I3(rom_mf_q_reg_0[0]),
        .I4(out[2]),
        .O(any_valid_reg[2]));
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    \s_q[3]_i_1 
       (.I0(any_valid),
        .I1(on_s20[7]),
        .I2(rom_mf_q_reg_0[1]),
        .I3(rom_mf_q_reg_0[0]),
        .I4(out[3]),
        .O(any_valid_reg[3]));
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    \s_q[4]_i_1 
       (.I0(any_valid),
        .I1(on_s20[8]),
        .I2(rom_mf_q_reg_0[1]),
        .I3(rom_mf_q_reg_0[0]),
        .I4(out[4]),
        .O(any_valid_reg[4]));
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    \s_q[5]_i_1 
       (.I0(any_valid),
        .I1(on_s20[9]),
        .I2(rom_mf_q_reg_0[1]),
        .I3(rom_mf_q_reg_0[0]),
        .I4(out[5]),
        .O(any_valid_reg[5]));
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    \s_q[6]_i_1 
       (.I0(any_valid),
        .I1(on_s20[10]),
        .I2(rom_mf_q_reg_0[1]),
        .I3(rom_mf_q_reg_0[0]),
        .I4(out[6]),
        .O(any_valid_reg[6]));
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    \s_q[7]_i_1 
       (.I0(any_valid),
        .I1(on_s20[11]),
        .I2(rom_mf_q_reg_0[1]),
        .I3(rom_mf_q_reg_0[0]),
        .I4(out[7]),
        .O(any_valid_reg[7]));
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    \s_q[8]_i_1 
       (.I0(any_valid),
        .I1(on_s20[12]),
        .I2(rom_mf_q_reg_0[1]),
        .I3(rom_mf_q_reg_0[0]),
        .I4(out[8]),
        .O(any_valid_reg[8]));
  LUT5 #(
    .INIT(32'h8FFF8000)) 
    \s_q[9]_i_1 
       (.I0(any_valid),
        .I1(on_s20[13]),
        .I2(rom_mf_q_reg_0[1]),
        .I3(rom_mf_q_reg_0[0]),
        .I4(out[9]),
        .O(any_valid_reg[9]));
  LUT3 #(
    .INIT(8'h02)) 
    s_st1_inferred_i_1
       (.I0(on_s20[28]),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(\ds_b2_reg[4]_rep_n_0 ),
        .O(s_st1[28]));
  LUT4 #(
    .INIT(16'h00E2)) 
    s_st1_inferred_i_10
       (.I0(on_s20[19]),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(on_s20[27]),
        .I3(\ds_b2_reg[4]_rep_n_0 ),
        .O(s_st1[19]));
  LUT4 #(
    .INIT(16'h00E2)) 
    s_st1_inferred_i_11
       (.I0(on_s20[18]),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(on_s20[26]),
        .I3(\ds_b2_reg[4]_rep_n_0 ),
        .O(s_st1[18]));
  LUT4 #(
    .INIT(16'h00E2)) 
    s_st1_inferred_i_12
       (.I0(on_s20[17]),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(on_s20[25]),
        .I3(\ds_b2_reg[4]_rep_n_0 ),
        .O(s_st1[17]));
  LUT4 #(
    .INIT(16'h00E2)) 
    s_st1_inferred_i_13
       (.I0(on_s20[16]),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(on_s20[24]),
        .I3(\ds_b2_reg[4]_rep_n_0 ),
        .O(s_st1[16]));
  LUT4 #(
    .INIT(16'h00E2)) 
    s_st1_inferred_i_14
       (.I0(on_s20[15]),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(on_s20[23]),
        .I3(\ds_b2_reg[4]_rep_n_0 ),
        .O(s_st1[15]));
  LUT4 #(
    .INIT(16'h00E2)) 
    s_st1_inferred_i_15
       (.I0(on_s20[14]),
        .I1(ds_b2[3]),
        .I2(on_s20[22]),
        .I3(ds_b2[4]),
        .O(s_st1[14]));
  LUT4 #(
    .INIT(16'h00E2)) 
    s_st1_inferred_i_16
       (.I0(on_s20[13]),
        .I1(ds_b2[3]),
        .I2(on_s20[21]),
        .I3(ds_b2[4]),
        .O(s_st1[13]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    s_st1_inferred_i_17
       (.I0(on_s20[20]),
        .I1(ds_b2[3]),
        .I2(on_s20[28]),
        .I3(ds_b2[4]),
        .I4(on_s20[12]),
        .O(s_st1[12]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    s_st1_inferred_i_18
       (.I0(on_s20[19]),
        .I1(ds_b2[3]),
        .I2(on_s20[27]),
        .I3(ds_b2[4]),
        .I4(on_s20[11]),
        .O(s_st1[11]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    s_st1_inferred_i_19
       (.I0(on_s20[18]),
        .I1(ds_b2[3]),
        .I2(on_s20[26]),
        .I3(ds_b2[4]),
        .I4(on_s20[10]),
        .O(s_st1[10]));
  LUT3 #(
    .INIT(8'h02)) 
    s_st1_inferred_i_2
       (.I0(on_s20[27]),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(\ds_b2_reg[4]_rep_n_0 ),
        .O(s_st1[27]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    s_st1_inferred_i_20
       (.I0(on_s20[17]),
        .I1(ds_b2[3]),
        .I2(on_s20[25]),
        .I3(ds_b2[4]),
        .I4(on_s20[9]),
        .O(s_st1[9]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    s_st1_inferred_i_21
       (.I0(on_s20[16]),
        .I1(ds_b2[3]),
        .I2(on_s20[24]),
        .I3(ds_b2[4]),
        .I4(on_s20[8]),
        .O(s_st1[8]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    s_st1_inferred_i_22
       (.I0(on_s20[15]),
        .I1(ds_b2[3]),
        .I2(on_s20[23]),
        .I3(ds_b2[4]),
        .I4(on_s20[7]),
        .O(s_st1[7]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    s_st1_inferred_i_23
       (.I0(on_s20[14]),
        .I1(ds_b2[3]),
        .I2(on_s20[22]),
        .I3(ds_b2[4]),
        .I4(on_s20[6]),
        .O(s_st1[6]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    s_st1_inferred_i_24
       (.I0(on_s20[13]),
        .I1(ds_b2[3]),
        .I2(on_s20[21]),
        .I3(ds_b2[4]),
        .I4(on_s20[5]),
        .O(s_st1[5]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st1_inferred_i_25
       (.I0(on_s20[28]),
        .I1(on_s20[12]),
        .I2(ds_b2[3]),
        .I3(on_s20[20]),
        .I4(ds_b2[4]),
        .I5(on_s20[4]),
        .O(s_st1[4]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st1_inferred_i_26
       (.I0(on_s20[27]),
        .I1(on_s20[11]),
        .I2(ds_b2[3]),
        .I3(on_s20[19]),
        .I4(ds_b2[4]),
        .I5(\s20_reg_n_0_[3] ),
        .O(s_st1[3]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st1_inferred_i_27
       (.I0(on_s20[26]),
        .I1(on_s20[10]),
        .I2(ds_b2[3]),
        .I3(on_s20[18]),
        .I4(ds_b2[4]),
        .I5(\s20_reg_n_0_[2] ),
        .O(s_st1[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st1_inferred_i_28
       (.I0(on_s20[25]),
        .I1(on_s20[9]),
        .I2(ds_b2[3]),
        .I3(on_s20[17]),
        .I4(ds_b2[4]),
        .I5(\s20_reg_n_0_[1] ),
        .O(s_st1[1]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st1_inferred_i_29
       (.I0(on_s20[24]),
        .I1(on_s20[8]),
        .I2(ds_b2[3]),
        .I3(on_s20[16]),
        .I4(ds_b2[4]),
        .I5(\s20_reg_n_0_[0] ),
        .O(s_st1[0]));
  LUT3 #(
    .INIT(8'h02)) 
    s_st1_inferred_i_3
       (.I0(on_s20[26]),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(\ds_b2_reg[4]_rep_n_0 ),
        .O(s_st1[26]));
  LUT3 #(
    .INIT(8'h02)) 
    s_st1_inferred_i_4
       (.I0(on_s20[25]),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(\ds_b2_reg[4]_rep_n_0 ),
        .O(s_st1[25]));
  LUT3 #(
    .INIT(8'h02)) 
    s_st1_inferred_i_5
       (.I0(on_s20[24]),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(\ds_b2_reg[4]_rep_n_0 ),
        .O(s_st1[24]));
  LUT3 #(
    .INIT(8'h02)) 
    s_st1_inferred_i_6
       (.I0(on_s20[23]),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(\ds_b2_reg[4]_rep_n_0 ),
        .O(s_st1[23]));
  LUT3 #(
    .INIT(8'h02)) 
    s_st1_inferred_i_7
       (.I0(on_s20[22]),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(\ds_b2_reg[4]_rep_n_0 ),
        .O(s_st1[22]));
  LUT3 #(
    .INIT(8'h02)) 
    s_st1_inferred_i_8
       (.I0(on_s20[21]),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(\ds_b2_reg[4]_rep_n_0 ),
        .O(s_st1[21]));
  LUT4 #(
    .INIT(16'h00E2)) 
    s_st1_inferred_i_9
       (.I0(on_s20[20]),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(on_s20[28]),
        .I3(\ds_b2_reg[4]_rep_n_0 ),
        .O(s_st1[20]));
  LUT3 #(
    .INIT(8'h02)) 
    s_st2_inferred_i_1
       (.I0(s_st1[28]),
        .I1(\ds_b2_reg[1]_rep_n_0 ),
        .I2(\ds_b2_reg[2]_rep_n_0 ),
        .O(s_st2[28]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st2_inferred_i_10
       (.I0(s_st1[25]),
        .I1(s_st1[21]),
        .I2(\ds_b2_reg[1]_rep_n_0 ),
        .I3(s_st1[23]),
        .I4(\ds_b2_reg[2]_rep_n_0 ),
        .I5(s_st1[19]),
        .O(s_st2[19]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st2_inferred_i_11
       (.I0(s_st1[24]),
        .I1(s_st1[20]),
        .I2(\ds_b2_reg[1]_rep_n_0 ),
        .I3(s_st1[22]),
        .I4(\ds_b2_reg[2]_rep_n_0 ),
        .I5(s_st1[18]),
        .O(s_st2[18]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st2_inferred_i_12
       (.I0(s_st1[23]),
        .I1(s_st1[19]),
        .I2(\ds_b2_reg[1]_rep_n_0 ),
        .I3(s_st1[21]),
        .I4(\ds_b2_reg[2]_rep_n_0 ),
        .I5(s_st1[17]),
        .O(s_st2[17]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st2_inferred_i_13
       (.I0(s_st1[22]),
        .I1(s_st1[18]),
        .I2(\ds_b2_reg[1]_rep_n_0 ),
        .I3(s_st1[20]),
        .I4(\ds_b2_reg[2]_rep_n_0 ),
        .I5(s_st1[16]),
        .O(s_st2[16]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st2_inferred_i_14
       (.I0(s_st1[21]),
        .I1(s_st1[17]),
        .I2(\ds_b2_reg[1]_rep_n_0 ),
        .I3(s_st1[19]),
        .I4(\ds_b2_reg[2]_rep_n_0 ),
        .I5(s_st1[15]),
        .O(s_st2[15]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st2_inferred_i_15
       (.I0(s_st1[20]),
        .I1(s_st1[16]),
        .I2(ds_b2[1]),
        .I3(s_st1[18]),
        .I4(ds_b2[2]),
        .I5(s_st1[14]),
        .O(s_st2[14]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st2_inferred_i_16
       (.I0(s_st1[19]),
        .I1(s_st1[15]),
        .I2(ds_b2[1]),
        .I3(s_st1[17]),
        .I4(ds_b2[2]),
        .I5(s_st1[13]),
        .O(s_st2[13]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st2_inferred_i_17
       (.I0(s_st1[18]),
        .I1(s_st1[14]),
        .I2(ds_b2[1]),
        .I3(s_st1[16]),
        .I4(ds_b2[2]),
        .I5(s_st1[12]),
        .O(s_st2[12]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st2_inferred_i_18
       (.I0(s_st1[17]),
        .I1(s_st1[13]),
        .I2(ds_b2[1]),
        .I3(s_st1[15]),
        .I4(ds_b2[2]),
        .I5(s_st1[11]),
        .O(s_st2[11]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st2_inferred_i_19
       (.I0(s_st1[16]),
        .I1(s_st1[12]),
        .I2(ds_b2[1]),
        .I3(s_st1[14]),
        .I4(ds_b2[2]),
        .I5(s_st1[10]),
        .O(s_st2[10]));
  LUT3 #(
    .INIT(8'h02)) 
    s_st2_inferred_i_2
       (.I0(s_st1[27]),
        .I1(\ds_b2_reg[1]_rep_n_0 ),
        .I2(\ds_b2_reg[2]_rep_n_0 ),
        .O(s_st2[27]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st2_inferred_i_20
       (.I0(s_st1[15]),
        .I1(s_st1[11]),
        .I2(ds_b2[1]),
        .I3(s_st1[13]),
        .I4(ds_b2[2]),
        .I5(s_st1[9]),
        .O(s_st2[9]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st2_inferred_i_21
       (.I0(s_st1[14]),
        .I1(s_st1[10]),
        .I2(ds_b2[1]),
        .I3(s_st1[12]),
        .I4(ds_b2[2]),
        .I5(s_st1[8]),
        .O(s_st2[8]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st2_inferred_i_22
       (.I0(s_st1[13]),
        .I1(s_st1[9]),
        .I2(ds_b2[1]),
        .I3(s_st1[11]),
        .I4(ds_b2[2]),
        .I5(s_st1[7]),
        .O(s_st2[7]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st2_inferred_i_23
       (.I0(s_st1[12]),
        .I1(s_st1[8]),
        .I2(ds_b2[1]),
        .I3(s_st1[10]),
        .I4(ds_b2[2]),
        .I5(s_st1[6]),
        .O(s_st2[6]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st2_inferred_i_24
       (.I0(s_st1[11]),
        .I1(s_st1[7]),
        .I2(ds_b2[1]),
        .I3(s_st1[9]),
        .I4(ds_b2[2]),
        .I5(s_st1[5]),
        .O(s_st2[5]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st2_inferred_i_25
       (.I0(s_st1[10]),
        .I1(s_st1[6]),
        .I2(ds_b2[1]),
        .I3(s_st1[8]),
        .I4(ds_b2[2]),
        .I5(s_st1[4]),
        .O(s_st2[4]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st2_inferred_i_26
       (.I0(s_st1[9]),
        .I1(s_st1[5]),
        .I2(ds_b2[1]),
        .I3(s_st1[7]),
        .I4(ds_b2[2]),
        .I5(s_st1[3]),
        .O(s_st2[3]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st2_inferred_i_27
       (.I0(s_st1[8]),
        .I1(s_st1[4]),
        .I2(ds_b2[1]),
        .I3(s_st1[6]),
        .I4(ds_b2[2]),
        .I5(s_st1[2]),
        .O(s_st2[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st2_inferred_i_28
       (.I0(s_st1[7]),
        .I1(s_st1[3]),
        .I2(ds_b2[1]),
        .I3(s_st1[5]),
        .I4(ds_b2[2]),
        .I5(s_st1[1]),
        .O(s_st2[1]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st2_inferred_i_29
       (.I0(s_st1[6]),
        .I1(s_st1[2]),
        .I2(ds_b2[1]),
        .I3(s_st1[4]),
        .I4(ds_b2[2]),
        .I5(s_st1[0]),
        .O(s_st2[0]));
  LUT4 #(
    .INIT(16'h00E2)) 
    s_st2_inferred_i_3
       (.I0(s_st1[26]),
        .I1(\ds_b2_reg[1]_rep_n_0 ),
        .I2(s_st1[28]),
        .I3(\ds_b2_reg[2]_rep_n_0 ),
        .O(s_st2[26]));
  LUT4 #(
    .INIT(16'h00E2)) 
    s_st2_inferred_i_4
       (.I0(s_st1[25]),
        .I1(\ds_b2_reg[1]_rep_n_0 ),
        .I2(s_st1[27]),
        .I3(\ds_b2_reg[2]_rep_n_0 ),
        .O(s_st2[25]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    s_st2_inferred_i_5
       (.I0(s_st1[26]),
        .I1(\ds_b2_reg[1]_rep_n_0 ),
        .I2(s_st1[28]),
        .I3(\ds_b2_reg[2]_rep_n_0 ),
        .I4(s_st1[24]),
        .O(s_st2[24]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    s_st2_inferred_i_6
       (.I0(s_st1[25]),
        .I1(\ds_b2_reg[1]_rep_n_0 ),
        .I2(s_st1[27]),
        .I3(\ds_b2_reg[2]_rep_n_0 ),
        .I4(s_st1[23]),
        .O(s_st2[23]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st2_inferred_i_7
       (.I0(s_st1[28]),
        .I1(s_st1[24]),
        .I2(\ds_b2_reg[1]_rep_n_0 ),
        .I3(s_st1[26]),
        .I4(\ds_b2_reg[2]_rep_n_0 ),
        .I5(s_st1[22]),
        .O(s_st2[22]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st2_inferred_i_8
       (.I0(s_st1[27]),
        .I1(s_st1[23]),
        .I2(\ds_b2_reg[1]_rep_n_0 ),
        .I3(s_st1[25]),
        .I4(\ds_b2_reg[2]_rep_n_0 ),
        .I5(s_st1[21]),
        .O(s_st2[21]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    s_st2_inferred_i_9
       (.I0(s_st1[26]),
        .I1(s_st1[22]),
        .I2(\ds_b2_reg[1]_rep_n_0 ),
        .I3(s_st1[24]),
        .I4(\ds_b2_reg[2]_rep_n_0 ),
        .I5(s_st1[20]),
        .O(s_st2[20]));
  LUT6 #(
    .INIT(64'hFFFFFFFFEFECECEC)) 
    \t_b2[0]_i_1 
       (.I0(\t_b2[1]_i_2_n_0 ),
        .I1(\t_b2[0]_i_2_n_0 ),
        .I2(\dn_b_reg_n_0_[0] ),
        .I3(\dn_b_reg_n_0_[1] ),
        .I4(\t_b2[2]_i_2_n_0 ),
        .I5(\t_b2[0]_i_3_n_0 ),
        .O(\t_b2[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAA300000AA000000)) 
    \t_b2[0]_i_2 
       (.I0(\t_b2[4]_i_3_n_0 ),
        .I1(\dn_b_reg_n_0_[3] ),
        .I2(\dn_b_reg_n_0_[4] ),
        .I3(\dn_b_reg_n_0_[2] ),
        .I4(\t_b2[0]_i_4_n_0 ),
        .I5(m_b[16]),
        .O(\t_b2[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h000B000000080000)) 
    \t_b2[0]_i_3 
       (.I0(m_b[8]),
        .I1(\dn_b_reg_n_0_[3] ),
        .I2(\dn_b_reg_n_0_[4] ),
        .I3(\dn_b_reg_n_0_[2] ),
        .I4(\t_b2[0]_i_4_n_0 ),
        .I5(m_b[0]),
        .O(\t_b2[0]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \t_b2[0]_i_4 
       (.I0(\dn_b_reg_n_0_[0] ),
        .I1(\dn_b_reg_n_0_[1] ),
        .O(\t_b2[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \t_b2[10]_i_1 
       (.I0(\t_b2[12]_i_2_n_0 ),
        .I1(\t_b2[13]_i_3_n_0 ),
        .I2(\dn_b_reg_n_0_[1] ),
        .I3(\dn_b_reg_n_0_[0] ),
        .I4(\t_b2[10]_i_2_n_0 ),
        .I5(\t_b2[11]_i_2_n_0 ),
        .O(\t_b2[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000030300000BB88)) 
    \t_b2[10]_i_2 
       (.I0(m_b[14]),
        .I1(\dn_b_reg_n_0_[2] ),
        .I2(m_b[18]),
        .I3(m_b[10]),
        .I4(\dn_b_reg_n_0_[4] ),
        .I5(\dn_b_reg_n_0_[3] ),
        .O(\t_b2[10]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \t_b2[11]_i_1 
       (.I0(\t_b2[13]_i_3_n_0 ),
        .I1(\t_b2[14]_i_3_n_0 ),
        .I2(\dn_b_reg_n_0_[1] ),
        .I3(\dn_b_reg_n_0_[0] ),
        .I4(\t_b2[11]_i_2_n_0 ),
        .I5(\t_b2[12]_i_2_n_0 ),
        .O(\t_b2[11]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000030300000BB88)) 
    \t_b2[11]_i_2 
       (.I0(m_b[15]),
        .I1(\dn_b_reg_n_0_[2] ),
        .I2(m_b[19]),
        .I3(m_b[11]),
        .I4(\dn_b_reg_n_0_[4] ),
        .I5(\dn_b_reg_n_0_[3] ),
        .O(\t_b2[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \t_b2[12]_i_1 
       (.I0(\t_b2[14]_i_3_n_0 ),
        .I1(\t_b2[14]_i_4_n_0 ),
        .I2(\dn_b_reg_n_0_[1] ),
        .I3(\dn_b_reg_n_0_[0] ),
        .I4(\t_b2[12]_i_2_n_0 ),
        .I5(\t_b2[13]_i_3_n_0 ),
        .O(\t_b2[12]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h000C00FA)) 
    \t_b2[12]_i_2 
       (.I0(m_b[12]),
        .I1(m_b[16]),
        .I2(\dn_b_reg_n_0_[3] ),
        .I3(\dn_b_reg_n_0_[4] ),
        .I4(\dn_b_reg_n_0_[2] ),
        .O(\t_b2[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \t_b2[13]_i_1 
       (.I0(\t_b2[14]_i_4_n_0 ),
        .I1(\t_b2[13]_i_2_n_0 ),
        .I2(\dn_b_reg_n_0_[1] ),
        .I3(\dn_b_reg_n_0_[0] ),
        .I4(\t_b2[13]_i_3_n_0 ),
        .I5(\t_b2[14]_i_3_n_0 ),
        .O(\t_b2[13]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h000E)) 
    \t_b2[13]_i_2 
       (.I0(m_b[16]),
        .I1(\dn_b_reg_n_0_[2] ),
        .I2(\dn_b_reg_n_0_[4] ),
        .I3(\dn_b_reg_n_0_[3] ),
        .O(\t_b2[13]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h000A000C)) 
    \t_b2[13]_i_3 
       (.I0(m_b[17]),
        .I1(m_b[13]),
        .I2(\dn_b_reg_n_0_[3] ),
        .I3(\dn_b_reg_n_0_[4] ),
        .I4(\dn_b_reg_n_0_[2] ),
        .O(\t_b2[13]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h4545454444454444)) 
    \t_b2[14]_i_1 
       (.I0(dn_zero_b),
        .I1(\t_b2[14]_i_2_n_0 ),
        .I2(\dn_b_reg_n_0_[1] ),
        .I3(\dn_b_reg_n_0_[0] ),
        .I4(\t_b2[14]_i_3_n_0 ),
        .I5(\t_b2[14]_i_4_n_0 ),
        .O(\t_b2[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0A000000FC000000)) 
    \t_b2[14]_i_2 
       (.I0(m_b[17]),
        .I1(m_b[16]),
        .I2(\dn_b_reg_n_0_[2] ),
        .I3(\t_b2[16]_i_3_n_0 ),
        .I4(\dn_b_reg_n_0_[1] ),
        .I5(\dn_b_reg_n_0_[0] ),
        .O(\t_b2[14]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h000A000C)) 
    \t_b2[14]_i_3 
       (.I0(m_b[18]),
        .I1(m_b[14]),
        .I2(\dn_b_reg_n_0_[3] ),
        .I3(\dn_b_reg_n_0_[4] ),
        .I4(\dn_b_reg_n_0_[2] ),
        .O(\t_b2[14]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h000A000C)) 
    \t_b2[14]_i_4 
       (.I0(m_b[19]),
        .I1(m_b[15]),
        .I2(\dn_b_reg_n_0_[3] ),
        .I3(\dn_b_reg_n_0_[4] ),
        .I4(\dn_b_reg_n_0_[2] ),
        .O(\t_b2[14]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFC8000800)) 
    \t_b2[15]_i_1 
       (.I0(m_b[17]),
        .I1(\dn_b_reg_n_0_[1] ),
        .I2(\dn_b_reg_n_0_[0] ),
        .I3(\t_b2[18]_i_2_n_0 ),
        .I4(m_b[18]),
        .I5(\t_b2[15]_i_2_n_0 ),
        .O(\t_b2[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000000E0E0FF00)) 
    \t_b2[15]_i_2 
       (.I0(m_b[16]),
        .I1(\dn_b_reg_n_0_[2] ),
        .I2(\t_b2[16]_i_3_n_0 ),
        .I3(\t_b2[14]_i_4_n_0 ),
        .I4(\dn_b_reg_n_0_[0] ),
        .I5(\dn_b_reg_n_0_[1] ),
        .O(\t_b2[15]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFC8000800)) 
    \t_b2[16]_i_1 
       (.I0(m_b[18]),
        .I1(\dn_b_reg_n_0_[1] ),
        .I2(\dn_b_reg_n_0_[0] ),
        .I3(\t_b2[18]_i_2_n_0 ),
        .I4(m_b[19]),
        .I5(\t_b2[16]_i_2_n_0 ),
        .O(\t_b2[16]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000000A00FC00)) 
    \t_b2[16]_i_2 
       (.I0(m_b[17]),
        .I1(m_b[16]),
        .I2(\dn_b_reg_n_0_[2] ),
        .I3(\t_b2[16]_i_3_n_0 ),
        .I4(\dn_b_reg_n_0_[0] ),
        .I5(\dn_b_reg_n_0_[1] ),
        .O(\t_b2[16]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \t_b2[16]_i_3 
       (.I0(\dn_b_reg_n_0_[4] ),
        .I1(\dn_b_reg_n_0_[3] ),
        .O(\t_b2[16]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFCAF0000FCA00000)) 
    \t_b2[17]_i_1 
       (.I0(m_b[19]),
        .I1(m_b[18]),
        .I2(\dn_b_reg_n_0_[1] ),
        .I3(\dn_b_reg_n_0_[0] ),
        .I4(\t_b2[18]_i_2_n_0 ),
        .I5(m_b[17]),
        .O(\t_b2[17]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0050504000005040)) 
    \t_b2[18]_i_1 
       (.I0(dn_zero_b),
        .I1(m_b[18]),
        .I2(\t_b2[18]_i_2_n_0 ),
        .I3(\dn_b_reg_n_0_[1] ),
        .I4(\dn_b_reg_n_0_[0] ),
        .I5(m_b[19]),
        .O(\t_b2[18]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h01)) 
    \t_b2[18]_i_2 
       (.I0(\dn_b_reg_n_0_[3] ),
        .I1(\dn_b_reg_n_0_[4] ),
        .I2(\dn_b_reg_n_0_[2] ),
        .O(\t_b2[18]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \t_b2[19]_i_1 
       (.I0(v_b),
        .I1(dn_zero_b),
        .O(t_b2));
  LUT6 #(
    .INIT(64'h0000000000030002)) 
    \t_b2[19]_i_2 
       (.I0(\dn_b_reg_n_0_[0] ),
        .I1(\dn_b_reg_n_0_[3] ),
        .I2(\dn_b_reg_n_0_[4] ),
        .I3(\dn_b_reg_n_0_[2] ),
        .I4(m_b[19]),
        .I5(\dn_b_reg_n_0_[1] ),
        .O(\t_b2[19]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h5544504400445044)) 
    \t_b2[1]_i_1 
       (.I0(dn_zero_b),
        .I1(\t_b2[1]_i_2_n_0 ),
        .I2(\t_b2[2]_i_2_n_0 ),
        .I3(\dn_b_reg_n_0_[0] ),
        .I4(\dn_b_reg_n_0_[1] ),
        .I5(\t_b2[4]_i_2_n_0 ),
        .O(\t_b2[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBAAABAAABAAA)) 
    \t_b2[1]_i_2 
       (.I0(\t_b2[1]_i_3_n_0 ),
        .I1(\dn_b_reg_n_0_[1] ),
        .I2(m_b[17]),
        .I3(\t_b2[1]_i_4_n_0 ),
        .I4(\dn_b_reg_n_0_[2] ),
        .I5(\t_b2[5]_i_3_n_0 ),
        .O(\t_b2[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF8880000F888)) 
    \t_b2[1]_i_3 
       (.I0(m_b[1]),
        .I1(\t_b2[18]_i_2_n_0 ),
        .I2(m_b[9]),
        .I3(\t_b2[1]_i_5_n_0 ),
        .I4(\dn_b_reg_n_0_[1] ),
        .I5(\t_b2[3]_i_2_n_0 ),
        .O(\t_b2[1]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h04)) 
    \t_b2[1]_i_4 
       (.I0(\dn_b_reg_n_0_[3] ),
        .I1(\dn_b_reg_n_0_[4] ),
        .I2(\dn_b_reg_n_0_[2] ),
        .O(\t_b2[1]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h04)) 
    \t_b2[1]_i_5 
       (.I0(\dn_b_reg_n_0_[4] ),
        .I1(\dn_b_reg_n_0_[3] ),
        .I2(\dn_b_reg_n_0_[2] ),
        .O(\t_b2[1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \t_b2[20]_i_1 
       (.I0(dn_zero_b),
        .I1(\dn_b_reg_n_0_[1] ),
        .I2(\dn_b_reg_n_0_[0] ),
        .I3(\dn_b_reg_n_0_[2] ),
        .I4(\dn_b_reg_n_0_[4] ),
        .I5(\dn_b_reg_n_0_[3] ),
        .O(\t_b2[20]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \t_b2[2]_i_1 
       (.I0(\t_b2[3]_i_2_n_0 ),
        .I1(\t_b2[5]_i_2_n_0 ),
        .I2(\dn_b_reg_n_0_[1] ),
        .I3(\dn_b_reg_n_0_[0] ),
        .I4(\t_b2[2]_i_2_n_0 ),
        .I5(\t_b2[4]_i_2_n_0 ),
        .O(\t_b2[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hABABABAAAAABAAAA)) 
    \t_b2[2]_i_2 
       (.I0(\t_b2[2]_i_3_n_0 ),
        .I1(\dn_b_reg_n_0_[2] ),
        .I2(\dn_b_reg_n_0_[4] ),
        .I3(\dn_b_reg_n_0_[3] ),
        .I4(m_b[2]),
        .I5(m_b[10]),
        .O(\t_b2[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000AACC00F00000)) 
    \t_b2[2]_i_3 
       (.I0(m_b[14]),
        .I1(m_b[6]),
        .I2(m_b[18]),
        .I3(\dn_b_reg_n_0_[3] ),
        .I4(\dn_b_reg_n_0_[4] ),
        .I5(\dn_b_reg_n_0_[2] ),
        .O(\t_b2[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFC0CFAFAFC0C0A0A)) 
    \t_b2[3]_i_1 
       (.I0(\t_b2[3]_i_2_n_0 ),
        .I1(\t_b2[5]_i_2_n_0 ),
        .I2(\dn_b_reg_n_0_[0] ),
        .I3(\t_b2[6]_i_2_n_0 ),
        .I4(\dn_b_reg_n_0_[1] ),
        .I5(\t_b2[4]_i_2_n_0 ),
        .O(\t_b2[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hABABABAAAAABAAAA)) 
    \t_b2[3]_i_2 
       (.I0(\t_b2[3]_i_3_n_0 ),
        .I1(\dn_b_reg_n_0_[2] ),
        .I2(\dn_b_reg_n_0_[4] ),
        .I3(\dn_b_reg_n_0_[3] ),
        .I4(m_b[3]),
        .I5(m_b[11]),
        .O(\t_b2[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000AACC00F00000)) 
    \t_b2[3]_i_3 
       (.I0(m_b[15]),
        .I1(m_b[7]),
        .I2(m_b[19]),
        .I3(\dn_b_reg_n_0_[3] ),
        .I4(\dn_b_reg_n_0_[4] ),
        .I5(\dn_b_reg_n_0_[2] ),
        .O(\t_b2[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b2[4]_i_1 
       (.I0(\t_b2[7]_i_2_n_0 ),
        .I1(\t_b2[5]_i_2_n_0 ),
        .I2(\dn_b_reg_n_0_[0] ),
        .I3(\t_b2[6]_i_2_n_0 ),
        .I4(\dn_b_reg_n_0_[1] ),
        .I5(\t_b2[4]_i_2_n_0 ),
        .O(\t_b2[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0A0CFFFF0A0C0000)) 
    \t_b2[4]_i_2 
       (.I0(m_b[16]),
        .I1(m_b[8]),
        .I2(\dn_b_reg_n_0_[4] ),
        .I3(\dn_b_reg_n_0_[3] ),
        .I4(\dn_b_reg_n_0_[2] ),
        .I5(\t_b2[4]_i_3_n_0 ),
        .O(\t_b2[4]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h0FCA)) 
    \t_b2[4]_i_3 
       (.I0(m_b[4]),
        .I1(m_b[12]),
        .I2(\dn_b_reg_n_0_[3] ),
        .I3(\dn_b_reg_n_0_[4] ),
        .O(\t_b2[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFF00CCCCF0F0AAAA)) 
    \t_b2[5]_i_1 
       (.I0(\t_b2[5]_i_2_n_0 ),
        .I1(\t_b2[7]_i_2_n_0 ),
        .I2(\t_b2[6]_i_2_n_0 ),
        .I3(\t_b2[8]_i_2_n_0 ),
        .I4(\dn_b_reg_n_0_[0] ),
        .I5(\dn_b_reg_n_0_[1] ),
        .O(\t_b2[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0A0CFFFF0A0C0000)) 
    \t_b2[5]_i_2 
       (.I0(m_b[17]),
        .I1(m_b[9]),
        .I2(\dn_b_reg_n_0_[4] ),
        .I3(\dn_b_reg_n_0_[3] ),
        .I4(\dn_b_reg_n_0_[2] ),
        .I5(\t_b2[5]_i_3_n_0 ),
        .O(\t_b2[5]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h0A0C)) 
    \t_b2[5]_i_3 
       (.I0(m_b[13]),
        .I1(m_b[5]),
        .I2(\dn_b_reg_n_0_[4] ),
        .I3(\dn_b_reg_n_0_[3] ),
        .O(\t_b2[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \t_b2[6]_i_1 
       (.I0(\t_b2[8]_i_2_n_0 ),
        .I1(\t_b2[9]_i_2_n_0 ),
        .I2(\t_b2[6]_i_2_n_0 ),
        .I3(\dn_b_reg_n_0_[1] ),
        .I4(\dn_b_reg_n_0_[0] ),
        .I5(\t_b2[7]_i_2_n_0 ),
        .O(\t_b2[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0A0CFFFF0A0C0000)) 
    \t_b2[6]_i_2 
       (.I0(m_b[18]),
        .I1(m_b[10]),
        .I2(\dn_b_reg_n_0_[4] ),
        .I3(\dn_b_reg_n_0_[3] ),
        .I4(\dn_b_reg_n_0_[2] ),
        .I5(\t_b2[6]_i_3_n_0 ),
        .O(\t_b2[6]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h0A0C)) 
    \t_b2[6]_i_3 
       (.I0(m_b[14]),
        .I1(m_b[6]),
        .I2(\dn_b_reg_n_0_[4] ),
        .I3(\dn_b_reg_n_0_[3] ),
        .O(\t_b2[6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCCAAFFF0CCAA00F0)) 
    \t_b2[7]_i_1 
       (.I0(\t_b2[8]_i_2_n_0 ),
        .I1(\t_b2[10]_i_2_n_0 ),
        .I2(\t_b2[7]_i_2_n_0 ),
        .I3(\dn_b_reg_n_0_[1] ),
        .I4(\dn_b_reg_n_0_[0] ),
        .I5(\t_b2[9]_i_2_n_0 ),
        .O(\t_b2[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0A0CFFFF0A0C0000)) 
    \t_b2[7]_i_2 
       (.I0(m_b[19]),
        .I1(m_b[11]),
        .I2(\dn_b_reg_n_0_[4] ),
        .I3(\dn_b_reg_n_0_[3] ),
        .I4(\dn_b_reg_n_0_[2] ),
        .I5(\t_b2[7]_i_3_n_0 ),
        .O(\t_b2[7]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h0A0C)) 
    \t_b2[7]_i_3 
       (.I0(m_b[15]),
        .I1(m_b[7]),
        .I2(\dn_b_reg_n_0_[4] ),
        .I3(\dn_b_reg_n_0_[3] ),
        .O(\t_b2[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \t_b2[8]_i_1 
       (.I0(\t_b2[10]_i_2_n_0 ),
        .I1(\t_b2[11]_i_2_n_0 ),
        .I2(\dn_b_reg_n_0_[1] ),
        .I3(\dn_b_reg_n_0_[0] ),
        .I4(\t_b2[8]_i_2_n_0 ),
        .I5(\t_b2[9]_i_2_n_0 ),
        .O(\t_b2[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FFCCF0AA)) 
    \t_b2[8]_i_2 
       (.I0(m_b[8]),
        .I1(m_b[16]),
        .I2(m_b[12]),
        .I3(\dn_b_reg_n_0_[2] ),
        .I4(\dn_b_reg_n_0_[3] ),
        .I5(\dn_b_reg_n_0_[4] ),
        .O(\t_b2[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \t_b2[9]_i_1 
       (.I0(\t_b2[11]_i_2_n_0 ),
        .I1(\t_b2[12]_i_2_n_0 ),
        .I2(\dn_b_reg_n_0_[1] ),
        .I3(\dn_b_reg_n_0_[0] ),
        .I4(\t_b2[9]_i_2_n_0 ),
        .I5(\t_b2[10]_i_2_n_0 ),
        .O(\t_b2[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000030300000BB88)) 
    \t_b2[9]_i_2 
       (.I0(m_b[13]),
        .I1(\dn_b_reg_n_0_[2] ),
        .I2(m_b[17]),
        .I3(m_b[9]),
        .I4(\dn_b_reg_n_0_[4] ),
        .I5(\dn_b_reg_n_0_[3] ),
        .O(\t_b2[9]_i_2_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[0] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[0]_i_1_n_0 ),
        .Q(\t_b2_reg_n_0_[0] ),
        .R(t_b2));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[10] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[10]_i_1_n_0 ),
        .Q(\t_b2_reg_n_0_[10] ),
        .R(t_b2));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[11] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[11]_i_1_n_0 ),
        .Q(\t_b2_reg_n_0_[11] ),
        .R(t_b2));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[12] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[12]_i_1_n_0 ),
        .Q(\t_b2_reg_n_0_[12] ),
        .R(t_b2));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[13] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[13]_i_1_n_0 ),
        .Q(\t_b2_reg_n_0_[13] ),
        .R(t_b2));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[14] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[14]_i_1_n_0 ),
        .Q(\t_b2_reg_n_0_[14] ),
        .R(1'b0));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[15] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[15]_i_1_n_0 ),
        .Q(\t_b2_reg_n_0_[15] ),
        .R(t_b2));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[16] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[16]_i_1_n_0 ),
        .Q(\t_b2_reg_n_0_[16] ),
        .R(t_b2));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[17] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[17]_i_1_n_0 ),
        .Q(\t_b2_reg_n_0_[17] ),
        .R(t_b2));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[18] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[18]_i_1_n_0 ),
        .Q(\t_b2_reg_n_0_[18] ),
        .R(1'b0));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[19] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[19]_i_2_n_0 ),
        .Q(\t_b2_reg_n_0_[19] ),
        .R(t_b2));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[1] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[1]_i_1_n_0 ),
        .Q(\t_b2_reg_n_0_[1] ),
        .R(1'b0));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[20] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[20]_i_1_n_0 ),
        .Q(\t_b2_reg_n_0_[20] ),
        .R(1'b0));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[2] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[2]_i_1_n_0 ),
        .Q(\t_b2_reg_n_0_[2] ),
        .R(t_b2));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[3] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[3]_i_1_n_0 ),
        .Q(\t_b2_reg_n_0_[3] ),
        .R(t_b2));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[4] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[4]_i_1_n_0 ),
        .Q(\t_b2_reg_n_0_[4] ),
        .R(t_b2));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[5] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[5]_i_1_n_0 ),
        .Q(\t_b2_reg_n_0_[5] ),
        .R(t_b2));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[6] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[6]_i_1_n_0 ),
        .Q(\t_b2_reg_n_0_[6] ),
        .R(t_b2));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[7] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[7]_i_1_n_0 ),
        .Q(\t_b2_reg_n_0_[7] ),
        .R(t_b2));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[8] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[8]_i_1_n_0 ),
        .Q(\t_b2_reg_n_0_[8] ),
        .R(t_b2));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[9] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[9]_i_1_n_0 ),
        .Q(\t_b2_reg_n_0_[9] ),
        .R(t_b2));
  softmax_nat_rom u_nat_rom
       (.D({u_nat_rom_n_0,u_nat_rom_n_1,u_nat_rom_n_2,u_nat_rom_n_3,u_nat_rom_n_4}),
        .rom_addr(rom_addr),
        .\rom_k_q_reg[3] (\rom_k_q[3]_i_5_n_0 ),
        .\rom_k_q_reg[3]_0 (\rom_k_q[3]_i_6_n_0 ),
        .\rom_k_q_reg[3]_1 (\rom_k_q[3]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h80000000)) 
    v_a_i_1
       (.I0(Q[3]),
        .I1(s_axis_tvalid),
        .I2(s_axis_tuser),
        .I3(rom_mf_q_reg_0[0]),
        .I4(rom_mf_q_reg_0[1]),
        .O(en0));
  FDRE v_a_reg
       (.C(clk),
        .CE(1'b1),
        .D(en0),
        .Q(v_a),
        .R(p_0_in__0));
  FDRE v_b2_reg
       (.C(clk),
        .CE(1'b1),
        .D(v_b),
        .Q(v_b2),
        .R(p_0_in__0));
  FDRE v_b_reg
       (.C(clk),
        .CE(1'b1),
        .D(v_a),
        .Q(v_b),
        .R(p_0_in__0));
endmodule

module softmax_out_fifo
   (dout_vld_reg_0,
    \FSM_onehot_state_reg[0] ,
    dout,
    D,
    E,
    \dout_reg[8]_0 ,
    \dout_reg[8]_1 ,
    p_0_in__0,
    clk,
    m_axis_tready,
    Q,
    start,
    \credit_reg[5] ,
    \g_top1.pilot_pend ,
    issue,
    busy_reg,
    busy,
    done,
    \wr_ptr_reg[5]_0 ,
    wr_data);
  output dout_vld_reg_0;
  output \FSM_onehot_state_reg[0] ;
  output [8:0]dout;
  output [4:0]D;
  output [0:0]E;
  output \dout_reg[8]_0 ;
  output \dout_reg[8]_1 ;
  input p_0_in__0;
  input clk;
  input m_axis_tready;
  input [1:0]Q;
  input start;
  input [5:0]\credit_reg[5] ;
  input \g_top1.pilot_pend ;
  input issue;
  input busy_reg;
  input busy;
  input done;
  input [0:0]\wr_ptr_reg[5]_0 ;
  input [8:0]wr_data;

  wire [4:0]D;
  wire [0:0]E;
  wire \FSM_onehot_state_reg[0] ;
  wire [1:0]Q;
  wire busy;
  wire busy_reg;
  wire clk;
  wire \credit[4]_i_2_n_0 ;
  wire \credit[5]_i_3_n_0 ;
  wire [5:0]\credit_reg[5] ;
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
  wire \g_top1.pilot_pend ;
  wire issue;
  wire m_axis_tready;
  wire [5:0]p_0_in;
  wire p_0_in__0;
  wire [5:0]p_0_in__0__0;
  wire [4:0]rd_ptr_reg;
  wire \rd_ptr_reg_n_0_[5] ;
  wire start;
  wire [8:0]wr_data;
  wire [4:0]wr_ptr_reg;
  wire [0:0]\wr_ptr_reg[5]_0 ;
  wire \wr_ptr_reg_n_0_[5] ;
  wire [1:0]NLW_mem_reg_0_31_0_5_DOD_UNCONNECTED;
  wire [1:1]NLW_mem_reg_0_31_6_8_DOB_UNCONNECTED;
  wire [1:0]NLW_mem_reg_0_31_6_8_DOC_UNCONNECTED;
  wire [1:0]NLW_mem_reg_0_31_6_8_DOD_UNCONNECTED;

  LUT6 #(
    .INIT(64'hF888888888888888)) 
    \FSM_onehot_state[6]_i_3 
       (.I0(Q[0]),
        .I1(start),
        .I2(dout[8]),
        .I3(Q[1]),
        .I4(dout_vld_reg_0),
        .I5(m_axis_tready),
        .O(\FSM_onehot_state_reg[0] ));
  LUT6 #(
    .INIT(64'hBFFFFFFFAAAAAAAA)) 
    busy_i_2
       (.I0(busy_reg),
        .I1(dout[8]),
        .I2(Q[1]),
        .I3(dout_vld_reg_0),
        .I4(m_axis_tready),
        .I5(busy),
        .O(\dout_reg[8]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT3 #(
    .INIT(8'h69)) 
    \credit[1]_i_1 
       (.I0(\credit_reg[5] [0]),
        .I1(\credit[4]_i_2_n_0 ),
        .I2(\credit_reg[5] [1]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT4 #(
    .INIT(16'h78E1)) 
    \credit[2]_i_1 
       (.I0(\credit_reg[5] [0]),
        .I1(\credit[4]_i_2_n_0 ),
        .I2(\credit_reg[5] [2]),
        .I3(\credit_reg[5] [1]),
        .O(D[1]));
  LUT5 #(
    .INIT(32'h7F80FE01)) 
    \credit[3]_i_1 
       (.I0(\credit_reg[5] [0]),
        .I1(\credit[4]_i_2_n_0 ),
        .I2(\credit_reg[5] [1]),
        .I3(\credit_reg[5] [3]),
        .I4(\credit_reg[5] [2]),
        .O(D[2]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAA9)) 
    \credit[4]_i_1 
       (.I0(\credit_reg[5] [4]),
        .I1(\credit_reg[5] [0]),
        .I2(\credit[4]_i_2_n_0 ),
        .I3(\credit_reg[5] [1]),
        .I4(\credit_reg[5] [3]),
        .I5(\credit_reg[5] [2]),
        .O(D[3]));
  LUT5 #(
    .INIT(32'h00700000)) 
    \credit[4]_i_2 
       (.I0(m_axis_tready),
        .I1(dout_vld_reg_0),
        .I2(issue),
        .I3(\g_top1.pilot_pend ),
        .I4(Q[1]),
        .O(\credit[4]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hDF202020)) 
    \credit[5]_i_1 
       (.I0(Q[1]),
        .I1(\g_top1.pilot_pend ),
        .I2(issue),
        .I3(dout_vld_reg_0),
        .I4(m_axis_tready),
        .O(E));
  LUT5 #(
    .INIT(32'h6AAAAAA9)) 
    \credit[5]_i_2 
       (.I0(\credit_reg[5] [5]),
        .I1(\credit_reg[5] [4]),
        .I2(\credit_reg[5] [2]),
        .I3(\credit_reg[5] [3]),
        .I4(\credit[5]_i_3_n_0 ),
        .O(D[4]));
  LUT4 #(
    .INIT(16'hD554)) 
    \credit[5]_i_3 
       (.I0(\credit_reg[5] [2]),
        .I1(\credit_reg[5] [1]),
        .I2(\credit[4]_i_2_n_0 ),
        .I3(\credit_reg[5] [0]),
        .O(\credit[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hD5555555C0000000)) 
    done_i_1
       (.I0(busy_reg),
        .I1(dout[8]),
        .I2(Q[1]),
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
        .R(p_0_in__0));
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
        .O(p_0_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rd_ptr[1]_i_1 
       (.I0(rd_ptr_reg[0]),
        .I1(rd_ptr_reg[1]),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \rd_ptr[2]_i_1 
       (.I0(rd_ptr_reg[2]),
        .I1(rd_ptr_reg[1]),
        .I2(rd_ptr_reg[0]),
        .O(p_0_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \rd_ptr[3]_i_1 
       (.I0(rd_ptr_reg[3]),
        .I1(rd_ptr_reg[0]),
        .I2(rd_ptr_reg[1]),
        .I3(rd_ptr_reg[2]),
        .O(p_0_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \rd_ptr[4]_i_1 
       (.I0(rd_ptr_reg[4]),
        .I1(rd_ptr_reg[2]),
        .I2(rd_ptr_reg[1]),
        .I3(rd_ptr_reg[0]),
        .I4(rd_ptr_reg[3]),
        .O(p_0_in[4]));
  (* \PinAttr:I4:HOLD_DETOUR  = "145" *) 
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \rd_ptr[5]_i_1 
       (.I0(\rd_ptr_reg_n_0_[5] ),
        .I1(rd_ptr_reg[3]),
        .I2(rd_ptr_reg[0]),
        .I3(rd_ptr_reg[1]),
        .I4(rd_ptr_reg[2]),
        .I5(rd_ptr_reg[4]),
        .O(p_0_in[5]));
  FDRE \rd_ptr_reg[0] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in[0]),
        .Q(rd_ptr_reg[0]),
        .R(p_0_in__0));
  FDRE \rd_ptr_reg[1] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in[1]),
        .Q(rd_ptr_reg[1]),
        .R(p_0_in__0));
  FDRE \rd_ptr_reg[2] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in[2]),
        .Q(rd_ptr_reg[2]),
        .R(p_0_in__0));
  FDRE \rd_ptr_reg[3] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in[3]),
        .Q(rd_ptr_reg[3]),
        .R(p_0_in__0));
  FDRE \rd_ptr_reg[4] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in[4]),
        .Q(rd_ptr_reg[4]),
        .R(p_0_in__0));
  FDRE \rd_ptr_reg[5] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in[5]),
        .Q(\rd_ptr_reg_n_0_[5] ),
        .R(p_0_in__0));
  LUT1 #(
    .INIT(2'h1)) 
    \wr_ptr[0]_i_1 
       (.I0(wr_ptr_reg[0]),
        .O(p_0_in__0__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \wr_ptr[1]_i_1 
       (.I0(wr_ptr_reg[0]),
        .I1(wr_ptr_reg[1]),
        .O(p_0_in__0__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \wr_ptr[2]_i_1 
       (.I0(wr_ptr_reg[2]),
        .I1(wr_ptr_reg[1]),
        .I2(wr_ptr_reg[0]),
        .O(p_0_in__0__0[2]));
  (* \PinAttr:I2:HOLD_DETOUR  = "191" *) 
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \wr_ptr[3]_i_1 
       (.I0(wr_ptr_reg[3]),
        .I1(wr_ptr_reg[0]),
        .I2(wr_ptr_reg[1]),
        .I3(wr_ptr_reg[2]),
        .O(p_0_in__0__0[3]));
  (* \PinAttr:I2:HOLD_DETOUR  = "191" *) 
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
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
        .R(p_0_in__0));
  FDRE \wr_ptr_reg[1] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0__0[1]),
        .Q(wr_ptr_reg[1]),
        .R(p_0_in__0));
  FDRE \wr_ptr_reg[2] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0__0[2]),
        .Q(wr_ptr_reg[2]),
        .R(p_0_in__0));
  FDRE \wr_ptr_reg[3] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0__0[3]),
        .Q(wr_ptr_reg[3]),
        .R(p_0_in__0));
  FDRE \wr_ptr_reg[4] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0__0[4]),
        .Q(wr_ptr_reg[4]),
        .R(p_0_in__0));
  FDRE \wr_ptr_reg[5] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0__0[5]),
        .Q(\wr_ptr_reg_n_0_[5] ),
        .R(p_0_in__0));
endmodule

module softmax_recip
   (out,
    vld_o_reg,
    E,
    t1_start,
    D,
    rd_is_last_reg,
    \mode_full_q_reg[1] ,
    mul_b,
    \mul_b_reg[24]_0 ,
    \FSM_onehot_state_reg[1] ,
    \FSM_onehot_state_reg[5] ,
    rq_vld,
    Q,
    first,
    \rm_reg[23]_i_3_0 ,
    in6,
    \g_top1.pilot_pend_reg ,
    \g_top1.pilot_pend_reg_0 ,
    \rd_cnt_reg[7] ,
    \rd_cnt_reg[7]_0 ,
    \rd_cnt_reg[7]_1 ,
    \rd_cnt_reg[6] ,
    rd_is_last_reg_0,
    rd_is_last_reg_1,
    issue,
    \g_top1.pilot_pend ,
    iss_run_reg,
    p_0_in__0,
    clk,
    \g_seed_lut.sh_r_reg[3]_0 ,
    \g_seed_lut.sh_r_reg[2]_0 ,
    \g_seed_lut.idx_r_reg[5]_0 ,
    \it_cnt_reg[2]_0 ,
    \s_q_reg[16]_0 ,
    guard);
  output [23:0]out;
  output vld_o_reg;
  output [0:0]E;
  output t1_start;
  output [7:0]D;
  output rd_is_last_reg;
  output \mode_full_q_reg[1] ;
  output [7:0]mul_b;
  output [24:0]\mul_b_reg[24]_0 ;
  output \FSM_onehot_state_reg[1] ;
  output \FSM_onehot_state_reg[5] ;
  input rq_vld;
  input [4:0]Q;
  input first;
  input [24:0]\rm_reg[23]_i_3_0 ;
  input [23:0]in6;
  input [0:0]\g_top1.pilot_pend_reg ;
  input \g_top1.pilot_pend_reg_0 ;
  input [7:0]\rd_cnt_reg[7] ;
  input [7:0]\rd_cnt_reg[7]_0 ;
  input \rd_cnt_reg[7]_1 ;
  input \rd_cnt_reg[6] ;
  input rd_is_last_reg_0;
  input rd_is_last_reg_1;
  input issue;
  input \g_top1.pilot_pend ;
  input [1:0]iss_run_reg;
  input p_0_in__0;
  input clk;
  input [23:0]\g_seed_lut.sh_r_reg[3]_0 ;
  input [2:0]\g_seed_lut.sh_r_reg[2]_0 ;
  input [5:0]\g_seed_lut.idx_r_reg[5]_0 ;
  input [2:0]\it_cnt_reg[2]_0 ;
  input [0:0]\s_q_reg[16]_0 ;
  input guard;

  wire [7:0]D;
  wire [0:0]E;
  wire \FSM_onehot_state_reg[1] ;
  wire \FSM_onehot_state_reg[5] ;
  wire \FSM_sequential_st[0]_i_1_n_0 ;
  wire \FSM_sequential_st[1]_i_1_n_0 ;
  wire \FSM_sequential_st[2]_i_1_n_0 ;
  wire \FSM_sequential_st[2]_i_3_n_0 ;
  wire [4:0]Q;
  wire clk;
  wire first;
  wire g0_b0_n_0;
  wire g0_b10_n_0;
  wire g0_b11_n_0;
  wire g0_b12_n_0;
  wire g0_b13_n_0;
  wire g0_b14_n_0;
  wire g0_b15_n_0;
  wire g0_b1_n_0;
  wire g0_b2_n_0;
  wire g0_b3_n_0;
  wire g0_b4_n_0;
  wire g0_b5_n_0;
  wire g0_b6_n_0;
  wire g0_b7_n_0;
  wire g0_b8_n_0;
  wire g0_b9_n_0;
  wire [5:0]\g_seed_lut.idx_r ;
  wire [5:0]\g_seed_lut.idx_r_reg[5]_0 ;
  wire [3:0]\g_seed_lut.sh_r ;
  wire [2:0]\g_seed_lut.sh_r_reg[2]_0 ;
  wire [23:0]\g_seed_lut.sh_r_reg[3]_0 ;
  wire \g_top1.pilot_pend ;
  wire [0:0]\g_top1.pilot_pend_reg ;
  wire \g_top1.pilot_pend_reg_0 ;
  wire guard;
  wire [23:0]in6;
  wire [23:0]in8;
  wire [1:0]iss_run_reg;
  wire issue;
  wire it_cnt;
  wire \it_cnt[0]_i_1_n_0 ;
  wire \it_cnt[1]_i_1_n_0 ;
  wire \it_cnt[2]_i_1_n_0 ;
  wire [2:0]\it_cnt_reg[2]_0 ;
  wire \it_cnt_reg_n_0_[0] ;
  wire \it_cnt_reg_n_0_[1] ;
  wire \it_cnt_reg_n_0_[2] ;
  wire \mode_full_q_reg[1] ;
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
  (* RTL_KEEP = "true" *) wire [23:0]out;
  wire p_0_in__0;
  wire \rd_cnt_reg[6] ;
  wire [7:0]\rd_cnt_reg[7] ;
  wire [7:0]\rd_cnt_reg[7]_0 ;
  wire \rd_cnt_reg[7]_1 ;
  wire rd_is_last_reg;
  wire rd_is_last_reg_0;
  wire rd_is_last_reg_1;
  wire \rm[0]_i_1_n_0 ;
  wire \rm[0]_i_2_n_0 ;
  wire \rm[0]_i_3_n_0 ;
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
  wire \rm[17]_i_3_n_0 ;
  wire \rm[18]_i_1_n_0 ;
  wire \rm[18]_i_2_n_0 ;
  wire \rm[19]_i_1_n_0 ;
  wire \rm[19]_i_2_n_0 ;
  wire \rm[19]_i_4_n_0 ;
  wire \rm[19]_i_5_n_0 ;
  wire \rm[19]_i_6_n_0 ;
  wire \rm[19]_i_7_n_0 ;
  wire \rm[1]_i_1_n_0 ;
  wire \rm[1]_i_2_n_0 ;
  wire \rm[1]_i_3_n_0 ;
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
  wire \rm[2]_i_1_n_0 ;
  wire \rm[2]_i_2_n_0 ;
  wire \rm[3]_i_1_n_0 ;
  wire \rm[3]_i_3_n_0 ;
  wire \rm[3]_i_4_n_0 ;
  wire \rm[3]_i_5_n_0 ;
  wire \rm[3]_i_6_n_0 ;
  wire \rm[3]_i_7_n_0 ;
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
  wire \rm_reg[19]_i_3_n_0 ;
  wire [24:0]\rm_reg[23]_i_3_0 ;
  wire \rm_reg[3]_i_2_n_0 ;
  wire \rm_reg[7]_i_2_n_0 ;
  wire rq_vld;
  wire s_q;
  wire \s_q[24]_i_1_n_0 ;
  wire [0:0]\s_q_reg[16]_0 ;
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
  wire t1_start;
  wire vld_o_reg;
  wire \wcnt[0]_i_1_n_0 ;
  wire \wcnt[1]_i_1_n_0 ;
  wire \wcnt[2]_i_1_n_0 ;
  wire \wcnt_reg_n_0_[0] ;
  wire \wcnt_reg_n_0_[1] ;
  wire \wcnt_reg_n_0_[2] ;
  wire [2:0]\NLW_rm_reg[11]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_rm_reg[15]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_rm_reg[19]_i_3_CO_UNCONNECTED ;
  wire [3:0]\NLW_rm_reg[23]_i_3_CO_UNCONNECTED ;
  wire [2:0]\NLW_rm_reg[3]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_rm_reg[7]_i_2_CO_UNCONNECTED ;

  LUT4 #(
    .INIT(16'h1000)) 
    \FSM_onehot_state[6]_i_4 
       (.I0(st[0]),
        .I1(st[1]),
        .I2(st[2]),
        .I3(Q[1]),
        .O(t1_start));
  LUT5 #(
    .INIT(32'hF087F084)) 
    \FSM_sequential_st[0]_i_1 
       (.I0(\FSM_sequential_st[2]_i_3_n_0 ),
        .I1(st[1]),
        .I2(st[0]),
        .I3(st[2]),
        .I4(Q[2]),
        .O(\FSM_sequential_st[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hF0FAEAEAF0FAEAE0)) 
    \FSM_sequential_st[1]_i_1 
       (.I0(st__0[1]),
        .I1(\FSM_sequential_st[2]_i_3_n_0 ),
        .I2(st[1]),
        .I3(st[0]),
        .I4(st[2]),
        .I5(Q[2]),
        .O(\FSM_sequential_st[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h5454545454541444)) 
    \FSM_sequential_st[1]_i_2 
       (.I0(st[2]),
        .I1(st[1]),
        .I2(st[0]),
        .I3(\it_cnt_reg_n_0_[0] ),
        .I4(\it_cnt_reg_n_0_[1] ),
        .I5(\it_cnt_reg_n_0_[2] ),
        .O(st__0[1]));
  LUT6 #(
    .INIT(64'hFFFA2A2AFFFA2A20)) 
    \FSM_sequential_st[2]_i_1 
       (.I0(st__0[2]),
        .I1(\FSM_sequential_st[2]_i_3_n_0 ),
        .I2(st[1]),
        .I3(st[0]),
        .I4(st[2]),
        .I5(Q[2]),
        .O(\FSM_sequential_st[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000004000000004)) 
    \FSM_sequential_st[2]_i_2 
       (.I0(st[2]),
        .I1(st[0]),
        .I2(\it_cnt_reg_n_0_[0] ),
        .I3(\it_cnt_reg_n_0_[1] ),
        .I4(\it_cnt_reg_n_0_[2] ),
        .I5(st[1]),
        .O(st__0[2]));
  LUT3 #(
    .INIT(8'hEF)) 
    \FSM_sequential_st[2]_i_3 
       (.I0(\wcnt_reg_n_0_[1] ),
        .I1(\wcnt_reg_n_0_[0] ),
        .I2(\wcnt_reg_n_0_[2] ),
        .O(\FSM_sequential_st[2]_i_3_n_0 ));
  (* FSM_ENCODED_STATES = "R_IDLE:000,R_LOD:001,R_M2:011,R_M1:010,R_DONE:100" *) 
  FDRE \FSM_sequential_st_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_st[0]_i_1_n_0 ),
        .Q(st[0]),
        .R(p_0_in__0));
  (* FSM_ENCODED_STATES = "R_IDLE:000,R_LOD:001,R_M2:011,R_M1:010,R_DONE:100" *) 
  FDRE \FSM_sequential_st_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_st[1]_i_1_n_0 ),
        .Q(st[1]),
        .R(p_0_in__0));
  (* FSM_ENCODED_STATES = "R_IDLE:000,R_LOD:001,R_M2:011,R_M1:010,R_DONE:100" *) 
  FDRE \FSM_sequential_st_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_st[2]_i_1_n_0 ),
        .Q(st[2]),
        .R(p_0_in__0));
  LUT2 #(
    .INIT(4'h8)) 
    first_a_i_2
       (.I0(iss_run_reg[1]),
        .I1(iss_run_reg[0]),
        .O(\mode_full_q_reg[1] ));
  LUT6 #(
    .INIT(64'h555555D5000000C0)) 
    first_i_1
       (.I0(rq_vld),
        .I1(Q[1]),
        .I2(st[2]),
        .I3(st[1]),
        .I4(st[0]),
        .I5(first),
        .O(vld_o_reg));
  LUT6 #(
    .INIT(64'hF4F66A25F8FACDEA)) 
    g0_b0
       (.I0(\g_seed_lut.idx_r [0]),
        .I1(\g_seed_lut.idx_r [1]),
        .I2(\g_seed_lut.idx_r [2]),
        .I3(\g_seed_lut.idx_r [3]),
        .I4(\g_seed_lut.idx_r [4]),
        .I5(\g_seed_lut.idx_r [5]),
        .O(g0_b0_n_0));
  LUT6 #(
    .INIT(64'hA7B61E3B3718DF19)) 
    g0_b1
       (.I0(\g_seed_lut.idx_r [0]),
        .I1(\g_seed_lut.idx_r [1]),
        .I2(\g_seed_lut.idx_r [2]),
        .I3(\g_seed_lut.idx_r [3]),
        .I4(\g_seed_lut.idx_r [4]),
        .I5(\g_seed_lut.idx_r [5]),
        .O(g0_b1_n_0));
  LUT6 #(
    .INIT(64'h8F1E39C66666DA55)) 
    g0_b10
       (.I0(\g_seed_lut.idx_r [0]),
        .I1(\g_seed_lut.idx_r [1]),
        .I2(\g_seed_lut.idx_r [2]),
        .I3(\g_seed_lut.idx_r [3]),
        .I4(\g_seed_lut.idx_r [4]),
        .I5(\g_seed_lut.idx_r [5]),
        .O(g0_b10_n_0));
  LUT6 #(
    .INIT(64'h80FE07C1E1E1C633)) 
    g0_b11
       (.I0(\g_seed_lut.idx_r [0]),
        .I1(\g_seed_lut.idx_r [1]),
        .I2(\g_seed_lut.idx_r [2]),
        .I3(\g_seed_lut.idx_r [3]),
        .I4(\g_seed_lut.idx_r [4]),
        .I5(\g_seed_lut.idx_r [5]),
        .O(g0_b11_n_0));
  LUT6 #(
    .INIT(64'h8001FFC01FE03E0F)) 
    g0_b12
       (.I0(\g_seed_lut.idx_r [0]),
        .I1(\g_seed_lut.idx_r [1]),
        .I2(\g_seed_lut.idx_r [2]),
        .I3(\g_seed_lut.idx_r [3]),
        .I4(\g_seed_lut.idx_r [4]),
        .I5(\g_seed_lut.idx_r [5]),
        .O(g0_b12_n_0));
  LUT6 #(
    .INIT(64'h8000003FFFE001FF)) 
    g0_b13
       (.I0(\g_seed_lut.idx_r [0]),
        .I1(\g_seed_lut.idx_r [1]),
        .I2(\g_seed_lut.idx_r [2]),
        .I3(\g_seed_lut.idx_r [3]),
        .I4(\g_seed_lut.idx_r [4]),
        .I5(\g_seed_lut.idx_r [5]),
        .O(g0_b13_n_0));
  LUT6 #(
    .INIT(64'h80000000001FFFFF)) 
    g0_b14
       (.I0(\g_seed_lut.idx_r [0]),
        .I1(\g_seed_lut.idx_r [1]),
        .I2(\g_seed_lut.idx_r [2]),
        .I3(\g_seed_lut.idx_r [3]),
        .I4(\g_seed_lut.idx_r [4]),
        .I5(\g_seed_lut.idx_r [5]),
        .O(g0_b14_n_0));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    g0_b15
       (.I0(\g_seed_lut.idx_r [0]),
        .I1(\g_seed_lut.idx_r [1]),
        .I2(\g_seed_lut.idx_r [2]),
        .I3(\g_seed_lut.idx_r [3]),
        .I4(\g_seed_lut.idx_r [4]),
        .I5(\g_seed_lut.idx_r [5]),
        .O(g0_b15_n_0));
  LUT6 #(
    .INIT(64'hA1FF163F499733AB)) 
    g0_b2
       (.I0(\g_seed_lut.idx_r [0]),
        .I1(\g_seed_lut.idx_r [1]),
        .I2(\g_seed_lut.idx_r [2]),
        .I3(\g_seed_lut.idx_r [3]),
        .I4(\g_seed_lut.idx_r [4]),
        .I5(\g_seed_lut.idx_r [5]),
        .O(g0_b2_n_0));
  LUT6 #(
    .INIT(64'h8249D7A6B69AA1AF)) 
    g0_b3
       (.I0(\g_seed_lut.idx_r [0]),
        .I1(\g_seed_lut.idx_r [1]),
        .I2(\g_seed_lut.idx_r [2]),
        .I3(\g_seed_lut.idx_r [3]),
        .I4(\g_seed_lut.idx_r [4]),
        .I5(\g_seed_lut.idx_r [5]),
        .O(g0_b3_n_0));
  LUT6 #(
    .INIT(64'h942F6C7C49500C12)) 
    g0_b4
       (.I0(\g_seed_lut.idx_r [0]),
        .I1(\g_seed_lut.idx_r [1]),
        .I2(\g_seed_lut.idx_r [2]),
        .I3(\g_seed_lut.idx_r [3]),
        .I4(\g_seed_lut.idx_r [4]),
        .I5(\g_seed_lut.idx_r [5]),
        .O(g0_b4_n_0));
  LUT6 #(
    .INIT(64'h8D4F2817D094471A)) 
    g0_b5
       (.I0(\g_seed_lut.idx_r [0]),
        .I1(\g_seed_lut.idx_r [1]),
        .I2(\g_seed_lut.idx_r [2]),
        .I3(\g_seed_lut.idx_r [3]),
        .I4(\g_seed_lut.idx_r [4]),
        .I5(\g_seed_lut.idx_r [5]),
        .O(g0_b5_n_0));
  LUT6 #(
    .INIT(64'h8325B00D6047D758)) 
    g0_b6
       (.I0(\g_seed_lut.idx_r [0]),
        .I1(\g_seed_lut.idx_r [1]),
        .I2(\g_seed_lut.idx_r [2]),
        .I3(\g_seed_lut.idx_r [3]),
        .I4(\g_seed_lut.idx_r [4]),
        .I5(\g_seed_lut.idx_r [5]),
        .O(g0_b6_n_0));
  LUT6 #(
    .INIT(64'h80E36AA9803298CC)) 
    g0_b7
       (.I0(\g_seed_lut.idx_r [0]),
        .I1(\g_seed_lut.idx_r [1]),
        .I2(\g_seed_lut.idx_r [2]),
        .I3(\g_seed_lut.idx_r [3]),
        .I4(\g_seed_lut.idx_r [4]),
        .I5(\g_seed_lut.idx_r [5]),
        .O(g0_b7_n_0));
  LUT6 #(
    .INIT(64'hD54A4CCE000E4A90)) 
    g0_b8
       (.I0(\g_seed_lut.idx_r [0]),
        .I1(\g_seed_lut.idx_r [1]),
        .I2(\g_seed_lut.idx_r [2]),
        .I3(\g_seed_lut.idx_r [3]),
        .I4(\g_seed_lut.idx_r [4]),
        .I5(\g_seed_lut.idx_r [5]),
        .O(g0_b8_n_0));
  LUT6 #(
    .INIT(64'hB326DA5AAAAB6CE0)) 
    g0_b9
       (.I0(\g_seed_lut.idx_r [0]),
        .I1(\g_seed_lut.idx_r [1]),
        .I2(\g_seed_lut.idx_r [2]),
        .I3(\g_seed_lut.idx_r [3]),
        .I4(\g_seed_lut.idx_r [4]),
        .I5(\g_seed_lut.idx_r [5]),
        .O(g0_b9_n_0));
  FDRE \g_seed_lut.idx_r_reg[0] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.idx_r_reg[5]_0 [0]),
        .Q(\g_seed_lut.idx_r [0]),
        .R(1'b0));
  FDRE \g_seed_lut.idx_r_reg[1] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.idx_r_reg[5]_0 [1]),
        .Q(\g_seed_lut.idx_r [1]),
        .R(1'b0));
  FDRE \g_seed_lut.idx_r_reg[2] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.idx_r_reg[5]_0 [2]),
        .Q(\g_seed_lut.idx_r [2]),
        .R(1'b0));
  FDRE \g_seed_lut.idx_r_reg[3] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.idx_r_reg[5]_0 [3]),
        .Q(\g_seed_lut.idx_r [3]),
        .R(1'b0));
  FDRE \g_seed_lut.idx_r_reg[4] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.idx_r_reg[5]_0 [4]),
        .Q(\g_seed_lut.idx_r [4]),
        .R(1'b0));
  FDRE \g_seed_lut.idx_r_reg[5] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.idx_r_reg[5]_0 [5]),
        .Q(\g_seed_lut.idx_r [5]),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h0010)) 
    \g_seed_lut.sh_r[3]_i_1 
       (.I0(st[2]),
        .I1(st[1]),
        .I2(Q[2]),
        .I3(st[0]),
        .O(s_q));
  FDRE \g_seed_lut.sh_r_reg[0] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[2]_0 [0]),
        .Q(\g_seed_lut.sh_r [0]),
        .R(1'b0));
  FDRE \g_seed_lut.sh_r_reg[1] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[2]_0 [1]),
        .Q(\g_seed_lut.sh_r [1]),
        .R(1'b0));
  FDRE \g_seed_lut.sh_r_reg[2] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[2]_0 [2]),
        .Q(\g_seed_lut.sh_r [2]),
        .R(1'b0));
  FDRE \g_seed_lut.sh_r_reg[3] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .Q(\g_seed_lut.sh_r [3]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hFFFF0DFFFFFF0000)) 
    \g_top1.pilot_pend_i_1 
       (.I0(Q[0]),
        .I1(\g_top1.pilot_pend_reg ),
        .I2(Q[3]),
        .I3(\g_top1.pilot_pend_reg_0 ),
        .I4(t1_start),
        .I5(\g_top1.pilot_pend ),
        .O(\FSM_onehot_state_reg[1] ));
  LUT6 #(
    .INIT(64'hAEFFFFFFAEAEAEAE)) 
    iss_run_i_1
       (.I0(t1_start),
        .I1(Q[4]),
        .I2(\mode_full_q_reg[1] ),
        .I3(rd_is_last_reg_0),
        .I4(issue),
        .I5(\g_top1.pilot_pend_reg_0 ),
        .O(\FSM_onehot_state_reg[5] ));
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
    .INIT(32'h00004430)) 
    \it_cnt[2]_i_2 
       (.I0(\FSM_sequential_st[2]_i_3_n_0 ),
        .I1(st[0]),
        .I2(Q[2]),
        .I3(st[1]),
        .I4(st[2]),
        .O(it_cnt));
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
       (.I0(\s_q_reg_n_0_[0] ),
        .I1(st[0]),
        .I2(\rm_reg[23]_i_3_0 [0]),
        .O(\mul_b[0]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[10]_i_1 
       (.I0(\s_q_reg_n_0_[10] ),
        .I1(st[0]),
        .I2(in6[9]),
        .O(\mul_b[10]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[11]_i_1 
       (.I0(\s_q_reg_n_0_[11] ),
        .I1(st[0]),
        .I2(in6[10]),
        .O(\mul_b[11]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[12]_i_1 
       (.I0(\s_q_reg_n_0_[12] ),
        .I1(st[0]),
        .I2(in6[11]),
        .O(\mul_b[12]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[13]_i_1 
       (.I0(\s_q_reg_n_0_[13] ),
        .I1(st[0]),
        .I2(in6[12]),
        .O(\mul_b[13]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[14]_i_1 
       (.I0(\s_q_reg_n_0_[14] ),
        .I1(st[0]),
        .I2(in6[13]),
        .O(\mul_b[14]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[15]_i_1 
       (.I0(\s_q_reg_n_0_[15] ),
        .I1(st[0]),
        .I2(in6[14]),
        .O(\mul_b[15]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[16]_i_1 
       (.I0(\s_q_reg_n_0_[16] ),
        .I1(st[0]),
        .I2(in6[15]),
        .O(\mul_b[16]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[17]_i_1 
       (.I0(\s_q_reg_n_0_[17] ),
        .I1(st[0]),
        .I2(in6[16]),
        .O(\mul_b[17]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[18]_i_1 
       (.I0(\s_q_reg_n_0_[18] ),
        .I1(st[0]),
        .I2(in6[17]),
        .O(\mul_b[18]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[19]_i_1 
       (.I0(\s_q_reg_n_0_[19] ),
        .I1(st[0]),
        .I2(in6[18]),
        .O(\mul_b[19]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[1]_i_1 
       (.I0(\s_q_reg_n_0_[1] ),
        .I1(st[0]),
        .I2(in6[0]),
        .O(\mul_b[1]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[20]_i_1 
       (.I0(\s_q_reg_n_0_[20] ),
        .I1(st[0]),
        .I2(in6[19]),
        .O(\mul_b[20]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[21]_i_1 
       (.I0(\s_q_reg_n_0_[21] ),
        .I1(st[0]),
        .I2(in6[20]),
        .O(\mul_b[21]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[22]_i_1 
       (.I0(\s_q_reg_n_0_[22] ),
        .I1(st[0]),
        .I2(in6[21]),
        .O(\mul_b[22]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[23]_i_1 
       (.I0(\s_q_reg_n_0_[23] ),
        .I1(st[0]),
        .I2(in6[22]),
        .O(\mul_b[23]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000010FF1000)) 
    \mul_b[24]_i_1 
       (.I0(\wcnt_reg_n_0_[1] ),
        .I1(\wcnt_reg_n_0_[0] ),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(st[1]),
        .I4(st[0]),
        .I5(st[2]),
        .O(\mul_b[24]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[24]_i_2 
       (.I0(\s_q_reg_n_0_[24] ),
        .I1(st[0]),
        .I2(in6[23]),
        .O(\mul_b[24]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[2]_i_1 
       (.I0(\s_q_reg_n_0_[2] ),
        .I1(st[0]),
        .I2(in6[1]),
        .O(\mul_b[2]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[3]_i_1 
       (.I0(\s_q_reg_n_0_[3] ),
        .I1(st[0]),
        .I2(in6[2]),
        .O(\mul_b[3]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[4]_i_1 
       (.I0(\s_q_reg_n_0_[4] ),
        .I1(st[0]),
        .I2(in6[3]),
        .O(\mul_b[4]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[5]_i_1 
       (.I0(\s_q_reg_n_0_[5] ),
        .I1(st[0]),
        .I2(in6[4]),
        .O(\mul_b[5]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[6]_i_1 
       (.I0(\s_q_reg_n_0_[6] ),
        .I1(st[0]),
        .I2(in6[5]),
        .O(\mul_b[6]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[7]_i_1 
       (.I0(\s_q_reg_n_0_[7] ),
        .I1(st[0]),
        .I2(in6[6]),
        .O(\mul_b[7]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[8]_i_1 
       (.I0(\s_q_reg_n_0_[8] ),
        .I1(st[0]),
        .I2(in6[7]),
        .O(\mul_b[8]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \mul_b[9]_i_1 
       (.I0(\s_q_reg_n_0_[9] ),
        .I1(st[0]),
        .I2(in6[8]),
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
  LUT6 #(
    .INIT(64'h02000000FEFFFFFF)) 
    \rd_cnt[0]_i_1 
       (.I0(\rd_cnt_reg[7] [0]),
        .I1(st[0]),
        .I2(st[1]),
        .I3(st[2]),
        .I4(Q[1]),
        .I5(\rd_cnt_reg[7]_0 [0]),
        .O(D[0]));
  LUT4 #(
    .INIT(16'h8BB8)) 
    \rd_cnt[1]_i_1 
       (.I0(\rd_cnt_reg[7] [1]),
        .I1(t1_start),
        .I2(\rd_cnt_reg[7]_0 [0]),
        .I3(\rd_cnt_reg[7]_0 [1]),
        .O(D[1]));
  LUT5 #(
    .INIT(32'h8BB8B8B8)) 
    \rd_cnt[2]_i_1 
       (.I0(\rd_cnt_reg[7] [2]),
        .I1(t1_start),
        .I2(\rd_cnt_reg[7]_0 [2]),
        .I3(\rd_cnt_reg[7]_0 [0]),
        .I4(\rd_cnt_reg[7]_0 [1]),
        .O(D[2]));
  LUT6 #(
    .INIT(64'h8BBBBBBBB8888888)) 
    \rd_cnt[3]_i_1 
       (.I0(\rd_cnt_reg[7] [3]),
        .I1(t1_start),
        .I2(\rd_cnt_reg[7]_0 [1]),
        .I3(\rd_cnt_reg[7]_0 [0]),
        .I4(\rd_cnt_reg[7]_0 [2]),
        .I5(\rd_cnt_reg[7]_0 [3]),
        .O(D[3]));
  LUT4 #(
    .INIT(16'h8BB8)) 
    \rd_cnt[4]_i_1 
       (.I0(\rd_cnt_reg[7] [4]),
        .I1(t1_start),
        .I2(\rd_cnt_reg[7]_0 [4]),
        .I3(\rd_cnt_reg[6] ),
        .O(D[4]));
  LUT5 #(
    .INIT(32'h8BB8B8B8)) 
    \rd_cnt[5]_i_1 
       (.I0(\rd_cnt_reg[7] [5]),
        .I1(t1_start),
        .I2(\rd_cnt_reg[7]_0 [5]),
        .I3(\rd_cnt_reg[6] ),
        .I4(\rd_cnt_reg[7]_0 [4]),
        .O(D[5]));
  LUT6 #(
    .INIT(64'h8BB8B8B8B8B8B8B8)) 
    \rd_cnt[6]_i_1 
       (.I0(\rd_cnt_reg[7] [6]),
        .I1(t1_start),
        .I2(\rd_cnt_reg[7]_0 [6]),
        .I3(\rd_cnt_reg[7]_0 [4]),
        .I4(\rd_cnt_reg[6] ),
        .I5(\rd_cnt_reg[7]_0 [5]),
        .O(D[6]));
  LUT5 #(
    .INIT(32'hFFFFF200)) 
    \rd_cnt[7]_i_2 
       (.I0(Q[0]),
        .I1(\g_top1.pilot_pend_reg ),
        .I2(Q[3]),
        .I3(\g_top1.pilot_pend_reg_0 ),
        .I4(t1_start),
        .O(E));
  LUT5 #(
    .INIT(32'hAAAA3CCC)) 
    \rd_cnt[7]_i_3 
       (.I0(\rd_cnt_reg[7] [7]),
        .I1(\rd_cnt_reg[7]_0 [7]),
        .I2(\rd_cnt_reg[7]_1 ),
        .I3(\rd_cnt_reg[7]_0 [6]),
        .I4(t1_start),
        .O(D[7]));
  LUT6 #(
    .INIT(64'hCCC0C0C0CCCACCCA)) 
    rd_is_last_i_1
       (.I0(rd_is_last_reg_0),
        .I1(rd_is_last_reg_1),
        .I2(Q[4]),
        .I3(issue),
        .I4(\g_top1.pilot_pend ),
        .I5(t1_start),
        .O(rd_is_last_reg));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[0]_i_1 
       (.I0(in8[0]),
        .I1(st[1]),
        .I2(\rm[1]_i_2_n_0 ),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\rm[0]_i_2_n_0 ),
        .O(\rm[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hB8BBB888BBBBBBBB)) 
    \rm[0]_i_2 
       (.I0(\rm[0]_i_3_n_0 ),
        .I1(\g_seed_lut.sh_r [1]),
        .I2(g0_b4_n_0),
        .I3(\g_seed_lut.sh_r [2]),
        .I4(g0_b0_n_0),
        .I5(\g_seed_lut.sh_r [3]),
        .O(\rm[0]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hE2FF)) 
    \rm[0]_i_3 
       (.I0(g0_b2_n_0),
        .I1(\g_seed_lut.sh_r [2]),
        .I2(g0_b6_n_0),
        .I3(\g_seed_lut.sh_r [3]),
        .O(\rm[0]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[10]_i_1 
       (.I0(in8[10]),
        .I1(st[1]),
        .I2(\rm[11]_i_3_n_0 ),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\rm[10]_i_2_n_0 ),
        .O(\rm[10]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rm[10]_i_2 
       (.I0(\rm[12]_i_3_n_0 ),
        .I1(\g_seed_lut.sh_r [1]),
        .I2(\rm[10]_i_3_n_0 ),
        .O(\rm[10]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rm[10]_i_3 
       (.I0(g0_b14_n_0),
        .I1(g0_b6_n_0),
        .I2(\g_seed_lut.sh_r [2]),
        .I3(g0_b10_n_0),
        .I4(\g_seed_lut.sh_r [3]),
        .I5(g0_b2_n_0),
        .O(\rm[10]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[11]_i_1 
       (.I0(in8[11]),
        .I1(st[1]),
        .I2(\rm[12]_i_2_n_0 ),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\rm[11]_i_3_n_0 ),
        .O(\rm[11]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rm[11]_i_3 
       (.I0(\rm[13]_i_3_n_0 ),
        .I1(\g_seed_lut.sh_r [1]),
        .I2(\rm[11]_i_8_n_0 ),
        .O(\rm[11]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hA9AAAAAA)) 
    \rm[11]_i_4 
       (.I0(out[11]),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\rm_reg[23]_i_3_0 [12]),
        .O(\rm[11]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hA9AAAAAA)) 
    \rm[11]_i_5 
       (.I0(out[10]),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\rm_reg[23]_i_3_0 [11]),
        .O(\rm[11]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hA9AAAAAA)) 
    \rm[11]_i_6 
       (.I0(out[9]),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\rm_reg[23]_i_3_0 [10]),
        .O(\rm[11]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hA9AAAAAA)) 
    \rm[11]_i_7 
       (.I0(out[8]),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\rm_reg[23]_i_3_0 [9]),
        .O(\rm[11]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rm[11]_i_8 
       (.I0(g0_b15_n_0),
        .I1(g0_b7_n_0),
        .I2(\g_seed_lut.sh_r [2]),
        .I3(g0_b11_n_0),
        .I4(\g_seed_lut.sh_r [3]),
        .I5(g0_b3_n_0),
        .O(\rm[11]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[12]_i_1 
       (.I0(in8[12]),
        .I1(st[1]),
        .I2(\rm[13]_i_2_n_0 ),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\rm[12]_i_2_n_0 ),
        .O(\rm[12]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rm[12]_i_2 
       (.I0(\rm[14]_i_3_n_0 ),
        .I1(\g_seed_lut.sh_r [1]),
        .I2(\rm[12]_i_3_n_0 ),
        .O(\rm[12]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \rm[12]_i_3 
       (.I0(g0_b8_n_0),
        .I1(\g_seed_lut.sh_r [2]),
        .I2(g0_b12_n_0),
        .I3(\g_seed_lut.sh_r [3]),
        .I4(g0_b4_n_0),
        .O(\rm[12]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[13]_i_1 
       (.I0(in8[13]),
        .I1(st[1]),
        .I2(\rm[14]_i_2_n_0 ),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\rm[13]_i_2_n_0 ),
        .O(\rm[13]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rm[13]_i_2 
       (.I0(\rm[15]_i_8_n_0 ),
        .I1(\g_seed_lut.sh_r [1]),
        .I2(\rm[13]_i_3_n_0 ),
        .O(\rm[13]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \rm[13]_i_3 
       (.I0(g0_b9_n_0),
        .I1(\g_seed_lut.sh_r [2]),
        .I2(g0_b13_n_0),
        .I3(\g_seed_lut.sh_r [3]),
        .I4(g0_b5_n_0),
        .O(\rm[13]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[14]_i_1 
       (.I0(in8[14]),
        .I1(st[1]),
        .I2(\rm[15]_i_3_n_0 ),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\rm[14]_i_2_n_0 ),
        .O(\rm[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    \rm[14]_i_2 
       (.I0(g0_b12_n_0),
        .I1(\g_seed_lut.sh_r [2]),
        .I2(g0_b8_n_0),
        .I3(\g_seed_lut.sh_r [3]),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\rm[14]_i_3_n_0 ),
        .O(\rm[14]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \rm[14]_i_3 
       (.I0(g0_b10_n_0),
        .I1(\g_seed_lut.sh_r [2]),
        .I2(g0_b14_n_0),
        .I3(\g_seed_lut.sh_r [3]),
        .I4(g0_b6_n_0),
        .O(\rm[14]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[15]_i_1 
       (.I0(in8[15]),
        .I1(st[1]),
        .I2(\rm[16]_i_2_n_0 ),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\rm[15]_i_3_n_0 ),
        .O(\rm[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    \rm[15]_i_3 
       (.I0(g0_b13_n_0),
        .I1(\g_seed_lut.sh_r [2]),
        .I2(g0_b9_n_0),
        .I3(\g_seed_lut.sh_r [3]),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\rm[15]_i_8_n_0 ),
        .O(\rm[15]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hA9AAAAAA)) 
    \rm[15]_i_4 
       (.I0(out[15]),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\rm_reg[23]_i_3_0 [16]),
        .O(\rm[15]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hA9AAAAAA)) 
    \rm[15]_i_5 
       (.I0(out[14]),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\rm_reg[23]_i_3_0 [15]),
        .O(\rm[15]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hA9AAAAAA)) 
    \rm[15]_i_6 
       (.I0(out[13]),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\rm_reg[23]_i_3_0 [14]),
        .O(\rm[15]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hA9AAAAAA)) 
    \rm[15]_i_7 
       (.I0(out[12]),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\rm_reg[23]_i_3_0 [13]),
        .O(\rm[15]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \rm[15]_i_8 
       (.I0(g0_b11_n_0),
        .I1(\g_seed_lut.sh_r [2]),
        .I2(g0_b15_n_0),
        .I3(\g_seed_lut.sh_r [3]),
        .I4(g0_b7_n_0),
        .O(\rm[15]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[16]_i_1 
       (.I0(in8[16]),
        .I1(st[1]),
        .I2(\rm[17]_i_2_n_0 ),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\rm[16]_i_2_n_0 ),
        .O(\rm[16]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    \rm[16]_i_2 
       (.I0(g0_b14_n_0),
        .I1(\g_seed_lut.sh_r [2]),
        .I2(g0_b10_n_0),
        .I3(\g_seed_lut.sh_r [3]),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\rm[16]_i_3_n_0 ),
        .O(\rm[16]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h00B8)) 
    \rm[16]_i_3 
       (.I0(g0_b12_n_0),
        .I1(\g_seed_lut.sh_r [2]),
        .I2(g0_b8_n_0),
        .I3(\g_seed_lut.sh_r [3]),
        .O(\rm[16]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[17]_i_1 
       (.I0(in8[17]),
        .I1(st[1]),
        .I2(\rm[18]_i_2_n_0 ),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\rm[17]_i_2_n_0 ),
        .O(\rm[17]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    \rm[17]_i_2 
       (.I0(g0_b15_n_0),
        .I1(\g_seed_lut.sh_r [2]),
        .I2(g0_b11_n_0),
        .I3(\g_seed_lut.sh_r [3]),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\rm[17]_i_3_n_0 ),
        .O(\rm[17]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h00B8)) 
    \rm[17]_i_3 
       (.I0(g0_b13_n_0),
        .I1(\g_seed_lut.sh_r [2]),
        .I2(g0_b9_n_0),
        .I3(\g_seed_lut.sh_r [3]),
        .O(\rm[17]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[18]_i_1 
       (.I0(in8[18]),
        .I1(st[1]),
        .I2(\rm[19]_i_2_n_0 ),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\rm[18]_i_2_n_0 ),
        .O(\rm[18]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    \rm[18]_i_2 
       (.I0(g0_b12_n_0),
        .I1(\g_seed_lut.sh_r [1]),
        .I2(g0_b14_n_0),
        .I3(\g_seed_lut.sh_r [2]),
        .I4(g0_b10_n_0),
        .I5(\g_seed_lut.sh_r [3]),
        .O(\rm[18]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hCEFE0232)) 
    \rm[19]_i_1 
       (.I0(\rm[19]_i_2_n_0 ),
        .I1(st[1]),
        .I2(\g_seed_lut.sh_r [0]),
        .I3(\rm[20]_i_2_n_0 ),
        .I4(in8[19]),
        .O(\rm[19]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    \rm[19]_i_2 
       (.I0(g0_b13_n_0),
        .I1(\g_seed_lut.sh_r [1]),
        .I2(g0_b15_n_0),
        .I3(\g_seed_lut.sh_r [2]),
        .I4(g0_b11_n_0),
        .I5(\g_seed_lut.sh_r [3]),
        .O(\rm[19]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA9AAAAAA)) 
    \rm[19]_i_4 
       (.I0(out[19]),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\rm_reg[23]_i_3_0 [20]),
        .O(\rm[19]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hA9AAAAAA)) 
    \rm[19]_i_5 
       (.I0(out[18]),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\rm_reg[23]_i_3_0 [19]),
        .O(\rm[19]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hA9AAAAAA)) 
    \rm[19]_i_6 
       (.I0(out[17]),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\rm_reg[23]_i_3_0 [18]),
        .O(\rm[19]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hA9AAAAAA)) 
    \rm[19]_i_7 
       (.I0(out[16]),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\rm_reg[23]_i_3_0 [17]),
        .O(\rm[19]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[1]_i_1 
       (.I0(in8[1]),
        .I1(st[1]),
        .I2(\rm[2]_i_2_n_0 ),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\rm[1]_i_2_n_0 ),
        .O(\rm[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFE200E2FFFFFFFF)) 
    \rm[1]_i_2 
       (.I0(g0_b1_n_0),
        .I1(\g_seed_lut.sh_r [2]),
        .I2(g0_b5_n_0),
        .I3(\g_seed_lut.sh_r [1]),
        .I4(\rm[1]_i_3_n_0 ),
        .I5(\g_seed_lut.sh_r [3]),
        .O(\rm[1]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rm[1]_i_3 
       (.I0(g0_b7_n_0),
        .I1(\g_seed_lut.sh_r [2]),
        .I2(g0_b3_n_0),
        .O(\rm[1]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hE2C0E2F3)) 
    \rm[20]_i_1 
       (.I0(\rm[21]_i_2_n_0 ),
        .I1(st[1]),
        .I2(in8[20]),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\rm[20]_i_2_n_0 ),
        .O(\rm[20]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFF4F7)) 
    \rm[20]_i_2 
       (.I0(g0_b14_n_0),
        .I1(\g_seed_lut.sh_r [1]),
        .I2(\g_seed_lut.sh_r [2]),
        .I3(g0_b12_n_0),
        .I4(\g_seed_lut.sh_r [3]),
        .O(\rm[20]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hCEFE0232)) 
    \rm[21]_i_1 
       (.I0(\rm[21]_i_2_n_0 ),
        .I1(st[1]),
        .I2(\g_seed_lut.sh_r [0]),
        .I3(\rm[22]_i_2_n_0 ),
        .I4(in8[21]),
        .O(\rm[21]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000B08)) 
    \rm[21]_i_2 
       (.I0(g0_b15_n_0),
        .I1(\g_seed_lut.sh_r [1]),
        .I2(\g_seed_lut.sh_r [3]),
        .I3(g0_b13_n_0),
        .I4(\g_seed_lut.sh_r [2]),
        .O(\rm[21]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hE2C0E2F3)) 
    \rm[22]_i_1 
       (.I0(\rm[23]_i_4_n_0 ),
        .I1(st[1]),
        .I2(in8[22]),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\rm[22]_i_2_n_0 ),
        .O(\rm[22]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFFFB)) 
    \rm[22]_i_2 
       (.I0(\g_seed_lut.sh_r [1]),
        .I1(g0_b14_n_0),
        .I2(\g_seed_lut.sh_r [3]),
        .I3(\g_seed_lut.sh_r [2]),
        .O(\rm[22]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \rm[23]_i_1 
       (.I0(st[0]),
        .I1(st[2]),
        .O(\rm[23]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h8B88)) 
    \rm[23]_i_2 
       (.I0(in8[23]),
        .I1(st[1]),
        .I2(\g_seed_lut.sh_r [0]),
        .I3(\rm[23]_i_4_n_0 ),
        .O(\rm[23]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h0004)) 
    \rm[23]_i_4 
       (.I0(\g_seed_lut.sh_r [2]),
        .I1(g0_b15_n_0),
        .I2(\g_seed_lut.sh_r [3]),
        .I3(\g_seed_lut.sh_r [1]),
        .O(\rm[23]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hA9AAAAAA)) 
    \rm[23]_i_5 
       (.I0(out[23]),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\rm_reg[23]_i_3_0 [24]),
        .O(\rm[23]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hA9AAAAAA)) 
    \rm[23]_i_6 
       (.I0(out[22]),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\rm_reg[23]_i_3_0 [23]),
        .O(\rm[23]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hA9AAAAAA)) 
    \rm[23]_i_7 
       (.I0(out[21]),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\rm_reg[23]_i_3_0 [22]),
        .O(\rm[23]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hA9AAAAAA)) 
    \rm[23]_i_8 
       (.I0(out[20]),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\rm_reg[23]_i_3_0 [21]),
        .O(\rm[23]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[2]_i_1 
       (.I0(in8[2]),
        .I1(st[1]),
        .I2(\rm[3]_i_3_n_0 ),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\rm[2]_i_2_n_0 ),
        .O(\rm[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBBB888B8BBBBBBBB)) 
    \rm[2]_i_2 
       (.I0(\rm[4]_i_3_n_0 ),
        .I1(\g_seed_lut.sh_r [1]),
        .I2(g0_b2_n_0),
        .I3(\g_seed_lut.sh_r [2]),
        .I4(g0_b6_n_0),
        .I5(\g_seed_lut.sh_r [3]),
        .O(\rm[2]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[3]_i_1 
       (.I0(in8[3]),
        .I1(st[1]),
        .I2(\rm[4]_i_2_n_0 ),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\rm[3]_i_3_n_0 ),
        .O(\rm[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBBB888B8BBBBBBBB)) 
    \rm[3]_i_3 
       (.I0(\rm[5]_i_3_n_0 ),
        .I1(\g_seed_lut.sh_r [1]),
        .I2(g0_b3_n_0),
        .I3(\g_seed_lut.sh_r [2]),
        .I4(g0_b7_n_0),
        .I5(\g_seed_lut.sh_r [3]),
        .O(\rm[3]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hA9AAAAAA)) 
    \rm[3]_i_4 
       (.I0(out[3]),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\rm_reg[23]_i_3_0 [4]),
        .O(\rm[3]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hA9AAAAAA)) 
    \rm[3]_i_5 
       (.I0(out[2]),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\rm_reg[23]_i_3_0 [3]),
        .O(\rm[3]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hA9AAAAAA)) 
    \rm[3]_i_6 
       (.I0(out[1]),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\rm_reg[23]_i_3_0 [2]),
        .O(\rm[3]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hA9AAAAAA)) 
    \rm[3]_i_7 
       (.I0(out[0]),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\rm_reg[23]_i_3_0 [1]),
        .O(\rm[3]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[4]_i_1 
       (.I0(in8[4]),
        .I1(st[1]),
        .I2(\rm[5]_i_2_n_0 ),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\rm[4]_i_2_n_0 ),
        .O(\rm[4]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rm[4]_i_2 
       (.I0(\rm[6]_i_3_n_0 ),
        .I1(\g_seed_lut.sh_r [1]),
        .I2(\rm[4]_i_3_n_0 ),
        .O(\rm[4]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAFA0CFCF)) 
    \rm[4]_i_3 
       (.I0(g0_b8_n_0),
        .I1(g0_b0_n_0),
        .I2(\g_seed_lut.sh_r [2]),
        .I3(g0_b4_n_0),
        .I4(\g_seed_lut.sh_r [3]),
        .O(\rm[4]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[5]_i_1 
       (.I0(in8[5]),
        .I1(st[1]),
        .I2(\rm[6]_i_2_n_0 ),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\rm[5]_i_2_n_0 ),
        .O(\rm[5]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rm[5]_i_2 
       (.I0(\rm[7]_i_8_n_0 ),
        .I1(\g_seed_lut.sh_r [1]),
        .I2(\rm[5]_i_3_n_0 ),
        .O(\rm[5]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAFA0CFCF)) 
    \rm[5]_i_3 
       (.I0(g0_b9_n_0),
        .I1(g0_b1_n_0),
        .I2(\g_seed_lut.sh_r [2]),
        .I3(g0_b5_n_0),
        .I4(\g_seed_lut.sh_r [3]),
        .O(\rm[5]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[6]_i_1 
       (.I0(in8[6]),
        .I1(st[1]),
        .I2(\rm[7]_i_3_n_0 ),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\rm[6]_i_2_n_0 ),
        .O(\rm[6]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rm[6]_i_2 
       (.I0(\rm[8]_i_3_n_0 ),
        .I1(\g_seed_lut.sh_r [1]),
        .I2(\rm[6]_i_3_n_0 ),
        .O(\rm[6]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAFA0CFCF)) 
    \rm[6]_i_3 
       (.I0(g0_b10_n_0),
        .I1(g0_b2_n_0),
        .I2(\g_seed_lut.sh_r [2]),
        .I3(g0_b6_n_0),
        .I4(\g_seed_lut.sh_r [3]),
        .O(\rm[6]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[7]_i_1 
       (.I0(in8[7]),
        .I1(st[1]),
        .I2(\rm[8]_i_2_n_0 ),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\rm[7]_i_3_n_0 ),
        .O(\rm[7]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rm[7]_i_3 
       (.I0(\rm[9]_i_3_n_0 ),
        .I1(\g_seed_lut.sh_r [1]),
        .I2(\rm[7]_i_8_n_0 ),
        .O(\rm[7]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hA9AAAAAA)) 
    \rm[7]_i_4 
       (.I0(out[7]),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\rm_reg[23]_i_3_0 [8]),
        .O(\rm[7]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hA9AAAAAA)) 
    \rm[7]_i_5 
       (.I0(out[6]),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\rm_reg[23]_i_3_0 [7]),
        .O(\rm[7]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hA9AAAAAA)) 
    \rm[7]_i_6 
       (.I0(out[5]),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\rm_reg[23]_i_3_0 [6]),
        .O(\rm[7]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hA9AAAAAA)) 
    \rm[7]_i_7 
       (.I0(out[4]),
        .I1(\wcnt_reg_n_0_[1] ),
        .I2(\wcnt_reg_n_0_[0] ),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\rm_reg[23]_i_3_0 [5]),
        .O(\rm[7]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hAFA0CFCF)) 
    \rm[7]_i_8 
       (.I0(g0_b11_n_0),
        .I1(g0_b3_n_0),
        .I2(\g_seed_lut.sh_r [2]),
        .I3(g0_b7_n_0),
        .I4(\g_seed_lut.sh_r [3]),
        .O(\rm[7]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[8]_i_1 
       (.I0(in8[8]),
        .I1(st[1]),
        .I2(\rm[9]_i_2_n_0 ),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\rm[8]_i_2_n_0 ),
        .O(\rm[8]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rm[8]_i_2 
       (.I0(\rm[10]_i_3_n_0 ),
        .I1(\g_seed_lut.sh_r [1]),
        .I2(\rm[8]_i_3_n_0 ),
        .O(\rm[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rm[8]_i_3 
       (.I0(g0_b12_n_0),
        .I1(g0_b4_n_0),
        .I2(\g_seed_lut.sh_r [2]),
        .I3(g0_b8_n_0),
        .I4(\g_seed_lut.sh_r [3]),
        .I5(g0_b0_n_0),
        .O(\rm[8]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rm[9]_i_1 
       (.I0(in8[9]),
        .I1(st[1]),
        .I2(\rm[10]_i_2_n_0 ),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\rm[9]_i_2_n_0 ),
        .O(\rm[9]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rm[9]_i_2 
       (.I0(\rm[11]_i_8_n_0 ),
        .I1(\g_seed_lut.sh_r [1]),
        .I2(\rm[9]_i_3_n_0 ),
        .O(\rm[9]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rm[9]_i_3 
       (.I0(g0_b13_n_0),
        .I1(g0_b5_n_0),
        .I2(\g_seed_lut.sh_r [2]),
        .I3(g0_b9_n_0),
        .I4(\g_seed_lut.sh_r [3]),
        .I5(g0_b1_n_0),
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
  CARRY4 \rm_reg[19]_i_3 
       (.CI(\rm_reg[15]_i_2_n_0 ),
        .CO({\rm_reg[19]_i_3_n_0 ,\NLW_rm_reg[19]_i_3_CO_UNCONNECTED [2:0]}),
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
       (.CI(\rm_reg[19]_i_3_n_0 ),
        .CO(\NLW_rm_reg[23]_i_3_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,out[22:20]}),
        .O(in8[23:20]),
        .S({\rm[23]_i_5_n_0 ,\rm[23]_i_6_n_0 ,\rm[23]_i_7_n_0 ,\rm[23]_i_8_n_0 }));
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
        .I1(st[0]),
        .I2(Q[2]),
        .I3(st[1]),
        .I4(st[2]),
        .O(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[0] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[3]_0 [0]),
        .Q(\s_q_reg_n_0_[0] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[10] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[3]_0 [10]),
        .Q(\s_q_reg_n_0_[10] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[11] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[3]_0 [11]),
        .Q(\s_q_reg_n_0_[11] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[12] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[3]_0 [12]),
        .Q(\s_q_reg_n_0_[12] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[13] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[3]_0 [13]),
        .Q(\s_q_reg_n_0_[13] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[14] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[3]_0 [14]),
        .Q(\s_q_reg_n_0_[14] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[15] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[3]_0 [15]),
        .Q(\s_q_reg_n_0_[15] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[16] 
       (.C(clk),
        .CE(s_q),
        .D(\s_q_reg[16]_0 ),
        .Q(\s_q_reg_n_0_[16] ),
        .R(1'b0));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[17] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[3]_0 [16]),
        .Q(\s_q_reg_n_0_[17] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[18] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[3]_0 [17]),
        .Q(\s_q_reg_n_0_[18] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[19] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[3]_0 [18]),
        .Q(\s_q_reg_n_0_[19] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[1] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[3]_0 [1]),
        .Q(\s_q_reg_n_0_[1] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[20] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[3]_0 [19]),
        .Q(\s_q_reg_n_0_[20] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[21] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[3]_0 [20]),
        .Q(\s_q_reg_n_0_[21] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[22] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[3]_0 [21]),
        .Q(\s_q_reg_n_0_[22] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[23] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[3]_0 [22]),
        .Q(\s_q_reg_n_0_[23] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[24] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .Q(\s_q_reg_n_0_[24] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[2] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[3]_0 [2]),
        .Q(\s_q_reg_n_0_[2] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[3] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[3]_0 [3]),
        .Q(\s_q_reg_n_0_[3] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[4] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[3]_0 [4]),
        .Q(\s_q_reg_n_0_[4] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[5] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[3]_0 [5]),
        .Q(\s_q_reg_n_0_[5] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[6] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[3]_0 [6]),
        .Q(\s_q_reg_n_0_[6] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[7] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[3]_0 [7]),
        .Q(\s_q_reg_n_0_[7] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[8] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[3]_0 [8]),
        .Q(\s_q_reg_n_0_[8] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[9] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_r_reg[3]_0 [9]),
        .Q(\s_q_reg_n_0_[9] ),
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
   (rq_vld,
    SR,
    last_o0,
    vld_o_reg_0,
    Q,
    \q_reg[7]_0 ,
    u_c,
    \q_reg[1]_0 ,
    \q_reg[7]_1 ,
    \q_reg[7]_2 ,
    CO,
    vld_o_reg_1,
    start_0,
    p_0_in__0,
    vld_o_reg_2,
    clk,
    SS,
    first,
    coll_reg_i_3_0,
    \cap_reg[1] ,
    \cap_reg[3] ,
    \cap_reg[4] ,
    \cap_reg[5] ,
    \cap_reg[6] ,
    \cap_reg[7] ,
    any_valid,
    u_mode_reg,
    \q_o_reg[7]_i_2_0 ,
    S,
    \q_o_reg[0] ,
    ml,
    \sat_cnt_reg[0] ,
    \sat_cnt_reg[0]_0 ,
    start,
    err_sat_reg,
    err_sat_reg_0,
    err_sat,
    D);
  output rq_vld;
  output [0:0]SR;
  output last_o0;
  output [0:0]vld_o_reg_0;
  output [7:0]Q;
  output [5:0]\q_reg[7]_0 ;
  output u_c;
  output \q_reg[1]_0 ;
  output [7:0]\q_reg[7]_1 ;
  output [0:0]\q_reg[7]_2 ;
  output [0:0]CO;
  output vld_o_reg_1;
  output start_0;
  input p_0_in__0;
  input [0:0]vld_o_reg_2;
  input clk;
  input [0:0]SS;
  input first;
  input [7:0]coll_reg_i_3_0;
  input \cap_reg[1] ;
  input \cap_reg[3] ;
  input \cap_reg[4] ;
  input \cap_reg[5] ;
  input \cap_reg[6] ;
  input \cap_reg[7] ;
  input any_valid;
  input u_mode_reg;
  input [7:0]\q_o_reg[7]_i_2_0 ;
  input [3:0]S;
  input [3:0]\q_o_reg[0] ;
  input [0:0]ml;
  input \sat_cnt_reg[0] ;
  input \sat_cnt_reg[0]_0 ;
  input start;
  input [0:0]err_sat_reg;
  input err_sat_reg_0;
  input err_sat;
  input [7:0]D;

  wire [0:0]CO;
  wire [7:0]D;
  wire [7:0]Q;
  wire [3:0]S;
  wire [0:0]SR;
  wire [0:0]SS;
  wire any_valid;
  wire \cap[5]_i_2_n_0 ;
  wire \cap[7]_i_3_n_0 ;
  wire \cap_reg[1] ;
  wire \cap_reg[3] ;
  wire \cap_reg[4] ;
  wire \cap_reg[5] ;
  wire \cap_reg[6] ;
  wire \cap_reg[7] ;
  wire clk;
  wire coll_i_4_n_0;
  wire coll_i_5_n_0;
  wire coll_i_6_n_0;
  wire coll_i_7_n_0;
  wire [7:0]coll_reg_i_3_0;
  wire err_sat;
  wire [0:0]err_sat_reg;
  wire err_sat_reg_0;
  wire first;
  wire last_o0;
  wire last_o0_0;
  wire [0:0]ml;
  wire p_0_in__0;
  wire \q_o[7]_i_3_n_0 ;
  wire \q_o[7]_i_4_n_0 ;
  wire \q_o[7]_i_5_n_0 ;
  wire \q_o[7]_i_6_n_0 ;
  wire [3:0]\q_o_reg[0] ;
  wire [7:0]\q_o_reg[7]_i_2_0 ;
  wire \q_reg[1]_0 ;
  wire [5:0]\q_reg[7]_0 ;
  wire [7:0]\q_reg[7]_1 ;
  wire [0:0]\q_reg[7]_2 ;
  wire rq_last;
  wire rq_sat;
  wire rq_vld;
  wire \sat_cnt_reg[0] ;
  wire \sat_cnt_reg[0]_0 ;
  wire start;
  wire start_0;
  wire u_c;
  wire u_mode_i_2_n_0;
  wire u_mode_i_3_n_0;
  wire u_mode_reg;
  wire [0:0]vld_o_reg_0;
  wire vld_o_reg_1;
  wire [0:0]vld_o_reg_2;
  wire [2:0]NLW_coll_reg_i_3_CO_UNCONNECTED;
  wire [3:0]NLW_coll_reg_i_3_O_UNCONNECTED;
  wire [2:0]\NLW_q_o_reg[7]_i_2_CO_UNCONNECTED ;
  wire [3:0]\NLW_q_o_reg[7]_i_2_O_UNCONNECTED ;

  LUT2 #(
    .INIT(4'h8)) 
    byp_i_1
       (.I0(rq_vld),
        .I1(first),
        .O(SR));
  LUT5 #(
    .INIT(32'hA9FFA900)) 
    \cap[1]_i_1 
       (.I0(Q[1]),
        .I1(u_c),
        .I2(Q[0]),
        .I3(first),
        .I4(\cap_reg[1] ),
        .O(\q_reg[7]_0 [0]));
  LUT5 #(
    .INIT(32'h9AFF9A00)) 
    \cap[3]_i_1 
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(\q_reg[1]_0 ),
        .I3(first),
        .I4(\cap_reg[3] ),
        .O(\q_reg[7]_0 [1]));
  LUT6 #(
    .INIT(64'hAAA6FFFFAAA60000)) 
    \cap[4]_i_1 
       (.I0(Q[4]),
        .I1(\q_reg[1]_0 ),
        .I2(Q[2]),
        .I3(Q[3]),
        .I4(first),
        .I5(\cap_reg[4] ),
        .O(\q_reg[7]_0 [2]));
  LUT6 #(
    .INIT(64'h9AAAFFFF9AAA0000)) 
    \cap[5]_i_1 
       (.I0(Q[5]),
        .I1(Q[4]),
        .I2(\cap[5]_i_2_n_0 ),
        .I3(\q_reg[1]_0 ),
        .I4(first),
        .I5(\cap_reg[5] ),
        .O(\q_reg[7]_0 [3]));
  LUT2 #(
    .INIT(4'h1)) 
    \cap[5]_i_2 
       (.I0(Q[2]),
        .I1(Q[3]),
        .O(\cap[5]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h6AFF6A00)) 
    \cap[6]_i_1 
       (.I0(Q[6]),
        .I1(\q_reg[1]_0 ),
        .I2(\cap[7]_i_3_n_0 ),
        .I3(first),
        .I4(\cap_reg[6] ),
        .O(\q_reg[7]_0 [4]));
  LUT6 #(
    .INIT(64'h9AAAFFFF9AAA0000)) 
    \cap[7]_i_2 
       (.I0(Q[7]),
        .I1(Q[6]),
        .I2(\cap[7]_i_3_n_0 ),
        .I3(\q_reg[1]_0 ),
        .I4(first),
        .I5(\cap_reg[7] ),
        .O(\q_reg[7]_0 [5]));
  LUT4 #(
    .INIT(16'h0001)) 
    \cap[7]_i_3 
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[5]),
        .I3(Q[4]),
        .O(\cap[7]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h01)) 
    \cap[7]_i_4 
       (.I0(Q[1]),
        .I1(Q[0]),
        .I2(u_c),
        .O(\q_reg[1]_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    coll_i_4
       (.I0(Q[7]),
        .I1(coll_reg_i_3_0[7]),
        .I2(Q[6]),
        .I3(coll_reg_i_3_0[6]),
        .O(coll_i_4_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    coll_i_5
       (.I0(Q[5]),
        .I1(coll_reg_i_3_0[5]),
        .I2(Q[4]),
        .I3(coll_reg_i_3_0[4]),
        .O(coll_i_5_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    coll_i_6
       (.I0(Q[3]),
        .I1(coll_reg_i_3_0[3]),
        .I2(Q[2]),
        .I3(coll_reg_i_3_0[2]),
        .O(coll_i_6_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    coll_i_7
       (.I0(Q[1]),
        .I1(coll_reg_i_3_0[1]),
        .I2(Q[0]),
        .I3(coll_reg_i_3_0[0]),
        .O(coll_i_7_n_0));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 coll_reg_i_3
       (.CI(1'b0),
        .CO({\q_reg[7]_2 ,NLW_coll_reg_i_3_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b1),
        .DI({coll_i_4_n_0,coll_i_5_n_0,coll_i_6_n_0,coll_i_7_n_0}),
        .O(NLW_coll_reg_i_3_O_UNCONNECTED[3:0]),
        .S(S));
  LUT6 #(
    .INIT(64'h7777F7770000F400)) 
    err_sat_i_1
       (.I0(start),
        .I1(err_sat_reg),
        .I2(err_sat_reg_0),
        .I3(rq_sat),
        .I4(SR),
        .I5(err_sat),
        .O(start_0));
  LUT1 #(
    .INIT(2'h1)) 
    \kp1[0]_i_1 
       (.I0(Q[0]),
        .O(\q_reg[7]_1 [0]));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \kp1[1]_i_1 
       (.I0(Q[0]),
        .I1(Q[1]),
        .O(\q_reg[7]_1 [1]));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \kp1[2]_i_1 
       (.I0(Q[2]),
        .I1(Q[0]),
        .I2(Q[1]),
        .O(\q_reg[7]_1 [2]));
  (* SOFT_HLUTNM = "soft_lutpair96" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \kp1[3]_i_1 
       (.I0(Q[3]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .O(\q_reg[7]_1 [3]));
  (* SOFT_HLUTNM = "soft_lutpair96" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \kp1[4]_i_1 
       (.I0(Q[4]),
        .I1(Q[3]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(Q[2]),
        .O(\q_reg[7]_1 [4]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \kp1[5]_i_1 
       (.I0(Q[5]),
        .I1(Q[3]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(Q[2]),
        .I5(Q[4]),
        .O(\q_reg[7]_1 [5]));
  LUT2 #(
    .INIT(4'h9)) 
    \kp1[6]_i_1 
       (.I0(Q[6]),
        .I1(u_mode_i_2_n_0),
        .O(\q_reg[7]_1 [6]));
  LUT3 #(
    .INIT(8'h9A)) 
    \kp1[7]_i_1 
       (.I0(Q[7]),
        .I1(u_mode_i_2_n_0),
        .I2(Q[6]),
        .O(\q_reg[7]_1 [7]));
  LUT3 #(
    .INIT(8'h20)) 
    last_o_i_1__0
       (.I0(rq_last),
        .I1(first),
        .I2(rq_vld),
        .O(last_o0));
  LUT2 #(
    .INIT(4'h8)) 
    last_o_i_1__1
       (.I0(vld_o_reg_2),
        .I1(ml),
        .O(last_o0_0));
  FDRE last_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(last_o0_0),
        .Q(rq_last),
        .R(p_0_in__0));
  LUT4 #(
    .INIT(16'h22B2)) 
    \q_o[7]_i_3 
       (.I0(Q[7]),
        .I1(\q_o_reg[7]_i_2_0 [7]),
        .I2(Q[6]),
        .I3(\q_o_reg[7]_i_2_0 [6]),
        .O(\q_o[7]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \q_o[7]_i_4 
       (.I0(Q[5]),
        .I1(\q_o_reg[7]_i_2_0 [5]),
        .I2(Q[4]),
        .I3(\q_o_reg[7]_i_2_0 [4]),
        .O(\q_o[7]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \q_o[7]_i_5 
       (.I0(Q[3]),
        .I1(\q_o_reg[7]_i_2_0 [3]),
        .I2(Q[2]),
        .I3(\q_o_reg[7]_i_2_0 [2]),
        .O(\q_o[7]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \q_o[7]_i_6 
       (.I0(Q[1]),
        .I1(\q_o_reg[7]_i_2_0 [1]),
        .I2(Q[0]),
        .I3(\q_o_reg[7]_i_2_0 [0]),
        .O(\q_o[7]_i_6_n_0 ));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \q_o_reg[7]_i_2 
       (.CI(1'b0),
        .CO({CO,\NLW_q_o_reg[7]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\q_o[7]_i_3_n_0 ,\q_o[7]_i_4_n_0 ,\q_o[7]_i_5_n_0 ,\q_o[7]_i_6_n_0 }),
        .O(\NLW_q_o_reg[7]_i_2_O_UNCONNECTED [3:0]),
        .S(\q_o_reg[0] ));
  FDSE \q_reg[0] 
       (.C(clk),
        .CE(vld_o_reg_2),
        .D(D[0]),
        .Q(Q[0]),
        .S(SS));
  FDSE \q_reg[1] 
       (.C(clk),
        .CE(vld_o_reg_2),
        .D(D[1]),
        .Q(Q[1]),
        .S(SS));
  FDSE \q_reg[2] 
       (.C(clk),
        .CE(vld_o_reg_2),
        .D(D[2]),
        .Q(Q[2]),
        .S(SS));
  FDSE \q_reg[3] 
       (.C(clk),
        .CE(vld_o_reg_2),
        .D(D[3]),
        .Q(Q[3]),
        .S(SS));
  FDSE \q_reg[4] 
       (.C(clk),
        .CE(vld_o_reg_2),
        .D(D[4]),
        .Q(Q[4]),
        .S(SS));
  FDSE \q_reg[5] 
       (.C(clk),
        .CE(vld_o_reg_2),
        .D(D[5]),
        .Q(Q[5]),
        .S(SS));
  FDSE \q_reg[6] 
       (.C(clk),
        .CE(vld_o_reg_2),
        .D(D[6]),
        .Q(Q[6]),
        .S(SS));
  FDSE \q_reg[7] 
       (.C(clk),
        .CE(vld_o_reg_2),
        .D(D[7]),
        .Q(Q[7]),
        .S(SS));
  LUT5 #(
    .INIT(32'h70007070)) 
    \sat_cnt[15]_i_1 
       (.I0(rq_vld),
        .I1(first),
        .I2(rq_sat),
        .I3(\sat_cnt_reg[0] ),
        .I4(\sat_cnt_reg[0]_0 ),
        .O(vld_o_reg_1));
  FDRE sat_reg
       (.C(clk),
        .CE(1'b1),
        .D(SS),
        .Q(rq_sat),
        .R(p_0_in__0));
  LUT5 #(
    .INIT(32'h0000BF00)) 
    u_mode_i_1
       (.I0(u_mode_i_2_n_0),
        .I1(Q[6]),
        .I2(Q[7]),
        .I3(any_valid),
        .I4(u_mode_i_3_n_0),
        .O(u_c));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    u_mode_i_2
       (.I0(Q[4]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[3]),
        .I5(Q[5]),
        .O(u_mode_i_2_n_0));
  LUT6 #(
    .INIT(64'hAAAAAAA8AAAAAAAA)) 
    u_mode_i_3
       (.I0(u_mode_reg),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[7]),
        .I4(Q[6]),
        .I5(\cap[7]_i_3_n_0 ),
        .O(u_mode_i_3_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    vld_o_i_1
       (.I0(rq_vld),
        .I1(first),
        .O(vld_o_reg_0));
  FDRE vld_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_o_reg_2),
        .Q(rq_vld),
        .R(p_0_in__0));
endmodule

module softmax_sub_clamp
   (CO,
    O,
    zero_reg_0,
    \h_q_reg[1] ,
    D,
    zero_reg_1,
    last_a0,
    \mode_full_q_reg[0] ,
    vld_i00_out,
    vld_i03_out,
    last_10,
    E,
    \n_reg[10]_0 ,
    \n_reg[12]_0 ,
    \n_reg[12]_1 ,
    last_o_reg_0,
    clk,
    zero_reg_2,
    \u_reg[8]_0 ,
    Q,
    \u_reg[11]_0 ,
    vld_o_reg_0,
    v1,
    l1,
    zero_a,
    zero_reg_3,
    any_valid,
    \t_a_reg[5] ,
    zero_1,
    \n_reg[12]_2 ,
    \u_reg[12]_0 );
  output [0:0]CO;
  output [0:0]O;
  output zero_reg_0;
  output [6:0]\h_q_reg[1] ;
  output [3:0]D;
  output zero_reg_1;
  output last_a0;
  output [0:0]\mode_full_q_reg[0] ;
  output vld_i00_out;
  output vld_i03_out;
  output last_10;
  output [0:0]E;
  output [6:0]\n_reg[10]_0 ;
  output [0:0]\n_reg[12]_0 ;
  output [0:0]\n_reg[12]_1 ;
  input last_o_reg_0;
  input clk;
  input [7:0]zero_reg_2;
  input [3:0]\u_reg[8]_0 ;
  input [0:0]Q;
  input [3:0]\u_reg[11]_0 ;
  input [1:0]vld_o_reg_0;
  input v1;
  input l1;
  input zero_a;
  input [0:0]zero_reg_3;
  input any_valid;
  input [1:0]\t_a_reg[5] ;
  input zero_1;
  input [7:0]\n_reg[12]_2 ;
  input [0:0]\u_reg[12]_0 ;

  wire [0:0]CO;
  wire [3:0]D;
  wire [0:0]E;
  wire [0:0]O;
  wire [0:0]Q;
  wire any_valid;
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
  wire last_o_reg_0;
  wire [0:0]\mode_full_q_reg[0] ;
  wire [6:0]\n_reg[10]_0 ;
  wire [0:0]\n_reg[12]_0 ;
  wire [0:0]\n_reg[12]_1 ;
  wire [7:0]\n_reg[12]_2 ;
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
  wire [3:0]\u_reg[11]_0 ;
  wire [0:0]\u_reg[12]_0 ;
  wire [3:0]\u_reg[8]_0 ;
  wire v1;
  wire vld_i00_out;
  wire vld_i03_out;
  wire vld_o_i_1__0_n_0;
  wire [1:0]vld_o_reg_0;
  wire \z_1[1]_i_2_n_0 ;
  wire zero_1;
  wire zero_a;
  wire zero_i_1_n_0;
  wire zero_reg_0;
  wire zero_reg_1;
  wire [7:0]zero_reg_2;
  wire [0:0]zero_reg_3;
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
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT5 #(
    .INIT(32'hFBF80000)) 
    \idx_a[5]_i_1 
       (.I0(sc_u[10]),
        .I1(\t_a_reg[5] [0]),
        .I2(sc_u[12]),
        .I3(sc_u[11]),
        .I4(\t_a_reg[5] [1]),
        .O(\h_q_reg[1] [5]));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT4 #(
    .INIT(16'hA800)) 
    \idx_a[6]_i_1 
       (.I0(\t_a_reg[5] [1]),
        .I1(sc_u[11]),
        .I2(sc_u[12]),
        .I3(\t_a_reg[5] [0]),
        .O(\h_q_reg[1] [6]));
  LUT4 #(
    .INIT(16'h2000)) 
    \last_7_reg_srl7___g_exp.u_exp_g_iexp.u_iexp_last_7_reg_r_i_1 
       (.I0(vld_o_reg_0[0]),
        .I1(vld_o_reg_0[1]),
        .I2(sc_vld),
        .I3(sc_last),
        .O(last_10));
  LUT4 #(
    .INIT(16'hD000)) 
    \last_d_reg_srl4___g_exp.u_exp_g_iexp.u_iexp_last_4_reg_r_i_1 
       (.I0(vld_o_reg_0[0]),
        .I1(vld_o_reg_0[1]),
        .I2(sc_vld),
        .I3(sc_last),
        .O(last_a0));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT3 #(
    .INIT(8'h40)) 
    last_o_i_1
       (.I0(vld_o_reg_0[1]),
        .I1(v1),
        .I2(l1),
        .O(last_o0));
  FDRE last_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(last_o0),
        .Q(sc_last),
        .R(last_o_reg_0));
  FDRE \n_reg[10] 
       (.C(clk),
        .CE(vld_o_i_1__0_n_0),
        .D(\n_reg[12]_2 [5]),
        .Q(sc_n[10]),
        .R(1'b0));
  FDRE \n_reg[11] 
       (.C(clk),
        .CE(vld_o_i_1__0_n_0),
        .D(\n_reg[12]_2 [6]),
        .Q(sc_n[11]),
        .R(1'b0));
  FDRE \n_reg[12] 
       (.C(clk),
        .CE(vld_o_i_1__0_n_0),
        .D(\n_reg[12]_2 [7]),
        .Q(sc_n[12]),
        .R(1'b0));
  FDRE \n_reg[5] 
       (.C(clk),
        .CE(vld_o_i_1__0_n_0),
        .D(\n_reg[12]_2 [0]),
        .Q(sc_n[5]),
        .R(1'b0));
  FDRE \n_reg[6] 
       (.C(clk),
        .CE(vld_o_i_1__0_n_0),
        .D(\n_reg[12]_2 [1]),
        .Q(sc_n[6]),
        .R(1'b0));
  FDRE \n_reg[7] 
       (.C(clk),
        .CE(vld_o_i_1__0_n_0),
        .D(\n_reg[12]_2 [2]),
        .Q(sc_n[7]),
        .R(1'b0));
  FDRE \n_reg[8] 
       (.C(clk),
        .CE(vld_o_i_1__0_n_0),
        .D(\n_reg[12]_2 [3]),
        .Q(sc_n[8]),
        .R(1'b0));
  FDRE \n_reg[9] 
       (.C(clk),
        .CE(vld_o_i_1__0_n_0),
        .D(\n_reg[12]_2 [4]),
        .Q(sc_n[9]),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h0020)) 
    \rem_1[10]_i_1 
       (.I0(vld_o_reg_0[0]),
        .I1(vld_o_reg_0[1]),
        .I2(sc_vld),
        .I3(sc_zero),
        .O(E));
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
        .DI(zero_reg_2[3:0]),
        .O({s_carry_n_4,s_carry_n_5,s_carry_n_6,s_carry_n_7}),
        .S(\u_reg[8]_0 ));
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 s_carry__0
       (.CI(s_carry_n_0),
        .CO({CO,NLW_s_carry__0_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({Q,zero_reg_2[6:4]}),
        .O({O,s_carry__0_n_5,s_carry__0_n_6,s_carry__0_n_7}),
        .S(\u_reg[11]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT4 #(
    .INIT(16'h8870)) 
    \t_a[5]_i_1 
       (.I0(\t_a_reg[5] [1]),
        .I1(\t_a_reg[5] [0]),
        .I2(sc_u[5]),
        .I3(sc_u[12]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT4 #(
    .INIT(16'h4430)) 
    \t_a[6]_i_1 
       (.I0(\t_a_reg[5] [0]),
        .I1(\t_a_reg[5] [1]),
        .I2(sc_u[6]),
        .I3(sc_u[12]),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT4 #(
    .INIT(16'h0098)) 
    \t_a[7]_i_1 
       (.I0(\t_a_reg[5] [0]),
        .I1(sc_u[12]),
        .I2(sc_u[7]),
        .I3(\t_a_reg[5] [1]),
        .O(D[2]));
  LUT4 #(
    .INIT(16'h00D0)) 
    \t_a[8]_i_1 
       (.I0(vld_o_reg_0[0]),
        .I1(vld_o_reg_0[1]),
        .I2(sc_vld),
        .I3(sc_zero),
        .O(\mode_full_q_reg[0] ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \t_a[8]_i_2 
       (.I0(\t_a_reg[5] [1]),
        .I1(sc_u[12]),
        .I2(\t_a_reg[5] [0]),
        .O(D[3]));
  FDRE \u_reg[10] 
       (.C(clk),
        .CE(vld_o_i_1__0_n_0),
        .D(s_carry__0_n_6),
        .Q(sc_u[10]),
        .R(1'b0));
  FDRE \u_reg[11] 
       (.C(clk),
        .CE(vld_o_i_1__0_n_0),
        .D(s_carry__0_n_5),
        .Q(sc_u[11]),
        .R(1'b0));
  FDRE \u_reg[12] 
       (.C(clk),
        .CE(vld_o_i_1__0_n_0),
        .D(\u_reg[12]_0 ),
        .Q(sc_u[12]),
        .R(1'b0));
  FDRE \u_reg[5] 
       (.C(clk),
        .CE(vld_o_i_1__0_n_0),
        .D(s_carry_n_7),
        .Q(sc_u[5]),
        .R(1'b0));
  FDRE \u_reg[6] 
       (.C(clk),
        .CE(vld_o_i_1__0_n_0),
        .D(s_carry_n_6),
        .Q(sc_u[6]),
        .R(1'b0));
  FDRE \u_reg[7] 
       (.C(clk),
        .CE(vld_o_i_1__0_n_0),
        .D(s_carry_n_5),
        .Q(sc_u[7]),
        .R(1'b0));
  FDRE \u_reg[8] 
       (.C(clk),
        .CE(vld_o_i_1__0_n_0),
        .D(s_carry_n_4),
        .Q(sc_u[8]),
        .R(1'b0));
  FDRE \u_reg[9] 
       (.C(clk),
        .CE(vld_o_i_1__0_n_0),
        .D(s_carry__0_n_7),
        .Q(sc_u[9]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT3 #(
    .INIT(8'h20)) 
    vld_1_i_1
       (.I0(sc_vld),
        .I1(vld_o_reg_0[1]),
        .I2(vld_o_reg_0[0]),
        .O(vld_i00_out));
  LUT3 #(
    .INIT(8'h8A)) 
    vld_a_i_1
       (.I0(sc_vld),
        .I1(vld_o_reg_0[1]),
        .I2(vld_o_reg_0[0]),
        .O(vld_i03_out));
  LUT2 #(
    .INIT(4'h2)) 
    vld_o_i_1__0
       (.I0(v1),
        .I1(vld_o_reg_0[1]),
        .O(vld_o_i_1__0_n_0));
  FDRE vld_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_o_i_1__0_n_0),
        .Q(sc_vld),
        .R(last_o_reg_0));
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
  LUT5 #(
    .INIT(32'hFBFF0800)) 
    zero_1_i_1
       (.I0(sc_zero),
        .I1(sc_vld),
        .I2(vld_o_reg_0[1]),
        .I3(vld_o_reg_0[0]),
        .I4(zero_1),
        .O(zero_reg_1));
  LUT5 #(
    .INIT(32'hBFBB8088)) 
    zero_a_i_1
       (.I0(sc_zero),
        .I1(sc_vld),
        .I2(vld_o_reg_0[1]),
        .I3(vld_o_reg_0[0]),
        .I4(zero_a),
        .O(zero_reg_0));
  LUT4 #(
    .INIT(16'h1FFF)) 
    zero_i_1
       (.I0(O),
        .I1(zero_reg_3),
        .I2(zero_reg_2[7]),
        .I3(any_valid),
        .O(zero_i_1_n_0));
  FDRE zero_reg
       (.C(clk),
        .CE(vld_o_i_1__0_n_0),
        .D(zero_i_1_n_0),
        .Q(sc_zero),
        .R(1'b0));
endmodule

(* ECO_CHECKSUM = "927b298e" *) (* EN_ANY_ON = "1'b1" *) (* EN_DIRECT_LUT = "1" *) 
(* EN_DLUT = "1'b1" *) (* EN_EXP_UNIT = "1'b1" *) (* EN_IEXP = "1'b1" *) 
(* EN_MASK = "1" *) (* EN_ONLINE = "2" *) (* EN_ON_B2 = "1'b0" *) 
(* EN_ON_NAT = "1'b1" *) (* EN_PLA = "1'b1" *) (* EN_TOP1 = "1" *) 
(* FIFO_AW = "5" *) (* FIX_H = "-1" *) (* FIX_H_V = "2'b01" *) 
(* FIX_MODE = "-1" *) (* FIX_MODE_V = "2'b00" *) (* IB_DW = "9" *) 
(* IN_BUF_STYLE = "distributed" *) (* LM = "4" *) (* POWER_OPT_BRAM_CDC = "0" *) 
(* POWER_OPT_BRAM_SR_ADDR = "0" *) (* POWER_OPT_LOOPED_NET_PERCENTAGE = "0" *) (* S_EXP = "3'b011" *) 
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
  wire \FSM_onehot_state[3]_i_1_n_0 ;
  wire \FSM_onehot_state[4]_i_1_n_0 ;
  wire \FSM_onehot_state_reg_n_0_[4] ;
  wire acc;
  wire acc0;
  wire [16:16]acc_p;
  wire [24:0]acc_reg;
  wire [24:0]acc_sel;
  wire any_valid;
  wire any_valid_i_1_n_0;
  wire [8:0]buf_q;
  wire busy;
  wire \c1[0]_i_1_psdsp_n_alias ;
  wire \c1[10]_i_1_psdsp_n_alias ;
  wire \c1[11]_i_1_psdsp_n_alias ;
  wire \c1[12]_i_1_psdsp_n_alias ;
  wire \c1[13]_i_1_psdsp_n_alias ;
  wire \c1[14]_i_1_psdsp_n_alias ;
  wire \c1[15]_i_1_psdsp_n_alias ;
  wire \c1[16]_i_1_psdsp_n_alias ;
  wire \c1[1]_i_1_psdsp_n_alias ;
  wire \c1[2]_i_1_psdsp_n_alias ;
  wire \c1[3]_i_1_psdsp_n_alias ;
  wire \c1[4]_i_1_psdsp_n_alias ;
  wire \c1[5]_i_1_psdsp_n_alias ;
  wire \c1[6]_i_1_psdsp_n_alias ;
  wire \c1[7]_i_1_psdsp_n_alias ;
  wire \c1[8]_i_1_psdsp_n_alias ;
  wire \c1[9]_i_1_psdsp_n_alias ;
  wire [9:0]cfg_N;
  wire [2:0]cfg_h;
  wire [2:0]cfg_iters;
  wire [1:0]cfg_mode;
  wire clk;
  wire coll1;
  wire \credit[0]_i_1_n_0 ;
  wire [5:5]credit_reg;
  wire \credit_reg_n_0_[0] ;
  wire \credit_reg_n_0_[1] ;
  wire \credit_reg_n_0_[2] ;
  wire \credit_reg_n_0_[3] ;
  wire \credit_reg_n_0_[4] ;
  wire done;
  wire err_sat;
  wire err_sat_i_2_n_0;
  wire err_tlast;
  wire err_tlast_i_1_n_0;
  wire [16:0]exp_e_q;
  wire first;
  wire fx_last;
  wire [7:0]fx_q;
  wire fx_vld;
  wire \g_dlut.u_dlut/d1 ;
  wire [7:6]\g_dlut.u_dlut/d9 ;
  wire \g_dlut.u_dlut/zero1 ;
  wire \g_exp.u_exp_n_11 ;
  wire \g_exp.u_exp_n_12 ;
  wire \g_exp.u_exp_n_4 ;
  wire \g_exp.u_exp_n_5 ;
  wire \g_exp.u_exp_n_6 ;
  wire \g_exp.u_exp_n_7 ;
  wire \g_online_nat.u_on_nat_n_28 ;
  wire \g_online_nat.u_on_nat_n_29 ;
  wire \g_online_nat.u_on_nat_n_3 ;
  wire \g_online_nat.u_on_nat_n_30 ;
  wire \g_online_nat.u_on_nat_n_31 ;
  wire \g_online_nat.u_on_nat_n_32 ;
  wire \g_online_nat.u_on_nat_n_33 ;
  wire \g_online_nat.u_on_nat_n_34 ;
  wire \g_online_nat.u_on_nat_n_35 ;
  wire \g_online_nat.u_on_nat_n_36 ;
  wire \g_online_nat.u_on_nat_n_37 ;
  wire \g_online_nat.u_on_nat_n_38 ;
  wire \g_online_nat.u_on_nat_n_39 ;
  wire \g_online_nat.u_on_nat_n_40 ;
  wire \g_online_nat.u_on_nat_n_41 ;
  wire \g_online_nat.u_on_nat_n_42 ;
  wire \g_online_nat.u_on_nat_n_43 ;
  wire \g_online_nat.u_on_nat_n_44 ;
  wire \g_online_nat.u_on_nat_n_45 ;
  wire \g_online_nat.u_on_nat_n_46 ;
  wire \g_online_nat.u_on_nat_n_47 ;
  wire \g_online_nat.u_on_nat_n_48 ;
  wire \g_online_nat.u_on_nat_n_49 ;
  wire \g_online_nat.u_on_nat_n_50 ;
  wire \g_online_nat.u_on_nat_n_51 ;
  wire \g_online_nat.u_on_nat_n_52 ;
  wire [5:0]\g_seed_lut.idx_c ;
  wire [2:0]\g_seed_lut.sh_c ;
  wire \g_sub.u_sub/u0 ;
  wire [7:0]\g_top1.m_idx ;
  wire \g_top1.m_idx0 ;
  wire \g_top1.pilot_pend ;
  wire \g_top1.u_top1_n_11 ;
  wire \g_top1.u_top1_n_12 ;
  wire \g_top1.u_top1_n_13 ;
  wire \g_top1.u_top1_n_14 ;
  wire \g_top1.u_top1_n_15 ;
  wire \g_top1.u_top1_n_16 ;
  wire \g_top1.u_top1_n_17 ;
  wire \g_top1.u_top1_n_18 ;
  wire \g_top1.u_top1_n_19 ;
  wire \g_top1.u_top1_n_20 ;
  wire \g_top1.u_top1_n_21 ;
  wire \g_top1.u_top1_n_22 ;
  wire \g_top1.u_top1_n_23 ;
  wire \g_top1.u_top1_n_24 ;
  wire \g_top1.u_top1_n_25 ;
  wire \g_top1.u_top1_n_26 ;
  wire \g_top1.u_top1_n_27 ;
  wire \g_top1.u_top1_n_28 ;
  wire \g_top1.u_top1_n_29 ;
  wire \g_top1.u_top1_n_30 ;
  wire \g_top1.u_top1_n_31 ;
  wire \g_top1.u_top1_n_32 ;
  wire \g_top1.u_top1_n_33 ;
  wire \g_top1.u_top1_n_34 ;
  wire \g_top1.u_top1_n_35 ;
  wire \g_top1.u_top1_n_36 ;
  wire \g_top1.u_top1_n_37 ;
  wire \g_top1.u_top1_n_38 ;
  wire \g_top1.u_top1_n_39 ;
  wire \g_top1.u_top1_n_40 ;
  wire \g_top1.u_top1_n_41 ;
  (* MAX_FANOUT = "12" *) (* RTL_MAX_FANOUT = "found" *) wire guard;
  wire [1:0]h_q;
  wire [24:1]in6;
  wire iss_run0;
  wire iss_run_reg_n_0;
  wire issue;
  wire [2:0]iters_q;
  wire l1;
  wire last_o0;
  wire [7:0]m_axis_tdata;
  wire m_axis_tlast;
  wire m_axis_tready;
  wire m_axis_tvalid;
  wire [3:3]ml;
  wire \ml_reg[1]_srl2___g_exp.u_exp_g_iexp.u_iexp_last_2_reg_r_n_0 ;
  wire \ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r_n_0 ;
  wire [1:0]mode_full_q;
  wire \mode_full_q[1]_i_1_n_0 ;
  wire [24:0]mul_b;
  wire [47:16]mul_p;
  wire [3:3]mv;
  wire mv0;
  wire \mv_reg[1]_srl2___g_exp.u_exp_g_iexp.u_iexp_last_2_reg_r_n_0 ;
  wire \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r_n_0 ;
  wire n_last;
  wire [7:0]n_last_c;
  wire [7:0]n_last_cfg;
  wire \n_last_cfg[5]_i_2_n_0 ;
  wire \n_last_cfg[6]_i_2_n_0 ;
  wire \n_last_cfg[6]_i_3_n_0 ;
  wire \n_last_cfg[6]_i_4_n_0 ;
  wire \n_last_cfg[6]_i_5_n_0 ;
  wire \n_last_cfg[7]_i_2_n_0 ;
  wire \n_last_reg_n_0_[0] ;
  wire \n_last_reg_n_0_[1] ;
  wire \n_last_reg_n_0_[2] ;
  wire \n_last_reg_n_0_[3] ;
  wire \n_last_reg_n_0_[4] ;
  wire \n_last_reg_n_0_[5] ;
  wire \n_last_reg_n_0_[6] ;
  wire \n_last_reg_n_0_[7] ;
  wire nat_e_last;
  wire nat_e_vld;
  wire out_m0;
  wire p_0_in19_in;
  wire p_0_in5_in;
  wire p_0_in__0;
  wire [7:0]p_0_in__1;
  wire p_17_in;
  wire [0:0]p_2_out;
  wire q_o2;
  wire [7:0]raddr;
  wire rd_cnt0;
  wire \rd_cnt[6]_i_2_n_0 ;
  wire \rd_cnt[7]_i_4_n_0 ;
  wire rd_is_last_i_3_n_0;
  wire rd_is_last_i_4_n_0;
  wire rd_is_last_i_5_n_0;
  wire rd_is_last_i_6_n_0;
  wire rd_is_last_i_7_n_0;
  wire rd_is_last_i_8_n_0;
  wire rd_is_last_i_9_n_0;
  wire rd_is_last_reg_i_2_n_0;
  wire rd_is_last_reg_n_0;
  wire [24:0]recip_b;
  wire recip_start;
  wire [23:0]rm;
  wire [7:0]rq_q;
  wire rq_vld;
  wire rst_n;
  wire [7:0]s_axis_tdata;
  wire s_axis_tlast;
  wire s_axis_tready;
  wire s_axis_tuser;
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
  wire t1_pilot_rq;
  wire t1_start;
  wire u_c;
  wire u_fifo_n_1;
  wire u_fifo_n_11;
  wire u_fifo_n_12;
  wire u_fifo_n_13;
  wire u_fifo_n_14;
  wire u_fifo_n_15;
  wire u_fifo_n_16;
  wire u_fifo_n_17;
  wire u_fifo_n_18;
  wire u_in_buf_n_1;
  wire u_in_buf_n_13;
  wire u_in_buf_n_14;
  wire u_in_buf_n_15;
  wire u_in_buf_n_16;
  wire u_in_buf_n_17;
  wire u_in_buf_n_18;
  wire u_in_buf_n_19;
  wire u_in_buf_n_2;
  wire u_in_buf_n_20;
  wire u_max_n_1;
  wire u_max_n_11;
  wire u_max_n_12;
  wire u_max_n_13;
  wire u_max_n_14;
  wire u_max_n_15;
  wire u_max_n_16;
  wire u_max_n_17;
  wire u_max_n_18;
  wire u_recip_n_24;
  wire u_recip_n_25;
  wire u_recip_n_35;
  wire u_recip_n_36;
  wire u_recip_n_70;
  wire u_recip_n_71;
  wire u_requant_n_12;
  wire u_requant_n_13;
  wire u_requant_n_14;
  wire u_requant_n_15;
  wire u_requant_n_16;
  wire u_requant_n_17;
  wire u_requant_n_19;
  wire u_requant_n_20;
  wire u_requant_n_21;
  wire u_requant_n_22;
  wire u_requant_n_23;
  wire u_requant_n_24;
  wire u_requant_n_25;
  wire u_requant_n_26;
  wire u_requant_n_27;
  wire u_requant_n_30;
  wire u_requant_n_31;
  wire v1;
  wire vld_o0;
  wire [7:0]waddr;
  wire wr_cnt;
  wire [7:0]wr_cnt0;
  wire \wr_cnt[7]_i_4_n_0 ;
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

  LUT4 #(
    .INIT(16'hEAAA)) 
    \FSM_onehot_state[3]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[4] ),
        .I1(mode_full_q[1]),
        .I2(mode_full_q[0]),
        .I3(acc),
        .O(\FSM_onehot_state[3]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h2A)) 
    \FSM_onehot_state[4]_i_1 
       (.I0(acc),
        .I1(mode_full_q[0]),
        .I2(mode_full_q[1]),
        .O(\FSM_onehot_state[4]_i_1_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDSE #(
    .INIT(1'b1)) 
    \FSM_onehot_state_reg[0] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(st_out),
        .Q(p_0_in5_in),
        .S(p_0_in__0));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[1] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(p_0_in19_in),
        .Q(st_out),
        .R(p_0_in__0));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[2] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(recip_start),
        .Q(p_0_in19_in),
        .R(p_0_in__0));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[3] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\FSM_onehot_state[3]_i_1_n_0 ),
        .Q(recip_start),
        .R(p_0_in__0));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[4] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(\FSM_onehot_state[4]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[4] ),
        .R(p_0_in__0));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[5] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(s_axis_tready),
        .Q(acc),
        .R(p_0_in__0));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[6] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_7 ),
        .D(p_0_in5_in),
        .Q(s_axis_tready),
        .R(p_0_in__0));
  FDRE \acc_reg[0] 
       (.C(clk),
        .CE(acc0),
        .D(\g_online_nat.u_on_nat_n_31 ),
        .Q(acc_reg[0]),
        .R(acc));
  FDRE \acc_reg[10] 
       (.C(clk),
        .CE(acc0),
        .D(\g_online_nat.u_on_nat_n_37 ),
        .Q(acc_reg[10]),
        .R(acc));
  FDRE \acc_reg[11] 
       (.C(clk),
        .CE(acc0),
        .D(\g_online_nat.u_on_nat_n_36 ),
        .Q(acc_reg[11]),
        .R(acc));
  FDRE \acc_reg[12] 
       (.C(clk),
        .CE(acc0),
        .D(\g_online_nat.u_on_nat_n_43 ),
        .Q(acc_reg[12]),
        .R(acc));
  FDRE \acc_reg[13] 
       (.C(clk),
        .CE(acc0),
        .D(\g_online_nat.u_on_nat_n_42 ),
        .Q(acc_reg[13]),
        .R(acc));
  FDRE \acc_reg[14] 
       (.C(clk),
        .CE(acc0),
        .D(\g_online_nat.u_on_nat_n_41 ),
        .Q(acc_reg[14]),
        .R(acc));
  FDRE \acc_reg[15] 
       (.C(clk),
        .CE(acc0),
        .D(\g_online_nat.u_on_nat_n_40 ),
        .Q(acc_reg[15]),
        .R(acc));
  FDRE \acc_reg[16] 
       (.C(clk),
        .CE(acc0),
        .D(\g_online_nat.u_on_nat_n_47 ),
        .Q(acc_reg[16]),
        .R(acc));
  FDRE \acc_reg[17] 
       (.C(clk),
        .CE(acc0),
        .D(\g_online_nat.u_on_nat_n_46 ),
        .Q(acc_reg[17]),
        .R(acc));
  FDRE \acc_reg[18] 
       (.C(clk),
        .CE(acc0),
        .D(\g_online_nat.u_on_nat_n_45 ),
        .Q(acc_reg[18]),
        .R(acc));
  FDRE \acc_reg[19] 
       (.C(clk),
        .CE(acc0),
        .D(\g_online_nat.u_on_nat_n_44 ),
        .Q(acc_reg[19]),
        .R(acc));
  FDRE \acc_reg[1] 
       (.C(clk),
        .CE(acc0),
        .D(\g_online_nat.u_on_nat_n_30 ),
        .Q(acc_reg[1]),
        .R(acc));
  FDRE \acc_reg[20] 
       (.C(clk),
        .CE(acc0),
        .D(\g_online_nat.u_on_nat_n_51 ),
        .Q(acc_reg[20]),
        .R(acc));
  FDRE \acc_reg[21] 
       (.C(clk),
        .CE(acc0),
        .D(\g_online_nat.u_on_nat_n_50 ),
        .Q(acc_reg[21]),
        .R(acc));
  FDRE \acc_reg[22] 
       (.C(clk),
        .CE(acc0),
        .D(\g_online_nat.u_on_nat_n_49 ),
        .Q(acc_reg[22]),
        .R(acc));
  FDRE \acc_reg[23] 
       (.C(clk),
        .CE(acc0),
        .D(\g_online_nat.u_on_nat_n_48 ),
        .Q(acc_reg[23]),
        .R(acc));
  FDRE \acc_reg[24] 
       (.C(clk),
        .CE(acc0),
        .D(\g_online_nat.u_on_nat_n_52 ),
        .Q(acc_reg[24]),
        .R(acc));
  FDRE \acc_reg[2] 
       (.C(clk),
        .CE(acc0),
        .D(\g_online_nat.u_on_nat_n_29 ),
        .Q(acc_reg[2]),
        .R(acc));
  FDRE \acc_reg[3] 
       (.C(clk),
        .CE(acc0),
        .D(\g_online_nat.u_on_nat_n_28 ),
        .Q(acc_reg[3]),
        .R(acc));
  FDRE \acc_reg[4] 
       (.C(clk),
        .CE(acc0),
        .D(\g_online_nat.u_on_nat_n_35 ),
        .Q(acc_reg[4]),
        .R(acc));
  FDRE \acc_reg[5] 
       (.C(clk),
        .CE(acc0),
        .D(\g_online_nat.u_on_nat_n_34 ),
        .Q(acc_reg[5]),
        .R(acc));
  FDRE \acc_reg[6] 
       (.C(clk),
        .CE(acc0),
        .D(\g_online_nat.u_on_nat_n_33 ),
        .Q(acc_reg[6]),
        .R(acc));
  FDRE \acc_reg[7] 
       (.C(clk),
        .CE(acc0),
        .D(\g_online_nat.u_on_nat_n_32 ),
        .Q(acc_reg[7]),
        .R(acc));
  FDRE \acc_reg[8] 
       (.C(clk),
        .CE(acc0),
        .D(\g_online_nat.u_on_nat_n_39 ),
        .Q(acc_reg[8]),
        .R(acc));
  FDRE \acc_reg[9] 
       (.C(clk),
        .CE(acc0),
        .D(\g_online_nat.u_on_nat_n_38 ),
        .Q(acc_reg[9]),
        .R(acc));
  LUT6 #(
    .INIT(64'hFF70707070707070)) 
    any_valid_i_1
       (.I0(start),
        .I1(p_0_in5_in),
        .I2(any_valid),
        .I3(s_axis_tready),
        .I4(s_axis_tvalid),
        .I5(s_axis_tuser),
        .O(any_valid_i_1_n_0));
  FDRE any_valid_reg
       (.C(clk),
        .CE(1'b1),
        .D(any_valid_i_1_n_0),
        .Q(any_valid),
        .R(1'b0));
  FDRE busy_reg
       (.C(clk),
        .CE(1'b1),
        .D(u_fifo_n_17),
        .Q(busy),
        .R(p_0_in__0));
  LUT1 #(
    .INIT(2'h1)) 
    \credit[0]_i_1 
       (.I0(\credit_reg_n_0_[0] ),
        .O(\credit[0]_i_1_n_0 ));
  FDRE \credit_reg[0] 
       (.C(clk),
        .CE(u_fifo_n_16),
        .D(\credit[0]_i_1_n_0 ),
        .Q(\credit_reg_n_0_[0] ),
        .R(p_0_in__0));
  FDRE \credit_reg[1] 
       (.C(clk),
        .CE(u_fifo_n_16),
        .D(u_fifo_n_15),
        .Q(\credit_reg_n_0_[1] ),
        .R(p_0_in__0));
  FDRE \credit_reg[2] 
       (.C(clk),
        .CE(u_fifo_n_16),
        .D(u_fifo_n_14),
        .Q(\credit_reg_n_0_[2] ),
        .R(p_0_in__0));
  FDRE \credit_reg[3] 
       (.C(clk),
        .CE(u_fifo_n_16),
        .D(u_fifo_n_13),
        .Q(\credit_reg_n_0_[3] ),
        .R(p_0_in__0));
  FDRE \credit_reg[4] 
       (.C(clk),
        .CE(u_fifo_n_16),
        .D(u_fifo_n_12),
        .Q(\credit_reg_n_0_[4] ),
        .R(p_0_in__0));
  FDRE \credit_reg[5] 
       (.C(clk),
        .CE(u_fifo_n_16),
        .D(u_fifo_n_11),
        .Q(credit_reg),
        .R(p_0_in__0));
  FDRE done_reg
       (.C(clk),
        .CE(1'b1),
        .D(u_fifo_n_18),
        .Q(done),
        .R(p_0_in__0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    err_sat_i_2
       (.I0(recip_start),
        .I1(p_0_in19_in),
        .I2(s_axis_tready),
        .I3(\FSM_onehot_state_reg_n_0_[4] ),
        .I4(st_out),
        .I5(acc),
        .O(err_sat_i_2_n_0));
  FDRE err_sat_reg
       (.C(clk),
        .CE(1'b1),
        .D(u_requant_n_31),
        .Q(err_sat),
        .R(p_0_in__0));
  LUT6 #(
    .INIT(64'h3D557D553C002800)) 
    err_tlast_i_1
       (.I0(\mode_full_q[1]_i_1_n_0 ),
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
        .R(p_0_in__0));
  softmax_exp_unit \g_exp.u_exp 
       (.CO(\g_exp.u_exp_n_4 ),
        .D(\g_dlut.u_dlut/d9 ),
        .E(\g_exp.u_exp_n_7 ),
        .\FSM_onehot_state_reg[0] (u_fifo_n_1),
        .\FSM_onehot_state_reg[0]_0 ({\FSM_onehot_state[4]_i_1_n_0 ,st_out}),
        .\FSM_onehot_state_reg[0]_1 (\g_online_nat.u_on_nat_n_3 ),
        .O(\g_exp.u_exp_n_5 ),
        .Q(x_max),
        .S({u_max_n_15,u_max_n_16,u_max_n_17,u_max_n_18}),
        .acc0(acc0),
        .\acc_reg[0] (u_recip_n_36),
        .\acc_reg[0]_0 (\FSM_onehot_state_reg_n_0_[4] ),
        .any_valid(any_valid),
        .clk(clk),
        .d1(\g_dlut.u_dlut/d1 ),
        .exp_e_q(exp_e_q),
        .l1(l1),
        .\max_q_reg[6] (\g_exp.u_exp_n_6 ),
        .\ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r (\g_exp.u_exp_n_12 ),
        .\ml_reg[3] (\ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r_n_0 ),
        .mv0(mv0),
        .\mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r (\g_exp.u_exp_n_11 ),
        .\mv_reg[3] (\mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r_n_0 ),
        .\n_reg[12] ({u_max_n_11,u_max_n_12,u_max_n_13,u_max_n_14}),
        .out_last_o(nat_e_last),
        .out_vld_o(nat_e_vld),
        .p_0_in__0(p_0_in__0),
        .p_2_out(p_2_out),
        .rst_n(rst_n),
        .t1_start(t1_start),
        .\t_a_reg[5] (h_q),
        .\u_reg[11] ({u_in_buf_n_13,u_in_buf_n_14,u_in_buf_n_15,u_in_buf_n_16}),
        .\u_reg[12] (\g_sub.u_sub/u0 ),
        .\u_reg[8] ({u_in_buf_n_17,u_in_buf_n_18,u_in_buf_n_19,u_in_buf_n_20}),
        .v1(v1),
        .vld_o_reg(mode_full_q),
        .zero1(\g_dlut.u_dlut/zero1 ),
        .zero1_reg(u_max_n_1),
        .zero_reg({buf_q[8],buf_q[6:0]}),
        .zero_reg_0(u_in_buf_n_1));
  softmax_online_nat \g_online_nat.u_on_nat 
       (.\<const0>_alias (\<const0>_alias ),
        .\<const1>_alias (\<const1>_alias ),
        .D(mul_b[16:0]),
        .E(n_last),
        .\FSM_onehot_state_reg[5] (\g_online_nat.u_on_nat_n_3 ),
        .O({\g_online_nat.u_on_nat_n_28 ,\g_online_nat.u_on_nat_n_29 ,\g_online_nat.u_on_nat_n_30 ,\g_online_nat.u_on_nat_n_31 }),
        .Q({s_axis_tready,acc,recip_start,st_out}),
        .\acc_reg[16] (acc_p),
        .\acc_reg[19] ({\g_online_nat.u_on_nat_n_44 ,\g_online_nat.u_on_nat_n_45 ,\g_online_nat.u_on_nat_n_46 ,\g_online_nat.u_on_nat_n_47 }),
        .\acc_reg[23] ({\g_online_nat.u_on_nat_n_48 ,\g_online_nat.u_on_nat_n_49 ,\g_online_nat.u_on_nat_n_50 ,\g_online_nat.u_on_nat_n_51 }),
        .\acc_reg[24] (\g_online_nat.u_on_nat_n_52 ),
        .any_valid(any_valid),
        .any_valid_reg({acc_sel[24:17],acc_sel[15:0]}),
        .any_valid_reg_0(\g_seed_lut.sh_c ),
        .any_valid_reg_1(\g_seed_lut.idx_c ),
        .\c1[0]_i_1_psdsp_n_alias (\c1[0]_i_1_psdsp_n_alias ),
        .\c1[10]_i_1_psdsp_n_alias (\c1[10]_i_1_psdsp_n_alias ),
        .\c1[11]_i_1_psdsp_n_alias (\c1[11]_i_1_psdsp_n_alias ),
        .\c1[12]_i_1_psdsp_n_alias (\c1[12]_i_1_psdsp_n_alias ),
        .\c1[13]_i_1_psdsp_n_alias (\c1[13]_i_1_psdsp_n_alias ),
        .\c1[14]_i_1_psdsp_n_alias (\c1[14]_i_1_psdsp_n_alias ),
        .\c1[15]_i_1_psdsp_n_alias (\c1[15]_i_1_psdsp_n_alias ),
        .\c1[16]_i_1_psdsp_n_alias (\c1[16]_i_1_psdsp_n_alias ),
        .\c1[1]_i_1_psdsp_n_alias (\c1[1]_i_1_psdsp_n_alias ),
        .\c1[2]_i_1_psdsp_n_alias (\c1[2]_i_1_psdsp_n_alias ),
        .\c1[3]_i_1_psdsp_n_alias (\c1[3]_i_1_psdsp_n_alias ),
        .\c1[4]_i_1_psdsp_n_alias (\c1[4]_i_1_psdsp_n_alias ),
        .\c1[5]_i_1_psdsp_n_alias (\c1[5]_i_1_psdsp_n_alias ),
        .\c1[6]_i_1_psdsp_n_alias (\c1[6]_i_1_psdsp_n_alias ),
        .\c1[7]_i_1_psdsp_n_alias (\c1[7]_i_1_psdsp_n_alias ),
        .\c1[8]_i_1_psdsp_n_alias (\c1[8]_i_1_psdsp_n_alias ),
        .\c1[9]_i_1_psdsp_n_alias (\c1[9]_i_1_psdsp_n_alias ),
        .\c1_reg[16] (recip_b[16:0]),
        .clk(clk),
        .exp_e_q(exp_e_q),
        .first_a_reg_0(u_recip_n_36),
        .guard(guard),
        .l1(l1),
        .\mul_b[0]_alias (mul_b[0]),
        .\mul_b[10]_alias (mul_b[10]),
        .\mul_b[11]_alias (mul_b[11]),
        .\mul_b[12]_alias (mul_b[12]),
        .\mul_b[13]_alias (mul_b[13]),
        .\mul_b[14]_alias (mul_b[14]),
        .\mul_b[15]_alias (mul_b[15]),
        .\mul_b[16]_alias (mul_b[16]),
        .\mul_b[1]_alias (mul_b[1]),
        .\mul_b[2]_alias (mul_b[2]),
        .\mul_b[3]_alias (mul_b[3]),
        .\mul_b[4]_alias (mul_b[4]),
        .\mul_b[5]_alias (mul_b[5]),
        .\mul_b[6]_alias (mul_b[6]),
        .\mul_b[7]_alias (mul_b[7]),
        .\mul_b[8]_alias (mul_b[8]),
        .\mul_b[9]_alias (mul_b[9]),
        .out(acc_reg),
        .\out_e_q_reg[11]_0 ({\g_online_nat.u_on_nat_n_36 ,\g_online_nat.u_on_nat_n_37 ,\g_online_nat.u_on_nat_n_38 ,\g_online_nat.u_on_nat_n_39 }),
        .\out_e_q_reg[15]_0 ({\g_online_nat.u_on_nat_n_40 ,\g_online_nat.u_on_nat_n_41 ,\g_online_nat.u_on_nat_n_42 ,\g_online_nat.u_on_nat_n_43 }),
        .\out_e_q_reg[7]_0 ({\g_online_nat.u_on_nat_n_32 ,\g_online_nat.u_on_nat_n_33 ,\g_online_nat.u_on_nat_n_34 ,\g_online_nat.u_on_nat_n_35 }),
        .out_last_o(nat_e_last),
        .out_m0(out_m0),
        .out_m0_reg_0(u_in_buf_n_2),
        .out_vld_o(nat_e_vld),
        .p_0_in__0(p_0_in__0),
        .\rom_k_q_reg[5]_0 (buf_q[7:0]),
        .rom_mf_q_reg_0(mode_full_q),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tuser(s_axis_tuser),
        .s_axis_tvalid(s_axis_tvalid),
        .v1(v1));
  FDRE \g_top1.m_idx_reg[0] 
       (.C(clk),
        .CE(\g_top1.m_idx0 ),
        .D(waddr[0]),
        .Q(\g_top1.m_idx [0]),
        .R(1'b0));
  FDRE \g_top1.m_idx_reg[1] 
       (.C(clk),
        .CE(\g_top1.m_idx0 ),
        .D(waddr[1]),
        .Q(\g_top1.m_idx [1]),
        .R(1'b0));
  FDRE \g_top1.m_idx_reg[2] 
       (.C(clk),
        .CE(\g_top1.m_idx0 ),
        .D(waddr[2]),
        .Q(\g_top1.m_idx [2]),
        .R(1'b0));
  FDRE \g_top1.m_idx_reg[3] 
       (.C(clk),
        .CE(\g_top1.m_idx0 ),
        .D(waddr[3]),
        .Q(\g_top1.m_idx [3]),
        .R(1'b0));
  FDRE \g_top1.m_idx_reg[4] 
       (.C(clk),
        .CE(\g_top1.m_idx0 ),
        .D(waddr[4]),
        .Q(\g_top1.m_idx [4]),
        .R(1'b0));
  FDRE \g_top1.m_idx_reg[5] 
       (.C(clk),
        .CE(\g_top1.m_idx0 ),
        .D(waddr[5]),
        .Q(\g_top1.m_idx [5]),
        .R(1'b0));
  FDRE \g_top1.m_idx_reg[6] 
       (.C(clk),
        .CE(\g_top1.m_idx0 ),
        .D(waddr[6]),
        .Q(\g_top1.m_idx [6]),
        .R(1'b0));
  FDRE \g_top1.m_idx_reg[7] 
       (.C(clk),
        .CE(\g_top1.m_idx0 ),
        .D(waddr[7]),
        .Q(\g_top1.m_idx [7]),
        .R(1'b0));
  FDRE \g_top1.pilot_pend_reg 
       (.C(clk),
        .CE(1'b1),
        .D(u_recip_n_70),
        .Q(\g_top1.pilot_pend ),
        .R(p_0_in__0));
  softmax_top1 \g_top1.u_top1 
       (.CO(q_o2),
        .D(mul_p[31:26]),
        .E(fx_vld),
        .Q({\g_top1.u_top1_n_11 ,\g_top1.u_top1_n_12 ,\g_top1.u_top1_n_13 ,\g_top1.u_top1_n_14 ,\g_top1.u_top1_n_15 ,\g_top1.u_top1_n_16 ,\g_top1.u_top1_n_17 ,\g_top1.u_top1_n_18 }),
        .S({\g_top1.u_top1_n_25 ,\g_top1.u_top1_n_26 ,\g_top1.u_top1_n_27 ,\g_top1.u_top1_n_28 }),
        .SR(t1_pilot_rq),
        .any_valid(any_valid),
        .\cap_reg[2]_0 (u_requant_n_19),
        .\cap_reg[7]_0 ({\g_top1.u_top1_n_38 ,\g_top1.u_top1_n_39 ,\g_top1.u_top1_n_40 ,\g_top1.u_top1_n_41 }),
        .\cap_reg[7]_1 ({u_requant_n_12,u_requant_n_13,u_requant_n_14,u_requant_n_15,u_requant_n_16,u_requant_n_17}),
        .clk(clk),
        .coll_reg_0(coll1),
        .first(first),
        .first_reg_0(u_recip_n_24),
        .\frac_q_reg[5]_0 (\g_top1.u_top1_n_37 ),
        .\frac_q_reg[5]_1 (mv),
        .\k_reg[1]_0 (\g_top1.u_top1_n_19 ),
        .\k_reg[3]_0 (\g_top1.u_top1_n_20 ),
        .\k_reg[4]_0 (\g_top1.u_top1_n_21 ),
        .\k_reg[5]_0 (\g_top1.u_top1_n_22 ),
        .\k_reg[6]_0 (\g_top1.u_top1_n_23 ),
        .\k_reg[7]_0 (\g_top1.u_top1_n_24 ),
        .\k_reg[7]_1 ({\g_top1.u_top1_n_29 ,\g_top1.u_top1_n_30 ,\g_top1.u_top1_n_31 ,\g_top1.u_top1_n_32 ,\g_top1.u_top1_n_33 ,\g_top1.u_top1_n_34 ,\g_top1.u_top1_n_35 ,\g_top1.u_top1_n_36 }),
        .\k_reg[7]_2 (rq_q),
        .\kp1_reg[7]_0 ({u_requant_n_20,u_requant_n_21,u_requant_n_22,u_requant_n_23,u_requant_n_24,u_requant_n_25,u_requant_n_26,u_requant_n_27}),
        .last_o0(last_o0),
        .p_0_in__0(p_0_in__0),
        .\q_o_reg[7]_0 (\g_top1.m_idx ),
        .rq_vld(rq_vld),
        .u_c(u_c),
        .vld_o_reg_0(vld_o0),
        .wr_data({fx_last,fx_q}));
  FDRE \h_q_reg[0] 
       (.C(clk),
        .CE(\mode_full_q[1]_i_1_n_0 ),
        .D(cfg_h[0]),
        .Q(h_q[0]),
        .R(1'b0));
  FDRE \h_q_reg[1] 
       (.C(clk),
        .CE(\mode_full_q[1]_i_1_n_0 ),
        .D(cfg_h[1]),
        .Q(h_q[1]),
        .R(1'b0));
  FDRE iss_run_reg
       (.C(clk),
        .CE(1'b1),
        .D(u_recip_n_71),
        .Q(iss_run_reg_n_0),
        .R(p_0_in__0));
  FDRE \iters_q_reg[0] 
       (.C(clk),
        .CE(\mode_full_q[1]_i_1_n_0 ),
        .D(cfg_iters[0]),
        .Q(iters_q[0]),
        .R(1'b0));
  FDRE \iters_q_reg[1] 
       (.C(clk),
        .CE(\mode_full_q[1]_i_1_n_0 ),
        .D(cfg_iters[1]),
        .Q(iters_q[1]),
        .R(1'b0));
  FDRE \iters_q_reg[2] 
       (.C(clk),
        .CE(\mode_full_q[1]_i_1_n_0 ),
        .D(cfg_iters[2]),
        .Q(iters_q[2]),
        .R(1'b0));
  LUT5 #(
    .INIT(32'hAA080000)) 
    l1_i_1__0
       (.I0(rd_is_last_reg_n_0),
        .I1(st_out),
        .I2(credit_reg),
        .I3(\FSM_onehot_state_reg_n_0_[4] ),
        .I4(iss_run_reg_n_0),
        .O(iss_run0));
  FDRE l1_reg
       (.C(clk),
        .CE(1'b1),
        .D(iss_run0),
        .Q(l1),
        .R(p_0_in__0));
  (* srl_bus_name = "\ml_reg " *) 
  (* srl_name = "\ml_reg[1]_srl2___g_exp.u_exp_g_iexp.u_iexp_last_2_reg_r " *) 
  SRL16E \ml_reg[1]_srl2___g_exp.u_exp_g_iexp.u_iexp_last_2_reg_r 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(clk),
        .D(p_2_out),
        .Q(\ml_reg[1]_srl2___g_exp.u_exp_g_iexp.u_iexp_last_2_reg_r_n_0 ));
  FDRE \ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r 
       (.C(clk),
        .CE(1'b1),
        .D(\ml_reg[1]_srl2___g_exp.u_exp_g_iexp.u_iexp_last_2_reg_r_n_0 ),
        .Q(\ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r_n_0 ),
        .R(1'b0));
  FDRE \ml_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\g_exp.u_exp_n_12 ),
        .Q(ml),
        .R(p_0_in__0));
  LUT2 #(
    .INIT(4'h8)) 
    \mode_full_q[1]_i_1 
       (.I0(start),
        .I1(p_0_in5_in),
        .O(\mode_full_q[1]_i_1_n_0 ));
  FDRE \mode_full_q_reg[0] 
       (.C(clk),
        .CE(\mode_full_q[1]_i_1_n_0 ),
        .D(cfg_mode[0]),
        .Q(mode_full_q[0]),
        .R(1'b0));
  FDRE \mode_full_q_reg[1] 
       (.C(clk),
        .CE(\mode_full_q[1]_i_1_n_0 ),
        .D(cfg_mode[1]),
        .Q(mode_full_q[1]),
        .R(1'b0));
  (* srl_bus_name = "\mv_reg " *) 
  (* srl_name = "\mv_reg[1]_srl2___g_exp.u_exp_g_iexp.u_iexp_last_2_reg_r " *) 
  SRL16E \mv_reg[1]_srl2___g_exp.u_exp_g_iexp.u_iexp_last_2_reg_r 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(clk),
        .D(mv0),
        .Q(\mv_reg[1]_srl2___g_exp.u_exp_g_iexp.u_iexp_last_2_reg_r_n_0 ));
  FDRE \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r 
       (.C(clk),
        .CE(1'b1),
        .D(\mv_reg[1]_srl2___g_exp.u_exp_g_iexp.u_iexp_last_2_reg_r_n_0 ),
        .Q(\mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r_n_0 ),
        .R(1'b0));
  FDRE \mv_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\g_exp.u_exp_n_11 ),
        .Q(mv),
        .R(p_0_in__0));
  LUT4 #(
    .INIT(16'h8880)) 
    \n_last[7]_i_1 
       (.I0(s_axis_tvalid),
        .I1(s_axis_tready),
        .I2(wr_is_last),
        .I3(s_axis_tlast),
        .O(n_last));
  (* SOFT_HLUTNM = "soft_lutpair104" *) 
  LUT3 #(
    .INIT(8'h5D)) 
    \n_last_cfg[0]_i_1 
       (.I0(\n_last_cfg[6]_i_3_n_0 ),
        .I1(\n_last_cfg[6]_i_2_n_0 ),
        .I2(cfg_N[0]),
        .O(n_last_c[0]));
  (* SOFT_HLUTNM = "soft_lutpair100" *) 
  LUT4 #(
    .INIT(16'h82AA)) 
    \n_last_cfg[1]_i_1 
       (.I0(\n_last_cfg[6]_i_2_n_0 ),
        .I1(cfg_N[1]),
        .I2(cfg_N[0]),
        .I3(\n_last_cfg[6]_i_3_n_0 ),
        .O(n_last_c[1]));
  (* SOFT_HLUTNM = "soft_lutpair100" *) 
  LUT5 #(
    .INIT(32'hAAA2222A)) 
    \n_last_cfg[2]_i_1 
       (.I0(\n_last_cfg[6]_i_2_n_0 ),
        .I1(\n_last_cfg[6]_i_3_n_0 ),
        .I2(cfg_N[1]),
        .I3(cfg_N[0]),
        .I4(cfg_N[2]),
        .O(n_last_c[2]));
  LUT6 #(
    .INIT(64'h88888882AAAAAAAA)) 
    \n_last_cfg[3]_i_1 
       (.I0(\n_last_cfg[6]_i_2_n_0 ),
        .I1(cfg_N[3]),
        .I2(cfg_N[2]),
        .I3(cfg_N[1]),
        .I4(cfg_N[0]),
        .I5(\n_last_cfg[6]_i_3_n_0 ),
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
  (* SOFT_HLUTNM = "soft_lutpair104" *) 
  LUT4 #(
    .INIT(16'h28AA)) 
    \n_last_cfg[6]_i_1 
       (.I0(\n_last_cfg[6]_i_2_n_0 ),
        .I1(cfg_N[6]),
        .I2(\n_last_cfg[7]_i_2_n_0 ),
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
  LUT5 #(
    .INIT(32'hFFEFEEEE)) 
    \n_last_cfg[7]_i_1 
       (.I0(cfg_N[9]),
        .I1(cfg_N[8]),
        .I2(\n_last_cfg[7]_i_2_n_0 ),
        .I3(cfg_N[6]),
        .I4(cfg_N[7]),
        .O(n_last_c[7]));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \n_last_cfg[7]_i_2 
       (.I0(cfg_N[4]),
        .I1(cfg_N[3]),
        .I2(cfg_N[0]),
        .I3(cfg_N[1]),
        .I4(cfg_N[2]),
        .I5(cfg_N[5]),
        .O(\n_last_cfg[7]_i_2_n_0 ));
  FDRE \n_last_cfg_reg[0] 
       (.C(clk),
        .CE(\mode_full_q[1]_i_1_n_0 ),
        .D(n_last_c[0]),
        .Q(n_last_cfg[0]),
        .R(1'b0));
  FDRE \n_last_cfg_reg[1] 
       (.C(clk),
        .CE(\mode_full_q[1]_i_1_n_0 ),
        .D(n_last_c[1]),
        .Q(n_last_cfg[1]),
        .R(1'b0));
  FDRE \n_last_cfg_reg[2] 
       (.C(clk),
        .CE(\mode_full_q[1]_i_1_n_0 ),
        .D(n_last_c[2]),
        .Q(n_last_cfg[2]),
        .R(1'b0));
  FDRE \n_last_cfg_reg[3] 
       (.C(clk),
        .CE(\mode_full_q[1]_i_1_n_0 ),
        .D(n_last_c[3]),
        .Q(n_last_cfg[3]),
        .R(1'b0));
  FDRE \n_last_cfg_reg[4] 
       (.C(clk),
        .CE(\mode_full_q[1]_i_1_n_0 ),
        .D(n_last_c[4]),
        .Q(n_last_cfg[4]),
        .R(1'b0));
  FDRE \n_last_cfg_reg[5] 
       (.C(clk),
        .CE(\mode_full_q[1]_i_1_n_0 ),
        .D(n_last_c[5]),
        .Q(n_last_cfg[5]),
        .R(1'b0));
  FDRE \n_last_cfg_reg[6] 
       (.C(clk),
        .CE(\mode_full_q[1]_i_1_n_0 ),
        .D(n_last_c[6]),
        .Q(n_last_cfg[6]),
        .R(1'b0));
  FDRE \n_last_cfg_reg[7] 
       (.C(clk),
        .CE(\mode_full_q[1]_i_1_n_0 ),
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
  LUT4 #(
    .INIT(16'h8000)) 
    \rd_cnt[6]_i_2 
       (.I0(raddr[3]),
        .I1(raddr[2]),
        .I2(raddr[0]),
        .I3(raddr[1]),
        .O(\rd_cnt[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hEAEEEAEAAAAAAAAA)) 
    \rd_cnt[7]_i_1 
       (.I0(acc),
        .I1(iss_run_reg_n_0),
        .I2(\FSM_onehot_state_reg_n_0_[4] ),
        .I3(credit_reg),
        .I4(st_out),
        .I5(\g_top1.pilot_pend ),
        .O(rd_cnt0));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \rd_cnt[7]_i_4 
       (.I0(raddr[5]),
        .I1(raddr[3]),
        .I2(raddr[2]),
        .I3(raddr[0]),
        .I4(raddr[1]),
        .I5(raddr[4]),
        .O(\rd_cnt[7]_i_4_n_0 ));
  FDRE \rd_cnt_reg[0] 
       (.C(clk),
        .CE(u_recip_n_25),
        .D(p_0_in__1[0]),
        .Q(raddr[0]),
        .R(rd_cnt0));
  FDRE \rd_cnt_reg[1] 
       (.C(clk),
        .CE(u_recip_n_25),
        .D(p_0_in__1[1]),
        .Q(raddr[1]),
        .R(rd_cnt0));
  FDRE \rd_cnt_reg[2] 
       (.C(clk),
        .CE(u_recip_n_25),
        .D(p_0_in__1[2]),
        .Q(raddr[2]),
        .R(rd_cnt0));
  FDRE \rd_cnt_reg[3] 
       (.C(clk),
        .CE(u_recip_n_25),
        .D(p_0_in__1[3]),
        .Q(raddr[3]),
        .R(rd_cnt0));
  FDRE \rd_cnt_reg[4] 
       (.C(clk),
        .CE(u_recip_n_25),
        .D(p_0_in__1[4]),
        .Q(raddr[4]),
        .R(rd_cnt0));
  FDRE \rd_cnt_reg[5] 
       (.C(clk),
        .CE(u_recip_n_25),
        .D(p_0_in__1[5]),
        .Q(raddr[5]),
        .R(rd_cnt0));
  FDRE \rd_cnt_reg[6] 
       (.C(clk),
        .CE(u_recip_n_25),
        .D(p_0_in__1[6]),
        .Q(raddr[6]),
        .R(rd_cnt0));
  FDRE \rd_cnt_reg[7] 
       (.C(clk),
        .CE(u_recip_n_25),
        .D(p_0_in__1[7]),
        .Q(raddr[7]),
        .R(rd_cnt0));
  LUT6 #(
    .INIT(64'h0000000000960000)) 
    rd_is_last_i_3
       (.I0(rd_is_last_i_5_n_0),
        .I1(raddr[3]),
        .I2(\n_last_reg_n_0_[3] ),
        .I3(rd_is_last_i_6_n_0),
        .I4(rd_is_last_i_7_n_0),
        .I5(rd_is_last_i_8_n_0),
        .O(rd_is_last_i_3_n_0));
  LUT5 #(
    .INIT(32'h00000001)) 
    rd_is_last_i_4
       (.I0(\n_last_reg_n_0_[1] ),
        .I1(\n_last_reg_n_0_[3] ),
        .I2(\n_last_reg_n_0_[0] ),
        .I3(\n_last_reg_n_0_[2] ),
        .I4(rd_is_last_i_9_n_0),
        .O(rd_is_last_i_4_n_0));
  LUT3 #(
    .INIT(8'h7F)) 
    rd_is_last_i_5
       (.I0(raddr[1]),
        .I1(raddr[0]),
        .I2(raddr[2]),
        .O(rd_is_last_i_5_n_0));
  LUT5 #(
    .INIT(32'hF66F9FF6)) 
    rd_is_last_i_6
       (.I0(raddr[5]),
        .I1(\n_last_reg_n_0_[5] ),
        .I2(raddr[4]),
        .I3(\rd_cnt[6]_i_2_n_0 ),
        .I4(\n_last_reg_n_0_[4] ),
        .O(rd_is_last_i_6_n_0));
  LUT6 #(
    .INIT(64'h0482100010000482)) 
    rd_is_last_i_7
       (.I0(\n_last_reg_n_0_[0] ),
        .I1(\n_last_reg_n_0_[1] ),
        .I2(raddr[1]),
        .I3(raddr[0]),
        .I4(\n_last_reg_n_0_[2] ),
        .I5(raddr[2]),
        .O(rd_is_last_i_7_n_0));
  LUT5 #(
    .INIT(32'hE77BBDDE)) 
    rd_is_last_i_8
       (.I0(\n_last_reg_n_0_[6] ),
        .I1(raddr[7]),
        .I2(\rd_cnt[7]_i_4_n_0 ),
        .I3(raddr[6]),
        .I4(\n_last_reg_n_0_[7] ),
        .O(rd_is_last_i_8_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    rd_is_last_i_9
       (.I0(\n_last_reg_n_0_[6] ),
        .I1(\n_last_reg_n_0_[4] ),
        .I2(\n_last_reg_n_0_[7] ),
        .I3(\n_last_reg_n_0_[5] ),
        .O(rd_is_last_i_9_n_0));
  FDRE rd_is_last_reg
       (.C(clk),
        .CE(1'b1),
        .D(u_recip_n_35),
        .Q(rd_is_last_reg_n_0),
        .R(1'b0));
  MUXF7 rd_is_last_reg_i_2
       (.I0(rd_is_last_i_3_n_0),
        .I1(rd_is_last_i_4_n_0),
        .O(rd_is_last_reg_i_2_n_0),
        .S(rd_cnt0));
  LUT5 #(
    .INIT(32'hFFFF7FFF)) 
    \sat_cnt[15]_i_3 
       (.I0(sat_cnt[0]),
        .I1(sat_cnt[13]),
        .I2(sat_cnt[2]),
        .I3(sat_cnt[4]),
        .I4(\sat_cnt[15]_i_5_n_0 ),
        .O(\sat_cnt[15]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h00008000)) 
    \sat_cnt[15]_i_4 
       (.I0(sat_cnt[6]),
        .I1(sat_cnt[11]),
        .I2(sat_cnt[10]),
        .I3(sat_cnt[12]),
        .I4(\sat_cnt[15]_i_6_n_0 ),
        .O(\sat_cnt[15]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \sat_cnt[15]_i_5 
       (.I0(sat_cnt[14]),
        .I1(sat_cnt[3]),
        .I2(sat_cnt[8]),
        .I3(sat_cnt[7]),
        .O(\sat_cnt[15]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \sat_cnt[15]_i_6 
       (.I0(sat_cnt[9]),
        .I1(sat_cnt[5]),
        .I2(sat_cnt[15]),
        .I3(sat_cnt[1]),
        .O(\sat_cnt[15]_i_6_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \sat_cnt[3]_i_2 
       (.I0(sat_cnt[0]),
        .O(\sat_cnt[3]_i_2_n_0 ));
  FDRE \sat_cnt_reg[0] 
       (.C(clk),
        .CE(u_requant_n_30),
        .D(\sat_cnt_reg[3]_i_1_n_7 ),
        .Q(sat_cnt[0]),
        .R(p_0_in__0));
  FDRE \sat_cnt_reg[10] 
       (.C(clk),
        .CE(u_requant_n_30),
        .D(\sat_cnt_reg[11]_i_1_n_5 ),
        .Q(sat_cnt[10]),
        .R(p_0_in__0));
  FDRE \sat_cnt_reg[11] 
       (.C(clk),
        .CE(u_requant_n_30),
        .D(\sat_cnt_reg[11]_i_1_n_4 ),
        .Q(sat_cnt[11]),
        .R(p_0_in__0));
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
        .CE(u_requant_n_30),
        .D(\sat_cnt_reg[15]_i_2_n_7 ),
        .Q(sat_cnt[12]),
        .R(p_0_in__0));
  FDRE \sat_cnt_reg[13] 
       (.C(clk),
        .CE(u_requant_n_30),
        .D(\sat_cnt_reg[15]_i_2_n_6 ),
        .Q(sat_cnt[13]),
        .R(p_0_in__0));
  FDRE \sat_cnt_reg[14] 
       (.C(clk),
        .CE(u_requant_n_30),
        .D(\sat_cnt_reg[15]_i_2_n_5 ),
        .Q(sat_cnt[14]),
        .R(p_0_in__0));
  FDRE \sat_cnt_reg[15] 
       (.C(clk),
        .CE(u_requant_n_30),
        .D(\sat_cnt_reg[15]_i_2_n_4 ),
        .Q(sat_cnt[15]),
        .R(p_0_in__0));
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
        .CE(u_requant_n_30),
        .D(\sat_cnt_reg[3]_i_1_n_6 ),
        .Q(sat_cnt[1]),
        .R(p_0_in__0));
  FDRE \sat_cnt_reg[2] 
       (.C(clk),
        .CE(u_requant_n_30),
        .D(\sat_cnt_reg[3]_i_1_n_5 ),
        .Q(sat_cnt[2]),
        .R(p_0_in__0));
  FDRE \sat_cnt_reg[3] 
       (.C(clk),
        .CE(u_requant_n_30),
        .D(\sat_cnt_reg[3]_i_1_n_4 ),
        .Q(sat_cnt[3]),
        .R(p_0_in__0));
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
        .CE(u_requant_n_30),
        .D(\sat_cnt_reg[7]_i_1_n_7 ),
        .Q(sat_cnt[4]),
        .R(p_0_in__0));
  FDRE \sat_cnt_reg[5] 
       (.C(clk),
        .CE(u_requant_n_30),
        .D(\sat_cnt_reg[7]_i_1_n_6 ),
        .Q(sat_cnt[5]),
        .R(p_0_in__0));
  FDRE \sat_cnt_reg[6] 
       (.C(clk),
        .CE(u_requant_n_30),
        .D(\sat_cnt_reg[7]_i_1_n_5 ),
        .Q(sat_cnt[6]),
        .R(p_0_in__0));
  FDRE \sat_cnt_reg[7] 
       (.C(clk),
        .CE(u_requant_n_30),
        .D(\sat_cnt_reg[7]_i_1_n_4 ),
        .Q(sat_cnt[7]),
        .R(p_0_in__0));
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
        .CE(u_requant_n_30),
        .D(\sat_cnt_reg[11]_i_1_n_7 ),
        .Q(sat_cnt[8]),
        .R(p_0_in__0));
  FDRE \sat_cnt_reg[9] 
       (.C(clk),
        .CE(u_requant_n_30),
        .D(\sat_cnt_reg[11]_i_1_n_6 ),
        .Q(sat_cnt[9]),
        .R(p_0_in__0));
  softmax_out_fifo u_fifo
       (.D({u_fifo_n_11,u_fifo_n_12,u_fifo_n_13,u_fifo_n_14,u_fifo_n_15}),
        .E(u_fifo_n_16),
        .\FSM_onehot_state_reg[0] (u_fifo_n_1),
        .Q({st_out,p_0_in5_in}),
        .busy(busy),
        .busy_reg(\mode_full_q[1]_i_1_n_0 ),
        .clk(clk),
        .\credit_reg[5] ({credit_reg,\credit_reg_n_0_[4] ,\credit_reg_n_0_[3] ,\credit_reg_n_0_[2] ,\credit_reg_n_0_[1] ,\credit_reg_n_0_[0] }),
        .done(done),
        .dout({m_axis_tlast,m_axis_tdata}),
        .\dout_reg[8]_0 (u_fifo_n_17),
        .\dout_reg[8]_1 (u_fifo_n_18),
        .dout_vld_reg_0(m_axis_tvalid),
        .\g_top1.pilot_pend (\g_top1.pilot_pend ),
        .issue(issue),
        .m_axis_tready(m_axis_tready),
        .p_0_in__0(p_0_in__0),
        .start(start),
        .wr_data({fx_last,fx_q}),
        .\wr_ptr_reg[5]_0 (fx_vld));
  softmax_in_buf u_in_buf
       (.CO(\g_exp.u_exp_n_4 ),
        .O(\g_exp.u_exp_n_5 ),
        .Q(mode_full_q),
        .any_valid(any_valid),
        .any_valid_reg(u_in_buf_n_2),
        .clk(clk),
        .issue(issue),
        .\max_q_reg[7] (\g_sub.u_sub/u0 ),
        .\max_q_reg[7]_0 (u_in_buf_n_1),
        .mem_reg_192_255_3_5_0({s_axis_tready,\FSM_onehot_state_reg_n_0_[4] ,st_out}),
        .mem_reg_192_255_3_5_1(waddr),
        .out_m0(out_m0),
        .rdata(buf_q),
        .\rdata_reg[0]_0 (raddr),
        .\rdata_reg[3]_0 ({u_in_buf_n_17,u_in_buf_n_18,u_in_buf_n_19,u_in_buf_n_20}),
        .\rdata_reg[7]_0 ({u_in_buf_n_13,u_in_buf_n_14,u_in_buf_n_15,u_in_buf_n_16}),
        .\rdata_reg[8]_0 (iss_run_reg_n_0),
        .\rdata_reg[8]_1 (credit_reg),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tuser(s_axis_tuser),
        .s_axis_tvalid(s_axis_tvalid),
        .\u_reg[11] (x_max),
        .v1(v1));
  softmax_max u_max
       (.D(\g_dlut.u_dlut/d9 ),
        .E(\g_top1.m_idx0 ),
        .Q(mode_full_q),
        .S({u_max_n_15,u_max_n_16,u_max_n_17,u_max_n_18}),
        .any_valid(any_valid),
        .clk(clk),
        .d1(\g_dlut.u_dlut/d1 ),
        .d1_reg(\g_exp.u_exp_n_6 ),
        .max_q(x_max),
        .\max_q_reg[0]_0 (s_axis_tready),
        .\max_q_reg[7]_0 ({u_max_n_11,u_max_n_12,u_max_n_13,u_max_n_14}),
        .rdata(buf_q),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tuser(s_axis_tuser),
        .s_axis_tvalid(s_axis_tvalid),
        .v1(v1),
        .v1_reg(u_max_n_1),
        .zero1(\g_dlut.u_dlut/zero1 ));
  softmax_mul25 u_mul
       (.\<const0>_alias (\<const0>_alias ),
        .\<const1>_alias (\<const1>_alias ),
        .Q(st_out),
        .SS(sat0),
        .\c1[0]_i_1_psdsp_n_alias (\c1[0]_i_1_psdsp_n_alias ),
        .\c1[10]_i_1_psdsp_n_alias (\c1[10]_i_1_psdsp_n_alias ),
        .\c1[11]_i_1_psdsp_n_alias (\c1[11]_i_1_psdsp_n_alias ),
        .\c1[12]_i_1_psdsp_n_alias (\c1[12]_i_1_psdsp_n_alias ),
        .\c1[13]_i_1_psdsp_n_alias (\c1[13]_i_1_psdsp_n_alias ),
        .\c1[14]_i_1_psdsp_n_alias (\c1[14]_i_1_psdsp_n_alias ),
        .\c1[15]_i_1_psdsp_n_alias (\c1[15]_i_1_psdsp_n_alias ),
        .\c1[16]_i_1_psdsp_n_alias (\c1[16]_i_1_psdsp_n_alias ),
        .\c1[1]_i_1_psdsp_n_alias (\c1[1]_i_1_psdsp_n_alias ),
        .\c1[2]_i_1_psdsp_n_alias (\c1[2]_i_1_psdsp_n_alias ),
        .\c1[3]_i_1_psdsp_n_alias (\c1[3]_i_1_psdsp_n_alias ),
        .\c1[4]_i_1_psdsp_n_alias (\c1[4]_i_1_psdsp_n_alias ),
        .\c1[5]_i_1_psdsp_n_alias (\c1[5]_i_1_psdsp_n_alias ),
        .\c1[6]_i_1_psdsp_n_alias (\c1[6]_i_1_psdsp_n_alias ),
        .\c1[7]_i_1_psdsp_n_alias (\c1[7]_i_1_psdsp_n_alias ),
        .\c1[8]_i_1_psdsp_n_alias (\c1[8]_i_1_psdsp_n_alias ),
        .\c1[9]_i_1_psdsp_n_alias (\c1[9]_i_1_psdsp_n_alias ),
        .\c1_reg[24]_0 (recip_b[24:17]),
        .clk(clk),
        .in6(in6),
        .mul_b(mul_b),
        .out(rm),
        .p_hi_reg_0({mul_p[47:24],mul_p[16]}),
        .sat_reg(mv));
  softmax_recip u_recip
       (.D(p_0_in__1),
        .E(u_recip_n_25),
        .\FSM_onehot_state_reg[1] (u_recip_n_70),
        .\FSM_onehot_state_reg[5] (u_recip_n_71),
        .Q({acc,\FSM_onehot_state_reg_n_0_[4] ,recip_start,p_0_in19_in,st_out}),
        .clk(clk),
        .first(first),
        .\g_seed_lut.idx_r_reg[5]_0 (\g_seed_lut.idx_c ),
        .\g_seed_lut.sh_r_reg[2]_0 (\g_seed_lut.sh_c ),
        .\g_seed_lut.sh_r_reg[3]_0 ({acc_sel[24:17],acc_sel[15:0]}),
        .\g_top1.pilot_pend (\g_top1.pilot_pend ),
        .\g_top1.pilot_pend_reg (credit_reg),
        .\g_top1.pilot_pend_reg_0 (iss_run_reg_n_0),
        .guard(guard),
        .in6(in6),
        .iss_run_reg(mode_full_q),
        .issue(issue),
        .\it_cnt_reg[2]_0 (iters_q),
        .\mode_full_q_reg[1] (u_recip_n_36),
        .mul_b(mul_b[24:17]),
        .\mul_b_reg[24]_0 (recip_b),
        .out(rm),
        .p_0_in__0(p_0_in__0),
        .\rd_cnt_reg[6] (\rd_cnt[6]_i_2_n_0 ),
        .\rd_cnt_reg[7] (\g_top1.m_idx ),
        .\rd_cnt_reg[7]_0 (raddr),
        .\rd_cnt_reg[7]_1 (\rd_cnt[7]_i_4_n_0 ),
        .rd_is_last_reg(u_recip_n_35),
        .rd_is_last_reg_0(rd_is_last_reg_n_0),
        .rd_is_last_reg_1(rd_is_last_reg_i_2_n_0),
        .\rm_reg[23]_i_3_0 ({mul_p[47:24],mul_p[16]}),
        .rq_vld(rq_vld),
        .\s_q_reg[16]_0 (acc_p),
        .t1_start(t1_start),
        .vld_o_reg(u_recip_n_24));
  softmax_requant u_requant
       (.CO(q_o2),
        .D(mul_p[39:32]),
        .Q(rq_q),
        .S({\g_top1.u_top1_n_25 ,\g_top1.u_top1_n_26 ,\g_top1.u_top1_n_27 ,\g_top1.u_top1_n_28 }),
        .SR(t1_pilot_rq),
        .SS(sat0),
        .any_valid(any_valid),
        .\cap_reg[1] (\g_top1.u_top1_n_19 ),
        .\cap_reg[3] (\g_top1.u_top1_n_20 ),
        .\cap_reg[4] (\g_top1.u_top1_n_21 ),
        .\cap_reg[5] (\g_top1.u_top1_n_22 ),
        .\cap_reg[6] (\g_top1.u_top1_n_23 ),
        .\cap_reg[7] (\g_top1.u_top1_n_24 ),
        .clk(clk),
        .coll_reg_i_3_0({\g_top1.u_top1_n_29 ,\g_top1.u_top1_n_30 ,\g_top1.u_top1_n_31 ,\g_top1.u_top1_n_32 ,\g_top1.u_top1_n_33 ,\g_top1.u_top1_n_34 ,\g_top1.u_top1_n_35 ,\g_top1.u_top1_n_36 }),
        .err_sat(err_sat),
        .err_sat_reg(p_0_in5_in),
        .err_sat_reg_0(err_sat_i_2_n_0),
        .first(first),
        .last_o0(last_o0),
        .ml(ml),
        .p_0_in__0(p_0_in__0),
        .\q_o_reg[0] ({\g_top1.u_top1_n_38 ,\g_top1.u_top1_n_39 ,\g_top1.u_top1_n_40 ,\g_top1.u_top1_n_41 }),
        .\q_o_reg[7]_i_2_0 ({\g_top1.u_top1_n_11 ,\g_top1.u_top1_n_12 ,\g_top1.u_top1_n_13 ,\g_top1.u_top1_n_14 ,\g_top1.u_top1_n_15 ,\g_top1.u_top1_n_16 ,\g_top1.u_top1_n_17 ,\g_top1.u_top1_n_18 }),
        .\q_reg[1]_0 (u_requant_n_19),
        .\q_reg[7]_0 ({u_requant_n_12,u_requant_n_13,u_requant_n_14,u_requant_n_15,u_requant_n_16,u_requant_n_17}),
        .\q_reg[7]_1 ({u_requant_n_20,u_requant_n_21,u_requant_n_22,u_requant_n_23,u_requant_n_24,u_requant_n_25,u_requant_n_26,u_requant_n_27}),
        .\q_reg[7]_2 (coll1),
        .rq_vld(rq_vld),
        .\sat_cnt_reg[0] (\sat_cnt[15]_i_3_n_0 ),
        .\sat_cnt_reg[0]_0 (\sat_cnt[15]_i_4_n_0 ),
        .start(start),
        .start_0(u_requant_n_31),
        .u_c(u_c),
        .u_mode_reg(\g_top1.u_top1_n_37 ),
        .vld_o_reg_0(vld_o0),
        .vld_o_reg_1(u_requant_n_30),
        .vld_o_reg_2(mv));
  FDRE v1_reg
       (.C(clk),
        .CE(1'b1),
        .D(issue),
        .Q(v1),
        .R(p_0_in__0));
  (* SOFT_HLUTNM = "soft_lutpair109" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \wr_cnt[0]_i_1 
       (.I0(waddr[0]),
        .O(wr_cnt0[0]));
  (* SOFT_HLUTNM = "soft_lutpair109" *) 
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
       (.I0(p_0_in5_in),
        .I1(start),
        .I2(s_axis_tvalid),
        .I3(s_axis_tready),
        .O(wr_cnt));
  LUT2 #(
    .INIT(4'h8)) 
    \wr_cnt[7]_i_2 
       (.I0(s_axis_tready),
        .I1(s_axis_tvalid),
        .O(p_17_in));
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
        .CE(p_17_in),
        .D(wr_cnt0[0]),
        .Q(waddr[0]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[1] 
       (.C(clk),
        .CE(p_17_in),
        .D(wr_cnt0[1]),
        .Q(waddr[1]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[2] 
       (.C(clk),
        .CE(p_17_in),
        .D(wr_cnt0[2]),
        .Q(waddr[2]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[3] 
       (.C(clk),
        .CE(p_17_in),
        .D(wr_cnt0[3]),
        .Q(waddr[3]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[4] 
       (.C(clk),
        .CE(p_17_in),
        .D(wr_cnt0[4]),
        .Q(waddr[4]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[5] 
       (.C(clk),
        .CE(p_17_in),
        .D(wr_cnt0[5]),
        .Q(waddr[5]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[6] 
       (.C(clk),
        .CE(p_17_in),
        .D(wr_cnt0[6]),
        .Q(waddr[6]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[7] 
       (.C(clk),
        .CE(p_17_in),
        .D(wr_cnt0[7]),
        .Q(waddr[7]),
        .R(wr_cnt));
  LUT6 #(
    .INIT(64'hAA0CAAFFAA0CAA00)) 
    wr_is_last_i_1
       (.I0(wr_is_last_i_2_n_0),
        .I1(wr_is_last_i_3_n_0),
        .I2(wr_is_last_i_4_n_0),
        .I3(p_17_in),
        .I4(\mode_full_q[1]_i_1_n_0 ),
        .I5(wr_is_last),
        .O(wr_is_last_i_1_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFC5DC)) 
    wr_is_last_i_10
       (.I0(\n_last_cfg[6]_i_4_n_0 ),
        .I1(cfg_N[7]),
        .I2(cfg_N[6]),
        .I3(\n_last_cfg[7]_i_2_n_0 ),
        .I4(cfg_N[8]),
        .I5(cfg_N[9]),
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
    .INIT(64'h0F1F0F0F00000000)) 
    wr_is_last_i_3
       (.I0(cfg_N[3]),
        .I1(cfg_N[2]),
        .I2(\n_last_cfg[6]_i_2_n_0 ),
        .I3(cfg_N[1]),
        .I4(cfg_N[0]),
        .I5(\n_last_cfg[6]_i_3_n_0 ),
        .O(wr_is_last_i_3_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFF8AAAAA8A)) 
    wr_is_last_i_4
       (.I0(\n_last_cfg[6]_i_2_n_0 ),
        .I1(wr_is_last_i_8_n_0),
        .I2(\n_last_cfg[6]_i_3_n_0 ),
        .I3(cfg_N[5]),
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
    .INIT(32'hAAAAAAA9)) 
    wr_is_last_i_8
       (.I0(cfg_N[4]),
        .I1(cfg_N[3]),
        .I2(cfg_N[0]),
        .I3(cfg_N[1]),
        .I4(cfg_N[2]),
        .O(wr_is_last_i_8_n_0));
  LUT5 #(
    .INIT(32'h00000001)) 
    wr_is_last_i_9
       (.I0(cfg_N[2]),
        .I1(cfg_N[1]),
        .I2(cfg_N[0]),
        .I3(cfg_N[3]),
        .I4(cfg_N[4]),
        .O(wr_is_last_i_9_n_0));
  FDRE wr_is_last_reg
       (.C(clk),
        .CE(1'b1),
        .D(wr_is_last_i_1_n_0),
        .Q(wr_is_last),
        .R(1'b0));
endmodule

module softmax_top1
   (E,
    wr_data,
    first,
    Q,
    \k_reg[1]_0 ,
    \k_reg[3]_0 ,
    \k_reg[4]_0 ,
    \k_reg[5]_0 ,
    \k_reg[6]_0 ,
    \k_reg[7]_0 ,
    S,
    \k_reg[7]_1 ,
    \frac_q_reg[5]_0 ,
    \cap_reg[7]_0 ,
    p_0_in__0,
    vld_o_reg_0,
    clk,
    last_o0,
    SR,
    u_c,
    first_reg_0,
    rq_vld,
    CO,
    \k_reg[7]_2 ,
    \q_o_reg[7]_0 ,
    any_valid,
    \cap_reg[2]_0 ,
    coll_reg_0,
    \frac_q_reg[5]_1 ,
    D,
    \kp1_reg[7]_0 ,
    \cap_reg[7]_1 );
  output [0:0]E;
  output [8:0]wr_data;
  output first;
  output [7:0]Q;
  output \k_reg[1]_0 ;
  output \k_reg[3]_0 ;
  output \k_reg[4]_0 ;
  output \k_reg[5]_0 ;
  output \k_reg[6]_0 ;
  output \k_reg[7]_0 ;
  output [3:0]S;
  output [7:0]\k_reg[7]_1 ;
  output \frac_q_reg[5]_0 ;
  output [3:0]\cap_reg[7]_0 ;
  input p_0_in__0;
  input [0:0]vld_o_reg_0;
  input clk;
  input last_o0;
  input [0:0]SR;
  input u_c;
  input first_reg_0;
  input rq_vld;
  input [0:0]CO;
  input [7:0]\k_reg[7]_2 ;
  input [7:0]\q_o_reg[7]_0 ;
  input any_valid;
  input \cap_reg[2]_0 ;
  input [0:0]coll_reg_0;
  input [0:0]\frac_q_reg[5]_1 ;
  input [5:0]D;
  input [7:0]\kp1_reg[7]_0 ;
  input [5:0]\cap_reg[7]_1 ;

  wire [0:0]CO;
  wire [5:0]D;
  wire [0:0]E;
  wire [7:0]Q;
  wire [3:0]S;
  wire [0:0]SR;
  wire any_valid;
  wire byp;
  wire cap;
  wire \cap[0]_i_1_n_0 ;
  wire \cap[2]_i_1_n_0 ;
  wire \cap[2]_i_2_n_0 ;
  wire \cap_reg[2]_0 ;
  wire [3:0]\cap_reg[7]_0 ;
  wire [5:0]\cap_reg[7]_1 ;
  wire clk;
  wire \cnt[0]_i_1_n_0 ;
  wire \cnt[1]_i_1_n_0 ;
  wire \cnt[2]_i_1_n_0 ;
  wire \cnt[3]_i_1_n_0 ;
  wire \cnt[4]_i_1_n_0 ;
  wire \cnt[6]_i_1_n_0 ;
  wire \cnt[7]_i_1_n_0 ;
  wire \cnt[7]_i_2_n_0 ;
  wire [7:0]cnt_reg;
  wire coll_i_1_n_0;
  wire coll_i_2_n_0;
  wire [0:0]coll_reg_0;
  wire coll_reg_n_0;
  wire first;
  wire first_el;
  wire first_reg_0;
  wire \frac_q_reg[5]_0 ;
  wire [0:0]\frac_q_reg[5]_1 ;
  wire \frac_q_reg_n_0_[0] ;
  wire \frac_q_reg_n_0_[1] ;
  wire \frac_q_reg_n_0_[2] ;
  wire \frac_q_reg_n_0_[3] ;
  wire \frac_q_reg_n_0_[4] ;
  wire \k_reg[1]_0 ;
  wire \k_reg[3]_0 ;
  wire \k_reg[4]_0 ;
  wire \k_reg[5]_0 ;
  wire \k_reg[6]_0 ;
  wire \k_reg[7]_0 ;
  wire [7:0]\k_reg[7]_1 ;
  wire [7:0]\k_reg[7]_2 ;
  wire [7:0]kp1;
  wire [7:0]\kp1_reg[7]_0 ;
  wire last_o0;
  wire p_0_in;
  wire p_0_in__0;
  wire [5:5]p_0_in__1;
  wire \q_o[0]_i_1_n_0 ;
  wire \q_o[0]_i_2_n_0 ;
  wire \q_o[1]_i_1_n_0 ;
  wire \q_o[2]_i_1_n_0 ;
  wire \q_o[2]_i_2_n_0 ;
  wire \q_o[3]_i_1_n_0 ;
  wire \q_o[4]_i_1_n_0 ;
  wire \q_o[5]_i_1_n_0 ;
  wire \q_o[6]_i_1_n_0 ;
  wire \q_o[7]_i_1_n_0 ;
  wire [7:0]\q_o_reg[7]_0 ;
  wire rq_vld;
  wire seen_m_i_1_n_0;
  wire seen_m_i_2_n_0;
  wire seen_m_i_3_n_0;
  wire seen_m_i_4_n_0;
  wire seen_m_reg_n_0;
  wire u_c;
  wire u_mode;
  wire [0:0]vld_o_reg_0;
  wire [8:0]wr_data;

  LUT1 #(
    .INIT(2'h1)) 
    byp_i_2
       (.I0(any_valid),
        .O(first_el));
  FDRE byp_reg
       (.C(clk),
        .CE(SR),
        .D(first_el),
        .Q(byp),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h9F909F9F9F909090)) 
    \cap[0]_i_1 
       (.I0(\k_reg[7]_2 [0]),
        .I1(u_c),
        .I2(first),
        .I3(\k_reg[7]_1 [0]),
        .I4(\cap[2]_i_2_n_0 ),
        .I5(kp1[0]),
        .O(\cap[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEA2A)) 
    \cap[1]_i_2 
       (.I0(\k_reg[7]_1 [1]),
        .I1(coll_reg_n_0),
        .I2(u_mode),
        .I3(kp1[1]),
        .O(\k_reg[1]_0 ));
  LUT6 #(
    .INIT(64'h6F606F6F6F606060)) 
    \cap[2]_i_1 
       (.I0(\k_reg[7]_2 [2]),
        .I1(\cap_reg[2]_0 ),
        .I2(first),
        .I3(\k_reg[7]_1 [2]),
        .I4(\cap[2]_i_2_n_0 ),
        .I5(kp1[2]),
        .O(\cap[2]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \cap[2]_i_2 
       (.I0(coll_reg_n_0),
        .I1(u_mode),
        .O(\cap[2]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hEA2A)) 
    \cap[3]_i_2 
       (.I0(\k_reg[7]_1 [3]),
        .I1(coll_reg_n_0),
        .I2(u_mode),
        .I3(kp1[3]),
        .O(\k_reg[3]_0 ));
  LUT4 #(
    .INIT(16'hEA2A)) 
    \cap[4]_i_2 
       (.I0(\k_reg[7]_1 [4]),
        .I1(coll_reg_n_0),
        .I2(u_mode),
        .I3(kp1[4]),
        .O(\k_reg[4]_0 ));
  LUT4 #(
    .INIT(16'hEA2A)) 
    \cap[5]_i_3 
       (.I0(\k_reg[7]_1 [5]),
        .I1(coll_reg_n_0),
        .I2(u_mode),
        .I3(kp1[5]),
        .O(\k_reg[5]_0 ));
  LUT4 #(
    .INIT(16'hEA2A)) 
    \cap[6]_i_2 
       (.I0(\k_reg[7]_1 [6]),
        .I1(coll_reg_n_0),
        .I2(u_mode),
        .I3(kp1[6]),
        .O(\k_reg[6]_0 ));
  LUT4 #(
    .INIT(16'hAE00)) 
    \cap[7]_i_1 
       (.I0(first),
        .I1(seen_m_i_2_n_0),
        .I2(byp),
        .I3(rq_vld),
        .O(cap));
  LUT4 #(
    .INIT(16'hEA2A)) 
    \cap[7]_i_5 
       (.I0(\k_reg[7]_1 [7]),
        .I1(coll_reg_n_0),
        .I2(u_mode),
        .I3(kp1[7]),
        .O(\k_reg[7]_0 ));
  FDRE \cap_reg[0] 
       (.C(clk),
        .CE(cap),
        .D(\cap[0]_i_1_n_0 ),
        .Q(Q[0]),
        .R(1'b0));
  FDRE \cap_reg[1] 
       (.C(clk),
        .CE(cap),
        .D(\cap_reg[7]_1 [0]),
        .Q(Q[1]),
        .R(1'b0));
  FDRE \cap_reg[2] 
       (.C(clk),
        .CE(cap),
        .D(\cap[2]_i_1_n_0 ),
        .Q(Q[2]),
        .R(1'b0));
  FDRE \cap_reg[3] 
       (.C(clk),
        .CE(cap),
        .D(\cap_reg[7]_1 [1]),
        .Q(Q[3]),
        .R(1'b0));
  FDRE \cap_reg[4] 
       (.C(clk),
        .CE(cap),
        .D(\cap_reg[7]_1 [2]),
        .Q(Q[4]),
        .R(1'b0));
  FDRE \cap_reg[5] 
       (.C(clk),
        .CE(cap),
        .D(\cap_reg[7]_1 [3]),
        .Q(Q[5]),
        .R(1'b0));
  FDRE \cap_reg[6] 
       (.C(clk),
        .CE(cap),
        .D(\cap_reg[7]_1 [4]),
        .Q(Q[6]),
        .R(1'b0));
  FDRE \cap_reg[7] 
       (.C(clk),
        .CE(cap),
        .D(\cap_reg[7]_1 [5]),
        .Q(Q[7]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \cnt[0]_i_1 
       (.I0(first),
        .I1(cnt_reg[0]),
        .O(\cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT3 #(
    .INIT(8'h14)) 
    \cnt[1]_i_1 
       (.I0(first),
        .I1(cnt_reg[0]),
        .I2(cnt_reg[1]),
        .O(\cnt[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT4 #(
    .INIT(16'h1444)) 
    \cnt[2]_i_1 
       (.I0(first),
        .I1(cnt_reg[2]),
        .I2(cnt_reg[1]),
        .I3(cnt_reg[0]),
        .O(\cnt[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT5 #(
    .INIT(32'h14444444)) 
    \cnt[3]_i_1 
       (.I0(first),
        .I1(cnt_reg[3]),
        .I2(cnt_reg[0]),
        .I3(cnt_reg[1]),
        .I4(cnt_reg[2]),
        .O(\cnt[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h1444444444444444)) 
    \cnt[4]_i_1 
       (.I0(first),
        .I1(cnt_reg[4]),
        .I2(cnt_reg[2]),
        .I3(cnt_reg[1]),
        .I4(cnt_reg[0]),
        .I5(cnt_reg[3]),
        .O(\cnt[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \cnt[5]_i_1 
       (.I0(cnt_reg[5]),
        .I1(cnt_reg[3]),
        .I2(cnt_reg[0]),
        .I3(cnt_reg[1]),
        .I4(cnt_reg[2]),
        .I5(cnt_reg[4]),
        .O(p_0_in__1));
  (* \PinAttr:I1:HOLD_DETOUR  = "188" *) 
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT3 #(
    .INIT(8'h14)) 
    \cnt[6]_i_1 
       (.I0(first),
        .I1(cnt_reg[6]),
        .I2(\cnt[7]_i_2_n_0 ),
        .O(\cnt[6]_i_1_n_0 ));
  (* \PinAttr:I3:HOLD_DETOUR  = "188" *) 
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT4 #(
    .INIT(16'h1444)) 
    \cnt[7]_i_1 
       (.I0(first),
        .I1(cnt_reg[7]),
        .I2(\cnt[7]_i_2_n_0 ),
        .I3(cnt_reg[6]),
        .O(\cnt[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \cnt[7]_i_2 
       (.I0(cnt_reg[5]),
        .I1(cnt_reg[3]),
        .I2(cnt_reg[0]),
        .I3(cnt_reg[1]),
        .I4(cnt_reg[2]),
        .I5(cnt_reg[4]),
        .O(\cnt[7]_i_2_n_0 ));
  FDRE \cnt_reg[0] 
       (.C(clk),
        .CE(rq_vld),
        .D(\cnt[0]_i_1_n_0 ),
        .Q(cnt_reg[0]),
        .R(1'b0));
  FDRE \cnt_reg[1] 
       (.C(clk),
        .CE(rq_vld),
        .D(\cnt[1]_i_1_n_0 ),
        .Q(cnt_reg[1]),
        .R(1'b0));
  FDRE \cnt_reg[2] 
       (.C(clk),
        .CE(rq_vld),
        .D(\cnt[2]_i_1_n_0 ),
        .Q(cnt_reg[2]),
        .R(1'b0));
  FDRE \cnt_reg[3] 
       (.C(clk),
        .CE(rq_vld),
        .D(\cnt[3]_i_1_n_0 ),
        .Q(cnt_reg[3]),
        .R(1'b0));
  FDRE \cnt_reg[4] 
       (.C(clk),
        .CE(rq_vld),
        .D(\cnt[4]_i_1_n_0 ),
        .Q(cnt_reg[4]),
        .R(1'b0));
  FDRE \cnt_reg[5] 
       (.C(clk),
        .CE(rq_vld),
        .D(p_0_in__1),
        .Q(cnt_reg[5]),
        .R(SR));
  FDRE \cnt_reg[6] 
       (.C(clk),
        .CE(rq_vld),
        .D(\cnt[6]_i_1_n_0 ),
        .Q(cnt_reg[6]),
        .R(1'b0));
  FDRE \cnt_reg[7] 
       (.C(clk),
        .CE(rq_vld),
        .D(\cnt[7]_i_1_n_0 ),
        .Q(cnt_reg[7]),
        .R(1'b0));
  LUT3 #(
    .INIT(8'h2A)) 
    coll_i_1
       (.I0(coll_i_2_n_0),
        .I1(first),
        .I2(rq_vld),
        .O(coll_i_1_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    coll_i_10
       (.I0(\k_reg[7]_1 [3]),
        .I1(\k_reg[7]_2 [3]),
        .I2(\k_reg[7]_1 [2]),
        .I3(\k_reg[7]_2 [2]),
        .O(S[1]));
  LUT4 #(
    .INIT(16'h9009)) 
    coll_i_11
       (.I0(\k_reg[7]_1 [1]),
        .I1(\k_reg[7]_2 [1]),
        .I2(\k_reg[7]_1 [0]),
        .I3(\k_reg[7]_2 [0]),
        .O(S[0]));
  LUT6 #(
    .INIT(64'hFFFFFFFF00000040)) 
    coll_i_2
       (.I0(seen_m_reg_n_0),
        .I1(coll_reg_0),
        .I2(rq_vld),
        .I3(byp),
        .I4(seen_m_i_2_n_0),
        .I5(coll_reg_n_0),
        .O(coll_i_2_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    coll_i_8
       (.I0(\k_reg[7]_1 [7]),
        .I1(\k_reg[7]_2 [7]),
        .I2(\k_reg[7]_1 [6]),
        .I3(\k_reg[7]_2 [6]),
        .O(S[3]));
  LUT4 #(
    .INIT(16'h9009)) 
    coll_i_9
       (.I0(\k_reg[7]_1 [5]),
        .I1(\k_reg[7]_2 [5]),
        .I2(\k_reg[7]_1 [4]),
        .I3(\k_reg[7]_2 [4]),
        .O(S[2]));
  FDRE coll_reg
       (.C(clk),
        .CE(1'b1),
        .D(coll_i_1_n_0),
        .Q(coll_reg_n_0),
        .R(1'b0));
  FDRE first_reg
       (.C(clk),
        .CE(1'b1),
        .D(first_reg_0),
        .Q(first),
        .R(p_0_in__0));
  FDRE \frac_q_reg[0] 
       (.C(clk),
        .CE(\frac_q_reg[5]_1 ),
        .D(D[0]),
        .Q(\frac_q_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \frac_q_reg[1] 
       (.C(clk),
        .CE(\frac_q_reg[5]_1 ),
        .D(D[1]),
        .Q(\frac_q_reg_n_0_[1] ),
        .R(1'b0));
  FDRE \frac_q_reg[2] 
       (.C(clk),
        .CE(\frac_q_reg[5]_1 ),
        .D(D[2]),
        .Q(\frac_q_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \frac_q_reg[3] 
       (.C(clk),
        .CE(\frac_q_reg[5]_1 ),
        .D(D[3]),
        .Q(\frac_q_reg_n_0_[3] ),
        .R(1'b0));
  FDRE \frac_q_reg[4] 
       (.C(clk),
        .CE(\frac_q_reg[5]_1 ),
        .D(D[4]),
        .Q(\frac_q_reg_n_0_[4] ),
        .R(1'b0));
  FDRE \frac_q_reg[5] 
       (.C(clk),
        .CE(\frac_q_reg[5]_1 ),
        .D(D[5]),
        .Q(p_0_in),
        .R(1'b0));
  FDRE \k_reg[0] 
       (.C(clk),
        .CE(SR),
        .D(\k_reg[7]_2 [0]),
        .Q(\k_reg[7]_1 [0]),
        .R(1'b0));
  FDRE \k_reg[1] 
       (.C(clk),
        .CE(SR),
        .D(\k_reg[7]_2 [1]),
        .Q(\k_reg[7]_1 [1]),
        .R(1'b0));
  FDRE \k_reg[2] 
       (.C(clk),
        .CE(SR),
        .D(\k_reg[7]_2 [2]),
        .Q(\k_reg[7]_1 [2]),
        .R(1'b0));
  FDRE \k_reg[3] 
       (.C(clk),
        .CE(SR),
        .D(\k_reg[7]_2 [3]),
        .Q(\k_reg[7]_1 [3]),
        .R(1'b0));
  FDRE \k_reg[4] 
       (.C(clk),
        .CE(SR),
        .D(\k_reg[7]_2 [4]),
        .Q(\k_reg[7]_1 [4]),
        .R(1'b0));
  FDRE \k_reg[5] 
       (.C(clk),
        .CE(SR),
        .D(\k_reg[7]_2 [5]),
        .Q(\k_reg[7]_1 [5]),
        .R(1'b0));
  FDRE \k_reg[6] 
       (.C(clk),
        .CE(SR),
        .D(\k_reg[7]_2 [6]),
        .Q(\k_reg[7]_1 [6]),
        .R(1'b0));
  FDRE \k_reg[7] 
       (.C(clk),
        .CE(SR),
        .D(\k_reg[7]_2 [7]),
        .Q(\k_reg[7]_1 [7]),
        .R(1'b0));
  FDRE \kp1_reg[0] 
       (.C(clk),
        .CE(SR),
        .D(\kp1_reg[7]_0 [0]),
        .Q(kp1[0]),
        .R(1'b0));
  FDRE \kp1_reg[1] 
       (.C(clk),
        .CE(SR),
        .D(\kp1_reg[7]_0 [1]),
        .Q(kp1[1]),
        .R(1'b0));
  FDRE \kp1_reg[2] 
       (.C(clk),
        .CE(SR),
        .D(\kp1_reg[7]_0 [2]),
        .Q(kp1[2]),
        .R(1'b0));
  FDRE \kp1_reg[3] 
       (.C(clk),
        .CE(SR),
        .D(\kp1_reg[7]_0 [3]),
        .Q(kp1[3]),
        .R(1'b0));
  FDRE \kp1_reg[4] 
       (.C(clk),
        .CE(SR),
        .D(\kp1_reg[7]_0 [4]),
        .Q(kp1[4]),
        .R(1'b0));
  FDRE \kp1_reg[5] 
       (.C(clk),
        .CE(SR),
        .D(\kp1_reg[7]_0 [5]),
        .Q(kp1[5]),
        .R(1'b0));
  FDRE \kp1_reg[6] 
       (.C(clk),
        .CE(SR),
        .D(\kp1_reg[7]_0 [6]),
        .Q(kp1[6]),
        .R(1'b0));
  FDRE \kp1_reg[7] 
       (.C(clk),
        .CE(SR),
        .D(\kp1_reg[7]_0 [7]),
        .Q(kp1[7]),
        .R(1'b0));
  FDRE last_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(last_o0),
        .Q(wr_data[8]),
        .R(p_0_in__0));
  LUT6 #(
    .INIT(64'hEFEAEFEF45404040)) 
    \q_o[0]_i_1 
       (.I0(byp),
        .I1(\q_o[0]_i_2_n_0 ),
        .I2(seen_m_i_2_n_0),
        .I3(Q[0]),
        .I4(CO),
        .I5(\k_reg[7]_2 [0]),
        .O(\q_o[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEA2A)) 
    \q_o[0]_i_2 
       (.I0(\k_reg[7]_1 [0]),
        .I1(coll_reg_n_0),
        .I2(u_mode),
        .I3(kp1[0]),
        .O(\q_o[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hEFEAEFEF45404040)) 
    \q_o[1]_i_1 
       (.I0(byp),
        .I1(\k_reg[1]_0 ),
        .I2(seen_m_i_2_n_0),
        .I3(Q[1]),
        .I4(CO),
        .I5(\k_reg[7]_2 [1]),
        .O(\q_o[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEFEAEFEF45404040)) 
    \q_o[2]_i_1 
       (.I0(byp),
        .I1(\q_o[2]_i_2_n_0 ),
        .I2(seen_m_i_2_n_0),
        .I3(Q[2]),
        .I4(CO),
        .I5(\k_reg[7]_2 [2]),
        .O(\q_o[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEA2A)) 
    \q_o[2]_i_2 
       (.I0(\k_reg[7]_1 [2]),
        .I1(coll_reg_n_0),
        .I2(u_mode),
        .I3(kp1[2]),
        .O(\q_o[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hEFEAEFEF45404040)) 
    \q_o[3]_i_1 
       (.I0(byp),
        .I1(\k_reg[3]_0 ),
        .I2(seen_m_i_2_n_0),
        .I3(Q[3]),
        .I4(CO),
        .I5(\k_reg[7]_2 [3]),
        .O(\q_o[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEFEAEFEF45404040)) 
    \q_o[4]_i_1 
       (.I0(byp),
        .I1(\k_reg[4]_0 ),
        .I2(seen_m_i_2_n_0),
        .I3(Q[4]),
        .I4(CO),
        .I5(\k_reg[7]_2 [4]),
        .O(\q_o[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEFEAEFEF45404040)) 
    \q_o[5]_i_1 
       (.I0(byp),
        .I1(\k_reg[5]_0 ),
        .I2(seen_m_i_2_n_0),
        .I3(Q[5]),
        .I4(CO),
        .I5(\k_reg[7]_2 [5]),
        .O(\q_o[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEFEAEFEF45404040)) 
    \q_o[6]_i_1 
       (.I0(byp),
        .I1(\k_reg[6]_0 ),
        .I2(seen_m_i_2_n_0),
        .I3(Q[6]),
        .I4(CO),
        .I5(\k_reg[7]_2 [6]),
        .O(\q_o[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEFEAEFEF45404040)) 
    \q_o[7]_i_1 
       (.I0(byp),
        .I1(\k_reg[7]_0 ),
        .I2(seen_m_i_2_n_0),
        .I3(Q[7]),
        .I4(CO),
        .I5(\k_reg[7]_2 [7]),
        .O(\q_o[7]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \q_o[7]_i_10 
       (.I0(Q[1]),
        .I1(\k_reg[7]_2 [1]),
        .I2(Q[0]),
        .I3(\k_reg[7]_2 [0]),
        .O(\cap_reg[7]_0 [0]));
  LUT4 #(
    .INIT(16'h9009)) 
    \q_o[7]_i_7 
       (.I0(Q[7]),
        .I1(\k_reg[7]_2 [7]),
        .I2(Q[6]),
        .I3(\k_reg[7]_2 [6]),
        .O(\cap_reg[7]_0 [3]));
  LUT4 #(
    .INIT(16'h9009)) 
    \q_o[7]_i_8 
       (.I0(Q[5]),
        .I1(\k_reg[7]_2 [5]),
        .I2(Q[4]),
        .I3(\k_reg[7]_2 [4]),
        .O(\cap_reg[7]_0 [2]));
  LUT4 #(
    .INIT(16'h9009)) 
    \q_o[7]_i_9 
       (.I0(Q[3]),
        .I1(\k_reg[7]_2 [3]),
        .I2(Q[2]),
        .I3(\k_reg[7]_2 [2]),
        .O(\cap_reg[7]_0 [1]));
  FDRE \q_o_reg[0] 
       (.C(clk),
        .CE(vld_o_reg_0),
        .D(\q_o[0]_i_1_n_0 ),
        .Q(wr_data[0]),
        .R(1'b0));
  FDRE \q_o_reg[1] 
       (.C(clk),
        .CE(vld_o_reg_0),
        .D(\q_o[1]_i_1_n_0 ),
        .Q(wr_data[1]),
        .R(1'b0));
  FDRE \q_o_reg[2] 
       (.C(clk),
        .CE(vld_o_reg_0),
        .D(\q_o[2]_i_1_n_0 ),
        .Q(wr_data[2]),
        .R(1'b0));
  FDRE \q_o_reg[3] 
       (.C(clk),
        .CE(vld_o_reg_0),
        .D(\q_o[3]_i_1_n_0 ),
        .Q(wr_data[3]),
        .R(1'b0));
  FDRE \q_o_reg[4] 
       (.C(clk),
        .CE(vld_o_reg_0),
        .D(\q_o[4]_i_1_n_0 ),
        .Q(wr_data[4]),
        .R(1'b0));
  FDRE \q_o_reg[5] 
       (.C(clk),
        .CE(vld_o_reg_0),
        .D(\q_o[5]_i_1_n_0 ),
        .Q(wr_data[5]),
        .R(1'b0));
  FDRE \q_o_reg[6] 
       (.C(clk),
        .CE(vld_o_reg_0),
        .D(\q_o[6]_i_1_n_0 ),
        .Q(wr_data[6]),
        .R(1'b0));
  FDRE \q_o_reg[7] 
       (.C(clk),
        .CE(vld_o_reg_0),
        .D(\q_o[7]_i_1_n_0 ),
        .Q(wr_data[7]),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h00BAAAAA)) 
    seen_m_i_1
       (.I0(seen_m_reg_n_0),
        .I1(byp),
        .I2(seen_m_i_2_n_0),
        .I3(first),
        .I4(rq_vld),
        .O(seen_m_i_1_n_0));
  LUT6 #(
    .INIT(64'h0000000000009009)) 
    seen_m_i_2
       (.I0(cnt_reg[6]),
        .I1(\q_o_reg[7]_0 [6]),
        .I2(cnt_reg[7]),
        .I3(\q_o_reg[7]_0 [7]),
        .I4(seen_m_i_3_n_0),
        .I5(seen_m_i_4_n_0),
        .O(seen_m_i_2_n_0));
  LUT6 #(
    .INIT(64'h6FF6FFFFFFFF6FF6)) 
    seen_m_i_3
       (.I0(\q_o_reg[7]_0 [0]),
        .I1(cnt_reg[0]),
        .I2(cnt_reg[1]),
        .I3(\q_o_reg[7]_0 [1]),
        .I4(cnt_reg[2]),
        .I5(\q_o_reg[7]_0 [2]),
        .O(seen_m_i_3_n_0));
  LUT6 #(
    .INIT(64'h6FF6FFFFFFFF6FF6)) 
    seen_m_i_4
       (.I0(\q_o_reg[7]_0 [3]),
        .I1(cnt_reg[3]),
        .I2(cnt_reg[4]),
        .I3(\q_o_reg[7]_0 [4]),
        .I4(cnt_reg[5]),
        .I5(\q_o_reg[7]_0 [5]),
        .O(seen_m_i_4_n_0));
  FDRE seen_m_reg
       (.C(clk),
        .CE(1'b1),
        .D(seen_m_i_1_n_0),
        .Q(seen_m_reg_n_0),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h5555555555555557)) 
    u_mode_i_4
       (.I0(p_0_in),
        .I1(\frac_q_reg_n_0_[4] ),
        .I2(\frac_q_reg_n_0_[0] ),
        .I3(\frac_q_reg_n_0_[2] ),
        .I4(\frac_q_reg_n_0_[1] ),
        .I5(\frac_q_reg_n_0_[3] ),
        .O(\frac_q_reg[5]_0 ));
  FDRE u_mode_reg
       (.C(clk),
        .CE(SR),
        .D(u_c),
        .Q(u_mode),
        .R(1'b0));
  FDRE vld_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_o_reg_0),
        .Q(E),
        .R(p_0_in__0));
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
