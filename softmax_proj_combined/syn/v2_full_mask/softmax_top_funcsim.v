// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Mon Dec  7 15:10:09 2026
// Host        : luwenyuan running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               E:/AntigravityOutputs/rtl_projects/softmax_proj_combined/syn/v2_full_mask/softmax_top_funcsim.v
// Design      : softmax_top
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module softmax_exp_iexp
   (last_5_reg_r_0,
    iexp_last,
    vld_1,
    vld_2,
    vld_3,
    vld_4,
    vld_5,
    vld_6,
    vld_7,
    vld_o,
    \rem_1_reg[4]_0 ,
    iexp_e,
    zero_1,
    zero_2,
    zero_3,
    zero_4,
    zero_5,
    zero_6,
    zero_7,
    zero_8,
    \s20_reg[28] ,
    vld_o_reg_0,
    \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ,
    \ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ,
    last_o_reg_0,
    clk,
    last_10,
    vld_i00_out,
    rem_10,
    \rem_1_reg[10]_0 ,
    \rem_1_reg[9]_0 ,
    \rem_1_reg[8]_0 ,
    \rem_1_reg[7]_0 ,
    \rem_1_reg[6]_0 ,
    \rem_1_reg[5]_0 ,
    \rem_1_reg[4]_1 ,
    D,
    ls_80,
    E,
    \z_4_reg[4]_0 ,
    \z_5_reg[4]_0 ,
    \z_6_reg[4]_0 ,
    \rem_1_reg[3]_0 ,
    zero_1_reg_0,
    zero_2_reg_0,
    zero_3_reg_0,
    zero_4_reg_0,
    zero_5_reg_0,
    zero_6_reg_0,
    zero_7_reg_0,
    zero_8_reg_0,
    \acc_reg[24] ,
    \acc_reg[24]_0 ,
    \acc_reg[24]_1 ,
    any_valid,
    \acc_reg[24]_2 ,
    \mv_reg[3] ,
    \ml_reg[3] ,
    \rem_2_reg[8]_0 ,
    \z_7_reg[4]_0 ,
    \acc_reg[3]_i_2_0 ,
    \acc_reg[3]_i_2_1 ,
    \acc_reg[19]_i_2_0 ,
    \acc_reg[3]_i_2_2 ,
    \acc_reg[3]_i_2_3 ,
    \acc_reg[3]_i_2_4 ,
    \acc_reg[7]_i_2_0 ,
    \acc_reg[7]_i_2_1 ,
    \acc_reg[7]_i_2_2 ,
    \acc_reg[7]_i_2_3 ,
    \acc_reg[11]_i_2_0 ,
    \acc_reg[11]_i_2_1 ,
    \acc_reg[11]_i_2_2 ,
    \acc_reg[11]_i_2_3 ,
    \acc_reg[15]_i_2_0 ,
    \acc_reg[15]_i_2_1 ,
    \acc_reg[15]_i_2_2 ,
    \acc_reg[15]_i_2_3 ,
    \acc_reg[19]_i_2_1 ,
    pwropt);
  output last_5_reg_r_0;
  output iexp_last;
  output vld_1;
  output vld_2;
  output vld_3;
  output vld_4;
  output vld_5;
  output vld_6;
  output vld_7;
  output vld_o;
  output \rem_1_reg[4]_0 ;
  output [16:0]iexp_e;
  output zero_1;
  output zero_2;
  output zero_3;
  output zero_4;
  output zero_5;
  output zero_6;
  output zero_7;
  output zero_8;
  output [24:0]\s20_reg[28] ;
  output vld_o_reg_0;
  output \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ;
  output \ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ;
  input last_o_reg_0;
  input clk;
  input last_10;
  input vld_i00_out;
  input rem_10;
  input \rem_1_reg[10]_0 ;
  input \rem_1_reg[9]_0 ;
  input \rem_1_reg[8]_0 ;
  input \rem_1_reg[7]_0 ;
  input \rem_1_reg[6]_0 ;
  input \rem_1_reg[5]_0 ;
  input \rem_1_reg[4]_1 ;
  input [0:0]D;
  input ls_80;
  input [0:0]E;
  input [0:0]\z_4_reg[4]_0 ;
  input [0:0]\z_5_reg[4]_0 ;
  input [0:0]\z_6_reg[4]_0 ;
  input \rem_1_reg[3]_0 ;
  input zero_1_reg_0;
  input zero_2_reg_0;
  input zero_3_reg_0;
  input zero_4_reg_0;
  input zero_5_reg_0;
  input zero_6_reg_0;
  input zero_7_reg_0;
  input zero_8_reg_0;
  input [24:0]\acc_reg[24] ;
  input [1:0]\acc_reg[24]_0 ;
  input [1:0]\acc_reg[24]_1 ;
  input any_valid;
  input [24:0]\acc_reg[24]_2 ;
  input \mv_reg[3] ;
  input \ml_reg[3] ;
  input [0:0]\rem_2_reg[8]_0 ;
  input [0:0]\z_7_reg[4]_0 ;
  input \acc_reg[3]_i_2_0 ;
  input \acc_reg[3]_i_2_1 ;
  input [16:0]\acc_reg[19]_i_2_0 ;
  input \acc_reg[3]_i_2_2 ;
  input \acc_reg[3]_i_2_3 ;
  input \acc_reg[3]_i_2_4 ;
  input \acc_reg[7]_i_2_0 ;
  input \acc_reg[7]_i_2_1 ;
  input \acc_reg[7]_i_2_2 ;
  input \acc_reg[7]_i_2_3 ;
  input \acc_reg[11]_i_2_0 ;
  input \acc_reg[11]_i_2_1 ;
  input \acc_reg[11]_i_2_2 ;
  input \acc_reg[11]_i_2_3 ;
  input \acc_reg[15]_i_2_0 ;
  input \acc_reg[15]_i_2_1 ;
  input \acc_reg[15]_i_2_2 ;
  input \acc_reg[15]_i_2_3 ;
  input \acc_reg[19]_i_2_1 ;
  output pwropt;

  wire [0:0]D;
  wire [0:0]E;
  wire \acc[11]_i_3_n_0 ;
  wire \acc[11]_i_4_n_0 ;
  wire \acc[11]_i_5_n_0 ;
  wire \acc[11]_i_6_n_0 ;
  wire \acc[15]_i_3_n_0 ;
  wire \acc[15]_i_4_n_0 ;
  wire \acc[15]_i_5_n_0 ;
  wire \acc[15]_i_6_n_0 ;
  wire \acc[19]_i_3_n_0 ;
  wire \acc[3]_i_3_n_0 ;
  wire \acc[3]_i_4_n_0 ;
  wire \acc[3]_i_5_n_0 ;
  wire \acc[3]_i_6_n_0 ;
  wire \acc[7]_i_3_n_0 ;
  wire \acc[7]_i_4_n_0 ;
  wire \acc[7]_i_5_n_0 ;
  wire \acc[7]_i_6_n_0 ;
  wire \acc_reg[11]_i_2_0 ;
  wire \acc_reg[11]_i_2_1 ;
  wire \acc_reg[11]_i_2_2 ;
  wire \acc_reg[11]_i_2_3 ;
  wire \acc_reg[11]_i_2_n_0 ;
  wire \acc_reg[15]_i_2_0 ;
  wire \acc_reg[15]_i_2_1 ;
  wire \acc_reg[15]_i_2_2 ;
  wire \acc_reg[15]_i_2_3 ;
  wire \acc_reg[15]_i_2_n_0 ;
  wire [16:0]\acc_reg[19]_i_2_0 ;
  wire \acc_reg[19]_i_2_1 ;
  wire \acc_reg[19]_i_2_n_0 ;
  wire \acc_reg[23]_i_2_n_0 ;
  wire [24:0]\acc_reg[24] ;
  wire [1:0]\acc_reg[24]_0 ;
  wire [1:0]\acc_reg[24]_1 ;
  wire [24:0]\acc_reg[24]_2 ;
  wire \acc_reg[3]_i_2_0 ;
  wire \acc_reg[3]_i_2_1 ;
  wire \acc_reg[3]_i_2_2 ;
  wire \acc_reg[3]_i_2_3 ;
  wire \acc_reg[3]_i_2_4 ;
  wire \acc_reg[3]_i_2_n_0 ;
  wire \acc_reg[7]_i_2_0 ;
  wire \acc_reg[7]_i_2_1 ;
  wire \acc_reg[7]_i_2_2 ;
  wire \acc_reg[7]_i_2_3 ;
  wire \acc_reg[7]_i_2_n_0 ;
  wire any_valid;
  wire clk;
  wire [9:9]d3;
  wire \e_q[14]_i_1_n_0 ;
  wire \e_q[15]_i_1__0_n_0 ;
  wire \e_q[16]_i_1_n_0 ;
  wire \e_q[16]_i_2__0_n_0 ;
  wire ge3;
  wire [7:0]hh_4;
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
  wire [24:0]in21;
  wire [16:16]l_7;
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
  wire last_o_reg_0;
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
  wire rem_10;
  wire \rem_1_reg[10]_0 ;
  wire \rem_1_reg[3]_0 ;
  wire \rem_1_reg[4]_0 ;
  wire \rem_1_reg[4]_1 ;
  wire \rem_1_reg[5]_0 ;
  wire \rem_1_reg[6]_0 ;
  wire \rem_1_reg[7]_0 ;
  wire \rem_1_reg[8]_0 ;
  wire \rem_1_reg[9]_0 ;
  wire \rem_1_reg_n_0_[10] ;
  wire \rem_1_reg_n_0_[3] ;
  wire \rem_1_reg_n_0_[5] ;
  wire \rem_1_reg_n_0_[6] ;
  wire \rem_1_reg_n_0_[7] ;
  wire \rem_1_reg_n_0_[8] ;
  wire \rem_1_reg_n_0_[9] ;
  wire [8:1]rem_2;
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
  wire [0:0]\rem_2_reg[8]_0 ;
  wire [24:0]\s20_reg[28] ;
  wire [17:0]sq_5;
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
  wire \u_3[0]_i_2_n_0 ;
  wire \u_3[1]_i_1_n_0 ;
  wire \u_3[5]_i_2_n_0 ;
  wire \u_3[5]_i_3_n_0 ;
  wire \u_3[5]_i_4_n_0 ;
  wire \u_3[5]_i_5_n_0 ;
  wire \u_3[5]_i_6_n_0 ;
  wire \u_3[5]_i_7_n_0 ;
  wire \u_3[5]_i_8_n_0 ;
  wire \u_3[8]_i_3_n_0 ;
  wire \u_3[8]_i_4_n_0 ;
  wire \u_3[8]_i_5_n_0 ;
  wire \u_3_reg[5]_i_1_n_0 ;
  wire \u_3_reg[5]_i_1_n_4 ;
  wire \u_3_reg[5]_i_1_n_5 ;
  wire \u_3_reg[5]_i_1_n_6 ;
  wire \u_3_reg[5]_i_1_n_7 ;
  wire \u_3_reg[8]_i_1_n_5 ;
  wire \u_3_reg[8]_i_1_n_6 ;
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
  wire vld_o_reg_0;
  wire [1:1]z_1;
  wire [3:0]z_2;
  wire \z_2[0]_i_1_n_0 ;
  wire \z_2[1]_i_1_n_0 ;
  wire [4:1]z_3;
  wire [4:1]z_4;
  wire [0:0]\z_4_reg[4]_0 ;
  wire [4:1]z_5;
  wire [0:0]\z_5_reg[4]_0 ;
  wire [4:1]z_6;
  wire [0:0]\z_6_reg[4]_0 ;
  wire [4:0]z_7;
  wire [0:0]\z_7_reg[4]_0 ;
  wire zero_1;
  wire zero_1_reg_0;
  wire zero_2;
  wire zero_2_reg_0;
  wire zero_3;
  wire zero_3_reg_0;
  wire zero_4;
  wire zero_4_reg_0;
  wire zero_5;
  wire zero_5_reg_0;
  wire zero_6;
  wire zero_6_reg_0;
  wire zero_7;
  wire zero_7_reg_0;
  wire zero_8;
  wire zero_8_reg_0;
  wire [1:0]zf_8;
  wire [2:0]\NLW_acc_reg[11]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_acc_reg[15]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_acc_reg[19]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_acc_reg[23]_i_2_CO_UNCONNECTED ;
  wire [3:0]\NLW_acc_reg[24]_i_4_CO_UNCONNECTED ;
  wire [3:1]\NLW_acc_reg[24]_i_4_O_UNCONNECTED ;
  wire [2:0]\NLW_acc_reg[3]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_acc_reg[7]_i_2_CO_UNCONNECTED ;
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
  wire [2:0]\NLW_u_3_reg[5]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_u_3_reg[8]_i_1_CO_UNCONNECTED ;
  wire [3:3]\NLW_u_3_reg[8]_i_1_O_UNCONNECTED ;

  assign pwropt = vld_8;
  LUT6 #(
    .INIT(64'hC000AAAA0000AAAA)) 
    \acc[0]_i_1 
       (.I0(in21[0]),
        .I1(\acc_reg[24] [0]),
        .I2(\acc_reg[24]_0 [0]),
        .I3(\acc_reg[24]_0 [1]),
        .I4(\acc_reg[24]_1 [1]),
        .I5(any_valid),
        .O(\s20_reg[28] [0]));
  LUT6 #(
    .INIT(64'hC000AAAA0000AAAA)) 
    \acc[10]_i_1 
       (.I0(in21[10]),
        .I1(\acc_reg[24] [10]),
        .I2(\acc_reg[24]_0 [0]),
        .I3(\acc_reg[24]_0 [1]),
        .I4(\acc_reg[24]_1 [1]),
        .I5(any_valid),
        .O(\s20_reg[28] [10]));
  LUT6 #(
    .INIT(64'hC000AAAA0000AAAA)) 
    \acc[11]_i_1 
       (.I0(in21[11]),
        .I1(\acc_reg[24] [11]),
        .I2(\acc_reg[24]_0 [0]),
        .I3(\acc_reg[24]_0 [1]),
        .I4(\acc_reg[24]_1 [1]),
        .I5(any_valid),
        .O(\s20_reg[28] [11]));
  LUT6 #(
    .INIT(64'h5655665556666666)) 
    \acc[11]_i_3 
       (.I0(\acc_reg[24]_2 [11]),
        .I1(\acc_reg[11]_i_2_3 ),
        .I2(iexp_e[11]),
        .I3(\acc_reg[3]_i_2_1 ),
        .I4(vld_o),
        .I5(\acc_reg[19]_i_2_0 [11]),
        .O(\acc[11]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h5655665556666666)) 
    \acc[11]_i_4 
       (.I0(\acc_reg[24]_2 [10]),
        .I1(\acc_reg[11]_i_2_2 ),
        .I2(iexp_e[10]),
        .I3(\acc_reg[3]_i_2_1 ),
        .I4(vld_o),
        .I5(\acc_reg[19]_i_2_0 [10]),
        .O(\acc[11]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h5655665556666666)) 
    \acc[11]_i_5 
       (.I0(\acc_reg[24]_2 [9]),
        .I1(\acc_reg[11]_i_2_1 ),
        .I2(iexp_e[9]),
        .I3(\acc_reg[3]_i_2_1 ),
        .I4(vld_o),
        .I5(\acc_reg[19]_i_2_0 [9]),
        .O(\acc[11]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h5655665556666666)) 
    \acc[11]_i_6 
       (.I0(\acc_reg[24]_2 [8]),
        .I1(\acc_reg[11]_i_2_0 ),
        .I2(iexp_e[8]),
        .I3(\acc_reg[3]_i_2_1 ),
        .I4(vld_o),
        .I5(\acc_reg[19]_i_2_0 [8]),
        .O(\acc[11]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hC000AAAA0000AAAA)) 
    \acc[12]_i_1 
       (.I0(in21[12]),
        .I1(\acc_reg[24] [12]),
        .I2(\acc_reg[24]_0 [0]),
        .I3(\acc_reg[24]_0 [1]),
        .I4(\acc_reg[24]_1 [1]),
        .I5(any_valid),
        .O(\s20_reg[28] [12]));
  LUT6 #(
    .INIT(64'hC000AAAA0000AAAA)) 
    \acc[13]_i_1 
       (.I0(in21[13]),
        .I1(\acc_reg[24] [13]),
        .I2(\acc_reg[24]_0 [0]),
        .I3(\acc_reg[24]_0 [1]),
        .I4(\acc_reg[24]_1 [1]),
        .I5(any_valid),
        .O(\s20_reg[28] [13]));
  (* \PinAttr:I1:HOLD_DETOUR  = "184" *) 
  LUT6 #(
    .INIT(64'hC000AAAA0000AAAA)) 
    \acc[14]_i_1 
       (.I0(in21[14]),
        .I1(\acc_reg[24] [14]),
        .I2(\acc_reg[24]_0 [0]),
        .I3(\acc_reg[24]_0 [1]),
        .I4(\acc_reg[24]_1 [1]),
        .I5(any_valid),
        .O(\s20_reg[28] [14]));
  LUT6 #(
    .INIT(64'hC000AAAA0000AAAA)) 
    \acc[15]_i_1 
       (.I0(in21[15]),
        .I1(\acc_reg[24] [15]),
        .I2(\acc_reg[24]_0 [0]),
        .I3(\acc_reg[24]_0 [1]),
        .I4(\acc_reg[24]_1 [1]),
        .I5(any_valid),
        .O(\s20_reg[28] [15]));
  LUT6 #(
    .INIT(64'h5655665556666666)) 
    \acc[15]_i_3 
       (.I0(\acc_reg[24]_2 [15]),
        .I1(\acc_reg[15]_i_2_3 ),
        .I2(iexp_e[15]),
        .I3(\acc_reg[3]_i_2_1 ),
        .I4(vld_o),
        .I5(\acc_reg[19]_i_2_0 [15]),
        .O(\acc[15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h5655665556666666)) 
    \acc[15]_i_4 
       (.I0(\acc_reg[24]_2 [14]),
        .I1(\acc_reg[15]_i_2_2 ),
        .I2(iexp_e[14]),
        .I3(\acc_reg[3]_i_2_1 ),
        .I4(vld_o),
        .I5(\acc_reg[19]_i_2_0 [14]),
        .O(\acc[15]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h5655665556666666)) 
    \acc[15]_i_5 
       (.I0(\acc_reg[24]_2 [13]),
        .I1(\acc_reg[15]_i_2_1 ),
        .I2(iexp_e[13]),
        .I3(\acc_reg[3]_i_2_1 ),
        .I4(vld_o),
        .I5(\acc_reg[19]_i_2_0 [13]),
        .O(\acc[15]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h5655665556666666)) 
    \acc[15]_i_6 
       (.I0(\acc_reg[24]_2 [12]),
        .I1(\acc_reg[15]_i_2_0 ),
        .I2(iexp_e[12]),
        .I3(\acc_reg[3]_i_2_1 ),
        .I4(vld_o),
        .I5(\acc_reg[19]_i_2_0 [12]),
        .O(\acc[15]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hC000AAAA0000AAAA)) 
    \acc[16]_i_1 
       (.I0(in21[16]),
        .I1(\acc_reg[24] [16]),
        .I2(\acc_reg[24]_0 [0]),
        .I3(\acc_reg[24]_0 [1]),
        .I4(\acc_reg[24]_1 [1]),
        .I5(any_valid),
        .O(\s20_reg[28] [16]));
  LUT6 #(
    .INIT(64'hC000AAAA0000AAAA)) 
    \acc[17]_i_1 
       (.I0(in21[17]),
        .I1(\acc_reg[24] [17]),
        .I2(\acc_reg[24]_0 [0]),
        .I3(\acc_reg[24]_0 [1]),
        .I4(\acc_reg[24]_1 [1]),
        .I5(any_valid),
        .O(\s20_reg[28] [17]));
  LUT6 #(
    .INIT(64'hC000AAAA0000AAAA)) 
    \acc[18]_i_1 
       (.I0(in21[18]),
        .I1(\acc_reg[24] [18]),
        .I2(\acc_reg[24]_0 [0]),
        .I3(\acc_reg[24]_0 [1]),
        .I4(\acc_reg[24]_1 [1]),
        .I5(any_valid),
        .O(\s20_reg[28] [18]));
  LUT6 #(
    .INIT(64'hC000AAAA0000AAAA)) 
    \acc[19]_i_1 
       (.I0(in21[19]),
        .I1(\acc_reg[24] [19]),
        .I2(\acc_reg[24]_0 [0]),
        .I3(\acc_reg[24]_0 [1]),
        .I4(\acc_reg[24]_1 [1]),
        .I5(any_valid),
        .O(\s20_reg[28] [19]));
  LUT6 #(
    .INIT(64'h5655665556666666)) 
    \acc[19]_i_3 
       (.I0(\acc_reg[24]_2 [16]),
        .I1(\acc_reg[19]_i_2_1 ),
        .I2(iexp_e[16]),
        .I3(\acc_reg[3]_i_2_1 ),
        .I4(vld_o),
        .I5(\acc_reg[19]_i_2_0 [16]),
        .O(\acc[19]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hC000AAAA0000AAAA)) 
    \acc[1]_i_1 
       (.I0(in21[1]),
        .I1(\acc_reg[24] [1]),
        .I2(\acc_reg[24]_0 [0]),
        .I3(\acc_reg[24]_0 [1]),
        .I4(\acc_reg[24]_1 [1]),
        .I5(any_valid),
        .O(\s20_reg[28] [1]));
  LUT6 #(
    .INIT(64'hC000AAAA0000AAAA)) 
    \acc[20]_i_1 
       (.I0(in21[20]),
        .I1(\acc_reg[24] [20]),
        .I2(\acc_reg[24]_0 [0]),
        .I3(\acc_reg[24]_0 [1]),
        .I4(\acc_reg[24]_1 [1]),
        .I5(any_valid),
        .O(\s20_reg[28] [20]));
  LUT6 #(
    .INIT(64'hC000AAAA0000AAAA)) 
    \acc[21]_i_1 
       (.I0(in21[21]),
        .I1(\acc_reg[24] [21]),
        .I2(\acc_reg[24]_0 [0]),
        .I3(\acc_reg[24]_0 [1]),
        .I4(\acc_reg[24]_1 [1]),
        .I5(any_valid),
        .O(\s20_reg[28] [21]));
  LUT6 #(
    .INIT(64'hC000AAAA0000AAAA)) 
    \acc[22]_i_1 
       (.I0(in21[22]),
        .I1(\acc_reg[24] [22]),
        .I2(\acc_reg[24]_0 [0]),
        .I3(\acc_reg[24]_0 [1]),
        .I4(\acc_reg[24]_1 [1]),
        .I5(any_valid),
        .O(\s20_reg[28] [22]));
  LUT6 #(
    .INIT(64'hC000AAAA0000AAAA)) 
    \acc[23]_i_1 
       (.I0(in21[23]),
        .I1(\acc_reg[24] [23]),
        .I2(\acc_reg[24]_0 [0]),
        .I3(\acc_reg[24]_0 [1]),
        .I4(\acc_reg[24]_1 [1]),
        .I5(any_valid),
        .O(\s20_reg[28] [23]));
  LUT6 #(
    .INIT(64'hC000AAAA0000AAAA)) 
    \acc[24]_i_2 
       (.I0(in21[24]),
        .I1(\acc_reg[24] [24]),
        .I2(\acc_reg[24]_0 [0]),
        .I3(\acc_reg[24]_0 [1]),
        .I4(\acc_reg[24]_1 [1]),
        .I5(any_valid),
        .O(\s20_reg[28] [24]));
  LUT6 #(
    .INIT(64'hC000AAAA0000AAAA)) 
    \acc[2]_i_1 
       (.I0(in21[2]),
        .I1(\acc_reg[24] [2]),
        .I2(\acc_reg[24]_0 [0]),
        .I3(\acc_reg[24]_0 [1]),
        .I4(\acc_reg[24]_1 [1]),
        .I5(any_valid),
        .O(\s20_reg[28] [2]));
  LUT6 #(
    .INIT(64'hC000AAAA0000AAAA)) 
    \acc[3]_i_1 
       (.I0(in21[3]),
        .I1(\acc_reg[24] [3]),
        .I2(\acc_reg[24]_0 [0]),
        .I3(\acc_reg[24]_0 [1]),
        .I4(\acc_reg[24]_1 [1]),
        .I5(any_valid),
        .O(\s20_reg[28] [3]));
  LUT6 #(
    .INIT(64'h5655665556666666)) 
    \acc[3]_i_3 
       (.I0(\acc_reg[24]_2 [3]),
        .I1(\acc_reg[3]_i_2_4 ),
        .I2(iexp_e[3]),
        .I3(\acc_reg[3]_i_2_1 ),
        .I4(vld_o),
        .I5(\acc_reg[19]_i_2_0 [3]),
        .O(\acc[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h5655665556666666)) 
    \acc[3]_i_4 
       (.I0(\acc_reg[24]_2 [2]),
        .I1(\acc_reg[3]_i_2_3 ),
        .I2(iexp_e[2]),
        .I3(\acc_reg[3]_i_2_1 ),
        .I4(vld_o),
        .I5(\acc_reg[19]_i_2_0 [2]),
        .O(\acc[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h5655665556666666)) 
    \acc[3]_i_5 
       (.I0(\acc_reg[24]_2 [1]),
        .I1(\acc_reg[3]_i_2_2 ),
        .I2(iexp_e[1]),
        .I3(\acc_reg[3]_i_2_1 ),
        .I4(vld_o),
        .I5(\acc_reg[19]_i_2_0 [1]),
        .O(\acc[3]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h5655665556666666)) 
    \acc[3]_i_6 
       (.I0(\acc_reg[24]_2 [0]),
        .I1(\acc_reg[3]_i_2_0 ),
        .I2(iexp_e[0]),
        .I3(\acc_reg[3]_i_2_1 ),
        .I4(vld_o),
        .I5(\acc_reg[19]_i_2_0 [0]),
        .O(\acc[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hC000AAAA0000AAAA)) 
    \acc[4]_i_1 
       (.I0(in21[4]),
        .I1(\acc_reg[24] [4]),
        .I2(\acc_reg[24]_0 [0]),
        .I3(\acc_reg[24]_0 [1]),
        .I4(\acc_reg[24]_1 [1]),
        .I5(any_valid),
        .O(\s20_reg[28] [4]));
  LUT6 #(
    .INIT(64'hC000AAAA0000AAAA)) 
    \acc[5]_i_1 
       (.I0(in21[5]),
        .I1(\acc_reg[24] [5]),
        .I2(\acc_reg[24]_0 [0]),
        .I3(\acc_reg[24]_0 [1]),
        .I4(\acc_reg[24]_1 [1]),
        .I5(any_valid),
        .O(\s20_reg[28] [5]));
  LUT6 #(
    .INIT(64'hC000AAAA0000AAAA)) 
    \acc[6]_i_1 
       (.I0(in21[6]),
        .I1(\acc_reg[24] [6]),
        .I2(\acc_reg[24]_0 [0]),
        .I3(\acc_reg[24]_0 [1]),
        .I4(\acc_reg[24]_1 [1]),
        .I5(any_valid),
        .O(\s20_reg[28] [6]));
  LUT6 #(
    .INIT(64'hC000AAAA0000AAAA)) 
    \acc[7]_i_1 
       (.I0(in21[7]),
        .I1(\acc_reg[24] [7]),
        .I2(\acc_reg[24]_0 [0]),
        .I3(\acc_reg[24]_0 [1]),
        .I4(\acc_reg[24]_1 [1]),
        .I5(any_valid),
        .O(\s20_reg[28] [7]));
  LUT6 #(
    .INIT(64'h5655665556666666)) 
    \acc[7]_i_3 
       (.I0(\acc_reg[24]_2 [7]),
        .I1(\acc_reg[7]_i_2_3 ),
        .I2(iexp_e[7]),
        .I3(\acc_reg[3]_i_2_1 ),
        .I4(vld_o),
        .I5(\acc_reg[19]_i_2_0 [7]),
        .O(\acc[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h5655665556666666)) 
    \acc[7]_i_4 
       (.I0(\acc_reg[24]_2 [6]),
        .I1(\acc_reg[7]_i_2_2 ),
        .I2(iexp_e[6]),
        .I3(\acc_reg[3]_i_2_1 ),
        .I4(vld_o),
        .I5(\acc_reg[19]_i_2_0 [6]),
        .O(\acc[7]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h5655665556666666)) 
    \acc[7]_i_5 
       (.I0(\acc_reg[24]_2 [5]),
        .I1(\acc_reg[7]_i_2_1 ),
        .I2(iexp_e[5]),
        .I3(\acc_reg[3]_i_2_1 ),
        .I4(vld_o),
        .I5(\acc_reg[19]_i_2_0 [5]),
        .O(\acc[7]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h5655665556666666)) 
    \acc[7]_i_6 
       (.I0(\acc_reg[24]_2 [4]),
        .I1(\acc_reg[7]_i_2_0 ),
        .I2(iexp_e[4]),
        .I3(\acc_reg[3]_i_2_1 ),
        .I4(vld_o),
        .I5(\acc_reg[19]_i_2_0 [4]),
        .O(\acc[7]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hC000AAAA0000AAAA)) 
    \acc[8]_i_1 
       (.I0(in21[8]),
        .I1(\acc_reg[24] [8]),
        .I2(\acc_reg[24]_0 [0]),
        .I3(\acc_reg[24]_0 [1]),
        .I4(\acc_reg[24]_1 [1]),
        .I5(any_valid),
        .O(\s20_reg[28] [8]));
  LUT6 #(
    .INIT(64'hC000AAAA0000AAAA)) 
    \acc[9]_i_1 
       (.I0(in21[9]),
        .I1(\acc_reg[24] [9]),
        .I2(\acc_reg[24]_0 [0]),
        .I3(\acc_reg[24]_0 [1]),
        .I4(\acc_reg[24]_1 [1]),
        .I5(any_valid),
        .O(\s20_reg[28] [9]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[11]_i_2 
       (.CI(\acc_reg[7]_i_2_n_0 ),
        .CO({\acc_reg[11]_i_2_n_0 ,\NLW_acc_reg[11]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(\acc_reg[24]_2 [11:8]),
        .O(in21[11:8]),
        .S({\acc[11]_i_3_n_0 ,\acc[11]_i_4_n_0 ,\acc[11]_i_5_n_0 ,\acc[11]_i_6_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[15]_i_2 
       (.CI(\acc_reg[11]_i_2_n_0 ),
        .CO({\acc_reg[15]_i_2_n_0 ,\NLW_acc_reg[15]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(\acc_reg[24]_2 [15:12]),
        .O(in21[15:12]),
        .S({\acc[15]_i_3_n_0 ,\acc[15]_i_4_n_0 ,\acc[15]_i_5_n_0 ,\acc[15]_i_6_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[19]_i_2 
       (.CI(\acc_reg[15]_i_2_n_0 ),
        .CO({\acc_reg[19]_i_2_n_0 ,\NLW_acc_reg[19]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\acc_reg[24]_2 [16]}),
        .O(in21[19:16]),
        .S({\acc_reg[24]_2 [19:17],\acc[19]_i_3_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[23]_i_2 
       (.CI(\acc_reg[19]_i_2_n_0 ),
        .CO({\acc_reg[23]_i_2_n_0 ,\NLW_acc_reg[23]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in21[23:20]),
        .S(\acc_reg[24]_2 [23:20]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[24]_i_4 
       (.CI(\acc_reg[23]_i_2_n_0 ),
        .CO(\NLW_acc_reg[24]_i_4_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_acc_reg[24]_i_4_O_UNCONNECTED [3:1],in21[24]}),
        .S({1'b0,1'b0,1'b0,\acc_reg[24]_2 [24]}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[3]_i_2 
       (.CI(1'b0),
        .CO({\acc_reg[3]_i_2_n_0 ,\NLW_acc_reg[3]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(\acc_reg[24]_2 [3:0]),
        .O(in21[3:0]),
        .S({\acc[3]_i_3_n_0 ,\acc[3]_i_4_n_0 ,\acc[3]_i_5_n_0 ,\acc[3]_i_6_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[7]_i_2 
       (.CI(\acc_reg[3]_i_2_n_0 ),
        .CO({\acc_reg[7]_i_2_n_0 ,\NLW_acc_reg[7]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(\acc_reg[24]_2 [7:4]),
        .O(in21[7:4]),
        .S({\acc[7]_i_3_n_0 ,\acc[7]_i_4_n_0 ,\acc[7]_i_5_n_0 ,\acc[7]_i_6_n_0 }));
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
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \hh_4[2]_i_1 
       (.I0(uh[1]),
        .I1(uh[0]),
        .O(\hh_4[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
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
    .INIT(8'hD0)) 
    \hh_4[6]_i_1 
       (.I0(uh[2]),
        .I1(uh[1]),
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
        .CE(\z_4_reg[4]_0 ),
        .D(uh[0]),
        .Q(hh_4[0]),
        .R(1'b0));
  FDRE \hh_4_reg[2] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
        .D(\hh_4[2]_i_1_n_0 ),
        .Q(hh_4[2]),
        .R(1'b0));
  FDRE \hh_4_reg[3] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
        .D(\hh_4[3]_i_1_n_0 ),
        .Q(hh_4[3]),
        .R(1'b0));
  FDRE \hh_4_reg[4] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
        .D(\hh_4[4]_i_1_n_0 ),
        .Q(hh_4[4]),
        .R(1'b0));
  FDRE \hh_4_reg[5] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
        .D(\hh_4[5]_i_1_n_0 ),
        .Q(hh_4[5]),
        .R(1'b0));
  FDRE \hh_4_reg[6] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
        .D(\hh_4[6]_i_1_n_0 ),
        .Q(hh_4[6]),
        .R(1'b0));
  FDRE \hh_4_reg[7] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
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
        .CE(\z_4_reg[4]_0 ),
        .D(\hl_4_reg[3]_i_1_n_7 ),
        .Q(hl_4[0]),
        .R(1'b0));
  FDRE \hl_4_reg[1] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
        .D(\hl_4_reg[3]_i_1_n_6 ),
        .Q(hl_4[1]),
        .R(1'b0));
  FDRE \hl_4_reg[2] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
        .D(\hl_4_reg[3]_i_1_n_5 ),
        .Q(hl_4[2]),
        .R(1'b0));
  FDRE \hl_4_reg[3] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
        .D(\hl_4_reg[3]_i_1_n_4 ),
        .Q(hl_4[3]),
        .R(1'b0));
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \hl_4_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\hl_4_reg[3]_i_1_n_0 ,\NLW_hl_4_reg[3]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\hl_4[3]_i_2_n_0 ,\hl_4[3]_i_3_n_0 ,\hl_4[3]_i_4_n_0 ,1'b0}),
        .O({\hl_4_reg[3]_i_1_n_4 ,\hl_4_reg[3]_i_1_n_5 ,\hl_4_reg[3]_i_1_n_6 ,\hl_4_reg[3]_i_1_n_7 }),
        .S({\hl_4[3]_i_5_n_0 ,\hl_4[3]_i_6_n_0 ,\hl_4[3]_i_7_n_0 ,\hl_4[3]_i_8_n_0 }));
  FDRE \hl_4_reg[4] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
        .D(\hl_4_reg[7]_i_1_n_7 ),
        .Q(hl_4[4]),
        .R(1'b0));
  FDRE \hl_4_reg[5] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
        .D(\hl_4_reg[7]_i_1_n_6 ),
        .Q(hl_4[5]),
        .R(1'b0));
  FDRE \hl_4_reg[6] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
        .D(\hl_4_reg[7]_i_1_n_5 ),
        .Q(hl_4[6]),
        .R(1'b0));
  FDRE \hl_4_reg[7] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
        .D(\hl_4_reg[7]_i_1_n_4 ),
        .Q(hl_4[7]),
        .R(1'b0));
  CARRY4 \hl_4_reg[7]_i_1 
       (.CI(\hl_4_reg[3]_i_1_n_0 ),
        .CO({\hl_4_reg[7]_i_1_n_0 ,\NLW_hl_4_reg[7]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\hl_4[7]_i_2_n_0 ,\hl_4[7]_i_3_n_0 ,\hl_4[7]_i_4_n_0 ,\hl_4[7]_i_5_n_0 }),
        .O({\hl_4_reg[7]_i_1_n_4 ,\hl_4_reg[7]_i_1_n_5 ,\hl_4_reg[7]_i_1_n_6 ,\hl_4_reg[7]_i_1_n_7 }),
        .S({\hl_4[7]_i_6_n_0 ,\hl_4[7]_i_7_n_0 ,\hl_4[7]_i_8_n_0 ,\hl_4[7]_i_9_n_0 }));
  FDRE \hl_4_reg[8] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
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
        .CE(\z_7_reg[4]_0 ),
        .D(p_0_in[0]),
        .Q(l_7__0[0]),
        .R(1'b0));
  FDRE \l_7_reg[10] 
       (.C(clk),
        .CE(\z_7_reg[4]_0 ),
        .D(p_0_in[10]),
        .Q(l_7__0[10]),
        .R(1'b0));
  FDRE \l_7_reg[11] 
       (.C(clk),
        .CE(\z_7_reg[4]_0 ),
        .D(p_0_in[11]),
        .Q(l_7__0[11]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \l_7_reg[11]_i_1 
       (.CI(\l_7_reg[7]_i_1_n_0 ),
        .CO({\l_7_reg[11]_i_1_n_0 ,\NLW_l_7_reg[11]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(t1_6[19:16]),
        .O(p_0_in[11:8]),
        .S({\l_7[11]_i_2_n_0 ,\l_7[11]_i_3_n_0 ,\l_7[11]_i_4_n_0 ,\l_7[11]_i_5_n_0 }));
  FDRE \l_7_reg[12] 
       (.C(clk),
        .CE(\z_7_reg[4]_0 ),
        .D(p_0_in[12]),
        .Q(l_7__0[12]),
        .R(1'b0));
  FDRE \l_7_reg[13] 
       (.C(clk),
        .CE(\z_7_reg[4]_0 ),
        .D(p_0_in[13]),
        .Q(l_7__0[13]),
        .R(1'b0));
  FDRE \l_7_reg[14] 
       (.C(clk),
        .CE(\z_7_reg[4]_0 ),
        .D(p_0_in[14]),
        .Q(l_7__0[14]),
        .R(1'b0));
  FDRE \l_7_reg[15] 
       (.C(clk),
        .CE(\z_7_reg[4]_0 ),
        .D(p_0_in[15]),
        .Q(l_7__0[15]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \l_7_reg[15]_i_1 
       (.CI(\l_7_reg[11]_i_1_n_0 ),
        .CO({\l_7_reg[15]_i_1_n_0 ,\NLW_l_7_reg[15]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,t1_6[21:20]}),
        .O(p_0_in[15:12]),
        .S({t1_6[23:22],\l_7[15]_i_2_n_0 ,\l_7[15]_i_3_n_0 }));
  FDRE \l_7_reg[16] 
       (.C(clk),
        .CE(\z_7_reg[4]_0 ),
        .D(p_0_in[16]),
        .Q(l_7),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \l_7_reg[16]_i_1 
       (.CI(\l_7_reg[15]_i_1_n_0 ),
        .CO(\NLW_l_7_reg[16]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_l_7_reg[16]_i_1_O_UNCONNECTED [3:1],p_0_in[16]}),
        .S({1'b0,1'b0,1'b0,t1_6[24]}));
  FDRE \l_7_reg[1] 
       (.C(clk),
        .CE(\z_7_reg[4]_0 ),
        .D(p_0_in[1]),
        .Q(l_7__0[1]),
        .R(1'b0));
  FDRE \l_7_reg[2] 
       (.C(clk),
        .CE(\z_7_reg[4]_0 ),
        .D(p_0_in[2]),
        .Q(l_7__0[2]),
        .R(1'b0));
  FDRE \l_7_reg[3] 
       (.C(clk),
        .CE(\z_7_reg[4]_0 ),
        .D(p_0_in[3]),
        .Q(l_7__0[3]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \l_7_reg[3]_i_1 
       (.CI(\l_7_reg[3]_i_2_n_0 ),
        .CO({\l_7_reg[3]_i_1_n_0 ,\NLW_l_7_reg[3]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(t1_6[11:8]),
        .O(p_0_in[3:0]),
        .S({\l_7[3]_i_3_n_0 ,\l_7[3]_i_4_n_0 ,\l_7[3]_i_5_n_0 ,\l_7[3]_i_6_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \l_7_reg[3]_i_2 
       (.CI(1'b0),
        .CO({\l_7_reg[3]_i_2_n_0 ,\NLW_l_7_reg[3]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({t1_6[7:6],1'b0,t1_6[4]}),
        .O(\NLW_l_7_reg[3]_i_2_O_UNCONNECTED [3:0]),
        .S({\l_7[3]_i_7_n_0 ,\l_7[3]_i_8_n_0 ,t2_6[5],\l_7[3]_i_9_n_0 }));
  FDRE \l_7_reg[4] 
       (.C(clk),
        .CE(\z_7_reg[4]_0 ),
        .D(p_0_in[4]),
        .Q(l_7__0[4]),
        .R(1'b0));
  FDRE \l_7_reg[5] 
       (.C(clk),
        .CE(\z_7_reg[4]_0 ),
        .D(p_0_in[5]),
        .Q(l_7__0[5]),
        .R(1'b0));
  FDRE \l_7_reg[6] 
       (.C(clk),
        .CE(\z_7_reg[4]_0 ),
        .D(p_0_in[6]),
        .Q(l_7__0[6]),
        .R(1'b0));
  FDRE \l_7_reg[7] 
       (.C(clk),
        .CE(\z_7_reg[4]_0 ),
        .D(p_0_in[7]),
        .Q(l_7__0[7]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \l_7_reg[7]_i_1 
       (.CI(\l_7_reg[3]_i_1_n_0 ),
        .CO({\l_7_reg[7]_i_1_n_0 ,\NLW_l_7_reg[7]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(t1_6[15:12]),
        .O(p_0_in[7:4]),
        .S({\l_7[7]_i_2_n_0 ,\l_7[7]_i_3_n_0 ,\l_7[7]_i_4_n_0 ,\l_7[7]_i_5_n_0 }));
  FDRE \l_7_reg[8] 
       (.C(clk),
        .CE(\z_7_reg[4]_0 ),
        .D(p_0_in[8]),
        .Q(l_7__0[8]),
        .R(1'b0));
  FDRE \l_7_reg[9] 
       (.C(clk),
        .CE(\z_7_reg[4]_0 ),
        .D(p_0_in[9]),
        .Q(l_7__0[9]),
        .R(1'b0));
  FDRE last_1_reg_r
       (.C(clk),
        .CE(1'b1),
        .D(1'b1),
        .Q(last_1_reg_r_n_0),
        .R(last_o_reg_0));
  FDRE last_2_reg_r
       (.C(clk),
        .CE(1'b1),
        .D(last_1_reg_r_n_0),
        .Q(last_2_reg_r_n_0),
        .R(last_o_reg_0));
  FDRE last_3_reg_r
       (.C(clk),
        .CE(1'b1),
        .D(last_2_reg_r_n_0),
        .Q(last_3_reg_r_n_0),
        .R(last_o_reg_0));
  FDRE last_4_reg_r
       (.C(clk),
        .CE(1'b1),
        .D(last_3_reg_r_n_0),
        .Q(last_4_reg_r_n_0),
        .R(last_o_reg_0));
  FDRE last_5_reg_r
       (.C(clk),
        .CE(1'b1),
        .D(last_4_reg_r_n_0),
        .Q(last_5_reg_r_0),
        .R(last_o_reg_0));
  FDRE last_6_reg_r
       (.C(clk),
        .CE(1'b1),
        .D(last_5_reg_r_0),
        .Q(last_6_reg_r_n_0),
        .R(last_o_reg_0));
  FDRE last_7_reg_r
       (.C(clk),
        .CE(1'b1),
        .D(last_6_reg_r_n_0),
        .Q(last_7_reg_r_n_0),
        .R(last_o_reg_0));
  (* srl_name = "\\g_exp.u_exp/g_iexp.u_iexp/last_7_reg_srl7___g_exp.u_exp_g_iexp.u_iexp_last_7_reg_r " *) 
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
        .R(last_o_reg_0));
  FDRE last_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(last_8_reg_gate_n_0),
        .Q(iexp_last),
        .R(last_o_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \ll_4[2]_i_1 
       (.I0(\u_3_reg_n_0_[1] ),
        .I1(\u_3_reg_n_0_[0] ),
        .O(ll_40[2]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'h48)) 
    \ll_4[3]_i_1 
       (.I0(\u_3_reg_n_0_[2] ),
        .I1(\u_3_reg_n_0_[0] ),
        .I2(\u_3_reg_n_0_[1] ),
        .O(ll_40[3]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h468A)) 
    \ll_4[4]_i_1 
       (.I0(\u_3_reg_n_0_[2] ),
        .I1(\u_3_reg_n_0_[0] ),
        .I2(\u_3_reg_n_0_[1] ),
        .I3(\u_3_reg_n_0_[3] ),
        .O(ll_40[4]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'h1478E488)) 
    \ll_4[5]_i_1 
       (.I0(\u_3_reg_n_0_[3] ),
        .I1(\u_3_reg_n_0_[1] ),
        .I2(\u_3_reg_n_0_[0] ),
        .I3(\u_3_reg_n_0_[2] ),
        .I4(\u_3_reg_n_0_[4] ),
        .O(ll_40[5]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'hE0F82878)) 
    \ll_4[6]_i_1 
       (.I0(\u_3_reg_n_0_[1] ),
        .I1(\u_3_reg_n_0_[4] ),
        .I2(\u_3_reg_n_0_[3] ),
        .I3(\u_3_reg_n_0_[2] ),
        .I4(\u_3_reg_n_0_[0] ),
        .O(ll_40[6]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'hB480BC80)) 
    \ll_4[7]_i_1 
       (.I0(\u_3_reg_n_0_[1] ),
        .I1(\u_3_reg_n_0_[4] ),
        .I2(\u_3_reg_n_0_[3] ),
        .I3(\u_3_reg_n_0_[2] ),
        .I4(\u_3_reg_n_0_[0] ),
        .O(ll_40[7]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'hC700CF00)) 
    \ll_4[8]_i_1 
       (.I0(\u_3_reg_n_0_[0] ),
        .I1(\u_3_reg_n_0_[2] ),
        .I2(\u_3_reg_n_0_[3] ),
        .I3(\u_3_reg_n_0_[4] ),
        .I4(\u_3_reg_n_0_[1] ),
        .O(ll_40[8]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'hFF800000)) 
    \ll_4[9]_i_1 
       (.I0(\u_3_reg_n_0_[1] ),
        .I1(\u_3_reg_n_0_[2] ),
        .I2(\u_3_reg_n_0_[0] ),
        .I3(\u_3_reg_n_0_[3] ),
        .I4(\u_3_reg_n_0_[4] ),
        .O(ll_40[9]));
  FDRE \ll_4_reg[0] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
        .D(\u_3_reg_n_0_[0] ),
        .Q(ll_4[0]),
        .R(1'b0));
  FDRE \ll_4_reg[2] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
        .D(ll_40[2]),
        .Q(ll_4[2]),
        .R(1'b0));
  FDRE \ll_4_reg[3] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
        .D(ll_40[3]),
        .Q(ll_4[3]),
        .R(1'b0));
  FDRE \ll_4_reg[4] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
        .D(ll_40[4]),
        .Q(ll_4[4]),
        .R(1'b0));
  FDRE \ll_4_reg[5] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
        .D(ll_40[5]),
        .Q(ll_4[5]),
        .R(1'b0));
  FDRE \ll_4_reg[6] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
        .D(ll_40[6]),
        .Q(ll_4[6]),
        .R(1'b0));
  FDRE \ll_4_reg[7] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
        .D(ll_40[7]),
        .Q(ll_4[7]),
        .R(1'b0));
  FDRE \ll_4_reg[8] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
        .D(ll_40[8]),
        .Q(ll_4[8]),
        .R(1'b0));
  FDRE \ll_4_reg[9] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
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
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h8)) 
    ml_reg_gate
       (.I0(\ml_reg[3] ),
        .I1(last_3_reg_r_n_0),
        .O(\ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h8)) 
    mv_reg_gate
       (.I0(\mv_reg[3] ),
        .I1(last_3_reg_r_n_0),
        .O(\mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ));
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
  LUT4 #(
    .INIT(16'h2A00)) 
    p_lo_reg_i_37
       (.I0(vld_o),
        .I1(\acc_reg[24]_0 [0]),
        .I2(\acc_reg[24]_0 [1]),
        .I3(\acc_reg[24]_1 [0]),
        .O(vld_o_reg_0));
  FDRE \rem_1_reg[10] 
       (.C(clk),
        .CE(rem_10),
        .D(\rem_1_reg[10]_0 ),
        .Q(\rem_1_reg_n_0_[10] ),
        .R(1'b0));
  FDRE \rem_1_reg[3] 
       (.C(clk),
        .CE(rem_10),
        .D(\rem_1_reg[3]_0 ),
        .Q(\rem_1_reg_n_0_[3] ),
        .R(1'b0));
  FDRE \rem_1_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(\rem_1_reg[4]_1 ),
        .Q(\rem_1_reg[4]_0 ),
        .R(1'b0));
  FDRE \rem_1_reg[5] 
       (.C(clk),
        .CE(rem_10),
        .D(\rem_1_reg[5]_0 ),
        .Q(\rem_1_reg_n_0_[5] ),
        .R(1'b0));
  FDRE \rem_1_reg[6] 
       (.C(clk),
        .CE(rem_10),
        .D(\rem_1_reg[6]_0 ),
        .Q(\rem_1_reg_n_0_[6] ),
        .R(1'b0));
  FDRE \rem_1_reg[7] 
       (.C(clk),
        .CE(rem_10),
        .D(\rem_1_reg[7]_0 ),
        .Q(\rem_1_reg_n_0_[7] ),
        .R(1'b0));
  FDRE \rem_1_reg[8] 
       (.C(clk),
        .CE(rem_10),
        .D(\rem_1_reg[8]_0 ),
        .Q(\rem_1_reg_n_0_[8] ),
        .R(1'b0));
  FDRE \rem_1_reg[9] 
       (.C(clk),
        .CE(rem_10),
        .D(\rem_1_reg[9]_0 ),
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
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h01FE)) 
    \rem_2[3]_i_1 
       (.I0(\rem_2[7]_i_2_n_0 ),
        .I1(\rem_2[6]_i_2_n_0 ),
        .I2(\rem_2[6]_i_4_n_0 ),
        .I3(\rem_1_reg_n_0_[3] ),
        .O(\rem_2[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hF0F10F0E)) 
    \rem_2[4]_i_1 
       (.I0(\rem_2[7]_i_2_n_0 ),
        .I1(\rem_2[6]_i_2_n_0 ),
        .I2(\rem_1_reg_n_0_[3] ),
        .I3(\rem_2[6]_i_4_n_0 ),
        .I4(\rem_1_reg[4]_0 ),
        .O(\rem_2[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h444B555BBBB4AAA4)) 
    \rem_2[5]_i_1 
       (.I0(\rem_2[7]_i_2_n_0 ),
        .I1(\rem_2[6]_i_2_n_0 ),
        .I2(\rem_1_reg[4]_0 ),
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
        .I1(\rem_1_reg[4]_0 ),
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
        .I2(\rem_1_reg[4]_0 ),
        .I3(\rem_1_reg_n_0_[3] ),
        .I4(\rem_1_reg_n_0_[7] ),
        .O(\rem_2[7]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hA8)) 
    \rem_2[7]_i_5 
       (.I0(\rem_1_reg_n_0_[5] ),
        .I1(\rem_1_reg[4]_0 ),
        .I2(\rem_1_reg_n_0_[3] ),
        .O(\rem_2[7]_i_5_n_0 ));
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
        .I2(\rem_1_reg[4]_0 ),
        .I3(\rem_1_reg_n_0_[3] ),
        .I4(\rem_1_reg_n_0_[7] ),
        .O(\rem_2[8]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hAAA80000)) 
    \rem_2[8]_i_4 
       (.I0(\rem_1_reg_n_0_[7] ),
        .I1(\rem_1_reg[4]_0 ),
        .I2(\rem_1_reg_n_0_[3] ),
        .I3(\rem_1_reg_n_0_[5] ),
        .I4(\rem_1_reg_n_0_[6] ),
        .O(\rem_2[8]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFA800)) 
    \rem_2[8]_i_5 
       (.I0(\rem_1_reg_n_0_[5] ),
        .I1(\rem_1_reg[4]_0 ),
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
        .CE(\rem_2_reg[8]_0 ),
        .D(\rem_2[2]_i_1_n_0 ),
        .Q(rem_2[2]),
        .R(1'b0));
  FDRE \rem_2_reg[3] 
       (.C(clk),
        .CE(\rem_2_reg[8]_0 ),
        .D(\rem_2[3]_i_1_n_0 ),
        .Q(rem_2[3]),
        .R(1'b0));
  FDRE \rem_2_reg[4] 
       (.C(clk),
        .CE(\rem_2_reg[8]_0 ),
        .D(\rem_2[4]_i_1_n_0 ),
        .Q(rem_2[4]),
        .R(1'b0));
  FDRE \rem_2_reg[5] 
       (.C(clk),
        .CE(\rem_2_reg[8]_0 ),
        .D(\rem_2[5]_i_1_n_0 ),
        .Q(rem_2[5]),
        .R(1'b0));
  FDRE \rem_2_reg[6] 
       (.C(clk),
        .CE(\rem_2_reg[8]_0 ),
        .D(\rem_2[6]_i_1_n_0 ),
        .Q(rem_2[6]),
        .R(1'b0));
  FDRE \rem_2_reg[7] 
       (.C(clk),
        .CE(\rem_2_reg[8]_0 ),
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
        .CE(\rem_2_reg[8]_0 ),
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
        .CE(\z_5_reg[4]_0 ),
        .D(ll_4[0]),
        .Q(sq_5[0]),
        .R(1'b0));
  FDRE \sq_5_reg[10] 
       (.C(clk),
        .CE(\z_5_reg[4]_0 ),
        .D(\sq_5_reg[12]_i_1_n_6 ),
        .Q(sq_5[10]),
        .R(1'b0));
  FDRE \sq_5_reg[11] 
       (.C(clk),
        .CE(\z_5_reg[4]_0 ),
        .D(\sq_5_reg[12]_i_1_n_5 ),
        .Q(sq_5[11]),
        .R(1'b0));
  FDRE \sq_5_reg[12] 
       (.C(clk),
        .CE(\z_5_reg[4]_0 ),
        .D(\sq_5_reg[12]_i_1_n_4 ),
        .Q(sq_5[12]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sq_5_reg[12]_i_1 
       (.CI(\sq_5_reg[8]_i_1_n_0 ),
        .CO({\sq_5_reg[12]_i_1_n_0 ,\NLW_sq_5_reg[12]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({hh_4[2],1'b0,hh_4[0],ll_4[9]}),
        .O({\sq_5_reg[12]_i_1_n_4 ,\sq_5_reg[12]_i_1_n_5 ,\sq_5_reg[12]_i_1_n_6 ,\sq_5_reg[12]_i_1_n_7 }),
        .S({\sq_5[12]_i_2_n_0 ,hl_4[5],\sq_5[12]_i_3_n_0 ,\sq_5[12]_i_4_n_0 }));
  FDRE \sq_5_reg[13] 
       (.C(clk),
        .CE(\z_5_reg[4]_0 ),
        .D(\sq_5_reg[16]_i_1_n_7 ),
        .Q(sq_5[13]),
        .R(1'b0));
  FDRE \sq_5_reg[14] 
       (.C(clk),
        .CE(\z_5_reg[4]_0 ),
        .D(\sq_5_reg[16]_i_1_n_6 ),
        .Q(sq_5[14]),
        .R(1'b0));
  FDRE \sq_5_reg[15] 
       (.C(clk),
        .CE(\z_5_reg[4]_0 ),
        .D(\sq_5_reg[16]_i_1_n_5 ),
        .Q(sq_5[15]),
        .R(1'b0));
  FDRE \sq_5_reg[16] 
       (.C(clk),
        .CE(\z_5_reg[4]_0 ),
        .D(\sq_5_reg[16]_i_1_n_4 ),
        .Q(sq_5[16]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sq_5_reg[16]_i_1 
       (.CI(\sq_5_reg[12]_i_1_n_0 ),
        .CO({\sq_5_reg[16]_i_1_n_0 ,\NLW_sq_5_reg[16]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,hh_4[4:3]}),
        .O({\sq_5_reg[16]_i_1_n_4 ,\sq_5_reg[16]_i_1_n_5 ,\sq_5_reg[16]_i_1_n_6 ,\sq_5_reg[16]_i_1_n_7 }),
        .S({hh_4[6:5],\sq_5[16]_i_2_n_0 ,\sq_5[16]_i_3_n_0 }));
  FDRE \sq_5_reg[17] 
       (.C(clk),
        .CE(\z_5_reg[4]_0 ),
        .D(\sq_5_reg[17]_i_1_n_7 ),
        .Q(sq_5[17]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sq_5_reg[17]_i_1 
       (.CI(\sq_5_reg[16]_i_1_n_0 ),
        .CO(\NLW_sq_5_reg[17]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_sq_5_reg[17]_i_1_O_UNCONNECTED [3:1],\sq_5_reg[17]_i_1_n_7 }),
        .S({1'b0,1'b0,1'b0,hh_4[7]}));
  FDRE \sq_5_reg[2] 
       (.C(clk),
        .CE(\z_5_reg[4]_0 ),
        .D(ll_4[2]),
        .Q(sq_5[2]),
        .R(1'b0));
  FDRE \sq_5_reg[3] 
       (.C(clk),
        .CE(\z_5_reg[4]_0 ),
        .D(ll_4[3]),
        .Q(sq_5[3]),
        .R(1'b0));
  FDRE \sq_5_reg[4] 
       (.C(clk),
        .CE(\z_5_reg[4]_0 ),
        .D(ll_4[4]),
        .Q(sq_5[4]),
        .R(1'b0));
  FDRE \sq_5_reg[5] 
       (.C(clk),
        .CE(\z_5_reg[4]_0 ),
        .D(\sq_5_reg[8]_i_1_n_7 ),
        .Q(sq_5[5]),
        .R(1'b0));
  FDRE \sq_5_reg[6] 
       (.C(clk),
        .CE(\z_5_reg[4]_0 ),
        .D(\sq_5_reg[8]_i_1_n_6 ),
        .Q(sq_5[6]),
        .R(1'b0));
  FDRE \sq_5_reg[7] 
       (.C(clk),
        .CE(\z_5_reg[4]_0 ),
        .D(\sq_5_reg[8]_i_1_n_5 ),
        .Q(sq_5[7]),
        .R(1'b0));
  FDRE \sq_5_reg[8] 
       (.C(clk),
        .CE(\z_5_reg[4]_0 ),
        .D(\sq_5_reg[8]_i_1_n_4 ),
        .Q(sq_5[8]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \sq_5_reg[8]_i_1 
       (.CI(1'b0),
        .CO({\sq_5_reg[8]_i_1_n_0 ,\NLW_sq_5_reg[8]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({ll_4[8:6],1'b0}),
        .O({\sq_5_reg[8]_i_1_n_4 ,\sq_5_reg[8]_i_1_n_5 ,\sq_5_reg[8]_i_1_n_6 ,\sq_5_reg[8]_i_1_n_7 }),
        .S({\sq_5[8]_i_2_n_0 ,\sq_5[8]_i_3_n_0 ,\sq_5[8]_i_4_n_0 ,ll_4[5]}));
  FDRE \sq_5_reg[9] 
       (.C(clk),
        .CE(\z_5_reg[4]_0 ),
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
        .CE(\z_6_reg[4]_0 ),
        .D(\t1_6_reg[12]_i_1_n_6 ),
        .Q(t1_6[10]),
        .R(1'b0));
  FDRE \t1_6_reg[11] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t1_6_reg[12]_i_1_n_5 ),
        .Q(t1_6[11]),
        .R(1'b0));
  FDRE \t1_6_reg[12] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t1_6_reg[12]_i_1_n_4 ),
        .Q(t1_6[12]),
        .R(1'b0));
  CARRY4 \t1_6_reg[12]_i_1 
       (.CI(\t1_6_reg[8]_i_1_n_0 ),
        .CO({\t1_6_reg[12]_i_1_n_0 ,\NLW_t1_6_reg[12]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\t1_6[12]_i_2_n_0 ,\t1_6[12]_i_3_n_0 ,\t1_6[12]_i_4_n_0 ,\t1_6[12]_i_5_n_0 }),
        .O({\t1_6_reg[12]_i_1_n_4 ,\t1_6_reg[12]_i_1_n_5 ,\t1_6_reg[12]_i_1_n_6 ,\t1_6_reg[12]_i_1_n_7 }),
        .S({\t1_6[12]_i_6_n_0 ,\t1_6[12]_i_7_n_0 ,\t1_6[12]_i_8_n_0 ,\t1_6[12]_i_9_n_0 }));
  FDRE \t1_6_reg[13] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t1_6_reg[16]_i_1_n_7 ),
        .Q(t1_6[13]),
        .R(1'b0));
  FDRE \t1_6_reg[14] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t1_6_reg[16]_i_1_n_6 ),
        .Q(t1_6[14]),
        .R(1'b0));
  FDRE \t1_6_reg[15] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t1_6_reg[16]_i_1_n_5 ),
        .Q(t1_6[15]),
        .R(1'b0));
  FDRE \t1_6_reg[16] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t1_6_reg[16]_i_1_n_4 ),
        .Q(t1_6[16]),
        .R(1'b0));
  CARRY4 \t1_6_reg[16]_i_1 
       (.CI(\t1_6_reg[12]_i_1_n_0 ),
        .CO({\t1_6_reg[16]_i_1_n_0 ,\NLW_t1_6_reg[16]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\t1_6[16]_i_2_n_0 ,\t1_6[16]_i_3_n_0 ,\t1_6[16]_i_4_n_0 ,\t1_6[16]_i_5_n_0 }),
        .O({\t1_6_reg[16]_i_1_n_4 ,\t1_6_reg[16]_i_1_n_5 ,\t1_6_reg[16]_i_1_n_6 ,\t1_6_reg[16]_i_1_n_7 }),
        .S({\t1_6[16]_i_6_n_0 ,\t1_6[16]_i_7_n_0 ,\t1_6[16]_i_8_n_0 ,\t1_6[16]_i_9_n_0 }));
  FDRE \t1_6_reg[17] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t1_6_reg[20]_i_1_n_7 ),
        .Q(t1_6[17]),
        .R(1'b0));
  FDRE \t1_6_reg[18] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t1_6_reg[20]_i_1_n_6 ),
        .Q(t1_6[18]),
        .R(1'b0));
  FDRE \t1_6_reg[19] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t1_6_reg[20]_i_1_n_5 ),
        .Q(t1_6[19]),
        .R(1'b0));
  FDRE \t1_6_reg[20] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t1_6_reg[20]_i_1_n_4 ),
        .Q(t1_6[20]),
        .R(1'b0));
  CARRY4 \t1_6_reg[20]_i_1 
       (.CI(\t1_6_reg[16]_i_1_n_0 ),
        .CO({\t1_6_reg[20]_i_1_n_0 ,\NLW_t1_6_reg[20]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\t1_6[20]_i_2_n_0 ,\t1_6[20]_i_3_n_0 ,\t1_6[20]_i_4_n_0 ,\t1_6[20]_i_5_n_0 }),
        .O({\t1_6_reg[20]_i_1_n_4 ,\t1_6_reg[20]_i_1_n_5 ,\t1_6_reg[20]_i_1_n_6 ,\t1_6_reg[20]_i_1_n_7 }),
        .S({\t1_6[20]_i_6_n_0 ,\t1_6[20]_i_7_n_0 ,\t1_6[20]_i_8_n_0 ,\t1_6[20]_i_9_n_0 }));
  FDRE \t1_6_reg[21] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t1_6_reg[24]_i_1_n_7 ),
        .Q(t1_6[21]),
        .R(1'b0));
  FDRE \t1_6_reg[22] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t1_6_reg[24]_i_1_n_6 ),
        .Q(t1_6[22]),
        .R(1'b0));
  FDRE \t1_6_reg[23] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t1_6_reg[24]_i_1_n_5 ),
        .Q(t1_6[23]),
        .R(1'b0));
  FDRE \t1_6_reg[24] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t1_6_reg[24]_i_1_n_0 ),
        .Q(t1_6[24]),
        .R(1'b0));
  CARRY4 \t1_6_reg[24]_i_1 
       (.CI(\t1_6_reg[20]_i_1_n_0 ),
        .CO({\t1_6_reg[24]_i_1_n_0 ,\NLW_t1_6_reg[24]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,sq_5[16],\t1_6[24]_i_2_n_0 ,\t1_6[24]_i_3_n_0 }),
        .O({\NLW_t1_6_reg[24]_i_1_O_UNCONNECTED [3],\t1_6_reg[24]_i_1_n_5 ,\t1_6_reg[24]_i_1_n_6 ,\t1_6_reg[24]_i_1_n_7 }),
        .S({1'b1,\t1_6[24]_i_4_n_0 ,\t1_6[24]_i_5_n_0 ,\t1_6[24]_i_6_n_0 }));
  FDRE \t1_6_reg[4] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(sq_5[0]),
        .Q(t1_6[4]),
        .R(1'b0));
  FDRE \t1_6_reg[6] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t1_6_reg[8]_i_1_n_6 ),
        .Q(t1_6[6]),
        .R(1'b0));
  FDRE \t1_6_reg[7] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t1_6_reg[8]_i_1_n_5 ),
        .Q(t1_6[7]),
        .R(1'b0));
  FDRE \t1_6_reg[8] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t1_6_reg[8]_i_1_n_4 ),
        .Q(t1_6[8]),
        .R(1'b0));
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \t1_6_reg[8]_i_1 
       (.CI(1'b0),
        .CO({\t1_6_reg[8]_i_1_n_0 ,\NLW_t1_6_reg[8]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({sq_5[3],\t1_6[8]_i_2_n_0 ,sq_5[0],1'b0}),
        .O({\t1_6_reg[8]_i_1_n_4 ,\t1_6_reg[8]_i_1_n_5 ,\t1_6_reg[8]_i_1_n_6 ,\NLW_t1_6_reg[8]_i_1_O_UNCONNECTED [0]}),
        .S({\t1_6[8]_i_3_n_0 ,\t1_6[8]_i_4_n_0 ,\t1_6[8]_i_5_n_0 ,1'b0}));
  FDRE \t1_6_reg[9] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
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
        .CE(\z_6_reg[4]_0 ),
        .D(\t2_6_reg[10]_i_1_n_4 ),
        .Q(t2_6[10]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \t2_6_reg[10]_i_1 
       (.CI(\t2_6_reg[6]_i_1_n_0 ),
        .CO({\t2_6_reg[10]_i_1_n_0 ,\NLW_t2_6_reg[10]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(sq_5[6:3]),
        .O({\t2_6_reg[10]_i_1_n_4 ,\t2_6_reg[10]_i_1_n_5 ,\t2_6_reg[10]_i_1_n_6 ,\t2_6_reg[10]_i_1_n_7 }),
        .S({\t2_6[10]_i_2_n_0 ,\t2_6[10]_i_3_n_0 ,\t2_6[10]_i_4_n_0 ,\t2_6[10]_i_5_n_0 }));
  FDRE \t2_6_reg[11] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t2_6_reg[14]_i_1_n_7 ),
        .Q(t2_6[11]),
        .R(1'b0));
  FDRE \t2_6_reg[12] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t2_6_reg[14]_i_1_n_6 ),
        .Q(t2_6[12]),
        .R(1'b0));
  FDRE \t2_6_reg[13] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t2_6_reg[14]_i_1_n_5 ),
        .Q(t2_6[13]),
        .R(1'b0));
  FDRE \t2_6_reg[14] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t2_6_reg[14]_i_1_n_4 ),
        .Q(t2_6[14]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \t2_6_reg[14]_i_1 
       (.CI(\t2_6_reg[10]_i_1_n_0 ),
        .CO({\t2_6_reg[14]_i_1_n_0 ,\NLW_t2_6_reg[14]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(sq_5[10:7]),
        .O({\t2_6_reg[14]_i_1_n_4 ,\t2_6_reg[14]_i_1_n_5 ,\t2_6_reg[14]_i_1_n_6 ,\t2_6_reg[14]_i_1_n_7 }),
        .S({\t2_6[14]_i_2_n_0 ,\t2_6[14]_i_3_n_0 ,\t2_6[14]_i_4_n_0 ,\t2_6[14]_i_5_n_0 }));
  FDRE \t2_6_reg[15] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t2_6_reg[18]_i_1_n_7 ),
        .Q(t2_6[15]),
        .R(1'b0));
  FDRE \t2_6_reg[16] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t2_6_reg[18]_i_1_n_6 ),
        .Q(t2_6[16]),
        .R(1'b0));
  FDRE \t2_6_reg[17] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t2_6_reg[18]_i_1_n_5 ),
        .Q(t2_6[17]),
        .R(1'b0));
  FDRE \t2_6_reg[18] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t2_6_reg[18]_i_1_n_4 ),
        .Q(t2_6[18]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \t2_6_reg[18]_i_1 
       (.CI(\t2_6_reg[14]_i_1_n_0 ),
        .CO({\t2_6_reg[18]_i_1_n_0 ,\NLW_t2_6_reg[18]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(sq_5[14:11]),
        .O({\t2_6_reg[18]_i_1_n_4 ,\t2_6_reg[18]_i_1_n_5 ,\t2_6_reg[18]_i_1_n_6 ,\t2_6_reg[18]_i_1_n_7 }),
        .S({\t2_6[18]_i_2_n_0 ,\t2_6[18]_i_3_n_0 ,\t2_6[18]_i_4_n_0 ,\t2_6[18]_i_5_n_0 }));
  FDRE \t2_6_reg[19] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t2_6_reg[21]_i_1_n_7 ),
        .Q(t2_6[19]),
        .R(1'b0));
  FDRE \t2_6_reg[20] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t2_6_reg[21]_i_1_n_6 ),
        .Q(t2_6[20]),
        .R(1'b0));
  FDRE \t2_6_reg[21] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t2_6_reg[21]_i_1_n_5 ),
        .Q(t2_6[21]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \t2_6_reg[21]_i_1 
       (.CI(\t2_6_reg[18]_i_1_n_0 ),
        .CO(\NLW_t2_6_reg[21]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,sq_5[16:15]}),
        .O({\NLW_t2_6_reg[21]_i_1_O_UNCONNECTED [3],\t2_6_reg[21]_i_1_n_5 ,\t2_6_reg[21]_i_1_n_6 ,\t2_6_reg[21]_i_1_n_7 }),
        .S({1'b0,\t2_6[21]_i_2_n_0 ,\t2_6[21]_i_3_n_0 ,\t2_6[21]_i_4_n_0 }));
  FDRE \t2_6_reg[4] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t2_6_reg[6]_i_1_n_6 ),
        .Q(t2_6[4]),
        .R(1'b0));
  FDRE \t2_6_reg[5] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t2_6_reg[6]_i_1_n_5 ),
        .Q(t2_6[5]),
        .R(1'b0));
  FDRE \t2_6_reg[6] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t2_6_reg[6]_i_1_n_4 ),
        .Q(t2_6[6]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \t2_6_reg[6]_i_1 
       (.CI(1'b0),
        .CO({\t2_6_reg[6]_i_1_n_0 ,\NLW_t2_6_reg[6]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({sq_5[2],1'b0,sq_5[0],1'b1}),
        .O({\t2_6_reg[6]_i_1_n_4 ,\t2_6_reg[6]_i_1_n_5 ,\t2_6_reg[6]_i_1_n_6 ,\NLW_t2_6_reg[6]_i_1_O_UNCONNECTED [0]}),
        .S({\t2_6[6]_i_2_n_0 ,\t2_6[6]_i_3_n_0 ,\t2_6[6]_i_4_n_0 ,sq_5[0]}));
  FDRE \t2_6_reg[7] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t2_6_reg[10]_i_1_n_7 ),
        .Q(t2_6[7]),
        .R(1'b0));
  FDRE \t2_6_reg[8] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t2_6_reg[10]_i_1_n_6 ),
        .Q(t2_6[8]),
        .R(1'b0));
  FDRE \t2_6_reg[9] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(\t2_6_reg[10]_i_1_n_5 ),
        .Q(t2_6[9]),
        .R(1'b0));
  LUT3 #(
    .INIT(8'hF8)) 
    \u_3[0]_i_1 
       (.I0(\u_3[0]_i_2_n_0 ),
        .I1(rem_2[7]),
        .I2(rem_2[8]),
        .O(ge3));
  LUT6 #(
    .INIT(64'hFFFFFFFFAAA80000)) 
    \u_3[0]_i_2 
       (.I0(rem_2[4]),
        .I1(rem_2[3]),
        .I2(rem_2[1]),
        .I3(rem_2[2]),
        .I4(rem_2[5]),
        .I5(rem_2[6]),
        .O(\u_3[0]_i_2_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \u_3[1]_i_1 
       (.I0(rem_2[1]),
        .O(\u_3[1]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h07)) 
    \u_3[5]_i_2 
       (.I0(\u_3[0]_i_2_n_0 ),
        .I1(rem_2[7]),
        .I2(rem_2[8]),
        .O(\u_3[5]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hF8FF)) 
    \u_3[5]_i_3 
       (.I0(\u_3[0]_i_2_n_0 ),
        .I1(rem_2[7]),
        .I2(rem_2[8]),
        .I3(rem_2[2]),
        .O(\u_3[5]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h07F8)) 
    \u_3[5]_i_4 
       (.I0(\u_3[0]_i_2_n_0 ),
        .I1(rem_2[7]),
        .I2(rem_2[8]),
        .I3(rem_2[2]),
        .O(\u_3[5]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \u_3[5]_i_5 
       (.I0(rem_2[5]),
        .O(\u_3[5]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h07F8)) 
    \u_3[5]_i_6 
       (.I0(\u_3[0]_i_2_n_0 ),
        .I1(rem_2[7]),
        .I2(rem_2[8]),
        .I3(rem_2[4]),
        .O(\u_3[5]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hF8FF0700)) 
    \u_3[5]_i_7 
       (.I0(\u_3[0]_i_2_n_0 ),
        .I1(rem_2[7]),
        .I2(rem_2[8]),
        .I3(rem_2[2]),
        .I4(rem_2[3]),
        .O(\u_3[5]_i_7_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \u_3[5]_i_8 
       (.I0(rem_2[2]),
        .O(\u_3[5]_i_8_n_0 ));
  LUT3 #(
    .INIT(8'h07)) 
    \u_3[8]_i_2 
       (.I0(\u_3[0]_i_2_n_0 ),
        .I1(rem_2[7]),
        .I2(rem_2[8]),
        .O(d3));
  LUT3 #(
    .INIT(8'h08)) 
    \u_3[8]_i_3 
       (.I0(\u_3[0]_i_2_n_0 ),
        .I1(rem_2[7]),
        .I2(rem_2[8]),
        .O(\u_3[8]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \u_3[8]_i_4 
       (.I0(rem_2[7]),
        .O(\u_3[8]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h07F8)) 
    \u_3[8]_i_5 
       (.I0(\u_3[0]_i_2_n_0 ),
        .I1(rem_2[7]),
        .I2(rem_2[8]),
        .I3(rem_2[6]),
        .O(\u_3[8]_i_5_n_0 ));
  FDRE \u_3_reg[0] 
       (.C(clk),
        .CE(E),
        .D(ge3),
        .Q(\u_3_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \u_3_reg[1] 
       (.C(clk),
        .CE(E),
        .D(\u_3[1]_i_1_n_0 ),
        .Q(\u_3_reg_n_0_[1] ),
        .R(1'b0));
  FDRE \u_3_reg[2] 
       (.C(clk),
        .CE(E),
        .D(\u_3_reg[5]_i_1_n_7 ),
        .Q(\u_3_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \u_3_reg[3] 
       (.C(clk),
        .CE(E),
        .D(\u_3_reg[5]_i_1_n_6 ),
        .Q(\u_3_reg_n_0_[3] ),
        .R(1'b0));
  FDRE \u_3_reg[4] 
       (.C(clk),
        .CE(E),
        .D(\u_3_reg[5]_i_1_n_5 ),
        .Q(\u_3_reg_n_0_[4] ),
        .R(1'b0));
  FDRE \u_3_reg[5] 
       (.C(clk),
        .CE(E),
        .D(\u_3_reg[5]_i_1_n_4 ),
        .Q(uh[0]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \u_3_reg[5]_i_1 
       (.CI(1'b0),
        .CO({\u_3_reg[5]_i_1_n_0 ,\NLW_u_3_reg[5]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b1),
        .DI({1'b0,\u_3[5]_i_2_n_0 ,\u_3[5]_i_3_n_0 ,\u_3[5]_i_4_n_0 }),
        .O({\u_3_reg[5]_i_1_n_4 ,\u_3_reg[5]_i_1_n_5 ,\u_3_reg[5]_i_1_n_6 ,\u_3_reg[5]_i_1_n_7 }),
        .S({\u_3[5]_i_5_n_0 ,\u_3[5]_i_6_n_0 ,\u_3[5]_i_7_n_0 ,\u_3[5]_i_8_n_0 }));
  FDRE \u_3_reg[6] 
       (.C(clk),
        .CE(E),
        .D(\u_3_reg[8]_i_1_n_7 ),
        .Q(uh[1]),
        .R(1'b0));
  FDRE \u_3_reg[7] 
       (.C(clk),
        .CE(E),
        .D(\u_3_reg[8]_i_1_n_6 ),
        .Q(uh[2]),
        .R(1'b0));
  FDRE \u_3_reg[8] 
       (.C(clk),
        .CE(E),
        .D(\u_3_reg[8]_i_1_n_5 ),
        .Q(uh[3]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \u_3_reg[8]_i_1 
       (.CI(\u_3_reg[5]_i_1_n_0 ),
        .CO(\NLW_u_3_reg[8]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,d3}),
        .O({\NLW_u_3_reg[8]_i_1_O_UNCONNECTED [3],\u_3_reg[8]_i_1_n_5 ,\u_3_reg[8]_i_1_n_6 ,\u_3_reg[8]_i_1_n_7 }),
        .S({1'b0,\u_3[8]_i_3_n_0 ,\u_3[8]_i_4_n_0 ,\u_3[8]_i_5_n_0 }));
  FDRE vld_1_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_i00_out),
        .Q(vld_1),
        .R(last_o_reg_0));
  FDRE vld_2_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_1),
        .Q(vld_2),
        .R(last_o_reg_0));
  (* \PinAttr:D:HOLD_DETOUR  = "190" *) 
  FDRE vld_3_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_2),
        .Q(vld_3),
        .R(last_o_reg_0));
  FDRE vld_4_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_3),
        .Q(vld_4),
        .R(last_o_reg_0));
  FDRE vld_5_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_4),
        .Q(vld_5),
        .R(last_o_reg_0));
  FDRE vld_6_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_5),
        .Q(vld_6),
        .R(last_o_reg_0));
  FDRE vld_7_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_6),
        .Q(vld_7),
        .R(last_o_reg_0));
  FDRE vld_8_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_7),
        .Q(vld_8),
        .R(last_o_reg_0));
  FDRE vld_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_8),
        .Q(vld_o),
        .R(last_o_reg_0));
  FDRE \z_1_reg[1] 
       (.C(clk),
        .CE(rem_10),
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
        .CE(\rem_2_reg[8]_0 ),
        .D(\rem_1_reg_n_0_[3] ),
        .Q(z_2[2]),
        .R(1'b0));
  FDRE \z_2_reg[3] 
       (.C(clk),
        .CE(\rem_2_reg[8]_0 ),
        .D(z_1),
        .Q(z_2[3]),
        .R(1'b0));
  FDRE \z_3_reg[1] 
       (.C(clk),
        .CE(E),
        .D(z_2[0]),
        .Q(z_3[1]),
        .R(1'b0));
  FDRE \z_3_reg[2] 
       (.C(clk),
        .CE(E),
        .D(z_2[1]),
        .Q(z_3[2]),
        .R(1'b0));
  FDRE \z_3_reg[3] 
       (.C(clk),
        .CE(E),
        .D(z_2[2]),
        .Q(z_3[3]),
        .R(1'b0));
  FDRE \z_3_reg[4] 
       (.C(clk),
        .CE(E),
        .D(z_2[3]),
        .Q(z_3[4]),
        .R(1'b0));
  FDRE \z_4_reg[1] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
        .D(z_3[1]),
        .Q(z_4[1]),
        .R(1'b0));
  FDRE \z_4_reg[2] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
        .D(z_3[2]),
        .Q(z_4[2]),
        .R(1'b0));
  FDRE \z_4_reg[3] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
        .D(z_3[3]),
        .Q(z_4[3]),
        .R(1'b0));
  FDRE \z_4_reg[4] 
       (.C(clk),
        .CE(\z_4_reg[4]_0 ),
        .D(z_3[4]),
        .Q(z_4[4]),
        .R(1'b0));
  FDRE \z_5_reg[1] 
       (.C(clk),
        .CE(\z_5_reg[4]_0 ),
        .D(z_4[1]),
        .Q(z_5[1]),
        .R(1'b0));
  FDRE \z_5_reg[2] 
       (.C(clk),
        .CE(\z_5_reg[4]_0 ),
        .D(z_4[2]),
        .Q(z_5[2]),
        .R(1'b0));
  FDRE \z_5_reg[3] 
       (.C(clk),
        .CE(\z_5_reg[4]_0 ),
        .D(z_4[3]),
        .Q(z_5[3]),
        .R(1'b0));
  FDRE \z_5_reg[4] 
       (.C(clk),
        .CE(\z_5_reg[4]_0 ),
        .D(z_4[4]),
        .Q(z_5[4]),
        .R(1'b0));
  FDRE \z_6_reg[1] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(z_5[1]),
        .Q(z_6[1]),
        .R(1'b0));
  FDRE \z_6_reg[2] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(z_5[2]),
        .Q(z_6[2]),
        .R(1'b0));
  FDRE \z_6_reg[3] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(z_5[3]),
        .Q(z_6[3]),
        .R(1'b0));
  FDRE \z_6_reg[4] 
       (.C(clk),
        .CE(\z_6_reg[4]_0 ),
        .D(z_5[4]),
        .Q(z_6[4]),
        .R(1'b0));
  FDRE \z_7_reg[0] 
       (.C(clk),
        .CE(\z_7_reg[4]_0 ),
        .D(t1_6[4]),
        .Q(z_7[0]),
        .R(1'b0));
  FDRE \z_7_reg[1] 
       (.C(clk),
        .CE(\z_7_reg[4]_0 ),
        .D(z_6[1]),
        .Q(z_7[1]),
        .R(1'b0));
  FDRE \z_7_reg[2] 
       (.C(clk),
        .CE(\z_7_reg[4]_0 ),
        .D(z_6[2]),
        .Q(z_7[2]),
        .R(1'b0));
  FDRE \z_7_reg[3] 
       (.C(clk),
        .CE(\z_7_reg[4]_0 ),
        .D(z_6[3]),
        .Q(z_7[3]),
        .R(1'b0));
  FDRE \z_7_reg[4] 
       (.C(clk),
        .CE(\z_7_reg[4]_0 ),
        .D(z_6[4]),
        .Q(z_7[4]),
        .R(1'b0));
  FDRE zero_1_reg
       (.C(clk),
        .CE(1'b1),
        .D(zero_1_reg_0),
        .Q(zero_1),
        .R(1'b0));
  FDRE zero_2_reg
       (.C(clk),
        .CE(1'b1),
        .D(zero_2_reg_0),
        .Q(zero_2),
        .R(1'b0));
  FDRE zero_3_reg
       (.C(clk),
        .CE(1'b1),
        .D(zero_3_reg_0),
        .Q(zero_3),
        .R(1'b0));
  FDRE zero_4_reg
       (.C(clk),
        .CE(1'b1),
        .D(zero_4_reg_0),
        .Q(zero_4),
        .R(1'b0));
  FDRE zero_5_reg
       (.C(clk),
        .CE(1'b1),
        .D(zero_5_reg_0),
        .Q(zero_5),
        .R(1'b0));
  FDRE zero_6_reg
       (.C(clk),
        .CE(1'b1),
        .D(zero_6_reg_0),
        .Q(zero_6),
        .R(1'b0));
  FDRE zero_7_reg
       (.C(clk),
        .CE(1'b1),
        .D(zero_7_reg_0),
        .Q(zero_7),
        .R(1'b0));
  FDRE zero_8_reg
       (.C(clk),
        .CE(1'b1),
        .D(zero_8_reg_0),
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
   (dlut_last,
    zero1,
    B,
    d1_reg_0,
    d1_reg_1,
    d1_reg_2,
    d1_reg_3,
    d1_reg_4,
    d1_reg_5,
    d1_reg_6,
    d1_reg_7,
    d1_reg_8,
    d1_reg_9,
    d1_reg_10,
    d1_reg_11,
    d1_reg_12,
    d1_reg_13,
    d1_reg_14,
    d1_reg_15,
    d1_reg_16,
    E,
    vld_o_reg_0,
    mv0,
    last_o_reg_0,
    clk,
    d1,
    D,
    zero1_reg_0,
    v1,
    l1,
    \b1_reg[16] ,
    \b1_reg[16]_0 ,
    \FSM_onehot_state_reg[0] ,
    \b1_reg[16]_1 ,
    \b1_reg[0] ,
    iexp_e,
    \b1_reg[0]_0 ,
    \b1_reg[1] ,
    \b1_reg[2] ,
    \b1_reg[3] ,
    \b1_reg[4] ,
    \b1_reg[5] ,
    \b1_reg[6] ,
    \b1_reg[7] ,
    \b1_reg[8] ,
    \b1_reg[9] ,
    \b1_reg[10] ,
    \b1_reg[11] ,
    \b1_reg[12] ,
    \b1_reg[13] ,
    \b1_reg[14] ,
    \b1_reg[15] ,
    \b1_reg[16]_2 ,
    vld_o,
    iss_run,
    \FSM_onehot_state_reg[0]_0 ,
    \FSM_onehot_state_reg[0]_1 ,
    \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ,
    nat_e_vld,
    nat_e_last,
    pla_vld,
    pwropt,
    pwropt_1,
    p_lo_reg_i_1_psdsp_n_alias,
    \<const1>_alias ,
    \<const0>_alias ,
    p_lo_reg_i_2_psdsp_n_alias,
    p_lo_reg_i_3_psdsp_n_alias,
    p_lo_reg_i_4_psdsp_n_alias,
    p_lo_reg_i_5_psdsp_n_alias,
    p_lo_reg_i_6_psdsp_n_alias,
    p_lo_reg_i_7_psdsp_n_alias,
    p_lo_reg_i_8_psdsp_n_alias,
    p_lo_reg_i_9_psdsp_n_alias,
    p_lo_reg_i_10_psdsp_n_alias,
    p_lo_reg_i_11_psdsp_n_alias,
    p_lo_reg_i_12_psdsp_n_alias,
    p_lo_reg_i_13_psdsp_n_alias,
    p_lo_reg_i_14_psdsp_n_alias,
    p_lo_reg_i_15_psdsp_n_alias,
    p_lo_reg_i_16_psdsp_n_alias,
    p_lo_reg_i_17_psdsp_n_alias);
  output dlut_last;
  output zero1;
  output [16:0]B;
  output d1_reg_0;
  output d1_reg_1;
  output d1_reg_2;
  output d1_reg_3;
  output d1_reg_4;
  output d1_reg_5;
  output d1_reg_6;
  output d1_reg_7;
  output d1_reg_8;
  output d1_reg_9;
  output d1_reg_10;
  output d1_reg_11;
  output d1_reg_12;
  output d1_reg_13;
  output d1_reg_14;
  output d1_reg_15;
  output d1_reg_16;
  output [0:0]E;
  output vld_o_reg_0;
  output mv0;
  input last_o_reg_0;
  input clk;
  input [0:0]d1;
  input [6:0]D;
  input zero1_reg_0;
  input v1;
  input l1;
  input [1:0]\b1_reg[16] ;
  input [16:0]\b1_reg[16]_0 ;
  input [2:0]\FSM_onehot_state_reg[0] ;
  input [16:0]\b1_reg[16]_1 ;
  input \b1_reg[0] ;
  input [16:0]iexp_e;
  input \b1_reg[0]_0 ;
  input \b1_reg[1] ;
  input \b1_reg[2] ;
  input \b1_reg[3] ;
  input \b1_reg[4] ;
  input \b1_reg[5] ;
  input \b1_reg[6] ;
  input \b1_reg[7] ;
  input \b1_reg[8] ;
  input \b1_reg[9] ;
  input \b1_reg[10] ;
  input \b1_reg[11] ;
  input \b1_reg[12] ;
  input \b1_reg[13] ;
  input \b1_reg[14] ;
  input \b1_reg[15] ;
  input \b1_reg[16]_2 ;
  input vld_o;
  input iss_run;
  input \FSM_onehot_state_reg[0]_0 ;
  input \FSM_onehot_state_reg[0]_1 ;
  input \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ;
  input nat_e_vld;
  input nat_e_last;
  input pla_vld;
  input pwropt;
  input pwropt_1;
  output p_lo_reg_i_1_psdsp_n_alias;
  input \<const1>_alias ;
  input \<const0>_alias ;
  output p_lo_reg_i_2_psdsp_n_alias;
  output p_lo_reg_i_3_psdsp_n_alias;
  output p_lo_reg_i_4_psdsp_n_alias;
  output p_lo_reg_i_5_psdsp_n_alias;
  output p_lo_reg_i_6_psdsp_n_alias;
  output p_lo_reg_i_7_psdsp_n_alias;
  output p_lo_reg_i_8_psdsp_n_alias;
  output p_lo_reg_i_9_psdsp_n_alias;
  output p_lo_reg_i_10_psdsp_n_alias;
  output p_lo_reg_i_11_psdsp_n_alias;
  output p_lo_reg_i_12_psdsp_n_alias;
  output p_lo_reg_i_13_psdsp_n_alias;
  output p_lo_reg_i_14_psdsp_n_alias;
  output p_lo_reg_i_15_psdsp_n_alias;
  output p_lo_reg_i_16_psdsp_n_alias;
  output p_lo_reg_i_17_psdsp_n_alias;

  wire \<const0>_alias ;
  wire \<const1>_alias ;
  wire [16:0]B;
  wire [6:0]D;
  wire [0:0]E;
  wire \FSM_onehot_state[6]_i_2_n_0 ;
  wire [2:0]\FSM_onehot_state_reg[0] ;
  wire \FSM_onehot_state_reg[0]_0 ;
  wire \FSM_onehot_state_reg[0]_1 ;
  wire \b1_reg[0] ;
  wire \b1_reg[0]_0 ;
  wire \b1_reg[10] ;
  wire \b1_reg[11] ;
  wire \b1_reg[12] ;
  wire \b1_reg[13] ;
  wire \b1_reg[14] ;
  wire \b1_reg[15] ;
  wire [1:0]\b1_reg[16] ;
  wire [16:0]\b1_reg[16]_0 ;
  wire [16:0]\b1_reg[16]_1 ;
  wire \b1_reg[16]_2 ;
  wire \b1_reg[1] ;
  wire \b1_reg[2] ;
  wire \b1_reg[3] ;
  wire \b1_reg[4] ;
  wire \b1_reg[5] ;
  wire \b1_reg[6] ;
  wire \b1_reg[7] ;
  wire \b1_reg[8] ;
  wire \b1_reg[9] ;
  wire clk;
  wire [0:0]d1;
  wire d1_reg_0;
  wire d1_reg_1;
  wire d1_reg_10;
  wire d1_reg_11;
  wire d1_reg_12;
  wire d1_reg_13;
  wire d1_reg_14;
  wire d1_reg_15;
  wire d1_reg_16;
  wire d1_reg_2;
  wire d1_reg_3;
  wire d1_reg_4;
  wire d1_reg_5;
  wire d1_reg_6;
  wire d1_reg_7;
  wire d1_reg_8;
  wire d1_reg_9;
  wire d1_reg_REGCEAREGCE_cooolgate_en_sig_1;
  wire d1_reg_n_0;
  wire d1_reg_n_1;
  wire d1_reg_n_10;
  wire d1_reg_n_11;
  wire d1_reg_n_12;
  wire d1_reg_n_13;
  wire d1_reg_n_14;
  wire d1_reg_n_15;
  wire d1_reg_n_2;
  wire d1_reg_n_3;
  wire d1_reg_n_33;
  wire d1_reg_n_4;
  wire d1_reg_n_5;
  wire d1_reg_n_6;
  wire d1_reg_n_7;
  wire d1_reg_n_8;
  wire d1_reg_n_9;
  wire dlut_last;
  wire dlut_vld;
  wire [16:0]iexp_e;
  wire iss_run;
  wire l1;
  wire l1_0;
  wire l1_i_1_n_0;
  wire last_o_reg_0;
  wire mv0;
  wire \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ;
  wire nat_e_last;
  wire nat_e_vld;
  wire p_lo_reg_i_10_psdsp_n;
  wire p_lo_reg_i_11_psdsp_n;
  wire p_lo_reg_i_12_psdsp_n;
  wire p_lo_reg_i_13_psdsp_n;
  wire p_lo_reg_i_14_psdsp_n;
  wire p_lo_reg_i_15_psdsp_n;
  wire p_lo_reg_i_16_psdsp_n;
  wire p_lo_reg_i_17_psdsp_n;
  wire p_lo_reg_i_18_n_0;
  wire p_lo_reg_i_19_n_0;
  wire p_lo_reg_i_1_psdsp_n;
  wire p_lo_reg_i_20_n_0;
  wire p_lo_reg_i_21_n_0;
  wire p_lo_reg_i_22_n_0;
  wire p_lo_reg_i_23_n_0;
  wire p_lo_reg_i_24_n_0;
  wire p_lo_reg_i_25_n_0;
  wire p_lo_reg_i_26_n_0;
  wire p_lo_reg_i_27_n_0;
  wire p_lo_reg_i_28_n_0;
  wire p_lo_reg_i_29_n_0;
  wire p_lo_reg_i_2_psdsp_n;
  wire p_lo_reg_i_30_n_0;
  wire p_lo_reg_i_31_n_0;
  wire p_lo_reg_i_32_n_0;
  wire p_lo_reg_i_33_n_0;
  wire p_lo_reg_i_34_n_0;
  wire p_lo_reg_i_35_n_0;
  wire p_lo_reg_i_36_n_0;
  wire p_lo_reg_i_3_psdsp_n;
  wire p_lo_reg_i_4_psdsp_n;
  wire p_lo_reg_i_5_psdsp_n;
  wire p_lo_reg_i_6_psdsp_n;
  wire p_lo_reg_i_7_psdsp_n;
  wire p_lo_reg_i_8_psdsp_n;
  wire p_lo_reg_i_9_psdsp_n;
  wire pla_vld;
  wire pwropt;
  wire pwropt_1;
  wire v1;
  wire v1_0;
  wire vld_i0;
  wire vld_o;
  wire vld_o_reg_0;
  wire zero1;
  wire zero1_reg_0;
  wire [15:0]NLW_d1_reg_DOBDO_UNCONNECTED;
  wire [1:1]NLW_d1_reg_DOPADOP_UNCONNECTED;
  wire [1:0]NLW_d1_reg_DOPBDOP_UNCONNECTED;

  assign p_lo_reg_i_10_psdsp_n_alias = p_lo_reg_i_10_psdsp_n;
  assign p_lo_reg_i_11_psdsp_n_alias = p_lo_reg_i_11_psdsp_n;
  assign p_lo_reg_i_12_psdsp_n_alias = p_lo_reg_i_12_psdsp_n;
  assign p_lo_reg_i_13_psdsp_n_alias = p_lo_reg_i_13_psdsp_n;
  assign p_lo_reg_i_14_psdsp_n_alias = p_lo_reg_i_14_psdsp_n;
  assign p_lo_reg_i_15_psdsp_n_alias = p_lo_reg_i_15_psdsp_n;
  assign p_lo_reg_i_16_psdsp_n_alias = p_lo_reg_i_16_psdsp_n;
  assign p_lo_reg_i_17_psdsp_n_alias = p_lo_reg_i_17_psdsp_n;
  assign p_lo_reg_i_1_psdsp_n_alias = p_lo_reg_i_1_psdsp_n;
  assign p_lo_reg_i_2_psdsp_n_alias = p_lo_reg_i_2_psdsp_n;
  assign p_lo_reg_i_3_psdsp_n_alias = p_lo_reg_i_3_psdsp_n;
  assign p_lo_reg_i_4_psdsp_n_alias = p_lo_reg_i_4_psdsp_n;
  assign p_lo_reg_i_5_psdsp_n_alias = p_lo_reg_i_5_psdsp_n;
  assign p_lo_reg_i_6_psdsp_n_alias = p_lo_reg_i_6_psdsp_n;
  assign p_lo_reg_i_7_psdsp_n_alias = p_lo_reg_i_7_psdsp_n;
  assign p_lo_reg_i_8_psdsp_n_alias = p_lo_reg_i_8_psdsp_n;
  assign p_lo_reg_i_9_psdsp_n_alias = p_lo_reg_i_9_psdsp_n;
  LUT4 #(
    .INIT(16'hFFFE)) 
    \FSM_onehot_state[6]_i_1 
       (.I0(\FSM_onehot_state[6]_i_2_n_0 ),
        .I1(\FSM_onehot_state_reg[0] [1]),
        .I2(iss_run),
        .I3(\FSM_onehot_state_reg[0]_0 ),
        .O(E));
  LUT6 #(
    .INIT(64'h8F88888800000000)) 
    \FSM_onehot_state[6]_i_2 
       (.I0(vld_o_reg_0),
        .I1(\FSM_onehot_state_reg[0]_1 ),
        .I2(\mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ),
        .I3(nat_e_vld),
        .I4(nat_e_last),
        .I5(\FSM_onehot_state_reg[0] [2]),
        .O(\FSM_onehot_state[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h000A0A0A000C0C0C)) 
    \acc[11]_i_10 
       (.I0(d1_reg_n_7),
        .I1(\b1_reg[8] ),
        .I2(vld_o),
        .I3(\b1_reg[16] [0]),
        .I4(\b1_reg[16] [1]),
        .I5(dlut_vld),
        .O(d1_reg_8));
  LUT6 #(
    .INIT(64'h000A0A0A000C0C0C)) 
    \acc[11]_i_7 
       (.I0(d1_reg_n_4),
        .I1(\b1_reg[11] ),
        .I2(vld_o),
        .I3(\b1_reg[16] [0]),
        .I4(\b1_reg[16] [1]),
        .I5(dlut_vld),
        .O(d1_reg_11));
  LUT6 #(
    .INIT(64'h000A0A0A000C0C0C)) 
    \acc[11]_i_8 
       (.I0(d1_reg_n_5),
        .I1(\b1_reg[10] ),
        .I2(vld_o),
        .I3(\b1_reg[16] [0]),
        .I4(\b1_reg[16] [1]),
        .I5(dlut_vld),
        .O(d1_reg_10));
  LUT6 #(
    .INIT(64'h000A0A0A000C0C0C)) 
    \acc[11]_i_9 
       (.I0(d1_reg_n_6),
        .I1(\b1_reg[9] ),
        .I2(vld_o),
        .I3(\b1_reg[16] [0]),
        .I4(\b1_reg[16] [1]),
        .I5(dlut_vld),
        .O(d1_reg_9));
  LUT6 #(
    .INIT(64'h000A0A0A000C0C0C)) 
    \acc[15]_i_10 
       (.I0(d1_reg_n_3),
        .I1(\b1_reg[12] ),
        .I2(vld_o),
        .I3(\b1_reg[16] [0]),
        .I4(\b1_reg[16] [1]),
        .I5(dlut_vld),
        .O(d1_reg_12));
  LUT6 #(
    .INIT(64'h000A0A0A000C0C0C)) 
    \acc[15]_i_7 
       (.I0(d1_reg_n_0),
        .I1(\b1_reg[15] ),
        .I2(vld_o),
        .I3(\b1_reg[16] [0]),
        .I4(\b1_reg[16] [1]),
        .I5(dlut_vld),
        .O(d1_reg_15));
  LUT6 #(
    .INIT(64'h000A0A0A000C0C0C)) 
    \acc[15]_i_8 
       (.I0(d1_reg_n_1),
        .I1(\b1_reg[14] ),
        .I2(vld_o),
        .I3(\b1_reg[16] [0]),
        .I4(\b1_reg[16] [1]),
        .I5(dlut_vld),
        .O(d1_reg_14));
  LUT6 #(
    .INIT(64'h000A0A0A000C0C0C)) 
    \acc[15]_i_9 
       (.I0(d1_reg_n_2),
        .I1(\b1_reg[13] ),
        .I2(vld_o),
        .I3(\b1_reg[16] [0]),
        .I4(\b1_reg[16] [1]),
        .I5(dlut_vld),
        .O(d1_reg_13));
  LUT6 #(
    .INIT(64'h000A0A0A000C0C0C)) 
    \acc[19]_i_4 
       (.I0(d1_reg_n_33),
        .I1(\b1_reg[16]_2 ),
        .I2(vld_o),
        .I3(\b1_reg[16] [0]),
        .I4(\b1_reg[16] [1]),
        .I5(dlut_vld),
        .O(d1_reg_16));
  LUT5 #(
    .INIT(32'h00FEFEFE)) 
    \acc[24]_i_3 
       (.I0(dlut_vld),
        .I1(pla_vld),
        .I2(vld_o),
        .I3(\b1_reg[16] [0]),
        .I4(\b1_reg[16] [1]),
        .O(vld_o_reg_0));
  LUT6 #(
    .INIT(64'h000A0A0A000C0C0C)) 
    \acc[3]_i_10 
       (.I0(d1_reg_n_15),
        .I1(\b1_reg[0] ),
        .I2(vld_o),
        .I3(\b1_reg[16] [0]),
        .I4(\b1_reg[16] [1]),
        .I5(dlut_vld),
        .O(d1_reg_0));
  LUT6 #(
    .INIT(64'h000A0A0A000C0C0C)) 
    \acc[3]_i_7 
       (.I0(d1_reg_n_12),
        .I1(\b1_reg[3] ),
        .I2(vld_o),
        .I3(\b1_reg[16] [0]),
        .I4(\b1_reg[16] [1]),
        .I5(dlut_vld),
        .O(d1_reg_3));
  LUT6 #(
    .INIT(64'h000A0A0A000C0C0C)) 
    \acc[3]_i_8 
       (.I0(d1_reg_n_13),
        .I1(\b1_reg[2] ),
        .I2(vld_o),
        .I3(\b1_reg[16] [0]),
        .I4(\b1_reg[16] [1]),
        .I5(dlut_vld),
        .O(d1_reg_2));
  LUT6 #(
    .INIT(64'h000A0A0A000C0C0C)) 
    \acc[3]_i_9 
       (.I0(d1_reg_n_14),
        .I1(\b1_reg[1] ),
        .I2(vld_o),
        .I3(\b1_reg[16] [0]),
        .I4(\b1_reg[16] [1]),
        .I5(dlut_vld),
        .O(d1_reg_1));
  LUT6 #(
    .INIT(64'h000A0A0A000C0C0C)) 
    \acc[7]_i_10 
       (.I0(d1_reg_n_11),
        .I1(\b1_reg[4] ),
        .I2(vld_o),
        .I3(\b1_reg[16] [0]),
        .I4(\b1_reg[16] [1]),
        .I5(dlut_vld),
        .O(d1_reg_4));
  LUT6 #(
    .INIT(64'h000A0A0A000C0C0C)) 
    \acc[7]_i_7 
       (.I0(d1_reg_n_8),
        .I1(\b1_reg[7] ),
        .I2(vld_o),
        .I3(\b1_reg[16] [0]),
        .I4(\b1_reg[16] [1]),
        .I5(dlut_vld),
        .O(d1_reg_7));
  LUT6 #(
    .INIT(64'h000A0A0A000C0C0C)) 
    \acc[7]_i_8 
       (.I0(d1_reg_n_9),
        .I1(\b1_reg[6] ),
        .I2(vld_o),
        .I3(\b1_reg[16] [0]),
        .I4(\b1_reg[16] [1]),
        .I5(dlut_vld),
        .O(d1_reg_6));
  LUT6 #(
    .INIT(64'h000A0A0A000C0C0C)) 
    \acc[7]_i_9 
       (.I0(d1_reg_n_10),
        .I1(\b1_reg[5] ),
        .I2(vld_o),
        .I3(\b1_reg[16] [0]),
        .I4(\b1_reg[16] [1]),
        .I5(dlut_vld),
        .O(d1_reg_5));
  (* IS_CLOCK_GATED *) 
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p1_d16" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* POWER_OPTED_CE = "REGCEAREGCE=AUG" *) 
  (* RTL_RAM_BITS = "2176" *) 
  (* RTL_RAM_NAME = "softmax_exp_unit/g_dlut.u_dlut/d1_reg" *) 
  (* RTL_RAM_STYLE = "NONE" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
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
       (.ADDRARDADDR({1'b0,1'b0,1'b0,D,1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CLKARDCLK(clk),
        .CLKBWRCLK(1'b0),
        .DIADI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP({1'b0,1'b1}),
        .DIPBDIP({1'b1,1'b1}),
        .DOADO({d1_reg_n_0,d1_reg_n_1,d1_reg_n_2,d1_reg_n_3,d1_reg_n_4,d1_reg_n_5,d1_reg_n_6,d1_reg_n_7,d1_reg_n_8,d1_reg_n_9,d1_reg_n_10,d1_reg_n_11,d1_reg_n_12,d1_reg_n_13,d1_reg_n_14,d1_reg_n_15}),
        .DOBDO(NLW_d1_reg_DOBDO_UNCONNECTED[15:0]),
        .DOPADOP({NLW_d1_reg_DOPADOP_UNCONNECTED[1],d1_reg_n_33}),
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
    .INIT(64'hBFFFFFFF00000000)) 
    d1_reg_REGCEAREGCE_cooolgate_en_gate_1_LOPT_REMAP
       (.I0(\b1_reg[16] [0]),
        .I1(\b1_reg[16] [1]),
        .I2(v1),
        .I3(pwropt_1),
        .I4(pwropt),
        .I5(v1_0),
        .O(d1_reg_REGCEAREGCE_cooolgate_en_sig_1));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    l1_i_1
       (.I0(v1),
        .I1(l1),
        .I2(\b1_reg[16] [0]),
        .I3(\b1_reg[16] [1]),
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
    .INIT(64'hCCCCCCC088888888)) 
    \mv_reg[1]_srl2___g_exp.u_exp_g_iexp.u_iexp_last_2_reg_r_i_1 
       (.I0(nat_e_vld),
        .I1(\FSM_onehot_state_reg[0] [0]),
        .I2(dlut_vld),
        .I3(pla_vld),
        .I4(vld_o),
        .I5(\mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ),
        .O(mv0));
  LUT6 #(
    .INIT(64'hEAAAFFFFEAAAAAAA)) 
    p_lo_reg_i_1
       (.I0(p_lo_reg_i_18_n_0),
        .I1(\b1_reg[16] [0]),
        .I2(\b1_reg[16] [1]),
        .I3(\b1_reg[16]_0 [16]),
        .I4(\FSM_onehot_state_reg[0] [0]),
        .I5(\b1_reg[16]_1 [16]),
        .O(B[16]));
  LUT6 #(
    .INIT(64'hEAAAFFFFEAAAAAAA)) 
    p_lo_reg_i_10
       (.I0(p_lo_reg_i_27_n_0),
        .I1(\b1_reg[16] [0]),
        .I2(\b1_reg[16] [1]),
        .I3(\b1_reg[16]_0 [7]),
        .I4(\FSM_onehot_state_reg[0] [0]),
        .I5(\b1_reg[16]_1 [7]),
        .O(B[7]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    p_lo_reg_i_10_psdsp
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(B[7]),
        .Q(p_lo_reg_i_10_psdsp_n),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hEAAAFFFFEAAAAAAA)) 
    p_lo_reg_i_11
       (.I0(p_lo_reg_i_28_n_0),
        .I1(\b1_reg[16] [0]),
        .I2(\b1_reg[16] [1]),
        .I3(\b1_reg[16]_0 [6]),
        .I4(\FSM_onehot_state_reg[0] [0]),
        .I5(\b1_reg[16]_1 [6]),
        .O(B[6]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    p_lo_reg_i_11_psdsp
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(B[6]),
        .Q(p_lo_reg_i_11_psdsp_n),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hEAAAFFFFEAAAAAAA)) 
    p_lo_reg_i_12
       (.I0(p_lo_reg_i_29_n_0),
        .I1(\b1_reg[16] [0]),
        .I2(\b1_reg[16] [1]),
        .I3(\b1_reg[16]_0 [5]),
        .I4(\FSM_onehot_state_reg[0] [0]),
        .I5(\b1_reg[16]_1 [5]),
        .O(B[5]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    p_lo_reg_i_12_psdsp
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(B[5]),
        .Q(p_lo_reg_i_12_psdsp_n),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hEAAAFFFFEAAAAAAA)) 
    p_lo_reg_i_13
       (.I0(p_lo_reg_i_30_n_0),
        .I1(\b1_reg[16] [0]),
        .I2(\b1_reg[16] [1]),
        .I3(\b1_reg[16]_0 [4]),
        .I4(\FSM_onehot_state_reg[0] [0]),
        .I5(\b1_reg[16]_1 [4]),
        .O(B[4]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    p_lo_reg_i_13_psdsp
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(B[4]),
        .Q(p_lo_reg_i_13_psdsp_n),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hEAAAFFFFEAAAAAAA)) 
    p_lo_reg_i_14
       (.I0(p_lo_reg_i_31_n_0),
        .I1(\b1_reg[16] [0]),
        .I2(\b1_reg[16] [1]),
        .I3(\b1_reg[16]_0 [3]),
        .I4(\FSM_onehot_state_reg[0] [0]),
        .I5(\b1_reg[16]_1 [3]),
        .O(B[3]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    p_lo_reg_i_14_psdsp
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(B[3]),
        .Q(p_lo_reg_i_14_psdsp_n),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hEAAAFFFFEAAAAAAA)) 
    p_lo_reg_i_15
       (.I0(p_lo_reg_i_32_n_0),
        .I1(\b1_reg[16] [0]),
        .I2(\b1_reg[16] [1]),
        .I3(\b1_reg[16]_0 [2]),
        .I4(\FSM_onehot_state_reg[0] [0]),
        .I5(\b1_reg[16]_1 [2]),
        .O(B[2]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    p_lo_reg_i_15_psdsp
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(B[2]),
        .Q(p_lo_reg_i_15_psdsp_n),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hEAAAFFFFEAAAAAAA)) 
    p_lo_reg_i_16
       (.I0(p_lo_reg_i_33_n_0),
        .I1(\b1_reg[16] [0]),
        .I2(\b1_reg[16] [1]),
        .I3(\b1_reg[16]_0 [1]),
        .I4(\FSM_onehot_state_reg[0] [0]),
        .I5(\b1_reg[16]_1 [1]),
        .O(B[1]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    p_lo_reg_i_16_psdsp
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(B[1]),
        .Q(p_lo_reg_i_16_psdsp_n),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hEAAAFFFFEAAAAAAA)) 
    p_lo_reg_i_17
       (.I0(p_lo_reg_i_34_n_0),
        .I1(\b1_reg[16] [0]),
        .I2(\b1_reg[16] [1]),
        .I3(\b1_reg[16]_0 [0]),
        .I4(\FSM_onehot_state_reg[0] [0]),
        .I5(\b1_reg[16]_1 [0]),
        .O(B[0]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    p_lo_reg_i_17_psdsp
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(B[0]),
        .Q(p_lo_reg_i_17_psdsp_n),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    p_lo_reg_i_18
       (.I0(p_lo_reg_i_35_n_0),
        .I1(\b1_reg[16]_2 ),
        .I2(p_lo_reg_i_36_n_0),
        .I3(d1_reg_n_33),
        .I4(iexp_e[16]),
        .I5(\b1_reg[0]_0 ),
        .O(p_lo_reg_i_18_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    p_lo_reg_i_19
       (.I0(p_lo_reg_i_35_n_0),
        .I1(\b1_reg[15] ),
        .I2(p_lo_reg_i_36_n_0),
        .I3(d1_reg_n_0),
        .I4(iexp_e[15]),
        .I5(\b1_reg[0]_0 ),
        .O(p_lo_reg_i_19_n_0));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    p_lo_reg_i_1_psdsp
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(B[16]),
        .Q(p_lo_reg_i_1_psdsp_n),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hEAAAFFFFEAAAAAAA)) 
    p_lo_reg_i_2
       (.I0(p_lo_reg_i_19_n_0),
        .I1(\b1_reg[16] [0]),
        .I2(\b1_reg[16] [1]),
        .I3(\b1_reg[16]_0 [15]),
        .I4(\FSM_onehot_state_reg[0] [0]),
        .I5(\b1_reg[16]_1 [15]),
        .O(B[15]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    p_lo_reg_i_20
       (.I0(p_lo_reg_i_35_n_0),
        .I1(\b1_reg[14] ),
        .I2(p_lo_reg_i_36_n_0),
        .I3(d1_reg_n_1),
        .I4(iexp_e[14]),
        .I5(\b1_reg[0]_0 ),
        .O(p_lo_reg_i_20_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    p_lo_reg_i_21
       (.I0(p_lo_reg_i_35_n_0),
        .I1(\b1_reg[13] ),
        .I2(p_lo_reg_i_36_n_0),
        .I3(d1_reg_n_2),
        .I4(iexp_e[13]),
        .I5(\b1_reg[0]_0 ),
        .O(p_lo_reg_i_21_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    p_lo_reg_i_22
       (.I0(p_lo_reg_i_35_n_0),
        .I1(\b1_reg[12] ),
        .I2(p_lo_reg_i_36_n_0),
        .I3(d1_reg_n_3),
        .I4(iexp_e[12]),
        .I5(\b1_reg[0]_0 ),
        .O(p_lo_reg_i_22_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    p_lo_reg_i_23
       (.I0(p_lo_reg_i_35_n_0),
        .I1(\b1_reg[11] ),
        .I2(p_lo_reg_i_36_n_0),
        .I3(d1_reg_n_4),
        .I4(iexp_e[11]),
        .I5(\b1_reg[0]_0 ),
        .O(p_lo_reg_i_23_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    p_lo_reg_i_24
       (.I0(p_lo_reg_i_35_n_0),
        .I1(\b1_reg[10] ),
        .I2(p_lo_reg_i_36_n_0),
        .I3(d1_reg_n_5),
        .I4(iexp_e[10]),
        .I5(\b1_reg[0]_0 ),
        .O(p_lo_reg_i_24_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    p_lo_reg_i_25
       (.I0(p_lo_reg_i_35_n_0),
        .I1(\b1_reg[9] ),
        .I2(p_lo_reg_i_36_n_0),
        .I3(d1_reg_n_6),
        .I4(iexp_e[9]),
        .I5(\b1_reg[0]_0 ),
        .O(p_lo_reg_i_25_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    p_lo_reg_i_26
       (.I0(p_lo_reg_i_35_n_0),
        .I1(\b1_reg[8] ),
        .I2(p_lo_reg_i_36_n_0),
        .I3(d1_reg_n_7),
        .I4(iexp_e[8]),
        .I5(\b1_reg[0]_0 ),
        .O(p_lo_reg_i_26_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    p_lo_reg_i_27
       (.I0(p_lo_reg_i_35_n_0),
        .I1(\b1_reg[7] ),
        .I2(p_lo_reg_i_36_n_0),
        .I3(d1_reg_n_8),
        .I4(iexp_e[7]),
        .I5(\b1_reg[0]_0 ),
        .O(p_lo_reg_i_27_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    p_lo_reg_i_28
       (.I0(p_lo_reg_i_35_n_0),
        .I1(\b1_reg[6] ),
        .I2(p_lo_reg_i_36_n_0),
        .I3(d1_reg_n_9),
        .I4(iexp_e[6]),
        .I5(\b1_reg[0]_0 ),
        .O(p_lo_reg_i_28_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    p_lo_reg_i_29
       (.I0(p_lo_reg_i_35_n_0),
        .I1(\b1_reg[5] ),
        .I2(p_lo_reg_i_36_n_0),
        .I3(d1_reg_n_10),
        .I4(iexp_e[5]),
        .I5(\b1_reg[0]_0 ),
        .O(p_lo_reg_i_29_n_0));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    p_lo_reg_i_2_psdsp
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(B[15]),
        .Q(p_lo_reg_i_2_psdsp_n),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hEAAAFFFFEAAAAAAA)) 
    p_lo_reg_i_3
       (.I0(p_lo_reg_i_20_n_0),
        .I1(\b1_reg[16] [0]),
        .I2(\b1_reg[16] [1]),
        .I3(\b1_reg[16]_0 [14]),
        .I4(\FSM_onehot_state_reg[0] [0]),
        .I5(\b1_reg[16]_1 [14]),
        .O(B[14]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    p_lo_reg_i_30
       (.I0(p_lo_reg_i_35_n_0),
        .I1(\b1_reg[4] ),
        .I2(p_lo_reg_i_36_n_0),
        .I3(d1_reg_n_11),
        .I4(iexp_e[4]),
        .I5(\b1_reg[0]_0 ),
        .O(p_lo_reg_i_30_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    p_lo_reg_i_31
       (.I0(p_lo_reg_i_35_n_0),
        .I1(\b1_reg[3] ),
        .I2(p_lo_reg_i_36_n_0),
        .I3(d1_reg_n_12),
        .I4(iexp_e[3]),
        .I5(\b1_reg[0]_0 ),
        .O(p_lo_reg_i_31_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    p_lo_reg_i_32
       (.I0(p_lo_reg_i_35_n_0),
        .I1(\b1_reg[2] ),
        .I2(p_lo_reg_i_36_n_0),
        .I3(d1_reg_n_13),
        .I4(iexp_e[2]),
        .I5(\b1_reg[0]_0 ),
        .O(p_lo_reg_i_32_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    p_lo_reg_i_33
       (.I0(p_lo_reg_i_35_n_0),
        .I1(\b1_reg[1] ),
        .I2(p_lo_reg_i_36_n_0),
        .I3(d1_reg_n_14),
        .I4(iexp_e[1]),
        .I5(\b1_reg[0]_0 ),
        .O(p_lo_reg_i_33_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    p_lo_reg_i_34
       (.I0(p_lo_reg_i_35_n_0),
        .I1(\b1_reg[0] ),
        .I2(p_lo_reg_i_36_n_0),
        .I3(d1_reg_n_15),
        .I4(iexp_e[0]),
        .I5(\b1_reg[0]_0 ),
        .O(p_lo_reg_i_34_n_0));
  LUT5 #(
    .INIT(32'h00150000)) 
    p_lo_reg_i_35
       (.I0(dlut_vld),
        .I1(\b1_reg[16] [1]),
        .I2(\b1_reg[16] [0]),
        .I3(vld_o),
        .I4(\FSM_onehot_state_reg[0] [0]),
        .O(p_lo_reg_i_35_n_0));
  LUT5 #(
    .INIT(32'h002A0000)) 
    p_lo_reg_i_36
       (.I0(dlut_vld),
        .I1(\b1_reg[16] [1]),
        .I2(\b1_reg[16] [0]),
        .I3(vld_o),
        .I4(\FSM_onehot_state_reg[0] [0]),
        .O(p_lo_reg_i_36_n_0));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    p_lo_reg_i_3_psdsp
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(B[14]),
        .Q(p_lo_reg_i_3_psdsp_n),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hEAAAFFFFEAAAAAAA)) 
    p_lo_reg_i_4
       (.I0(p_lo_reg_i_21_n_0),
        .I1(\b1_reg[16] [0]),
        .I2(\b1_reg[16] [1]),
        .I3(\b1_reg[16]_0 [13]),
        .I4(\FSM_onehot_state_reg[0] [0]),
        .I5(\b1_reg[16]_1 [13]),
        .O(B[13]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    p_lo_reg_i_4_psdsp
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(B[13]),
        .Q(p_lo_reg_i_4_psdsp_n),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hEAAAFFFFEAAAAAAA)) 
    p_lo_reg_i_5
       (.I0(p_lo_reg_i_22_n_0),
        .I1(\b1_reg[16] [0]),
        .I2(\b1_reg[16] [1]),
        .I3(\b1_reg[16]_0 [12]),
        .I4(\FSM_onehot_state_reg[0] [0]),
        .I5(\b1_reg[16]_1 [12]),
        .O(B[12]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    p_lo_reg_i_5_psdsp
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(B[12]),
        .Q(p_lo_reg_i_5_psdsp_n),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hEAAAFFFFEAAAAAAA)) 
    p_lo_reg_i_6
       (.I0(p_lo_reg_i_23_n_0),
        .I1(\b1_reg[16] [0]),
        .I2(\b1_reg[16] [1]),
        .I3(\b1_reg[16]_0 [11]),
        .I4(\FSM_onehot_state_reg[0] [0]),
        .I5(\b1_reg[16]_1 [11]),
        .O(B[11]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    p_lo_reg_i_6_psdsp
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(B[11]),
        .Q(p_lo_reg_i_6_psdsp_n),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hEAAAFFFFEAAAAAAA)) 
    p_lo_reg_i_7
       (.I0(p_lo_reg_i_24_n_0),
        .I1(\b1_reg[16] [0]),
        .I2(\b1_reg[16] [1]),
        .I3(\b1_reg[16]_0 [10]),
        .I4(\FSM_onehot_state_reg[0] [0]),
        .I5(\b1_reg[16]_1 [10]),
        .O(B[10]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    p_lo_reg_i_7_psdsp
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(B[10]),
        .Q(p_lo_reg_i_7_psdsp_n),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hEAAAFFFFEAAAAAAA)) 
    p_lo_reg_i_8
       (.I0(p_lo_reg_i_25_n_0),
        .I1(\b1_reg[16] [0]),
        .I2(\b1_reg[16] [1]),
        .I3(\b1_reg[16]_0 [9]),
        .I4(\FSM_onehot_state_reg[0] [0]),
        .I5(\b1_reg[16]_1 [9]),
        .O(B[9]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    p_lo_reg_i_8_psdsp
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(B[9]),
        .Q(p_lo_reg_i_8_psdsp_n),
        .R(\<const0>_alias ));
  LUT6 #(
    .INIT(64'hEAAAFFFFEAAAAAAA)) 
    p_lo_reg_i_9
       (.I0(p_lo_reg_i_26_n_0),
        .I1(\b1_reg[16] [0]),
        .I2(\b1_reg[16] [1]),
        .I3(\b1_reg[16]_0 [8]),
        .I4(\FSM_onehot_state_reg[0] [0]),
        .I5(\b1_reg[16]_1 [8]),
        .O(B[8]));
  (* PHYS_OPT_MODIFIED = "DSP_REGISTER_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    p_lo_reg_i_9_psdsp
       (.C(clk),
        .CE(\<const1>_alias ),
        .D(B[8]),
        .Q(p_lo_reg_i_9_psdsp_n),
        .R(\<const0>_alias ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h40)) 
    v1_i_1
       (.I0(\b1_reg[16] [0]),
        .I1(\b1_reg[16] [1]),
        .I2(v1),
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
    last_o_reg_0,
    last_o_reg_1,
    vld_i03_out,
    clk,
    zero_a_reg_0,
    last_a0,
    last_o_reg_2,
    dlut_last,
    iexp_last,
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
  output last_o_reg_0;
  input last_o_reg_1;
  input vld_i03_out;
  input clk;
  input zero_a_reg_0;
  input last_a0;
  input last_o_reg_2;
  input dlut_last;
  input iexp_last;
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
  wire \b_b[3]_i_7_n_0 ;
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
  wire last_o_reg_2;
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
  (* RTL_KEEP = "true" *) wire [8:5]t_b;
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
  wire \w_b[13]_i_7_n_0 ;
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
        .I3(idx_a[1]),
        .I4(idx_a[0]),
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
    .INIT(64'hDA3387FC8808A880)) 
    \b_b[0]_i_4 
       (.I0(idx_a[5]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[3]),
        .I5(idx_a[4]),
        .O(\b_b[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hF3B8F3D647A11AA8)) 
    \b_b[0]_i_5 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[3]),
        .I3(idx_a[2]),
        .I4(idx_a[0]),
        .I5(idx_a[1]),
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
    .INIT(32'h7B3C0080)) 
    \b_b[0]_i_7 
       (.I0(idx_a[4]),
        .I1(idx_a[1]),
        .I2(idx_a[0]),
        .I3(idx_a[2]),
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
    .INIT(64'h48800228808A22AA)) 
    \b_b[10]_i_2 
       (.I0(idx_a[5]),
        .I1(idx_a[3]),
        .I2(idx_a[0]),
        .I3(idx_a[1]),
        .I4(idx_a[2]),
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
    .INIT(64'hB888B8B888888888)) 
    \b_b[10]_i_4 
       (.I0(\b_b[10]_i_5_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[2]),
        .I3(idx_a[0]),
        .I4(idx_a[1]),
        .I5(idx_a[3]),
        .O(\b_b[10]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h80220AA200000000)) 
    \b_b[10]_i_5 
       (.I0(idx_a[4]),
        .I1(idx_a[3]),
        .I2(idx_a[2]),
        .I3(idx_a[0]),
        .I4(idx_a[1]),
        .I5(idx_a[5]),
        .O(\b_b[10]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hB8888888)) 
    \b_b[11]_i_2 
       (.I0(\b_b[11]_i_4_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[2]),
        .I3(idx_a[0]),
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
    .INIT(64'h2A8888A000000000)) 
    \b_b[11]_i_4 
       (.I0(idx_a[4]),
        .I1(idx_a[3]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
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
    .INIT(8'hAC)) 
    \b_b[11]_i_6 
       (.I0(idx_a[2]),
        .I1(idx_a[1]),
        .I2(idx_a[0]),
        .O(\b_b[11]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hB888888888888888)) 
    \b_b[12]_i_2 
       (.I0(\b_b[12]_i_4_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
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
       (.I0(idx_a[2]),
        .I1(idx_a[1]),
        .I2(idx_a[0]),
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
    .INIT(8'h1D)) 
    \b_b[13]_i_4 
       (.I0(idx_a[2]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .O(\b_b[13]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h88022AA200000000)) 
    \b_b[13]_i_5 
       (.I0(idx_a[4]),
        .I1(idx_a[3]),
        .I2(idx_a[1]),
        .I3(idx_a[0]),
        .I4(idx_a[2]),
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
    .INIT(8'hE2)) 
    \b_b[14]_i_4 
       (.I0(idx_a[2]),
        .I1(idx_a[1]),
        .I2(idx_a[0]),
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
    .INIT(16'h0800)) 
    \b_b[14]_i_6 
       (.I0(idx_a[2]),
        .I1(idx_a[1]),
        .I2(idx_a[0]),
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
        .I1(idx_a[1]),
        .I2(idx_a[0]),
        .I3(idx_a[3]),
        .O(\b_b[15]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h888BB888B8B888B8)) 
    \b_b[1]_i_2 
       (.I0(\b_b[1]_i_4_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[3]),
        .I3(idx_a[0]),
        .I4(idx_a[1]),
        .I5(idx_a[2]),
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
    .INIT(64'hF6F2F1608E889A65)) 
    \b_b[1]_i_5 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[3]),
        .I3(idx_a[2]),
        .I4(idx_a[0]),
        .I5(idx_a[1]),
        .O(\b_b[1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hDC25AA8000000000)) 
    \b_b[1]_i_6 
       (.I0(idx_a[3]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[4]),
        .I5(idx_a[5]),
        .O(\b_b[1]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h89682282)) 
    \b_b[1]_i_7 
       (.I0(idx_a[4]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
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
    .INIT(64'h86AEECA8A2A20A22)) 
    \b_b[2]_i_4 
       (.I0(idx_a[5]),
        .I1(idx_a[3]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
        .I5(idx_a[4]),
        .O(\b_b[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h1F0494D0D3ADFBB9)) 
    \b_b[2]_i_5 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[3]),
        .I3(idx_a[1]),
        .I4(idx_a[2]),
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
    .INIT(32'hF8C8440C)) 
    \b_b[2]_i_7 
       (.I0(idx_a[1]),
        .I1(idx_a[4]),
        .I2(idx_a[2]),
        .I3(idx_a[0]),
        .I4(idx_a[3]),
        .O(\b_b[2]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hBB88B888B888B888)) 
    \b_b[3]_i_2 
       (.I0(\b_b[3]_i_4_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[3]),
        .I3(idx_a[0]),
        .I4(idx_a[1]),
        .I5(idx_a[2]),
        .O(\b_b[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \b_b[3]_i_3 
       (.I0(\b_b[3]_i_5_n_0 ),
        .I1(idx_a[6]),
        .I2(\b_b[3]_i_6_n_0 ),
        .I3(\w_b_reg[15]_0 [1]),
        .I4(\b_b[3]_i_7_n_0 ),
        .O(\b_b[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAE4EA8A0228AA280)) 
    \b_b[3]_i_4 
       (.I0(idx_a[5]),
        .I1(idx_a[3]),
        .I2(idx_a[1]),
        .I3(idx_a[0]),
        .I4(idx_a[2]),
        .I5(idx_a[4]),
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
  LUT5 #(
    .INIT(32'h2A000000)) 
    \b_b[3]_i_6 
       (.I0(idx_a[4]),
        .I1(idx_a[1]),
        .I2(idx_a[2]),
        .I3(idx_a[3]),
        .I4(idx_a[5]),
        .O(\b_b[3]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h7488C480)) 
    \b_b[3]_i_7 
       (.I0(idx_a[0]),
        .I1(idx_a[4]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[3]),
        .O(\b_b[3]_i_7_n_0 ));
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
    .INIT(64'hE0228A82288A80A2)) 
    \b_b[4]_i_3 
       (.I0(idx_a[5]),
        .I1(idx_a[3]),
        .I2(idx_a[0]),
        .I3(idx_a[1]),
        .I4(idx_a[2]),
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
    .INIT(32'h1BD10000)) 
    \b_b[4]_i_5 
       (.I0(idx_a[0]),
        .I1(idx_a[2]),
        .I2(idx_a[1]),
        .I3(idx_a[3]),
        .I4(idx_a[4]),
        .O(\b_b[4]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hB8888888)) 
    \b_b[4]_i_6 
       (.I0(\b_b[4]_i_7_n_0 ),
        .I1(idx_a[6]),
        .I2(idx_a[4]),
        .I3(\w_b[13]_i_5_n_0 ),
        .I4(idx_a[5]),
        .O(\b_b[4]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h2B12F8E7BC6D4A73)) 
    \b_b[4]_i_7 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[3]),
        .I3(idx_a[2]),
        .I4(idx_a[1]),
        .I5(idx_a[0]),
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
    .INIT(64'hC373DD130DC8E4FE)) 
    \b_b[5]_i_2 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[3]),
        .I3(idx_a[0]),
        .I4(idx_a[1]),
        .I5(idx_a[2]),
        .O(\b_b[5]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h575E0000)) 
    \b_b[5]_i_3 
       (.I0(idx_a[0]),
        .I1(idx_a[1]),
        .I2(idx_a[2]),
        .I3(idx_a[3]),
        .I4(idx_a[4]),
        .O(\b_b[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBBB888888888)) 
    \b_b[5]_i_4 
       (.I0(\b_b[5]_i_5_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
        .I5(idx_a[3]),
        .O(\b_b[5]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h55A7C5AE00000000)) 
    \b_b[5]_i_5 
       (.I0(idx_a[1]),
        .I1(idx_a[2]),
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
    .INIT(64'h8BBD1B700E20ECA0)) 
    \b_b[6]_i_2 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[0]),
        .I3(idx_a[1]),
        .I4(idx_a[2]),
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
    .INIT(64'hB6AC684646A4242E)) 
    \b_b[7]_i_2 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
        .I5(idx_a[3]),
        .O(\b_b[7]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h178A0000)) 
    \b_b[7]_i_3 
       (.I0(idx_a[2]),
        .I1(idx_a[1]),
        .I2(idx_a[0]),
        .I3(idx_a[3]),
        .I4(idx_a[4]),
        .O(\b_b[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8BB8BBB888888888)) 
    \b_b[7]_i_4 
       (.I0(\b_b[7]_i_5_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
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
    .INIT(32'hCC280000)) 
    \b_b[8]_i_3 
       (.I0(idx_a[2]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[3]),
        .I4(idx_a[4]),
        .O(\b_b[8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8B88888888888888)) 
    \b_b[8]_i_4 
       (.I0(\b_b[8]_i_5_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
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
    .INIT(64'h2C64CCAAA8A28280)) 
    \b_b[9]_i_2 
       (.I0(idx_a[5]),
        .I1(idx_a[3]),
        .I2(idx_a[0]),
        .I3(idx_a[2]),
        .I4(idx_a[1]),
        .I5(idx_a[4]),
        .O(\b_b[9]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h9A800000)) 
    \b_b[9]_i_3 
       (.I0(idx_a[2]),
        .I1(idx_a[1]),
        .I2(idx_a[0]),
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
  MUXF7 \b_b_reg[3]_i_1 
       (.I0(\b_b[3]_i_2_n_0 ),
        .I1(\b_b[3]_i_3_n_0 ),
        .O(rom_b[3]),
        .S(\w_b_reg[15]_0 [0]));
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
  (* srl_name = "\\g_exp.u_exp/g_pla.u_pla/last_d_reg_srl4___g_exp.u_exp_g_iexp.u_iexp_last_4_reg_r " *) 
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
        .I1(last_o_reg_2),
        .O(last_e_reg_gate_n_0));
  FDRE last_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(last_e_reg_gate_n_0),
        .Q(pla_last),
        .R(last_o_reg_1));
  LUT3 #(
    .INIT(8'hFE)) 
    \ml_reg[1]_srl2___g_exp.u_exp_g_iexp.u_iexp_last_2_reg_r_i_2 
       (.I0(pla_last),
        .I1(dlut_last),
        .I2(iexp_last),
        .O(last_o_reg_0));
  (* OPT_MODIFIED = "PROPCONST" *) 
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,t_b,1'b0,1'b0,1'b0,1'b0,1'b0}),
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
        .R(last_o_reg_1));
  FDRE vld_b_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_a),
        .Q(vld_b),
        .R(last_o_reg_1));
  FDRE vld_c_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_b),
        .Q(vld_c),
        .R(last_o_reg_1));
  FDRE vld_d_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_c),
        .Q(vld_d),
        .R(last_o_reg_1));
  FDRE vld_e_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_d),
        .Q(vld_e),
        .R(last_o_reg_1));
  FDRE vld_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_e),
        .Q(pla_vld),
        .R(last_o_reg_1));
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
    .INIT(64'h536143DC208A08A2)) 
    \w_b[0]_i_4 
       (.I0(idx_a[5]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[3]),
        .I5(idx_a[4]),
        .O(\w_b[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hBE9230A876D54B87)) 
    \w_b[0]_i_5 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[3]),
        .I3(idx_a[0]),
        .I4(idx_a[2]),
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
    .INIT(32'hCA37AA0A)) 
    \w_b[0]_i_7 
       (.I0(idx_a[4]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[3]),
        .O(\w_b[0]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h8888B88888888888)) 
    \w_b[10]_i_2 
       (.I0(\w_b[10]_i_4_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[2]),
        .I3(idx_a[0]),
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
    .INIT(64'h5107800000000000)) 
    \w_b[10]_i_4 
       (.I0(idx_a[3]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[4]),
        .I5(idx_a[5]),
        .O(\w_b[10]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h4A2A220A080822AA)) 
    \w_b[10]_i_5 
       (.I0(idx_a[5]),
        .I1(idx_a[3]),
        .I2(idx_a[0]),
        .I3(idx_a[1]),
        .I4(idx_a[2]),
        .I5(idx_a[4]),
        .O(\w_b[10]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \w_b[10]_i_6 
       (.I0(idx_a[0]),
        .I1(idx_a[1]),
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
       (.I0(idx_a[0]),
        .I1(idx_a[2]),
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
       (.I0(idx_a[1]),
        .I1(idx_a[0]),
        .I2(idx_a[2]),
        .O(\w_b[12]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hEC982AA000000000)) 
    \w_b[12]_i_6 
       (.I0(idx_a[3]),
        .I1(idx_a[0]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[4]),
        .I5(idx_a[5]),
        .O(\w_b[12]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'h70)) 
    \w_b[12]_i_7 
       (.I0(idx_a[0]),
        .I1(idx_a[2]),
        .I2(idx_a[1]),
        .O(\w_b[12]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \w_b[13]_i_2 
       (.I0(idx_a[4]),
        .I1(\w_b[13]_i_4_n_0 ),
        .I2(idx_a[5]),
        .I3(\w_b_reg[15]_0 [1]),
        .I4(\w_b[13]_i_5_n_0 ),
        .O(\w_b[13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8F80808080808080)) 
    \w_b[13]_i_3 
       (.I0(\w_b[13]_i_6_n_0 ),
        .I1(idx_a[6]),
        .I2(\w_b_reg[15]_0 [1]),
        .I3(idx_a[3]),
        .I4(\w_b[13]_i_7_n_0 ),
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
  LUT3 #(
    .INIT(8'h80)) 
    \w_b[13]_i_5 
       (.I0(idx_a[2]),
        .I1(idx_a[1]),
        .I2(idx_a[3]),
        .O(\w_b[13]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8B5F800000000000)) 
    \w_b[13]_i_6 
       (.I0(idx_a[3]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[4]),
        .I5(idx_a[5]),
        .O(\w_b[13]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \w_b[13]_i_7 
       (.I0(idx_a[2]),
        .I1(idx_a[0]),
        .O(\w_b[13]_i_7_n_0 ));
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
       (.I0(idx_a[2]),
        .I1(idx_a[1]),
        .I2(idx_a[0]),
        .I3(idx_a[3]),
        .O(\w_b[15]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hBBBB8B88BB88BB88)) 
    \w_b[1]_i_2 
       (.I0(\w_b[1]_i_4_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[1]),
        .I3(idx_a[3]),
        .I4(idx_a[0]),
        .I5(idx_a[2]),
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
    .INIT(64'h0DEC8291B671B4F3)) 
    \w_b[1]_i_5 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[1]),
        .I3(idx_a[3]),
        .I4(idx_a[2]),
        .I5(idx_a[0]),
        .O(\w_b[1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h3629AA8000000000)) 
    \w_b[1]_i_6 
       (.I0(idx_a[3]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[4]),
        .I5(idx_a[5]),
        .O(\w_b[1]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h16400A28)) 
    \w_b[1]_i_7 
       (.I0(idx_a[4]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[3]),
        .O(\w_b[1]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h8BB8B8B8)) 
    \w_b[2]_i_2 
       (.I0(\w_b[2]_i_4_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[3]),
        .I3(idx_a[2]),
        .I4(idx_a[1]),
        .O(\w_b[2]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \w_b[2]_i_3 
       (.I0(\w_b[2]_i_5_n_0 ),
        .I1(idx_a[6]),
        .I2(\w_b[2]_i_6_n_0 ),
        .I3(\w_b_reg[15]_0 [1]),
        .I4(\w_b[2]_i_7_n_0 ),
        .O(\w_b[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0E464C8A8AA800A0)) 
    \w_b[2]_i_4 
       (.I0(idx_a[5]),
        .I1(idx_a[3]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
        .I5(idx_a[4]),
        .O(\w_b[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h8C73D6C4F4C7E567)) 
    \w_b[2]_i_5 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[3]),
        .I3(idx_a[1]),
        .I4(idx_a[2]),
        .I5(idx_a[0]),
        .O(\w_b[2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8A2222A000000000)) 
    \w_b[2]_i_6 
       (.I0(idx_a[4]),
        .I1(idx_a[3]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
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
    .INIT(64'h8BB888B888888888)) 
    \w_b[3]_i_2 
       (.I0(\w_b[3]_i_4_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[3]),
        .I3(idx_a[0]),
        .I4(idx_a[1]),
        .I5(idx_a[2]),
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
    .INIT(64'h5754A4E7E1931E0E)) 
    \w_b[3]_i_5 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[3]),
        .I3(idx_a[2]),
        .I4(idx_a[0]),
        .I5(idx_a[1]),
        .O(\w_b[3]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h2008888800000000)) 
    \w_b[3]_i_6 
       (.I0(idx_a[4]),
        .I1(idx_a[3]),
        .I2(idx_a[0]),
        .I3(idx_a[1]),
        .I4(idx_a[2]),
        .I5(idx_a[5]),
        .O(\w_b[3]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h0A600AA2)) 
    \w_b[3]_i_7 
       (.I0(idx_a[4]),
        .I1(idx_a[2]),
        .I2(idx_a[1]),
        .I3(idx_a[0]),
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
    .INIT(32'hC88A888A)) 
    \w_b[4]_i_3 
       (.I0(idx_a[4]),
        .I1(idx_a[2]),
        .I2(idx_a[1]),
        .I3(idx_a[0]),
        .I4(idx_a[3]),
        .O(\w_b[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hB8B888B888888888)) 
    \w_b[4]_i_4 
       (.I0(\w_b[4]_i_7_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[0]),
        .I5(idx_a[3]),
        .O(\w_b[4]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h379CA3553A490EE3)) 
    \w_b[4]_i_5 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[3]),
        .I3(idx_a[2]),
        .I4(idx_a[0]),
        .I5(idx_a[1]),
        .O(\w_b[4]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hE0)) 
    \w_b[4]_i_6 
       (.I0(idx_a[0]),
        .I1(idx_a[1]),
        .I2(idx_a[2]),
        .O(\w_b[4]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h402A802A2A28280A)) 
    \w_b[4]_i_7 
       (.I0(idx_a[5]),
        .I1(idx_a[3]),
        .I2(idx_a[0]),
        .I3(idx_a[1]),
        .I4(idx_a[2]),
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
    .INIT(64'hC36DD9B3CD2AA20E)) 
    \w_b[5]_i_2 
       (.I0(idx_a[5]),
        .I1(idx_a[4]),
        .I2(idx_a[3]),
        .I3(idx_a[0]),
        .I4(idx_a[1]),
        .I5(idx_a[2]),
        .O(\w_b[5]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB0A40000)) 
    \w_b[5]_i_3 
       (.I0(idx_a[1]),
        .I1(idx_a[0]),
        .I2(idx_a[2]),
        .I3(idx_a[3]),
        .I4(idx_a[4]),
        .O(\w_b[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8B88BB8B88888888)) 
    \w_b[5]_i_4 
       (.I0(\w_b[5]_i_5_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[1]),
        .I3(idx_a[0]),
        .I4(idx_a[2]),
        .I5(idx_a[3]),
        .O(\w_b[5]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h74D0D74E00000000)) 
    \w_b[5]_i_5 
       (.I0(idx_a[0]),
        .I1(idx_a[1]),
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
    .INIT(32'h98340000)) 
    \w_b[6]_i_3 
       (.I0(idx_a[0]),
        .I1(idx_a[1]),
        .I2(idx_a[2]),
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
    .INIT(32'h14980000)) 
    \w_b[7]_i_3 
       (.I0(idx_a[0]),
        .I1(idx_a[1]),
        .I2(idx_a[2]),
        .I3(idx_a[3]),
        .I4(idx_a[4]),
        .O(\w_b[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBBB8B88888888888)) 
    \w_b[7]_i_4 
       (.I0(\w_b[7]_i_5_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[0]),
        .I3(idx_a[1]),
        .I4(idx_a[2]),
        .I5(idx_a[3]),
        .O(\w_b[7]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h96BC738000000000)) 
    \w_b[7]_i_5 
       (.I0(idx_a[2]),
        .I1(idx_a[1]),
        .I2(idx_a[0]),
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
    .INIT(32'hC8080000)) 
    \w_b[8]_i_3 
       (.I0(idx_a[2]),
        .I1(idx_a[0]),
        .I2(idx_a[3]),
        .I3(idx_a[1]),
        .I4(idx_a[4]),
        .O(\w_b[8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBBB88B8888888888)) 
    \w_b[8]_i_4 
       (.I0(\w_b[8]_i_5_n_0 ),
        .I1(\w_b_reg[15]_0 [1]),
        .I2(idx_a[0]),
        .I3(idx_a[1]),
        .I4(idx_a[2]),
        .I5(idx_a[3]),
        .O(\w_b[8]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h1C832A2000000000)) 
    \w_b[8]_i_5 
       (.I0(idx_a[3]),
        .I1(idx_a[0]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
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
    .INIT(64'h04C466402A082280)) 
    \w_b[9]_i_2 
       (.I0(idx_a[5]),
        .I1(idx_a[3]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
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
        .I2(idx_a[0]),
        .I3(idx_a[1]),
        .I4(idx_a[2]),
        .I5(idx_a[3]),
        .O(\w_b[9]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hD7F2280000000000)) 
    \w_b[9]_i_5 
       (.I0(idx_a[3]),
        .I1(idx_a[1]),
        .I2(idx_a[0]),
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
  MUXF7 \w_b_reg[2]_i_1 
       (.I0(\w_b[2]_i_2_n_0 ),
        .I1(\w_b[2]_i_3_n_0 ),
        .O(rom_w[2]),
        .S(\w_b_reg[15]_0 [0]));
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
  (* \PinAttr:I2:HOLD_DETOUR  = "194" *) 
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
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
  (* \PinAttr:I0:HOLD_DETOUR  = "194" *) 
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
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
  (* \PinAttr:I2:HOLD_DETOUR  = "193" *) 
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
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
  (* \PinAttr:I0:HOLD_DETOUR  = "193" *) 
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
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
   (rst_n_0,
    zero1,
    O,
    CO,
    \rdata_reg[6] ,
    \max_q_reg[3] ,
    B,
    D,
    E,
    vld_o_reg,
    last_o_reg,
    mv0,
    \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ,
    \ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ,
    clk,
    zero_reg,
    d1,
    Q,
    S,
    \n_reg[12] ,
    \u_reg[11] ,
    \u_reg[8] ,
    DI,
    \u_reg[11]_0 ,
    zero1_reg,
    vld_a_reg,
    v1,
    l1,
    \b1_reg[16] ,
    \acc_reg[24] ,
    \b1_reg[16]_0 ,
    \acc_reg[24]_0 ,
    any_valid,
    iss_run,
    \FSM_onehot_state_reg[0] ,
    \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r_0 ,
    nat_e_vld,
    nat_e_last,
    \acc_reg[24]_1 ,
    \mv_reg[3] ,
    \ml_reg[3] ,
    \u_reg[12] ,
    \t_a_reg[5] ,
    rst_n,
    p_lo_reg_i_1_psdsp_n_alias,
    \<const1>_alias ,
    \<const0>_alias ,
    p_lo_reg_i_2_psdsp_n_alias,
    p_lo_reg_i_3_psdsp_n_alias,
    p_lo_reg_i_4_psdsp_n_alias,
    p_lo_reg_i_5_psdsp_n_alias,
    p_lo_reg_i_6_psdsp_n_alias,
    p_lo_reg_i_7_psdsp_n_alias,
    p_lo_reg_i_8_psdsp_n_alias,
    p_lo_reg_i_9_psdsp_n_alias,
    p_lo_reg_i_10_psdsp_n_alias,
    p_lo_reg_i_11_psdsp_n_alias,
    p_lo_reg_i_12_psdsp_n_alias,
    p_lo_reg_i_13_psdsp_n_alias,
    p_lo_reg_i_14_psdsp_n_alias,
    p_lo_reg_i_15_psdsp_n_alias,
    p_lo_reg_i_16_psdsp_n_alias,
    p_lo_reg_i_17_psdsp_n_alias);
  output rst_n_0;
  output zero1;
  output [2:0]O;
  output [0:0]CO;
  output [0:0]\rdata_reg[6] ;
  output \max_q_reg[3] ;
  output [16:0]B;
  output [24:0]D;
  output [0:0]E;
  output vld_o_reg;
  output last_o_reg;
  output mv0;
  output \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ;
  output \ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ;
  input clk;
  input zero_reg;
  input [0:0]d1;
  input [6:0]Q;
  input [3:0]S;
  input [3:0]\n_reg[12] ;
  input [6:0]\u_reg[11] ;
  input [3:0]\u_reg[8] ;
  input [0:0]DI;
  input [3:0]\u_reg[11]_0 ;
  input zero1_reg;
  input [1:0]vld_a_reg;
  input v1;
  input l1;
  input [16:0]\b1_reg[16] ;
  input [3:0]\acc_reg[24] ;
  input [16:0]\b1_reg[16]_0 ;
  input [24:0]\acc_reg[24]_0 ;
  input any_valid;
  input iss_run;
  input \FSM_onehot_state_reg[0] ;
  input \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r_0 ;
  input nat_e_vld;
  input nat_e_last;
  input [24:0]\acc_reg[24]_1 ;
  input \mv_reg[3] ;
  input \ml_reg[3] ;
  input [0:0]\u_reg[12] ;
  input [1:0]\t_a_reg[5] ;
  input rst_n;
  output p_lo_reg_i_1_psdsp_n_alias;
  input \<const1>_alias ;
  input \<const0>_alias ;
  output p_lo_reg_i_2_psdsp_n_alias;
  output p_lo_reg_i_3_psdsp_n_alias;
  output p_lo_reg_i_4_psdsp_n_alias;
  output p_lo_reg_i_5_psdsp_n_alias;
  output p_lo_reg_i_6_psdsp_n_alias;
  output p_lo_reg_i_7_psdsp_n_alias;
  output p_lo_reg_i_8_psdsp_n_alias;
  output p_lo_reg_i_9_psdsp_n_alias;
  output p_lo_reg_i_10_psdsp_n_alias;
  output p_lo_reg_i_11_psdsp_n_alias;
  output p_lo_reg_i_12_psdsp_n_alias;
  output p_lo_reg_i_13_psdsp_n_alias;
  output p_lo_reg_i_14_psdsp_n_alias;
  output p_lo_reg_i_15_psdsp_n_alias;
  output p_lo_reg_i_16_psdsp_n_alias;
  output p_lo_reg_i_17_psdsp_n_alias;

  wire \<const0>_alias ;
  wire \<const1>_alias ;
  wire [16:0]B;
  wire [0:0]CO;
  wire [24:0]D;
  wire [0:0]DI;
  wire [0:0]E;
  wire \FSM_onehot_state_reg[0] ;
  wire [2:0]O;
  wire [6:0]Q;
  wire [3:0]S;
  wire [3:0]\acc_reg[24] ;
  wire [24:0]\acc_reg[24]_0 ;
  wire [24:0]\acc_reg[24]_1 ;
  wire any_valid;
  wire [16:0]\b1_reg[16] ;
  wire [16:0]\b1_reg[16]_0 ;
  wire clk;
  wire [0:0]d1;
  wire [4:0]d9;
  wire dlut_last;
  wire \g_dlut.u_dlut_n_19 ;
  wire \g_dlut.u_dlut_n_20 ;
  wire \g_dlut.u_dlut_n_21 ;
  wire \g_dlut.u_dlut_n_22 ;
  wire \g_dlut.u_dlut_n_23 ;
  wire \g_dlut.u_dlut_n_24 ;
  wire \g_dlut.u_dlut_n_25 ;
  wire \g_dlut.u_dlut_n_26 ;
  wire \g_dlut.u_dlut_n_27 ;
  wire \g_dlut.u_dlut_n_28 ;
  wire \g_dlut.u_dlut_n_29 ;
  wire \g_dlut.u_dlut_n_30 ;
  wire \g_dlut.u_dlut_n_31 ;
  wire \g_dlut.u_dlut_n_32 ;
  wire \g_dlut.u_dlut_n_33 ;
  wire \g_dlut.u_dlut_n_34 ;
  wire \g_dlut.u_dlut_n_35 ;
  wire \g_iexp.u_iexp_n_0 ;
  wire \g_iexp.u_iexp_n_10 ;
  wire \g_iexp.u_iexp_n_61 ;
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
  wire \g_sub.u_sub_n_17 ;
  wire \g_sub.u_sub_n_18 ;
  wire \g_sub.u_sub_n_31 ;
  wire \g_sub.u_sub_n_34 ;
  wire \g_sub.u_sub_n_35 ;
  wire \g_sub.u_sub_n_36 ;
  wire \g_sub.u_sub_n_37 ;
  wire \g_sub.u_sub_n_38 ;
  wire \g_sub.u_sub_n_39 ;
  wire ge1b;
  wire hh_40;
  wire idx_a0;
  wire [6:0]idx_c;
  wire [16:0]iexp_e;
  wire iexp_last;
  wire iexp_vld;
  wire iss_run;
  wire l1;
  wire l_70;
  wire last_10;
  wire last_a0;
  wire last_o_reg;
  wire ls_80;
  wire \max_q_reg[3] ;
  wire \ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ;
  wire \ml_reg[3] ;
  wire mv0;
  wire \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ;
  wire \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r_0 ;
  wire \mv_reg[3] ;
  wire [3:0]\n_reg[12] ;
  wire nat_e_last;
  wire nat_e_vld;
  wire p_lo_reg_i_10_psdsp_n_alias;
  wire p_lo_reg_i_11_psdsp_n_alias;
  wire p_lo_reg_i_12_psdsp_n_alias;
  wire p_lo_reg_i_13_psdsp_n_alias;
  wire p_lo_reg_i_14_psdsp_n_alias;
  wire p_lo_reg_i_15_psdsp_n_alias;
  wire p_lo_reg_i_16_psdsp_n_alias;
  wire p_lo_reg_i_17_psdsp_n_alias;
  wire p_lo_reg_i_1_psdsp_n_alias;
  wire p_lo_reg_i_2_psdsp_n_alias;
  wire p_lo_reg_i_3_psdsp_n_alias;
  wire p_lo_reg_i_4_psdsp_n_alias;
  wire p_lo_reg_i_5_psdsp_n_alias;
  wire p_lo_reg_i_6_psdsp_n_alias;
  wire p_lo_reg_i_7_psdsp_n_alias;
  wire p_lo_reg_i_8_psdsp_n_alias;
  wire p_lo_reg_i_9_psdsp_n_alias;
  wire pla_vld;
  wire pwropt;
  wire [0:0]\rdata_reg[6] ;
  wire rem_10;
  wire rem_20;
  wire rst_n;
  wire rst_n_0;
  wire sc_vld;
  wire sc_zero;
  wire sq_50;
  wire t1_60;
  wire [1:0]\t_a_reg[5] ;
  wire [8:5]t_c;
  wire u_30;
  wire [6:0]\u_reg[11] ;
  wire [3:0]\u_reg[11]_0 ;
  wire [0:0]\u_reg[12] ;
  wire [3:0]\u_reg[8] ;
  wire v1;
  wire vld_1;
  wire vld_2;
  wire vld_3;
  wire vld_4;
  wire vld_5;
  wire vld_6;
  wire vld_7;
  wire [1:0]vld_a_reg;
  wire vld_i00_out;
  wire vld_i03_out;
  wire vld_o_reg;
  wire zero1;
  wire zero1_reg;
  wire zero_1;
  wire zero_1_i_1_n_0;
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
  wire zero_a;
  wire zero_reg;

  LUT1 #(
    .INIT(2'h1)) 
    busy_i_1
       (.I0(rst_n),
        .O(rst_n_0));
  softmax_exp_lut \g_dlut.u_dlut 
       (.\<const0>_alias (\<const0>_alias ),
        .\<const1>_alias (\<const1>_alias ),
        .B(B),
        .D({O[1:0],d9}),
        .E(E),
        .\FSM_onehot_state_reg[0] (\acc_reg[24] [2:0]),
        .\FSM_onehot_state_reg[0]_0 (\FSM_onehot_state_reg[0] ),
        .\FSM_onehot_state_reg[0]_1 (last_o_reg),
        .\b1_reg[0] (\g_pla.u_pla_n_16 ),
        .\b1_reg[0]_0 (\g_iexp.u_iexp_n_61 ),
        .\b1_reg[10] (\g_pla.u_pla_n_6 ),
        .\b1_reg[11] (\g_pla.u_pla_n_5 ),
        .\b1_reg[12] (\g_pla.u_pla_n_4 ),
        .\b1_reg[13] (\g_pla.u_pla_n_3 ),
        .\b1_reg[14] (\g_pla.u_pla_n_2 ),
        .\b1_reg[15] (\g_pla.u_pla_n_1 ),
        .\b1_reg[16] (vld_a_reg),
        .\b1_reg[16]_0 (\b1_reg[16] ),
        .\b1_reg[16]_1 (\b1_reg[16]_0 ),
        .\b1_reg[16]_2 (\g_pla.u_pla_n_18 ),
        .\b1_reg[1] (\g_pla.u_pla_n_15 ),
        .\b1_reg[2] (\g_pla.u_pla_n_14 ),
        .\b1_reg[3] (\g_pla.u_pla_n_13 ),
        .\b1_reg[4] (\g_pla.u_pla_n_12 ),
        .\b1_reg[5] (\g_pla.u_pla_n_11 ),
        .\b1_reg[6] (\g_pla.u_pla_n_10 ),
        .\b1_reg[7] (\g_pla.u_pla_n_9 ),
        .\b1_reg[8] (\g_pla.u_pla_n_8 ),
        .\b1_reg[9] (\g_pla.u_pla_n_7 ),
        .clk(clk),
        .d1(d1),
        .d1_reg_0(\g_dlut.u_dlut_n_19 ),
        .d1_reg_1(\g_dlut.u_dlut_n_20 ),
        .d1_reg_10(\g_dlut.u_dlut_n_29 ),
        .d1_reg_11(\g_dlut.u_dlut_n_30 ),
        .d1_reg_12(\g_dlut.u_dlut_n_31 ),
        .d1_reg_13(\g_dlut.u_dlut_n_32 ),
        .d1_reg_14(\g_dlut.u_dlut_n_33 ),
        .d1_reg_15(\g_dlut.u_dlut_n_34 ),
        .d1_reg_16(\g_dlut.u_dlut_n_35 ),
        .d1_reg_2(\g_dlut.u_dlut_n_21 ),
        .d1_reg_3(\g_dlut.u_dlut_n_22 ),
        .d1_reg_4(\g_dlut.u_dlut_n_23 ),
        .d1_reg_5(\g_dlut.u_dlut_n_24 ),
        .d1_reg_6(\g_dlut.u_dlut_n_25 ),
        .d1_reg_7(\g_dlut.u_dlut_n_26 ),
        .d1_reg_8(\g_dlut.u_dlut_n_27 ),
        .d1_reg_9(\g_dlut.u_dlut_n_28 ),
        .dlut_last(dlut_last),
        .iexp_e(iexp_e),
        .iss_run(iss_run),
        .l1(l1),
        .last_o_reg_0(rst_n_0),
        .mv0(mv0),
        .\mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r (\mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r_0 ),
        .nat_e_last(nat_e_last),
        .nat_e_vld(nat_e_vld),
        .p_lo_reg_i_10_psdsp_n_alias(p_lo_reg_i_10_psdsp_n_alias),
        .p_lo_reg_i_11_psdsp_n_alias(p_lo_reg_i_11_psdsp_n_alias),
        .p_lo_reg_i_12_psdsp_n_alias(p_lo_reg_i_12_psdsp_n_alias),
        .p_lo_reg_i_13_psdsp_n_alias(p_lo_reg_i_13_psdsp_n_alias),
        .p_lo_reg_i_14_psdsp_n_alias(p_lo_reg_i_14_psdsp_n_alias),
        .p_lo_reg_i_15_psdsp_n_alias(p_lo_reg_i_15_psdsp_n_alias),
        .p_lo_reg_i_16_psdsp_n_alias(p_lo_reg_i_16_psdsp_n_alias),
        .p_lo_reg_i_17_psdsp_n_alias(p_lo_reg_i_17_psdsp_n_alias),
        .p_lo_reg_i_1_psdsp_n_alias(p_lo_reg_i_1_psdsp_n_alias),
        .p_lo_reg_i_2_psdsp_n_alias(p_lo_reg_i_2_psdsp_n_alias),
        .p_lo_reg_i_3_psdsp_n_alias(p_lo_reg_i_3_psdsp_n_alias),
        .p_lo_reg_i_4_psdsp_n_alias(p_lo_reg_i_4_psdsp_n_alias),
        .p_lo_reg_i_5_psdsp_n_alias(p_lo_reg_i_5_psdsp_n_alias),
        .p_lo_reg_i_6_psdsp_n_alias(p_lo_reg_i_6_psdsp_n_alias),
        .p_lo_reg_i_7_psdsp_n_alias(p_lo_reg_i_7_psdsp_n_alias),
        .p_lo_reg_i_8_psdsp_n_alias(p_lo_reg_i_8_psdsp_n_alias),
        .p_lo_reg_i_9_psdsp_n_alias(p_lo_reg_i_9_psdsp_n_alias),
        .pla_vld(pla_vld),
        .pwropt(pwropt),
        .pwropt_1(rst_n),
        .v1(v1),
        .vld_o(iexp_vld),
        .vld_o_reg_0(vld_o_reg),
        .zero1(zero1),
        .zero1_reg_0(zero1_reg));
  softmax_exp_iexp \g_iexp.u_iexp 
       (.D(ge1b),
        .E(u_30),
        .\acc_reg[11]_i_2_0 (\g_dlut.u_dlut_n_27 ),
        .\acc_reg[11]_i_2_1 (\g_dlut.u_dlut_n_28 ),
        .\acc_reg[11]_i_2_2 (\g_dlut.u_dlut_n_29 ),
        .\acc_reg[11]_i_2_3 (\g_dlut.u_dlut_n_30 ),
        .\acc_reg[15]_i_2_0 (\g_dlut.u_dlut_n_31 ),
        .\acc_reg[15]_i_2_1 (\g_dlut.u_dlut_n_32 ),
        .\acc_reg[15]_i_2_2 (\g_dlut.u_dlut_n_33 ),
        .\acc_reg[15]_i_2_3 (\g_dlut.u_dlut_n_34 ),
        .\acc_reg[19]_i_2_0 (\b1_reg[16] ),
        .\acc_reg[19]_i_2_1 (\g_dlut.u_dlut_n_35 ),
        .\acc_reg[24] (\acc_reg[24]_0 ),
        .\acc_reg[24]_0 (vld_a_reg),
        .\acc_reg[24]_1 ({\acc_reg[24] [3],\acc_reg[24] [0]}),
        .\acc_reg[24]_2 (\acc_reg[24]_1 ),
        .\acc_reg[3]_i_2_0 (\g_dlut.u_dlut_n_19 ),
        .\acc_reg[3]_i_2_1 (\mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r_0 ),
        .\acc_reg[3]_i_2_2 (\g_dlut.u_dlut_n_20 ),
        .\acc_reg[3]_i_2_3 (\g_dlut.u_dlut_n_21 ),
        .\acc_reg[3]_i_2_4 (\g_dlut.u_dlut_n_22 ),
        .\acc_reg[7]_i_2_0 (\g_dlut.u_dlut_n_23 ),
        .\acc_reg[7]_i_2_1 (\g_dlut.u_dlut_n_24 ),
        .\acc_reg[7]_i_2_2 (\g_dlut.u_dlut_n_25 ),
        .\acc_reg[7]_i_2_3 (\g_dlut.u_dlut_n_26 ),
        .any_valid(any_valid),
        .clk(clk),
        .iexp_e(iexp_e),
        .iexp_last(iexp_last),
        .last_10(last_10),
        .last_5_reg_r_0(\g_iexp.u_iexp_n_0 ),
        .last_o_reg_0(rst_n_0),
        .ls_80(ls_80),
        .\ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r (\ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ),
        .\ml_reg[3] (\ml_reg[3] ),
        .\mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r (\mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ),
        .\mv_reg[3] (\mv_reg[3] ),
        .pwropt(pwropt),
        .rem_10(rem_10),
        .\rem_1_reg[10]_0 (\g_sub.u_sub_n_39 ),
        .\rem_1_reg[3]_0 (\g_sub.u_sub_n_18 ),
        .\rem_1_reg[4]_0 (\g_iexp.u_iexp_n_10 ),
        .\rem_1_reg[4]_1 (\g_sub.u_sub_n_31 ),
        .\rem_1_reg[5]_0 (\g_sub.u_sub_n_34 ),
        .\rem_1_reg[6]_0 (\g_sub.u_sub_n_35 ),
        .\rem_1_reg[7]_0 (\g_sub.u_sub_n_36 ),
        .\rem_1_reg[8]_0 (\g_sub.u_sub_n_37 ),
        .\rem_1_reg[9]_0 (\g_sub.u_sub_n_38 ),
        .\rem_2_reg[8]_0 (rem_20),
        .\s20_reg[28] (D),
        .vld_1(vld_1),
        .vld_2(vld_2),
        .vld_3(vld_3),
        .vld_4(vld_4),
        .vld_5(vld_5),
        .vld_6(vld_6),
        .vld_7(vld_7),
        .vld_i00_out(vld_i00_out),
        .vld_o(iexp_vld),
        .vld_o_reg_0(\g_iexp.u_iexp_n_61 ),
        .\z_4_reg[4]_0 (hh_40),
        .\z_5_reg[4]_0 (sq_50),
        .\z_6_reg[4]_0 (t1_60),
        .\z_7_reg[4]_0 (l_70),
        .zero_1(zero_1),
        .zero_1_reg_0(zero_1_i_1_n_0),
        .zero_2(zero_2),
        .zero_2_reg_0(zero_2_i_1_n_0),
        .zero_3(zero_3),
        .zero_3_reg_0(zero_3_i_1_n_0),
        .zero_4(zero_4),
        .zero_4_reg_0(zero_4_i_1_n_0),
        .zero_5(zero_5),
        .zero_5_reg_0(zero_5_i_1_n_0),
        .zero_6(zero_6),
        .zero_6_reg_0(zero_6_i_1_n_0),
        .zero_7(zero_7),
        .zero_7_reg_0(zero_7_i_1_n_0),
        .zero_8(zero_8),
        .zero_8_reg_0(zero_8_i_1_n_0));
  softmax_exp_pla \g_pla.u_pla 
       (.D(t_c),
        .E(idx_a0),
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
        .last_o_reg_0(last_o_reg),
        .last_o_reg_1(rst_n_0),
        .last_o_reg_2(\g_iexp.u_iexp_n_0 ),
        .pla_vld(pla_vld),
        .vld_i03_out(vld_i03_out),
        .\w_b_reg[15]_0 (\t_a_reg[5] ),
        .zero_a(zero_a),
        .zero_a_reg_0(\g_sub.u_sub_n_17 ));
  softmax_sub_clamp \g_sub.u_sub 
       (.CO(CO),
        .D({O,d9}),
        .DI(DI),
        .E(idx_a0),
        .Q(Q),
        .S(S),
        .clk(clk),
        .\h_q_reg[1] (idx_c),
        .\h_q_reg[1]_0 (t_c),
        .l1(l1),
        .last_10(last_10),
        .last_a0(last_a0),
        .last_o_reg_0(rst_n_0),
        .\max_q_reg[3] (\max_q_reg[3] ),
        .\n_reg[10]_0 (\g_sub.u_sub_n_39 ),
        .\n_reg[12]_0 (\g_sub.u_sub_n_18 ),
        .\n_reg[12]_1 (ge1b),
        .\n_reg[12]_2 (\n_reg[12] ),
        .\n_reg[5]_0 (\g_sub.u_sub_n_34 ),
        .\n_reg[5]_1 (\g_sub.u_sub_n_35 ),
        .\n_reg[7]_0 (\g_sub.u_sub_n_36 ),
        .\n_reg[8]_0 (\g_sub.u_sub_n_37 ),
        .\n_reg[9]_0 (\g_sub.u_sub_n_38 ),
        .\rdata_reg[6] (\rdata_reg[6] ),
        .rem_10(rem_10),
        .\rem_1_reg[4] (\g_sub.u_sub_n_31 ),
        .\rem_1_reg[4]_0 (\g_iexp.u_iexp_n_10 ),
        .sc_vld(sc_vld),
        .sc_zero(sc_zero),
        .\t_a_reg[5] (\t_a_reg[5] ),
        .\u_reg[11]_0 (\u_reg[11] ),
        .\u_reg[11]_1 (\u_reg[11]_0 ),
        .\u_reg[12]_0 (\u_reg[12] ),
        .\u_reg[8]_0 (\u_reg[8] ),
        .v1(v1),
        .vld_a_reg(vld_a_reg),
        .vld_i00_out(vld_i00_out),
        .vld_i03_out(vld_i03_out),
        .zero_a(zero_a),
        .zero_reg_0(\g_sub.u_sub_n_17 ),
        .zero_reg_1(zero_reg));
  LUT2 #(
    .INIT(4'h2)) 
    ovf_8_i_1
       (.I0(vld_7),
        .I1(zero_7),
        .O(ls_80));
  LUT2 #(
    .INIT(4'h2)) 
    \rem_2[8]_i_1 
       (.I0(vld_1),
        .I1(zero_1),
        .O(rem_20));
  LUT2 #(
    .INIT(4'h2)) 
    \z_3[4]_i_1 
       (.I0(vld_2),
        .I1(zero_2),
        .O(u_30));
  LUT2 #(
    .INIT(4'h2)) 
    \z_4[4]_i_1 
       (.I0(vld_3),
        .I1(zero_3),
        .O(hh_40));
  LUT2 #(
    .INIT(4'h2)) 
    \z_5[4]_i_1 
       (.I0(vld_4),
        .I1(zero_4),
        .O(sq_50));
  LUT2 #(
    .INIT(4'h2)) 
    \z_6[4]_i_1 
       (.I0(vld_5),
        .I1(zero_5),
        .O(t1_60));
  (* \PinAttr:I1:HOLD_DETOUR  = "192" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \z_7[4]_i_1 
       (.I0(vld_6),
        .I1(zero_6),
        .O(l_70));
  LUT5 #(
    .INIT(32'hFFBF0080)) 
    zero_1_i_1
       (.I0(sc_zero),
        .I1(sc_vld),
        .I2(vld_a_reg[0]),
        .I3(vld_a_reg[1]),
        .I4(zero_1),
        .O(zero_1_i_1_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    zero_2_i_1
       (.I0(zero_1),
        .I1(vld_1),
        .I2(zero_2),
        .O(zero_2_i_1_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    zero_3_i_1
       (.I0(zero_2),
        .I1(vld_2),
        .I2(zero_3),
        .O(zero_3_i_1_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    zero_4_i_1
       (.I0(zero_3),
        .I1(vld_3),
        .I2(zero_4),
        .O(zero_4_i_1_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    zero_5_i_1
       (.I0(zero_4),
        .I1(vld_4),
        .I2(zero_5),
        .O(zero_5_i_1_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    zero_6_i_1
       (.I0(zero_5),
        .I1(vld_5),
        .I2(zero_6),
        .O(zero_6_i_1_n_0));
  (* \PinAttr:I0:HOLD_DETOUR  = "192" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    zero_7_i_1
       (.I0(zero_6),
        .I1(vld_6),
        .I2(zero_7),
        .O(zero_7_i_1_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    zero_8_i_1
       (.I0(zero_7),
        .I1(vld_7),
        .I2(zero_8),
        .O(zero_8_i_1_n_0));
endmodule

module softmax_in_buf
   (\rdata_reg[8]_0 ,
    rdata,
    DI,
    \rdata_reg[6]_0 ,
    E,
    rom_addr,
    \rdata_reg[6]_1 ,
    ADDRARDADDR,
    \rdata_reg[2]_0 ,
    \rdata_reg[1]_0 ,
    \rdata_reg[3]_0 ,
    D,
    \rdata_reg[8]_1 ,
    \rdata_reg[7]_0 ,
    \rdata_reg[3]_1 ,
    zero_reg,
    any_valid,
    Q,
    mem_reg_192_255_6_8_0,
    \rdata_reg[8]_2 ,
    rom_mf_q_reg,
    s_axis_tdata,
    rom_mf_q_reg_0,
    out_sel_q,
    CO,
    v1,
    out_m0_reg,
    out_m0,
    mem_reg_192_255_6_8_1,
    s_axis_tvalid,
    \u_reg[11] ,
    clk,
    \rdata_reg[0]_0 ,
    s_axis_tuser);
  output \rdata_reg[8]_0 ;
  output [8:0]rdata;
  output [0:0]DI;
  output [0:0]\rdata_reg[6]_0 ;
  output [0:0]E;
  output [7:0]rom_addr;
  output \rdata_reg[6]_1 ;
  output [4:0]ADDRARDADDR;
  output \rdata_reg[2]_0 ;
  output \rdata_reg[1]_0 ;
  output \rdata_reg[3]_0 ;
  output [0:0]D;
  output \rdata_reg[8]_1 ;
  output [3:0]\rdata_reg[7]_0 ;
  output [3:0]\rdata_reg[3]_1 ;
  input [0:0]zero_reg;
  input any_valid;
  input [0:0]Q;
  input [2:0]mem_reg_192_255_6_8_0;
  input \rdata_reg[8]_2 ;
  input rom_mf_q_reg;
  input [7:0]s_axis_tdata;
  input rom_mf_q_reg_0;
  input out_sel_q;
  input [0:0]CO;
  input v1;
  input [1:0]out_m0_reg;
  input out_m0;
  input [7:0]mem_reg_192_255_6_8_1;
  input s_axis_tvalid;
  input [7:0]\u_reg[11] ;
  input clk;
  input [7:0]\rdata_reg[0]_0 ;
  input s_axis_tuser;

  wire [4:0]ADDRARDADDR;
  wire [0:0]CO;
  wire [0:0]D;
  wire [0:0]DI;
  wire [0:0]E;
  wire [0:0]Q;
  wire any_valid;
  wire clk;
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
  wire mem_reg_192_255_3_5_n_0;
  wire mem_reg_192_255_3_5_n_1;
  wire mem_reg_192_255_3_5_n_2;
  wire [2:0]mem_reg_192_255_6_8_0;
  wire [7:0]mem_reg_192_255_6_8_1;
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
  wire [1:0]out_m0_reg;
  wire out_sel_q;
  wire [8:0]rdata;
  wire [8:0]rdata0;
  wire [7:0]\rdata_reg[0]_0 ;
  wire \rdata_reg[1]_0 ;
  wire \rdata_reg[2]_0 ;
  wire \rdata_reg[3]_0 ;
  wire [3:0]\rdata_reg[3]_1 ;
  wire [0:0]\rdata_reg[6]_0 ;
  wire \rdata_reg[6]_1 ;
  wire [3:0]\rdata_reg[7]_0 ;
  wire \rdata_reg[8]_0 ;
  wire \rdata_reg[8]_1 ;
  wire \rdata_reg[8]_2 ;
  wire [7:0]rom_addr;
  wire rom_mf_q_reg;
  wire rom_mf_q_reg_0;
  wire [7:0]s_axis_tdata;
  wire s_axis_tuser;
  wire s_axis_tvalid;
  wire [7:0]\u_reg[11] ;
  wire v1;
  wire [0:0]zero_reg;
  wire zero_reg_i_2_n_3;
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
        .ADDRD(mem_reg_192_255_6_8_1[5:0]),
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
       (.I0(mem_reg_192_255_6_8_1[6]),
        .I1(mem_reg_192_255_6_8_1[7]),
        .I2(s_axis_tvalid),
        .I3(mem_reg_192_255_6_8_0[2]),
        .O(mem_reg_0_63_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2304" *) 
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
        .ADDRD(mem_reg_192_255_6_8_1[5:0]),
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
  (* RTL_RAM_NAME = "softmax_top/u_in_buf/mem_reg" *) 
  (* RTL_RAM_STYLE = "distributed" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "8" *) 
  RAM64M mem_reg_0_63_6_8
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_6_8_1[5:0]),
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
        .ADDRD(mem_reg_192_255_6_8_1[5:0]),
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
       (.I0(mem_reg_192_255_6_8_1[6]),
        .I1(mem_reg_192_255_6_8_1[7]),
        .I2(mem_reg_192_255_6_8_0[2]),
        .I3(s_axis_tvalid),
        .O(mem_reg_128_191_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2304" *) 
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
        .ADDRD(mem_reg_192_255_6_8_1[5:0]),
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
  (* RTL_RAM_NAME = "softmax_top/u_in_buf/mem_reg" *) 
  (* RTL_RAM_STYLE = "distributed" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "128" *) 
  (* ram_addr_end = "191" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "8" *) 
  RAM64M mem_reg_128_191_6_8
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_6_8_1[5:0]),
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
        .ADDRD(mem_reg_192_255_6_8_1[5:0]),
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
       (.I0(mem_reg_192_255_6_8_1[6]),
        .I1(mem_reg_192_255_6_8_1[7]),
        .I2(s_axis_tvalid),
        .I3(mem_reg_192_255_6_8_0[2]),
        .O(mem_reg_192_255_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2304" *) 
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
        .ADDRD(mem_reg_192_255_6_8_1[5:0]),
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
  (* RTL_RAM_NAME = "softmax_top/u_in_buf/mem_reg" *) 
  (* RTL_RAM_STYLE = "distributed" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "192" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "8" *) 
  RAM64M mem_reg_192_255_6_8
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_6_8_1[5:0]),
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
        .ADDRD(mem_reg_192_255_6_8_1[5:0]),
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
       (.I0(mem_reg_192_255_6_8_1[7]),
        .I1(mem_reg_192_255_6_8_1[6]),
        .I2(mem_reg_192_255_6_8_0[2]),
        .I3(s_axis_tvalid),
        .O(mem_reg_64_127_0_2_i_1_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "2304" *) 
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
        .ADDRD(mem_reg_192_255_6_8_1[5:0]),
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
  (* RTL_RAM_NAME = "softmax_top/u_in_buf/mem_reg" *) 
  (* RTL_RAM_STYLE = "distributed" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "64" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "8" *) 
  RAM64M mem_reg_64_127_6_8
       (.ADDRA(\rdata_reg[0]_0 [5:0]),
        .ADDRB(\rdata_reg[0]_0 [5:0]),
        .ADDRC(\rdata_reg[0]_0 [5:0]),
        .ADDRD(mem_reg_192_255_6_8_1[5:0]),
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
       (.I0(rdata[8]),
        .I1(any_valid),
        .I2(v1),
        .I3(out_m0_reg[1]),
        .I4(out_m0_reg[0]),
        .I5(out_m0),
        .O(\rdata_reg[8]_1 ));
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
  FDRE \rdata_reg[8] 
       (.C(clk),
        .CE(E),
        .D(rdata0[8]),
        .Q(rdata[8]),
        .R(1'b0));
  LUT3 #(
    .INIT(8'hB8)) 
    \rom_k_q[3]_i_4 
       (.I0(rdata[2]),
        .I1(rom_mf_q_reg_0),
        .I2(s_axis_tdata[2]),
        .O(rom_addr[2]));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rom_k_q[3]_i_7 
       (.I0(rdata[6]),
        .I1(rom_mf_q_reg),
        .I2(s_axis_tdata[6]),
        .O(\rdata_reg[6]_1 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rom_k_q[3]_i_8 
       (.I0(rdata[1]),
        .I1(rom_mf_q_reg_0),
        .I2(s_axis_tdata[1]),
        .O(rom_addr[1]));
  LUT3 #(
    .INIT(8'hB8)) 
    \rom_k_q[4]_i_2 
       (.I0(rdata[3]),
        .I1(rom_mf_q_reg_0),
        .I2(s_axis_tdata[3]),
        .O(rom_addr[3]));
  LUT3 #(
    .INIT(8'hB8)) 
    \rom_k_q[4]_i_4 
       (.I0(rdata[6]),
        .I1(rom_mf_q_reg),
        .I2(s_axis_tdata[6]),
        .O(rom_addr[6]));
  LUT3 #(
    .INIT(8'hB8)) 
    \rom_k_q[4]_i_5 
       (.I0(rdata[7]),
        .I1(rom_mf_q_reg),
        .I2(s_axis_tdata[7]),
        .O(rom_addr[7]));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rom_k_q[4]_i_6 
       (.I0(rdata[1]),
        .I1(out_sel_q),
        .I2(s_axis_tdata[1]),
        .O(\rdata_reg[1]_0 ));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rom_k_q[4]_i_7 
       (.I0(rdata[2]),
        .I1(rom_mf_q_reg),
        .I2(s_axis_tdata[2]),
        .O(\rdata_reg[2]_0 ));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rom_k_q[4]_i_8 
       (.I0(rdata[3]),
        .I1(out_sel_q),
        .I2(s_axis_tdata[3]),
        .O(\rdata_reg[3]_0 ));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rom_k_q[5]_i_2 
       (.I0(rdata[7]),
        .I1(out_sel_q),
        .I2(s_axis_tdata[7]),
        .O(D));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    rom_mf_q_reg_i_1
       (.I0(rdata[7]),
        .I1(out_sel_q),
        .I2(s_axis_tdata[7]),
        .O(ADDRARDADDR[4]));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    rom_mf_q_reg_i_2
       (.I0(rdata[6]),
        .I1(rom_mf_q_reg),
        .I2(s_axis_tdata[6]),
        .O(ADDRARDADDR[3]));
  LUT3 #(
    .INIT(8'hB8)) 
    rom_mf_q_reg_i_3
       (.I0(rdata[5]),
        .I1(rom_mf_q_reg_0),
        .I2(s_axis_tdata[5]),
        .O(rom_addr[5]));
  LUT3 #(
    .INIT(8'hB8)) 
    rom_mf_q_reg_i_4
       (.I0(rdata[4]),
        .I1(rom_mf_q_reg_0),
        .I2(s_axis_tdata[4]),
        .O(rom_addr[4]));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    rom_mf_q_reg_i_5
       (.I0(rdata[3]),
        .I1(out_sel_q),
        .I2(s_axis_tdata[3]),
        .O(ADDRARDADDR[2]));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    rom_mf_q_reg_i_6
       (.I0(rdata[2]),
        .I1(rom_mf_q_reg),
        .I2(s_axis_tdata[2]),
        .O(ADDRARDADDR[1]));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    rom_mf_q_reg_i_7
       (.I0(rdata[1]),
        .I1(out_sel_q),
        .I2(s_axis_tdata[1]),
        .O(ADDRARDADDR[0]));
  LUT3 #(
    .INIT(8'hB8)) 
    rom_mf_q_reg_i_8
       (.I0(rdata[0]),
        .I1(rom_mf_q_reg_0),
        .I2(s_axis_tdata[0]),
        .O(rom_addr[0]));
  LUT1 #(
    .INIT(2'h1)) 
    s_carry__0_i_1
       (.I0(rdata[7]),
        .O(DI));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry__0_i_2
       (.I0(rdata[7]),
        .I1(\u_reg[11] [7]),
        .O(\rdata_reg[7]_0 [3]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry__0_i_3
       (.I0(rdata[6]),
        .I1(\u_reg[11] [6]),
        .O(\rdata_reg[7]_0 [2]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry__0_i_4
       (.I0(rdata[5]),
        .I1(\u_reg[11] [5]),
        .O(\rdata_reg[7]_0 [1]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry__0_i_5
       (.I0(rdata[4]),
        .I1(\u_reg[11] [4]),
        .O(\rdata_reg[7]_0 [0]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry_i_1
       (.I0(rdata[3]),
        .I1(\u_reg[11] [3]),
        .O(\rdata_reg[3]_1 [3]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry_i_2
       (.I0(rdata[2]),
        .I1(\u_reg[11] [2]),
        .O(\rdata_reg[3]_1 [2]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry_i_3
       (.I0(rdata[1]),
        .I1(\u_reg[11] [1]),
        .O(\rdata_reg[3]_1 [1]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry_i_4
       (.I0(rdata[0]),
        .I1(\u_reg[11] [0]),
        .O(\rdata_reg[3]_1 [0]));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \u[12]_i_1 
       (.I0(zero_reg),
        .O(\rdata_reg[6]_0 ));
  LUT4 #(
    .INIT(16'hF400)) 
    v1_i_1__0
       (.I0(Q),
        .I1(mem_reg_192_255_6_8_0[0]),
        .I2(mem_reg_192_255_6_8_0[1]),
        .I3(\rdata_reg[8]_2 ),
        .O(E));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT4 #(
    .INIT(16'h1FFF)) 
    zero_i_1
       (.I0(zero_reg),
        .I1(zero_reg_i_2_n_3),
        .I2(rdata[8]),
        .I3(any_valid),
        .O(\rdata_reg[8]_0 ));
  CARRY4 zero_reg_i_2
       (.CI(CO),
        .CO({NLW_zero_reg_i_2_CO_UNCONNECTED[3:1],zero_reg_i_2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_zero_reg_i_2_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,1'b1}));
endmodule

module softmax_max
   (d1,
    \max_q_reg[7]_0 ,
    \mode_full_q_reg[0] ,
    \max_q_reg[7]_1 ,
    S,
    O,
    d1_reg,
    Q,
    v1,
    rdata,
    any_valid,
    s_axis_tuser,
    s_axis_tvalid,
    \max_q_reg[0]_0 ,
    s_axis_tdata,
    zero1,
    clk);
  output [0:0]d1;
  output [7:0]\max_q_reg[7]_0 ;
  output \mode_full_q_reg[0] ;
  output [3:0]\max_q_reg[7]_1 ;
  output [3:0]S;
  input [2:0]O;
  input d1_reg;
  input [1:0]Q;
  input v1;
  input [8:0]rdata;
  input any_valid;
  input s_axis_tuser;
  input s_axis_tvalid;
  input [0:0]\max_q_reg[0]_0 ;
  input [7:0]s_axis_tdata;
  input zero1;
  input clk;

  wire [2:0]O;
  wire [1:0]Q;
  wire [3:0]S;
  wire any_valid;
  wire clk;
  wire [0:0]d1;
  wire d1_reg;
  wire d1_reg_i_2_n_0;
  wire \g_exp.u_exp/g_dlut.u_dlut/is_zero ;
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
  wire [0:0]\max_q_reg[0]_0 ;
  wire [7:0]\max_q_reg[7]_0 ;
  wire [3:0]\max_q_reg[7]_1 ;
  wire \mode_full_q_reg[0] ;
  wire [8:0]rdata;
  wire [7:0]s_axis_tdata;
  wire s_axis_tuser;
  wire s_axis_tvalid;
  wire v1;
  wire zero1;
  wire [2:0]NLW_max_q2_carry_CO_UNCONNECTED;
  wire [3:0]NLW_max_q2_carry_O_UNCONNECTED;

  LUT4 #(
    .INIT(16'h22A2)) 
    d1_reg_i_1
       (.I0(d1_reg_i_2_n_0),
        .I1(O[1]),
        .I2(d1_reg),
        .I3(O[0]),
        .O(d1));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    d1_reg_i_2
       (.I0(Q[1]),
        .I1(Q[0]),
        .I2(v1),
        .I3(O[2]),
        .I4(rdata[8]),
        .I5(any_valid),
        .O(d1_reg_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_carry__0_i_1
       (.I0(\max_q_reg[7]_0 [7]),
        .I1(rdata[7]),
        .O(\max_q_reg[7]_1 [3]));
  LUT2 #(
    .INIT(4'h9)) 
    d_carry__0_i_2
       (.I0(\max_q_reg[7]_0 [6]),
        .I1(rdata[6]),
        .O(\max_q_reg[7]_1 [2]));
  LUT2 #(
    .INIT(4'h9)) 
    d_carry__0_i_3
       (.I0(\max_q_reg[7]_0 [5]),
        .I1(rdata[5]),
        .O(\max_q_reg[7]_1 [1]));
  LUT2 #(
    .INIT(4'h9)) 
    d_carry__0_i_4
       (.I0(\max_q_reg[7]_0 [4]),
        .I1(rdata[4]),
        .O(\max_q_reg[7]_1 [0]));
  LUT2 #(
    .INIT(4'h9)) 
    d_carry_i_1
       (.I0(\max_q_reg[7]_0 [3]),
        .I1(rdata[3]),
        .O(S[3]));
  LUT2 #(
    .INIT(4'h9)) 
    d_carry_i_2
       (.I0(\max_q_reg[7]_0 [2]),
        .I1(rdata[2]),
        .O(S[2]));
  LUT2 #(
    .INIT(4'h9)) 
    d_carry_i_3
       (.I0(\max_q_reg[7]_0 [1]),
        .I1(rdata[1]),
        .O(S[1]));
  LUT2 #(
    .INIT(4'h9)) 
    d_carry_i_4
       (.I0(\max_q_reg[7]_0 [0]),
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
        .I1(\max_q_reg[7]_0 [6]),
        .I2(s_axis_tdata[7]),
        .I3(\max_q_reg[7]_0 [7]),
        .O(max_q2_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    max_q2_carry_i_2
       (.I0(s_axis_tdata[4]),
        .I1(\max_q_reg[7]_0 [4]),
        .I2(\max_q_reg[7]_0 [5]),
        .I3(s_axis_tdata[5]),
        .O(max_q2_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    max_q2_carry_i_3
       (.I0(s_axis_tdata[2]),
        .I1(\max_q_reg[7]_0 [2]),
        .I2(\max_q_reg[7]_0 [3]),
        .I3(s_axis_tdata[3]),
        .O(max_q2_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    max_q2_carry_i_4
       (.I0(s_axis_tdata[0]),
        .I1(\max_q_reg[7]_0 [0]),
        .I2(\max_q_reg[7]_0 [1]),
        .I3(s_axis_tdata[1]),
        .O(max_q2_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    max_q2_carry_i_5
       (.I0(\max_q_reg[7]_0 [6]),
        .I1(s_axis_tdata[6]),
        .I2(s_axis_tdata[7]),
        .I3(\max_q_reg[7]_0 [7]),
        .O(max_q2_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    max_q2_carry_i_6
       (.I0(\max_q_reg[7]_0 [4]),
        .I1(s_axis_tdata[4]),
        .I2(\max_q_reg[7]_0 [5]),
        .I3(s_axis_tdata[5]),
        .O(max_q2_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    max_q2_carry_i_7
       (.I0(\max_q_reg[7]_0 [2]),
        .I1(s_axis_tdata[2]),
        .I2(\max_q_reg[7]_0 [3]),
        .I3(s_axis_tdata[3]),
        .O(max_q2_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    max_q2_carry_i_8
       (.I0(\max_q_reg[7]_0 [0]),
        .I1(s_axis_tdata[0]),
        .I2(\max_q_reg[7]_0 [1]),
        .I3(s_axis_tdata[1]),
        .O(max_q2_carry_i_8_n_0));
  LUT5 #(
    .INIT(32'hB0000000)) 
    \max_q[7]_i_1 
       (.I0(max_q2_carry_n_0),
        .I1(any_valid),
        .I2(s_axis_tuser),
        .I3(s_axis_tvalid),
        .I4(\max_q_reg[0]_0 ),
        .O(\max_q[7]_i_1_n_0 ));
  FDRE \max_q_reg[0] 
       (.C(clk),
        .CE(\max_q[7]_i_1_n_0 ),
        .D(s_axis_tdata[0]),
        .Q(\max_q_reg[7]_0 [0]),
        .R(1'b0));
  FDRE \max_q_reg[1] 
       (.C(clk),
        .CE(\max_q[7]_i_1_n_0 ),
        .D(s_axis_tdata[1]),
        .Q(\max_q_reg[7]_0 [1]),
        .R(1'b0));
  FDRE \max_q_reg[2] 
       (.C(clk),
        .CE(\max_q[7]_i_1_n_0 ),
        .D(s_axis_tdata[2]),
        .Q(\max_q_reg[7]_0 [2]),
        .R(1'b0));
  FDRE \max_q_reg[3] 
       (.C(clk),
        .CE(\max_q[7]_i_1_n_0 ),
        .D(s_axis_tdata[3]),
        .Q(\max_q_reg[7]_0 [3]),
        .R(1'b0));
  FDRE \max_q_reg[4] 
       (.C(clk),
        .CE(\max_q[7]_i_1_n_0 ),
        .D(s_axis_tdata[4]),
        .Q(\max_q_reg[7]_0 [4]),
        .R(1'b0));
  FDRE \max_q_reg[5] 
       (.C(clk),
        .CE(\max_q[7]_i_1_n_0 ),
        .D(s_axis_tdata[5]),
        .Q(\max_q_reg[7]_0 [5]),
        .R(1'b0));
  FDRE \max_q_reg[6] 
       (.C(clk),
        .CE(\max_q[7]_i_1_n_0 ),
        .D(s_axis_tdata[6]),
        .Q(\max_q_reg[7]_0 [6]),
        .R(1'b0));
  FDRE \max_q_reg[7] 
       (.C(clk),
        .CE(\max_q[7]_i_1_n_0 ),
        .D(s_axis_tdata[7]),
        .Q(\max_q_reg[7]_0 [7]),
        .R(1'b0));
  LUT5 #(
    .INIT(32'hEFFF2000)) 
    zero1_i_1
       (.I0(\g_exp.u_exp/g_dlut.u_dlut/is_zero ),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(v1),
        .I4(zero1),
        .O(\mode_full_q_reg[0] ));
  LUT6 #(
    .INIT(64'hEFFFFFFFCFFFCFFF)) 
    zero1_i_2
       (.I0(O[0]),
        .I1(O[2]),
        .I2(rdata[8]),
        .I3(any_valid),
        .I4(d1_reg),
        .I5(O[1]),
        .O(\g_exp.u_exp/g_dlut.u_dlut/is_zero ));
endmodule

module softmax_mul25
   (p_hi_reg_0,
    SS,
    in6,
    Q,
    clk,
    B,
    out,
    p_hi_reg_1,
    \c1_reg[24]_0 ,
    mv,
    p_lo_reg_i_1_psdsp_n_alias,
    \<const1>_alias ,
    \<const0>_alias ,
    p_lo_reg_i_2_psdsp_n_alias,
    p_lo_reg_i_3_psdsp_n_alias,
    p_lo_reg_i_4_psdsp_n_alias,
    p_lo_reg_i_5_psdsp_n_alias,
    p_lo_reg_i_6_psdsp_n_alias,
    p_lo_reg_i_7_psdsp_n_alias,
    p_lo_reg_i_8_psdsp_n_alias,
    p_lo_reg_i_9_psdsp_n_alias,
    p_lo_reg_i_10_psdsp_n_alias,
    p_lo_reg_i_11_psdsp_n_alias,
    p_lo_reg_i_12_psdsp_n_alias,
    p_lo_reg_i_13_psdsp_n_alias,
    p_lo_reg_i_14_psdsp_n_alias,
    p_lo_reg_i_15_psdsp_n_alias,
    p_lo_reg_i_16_psdsp_n_alias,
    p_lo_reg_i_17_psdsp_n_alias);
  output [24:0]p_hi_reg_0;
  output [0:0]SS;
  output [23:0]in6;
  input [0:0]Q;
  input clk;
  input [16:0]B;
  input [23:0]out;
  input [7:0]p_hi_reg_1;
  input [7:0]\c1_reg[24]_0 ;
  input [0:0]mv;
  input p_lo_reg_i_1_psdsp_n_alias;
  output \<const1>_alias ;
  output \<const0>_alias ;
  input p_lo_reg_i_2_psdsp_n_alias;
  input p_lo_reg_i_3_psdsp_n_alias;
  input p_lo_reg_i_4_psdsp_n_alias;
  input p_lo_reg_i_5_psdsp_n_alias;
  input p_lo_reg_i_6_psdsp_n_alias;
  input p_lo_reg_i_7_psdsp_n_alias;
  input p_lo_reg_i_8_psdsp_n_alias;
  input p_lo_reg_i_9_psdsp_n_alias;
  input p_lo_reg_i_10_psdsp_n_alias;
  input p_lo_reg_i_11_psdsp_n_alias;
  input p_lo_reg_i_12_psdsp_n_alias;
  input p_lo_reg_i_13_psdsp_n_alias;
  input p_lo_reg_i_14_psdsp_n_alias;
  input p_lo_reg_i_15_psdsp_n_alias;
  input p_lo_reg_i_16_psdsp_n_alias;
  input p_lo_reg_i_17_psdsp_n_alias;

  wire \<const0> ;
  wire \<const1> ;
  wire [16:0]B;
  wire [0:0]Q;
  wire [0:0]SS;
  wire [16:0]b1;
  wire [31:17]c1;
  wire [7:0]\c1_reg[24]_0 ;
  wire clk;
  wire [23:0]in6;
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
  wire [0:0]mv;
  wire [23:0]out;
  wire [24:0]p_hi_reg_0;
  wire [7:0]p_hi_reg_1;
  wire p_lo_reg_i_10_psdsp_n_alias;
  wire p_lo_reg_i_11_psdsp_n_alias;
  wire p_lo_reg_i_12_psdsp_n_alias;
  wire p_lo_reg_i_13_psdsp_n_alias;
  wire p_lo_reg_i_14_psdsp_n_alias;
  wire p_lo_reg_i_15_psdsp_n_alias;
  wire p_lo_reg_i_16_psdsp_n_alias;
  wire p_lo_reg_i_17_psdsp_n_alias;
  wire p_lo_reg_i_1_psdsp_n_alias;
  wire p_lo_reg_i_2_psdsp_n_alias;
  wire p_lo_reg_i_3_psdsp_n_alias;
  wire p_lo_reg_i_4_psdsp_n_alias;
  wire p_lo_reg_i_5_psdsp_n_alias;
  wire p_lo_reg_i_6_psdsp_n_alias;
  wire p_lo_reg_i_7_psdsp_n_alias;
  wire p_lo_reg_i_8_psdsp_n_alias;
  wire p_lo_reg_i_9_psdsp_n_alias;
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
  wire sat_i_3_n_0;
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
        .S({p_hi_reg_0[17],\mul_b[24]_i_4_n_0 ,\mul_b[24]_i_5_n_0 ,\mul_b[24]_i_6_n_0 }));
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p_hi_reg_1}),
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
        .B({1'b0,p_lo_reg_i_1_psdsp_n_alias,p_lo_reg_i_2_psdsp_n_alias,p_lo_reg_i_3_psdsp_n_alias,p_lo_reg_i_4_psdsp_n_alias,p_lo_reg_i_5_psdsp_n_alias,p_lo_reg_i_6_psdsp_n_alias,p_lo_reg_i_7_psdsp_n_alias,p_lo_reg_i_8_psdsp_n_alias,p_lo_reg_i_9_psdsp_n_alias,p_lo_reg_i_10_psdsp_n_alias,p_lo_reg_i_11_psdsp_n_alias,p_lo_reg_i_12_psdsp_n_alias,p_lo_reg_i_13_psdsp_n_alias,p_lo_reg_i_14_psdsp_n_alias,p_lo_reg_i_15_psdsp_n_alias,p_lo_reg_i_16_psdsp_n_alias,p_lo_reg_i_17_psdsp_n_alias}),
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
        .CEB2(1'b0),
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
       (.I0(p_hi_reg_0[17]),
        .I1(p_hi_reg_0[20]),
        .I2(p_hi_reg_0[21]),
        .I3(p_hi_reg_0[19]),
        .I4(mv),
        .I5(p_hi_reg_0[18]),
        .O(sat_i_2_n_0));
  LUT6 #(
    .INIT(64'hFFFF0000FFFE0000)) 
    sat_i_3
       (.I0(p_hi_reg_0[22]),
        .I1(mul_p[48]),
        .I2(mul_p[49]),
        .I3(p_hi_reg_0[24]),
        .I4(mv),
        .I5(p_hi_reg_0[23]),
        .O(sat_i_3_n_0));
endmodule

module softmax_nat_rom
   (D,
    rom_addr,
    ADDRARDADDR,
    \rom_k_q_reg[3] ,
    \rom_k_q_reg[4] ,
    \rom_k_q_reg[3]_0 ,
    \rom_k_q_reg[3]_1 ,
    \rom_k_q_reg[4]_0 );
  output [4:0]D;
  input [4:0]rom_addr;
  input [2:0]ADDRARDADDR;
  input [0:0]\rom_k_q_reg[3] ;
  input \rom_k_q_reg[4] ;
  input \rom_k_q_reg[3]_0 ;
  input \rom_k_q_reg[3]_1 ;
  input \rom_k_q_reg[4]_0 ;

  wire [2:0]ADDRARDADDR;
  wire [4:0]D;
  wire [4:0]rom_addr;
  wire \rom_k_q[0]_i_4_n_0 ;
  wire \rom_k_q[0]_i_5_n_0 ;
  wire \rom_k_q[0]_i_6_n_0 ;
  wire \rom_k_q[0]_i_7_n_0 ;
  wire \rom_k_q[1]_i_4_n_0 ;
  wire \rom_k_q[1]_i_5_n_0 ;
  wire \rom_k_q[1]_i_6_n_0 ;
  wire \rom_k_q[1]_i_7_n_0 ;
  wire \rom_k_q[2]_i_4_n_0 ;
  wire \rom_k_q[2]_i_5_n_0 ;
  wire \rom_k_q[2]_i_6_n_0 ;
  wire \rom_k_q[2]_i_7_n_0 ;
  wire \rom_k_q[3]_i_2_n_0 ;
  wire \rom_k_q[3]_i_3_n_0 ;
  wire \rom_k_q[3]_i_5_n_0 ;
  wire \rom_k_q[3]_i_6_n_0 ;
  wire \rom_k_q[4]_i_3_n_0 ;
  wire \rom_k_q_reg[0]_i_2_n_0 ;
  wire \rom_k_q_reg[0]_i_3_n_0 ;
  wire \rom_k_q_reg[1]_i_2_n_0 ;
  wire \rom_k_q_reg[1]_i_3_n_0 ;
  wire \rom_k_q_reg[2]_i_2_n_0 ;
  wire \rom_k_q_reg[2]_i_3_n_0 ;
  wire [0:0]\rom_k_q_reg[3] ;
  wire \rom_k_q_reg[3]_0 ;
  wire \rom_k_q_reg[3]_1 ;
  wire \rom_k_q_reg[4] ;
  wire \rom_k_q_reg[4]_0 ;

  LUT6 #(
    .INIT(64'h8AA7551A5AAA6558)) 
    \rom_k_q[0]_i_4 
       (.I0(rom_addr[4]),
        .I1(ADDRARDADDR[0]),
        .I2(rom_addr[3]),
        .I3(rom_addr[2]),
        .I4(rom_addr[1]),
        .I5(rom_addr[0]),
        .O(\rom_k_q[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h5695A92B95B5A96A)) 
    \rom_k_q[0]_i_5 
       (.I0(rom_addr[4]),
        .I1(rom_addr[3]),
        .I2(rom_addr[2]),
        .I3(rom_addr[0]),
        .I4(rom_addr[1]),
        .I5(ADDRARDADDR[0]),
        .O(\rom_k_q[0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h2B6A6A5256569595)) 
    \rom_k_q[0]_i_6 
       (.I0(\rom_k_q_reg[3] ),
        .I1(\rom_k_q_reg[3]_0 ),
        .I2(\rom_k_q_reg[3]_1 ),
        .I3(ADDRARDADDR[0]),
        .I4(\rom_k_q_reg[4]_0 ),
        .I5(\rom_k_q_reg[4] ),
        .O(\rom_k_q[0]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h9955A29BBA5966AA)) 
    \rom_k_q[0]_i_7 
       (.I0(rom_addr[4]),
        .I1(rom_addr[3]),
        .I2(ADDRARDADDR[0]),
        .I3(rom_addr[2]),
        .I4(rom_addr[1]),
        .I5(rom_addr[0]),
        .O(\rom_k_q[0]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hFAFFA8AA00801500)) 
    \rom_k_q[1]_i_4 
       (.I0(rom_addr[4]),
        .I1(ADDRARDADDR[0]),
        .I2(rom_addr[0]),
        .I3(rom_addr[3]),
        .I4(rom_addr[1]),
        .I5(rom_addr[2]),
        .O(\rom_k_q[1]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hA22000044555DFDF)) 
    \rom_k_q[1]_i_5 
       (.I0(rom_addr[4]),
        .I1(rom_addr[3]),
        .I2(rom_addr[0]),
        .I3(ADDRARDADDR[0]),
        .I4(rom_addr[1]),
        .I5(rom_addr[2]),
        .O(\rom_k_q[1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h04FF55BB45FFDDAA)) 
    \rom_k_q[1]_i_6 
       (.I0(\rom_k_q_reg[3] ),
        .I1(\rom_k_q_reg[3]_0 ),
        .I2(ADDRARDADDR[0]),
        .I3(\rom_k_q_reg[3]_1 ),
        .I4(\rom_k_q_reg[4] ),
        .I5(\rom_k_q_reg[4]_0 ),
        .O(\rom_k_q[1]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFFFC3FFFC800CC80)) 
    \rom_k_q[1]_i_7 
       (.I0(ADDRARDADDR[0]),
        .I1(\rom_k_q_reg[3] ),
        .I2(rom_addr[0]),
        .I3(\rom_k_q_reg[4] ),
        .I4(\rom_k_q_reg[3]_0 ),
        .I5(\rom_k_q_reg[3]_1 ),
        .O(\rom_k_q[1]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFEEE00000000)) 
    \rom_k_q[2]_i_4 
       (.I0(\rom_k_q_reg[3] ),
        .I1(\rom_k_q_reg[3]_1 ),
        .I2(ADDRARDADDR[0]),
        .I3(\rom_k_q_reg[4]_0 ),
        .I4(\rom_k_q_reg[4] ),
        .I5(\rom_k_q_reg[3]_0 ),
        .O(\rom_k_q[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h3333333776EC66EC)) 
    \rom_k_q[2]_i_5 
       (.I0(rom_addr[4]),
        .I1(rom_addr[3]),
        .I2(rom_addr[0]),
        .I3(rom_addr[1]),
        .I4(ADDRARDADDR[0]),
        .I5(rom_addr[2]),
        .O(\rom_k_q[2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hC989819133333333)) 
    \rom_k_q[2]_i_6 
       (.I0(\rom_k_q_reg[3] ),
        .I1(\rom_k_q_reg[3]_0 ),
        .I2(\rom_k_q_reg[4] ),
        .I3(ADDRARDADDR[0]),
        .I4(\rom_k_q_reg[4]_0 ),
        .I5(\rom_k_q_reg[3]_1 ),
        .O(\rom_k_q[2]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF8000)) 
    \rom_k_q[2]_i_7 
       (.I0(\rom_k_q_reg[3]_1 ),
        .I1(\rom_k_q_reg[4] ),
        .I2(\rom_k_q_reg[4]_0 ),
        .I3(\rom_k_q_reg[3] ),
        .I4(\rom_k_q_reg[3]_0 ),
        .O(\rom_k_q[2]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hEE00F0FFFFFF0000)) 
    \rom_k_q[3]_i_2 
       (.I0(rom_addr[2]),
        .I1(rom_addr[1]),
        .I2(\rom_k_q[3]_i_5_n_0 ),
        .I3(ADDRARDADDR[1]),
        .I4(rom_addr[4]),
        .I5(rom_addr[3]),
        .O(\rom_k_q[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hCCCC3626)) 
    \rom_k_q[3]_i_3 
       (.I0(ADDRARDADDR[1]),
        .I1(\rom_k_q_reg[3] ),
        .I2(\rom_k_q_reg[3]_1 ),
        .I3(\rom_k_q[3]_i_6_n_0 ),
        .I4(\rom_k_q_reg[3]_0 ),
        .O(\rom_k_q[3]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h01FF)) 
    \rom_k_q[3]_i_5 
       (.I0(rom_addr[0]),
        .I1(ADDRARDADDR[0]),
        .I2(rom_addr[1]),
        .I3(rom_addr[2]),
        .O(\rom_k_q[3]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hC8)) 
    \rom_k_q[3]_i_6 
       (.I0(\rom_k_q_reg[4]_0 ),
        .I1(\rom_k_q_reg[4] ),
        .I2(ADDRARDADDR[0]),
        .O(\rom_k_q[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFCC88FCCC0000)) 
    \rom_k_q[4]_i_1 
       (.I0(rom_addr[2]),
        .I1(ADDRARDADDR[2]),
        .I2(\rom_k_q[4]_i_3_n_0 ),
        .I3(ADDRARDADDR[1]),
        .I4(rom_addr[3]),
        .I5(rom_addr[4]),
        .O(D[4]));
  LUT4 #(
    .INIT(16'hFE00)) 
    \rom_k_q[4]_i_3 
       (.I0(\rom_k_q_reg[4]_0 ),
        .I1(\rom_k_q_reg[4] ),
        .I2(ADDRARDADDR[0]),
        .I3(\rom_k_q_reg[3]_1 ),
        .O(\rom_k_q[4]_i_3_n_0 ));
  MUXF8 \rom_k_q_reg[0]_i_1 
       (.I0(\rom_k_q_reg[0]_i_2_n_0 ),
        .I1(\rom_k_q_reg[0]_i_3_n_0 ),
        .O(D[0]),
        .S(ADDRARDADDR[2]));
  MUXF7 \rom_k_q_reg[0]_i_2 
       (.I0(\rom_k_q[0]_i_4_n_0 ),
        .I1(\rom_k_q[0]_i_5_n_0 ),
        .O(\rom_k_q_reg[0]_i_2_n_0 ),
        .S(ADDRARDADDR[1]));
  MUXF7 \rom_k_q_reg[0]_i_3 
       (.I0(\rom_k_q[0]_i_6_n_0 ),
        .I1(\rom_k_q[0]_i_7_n_0 ),
        .O(\rom_k_q_reg[0]_i_3_n_0 ),
        .S(ADDRARDADDR[1]));
  MUXF8 \rom_k_q_reg[1]_i_1 
       (.I0(\rom_k_q_reg[1]_i_2_n_0 ),
        .I1(\rom_k_q_reg[1]_i_3_n_0 ),
        .O(D[1]),
        .S(ADDRARDADDR[2]));
  MUXF7 \rom_k_q_reg[1]_i_2 
       (.I0(\rom_k_q[1]_i_4_n_0 ),
        .I1(\rom_k_q[1]_i_5_n_0 ),
        .O(\rom_k_q_reg[1]_i_2_n_0 ),
        .S(ADDRARDADDR[1]));
  MUXF7 \rom_k_q_reg[1]_i_3 
       (.I0(\rom_k_q[1]_i_6_n_0 ),
        .I1(\rom_k_q[1]_i_7_n_0 ),
        .O(\rom_k_q_reg[1]_i_3_n_0 ),
        .S(ADDRARDADDR[1]));
  MUXF8 \rom_k_q_reg[2]_i_1 
       (.I0(\rom_k_q_reg[2]_i_2_n_0 ),
        .I1(\rom_k_q_reg[2]_i_3_n_0 ),
        .O(D[2]),
        .S(ADDRARDADDR[2]));
  MUXF7 \rom_k_q_reg[2]_i_2 
       (.I0(\rom_k_q[2]_i_4_n_0 ),
        .I1(\rom_k_q[2]_i_5_n_0 ),
        .O(\rom_k_q_reg[2]_i_2_n_0 ),
        .S(ADDRARDADDR[1]));
  MUXF7 \rom_k_q_reg[2]_i_3 
       (.I0(\rom_k_q[2]_i_6_n_0 ),
        .I1(\rom_k_q[2]_i_7_n_0 ),
        .O(\rom_k_q_reg[2]_i_3_n_0 ),
        .S(ADDRARDADDR[1]));
  MUXF7 \rom_k_q_reg[3]_i_1 
       (.I0(\rom_k_q[3]_i_2_n_0 ),
        .I1(\rom_k_q[3]_i_3_n_0 ),
        .O(D[3]),
        .S(ADDRARDADDR[2]));
endmodule

module softmax_online_nat
   (nat_e_vld,
    nat_e_last,
    out_sel_q,
    out_m0,
    out_sel_q_reg_rep_0,
    out_sel_q_reg_rep__0_0,
    p_2_out,
    \mode_full_q_reg[0] ,
    E,
    v_b_reg_0,
    wr_is_last_reg,
    \s20_reg[28]_0 ,
    \out_e_q_reg[16]_0 ,
    out_m0_reg_0,
    clk,
    ADDRARDADDR,
    Q,
    out_m0_reg_1,
    v1,
    l1,
    out_l0_reg_0,
    \acc_reg[0] ,
    \ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ,
    s_axis_tuser,
    s_axis_tvalid,
    \FSM_onehot_state_reg[0] ,
    wr_is_last,
    s_axis_tlast,
    any_valid,
    D,
    rom_addr,
    \rom_k_q_reg[4]_0 ,
    \rom_k_q_reg[3]_0 ,
    \rom_k_q_reg[3]_1 ,
    \rom_k_q_reg[4]_1 );
  output nat_e_vld;
  output nat_e_last;
  output out_sel_q;
  output out_m0;
  output out_sel_q_reg_rep_0;
  output out_sel_q_reg_rep__0_0;
  output [0:0]p_2_out;
  output \mode_full_q_reg[0] ;
  output [0:0]E;
  output v_b_reg_0;
  output [0:0]wr_is_last_reg;
  output [24:0]\s20_reg[28]_0 ;
  output [16:0]\out_e_q_reg[16]_0 ;
  input out_m0_reg_0;
  input clk;
  input [7:0]ADDRARDADDR;
  input [3:0]Q;
  input out_m0_reg_1;
  input v1;
  input l1;
  input [1:0]out_l0_reg_0;
  input \acc_reg[0] ;
  input \ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ;
  input s_axis_tuser;
  input s_axis_tvalid;
  input \FSM_onehot_state_reg[0] ;
  input wr_is_last;
  input s_axis_tlast;
  input any_valid;
  input [0:0]D;
  input [4:0]rom_addr;
  input \rom_k_q_reg[4]_0 ;
  input \rom_k_q_reg[3]_0 ;
  input \rom_k_q_reg[3]_1 ;
  input \rom_k_q_reg[4]_1 ;

  wire [7:0]ADDRARDADDR;
  wire [0:0]D;
  wire [0:0]E;
  wire \FSM_onehot_state_reg[0] ;
  wire [3:0]Q;
  wire \acc_reg[0] ;
  wire any_valid;
  wire clk;
  wire [4:0]dn70_out;
  wire [5:5]dn70_out__0;
  wire dn7_carry__0_i_1_n_0;
  wire dn7_carry__0_i_2_n_0;
  wire dn7_carry_i_1_n_0;
  wire dn7_carry_i_2_n_0;
  wire dn7_carry_i_3_n_0;
  wire dn7_carry_i_4_n_0;
  wire dn7_carry_n_0;
  wire [0:0]dn_b;
  wire \dn_b_reg_n_0_[0] ;
  wire \dn_b_reg_n_0_[1] ;
  wire \dn_b_reg_n_0_[2] ;
  wire \dn_b_reg_n_0_[3] ;
  wire \dn_b_reg_n_0_[4] ;
  wire dn_zero_b;
  wire dn_zero_b0;
  wire dn_zero_b_i_2_n_0;
  wire dn_zero_b_i_3_n_0;
  wire dn_zero_b_i_4_n_0;
  wire dn_zero_b_i_5_n_0;
  wire [0:0]ds_b;
  wire [4:0]ds_b2;
  wire \ds_b2_reg[0]_rep_n_0 ;
  wire \ds_b2_reg[1]_rep_n_0 ;
  wire \ds_b2_reg[2]_rep_n_0 ;
  wire \ds_b2_reg[3]_rep_n_0 ;
  wire \ds_b2_reg[4]_rep_n_0 ;
  wire \ds_b_reg_n_0_[0] ;
  wire \ds_b_reg_n_0_[1] ;
  wire \ds_b_reg_n_0_[2] ;
  wire \ds_b_reg_n_0_[3] ;
  wire \ds_b_reg_n_0_[4] ;
  wire ds_zero_b;
  wire ds_zero_b0;
  (* MAX_FANOUT = "16" *) (* RTL_MAX_FANOUT = "found" *) wire ds_zero_b2;
  (* MAX_FANOUT = "16" *) (* RTL_MAX_FANOUT = "found" *) wire ds_zero_b2_reg_rep_n_0;
  wire ds_zero_b_i_2_n_0;
  wire en0;
  wire first_a;
  wire first_a_i_1_n_0;
  wire [5:0]k_max;
  wire \k_max[5]_i_2_n_0 ;
  wire \k_max[5]_i_3_n_0 ;
  wire l1;
  wire [19:0]m_b;
  wire \ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ;
  wire \mode_full_q_reg[0] ;
  wire nat_e_last;
  wire nat_e_vld;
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
  wire [16:0]\out_e_q_reg[16]_0 ;
  wire [4:0]out_kdiff1;
  wire out_l0;
  wire out_l00;
  wire [1:0]out_l0_reg_0;
  wire out_l1;
  wire out_m0;
  wire out_m0_reg_0;
  wire out_m0_reg_1;
  wire [15:0]out_m16_1;
  wire out_sel_q;
  wire out_sel_q_reg_rep_0;
  wire out_sel_q_reg_rep__0_0;
  wire out_v0;
  wire out_v1;
  wire out_vld_i0;
  wire out_zero1;
  wire out_zero10;
  wire out_zero1_i_2_n_0;
  wire [0:0]p_2_out;
  wire [4:0]rom_addr;
  wire rom_k_q0;
  wire [5:0]rom_k_q_reg;
  wire \rom_k_q_reg[3]_0 ;
  wire \rom_k_q_reg[3]_1 ;
  wire \rom_k_q_reg[4]_0 ;
  wire \rom_k_q_reg[4]_1 ;
  wire [19:0]rom_mf_q_reg__0;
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
  wire [24:0]\s20_reg[28]_0 ;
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
  wire s_axis_tlast;
  wire s_axis_tuser;
  wire s_axis_tvalid;
  wire [28:21]s_sh;
  (* RTL_KEEP = "true" *) wire [28:0]s_st1;
  (* RTL_KEEP = "true" *) wire [28:0]s_st2;
  wire [0:0]t_b2;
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
  wire up7_carry__0_i_1_n_0;
  wire up7_carry__0_i_2_n_0;
  wire up7_carry_i_1_n_0;
  wire up7_carry_i_2_n_0;
  wire up7_carry_i_3_n_0;
  wire up7_carry_i_4_n_0;
  wire up7_carry_n_0;
  wire v1;
  wire v_a;
  wire v_b;
  wire v_b2;
  wire v_b_reg_0;
  wire wr_is_last;
  wire [0:0]wr_is_last_reg;
  wire [2:0]NLW_dn7_carry_CO_UNCONNECTED;
  wire [3:0]NLW_dn7_carry__0_CO_UNCONNECTED;
  wire [3:2]NLW_dn7_carry__0_O_UNCONNECTED;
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
  wire [2:0]NLW_up7_carry_CO_UNCONNECTED;
  wire [3:0]NLW_up7_carry__0_CO_UNCONNECTED;
  wire [3:2]NLW_up7_carry__0_O_UNCONNECTED;

  LUT6 #(
    .INIT(64'hFFFFFFFFFFFF0100)) 
    \FSM_onehot_state[6]_i_4 
       (.I0(v_b),
        .I1(v_b2),
        .I2(v_a),
        .I3(Q[2]),
        .I4(wr_is_last_reg),
        .I5(\FSM_onehot_state_reg[0] ),
        .O(v_b_reg_0));
  LUT6 #(
    .INIT(64'hFFFFAAAAEAAAAAAA)) 
    \acc[24]_i_1 
       (.I0(Q[2]),
        .I1(nat_e_vld),
        .I2(out_l0_reg_0[1]),
        .I3(out_l0_reg_0[0]),
        .I4(Q[1]),
        .I5(\acc_reg[0] ),
        .O(E));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 dn7_carry
       (.CI(1'b0),
        .CO({dn7_carry_n_0,NLW_dn7_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b1),
        .DI(k_max[3:0]),
        .O(dn70_out[3:0]),
        .S({dn7_carry_i_1_n_0,dn7_carry_i_2_n_0,dn7_carry_i_3_n_0,dn7_carry_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 dn7_carry__0
       (.CI(dn7_carry_n_0),
        .CO(NLW_dn7_carry__0_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,k_max[4]}),
        .O({NLW_dn7_carry__0_O_UNCONNECTED[3:2],dn70_out__0,dn70_out[4]}),
        .S({1'b0,1'b0,dn7_carry__0_i_1_n_0,dn7_carry__0_i_2_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    dn7_carry__0_i_1
       (.I0(rom_k_q_reg[5]),
        .I1(k_max[5]),
        .O(dn7_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    dn7_carry__0_i_2
       (.I0(k_max[4]),
        .I1(rom_k_q_reg[4]),
        .O(dn7_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    dn7_carry_i_1
       (.I0(k_max[3]),
        .I1(rom_k_q_reg[3]),
        .O(dn7_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    dn7_carry_i_2
       (.I0(k_max[2]),
        .I1(rom_k_q_reg[2]),
        .O(dn7_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    dn7_carry_i_3
       (.I0(k_max[1]),
        .I1(rom_k_q_reg[1]),
        .O(dn7_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    dn7_carry_i_4
       (.I0(k_max[0]),
        .I1(rom_k_q_reg[0]),
        .O(dn7_carry_i_4_n_0));
  (* direct_reset = "no" *) 
  FDRE \dn_b_reg[0] 
       (.C(clk),
        .CE(v_a),
        .D(dn70_out[0]),
        .Q(\dn_b_reg_n_0_[0] ),
        .R(dn_b));
  (* direct_reset = "no" *) 
  FDRE \dn_b_reg[1] 
       (.C(clk),
        .CE(v_a),
        .D(dn70_out[1]),
        .Q(\dn_b_reg_n_0_[1] ),
        .R(dn_b));
  (* direct_reset = "no" *) 
  FDRE \dn_b_reg[2] 
       (.C(clk),
        .CE(v_a),
        .D(dn70_out[2]),
        .Q(\dn_b_reg_n_0_[2] ),
        .R(dn_b));
  (* direct_reset = "no" *) 
  FDRE \dn_b_reg[3] 
       (.C(clk),
        .CE(v_a),
        .D(dn70_out[3]),
        .Q(\dn_b_reg_n_0_[3] ),
        .R(dn_b));
  (* direct_reset = "no" *) 
  FDRE \dn_b_reg[4] 
       (.C(clk),
        .CE(v_a),
        .D(dn70_out[4]),
        .Q(\dn_b_reg_n_0_[4] ),
        .R(dn_b));
  LUT5 #(
    .INIT(32'h00A20000)) 
    dn_zero_b_i_1
       (.I0(dn_zero_b_i_2_n_0),
        .I1(k_max[5]),
        .I2(rom_k_q_reg[5]),
        .I3(first_a),
        .I4(dn_zero_b_i_3_n_0),
        .O(dn_zero_b0));
  LUT6 #(
    .INIT(64'hFFFFFFFFAAAA8880)) 
    dn_zero_b_i_2
       (.I0(dn70_out[4]),
        .I1(dn70_out[2]),
        .I2(dn70_out[0]),
        .I3(dn70_out[1]),
        .I4(dn70_out[3]),
        .I5(dn70_out__0),
        .O(dn_zero_b_i_2_n_0));
  LUT6 #(
    .INIT(64'hFBBAAAAAFFFFFBBA)) 
    dn_zero_b_i_3
       (.I0(dn_zero_b_i_4_n_0),
        .I1(rom_k_q_reg[3]),
        .I2(k_max[3]),
        .I3(dn_zero_b_i_5_n_0),
        .I4(k_max[4]),
        .I5(rom_k_q_reg[4]),
        .O(dn_zero_b_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    dn_zero_b_i_4
       (.I0(k_max[5]),
        .I1(rom_k_q_reg[5]),
        .O(dn_zero_b_i_4_n_0));
  LUT6 #(
    .INIT(64'hB0FB0000FFFFB0FB)) 
    dn_zero_b_i_5
       (.I0(k_max[0]),
        .I1(rom_k_q_reg[0]),
        .I2(k_max[1]),
        .I3(rom_k_q_reg[1]),
        .I4(k_max[2]),
        .I5(rom_k_q_reg[2]),
        .O(dn_zero_b_i_5_n_0));
  FDRE dn_zero_b_reg
       (.C(clk),
        .CE(v_a),
        .D(dn_zero_b0),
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
  LUT5 #(
    .INIT(32'h00B00000)) 
    \ds_b[4]_i_1 
       (.I0(rom_k_q_reg[5]),
        .I1(k_max[5]),
        .I2(v_a),
        .I3(first_a),
        .I4(dn_zero_b_i_3_n_0),
        .O(ds_b));
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[0] 
       (.C(clk),
        .CE(v_a),
        .D(up71_out[0]),
        .Q(\ds_b_reg_n_0_[0] ),
        .R(ds_b));
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[1] 
       (.C(clk),
        .CE(v_a),
        .D(up71_out[1]),
        .Q(\ds_b_reg_n_0_[1] ),
        .R(ds_b));
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[2] 
       (.C(clk),
        .CE(v_a),
        .D(up71_out[2]),
        .Q(\ds_b_reg_n_0_[2] ),
        .R(ds_b));
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[3] 
       (.C(clk),
        .CE(v_a),
        .D(up71_out[3]),
        .Q(\ds_b_reg_n_0_[3] ),
        .R(ds_b));
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[4] 
       (.C(clk),
        .CE(v_a),
        .D(up71_out[4]),
        .Q(\ds_b_reg_n_0_[4] ),
        .R(ds_b));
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
  LUT6 #(
    .INIT(64'hFFFFFFFF8E8E8E00)) 
    ds_zero_b_i_1
       (.I0(\k_max[5]_i_2_n_0 ),
        .I1(k_max[5]),
        .I2(rom_k_q_reg[5]),
        .I3(ds_zero_b_i_2_n_0),
        .I4(up71_out__0),
        .I5(first_a),
        .O(ds_zero_b0));
  LUT5 #(
    .INIT(32'h80808000)) 
    ds_zero_b_i_2
       (.I0(up71_out[2]),
        .I1(up71_out[3]),
        .I2(up71_out[4]),
        .I3(up71_out[1]),
        .I4(up71_out[0]),
        .O(ds_zero_b_i_2_n_0));
  FDRE ds_zero_b_reg
       (.C(clk),
        .CE(v_a),
        .D(ds_zero_b0),
        .Q(ds_zero_b),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hFFFF7FFF00004000)) 
    first_a_i_1
       (.I0(any_valid),
        .I1(Q[3]),
        .I2(s_axis_tvalid),
        .I3(s_axis_tuser),
        .I4(\mode_full_q_reg[0] ),
        .I5(first_a),
        .O(first_a_i_1_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    first_a_i_2
       (.I0(out_l0_reg_0[0]),
        .I1(out_l0_reg_0[1]),
        .O(\mode_full_q_reg[0] ));
  FDRE first_a_reg
       (.C(clk),
        .CE(1'b1),
        .D(first_a_i_1_n_0),
        .Q(first_a),
        .R(1'b0));
  LUT5 #(
    .INIT(32'hFF8E0000)) 
    \k_max[5]_i_1 
       (.I0(\k_max[5]_i_2_n_0 ),
        .I1(k_max[5]),
        .I2(rom_k_q_reg[5]),
        .I3(first_a),
        .I4(v_a),
        .O(dn_b));
  LUT5 #(
    .INIT(32'h8E00FF8E)) 
    \k_max[5]_i_2 
       (.I0(\k_max[5]_i_3_n_0 ),
        .I1(rom_k_q_reg[3]),
        .I2(k_max[3]),
        .I3(rom_k_q_reg[4]),
        .I4(k_max[4]),
        .O(\k_max[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h4F040000FFFF4F04)) 
    \k_max[5]_i_3 
       (.I0(k_max[0]),
        .I1(rom_k_q_reg[0]),
        .I2(k_max[1]),
        .I3(rom_k_q_reg[1]),
        .I4(rom_k_q_reg[2]),
        .I5(k_max[2]),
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
    .INIT(64'hFF40404000000000)) 
    \ml_reg[1]_srl2___g_exp.u_exp_g_iexp.u_iexp_last_2_reg_r_i_1 
       (.I0(\mode_full_q_reg[0] ),
        .I1(nat_e_last),
        .I2(nat_e_vld),
        .I3(\acc_reg[0] ),
        .I4(\ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ),
        .I5(Q[0]),
        .O(p_2_out));
  LUT4 #(
    .INIT(16'hE000)) 
    \n_last[7]_i_1 
       (.I0(wr_is_last),
        .I1(s_axis_tlast),
        .I2(s_axis_tvalid),
        .I3(Q[3]),
        .O(wr_is_last_reg));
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
        .Q(\out_e_q_reg[16]_0 [0]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[10] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[10]_i_1_n_0 ),
        .Q(\out_e_q_reg[16]_0 [10]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[11] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[11]_i_1_n_0 ),
        .Q(\out_e_q_reg[16]_0 [11]),
        .R(1'b0));
  FDRE \out_e_q_reg[12] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[12]_i_1_n_0 ),
        .Q(\out_e_q_reg[16]_0 [12]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[13] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[13]_i_1_n_0 ),
        .Q(\out_e_q_reg[16]_0 [13]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[14] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[14]_i_1_n_0 ),
        .Q(\out_e_q_reg[16]_0 [14]),
        .R(1'b0));
  FDRE \out_e_q_reg[15] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[15]_i_2_n_0 ),
        .Q(\out_e_q_reg[16]_0 [15]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[16] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[16]_i_1_n_0 ),
        .Q(\out_e_q_reg[16]_0 [16]),
        .R(1'b0));
  FDRE \out_e_q_reg[1] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[1]_i_1_n_0 ),
        .Q(\out_e_q_reg[16]_0 [1]),
        .R(1'b0));
  FDRE \out_e_q_reg[2] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[2]_i_1_n_0 ),
        .Q(\out_e_q_reg[16]_0 [2]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[3] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[3]_i_1_n_0 ),
        .Q(\out_e_q_reg[16]_0 [3]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[4] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[4]_i_1_n_0 ),
        .Q(\out_e_q_reg[16]_0 [4]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[5] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[5]_i_1_n_0 ),
        .Q(\out_e_q_reg[16]_0 [5]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[6] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[6]_i_1_n_0 ),
        .Q(\out_e_q_reg[16]_0 [6]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[7] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[7]_i_1_n_0 ),
        .Q(\out_e_q_reg[16]_0 [7]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[8] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[8]_i_1_n_0 ),
        .Q(\out_e_q_reg[16]_0 [8]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[9] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[9]_i_1_n_0 ),
        .Q(\out_e_q_reg[16]_0 [9]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_kdiff1_reg[0] 
       (.C(clk),
        .CE(out_v0),
        .D(dn70_out[0]),
        .Q(out_kdiff1[0]),
        .R(1'b0));
  FDRE \out_kdiff1_reg[1] 
       (.C(clk),
        .CE(out_v0),
        .D(dn70_out[1]),
        .Q(out_kdiff1[1]),
        .R(1'b0));
  FDRE \out_kdiff1_reg[2] 
       (.C(clk),
        .CE(out_v0),
        .D(dn70_out[2]),
        .Q(out_kdiff1[2]),
        .R(1'b0));
  FDRE \out_kdiff1_reg[3] 
       (.C(clk),
        .CE(out_v0),
        .D(dn70_out[3]),
        .Q(out_kdiff1[3]),
        .R(1'b0));
  FDRE \out_kdiff1_reg[4] 
       (.C(clk),
        .CE(out_v0),
        .D(dn70_out[4]),
        .Q(out_kdiff1[4]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    out_l0_i_1
       (.I0(v1),
        .I1(l1),
        .I2(out_l0_reg_0[1]),
        .I3(out_l0_reg_0[0]),
        .O(out_l00));
  FDRE out_l0_reg
       (.C(clk),
        .CE(1'b1),
        .D(out_l00),
        .Q(out_l0),
        .R(out_m0_reg_0));
  FDRE out_l1_reg
       (.C(clk),
        .CE(1'b1),
        .D(out_l0),
        .Q(out_l1),
        .R(out_m0_reg_0));
  FDRE out_last_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(out_l1),
        .Q(nat_e_last),
        .R(out_m0_reg_0));
  FDSE out_m0_reg
       (.C(clk),
        .CE(1'b1),
        .D(out_m0_reg_1),
        .Q(out_m0),
        .S(out_m0_reg_0));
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
  FDRE out_sel_q_reg
       (.C(clk),
        .CE(1'b1),
        .D(Q[0]),
        .Q(out_sel_q),
        .R(out_m0_reg_0));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* ORIG_CELL_NAME = "out_sel_q_reg" *) 
  FDRE out_sel_q_reg_rep
       (.C(clk),
        .CE(1'b1),
        .D(Q[0]),
        .Q(out_sel_q_reg_rep_0),
        .R(out_m0_reg_0));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* ORIG_CELL_NAME = "out_sel_q_reg" *) 
  FDRE out_sel_q_reg_rep__0
       (.C(clk),
        .CE(1'b1),
        .D(Q[0]),
        .Q(out_sel_q_reg_rep__0_0),
        .R(out_m0_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT3 #(
    .INIT(8'h80)) 
    out_v0_i_1
       (.I0(v1),
        .I1(out_l0_reg_0[1]),
        .I2(out_l0_reg_0[0]),
        .O(out_vld_i0));
  FDRE out_v0_reg
       (.C(clk),
        .CE(1'b1),
        .D(out_vld_i0),
        .Q(out_v0),
        .R(out_m0_reg_0));
  FDRE out_v1_reg
       (.C(clk),
        .CE(1'b1),
        .D(out_v0),
        .Q(out_v1),
        .R(out_m0_reg_0));
  FDRE out_vld_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(out_v1),
        .Q(nat_e_vld),
        .R(out_m0_reg_0));
  LUT6 #(
    .INIT(64'hFFFFCFCFFFEFCFCF)) 
    out_zero1_i_1
       (.I0(out_zero1_i_2_n_0),
        .I1(dn70_out__0),
        .I2(out_m0),
        .I3(dn70_out[3]),
        .I4(dn70_out[4]),
        .I5(dn70_out[2]),
        .O(out_zero10));
  LUT2 #(
    .INIT(4'hE)) 
    out_zero1_i_2
       (.I0(dn70_out[0]),
        .I1(dn70_out[1]),
        .O(out_zero1_i_2_n_0));
  FDRE out_zero1_reg
       (.C(clk),
        .CE(out_v0),
        .D(out_zero10),
        .Q(out_zero1),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hFF00000080000000)) 
    \rom_k_q[5]_i_1 
       (.I0(s_axis_tuser),
        .I1(s_axis_tvalid),
        .I2(Q[3]),
        .I3(out_l0_reg_0[0]),
        .I4(out_l0_reg_0[1]),
        .I5(v1),
        .O(rom_k_q0));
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
        .D(D),
        .Q(rom_k_q_reg[5]),
        .R(1'b0));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p2_d16" *) 
  (* \MEM.PORTB.DATA_BIT_LAYOUT  = "p0_d2" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "5120" *) 
  (* RTL_RAM_NAME = "softmax_online_nat/rom_mf_q_reg" *) 
  (* RTL_RAM_STYLE = "NONE" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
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
       (.ADDRARDADDR({1'b0,1'b0,ADDRARDADDR,1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b0,ADDRARDADDR,1'b0,1'b0,1'b0,1'b0}),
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
        .Q(\s20_reg[28]_0 [6]),
        .R(1'b0));
  FDRE \s20_reg[11] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[11]_i_1_n_4 ),
        .Q(\s20_reg[28]_0 [7]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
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
        .Q(\s20_reg[28]_0 [8]),
        .R(1'b0));
  FDRE \s20_reg[13] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[15]_i_1_n_6 ),
        .Q(\s20_reg[28]_0 [9]),
        .R(1'b0));
  FDRE \s20_reg[14] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[15]_i_1_n_5 ),
        .Q(\s20_reg[28]_0 [10]),
        .R(1'b0));
  FDRE \s20_reg[15] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[15]_i_1_n_4 ),
        .Q(\s20_reg[28]_0 [11]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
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
        .Q(\s20_reg[28]_0 [12]),
        .R(1'b0));
  FDRE \s20_reg[17] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[19]_i_1_n_6 ),
        .Q(\s20_reg[28]_0 [13]),
        .R(1'b0));
  FDRE \s20_reg[18] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[19]_i_1_n_5 ),
        .Q(\s20_reg[28]_0 [14]),
        .R(1'b0));
  FDRE \s20_reg[19] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[19]_i_1_n_4 ),
        .Q(\s20_reg[28]_0 [15]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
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
        .Q(\s20_reg[28]_0 [16]),
        .R(1'b0));
  FDRE \s20_reg[21] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[23]_i_1_n_6 ),
        .Q(\s20_reg[28]_0 [17]),
        .R(1'b0));
  FDRE \s20_reg[22] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[23]_i_1_n_5 ),
        .Q(\s20_reg[28]_0 [18]),
        .R(1'b0));
  FDRE \s20_reg[23] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[23]_i_1_n_4 ),
        .Q(\s20_reg[28]_0 [19]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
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
        .Q(\s20_reg[28]_0 [20]),
        .R(1'b0));
  FDRE \s20_reg[25] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[27]_i_1_n_6 ),
        .Q(\s20_reg[28]_0 [21]),
        .R(1'b0));
  FDRE \s20_reg[26] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[27]_i_1_n_5 ),
        .Q(\s20_reg[28]_0 [22]),
        .R(1'b0));
  FDRE \s20_reg[27] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[27]_i_1_n_4 ),
        .Q(\s20_reg[28]_0 [23]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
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
        .Q(\s20_reg[28]_0 [24]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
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
  (* ADDER_THRESHOLD = "35" *) 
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
        .Q(\s20_reg[28]_0 [0]),
        .R(1'b0));
  FDRE \s20_reg[5] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[7]_i_1_n_6 ),
        .Q(\s20_reg[28]_0 [1]),
        .R(1'b0));
  FDRE \s20_reg[6] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[7]_i_1_n_5 ),
        .Q(\s20_reg[28]_0 [2]),
        .R(1'b0));
  FDRE \s20_reg[7] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[7]_i_1_n_4 ),
        .Q(\s20_reg[28]_0 [3]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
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
        .Q(\s20_reg[28]_0 [4]),
        .R(1'b0));
  FDRE \s20_reg[9] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[11]_i_1_n_6 ),
        .Q(\s20_reg[28]_0 [5]),
        .R(1'b0));
  LUT3 #(
    .INIT(8'h10)) 
    s_st1_inferred_i_1
       (.I0(\ds_b2_reg[4]_rep_n_0 ),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(\s20_reg[28]_0 [24]),
        .O(s_st1[28]));
  LUT4 #(
    .INIT(16'h00AC)) 
    s_st1_inferred_i_10
       (.I0(\s20_reg[28]_0 [23]),
        .I1(\s20_reg[28]_0 [15]),
        .I2(\ds_b2_reg[3]_rep_n_0 ),
        .I3(\ds_b2_reg[4]_rep_n_0 ),
        .O(s_st1[19]));
  LUT4 #(
    .INIT(16'h00AC)) 
    s_st1_inferred_i_11
       (.I0(\s20_reg[28]_0 [22]),
        .I1(\s20_reg[28]_0 [14]),
        .I2(\ds_b2_reg[3]_rep_n_0 ),
        .I3(\ds_b2_reg[4]_rep_n_0 ),
        .O(s_st1[18]));
  LUT4 #(
    .INIT(16'h00AC)) 
    s_st1_inferred_i_12
       (.I0(\s20_reg[28]_0 [21]),
        .I1(\s20_reg[28]_0 [13]),
        .I2(\ds_b2_reg[3]_rep_n_0 ),
        .I3(\ds_b2_reg[4]_rep_n_0 ),
        .O(s_st1[17]));
  LUT4 #(
    .INIT(16'h00AC)) 
    s_st1_inferred_i_13
       (.I0(\s20_reg[28]_0 [20]),
        .I1(\s20_reg[28]_0 [12]),
        .I2(\ds_b2_reg[3]_rep_n_0 ),
        .I3(\ds_b2_reg[4]_rep_n_0 ),
        .O(s_st1[16]));
  LUT4 #(
    .INIT(16'h00AC)) 
    s_st1_inferred_i_14
       (.I0(\s20_reg[28]_0 [19]),
        .I1(\s20_reg[28]_0 [11]),
        .I2(\ds_b2_reg[3]_rep_n_0 ),
        .I3(\ds_b2_reg[4]_rep_n_0 ),
        .O(s_st1[15]));
  LUT4 #(
    .INIT(16'h00AC)) 
    s_st1_inferred_i_15
       (.I0(\s20_reg[28]_0 [18]),
        .I1(\s20_reg[28]_0 [10]),
        .I2(ds_b2[3]),
        .I3(ds_b2[4]),
        .O(s_st1[14]));
  LUT4 #(
    .INIT(16'h00AC)) 
    s_st1_inferred_i_16
       (.I0(\s20_reg[28]_0 [17]),
        .I1(\s20_reg[28]_0 [9]),
        .I2(ds_b2[3]),
        .I3(ds_b2[4]),
        .O(s_st1[13]));
  LUT5 #(
    .INIT(32'h00CCF0AA)) 
    s_st1_inferred_i_17
       (.I0(\s20_reg[28]_0 [8]),
        .I1(\s20_reg[28]_0 [16]),
        .I2(\s20_reg[28]_0 [24]),
        .I3(ds_b2[4]),
        .I4(ds_b2[3]),
        .O(s_st1[12]));
  LUT5 #(
    .INIT(32'h00CCF0AA)) 
    s_st1_inferred_i_18
       (.I0(\s20_reg[28]_0 [7]),
        .I1(\s20_reg[28]_0 [15]),
        .I2(\s20_reg[28]_0 [23]),
        .I3(ds_b2[4]),
        .I4(ds_b2[3]),
        .O(s_st1[11]));
  LUT5 #(
    .INIT(32'h00CCF0AA)) 
    s_st1_inferred_i_19
       (.I0(\s20_reg[28]_0 [6]),
        .I1(\s20_reg[28]_0 [14]),
        .I2(\s20_reg[28]_0 [22]),
        .I3(ds_b2[4]),
        .I4(ds_b2[3]),
        .O(s_st1[10]));
  LUT3 #(
    .INIT(8'h10)) 
    s_st1_inferred_i_2
       (.I0(\ds_b2_reg[4]_rep_n_0 ),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(\s20_reg[28]_0 [23]),
        .O(s_st1[27]));
  LUT5 #(
    .INIT(32'h00CCF0AA)) 
    s_st1_inferred_i_20
       (.I0(\s20_reg[28]_0 [5]),
        .I1(\s20_reg[28]_0 [13]),
        .I2(\s20_reg[28]_0 [21]),
        .I3(ds_b2[4]),
        .I4(ds_b2[3]),
        .O(s_st1[9]));
  LUT5 #(
    .INIT(32'h00CCF0AA)) 
    s_st1_inferred_i_21
       (.I0(\s20_reg[28]_0 [4]),
        .I1(\s20_reg[28]_0 [12]),
        .I2(\s20_reg[28]_0 [20]),
        .I3(ds_b2[4]),
        .I4(ds_b2[3]),
        .O(s_st1[8]));
  LUT5 #(
    .INIT(32'h00CCF0AA)) 
    s_st1_inferred_i_22
       (.I0(\s20_reg[28]_0 [3]),
        .I1(\s20_reg[28]_0 [11]),
        .I2(\s20_reg[28]_0 [19]),
        .I3(ds_b2[4]),
        .I4(ds_b2[3]),
        .O(s_st1[7]));
  LUT5 #(
    .INIT(32'h00CCF0AA)) 
    s_st1_inferred_i_23
       (.I0(\s20_reg[28]_0 [2]),
        .I1(\s20_reg[28]_0 [10]),
        .I2(\s20_reg[28]_0 [18]),
        .I3(ds_b2[4]),
        .I4(ds_b2[3]),
        .O(s_st1[6]));
  LUT5 #(
    .INIT(32'h00CCF0AA)) 
    s_st1_inferred_i_24
       (.I0(\s20_reg[28]_0 [1]),
        .I1(\s20_reg[28]_0 [9]),
        .I2(\s20_reg[28]_0 [17]),
        .I3(ds_b2[4]),
        .I4(ds_b2[3]),
        .O(s_st1[5]));
  LUT6 #(
    .INIT(64'hBF8FB383BC8CB080)) 
    s_st1_inferred_i_25
       (.I0(\s20_reg[28]_0 [24]),
        .I1(ds_b2[3]),
        .I2(ds_b2[4]),
        .I3(\s20_reg[28]_0 [16]),
        .I4(\s20_reg[28]_0 [8]),
        .I5(\s20_reg[28]_0 [0]),
        .O(s_st1[4]));
  LUT6 #(
    .INIT(64'hBF8FB383BC8CB080)) 
    s_st1_inferred_i_26
       (.I0(\s20_reg[28]_0 [23]),
        .I1(ds_b2[3]),
        .I2(ds_b2[4]),
        .I3(\s20_reg[28]_0 [15]),
        .I4(\s20_reg[28]_0 [7]),
        .I5(\s20_reg_n_0_[3] ),
        .O(s_st1[3]));
  LUT6 #(
    .INIT(64'hBF8FB383BC8CB080)) 
    s_st1_inferred_i_27
       (.I0(\s20_reg[28]_0 [22]),
        .I1(ds_b2[3]),
        .I2(ds_b2[4]),
        .I3(\s20_reg[28]_0 [14]),
        .I4(\s20_reg[28]_0 [6]),
        .I5(\s20_reg_n_0_[2] ),
        .O(s_st1[2]));
  LUT6 #(
    .INIT(64'hBF8FB383BC8CB080)) 
    s_st1_inferred_i_28
       (.I0(\s20_reg[28]_0 [21]),
        .I1(ds_b2[3]),
        .I2(ds_b2[4]),
        .I3(\s20_reg[28]_0 [13]),
        .I4(\s20_reg[28]_0 [5]),
        .I5(\s20_reg_n_0_[1] ),
        .O(s_st1[1]));
  LUT6 #(
    .INIT(64'hBF8FB383BC8CB080)) 
    s_st1_inferred_i_29
       (.I0(\s20_reg[28]_0 [20]),
        .I1(ds_b2[3]),
        .I2(ds_b2[4]),
        .I3(\s20_reg[28]_0 [12]),
        .I4(\s20_reg[28]_0 [4]),
        .I5(\s20_reg_n_0_[0] ),
        .O(s_st1[0]));
  LUT3 #(
    .INIT(8'h10)) 
    s_st1_inferred_i_3
       (.I0(\ds_b2_reg[4]_rep_n_0 ),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(\s20_reg[28]_0 [22]),
        .O(s_st1[26]));
  LUT3 #(
    .INIT(8'h10)) 
    s_st1_inferred_i_4
       (.I0(\ds_b2_reg[4]_rep_n_0 ),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(\s20_reg[28]_0 [21]),
        .O(s_st1[25]));
  LUT3 #(
    .INIT(8'h10)) 
    s_st1_inferred_i_5
       (.I0(\ds_b2_reg[4]_rep_n_0 ),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(\s20_reg[28]_0 [20]),
        .O(s_st1[24]));
  LUT3 #(
    .INIT(8'h10)) 
    s_st1_inferred_i_6
       (.I0(\ds_b2_reg[4]_rep_n_0 ),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(\s20_reg[28]_0 [19]),
        .O(s_st1[23]));
  LUT3 #(
    .INIT(8'h10)) 
    s_st1_inferred_i_7
       (.I0(\ds_b2_reg[4]_rep_n_0 ),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(\s20_reg[28]_0 [18]),
        .O(s_st1[22]));
  LUT3 #(
    .INIT(8'h10)) 
    s_st1_inferred_i_8
       (.I0(\ds_b2_reg[4]_rep_n_0 ),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(\s20_reg[28]_0 [17]),
        .O(s_st1[21]));
  LUT4 #(
    .INIT(16'h00AC)) 
    s_st1_inferred_i_9
       (.I0(\s20_reg[28]_0 [24]),
        .I1(\s20_reg[28]_0 [16]),
        .I2(\ds_b2_reg[3]_rep_n_0 ),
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
       (.I0(dn_zero_b),
        .I1(v_b),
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
  (* \PinAttr:I4:HOLD_DETOUR  = "250" *) 
  (* \PinAttr:I5:HOLD_DETOUR  = "250" *) 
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
       (.ADDRARDADDR({ADDRARDADDR[5:4],ADDRARDADDR[0]}),
        .D({u_nat_rom_n_0,u_nat_rom_n_1,u_nat_rom_n_2,u_nat_rom_n_3,u_nat_rom_n_4}),
        .rom_addr(rom_addr),
        .\rom_k_q_reg[3] (D),
        .\rom_k_q_reg[3]_0 (\rom_k_q_reg[3]_0 ),
        .\rom_k_q_reg[3]_1 (\rom_k_q_reg[3]_1 ),
        .\rom_k_q_reg[4] (\rom_k_q_reg[4]_0 ),
        .\rom_k_q_reg[4]_0 (\rom_k_q_reg[4]_1 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 up7_carry
       (.CI(1'b0),
        .CO({up7_carry_n_0,NLW_up7_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b1),
        .DI(rom_k_q_reg[3:0]),
        .O(up71_out[3:0]),
        .S({up7_carry_i_1_n_0,up7_carry_i_2_n_0,up7_carry_i_3_n_0,up7_carry_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 up7_carry__0
       (.CI(up7_carry_n_0),
        .CO(NLW_up7_carry__0_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,rom_k_q_reg[4]}),
        .O({NLW_up7_carry__0_O_UNCONNECTED[3:2],up71_out__0,up71_out[4]}),
        .S({1'b0,1'b0,up7_carry__0_i_1_n_0,up7_carry__0_i_2_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    up7_carry__0_i_1
       (.I0(rom_k_q_reg[5]),
        .I1(k_max[5]),
        .O(up7_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    up7_carry__0_i_2
       (.I0(rom_k_q_reg[4]),
        .I1(k_max[4]),
        .O(up7_carry__0_i_2_n_0));
  (* \PinAttr:I1:HOLD_DETOUR  = "155" *) 
  LUT2 #(
    .INIT(4'h9)) 
    up7_carry_i_1
       (.I0(rom_k_q_reg[3]),
        .I1(k_max[3]),
        .O(up7_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    up7_carry_i_2
       (.I0(rom_k_q_reg[2]),
        .I1(k_max[2]),
        .O(up7_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    up7_carry_i_3
       (.I0(rom_k_q_reg[1]),
        .I1(k_max[1]),
        .O(up7_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    up7_carry_i_4
       (.I0(rom_k_q_reg[0]),
        .I1(k_max[0]),
        .O(up7_carry_i_4_n_0));
  LUT5 #(
    .INIT(32'h80000000)) 
    v_a_i_1
       (.I0(Q[3]),
        .I1(s_axis_tvalid),
        .I2(s_axis_tuser),
        .I3(out_l0_reg_0[1]),
        .I4(out_l0_reg_0[0]),
        .O(en0));
  FDRE v_a_reg
       (.C(clk),
        .CE(1'b1),
        .D(en0),
        .Q(v_a),
        .R(out_m0_reg_0));
  FDRE v_b2_reg
       (.C(clk),
        .CE(1'b1),
        .D(v_b),
        .Q(v_b2),
        .R(out_m0_reg_0));
  FDRE v_b_reg
       (.C(clk),
        .CE(1'b1),
        .D(v_a),
        .Q(v_b),
        .R(out_m0_reg_0));
endmodule

module softmax_out_fifo
   (dout_vld_reg_0,
    m_axis_tready_0,
    dout,
    start_0,
    E,
    D,
    m_axis_tready_1,
    m_axis_tready_2,
    dout_vld_reg_1,
    clk,
    m_axis_tready,
    Q,
    start,
    \credit_reg[5] ,
    \credit_reg[5]_0 ,
    busy,
    done,
    \wr_ptr_reg[5]_0 ,
    wr_data);
  output dout_vld_reg_0;
  output m_axis_tready_0;
  output [8:0]dout;
  output start_0;
  output [0:0]E;
  output [4:0]D;
  output m_axis_tready_1;
  output m_axis_tready_2;
  input dout_vld_reg_1;
  input clk;
  input m_axis_tready;
  input [2:0]Q;
  input start;
  input \credit_reg[5] ;
  input [5:0]\credit_reg[5]_0 ;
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
  wire dout_vld_reg_1;
  wire m_axis_tready;
  wire m_axis_tready_0;
  wire m_axis_tready_1;
  wire m_axis_tready_2;
  wire [5:0]p_0_in;
  wire [5:0]p_0_in__0;
  wire [4:0]rd_ptr_reg;
  wire \rd_ptr_reg_n_0_[5] ;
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
    \FSM_onehot_state[6]_i_5 
       (.I0(m_axis_tready),
        .I1(dout_vld_reg_0),
        .I2(dout[8]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(start),
        .O(m_axis_tready_0));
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
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT4 #(
    .INIT(16'hD2B4)) 
    \credit[2]_i_1 
       (.I0(\credit_reg[5]_0 [0]),
        .I1(\credit[4]_i_2_n_0 ),
        .I2(\credit_reg[5]_0 [2]),
        .I3(\credit_reg[5]_0 [1]),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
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
  (* \PinAttr:I2:HOLD_DETOUR  = "193" *) 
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
        .R(dout_vld_reg_1));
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
    \mode_full_q[1]_i_1 
       (.I0(start),
        .I1(Q[0]),
        .O(start_0));
  LUT1 #(
    .INIT(2'h1)) 
    \rd_ptr[0]_i_1 
       (.I0(rd_ptr_reg[0]),
        .O(p_0_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rd_ptr[1]_i_1 
       (.I0(rd_ptr_reg[0]),
        .I1(rd_ptr_reg[1]),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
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
        .I1(rd_ptr_reg[2]),
        .I2(rd_ptr_reg[0]),
        .I3(rd_ptr_reg[1]),
        .O(p_0_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \rd_ptr[4]_i_1 
       (.I0(rd_ptr_reg[4]),
        .I1(rd_ptr_reg[0]),
        .I2(rd_ptr_reg[1]),
        .I3(rd_ptr_reg[2]),
        .I4(rd_ptr_reg[3]),
        .O(p_0_in[4]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \rd_ptr[5]_i_1 
       (.I0(\rd_ptr_reg_n_0_[5] ),
        .I1(rd_ptr_reg[0]),
        .I2(rd_ptr_reg[1]),
        .I3(rd_ptr_reg[4]),
        .I4(rd_ptr_reg[3]),
        .I5(rd_ptr_reg[2]),
        .O(p_0_in[5]));
  FDRE \rd_ptr_reg[0] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in[0]),
        .Q(rd_ptr_reg[0]),
        .R(dout_vld_reg_1));
  FDRE \rd_ptr_reg[1] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in[1]),
        .Q(rd_ptr_reg[1]),
        .R(dout_vld_reg_1));
  FDRE \rd_ptr_reg[2] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in[2]),
        .Q(rd_ptr_reg[2]),
        .R(dout_vld_reg_1));
  FDRE \rd_ptr_reg[3] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in[3]),
        .Q(rd_ptr_reg[3]),
        .R(dout_vld_reg_1));
  FDRE \rd_ptr_reg[4] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in[4]),
        .Q(rd_ptr_reg[4]),
        .R(dout_vld_reg_1));
  FDRE \rd_ptr_reg[5] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in[5]),
        .Q(\rd_ptr_reg_n_0_[5] ),
        .R(dout_vld_reg_1));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \wr_ptr[0]_i_1 
       (.I0(wr_ptr_reg[0]),
        .O(p_0_in__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \wr_ptr[1]_i_1 
       (.I0(wr_ptr_reg[0]),
        .I1(wr_ptr_reg[1]),
        .O(p_0_in__0[1]));
  (* \PinAttr:I0:HOLD_DETOUR  = "193" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \wr_ptr[2]_i_1 
       (.I0(wr_ptr_reg[2]),
        .I1(wr_ptr_reg[1]),
        .I2(wr_ptr_reg[0]),
        .O(p_0_in__0[2]));
  (* \PinAttr:I0:HOLD_DETOUR  = "198" *) 
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \wr_ptr[3]_i_1 
       (.I0(wr_ptr_reg[3]),
        .I1(wr_ptr_reg[2]),
        .I2(wr_ptr_reg[0]),
        .I3(wr_ptr_reg[1]),
        .O(p_0_in__0[3]));
  (* \PinAttr:I4:HOLD_DETOUR  = "198" *) 
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \wr_ptr[4]_i_1 
       (.I0(wr_ptr_reg[4]),
        .I1(wr_ptr_reg[0]),
        .I2(wr_ptr_reg[1]),
        .I3(wr_ptr_reg[2]),
        .I4(wr_ptr_reg[3]),
        .O(p_0_in__0[4]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \wr_ptr[5]_i_1 
       (.I0(\wr_ptr_reg_n_0_[5] ),
        .I1(wr_ptr_reg[0]),
        .I2(wr_ptr_reg[1]),
        .I3(wr_ptr_reg[4]),
        .I4(wr_ptr_reg[3]),
        .I5(wr_ptr_reg[2]),
        .O(p_0_in__0[5]));
  FDRE \wr_ptr_reg[0] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0[0]),
        .Q(wr_ptr_reg[0]),
        .R(dout_vld_reg_1));
  FDRE \wr_ptr_reg[1] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0[1]),
        .Q(wr_ptr_reg[1]),
        .R(dout_vld_reg_1));
  FDRE \wr_ptr_reg[2] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0[2]),
        .Q(wr_ptr_reg[2]),
        .R(dout_vld_reg_1));
  FDRE \wr_ptr_reg[3] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0[3]),
        .Q(wr_ptr_reg[3]),
        .R(dout_vld_reg_1));
  FDRE \wr_ptr_reg[4] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0[4]),
        .Q(wr_ptr_reg[4]),
        .R(dout_vld_reg_1));
  FDRE \wr_ptr_reg[5] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0[5]),
        .Q(\wr_ptr_reg_n_0_[5] ),
        .R(dout_vld_reg_1));
endmodule

module softmax_recip
   (out,
    iss_run,
    SR,
    D,
    rd_is_last_reg,
    rd_is_last_reg_0,
    \mul_b_reg[24]_0 ,
    \mul_b_reg[24]_1 ,
    Q,
    iss_run_reg,
    rd_is_last_reg_1,
    \rd_cnt_reg[7] ,
    \s_q_reg[24]_0 ,
    in6,
    rm0_carry__4_0,
    E,
    rd_is_last_reg_2,
    iss_run_reg_0,
    iss_run_reg_1,
    \FSM_sequential_st_reg[0]_0 ,
    clk,
    \it_cnt_reg[2]_0 );
  output [23:0]out;
  output iss_run;
  output [0:0]SR;
  output [1:0]D;
  output rd_is_last_reg;
  output rd_is_last_reg_0;
  output [7:0]\mul_b_reg[24]_0 ;
  output [24:0]\mul_b_reg[24]_1 ;
  input [4:0]Q;
  input iss_run_reg;
  input [7:0]rd_is_last_reg_1;
  input [7:0]\rd_cnt_reg[7] ;
  input [24:0]\s_q_reg[24]_0 ;
  input [23:0]in6;
  input [24:0]rm0_carry__4_0;
  input [0:0]E;
  input rd_is_last_reg_2;
  input [0:0]iss_run_reg_0;
  input iss_run_reg_1;
  input \FSM_sequential_st_reg[0]_0 ;
  input clk;
  input [2:0]\it_cnt_reg[2]_0 ;

  wire [1:0]D;
  wire [0:0]E;
  wire \FSM_sequential_st[0]_i_1_n_0 ;
  wire \FSM_sequential_st[1]_i_1_n_0 ;
  wire \FSM_sequential_st[2]_i_1_n_0 ;
  wire \FSM_sequential_st[2]_i_2_n_0 ;
  wire \FSM_sequential_st_reg[0]_0 ;
  wire [4:0]Q;
  wire [0:0]SR;
  wire [16:16]acc_p;
  wire clk;
  wire g0_b0_i_10_n_0;
  wire g0_b0_i_11_n_0;
  wire g0_b0_i_12_n_0;
  wire g0_b0_i_13_n_0;
  wire g0_b0_i_14_n_0;
  wire g0_b0_i_15_n_0;
  wire g0_b0_i_16_n_0;
  wire g0_b0_i_17_n_0;
  wire g0_b0_i_18_n_0;
  wire g0_b0_i_19_n_0;
  wire g0_b0_i_20_n_0;
  wire g0_b0_i_21_n_0;
  wire g0_b0_i_22_n_0;
  wire g0_b0_i_23_n_0;
  wire g0_b0_i_24_n_0;
  wire g0_b0_i_25_n_0;
  wire g0_b0_i_26_n_0;
  wire g0_b0_i_27_n_0;
  wire g0_b0_i_28_n_0;
  wire g0_b0_i_29_n_0;
  wire g0_b0_i_30_n_0;
  wire g0_b0_i_31_n_0;
  wire g0_b0_i_32_n_0;
  wire g0_b0_i_33_n_0;
  wire g0_b0_i_34_n_0;
  wire g0_b0_i_35_n_0;
  wire g0_b0_i_36_n_0;
  wire g0_b0_i_37_n_0;
  wire g0_b0_i_38_n_0;
  wire g0_b0_i_39_n_0;
  wire g0_b0_i_40_n_0;
  wire g0_b0_i_41_n_0;
  wire g0_b0_i_42_n_0;
  wire g0_b0_i_43_n_0;
  wire g0_b0_i_44_n_0;
  wire g0_b0_i_45_n_0;
  wire g0_b0_i_7_n_0;
  wire g0_b0_i_8_n_0;
  wire g0_b0_i_9_n_0;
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
  wire iss_run_reg;
  wire [0:0]iss_run_reg_0;
  wire iss_run_reg_1;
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
  wire \rd_cnt[7]_i_3_n_0 ;
  wire [7:0]\rd_cnt_reg[7] ;
  wire rd_is_last_i_2_n_0;
  wire rd_is_last_i_3_n_0;
  wire rd_is_last_i_4_n_0;
  wire rd_is_last_i_5_n_0;
  wire rd_is_last_i_6_n_0;
  wire rd_is_last_i_7_n_0;
  wire rd_is_last_i_8_n_0;
  wire rd_is_last_reg;
  wire rd_is_last_reg_0;
  wire [7:0]rd_is_last_reg_1;
  wire rd_is_last_reg_2;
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
  wire rm0_carry__3_i_2_n_0;
  wire rm0_carry__3_i_3_n_0;
  wire rm0_carry__3_i_4_n_0;
  wire rm0_carry__3_n_0;
  wire [24:0]rm0_carry__4_0;
  wire rm0_carry__4_i_1_n_0;
  wire rm0_carry__4_i_2_n_0;
  wire rm0_carry__4_i_3_n_0;
  wire rm0_carry__4_i_4_n_0;
  wire rm0_carry_i_1_n_0;
  wire rm0_carry_i_2_n_0;
  wire rm0_carry_i_3_n_0;
  wire rm0_carry_i_4_n_0;
  wire rm0_carry_n_0;
  wire \rm[0]_i_1_n_0 ;
  wire \rm[0]_i_2_n_0 ;
  wire \rm[0]_i_3_n_0 ;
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
  wire \rm[13]_i_6_n_0 ;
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
  wire \rm[3]_i_5_n_0 ;
  wire \rm[4]_i_1_n_0 ;
  wire \rm[4]_i_2_n_0 ;
  wire \rm[4]_i_3_n_0 ;
  wire \rm[4]_i_4_n_0 ;
  wire \rm[4]_i_5_n_0 ;
  wire \rm[4]_i_6_n_0 ;
  wire \rm[5]_i_1_n_0 ;
  wire \rm[5]_i_2_n_0 ;
  wire \rm[5]_i_3_n_0 ;
  wire \rm[5]_i_4_n_0 ;
  wire \rm[5]_i_5_n_0 ;
  wire \rm[5]_i_6_n_0 ;
  wire \rm[6]_i_1_n_0 ;
  wire \rm[6]_i_2_n_0 ;
  wire \rm[6]_i_3_n_0 ;
  wire \rm[6]_i_4_n_0 ;
  wire \rm[6]_i_5_n_0 ;
  wire \rm[6]_i_6_n_0 ;
  wire \rm[6]_i_7_n_0 ;
  wire \rm[6]_i_8_n_0 ;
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
  wire [0:0]s_q;
  wire \s_q[24]_i_1_n_0 ;
  wire [24:0]\s_q_reg[24]_0 ;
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

  LUT6 #(
    .INIT(64'h888888F888888888)) 
    \FSM_onehot_state[6]_i_3 
       (.I0(Q[4]),
        .I1(iss_run_reg),
        .I2(Q[1]),
        .I3(st[1]),
        .I4(st[0]),
        .I5(st[2]),
        .O(iss_run));
  LUT5 #(
    .INIT(32'h22226566)) 
    \FSM_sequential_st[0]_i_1 
       (.I0(st[0]),
        .I1(\mul_b[24]_i_1_n_0 ),
        .I2(st[1]),
        .I3(Q[2]),
        .I4(st[2]),
        .O(\FSM_sequential_st[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0F000F00BF88BF80)) 
    \FSM_sequential_st[1]_i_1 
       (.I0(\FSM_sequential_st[2]_i_2_n_0 ),
        .I1(st[0]),
        .I2(\mul_b[24]_i_1_n_0 ),
        .I3(st[1]),
        .I4(Q[2]),
        .I5(st[2]),
        .O(\FSM_sequential_st[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0F0C0F0C40444040)) 
    \FSM_sequential_st[2]_i_1 
       (.I0(\FSM_sequential_st[2]_i_2_n_0 ),
        .I1(st[0]),
        .I2(\mul_b[24]_i_1_n_0 ),
        .I3(st[1]),
        .I4(Q[2]),
        .I5(st[2]),
        .O(\FSM_sequential_st[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEFFE)) 
    \FSM_sequential_st[2]_i_2 
       (.I0(\it_cnt_reg_n_0_[2] ),
        .I1(\it_cnt_reg_n_0_[1] ),
        .I2(\it_cnt_reg_n_0_[0] ),
        .I3(st[1]),
        .O(\FSM_sequential_st[2]_i_2_n_0 ));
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
    g0_b0
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b0_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFF08)) 
    g0_b0_i_1
       (.I0(\s_q_reg[24]_0 [17]),
        .I1(\s_q_reg[24]_0 [23]),
        .I2(\s_q_reg[24]_0 [24]),
        .I3(g0_b0_i_7_n_0),
        .I4(g0_b0_i_8_n_0),
        .I5(g0_b0_i_9_n_0),
        .O(\g_seed_lut.idx_c [0]));
  LUT6 #(
    .INIT(64'h0023002000200020)) 
    g0_b0_i_10
       (.I0(\s_q_reg[24]_0 [16]),
        .I1(\s_q_reg[24]_0 [23]),
        .I2(\s_q_reg[24]_0 [21]),
        .I3(\g_seed_lut.sh_r[0]_i_3_n_0 ),
        .I4(\s_q_reg[24]_0 [15]),
        .I5(\s_q_reg[24]_0 [20]),
        .O(g0_b0_i_10_n_0));
  LUT6 #(
    .INIT(64'hFFFFAAAAAAAEAAAA)) 
    g0_b0_i_11
       (.I0(g0_b0_i_33_n_0),
        .I1(\s_q_reg[24]_0 [14]),
        .I2(\s_q_reg[24]_0 [22]),
        .I3(g0_b0_i_31_n_0),
        .I4(\s_q_reg[24]_0 [19]),
        .I5(\s_q_reg[24]_0 [24]),
        .O(g0_b0_i_11_n_0));
  LUT3 #(
    .INIT(8'h04)) 
    g0_b0_i_12
       (.I0(\s_q_reg[24]_0 [24]),
        .I1(\s_q_reg[24]_0 [22]),
        .I2(\s_q_reg[24]_0 [23]),
        .O(g0_b0_i_12_n_0));
  LUT6 #(
    .INIT(64'h0000000001000000)) 
    g0_b0_i_13
       (.I0(\s_q_reg[24]_0 [18]),
        .I1(\s_q_reg[24]_0 [19]),
        .I2(\s_q_reg[24]_0 [24]),
        .I3(\s_q_reg[24]_0 [12]),
        .I4(\s_q_reg[24]_0 [17]),
        .I5(g0_b0_i_31_n_0),
        .O(g0_b0_i_13_n_0));
  LUT6 #(
    .INIT(64'hAAAAAEAA00000000)) 
    g0_b0_i_14
       (.I0(g0_b0_i_34_n_0),
        .I1(g0_b0_i_28_n_0),
        .I2(\s_q_reg[24]_0 [21]),
        .I3(\s_q_reg[24]_0 [13]),
        .I4(\s_q_reg[24]_0 [19]),
        .I5(\s_q_reg[24]_0 [18]),
        .O(g0_b0_i_14_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFAABAAAAA)) 
    g0_b0_i_15
       (.I0(g0_b0_i_35_n_0),
        .I1(\s_q_reg[24]_0 [23]),
        .I2(\s_q_reg[24]_0 [22]),
        .I3(\s_q_reg[24]_0 [24]),
        .I4(\s_q_reg[24]_0 [18]),
        .I5(g0_b0_i_36_n_0),
        .O(g0_b0_i_15_n_0));
  LUT3 #(
    .INIT(8'h02)) 
    g0_b0_i_16
       (.I0(\s_q_reg[24]_0 [16]),
        .I1(\s_q_reg[24]_0 [23]),
        .I2(\s_q_reg[24]_0 [21]),
        .O(g0_b0_i_16_n_0));
  LUT6 #(
    .INIT(64'h0A0A03000A0A0000)) 
    g0_b0_i_17
       (.I0(\s_q_reg[24]_0 [23]),
        .I1(g0_b0_i_31_n_0),
        .I2(\s_q_reg[24]_0 [24]),
        .I3(\s_q_reg[24]_0 [14]),
        .I4(\s_q_reg[24]_0 [19]),
        .I5(\s_q_reg[24]_0 [18]),
        .O(g0_b0_i_17_n_0));
  LUT6 #(
    .INIT(64'hA0A1A0A0A0A0A0A0)) 
    g0_b0_i_18
       (.I0(\s_q_reg[24]_0 [24]),
        .I1(\s_q_reg[24]_0 [22]),
        .I2(\s_q_reg[24]_0 [20]),
        .I3(\s_q_reg[24]_0 [21]),
        .I4(\s_q_reg[24]_0 [19]),
        .I5(\s_q_reg[24]_0 [15]),
        .O(g0_b0_i_18_n_0));
  LUT6 #(
    .INIT(64'hFFFF88C8888888C8)) 
    g0_b0_i_19
       (.I0(g0_b0_i_37_n_0),
        .I1(g0_b0_i_16_n_0),
        .I2(\s_q_reg[24]_0 [19]),
        .I3(\s_q_reg[24]_0 [20]),
        .I4(\s_q_reg[24]_0 [24]),
        .I5(\s_q_reg[24]_0 [21]),
        .O(g0_b0_i_19_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFEEE)) 
    g0_b0_i_2
       (.I0(g0_b0_i_10_n_0),
        .I1(g0_b0_i_11_n_0),
        .I2(\s_q_reg[24]_0 [17]),
        .I3(g0_b0_i_12_n_0),
        .I4(g0_b0_i_13_n_0),
        .I5(g0_b0_i_14_n_0),
        .O(\g_seed_lut.idx_c [1]));
  LUT6 #(
    .INIT(64'hEEEFEEEEEEEEEEEE)) 
    g0_b0_i_20
       (.I0(g0_b0_i_38_n_0),
        .I1(g0_b0_i_39_n_0),
        .I2(\g_seed_lut.sh_r[0]_i_3_n_0 ),
        .I3(\s_q_reg[24]_0 [21]),
        .I4(\s_q_reg[24]_0 [20]),
        .I5(\s_q_reg[24]_0 [17]),
        .O(g0_b0_i_20_n_0));
  LUT6 #(
    .INIT(64'h2200220022F02200)) 
    g0_b0_i_21
       (.I0(g0_b0_i_40_n_0),
        .I1(\s_q_reg[24]_0 [23]),
        .I2(g0_b0_i_16_n_0),
        .I3(\s_q_reg[24]_0 [19]),
        .I4(\s_q_reg[24]_0 [18]),
        .I5(\g_seed_lut.sh_r[0]_i_3_n_0 ),
        .O(g0_b0_i_21_n_0));
  LUT6 #(
    .INIT(64'h202F202020202020)) 
    g0_b0_i_22
       (.I0(\s_q_reg[24]_0 [20]),
        .I1(\s_q_reg[24]_0 [23]),
        .I2(\s_q_reg[24]_0 [22]),
        .I3(\s_q_reg[24]_0 [24]),
        .I4(\s_q_reg[24]_0 [19]),
        .I5(\s_q_reg[24]_0 [21]),
        .O(g0_b0_i_22_n_0));
  LUT5 #(
    .INIT(32'h500C5000)) 
    g0_b0_i_23
       (.I0(\s_q_reg[24]_0 [24]),
        .I1(\s_q_reg[24]_0 [16]),
        .I2(\s_q_reg[24]_0 [23]),
        .I3(\s_q_reg[24]_0 [21]),
        .I4(g0_b0_i_41_n_0),
        .O(g0_b0_i_23_n_0));
  LUT6 #(
    .INIT(64'h0000000044F04400)) 
    g0_b0_i_24
       (.I0(\s_q_reg[24]_0 [24]),
        .I1(\s_q_reg[24]_0 [20]),
        .I2(g0_b0_i_40_n_0),
        .I3(\s_q_reg[24]_0 [18]),
        .I4(\s_q_reg[24]_0 [15]),
        .I5(g0_b0_i_42_n_0),
        .O(g0_b0_i_24_n_0));
  LUT6 #(
    .INIT(64'h000022220000F000)) 
    g0_b0_i_25
       (.I0(\s_q_reg[24]_0 [20]),
        .I1(\s_q_reg[24]_0 [24]),
        .I2(g0_b0_i_40_n_0),
        .I3(\s_q_reg[24]_0 [18]),
        .I4(\s_q_reg[24]_0 [23]),
        .I5(\s_q_reg[24]_0 [21]),
        .O(g0_b0_i_25_n_0));
  LUT6 #(
    .INIT(64'h008C008800000000)) 
    g0_b0_i_26
       (.I0(\s_q_reg[24]_0 [17]),
        .I1(g0_b0_i_16_n_0),
        .I2(\s_q_reg[24]_0 [18]),
        .I3(\s_q_reg[24]_0 [19]),
        .I4(\s_q_reg[24]_0 [15]),
        .I5(g0_b0_i_28_n_0),
        .O(g0_b0_i_26_n_0));
  LUT6 #(
    .INIT(64'hFFFF0000000088A8)) 
    g0_b0_i_27
       (.I0(\s_q_reg[24]_0 [19]),
        .I1(\s_q_reg[24]_0 [20]),
        .I2(\s_q_reg[24]_0 [18]),
        .I3(\s_q_reg[24]_0 [21]),
        .I4(\s_q_reg[24]_0 [23]),
        .I5(\g_seed_lut.sh_r[0]_i_3_n_0 ),
        .O(g0_b0_i_27_n_0));
  LUT3 #(
    .INIT(8'h01)) 
    g0_b0_i_28
       (.I0(\s_q_reg[24]_0 [24]),
        .I1(\s_q_reg[24]_0 [22]),
        .I2(\s_q_reg[24]_0 [20]),
        .O(g0_b0_i_28_n_0));
  LUT6 #(
    .INIT(64'hA0A0ACA0A0A0A0A0)) 
    g0_b0_i_29
       (.I0(\s_q_reg[24]_0 [18]),
        .I1(g0_b0_i_16_n_0),
        .I2(\s_q_reg[24]_0 [24]),
        .I3(\s_q_reg[24]_0 [10]),
        .I4(\s_q_reg[24]_0 [20]),
        .I5(g0_b0_i_43_n_0),
        .O(g0_b0_i_29_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFAAEA)) 
    g0_b0_i_3
       (.I0(g0_b0_i_15_n_0),
        .I1(g0_b0_i_16_n_0),
        .I2(\s_q_reg[24]_0 [20]),
        .I3(\s_q_reg[24]_0 [22]),
        .I4(g0_b0_i_17_n_0),
        .I5(g0_b0_i_18_n_0),
        .O(\g_seed_lut.idx_c [2]));
  LUT6 #(
    .INIT(64'h88888888F8888888)) 
    g0_b0_i_30
       (.I0(\s_q_reg[24]_0 [16]),
        .I1(g0_b0_i_12_n_0),
        .I2(g0_b0_i_28_n_0),
        .I3(\s_q_reg[24]_0 [19]),
        .I4(\s_q_reg[24]_0 [13]),
        .I5(g0_b0_i_42_n_0),
        .O(g0_b0_i_30_n_0));
  LUT3 #(
    .INIT(8'hFE)) 
    g0_b0_i_31
       (.I0(\s_q_reg[24]_0 [23]),
        .I1(\s_q_reg[24]_0 [21]),
        .I2(\s_q_reg[24]_0 [20]),
        .O(g0_b0_i_31_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    g0_b0_i_32
       (.I0(\s_q_reg[24]_0 [18]),
        .I1(\s_q_reg[24]_0 [19]),
        .O(g0_b0_i_32_n_0));
  LUT6 #(
    .INIT(64'h0000000000002000)) 
    g0_b0_i_33
       (.I0(g0_b0_i_28_n_0),
        .I1(\s_q_reg[24]_0 [23]),
        .I2(\s_q_reg[24]_0 [16]),
        .I3(\s_q_reg[24]_0 [11]),
        .I4(\s_q_reg[24]_0 [17]),
        .I5(\g_seed_lut.sh_r[1]_i_2_n_0 ),
        .O(g0_b0_i_33_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    g0_b0_i_34
       (.I0(\s_q_reg[24]_0 [23]),
        .I1(\s_q_reg[24]_0 [24]),
        .O(g0_b0_i_34_n_0));
  LUT6 #(
    .INIT(64'h0010000000000000)) 
    g0_b0_i_35
       (.I0(\s_q_reg[24]_0 [18]),
        .I1(\s_q_reg[24]_0 [19]),
        .I2(\s_q_reg[24]_0 [13]),
        .I3(\s_q_reg[24]_0 [23]),
        .I4(\s_q_reg[24]_0 [17]),
        .I5(g0_b0_i_28_n_0),
        .O(g0_b0_i_35_n_0));
  LUT6 #(
    .INIT(64'h0A0A00000A0A0C00)) 
    g0_b0_i_36
       (.I0(g0_b0_i_44_n_0),
        .I1(g0_b0_i_16_n_0),
        .I2(\g_seed_lut.sh_r[0]_i_3_n_0 ),
        .I3(\s_q_reg[24]_0 [12]),
        .I4(\s_q_reg[24]_0 [17]),
        .I5(\g_seed_lut.sh_r[1]_i_2_n_0 ),
        .O(g0_b0_i_36_n_0));
  LUT6 #(
    .INIT(64'h0000000000000002)) 
    g0_b0_i_37
       (.I0(\s_q_reg[24]_0 [13]),
        .I1(\s_q_reg[24]_0 [17]),
        .I2(\s_q_reg[24]_0 [18]),
        .I3(\s_q_reg[24]_0 [20]),
        .I4(\s_q_reg[24]_0 [22]),
        .I5(\s_q_reg[24]_0 [24]),
        .O(g0_b0_i_37_n_0));
  LUT6 #(
    .INIT(64'hAAAA0000AAAAC000)) 
    g0_b0_i_38
       (.I0(g0_b0_i_12_n_0),
        .I1(g0_b0_i_45_n_0),
        .I2(\s_q_reg[24]_0 [17]),
        .I3(\s_q_reg[24]_0 [14]),
        .I4(\s_q_reg[24]_0 [19]),
        .I5(\s_q_reg[24]_0 [18]),
        .O(g0_b0_i_38_n_0));
  LUT6 #(
    .INIT(64'h5001500050005000)) 
    g0_b0_i_39
       (.I0(\s_q_reg[24]_0 [24]),
        .I1(\s_q_reg[24]_0 [22]),
        .I2(\s_q_reg[24]_0 [20]),
        .I3(\s_q_reg[24]_0 [23]),
        .I4(\s_q_reg[24]_0 [15]),
        .I5(g0_b0_i_32_n_0),
        .O(g0_b0_i_39_n_0));
  LUT6 #(
    .INIT(64'hEEEEEEEEEEFEEEEE)) 
    g0_b0_i_4
       (.I0(g0_b0_i_19_n_0),
        .I1(g0_b0_i_20_n_0),
        .I2(\s_q_reg[24]_0 [21]),
        .I3(\s_q_reg[24]_0 [23]),
        .I4(\s_q_reg[24]_0 [18]),
        .I5(\s_q_reg[24]_0 [22]),
        .O(\g_seed_lut.idx_c [3]));
  LUT4 #(
    .INIT(16'h0100)) 
    g0_b0_i_40
       (.I0(\s_q_reg[24]_0 [20]),
        .I1(\s_q_reg[24]_0 [22]),
        .I2(\s_q_reg[24]_0 [24]),
        .I3(\s_q_reg[24]_0 [17]),
        .O(g0_b0_i_40_n_0));
  LUT6 #(
    .INIT(64'h0000000000000002)) 
    g0_b0_i_41
       (.I0(\s_q_reg[24]_0 [14]),
        .I1(\s_q_reg[24]_0 [17]),
        .I2(\s_q_reg[24]_0 [19]),
        .I3(\s_q_reg[24]_0 [20]),
        .I4(\s_q_reg[24]_0 [22]),
        .I5(\s_q_reg[24]_0 [24]),
        .O(g0_b0_i_41_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    g0_b0_i_42
       (.I0(\s_q_reg[24]_0 [21]),
        .I1(\s_q_reg[24]_0 [23]),
        .O(g0_b0_i_42_n_0));
  LUT3 #(
    .INIT(8'h01)) 
    g0_b0_i_43
       (.I0(\s_q_reg[24]_0 [19]),
        .I1(\s_q_reg[24]_0 [18]),
        .I2(\s_q_reg[24]_0 [17]),
        .O(g0_b0_i_43_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    g0_b0_i_44
       (.I0(\s_q_reg[24]_0 [21]),
        .I1(\s_q_reg[24]_0 [23]),
        .O(g0_b0_i_44_n_0));
  LUT4 #(
    .INIT(16'h0001)) 
    g0_b0_i_45
       (.I0(\s_q_reg[24]_0 [23]),
        .I1(\s_q_reg[24]_0 [21]),
        .I2(\s_q_reg[24]_0 [24]),
        .I3(\s_q_reg[24]_0 [22]),
        .O(g0_b0_i_45_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFEFEFE)) 
    g0_b0_i_5
       (.I0(g0_b0_i_21_n_0),
        .I1(g0_b0_i_22_n_0),
        .I2(g0_b0_i_23_n_0),
        .I3(\s_q_reg[24]_0 [24]),
        .I4(\s_q_reg[24]_0 [22]),
        .I5(g0_b0_i_24_n_0),
        .O(\g_seed_lut.idx_c [4]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFBAAA)) 
    g0_b0_i_6
       (.I0(g0_b0_i_25_n_0),
        .I1(\s_q_reg[24]_0 [24]),
        .I2(\s_q_reg[24]_0 [22]),
        .I3(\s_q_reg[24]_0 [21]),
        .I4(g0_b0_i_26_n_0),
        .I5(g0_b0_i_27_n_0),
        .O(\g_seed_lut.idx_c [5]));
  LUT6 #(
    .INIT(64'h0010000000000000)) 
    g0_b0_i_7
       (.I0(\s_q_reg[24]_0 [18]),
        .I1(\s_q_reg[24]_0 [19]),
        .I2(\s_q_reg[24]_0 [11]),
        .I3(\s_q_reg[24]_0 [21]),
        .I4(\s_q_reg[24]_0 [17]),
        .I5(g0_b0_i_28_n_0),
        .O(g0_b0_i_7_n_0));
  LUT6 #(
    .INIT(64'h0023002000200020)) 
    g0_b0_i_8
       (.I0(\s_q_reg[24]_0 [15]),
        .I1(\s_q_reg[24]_0 [23]),
        .I2(\s_q_reg[24]_0 [21]),
        .I3(\g_seed_lut.sh_r[0]_i_3_n_0 ),
        .I4(\s_q_reg[24]_0 [14]),
        .I5(\s_q_reg[24]_0 [20]),
        .O(g0_b0_i_8_n_0));
  LUT6 #(
    .INIT(64'hEEEFEEEEEEEEEEEE)) 
    g0_b0_i_9
       (.I0(g0_b0_i_29_n_0),
        .I1(g0_b0_i_30_n_0),
        .I2(g0_b0_i_31_n_0),
        .I3(\s_q_reg[24]_0 [22]),
        .I4(\s_q_reg[24]_0 [12]),
        .I5(g0_b0_i_32_n_0),
        .O(g0_b0_i_9_n_0));
  LUT6 #(
    .INIT(64'hA7B61E3B3718DF19)) 
    g0_b1
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b1_n_0));
  LUT6 #(
    .INIT(64'h8F1E39C66666DA55)) 
    g0_b10
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b10_n_0));
  LUT6 #(
    .INIT(64'h80FE07C1E1E1C633)) 
    g0_b11
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b11_n_0));
  LUT6 #(
    .INIT(64'h8001FFC01FE03E0F)) 
    g0_b12
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b12_n_0));
  LUT6 #(
    .INIT(64'h8000003FFFE001FF)) 
    g0_b13
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b13_n_0));
  LUT6 #(
    .INIT(64'h80000000001FFFFF)) 
    g0_b14
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b14_n_0));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    g0_b15
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b15_n_0));
  LUT6 #(
    .INIT(64'hA1FF163F499733AB)) 
    g0_b2
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b2_n_0));
  LUT6 #(
    .INIT(64'h8249D7A6B69AA1AF)) 
    g0_b3
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b3_n_0));
  LUT6 #(
    .INIT(64'h942F6C7C49500C12)) 
    g0_b4
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b4_n_0));
  LUT6 #(
    .INIT(64'h8D4F2817D094471A)) 
    g0_b5
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b5_n_0));
  LUT6 #(
    .INIT(64'h8325B00D6047D758)) 
    g0_b6
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b6_n_0));
  LUT6 #(
    .INIT(64'h80E36AA9803298CC)) 
    g0_b7
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b7_n_0));
  LUT6 #(
    .INIT(64'hD54A4CCE000E4A90)) 
    g0_b8
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b8_n_0));
  LUT6 #(
    .INIT(64'hB326DA5AAAAB6CE0)) 
    g0_b9
       (.I0(\g_seed_lut.idx_c [0]),
        .I1(\g_seed_lut.idx_c [1]),
        .I2(\g_seed_lut.idx_c [2]),
        .I3(\g_seed_lut.idx_c [3]),
        .I4(\g_seed_lut.idx_c [4]),
        .I5(\g_seed_lut.idx_c [5]),
        .O(g0_b9_n_0));
  FDRE \g_seed_lut.seed_hi_r_reg[0] 
       (.C(clk),
        .CE(s_q),
        .D(g0_b0_n_0),
        .Q(\g_seed_lut.seed_hi_r [0]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[10] 
       (.C(clk),
        .CE(s_q),
        .D(g0_b10_n_0),
        .Q(\g_seed_lut.seed_hi_r [10]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[11] 
       (.C(clk),
        .CE(s_q),
        .D(g0_b11_n_0),
        .Q(\g_seed_lut.seed_hi_r [11]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[12] 
       (.C(clk),
        .CE(s_q),
        .D(g0_b12_n_0),
        .Q(\g_seed_lut.seed_hi_r [12]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[13] 
       (.C(clk),
        .CE(s_q),
        .D(g0_b13_n_0),
        .Q(\g_seed_lut.seed_hi_r [13]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[14] 
       (.C(clk),
        .CE(s_q),
        .D(g0_b14_n_0),
        .Q(\g_seed_lut.seed_hi_r [14]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[15] 
       (.C(clk),
        .CE(s_q),
        .D(g0_b15_n_0),
        .Q(\g_seed_lut.seed_hi_r [15]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[1] 
       (.C(clk),
        .CE(s_q),
        .D(g0_b1_n_0),
        .Q(\g_seed_lut.seed_hi_r [1]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[2] 
       (.C(clk),
        .CE(s_q),
        .D(g0_b2_n_0),
        .Q(\g_seed_lut.seed_hi_r [2]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[3] 
       (.C(clk),
        .CE(s_q),
        .D(g0_b3_n_0),
        .Q(\g_seed_lut.seed_hi_r [3]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[4] 
       (.C(clk),
        .CE(s_q),
        .D(g0_b4_n_0),
        .Q(\g_seed_lut.seed_hi_r [4]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[5] 
       (.C(clk),
        .CE(s_q),
        .D(g0_b5_n_0),
        .Q(\g_seed_lut.seed_hi_r [5]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[6] 
       (.C(clk),
        .CE(s_q),
        .D(g0_b6_n_0),
        .Q(\g_seed_lut.seed_hi_r [6]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[7] 
       (.C(clk),
        .CE(s_q),
        .D(g0_b7_n_0),
        .Q(\g_seed_lut.seed_hi_r [7]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[8] 
       (.C(clk),
        .CE(s_q),
        .D(g0_b8_n_0),
        .Q(\g_seed_lut.seed_hi_r [8]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[9] 
       (.C(clk),
        .CE(s_q),
        .D(g0_b9_n_0),
        .Q(\g_seed_lut.seed_hi_r [9]),
        .R(1'b0));
  LUT3 #(
    .INIT(8'hBA)) 
    \g_seed_lut.sh_r[0]_i_1 
       (.I0(\g_seed_lut.sh_r[0]_i_2_n_0 ),
        .I1(\s_q_reg[24]_0 [24]),
        .I2(\s_q_reg[24]_0 [23]),
        .O(\g_seed_lut.sh_c [0]));
  LUT6 #(
    .INIT(64'h0000AAEF0000AAEE)) 
    \g_seed_lut.sh_r[0]_i_2 
       (.I0(\s_q_reg[24]_0 [21]),
        .I1(\s_q_reg[24]_0 [19]),
        .I2(\s_q_reg[24]_0 [18]),
        .I3(\s_q_reg[24]_0 [20]),
        .I4(\g_seed_lut.sh_r[0]_i_3_n_0 ),
        .I5(\s_q_reg[24]_0 [17]),
        .O(\g_seed_lut.sh_r[0]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \g_seed_lut.sh_r[0]_i_3 
       (.I0(\s_q_reg[24]_0 [22]),
        .I1(\s_q_reg[24]_0 [24]),
        .O(\g_seed_lut.sh_r[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00EE00EE00EE00FE)) 
    \g_seed_lut.sh_r[1]_i_1 
       (.I0(\s_q_reg[24]_0 [23]),
        .I1(\s_q_reg[24]_0 [22]),
        .I2(\g_seed_lut.sh_r[1]_i_2_n_0 ),
        .I3(\s_q_reg[24]_0 [24]),
        .I4(\s_q_reg[24]_0 [21]),
        .I5(\s_q_reg[24]_0 [20]),
        .O(\g_seed_lut.sh_c [1]));
  LUT2 #(
    .INIT(4'hE)) 
    \g_seed_lut.sh_r[1]_i_2 
       (.I0(\s_q_reg[24]_0 [18]),
        .I1(\s_q_reg[24]_0 [19]),
        .O(\g_seed_lut.sh_r[1]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00FF00FE)) 
    \g_seed_lut.sh_r[2]_i_1 
       (.I0(\s_q_reg[24]_0 [23]),
        .I1(\s_q_reg[24]_0 [21]),
        .I2(\s_q_reg[24]_0 [20]),
        .I3(\s_q_reg[24]_0 [24]),
        .I4(\s_q_reg[24]_0 [22]),
        .O(\g_seed_lut.sh_c [2]));
  LUT4 #(
    .INIT(16'h0004)) 
    \g_seed_lut.sh_r[3]_i_1 
       (.I0(st[2]),
        .I1(Q[2]),
        .I2(st[1]),
        .I3(st[0]),
        .O(s_q));
  FDRE \g_seed_lut.sh_r_reg[0] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_c [0]),
        .Q(\g_seed_lut.sh_r [0]),
        .R(1'b0));
  FDRE \g_seed_lut.sh_r_reg[1] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_c [1]),
        .Q(\g_seed_lut.sh_r [1]),
        .R(1'b0));
  FDRE \g_seed_lut.sh_r_reg[2] 
       (.C(clk),
        .CE(s_q),
        .D(\g_seed_lut.sh_c [2]),
        .Q(\g_seed_lut.sh_r [2]),
        .R(1'b0));
  FDRE \g_seed_lut.sh_r_reg[3] 
       (.C(clk),
        .CE(s_q),
        .D(\s_q_reg[24]_0 [24]),
        .Q(\g_seed_lut.sh_r [3]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hFFFFFFFF55DF0000)) 
    iss_run_i_1
       (.I0(rd_is_last_reg_2),
        .I1(iss_run_reg_0),
        .I2(Q[0]),
        .I3(Q[3]),
        .I4(iss_run_reg_1),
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
       (.I0(\it_cnt_reg_n_0_[1] ),
        .I1(\it_cnt_reg_n_0_[0] ),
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
        .I3(Q[2]),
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
       (.I0(\s_q_reg_n_0_[0] ),
        .I1(st[0]),
        .I2(rm0_carry__4_0[0]),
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
        .I1(Q[0]),
        .O(\mul_b_reg[24]_0 [7]));
  LUT2 #(
    .INIT(4'h2)) 
    p_hi_reg_i_2
       (.I0(\mul_b_reg[24]_1 [23]),
        .I1(Q[0]),
        .O(\mul_b_reg[24]_0 [6]));
  LUT2 #(
    .INIT(4'h2)) 
    p_hi_reg_i_3
       (.I0(\mul_b_reg[24]_1 [22]),
        .I1(Q[0]),
        .O(\mul_b_reg[24]_0 [5]));
  LUT2 #(
    .INIT(4'h2)) 
    p_hi_reg_i_4
       (.I0(\mul_b_reg[24]_1 [21]),
        .I1(Q[0]),
        .O(\mul_b_reg[24]_0 [4]));
  LUT2 #(
    .INIT(4'h2)) 
    p_hi_reg_i_5
       (.I0(\mul_b_reg[24]_1 [20]),
        .I1(Q[0]),
        .O(\mul_b_reg[24]_0 [3]));
  LUT2 #(
    .INIT(4'h2)) 
    p_hi_reg_i_6
       (.I0(\mul_b_reg[24]_1 [19]),
        .I1(Q[0]),
        .O(\mul_b_reg[24]_0 [2]));
  LUT2 #(
    .INIT(4'h2)) 
    p_hi_reg_i_7
       (.I0(\mul_b_reg[24]_1 [18]),
        .I1(Q[0]),
        .O(\mul_b_reg[24]_0 [1]));
  LUT2 #(
    .INIT(4'h2)) 
    p_hi_reg_i_8
       (.I0(\mul_b_reg[24]_1 [17]),
        .I1(Q[0]),
        .O(\mul_b_reg[24]_0 [0]));
  LUT4 #(
    .INIT(16'h9AAA)) 
    \rd_cnt[6]_i_1 
       (.I0(\rd_cnt_reg[7] [6]),
        .I1(\rd_cnt[7]_i_3_n_0 ),
        .I2(\rd_cnt_reg[7] [4]),
        .I3(\rd_cnt_reg[7] [5]),
        .O(D[0]));
  LUT5 #(
    .INIT(32'hAAAEAAAA)) 
    \rd_cnt[7]_i_1 
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(st[1]),
        .I3(st[0]),
        .I4(st[2]),
        .O(SR));
  LUT5 #(
    .INIT(32'h9AAAAAAA)) 
    \rd_cnt[7]_i_2 
       (.I0(\rd_cnt_reg[7] [7]),
        .I1(\rd_cnt[7]_i_3_n_0 ),
        .I2(\rd_cnt_reg[7] [6]),
        .I3(\rd_cnt_reg[7] [5]),
        .I4(\rd_cnt_reg[7] [4]),
        .O(D[1]));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \rd_cnt[7]_i_3 
       (.I0(\rd_cnt_reg[7] [2]),
        .I1(\rd_cnt_reg[7] [0]),
        .I2(\rd_cnt_reg[7] [1]),
        .I3(\rd_cnt_reg[7] [3]),
        .O(\rd_cnt[7]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hACAFACA0)) 
    rd_is_last_i_1
       (.I0(rd_is_last_i_2_n_0),
        .I1(rd_is_last_i_3_n_0),
        .I2(SR),
        .I3(E),
        .I4(rd_is_last_reg_2),
        .O(rd_is_last_reg));
  LUT3 #(
    .INIT(8'h10)) 
    rd_is_last_i_2
       (.I0(rd_is_last_reg_1[1]),
        .I1(rd_is_last_reg_1[0]),
        .I2(rd_is_last_i_4_n_0),
        .O(rd_is_last_i_2_n_0));
  LUT6 #(
    .INIT(64'h8200008200000000)) 
    rd_is_last_i_3
       (.I0(rd_is_last_i_5_n_0),
        .I1(D[1]),
        .I2(rd_is_last_reg_1[7]),
        .I3(D[0]),
        .I4(rd_is_last_reg_1[6]),
        .I5(rd_is_last_i_6_n_0),
        .O(rd_is_last_i_3_n_0));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    rd_is_last_i_4
       (.I0(rd_is_last_reg_1[4]),
        .I1(rd_is_last_reg_1[5]),
        .I2(rd_is_last_reg_1[2]),
        .I3(rd_is_last_reg_1[3]),
        .I4(rd_is_last_reg_1[7]),
        .I5(rd_is_last_reg_1[6]),
        .O(rd_is_last_i_4_n_0));
  LUT6 #(
    .INIT(64'h8148844824122112)) 
    rd_is_last_i_5
       (.I0(rd_is_last_reg_1[3]),
        .I1(\rd_cnt_reg[7] [5]),
        .I2(rd_is_last_i_7_n_0),
        .I3(\rd_cnt_reg[7] [3]),
        .I4(\rd_cnt_reg[7] [4]),
        .I5(rd_is_last_reg_1[5]),
        .O(rd_is_last_i_5_n_0));
  LUT6 #(
    .INIT(64'h6006066000000000)) 
    rd_is_last_i_6
       (.I0(\rd_cnt_reg[7] [0]),
        .I1(rd_is_last_reg_1[0]),
        .I2(rd_is_last_reg_1[4]),
        .I3(\rd_cnt[7]_i_3_n_0 ),
        .I4(\rd_cnt_reg[7] [4]),
        .I5(rd_is_last_i_8_n_0),
        .O(rd_is_last_i_6_n_0));
  LUT3 #(
    .INIT(8'h7F)) 
    rd_is_last_i_7
       (.I0(\rd_cnt_reg[7] [1]),
        .I1(\rd_cnt_reg[7] [0]),
        .I2(\rd_cnt_reg[7] [2]),
        .O(rd_is_last_i_7_n_0));
  LUT5 #(
    .INIT(32'h18844221)) 
    rd_is_last_i_8
       (.I0(rd_is_last_reg_1[1]),
        .I1(\rd_cnt_reg[7] [2]),
        .I2(\rd_cnt_reg[7] [1]),
        .I3(\rd_cnt_reg[7] [0]),
        .I4(rd_is_last_reg_1[2]),
        .O(rd_is_last_i_8_n_0));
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
        .I1(rm0_carry__4_0[8]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__0_i_1_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__0_i_2
       (.I0(out[6]),
        .I1(rm0_carry__4_0[7]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__0_i_2_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__0_i_3
       (.I0(out[5]),
        .I1(rm0_carry__4_0[6]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__0_i_3_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__0_i_4
       (.I0(out[4]),
        .I1(rm0_carry__4_0[5]),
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
        .I1(rm0_carry__4_0[12]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__1_i_1_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__1_i_2
       (.I0(out[10]),
        .I1(rm0_carry__4_0[11]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__1_i_2_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__1_i_3
       (.I0(out[9]),
        .I1(rm0_carry__4_0[10]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__1_i_3_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__1_i_4
       (.I0(out[8]),
        .I1(rm0_carry__4_0[9]),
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
        .I1(rm0_carry__4_0[16]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__2_i_1_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__2_i_2
       (.I0(out[14]),
        .I1(rm0_carry__4_0[15]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__2_i_2_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__2_i_3
       (.I0(out[13]),
        .I1(rm0_carry__4_0[14]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__2_i_3_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__2_i_4
       (.I0(out[12]),
        .I1(rm0_carry__4_0[13]),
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
        .I1(rm0_carry__4_0[20]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__3_i_1_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__3_i_2
       (.I0(out[18]),
        .I1(rm0_carry__4_0[19]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__3_i_2_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__3_i_3
       (.I0(out[17]),
        .I1(rm0_carry__4_0[18]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__3_i_3_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__3_i_4
       (.I0(out[16]),
        .I1(rm0_carry__4_0[17]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__3_i_4_n_0));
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
        .I1(rm0_carry__4_0[24]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__4_i_1_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__4_i_2
       (.I0(out[22]),
        .I1(rm0_carry__4_0[23]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__4_i_2_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__4_i_3
       (.I0(out[21]),
        .I1(rm0_carry__4_0[22]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__4_i_3_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__4_i_4
       (.I0(out[20]),
        .I1(rm0_carry__4_0[21]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__4_i_4_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry_i_1
       (.I0(out[3]),
        .I1(rm0_carry__4_0[4]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry_i_1_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry_i_2
       (.I0(out[2]),
        .I1(rm0_carry__4_0[3]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry_i_2_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry_i_3
       (.I0(out[1]),
        .I1(rm0_carry__4_0[2]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry_i_3_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry_i_4
       (.I0(out[0]),
        .I1(rm0_carry__4_0[1]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry_i_4_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFCCF5CC55)) 
    \rm[0]_i_1 
       (.I0(\g_seed_lut.sh_r [3]),
        .I1(in8[0]),
        .I2(\rm[0]_i_2_n_0 ),
        .I3(st[1]),
        .I4(\g_seed_lut.sh_r [2]),
        .I5(\rm[0]_i_3_n_0 ),
        .O(\rm[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h3E0E3202)) 
    \rm[0]_i_2 
       (.I0(\g_seed_lut.seed_hi_r [4]),
        .I1(\g_seed_lut.sh_r [0]),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.seed_hi_r [6]),
        .I4(\g_seed_lut.seed_hi_r [5]),
        .O(\rm[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h000050FF00005044)) 
    \rm[0]_i_3 
       (.I0(\rm[4]_i_5_n_0 ),
        .I1(\g_seed_lut.seed_hi_r [3]),
        .I2(\g_seed_lut.seed_hi_r [7]),
        .I3(\g_seed_lut.sh_r [2]),
        .I4(st[1]),
        .I5(\rm[4]_i_4_n_0 ),
        .O(\rm[0]_i_3_n_0 ));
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
    .INIT(32'hFFFFFEEE)) 
    \rm[13]_i_1 
       (.I0(\rm[13]_i_2_n_0 ),
        .I1(\rm[13]_i_3_n_0 ),
        .I2(in8[13]),
        .I3(st[1]),
        .I4(\rm[13]_i_4_n_0 ),
        .O(\rm[13]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFC00CC00CC00EE00)) 
    \rm[13]_i_2 
       (.I0(\g_seed_lut.seed_hi_r [5]),
        .I1(\rm[13]_i_5_n_0 ),
        .I2(\g_seed_lut.seed_hi_r [8]),
        .I3(\rm[23]_i_3_n_0 ),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\g_seed_lut.sh_r [0]),
        .O(\rm[13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFC00CC00CC00EE00)) 
    \rm[13]_i_3 
       (.I0(\g_seed_lut.seed_hi_r [9]),
        .I1(\rm[13]_i_6_n_0 ),
        .I2(\g_seed_lut.seed_hi_r [12]),
        .I3(\rm[18]_i_4_n_0 ),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\g_seed_lut.sh_r [0]),
        .O(\rm[13]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000AA00CC00F000)) 
    \rm[13]_i_4 
       (.I0(\g_seed_lut.seed_hi_r [14]),
        .I1(\g_seed_lut.seed_hi_r [15]),
        .I2(\g_seed_lut.seed_hi_r [13]),
        .I3(\rm[14]_i_2_n_0 ),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\g_seed_lut.sh_r [0]),
        .O(\rm[13]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h0AC0)) 
    \rm[13]_i_5 
       (.I0(\g_seed_lut.seed_hi_r [6]),
        .I1(\g_seed_lut.seed_hi_r [7]),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.sh_r [0]),
        .O(\rm[13]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h0AC0)) 
    \rm[13]_i_6 
       (.I0(\g_seed_lut.seed_hi_r [10]),
        .I1(\g_seed_lut.seed_hi_r [11]),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.sh_r [0]),
        .O(\rm[13]_i_6_n_0 ));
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
  LUT6 #(
    .INIT(64'hFFFFFFFFFF05FF01)) 
    \rm[1]_i_1 
       (.I0(st[1]),
        .I1(\g_seed_lut.sh_r [3]),
        .I2(\g_seed_lut.sh_r [2]),
        .I3(\rm[1]_i_2_n_0 ),
        .I4(\rm[5]_i_3_n_0 ),
        .I5(\rm[1]_i_3_n_0 ),
        .O(\rm[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00550055004F0044)) 
    \rm[1]_i_2 
       (.I0(\g_seed_lut.sh_r [3]),
        .I1(\g_seed_lut.seed_hi_r [0]),
        .I2(\g_seed_lut.sh_r [2]),
        .I3(st[1]),
        .I4(\g_seed_lut.seed_hi_r [4]),
        .I5(\rm[4]_i_5_n_0 ),
        .O(\rm[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hF8F8FF88F8F88888)) 
    \rm[1]_i_3 
       (.I0(\rm[7]_i_6_n_0 ),
        .I1(\g_seed_lut.seed_hi_r [8]),
        .I2(in8[1]),
        .I3(\g_seed_lut.sh_r [2]),
        .I4(st[1]),
        .I5(\rm[5]_i_6_n_0 ),
        .O(\rm[1]_i_3_n_0 ));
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
  LUT5 #(
    .INIT(32'hFFFFFFEA)) 
    \rm[2]_i_1 
       (.I0(\rm[2]_i_2_n_0 ),
        .I1(in8[2]),
        .I2(st[1]),
        .I3(\rm[2]_i_3_n_0 ),
        .I4(\rm[2]_i_4_n_0 ),
        .O(\rm[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \rm[2]_i_2 
       (.I0(\rm[6]_i_6_n_0 ),
        .I1(\rm[14]_i_6_n_0 ),
        .I2(\rm[6]_i_8_n_0 ),
        .I3(\rm[10]_i_7_n_0 ),
        .I4(\rm[2]_i_5_n_0 ),
        .I5(\rm[3]_i_4_n_0 ),
        .O(\rm[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAFAAAEAAAAAAAEA)) 
    \rm[2]_i_3 
       (.I0(\rm[23]_i_3_n_0 ),
        .I1(\g_seed_lut.seed_hi_r [2]),
        .I2(\rm[4]_i_6_n_0 ),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\g_seed_lut.seed_hi_r [4]),
        .O(\rm[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0300000000000808)) 
    \rm[2]_i_4 
       (.I0(\g_seed_lut.seed_hi_r [6]),
        .I1(\g_seed_lut.sh_r [2]),
        .I2(st[1]),
        .I3(\g_seed_lut.seed_hi_r [5]),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\g_seed_lut.sh_r [0]),
        .O(\rm[2]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \rm[2]_i_5 
       (.I0(\g_seed_lut.sh_r [0]),
        .I1(\g_seed_lut.sh_r [1]),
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
       (.I0(\rm[6]_i_7_n_0 ),
        .I1(\rm[3]_i_4_n_0 ),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\rm[14]_i_6_n_0 ),
        .I5(\rm[3]_i_5_n_0 ),
        .O(\rm[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF8C888C888C88)) 
    \rm[3]_i_3 
       (.I0(\rm[15]_i_5_n_0 ),
        .I1(\rm[10]_i_7_n_0 ),
        .I2(\rm[4]_i_5_n_0 ),
        .I3(\g_seed_lut.seed_hi_r [10]),
        .I4(\rm[4]_i_6_n_0 ),
        .I5(\rm[7]_i_7_n_0 ),
        .O(\rm[3]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h00CA)) 
    \rm[3]_i_4 
       (.I0(\g_seed_lut.seed_hi_r [3]),
        .I1(\g_seed_lut.seed_hi_r [7]),
        .I2(\g_seed_lut.sh_r [2]),
        .I3(st[1]),
        .O(\rm[3]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h4F44)) 
    \rm[3]_i_5 
       (.I0(\g_seed_lut.sh_r [0]),
        .I1(\g_seed_lut.seed_hi_r [1]),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.seed_hi_r [0]),
        .O(\rm[3]_i_5_n_0 ));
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
       (.I0(\rm[4]_i_4_n_0 ),
        .I1(\rm[14]_i_6_n_0 ),
        .I2(\rm[7]_i_5_n_0 ),
        .I3(\rm[4]_i_5_n_0 ),
        .I4(\g_seed_lut.seed_hi_r [8]),
        .I5(\rm[11]_i_3_n_0 ),
        .O(\rm[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF8C888C888C88)) 
    \rm[4]_i_3 
       (.I0(\rm[12]_i_6_n_0 ),
        .I1(\rm[10]_i_7_n_0 ),
        .I2(\rm[4]_i_5_n_0 ),
        .I3(\g_seed_lut.seed_hi_r [11]),
        .I4(\rm[4]_i_6_n_0 ),
        .I5(\rm[0]_i_2_n_0 ),
        .O(\rm[4]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h3E0E3202)) 
    \rm[4]_i_4 
       (.I0(\g_seed_lut.seed_hi_r [0]),
        .I1(\g_seed_lut.sh_r [0]),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.seed_hi_r [2]),
        .I4(\g_seed_lut.seed_hi_r [1]),
        .O(\rm[4]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \rm[4]_i_5 
       (.I0(\g_seed_lut.sh_r [0]),
        .I1(\g_seed_lut.sh_r [1]),
        .O(\rm[4]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \rm[4]_i_6 
       (.I0(\g_seed_lut.sh_r [2]),
        .I1(st[1]),
        .O(\rm[4]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFABAA)) 
    \rm[5]_i_1 
       (.I0(\rm[5]_i_2_n_0 ),
        .I1(\g_seed_lut.sh_r [3]),
        .I2(st[1]),
        .I3(\rm[5]_i_3_n_0 ),
        .I4(\rm[5]_i_4_n_0 ),
        .I5(\rm[5]_i_5_n_0 ),
        .O(\rm[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8C0C0C0C800C0C0C)) 
    \rm[5]_i_2 
       (.I0(\g_seed_lut.seed_hi_r [4]),
        .I1(\rm[14]_i_6_n_0 ),
        .I2(\g_seed_lut.sh_r [2]),
        .I3(\g_seed_lut.sh_r [1]),
        .I4(\g_seed_lut.sh_r [0]),
        .I5(\g_seed_lut.seed_hi_r [0]),
        .O(\rm[5]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h3E0E3202)) 
    \rm[5]_i_3 
       (.I0(\g_seed_lut.seed_hi_r [1]),
        .I1(\g_seed_lut.sh_r [0]),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.seed_hi_r [3]),
        .I4(\g_seed_lut.seed_hi_r [2]),
        .O(\rm[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF8888F8888888)) 
    \rm[5]_i_4 
       (.I0(\rm[10]_i_6_n_0 ),
        .I1(\g_seed_lut.seed_hi_r [8]),
        .I2(\rm[14]_i_5_n_0 ),
        .I3(\g_seed_lut.seed_hi_r [9]),
        .I4(\rm[10]_i_7_n_0 ),
        .I5(\rm[13]_i_6_n_0 ),
        .O(\rm[5]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hF8F888FFF8F88888)) 
    \rm[5]_i_5 
       (.I0(\rm[7]_i_6_n_0 ),
        .I1(\g_seed_lut.seed_hi_r [12]),
        .I2(in8[5]),
        .I3(\g_seed_lut.sh_r [2]),
        .I4(st[1]),
        .I5(\rm[5]_i_6_n_0 ),
        .O(\rm[5]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'h3E0E3202)) 
    \rm[5]_i_6 
       (.I0(\g_seed_lut.seed_hi_r [5]),
        .I1(\g_seed_lut.sh_r [0]),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.seed_hi_r [7]),
        .I4(\g_seed_lut.seed_hi_r [6]),
        .O(\rm[5]_i_6_n_0 ));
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
        .I2(\rm[6]_i_7_n_0 ),
        .I3(\g_seed_lut.sh_r [0]),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\rm[7]_i_5_n_0 ),
        .O(\rm[6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF8888F8888888)) 
    \rm[6]_i_4 
       (.I0(\rm[6]_i_8_n_0 ),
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
  LUT5 #(
    .INIT(32'h000022F2)) 
    \rm[6]_i_7 
       (.I0(\g_seed_lut.seed_hi_r [2]),
        .I1(\g_seed_lut.sh_r [3]),
        .I2(\g_seed_lut.seed_hi_r [6]),
        .I3(\g_seed_lut.sh_r [2]),
        .I4(st[1]),
        .O(\rm[6]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hE020)) 
    \rm[6]_i_8 
       (.I0(\g_seed_lut.seed_hi_r [8]),
        .I1(\g_seed_lut.sh_r [0]),
        .I2(\g_seed_lut.sh_r [1]),
        .I3(\g_seed_lut.seed_hi_r [9]),
        .O(\rm[6]_i_8_n_0 ));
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
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFEFEFE)) 
    \rm[9]_i_1 
       (.I0(\rm[9]_i_2_n_0 ),
        .I1(\rm[9]_i_3_n_0 ),
        .I2(\rm[9]_i_4_n_0 ),
        .I3(\g_seed_lut.seed_hi_r [4]),
        .I4(\rm[20]_i_2_n_0 ),
        .I5(\rm[9]_i_5_n_0 ),
        .O(\rm[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFC00CC00CC00EE00)) 
    \rm[9]_i_2 
       (.I0(\g_seed_lut.seed_hi_r [9]),
        .I1(\rm[13]_i_6_n_0 ),
        .I2(\g_seed_lut.seed_hi_r [12]),
        .I3(\rm[14]_i_2_n_0 ),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\g_seed_lut.sh_r [0]),
        .O(\rm[9]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFCC80CC80CC80)) 
    \rm[9]_i_3 
       (.I0(\rm[14]_i_5_n_0 ),
        .I1(\rm[10]_i_7_n_0 ),
        .I2(\g_seed_lut.seed_hi_r [13]),
        .I3(\rm[21]_i_2_n_0 ),
        .I4(st[1]),
        .I5(in8[9]),
        .O(\rm[9]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00AACCF000000000)) 
    \rm[9]_i_4 
       (.I0(\g_seed_lut.seed_hi_r [2]),
        .I1(\g_seed_lut.seed_hi_r [3]),
        .I2(\g_seed_lut.seed_hi_r [1]),
        .I3(\g_seed_lut.sh_r [1]),
        .I4(\g_seed_lut.sh_r [0]),
        .I5(\rm[23]_i_3_n_0 ),
        .O(\rm[9]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFC00CC00CC00EE00)) 
    \rm[9]_i_5 
       (.I0(\g_seed_lut.seed_hi_r [5]),
        .I1(\rm[13]_i_5_n_0 ),
        .I2(\g_seed_lut.seed_hi_r [8]),
        .I3(\rm[18]_i_4_n_0 ),
        .I4(\g_seed_lut.sh_r [1]),
        .I5(\g_seed_lut.sh_r [0]),
        .O(\rm[9]_i_5_n_0 ));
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
  LUT2 #(
    .INIT(4'hE)) 
    \s_q[16]_i_1 
       (.I0(\s_q_reg[24]_0 [16]),
        .I1(guard),
        .O(acc_p));
  LUT6 #(
    .INIT(64'h0000000000000002)) 
    \s_q[16]_i_2 
       (.I0(g0_b0_i_28_n_0),
        .I1(g0_b0_i_42_n_0),
        .I2(\s_q_reg[24]_0 [16]),
        .I3(\s_q_reg[24]_0 [17]),
        .I4(\s_q_reg[24]_0 [18]),
        .I5(\s_q_reg[24]_0 [19]),
        .O(guard));
  LUT5 #(
    .INIT(32'h00000200)) 
    \s_q[24]_i_1 
       (.I0(guard),
        .I1(st[0]),
        .I2(st[1]),
        .I3(Q[2]),
        .I4(st[2]),
        .O(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[0] 
       (.C(clk),
        .CE(s_q),
        .D(\s_q_reg[24]_0 [0]),
        .Q(\s_q_reg_n_0_[0] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[10] 
       (.C(clk),
        .CE(s_q),
        .D(\s_q_reg[24]_0 [10]),
        .Q(\s_q_reg_n_0_[10] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[11] 
       (.C(clk),
        .CE(s_q),
        .D(\s_q_reg[24]_0 [11]),
        .Q(\s_q_reg_n_0_[11] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[12] 
       (.C(clk),
        .CE(s_q),
        .D(\s_q_reg[24]_0 [12]),
        .Q(\s_q_reg_n_0_[12] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[13] 
       (.C(clk),
        .CE(s_q),
        .D(\s_q_reg[24]_0 [13]),
        .Q(\s_q_reg_n_0_[13] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[14] 
       (.C(clk),
        .CE(s_q),
        .D(\s_q_reg[24]_0 [14]),
        .Q(\s_q_reg_n_0_[14] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[15] 
       (.C(clk),
        .CE(s_q),
        .D(\s_q_reg[24]_0 [15]),
        .Q(\s_q_reg_n_0_[15] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[16] 
       (.C(clk),
        .CE(s_q),
        .D(acc_p),
        .Q(\s_q_reg_n_0_[16] ),
        .R(1'b0));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[17] 
       (.C(clk),
        .CE(s_q),
        .D(\s_q_reg[24]_0 [17]),
        .Q(\s_q_reg_n_0_[17] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[18] 
       (.C(clk),
        .CE(s_q),
        .D(\s_q_reg[24]_0 [18]),
        .Q(\s_q_reg_n_0_[18] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[19] 
       (.C(clk),
        .CE(s_q),
        .D(\s_q_reg[24]_0 [19]),
        .Q(\s_q_reg_n_0_[19] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[1] 
       (.C(clk),
        .CE(s_q),
        .D(\s_q_reg[24]_0 [1]),
        .Q(\s_q_reg_n_0_[1] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[20] 
       (.C(clk),
        .CE(s_q),
        .D(\s_q_reg[24]_0 [20]),
        .Q(\s_q_reg_n_0_[20] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[21] 
       (.C(clk),
        .CE(s_q),
        .D(\s_q_reg[24]_0 [21]),
        .Q(\s_q_reg_n_0_[21] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[22] 
       (.C(clk),
        .CE(s_q),
        .D(\s_q_reg[24]_0 [22]),
        .Q(\s_q_reg_n_0_[22] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[23] 
       (.C(clk),
        .CE(s_q),
        .D(\s_q_reg[24]_0 [23]),
        .Q(\s_q_reg_n_0_[23] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[24] 
       (.C(clk),
        .CE(s_q),
        .D(\s_q_reg[24]_0 [24]),
        .Q(\s_q_reg_n_0_[24] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[2] 
       (.C(clk),
        .CE(s_q),
        .D(\s_q_reg[24]_0 [2]),
        .Q(\s_q_reg_n_0_[2] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[3] 
       (.C(clk),
        .CE(s_q),
        .D(\s_q_reg[24]_0 [3]),
        .Q(\s_q_reg_n_0_[3] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[4] 
       (.C(clk),
        .CE(s_q),
        .D(\s_q_reg[24]_0 [4]),
        .Q(\s_q_reg_n_0_[4] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[5] 
       (.C(clk),
        .CE(s_q),
        .D(\s_q_reg[24]_0 [5]),
        .Q(\s_q_reg_n_0_[5] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[6] 
       (.C(clk),
        .CE(s_q),
        .D(\s_q_reg[24]_0 [6]),
        .Q(\s_q_reg_n_0_[6] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[7] 
       (.C(clk),
        .CE(s_q),
        .D(\s_q_reg[24]_0 [7]),
        .Q(\s_q_reg_n_0_[7] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[8] 
       (.C(clk),
        .CE(s_q),
        .D(\s_q_reg[24]_0 [8]),
        .Q(\s_q_reg_n_0_[8] ),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[9] 
       (.C(clk),
        .CE(s_q),
        .D(\s_q_reg[24]_0 [9]),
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
   (vld_o_reg_0,
    wr_data,
    sat_reg_0,
    start_0,
    sat_reg_1,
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
  input sat_reg_1;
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
  wire [0:0]ml;
  wire rq_sat;
  wire [15:0]sat_cnt;
  wire \sat_cnt[15]_i_3_n_0 ;
  wire \sat_cnt[15]_i_4_n_0 ;
  wire \sat_cnt[15]_i_5_n_0 ;
  wire sat_reg_0;
  wire sat_reg_1;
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
    last_o_i_1__0
       (.I0(ml),
        .I1(E),
        .O(last_o0));
  FDRE last_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(last_o0),
        .Q(wr_data[8]),
        .R(sat_reg_1));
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
        .R(sat_reg_1));
  FDRE vld_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(E),
        .Q(vld_o_reg_0),
        .R(sat_reg_1));
endmodule

module softmax_sub_clamp
   (sc_vld,
    sc_zero,
    D,
    CO,
    \rdata_reg[6] ,
    vld_i00_out,
    E,
    vld_i03_out,
    last_a0,
    \max_q_reg[3] ,
    zero_reg_0,
    \n_reg[12]_0 ,
    \n_reg[12]_1 ,
    \h_q_reg[1] ,
    \h_q_reg[1]_0 ,
    \rem_1_reg[4] ,
    rem_10,
    last_10,
    \n_reg[5]_0 ,
    \n_reg[5]_1 ,
    \n_reg[7]_0 ,
    \n_reg[8]_0 ,
    \n_reg[9]_0 ,
    \n_reg[10]_0 ,
    last_o_reg_0,
    clk,
    zero_reg_1,
    Q,
    S,
    \n_reg[12]_2 ,
    \u_reg[11]_0 ,
    \u_reg[8]_0 ,
    DI,
    \u_reg[11]_1 ,
    vld_a_reg,
    v1,
    l1,
    zero_a,
    \t_a_reg[5] ,
    \rem_1_reg[4]_0 ,
    \u_reg[12]_0 );
  output sc_vld;
  output sc_zero;
  output [7:0]D;
  output [0:0]CO;
  output [0:0]\rdata_reg[6] ;
  output vld_i00_out;
  output [0:0]E;
  output vld_i03_out;
  output last_a0;
  output \max_q_reg[3] ;
  output zero_reg_0;
  output \n_reg[12]_0 ;
  output [0:0]\n_reg[12]_1 ;
  output [6:0]\h_q_reg[1] ;
  output [3:0]\h_q_reg[1]_0 ;
  output \rem_1_reg[4] ;
  output rem_10;
  output last_10;
  output \n_reg[5]_0 ;
  output \n_reg[5]_1 ;
  output \n_reg[7]_0 ;
  output \n_reg[8]_0 ;
  output \n_reg[9]_0 ;
  output \n_reg[10]_0 ;
  input last_o_reg_0;
  input clk;
  input zero_reg_1;
  input [6:0]Q;
  input [3:0]S;
  input [3:0]\n_reg[12]_2 ;
  input [6:0]\u_reg[11]_0 ;
  input [3:0]\u_reg[8]_0 ;
  input [0:0]DI;
  input [3:0]\u_reg[11]_1 ;
  input [1:0]vld_a_reg;
  input v1;
  input l1;
  input zero_a;
  input [1:0]\t_a_reg[5] ;
  input \rem_1_reg[4]_0 ;
  input [0:0]\u_reg[12]_0 ;

  wire [0:0]CO;
  wire [7:0]D;
  wire [0:0]DI;
  wire [0:0]E;
  wire [6:0]Q;
  wire [3:0]S;
  wire clk;
  wire d_carry_n_0;
  wire [6:0]\h_q_reg[1] ;
  wire [3:0]\h_q_reg[1]_0 ;
  wire \idx_a[0]_i_2_n_0 ;
  wire \idx_a[1]_i_2_n_0 ;
  wire \idx_a[2]_i_2_n_0 ;
  wire \idx_a[3]_i_2_n_0 ;
  wire l1;
  wire last_10;
  wire last_a0;
  wire last_o0;
  wire last_o_reg_0;
  wire \max_q_reg[3] ;
  wire \n_reg[10]_0 ;
  wire \n_reg[12]_0 ;
  wire [0:0]\n_reg[12]_1 ;
  wire [3:0]\n_reg[12]_2 ;
  wire \n_reg[5]_0 ;
  wire \n_reg[5]_1 ;
  wire \n_reg[7]_0 ;
  wire \n_reg[8]_0 ;
  wire \n_reg[9]_0 ;
  wire [0:0]\rdata_reg[6] ;
  wire rem_10;
  wire \rem_1[10]_i_4_n_0 ;
  wire \rem_1[10]_i_5_n_0 ;
  wire \rem_1[9]_i_4_n_0 ;
  wire \rem_1[9]_i_5_n_0 ;
  wire \rem_1[9]_i_6_n_0 ;
  wire \rem_1[9]_i_7_n_0 ;
  wire \rem_1_reg[10]_i_3_n_1 ;
  wire \rem_1_reg[10]_i_3_n_7 ;
  wire \rem_1_reg[4] ;
  wire \rem_1_reg[4]_0 ;
  wire \rem_1_reg[9]_i_2_n_0 ;
  wire \rem_1_reg[9]_i_2_n_4 ;
  wire \rem_1_reg[9]_i_2_n_5 ;
  wire \rem_1_reg[9]_i_2_n_6 ;
  wire \rem_1_reg[9]_i_3_n_0 ;
  wire \rem_1_reg[9]_i_3_n_4 ;
  wire \rem_1_reg[9]_i_3_n_5 ;
  wire \rem_1_reg[9]_i_3_n_6 ;
  wire \rem_1_reg[9]_i_3_n_7 ;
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
  wire [6:0]\u_reg[11]_0 ;
  wire [3:0]\u_reg[11]_1 ;
  wire [0:0]\u_reg[12]_0 ;
  wire [3:0]\u_reg[8]_0 ;
  wire v1;
  wire [1:0]vld_a_reg;
  wire vld_i00_out;
  wire vld_i01_out;
  wire vld_i03_out;
  wire \z_1[1]_i_2_n_0 ;
  wire \z_1[1]_i_3_n_0 ;
  wire \z_1_reg[1]_i_1_n_7 ;
  wire zero_a;
  wire zero_reg_0;
  wire zero_reg_1;
  wire [2:0]NLW_d_carry_CO_UNCONNECTED;
  wire [3:0]NLW_d_carry__0_CO_UNCONNECTED;
  wire [3:0]\NLW_rem_1_reg[10]_i_3_CO_UNCONNECTED ;
  wire [3:1]\NLW_rem_1_reg[10]_i_3_O_UNCONNECTED ;
  wire [2:0]\NLW_rem_1_reg[9]_i_2_CO_UNCONNECTED ;
  wire [0:0]\NLW_rem_1_reg[9]_i_2_O_UNCONNECTED ;
  wire [2:0]\NLW_rem_1_reg[9]_i_3_CO_UNCONNECTED ;
  wire [2:0]NLW_s_carry_CO_UNCONNECTED;
  wire [2:0]NLW_s_carry__0_CO_UNCONNECTED;
  wire [3:0]\NLW_z_1_reg[1]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_z_1_reg[1]_i_1_O_UNCONNECTED ;

  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    d1_reg_i_3
       (.I0(D[0]),
        .I1(D[3]),
        .I2(D[4]),
        .I3(D[2]),
        .I4(D[1]),
        .O(\max_q_reg[3] ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_carry
       (.CI(1'b0),
        .CO({d_carry_n_0,NLW_d_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b1),
        .DI(Q[3:0]),
        .O(D[3:0]),
        .S(S));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_carry__0
       (.CI(d_carry_n_0),
        .CO(NLW_d_carry__0_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,Q[6:4]}),
        .O(D[7:4]),
        .S(\n_reg[12]_2 ));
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
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT5 #(
    .INIT(32'hFBF80000)) 
    \idx_a[5]_i_1 
       (.I0(sc_u[10]),
        .I1(\t_a_reg[5] [0]),
        .I2(sc_u[12]),
        .I3(sc_u[11]),
        .I4(\t_a_reg[5] [1]),
        .O(\h_q_reg[1] [5]));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT4 #(
    .INIT(16'hA800)) 
    \idx_a[6]_i_1 
       (.I0(\t_a_reg[5] [1]),
        .I1(sc_u[11]),
        .I2(sc_u[12]),
        .I3(\t_a_reg[5] [0]),
        .O(\h_q_reg[1] [6]));
  LUT4 #(
    .INIT(16'h4000)) 
    \last_7_reg_srl7___g_exp.u_exp_g_iexp.u_iexp_last_7_reg_r_i_1 
       (.I0(vld_a_reg[1]),
        .I1(vld_a_reg[0]),
        .I2(sc_vld),
        .I3(sc_last),
        .O(last_10));
  LUT4 #(
    .INIT(16'h8808)) 
    \last_d_reg_srl4___g_exp.u_exp_g_iexp.u_iexp_last_4_reg_r_i_1 
       (.I0(sc_vld),
        .I1(sc_last),
        .I2(vld_a_reg[0]),
        .I3(vld_a_reg[1]),
        .O(last_a0));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT3 #(
    .INIT(8'h40)) 
    last_o_i_1
       (.I0(vld_a_reg[1]),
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
        .CE(vld_i01_out),
        .D(D[5]),
        .Q(sc_n[10]),
        .R(1'b0));
  FDRE \n_reg[11] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(D[6]),
        .Q(sc_n[11]),
        .R(1'b0));
  FDRE \n_reg[12] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(D[7]),
        .Q(sc_n[12]),
        .R(1'b0));
  FDRE \n_reg[5] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(D[0]),
        .Q(sc_n[5]),
        .R(1'b0));
  FDRE \n_reg[6] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(D[1]),
        .Q(sc_n[6]),
        .R(1'b0));
  FDRE \n_reg[7] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(D[2]),
        .Q(sc_n[7]),
        .R(1'b0));
  FDRE \n_reg[8] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(D[3]),
        .Q(sc_n[8]),
        .R(1'b0));
  FDRE \n_reg[9] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(D[4]),
        .Q(sc_n[9]),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h0040)) 
    \rem_1[10]_i_1 
       (.I0(vld_a_reg[1]),
        .I1(vld_a_reg[0]),
        .I2(sc_vld),
        .I3(sc_zero),
        .O(rem_10));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rem_1[10]_i_2 
       (.I0(\z_1_reg[1]_i_1_n_7 ),
        .I1(\n_reg[12]_1 ),
        .I2(\rem_1_reg[10]_i_3_n_7 ),
        .I3(\rem_1_reg[10]_i_3_n_1 ),
        .I4(sc_n[10]),
        .O(\n_reg[10]_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \rem_1[10]_i_4 
       (.I0(sc_n[12]),
        .O(\rem_1[10]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \rem_1[10]_i_5 
       (.I0(sc_n[11]),
        .O(\rem_1[10]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \rem_1[3]_i_1 
       (.I0(\rem_1_reg[10]_i_3_n_1 ),
        .I1(\n_reg[12]_1 ),
        .O(\n_reg[12]_0 ));
  LUT4 #(
    .INIT(16'hFACA)) 
    \rem_1[4]_i_1 
       (.I0(\rem_1_reg[4]_0 ),
        .I1(\rem_1_reg[10]_i_3_n_1 ),
        .I2(rem_10),
        .I3(\n_reg[12]_1 ),
        .O(\rem_1_reg[4] ));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT3 #(
    .INIT(8'h1E)) 
    \rem_1[5]_i_1 
       (.I0(\n_reg[12]_1 ),
        .I1(\rem_1_reg[10]_i_3_n_1 ),
        .I2(sc_n[5]),
        .O(\n_reg[5]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT5 #(
    .INIT(32'hB8BB7444)) 
    \rem_1[6]_i_1 
       (.I0(sc_n[5]),
        .I1(\n_reg[12]_1 ),
        .I2(\rem_1_reg[9]_i_3_n_7 ),
        .I3(\rem_1_reg[10]_i_3_n_1 ),
        .I4(sc_n[6]),
        .O(\n_reg[5]_1 ));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rem_1[7]_i_1 
       (.I0(\rem_1_reg[9]_i_2_n_6 ),
        .I1(\n_reg[12]_1 ),
        .I2(\rem_1_reg[9]_i_3_n_6 ),
        .I3(\rem_1_reg[10]_i_3_n_1 ),
        .I4(sc_n[7]),
        .O(\n_reg[7]_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rem_1[8]_i_1 
       (.I0(\rem_1_reg[9]_i_2_n_5 ),
        .I1(\n_reg[12]_1 ),
        .I2(\rem_1_reg[9]_i_3_n_5 ),
        .I3(\rem_1_reg[10]_i_3_n_1 ),
        .I4(sc_n[8]),
        .O(\n_reg[8]_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rem_1[9]_i_1 
       (.I0(\rem_1_reg[9]_i_2_n_4 ),
        .I1(\n_reg[12]_1 ),
        .I2(\rem_1_reg[9]_i_3_n_4 ),
        .I3(\rem_1_reg[10]_i_3_n_1 ),
        .I4(sc_n[9]),
        .O(\n_reg[9]_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \rem_1[9]_i_4 
       (.I0(sc_n[7]),
        .O(\rem_1[9]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \rem_1[9]_i_5 
       (.I0(sc_n[6]),
        .O(\rem_1[9]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \rem_1[9]_i_6 
       (.I0(sc_n[9]),
        .O(\rem_1[9]_i_6_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \rem_1[9]_i_7 
       (.I0(sc_n[6]),
        .O(\rem_1[9]_i_7_n_0 ));
  CARRY4 \rem_1_reg[10]_i_3 
       (.CI(\rem_1_reg[9]_i_3_n_0 ),
        .CO({\NLW_rem_1_reg[10]_i_3_CO_UNCONNECTED [3],\rem_1_reg[10]_i_3_n_1 ,\NLW_rem_1_reg[10]_i_3_CO_UNCONNECTED [1:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,sc_n[12:11],1'b0}),
        .O({\NLW_rem_1_reg[10]_i_3_O_UNCONNECTED [3:1],\rem_1_reg[10]_i_3_n_7 }),
        .S({1'b0,\rem_1[10]_i_4_n_0 ,\rem_1[10]_i_5_n_0 ,sc_n[10]}));
  CARRY4 \rem_1_reg[9]_i_2 
       (.CI(1'b0),
        .CO({\rem_1_reg[9]_i_2_n_0 ,\NLW_rem_1_reg[9]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(sc_n[5]),
        .DI({1'b0,1'b0,sc_n[7:6]}),
        .O({\rem_1_reg[9]_i_2_n_4 ,\rem_1_reg[9]_i_2_n_5 ,\rem_1_reg[9]_i_2_n_6 ,\NLW_rem_1_reg[9]_i_2_O_UNCONNECTED [0]}),
        .S({sc_n[9:8],\rem_1[9]_i_4_n_0 ,\rem_1[9]_i_5_n_0 }));
  CARRY4 \rem_1_reg[9]_i_3 
       (.CI(1'b0),
        .CO({\rem_1_reg[9]_i_3_n_0 ,\NLW_rem_1_reg[9]_i_3_CO_UNCONNECTED [2:0]}),
        .CYINIT(sc_n[5]),
        .DI({sc_n[9],1'b0,1'b0,sc_n[6]}),
        .O({\rem_1_reg[9]_i_3_n_4 ,\rem_1_reg[9]_i_3_n_5 ,\rem_1_reg[9]_i_3_n_6 ,\rem_1_reg[9]_i_3_n_7 }),
        .S({\rem_1[9]_i_6_n_0 ,sc_n[8:7],\rem_1[9]_i_7_n_0 }));
  CARRY4 s_carry
       (.CI(1'b0),
        .CO({s_carry_n_0,NLW_s_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b1),
        .DI(\u_reg[11]_0 [3:0]),
        .O({s_carry_n_4,s_carry_n_5,s_carry_n_6,s_carry_n_7}),
        .S(\u_reg[8]_0 ));
  CARRY4 s_carry__0
       (.CI(s_carry_n_0),
        .CO({CO,NLW_s_carry__0_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({DI,\u_reg[11]_0 [6:4]}),
        .O({\rdata_reg[6] ,s_carry__0_n_5,s_carry__0_n_6,s_carry__0_n_7}),
        .S(\u_reg[11]_1 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT4 #(
    .INIT(16'h8870)) 
    \t_a[5]_i_1 
       (.I0(\t_a_reg[5] [1]),
        .I1(\t_a_reg[5] [0]),
        .I2(sc_u[5]),
        .I3(sc_u[12]),
        .O(\h_q_reg[1]_0 [0]));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT4 #(
    .INIT(16'h4430)) 
    \t_a[6]_i_1 
       (.I0(\t_a_reg[5] [0]),
        .I1(\t_a_reg[5] [1]),
        .I2(sc_u[6]),
        .I3(sc_u[12]),
        .O(\h_q_reg[1]_0 [1]));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT4 #(
    .INIT(16'h0098)) 
    \t_a[7]_i_1 
       (.I0(\t_a_reg[5] [0]),
        .I1(sc_u[12]),
        .I2(sc_u[7]),
        .I3(\t_a_reg[5] [1]),
        .O(\h_q_reg[1]_0 [2]));
  LUT4 #(
    .INIT(16'h4404)) 
    \t_a[8]_i_1 
       (.I0(sc_zero),
        .I1(sc_vld),
        .I2(vld_a_reg[0]),
        .I3(vld_a_reg[1]),
        .O(E));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \t_a[8]_i_2 
       (.I0(\t_a_reg[5] [1]),
        .I1(sc_u[12]),
        .I2(\t_a_reg[5] [0]),
        .O(\h_q_reg[1]_0 [3]));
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
  LUT3 #(
    .INIT(8'h08)) 
    vld_1_i_1
       (.I0(sc_vld),
        .I1(vld_a_reg[0]),
        .I2(vld_a_reg[1]),
        .O(vld_i00_out));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT3 #(
    .INIT(8'hD0)) 
    vld_a_i_1
       (.I0(vld_a_reg[0]),
        .I1(vld_a_reg[1]),
        .I2(sc_vld),
        .O(vld_i03_out));
  LUT2 #(
    .INIT(4'h2)) 
    vld_o_i_1
       (.I0(v1),
        .I1(vld_a_reg[1]),
        .O(vld_i01_out));
  FDRE vld_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_i01_out),
        .Q(sc_vld),
        .R(last_o_reg_0));
  LUT1 #(
    .INIT(2'h1)) 
    \z_1[1]_i_2 
       (.I0(sc_n[12]),
        .O(\z_1[1]_i_2_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \z_1[1]_i_3 
       (.I0(sc_n[10]),
        .O(\z_1[1]_i_3_n_0 ));
  CARRY4 \z_1_reg[1]_i_1 
       (.CI(\rem_1_reg[9]_i_2_n_0 ),
        .CO({\NLW_z_1_reg[1]_i_1_CO_UNCONNECTED [3],\n_reg[12]_1 ,\NLW_z_1_reg[1]_i_1_CO_UNCONNECTED [1:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,sc_n[12],1'b0,sc_n[10]}),
        .O({\NLW_z_1_reg[1]_i_1_O_UNCONNECTED [3:1],\z_1_reg[1]_i_1_n_7 }),
        .S({1'b0,\z_1[1]_i_2_n_0 ,sc_n[11],\z_1[1]_i_3_n_0 }));
  LUT5 #(
    .INIT(32'hAEFFA200)) 
    zero_a_i_1
       (.I0(sc_zero),
        .I1(vld_a_reg[0]),
        .I2(vld_a_reg[1]),
        .I3(sc_vld),
        .I4(zero_a),
        .O(zero_reg_0));
  FDRE zero_reg
       (.C(clk),
        .CE(vld_i01_out),
        .D(zero_reg_1),
        .Q(sc_zero),
        .R(1'b0));
endmodule

(* ECO_CHECKSUM = "4c00743e" *) (* EN_ANY_ON = "1'b1" *) (* EN_DIRECT_LUT = "1" *) 
(* EN_DLUT = "1'b1" *) (* EN_EXP_UNIT = "1'b1" *) (* EN_IEXP = "1'b1" *) 
(* EN_MASK = "1" *) (* EN_ONLINE = "2" *) (* EN_ON_B2 = "1'b0" *) 
(* EN_ON_NAT = "1'b1" *) (* EN_PLA = "1'b1" *) (* EN_TOP1 = "0" *) 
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
  wire \FSM_onehot_state_reg_n_0_[5] ;
  wire [0:0]acc;
  wire \acc_reg_n_0_[0] ;
  wire \acc_reg_n_0_[10] ;
  wire \acc_reg_n_0_[11] ;
  wire \acc_reg_n_0_[12] ;
  wire \acc_reg_n_0_[13] ;
  wire \acc_reg_n_0_[14] ;
  wire \acc_reg_n_0_[15] ;
  wire \acc_reg_n_0_[16] ;
  wire \acc_reg_n_0_[17] ;
  wire \acc_reg_n_0_[18] ;
  wire \acc_reg_n_0_[19] ;
  wire \acc_reg_n_0_[1] ;
  wire \acc_reg_n_0_[20] ;
  wire \acc_reg_n_0_[21] ;
  wire \acc_reg_n_0_[22] ;
  wire \acc_reg_n_0_[23] ;
  wire \acc_reg_n_0_[24] ;
  wire \acc_reg_n_0_[2] ;
  wire \acc_reg_n_0_[3] ;
  wire \acc_reg_n_0_[4] ;
  wire \acc_reg_n_0_[5] ;
  wire \acc_reg_n_0_[6] ;
  wire \acc_reg_n_0_[7] ;
  wire \acc_reg_n_0_[8] ;
  wire \acc_reg_n_0_[9] ;
  wire any_valid;
  wire any_valid_i_1_n_0;
  wire [8:0]buf_q;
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
  wire done;
  wire err_sat;
  wire err_tlast;
  wire err_tlast_i_1_n_0;
  wire [0:0]\g_dlut.u_dlut/d1 ;
  wire [7:5]\g_dlut.u_dlut/d9 ;
  wire \g_dlut.u_dlut/zero1 ;
  wire \g_exp.u_exp_n_0 ;
  wire \g_exp.u_exp_n_25 ;
  wire \g_exp.u_exp_n_26 ;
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
  wire \g_exp.u_exp_n_52 ;
  wire \g_exp.u_exp_n_54 ;
  wire \g_exp.u_exp_n_55 ;
  wire \g_exp.u_exp_n_6 ;
  wire \g_exp.u_exp_n_7 ;
  (* MAX_FANOUT = "8" *) (* RTL_MAX_FANOUT = "found" *) wire \g_online_nat.u_on_nat_n_4 ;
  (* MAX_FANOUT = "8" *) (* RTL_MAX_FANOUT = "found" *) wire \g_online_nat.u_on_nat_n_5 ;
  wire \g_online_nat.u_on_nat_n_7 ;
  wire \g_online_nat.u_on_nat_n_9 ;
  wire \g_sub.u_sub/u0 ;
  wire [1:0]h_q;
  wire [24:1]in6;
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
  wire [3:3]ml;
  wire \ml_reg[1]_srl2___g_exp.u_exp_g_iexp.u_iexp_last_2_reg_r_n_0 ;
  wire \ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r_n_0 ;
  wire [1:0]mode_full_q;
  wire [16:0]mul_b;
  wire [47:16]mul_p;
  wire [3:3]mv;
  wire mv0;
  wire \mv_reg[1]_srl2___g_exp.u_exp_g_iexp.u_iexp_last_2_reg_r_n_0 ;
  wire \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r_n_0 ;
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
  wire [16:0]nat_e_q;
  wire nat_e_vld;
  wire [28:4]on_s20;
  wire out_m0;
  (* MAX_FANOUT = "8" *) (* RTL_MAX_FANOUT = "found" *) wire out_sel_q;
  wire p_0_in13_in;
  wire p_0_in2_in;
  wire p_0_in3_in;
  wire p_14_in;
  wire [0:0]p_2_out;
  wire p_lo_reg_i_10_psdsp_n_alias;
  wire p_lo_reg_i_11_psdsp_n_alias;
  wire p_lo_reg_i_12_psdsp_n_alias;
  wire p_lo_reg_i_13_psdsp_n_alias;
  wire p_lo_reg_i_14_psdsp_n_alias;
  wire p_lo_reg_i_15_psdsp_n_alias;
  wire p_lo_reg_i_16_psdsp_n_alias;
  wire p_lo_reg_i_17_psdsp_n_alias;
  wire p_lo_reg_i_1_psdsp_n_alias;
  wire p_lo_reg_i_2_psdsp_n_alias;
  wire p_lo_reg_i_3_psdsp_n_alias;
  wire p_lo_reg_i_4_psdsp_n_alias;
  wire p_lo_reg_i_5_psdsp_n_alias;
  wire p_lo_reg_i_6_psdsp_n_alias;
  wire p_lo_reg_i_7_psdsp_n_alias;
  wire p_lo_reg_i_8_psdsp_n_alias;
  wire p_lo_reg_i_9_psdsp_n_alias;
  wire [7:0]raddr;
  wire [0:0]rd_cnt;
  wire [7:1]rd_cnt0__0;
  wire \rd_cnt[0]_i_1_n_0 ;
  wire \rd_cnt[2]_i_1_n_0 ;
  wire \rd_cnt[3]_i_1_n_0 ;
  wire \rd_cnt[4]_i_1_n_0 ;
  wire rd_is_last_reg_n_0;
  wire [24:0]recip_b;
  wire recip_start;
  wire [23:0]rm;
  (* MAX_FANOUT = "16" *) (* RTL_MAX_FANOUT = "found" *) wire [7:0]rom_addr;
  wire rst_n;
  wire [7:0]s_axis_tdata;
  wire s_axis_tlast;
  wire s_axis_tuser;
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
  wire st_out;
  wire start;
  wire u_fifo_n_1;
  wire u_fifo_n_11;
  wire u_fifo_n_12;
  wire u_fifo_n_13;
  wire u_fifo_n_14;
  wire u_fifo_n_15;
  wire u_fifo_n_16;
  wire u_fifo_n_17;
  wire u_fifo_n_18;
  wire u_fifo_n_19;
  wire u_in_buf_n_0;
  wire u_in_buf_n_10;
  wire u_in_buf_n_21;
  wire u_in_buf_n_22;
  wire u_in_buf_n_23;
  wire u_in_buf_n_24;
  wire u_in_buf_n_25;
  wire u_in_buf_n_26;
  wire u_in_buf_n_27;
  wire u_in_buf_n_28;
  wire u_in_buf_n_29;
  wire u_in_buf_n_30;
  wire u_in_buf_n_31;
  wire u_in_buf_n_32;
  wire u_in_buf_n_33;
  wire u_in_buf_n_34;
  wire u_in_buf_n_35;
  wire u_in_buf_n_36;
  wire u_in_buf_n_37;
  wire u_in_buf_n_38;
  wire u_in_buf_n_39;
  wire u_max_n_10;
  wire u_max_n_11;
  wire u_max_n_12;
  wire u_max_n_13;
  wire u_max_n_14;
  wire u_max_n_15;
  wire u_max_n_16;
  wire u_max_n_17;
  wire u_max_n_9;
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
  wire [7:0]x_max;
  wire [2:0]\NLW_sat_cnt_reg[11]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_sat_cnt_reg[15]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_sat_cnt_reg[3]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_sat_cnt_reg[7]_i_1_CO_UNCONNECTED ;

  assign s_axis_tready = s_tready_r;
  (* SOFT_HLUTNM = "soft_lutpair123" *) 
  LUT4 #(
    .INIT(16'hFF80)) 
    \FSM_onehot_state[3]_i_1 
       (.I0(mode_full_q[0]),
        .I1(mode_full_q[1]),
        .I2(\FSM_onehot_state_reg_n_0_[5] ),
        .I3(\FSM_onehot_state_reg_n_0_[4] ),
        .O(\FSM_onehot_state[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair123" *) 
  LUT3 #(
    .INIT(8'h70)) 
    \FSM_onehot_state[4]_i_1 
       (.I0(mode_full_q[1]),
        .I1(mode_full_q[0]),
        .I2(\FSM_onehot_state_reg_n_0_[5] ),
        .O(\FSM_onehot_state[4]_i_1_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDSE #(
    .INIT(1'b1)) 
    \FSM_onehot_state_reg[0] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_50 ),
        .D(st_out),
        .Q(p_0_in3_in),
        .S(\g_exp.u_exp_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[1] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_50 ),
        .D(p_0_in2_in),
        .Q(st_out),
        .R(\g_exp.u_exp_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[2] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_50 ),
        .D(recip_start),
        .Q(p_0_in2_in),
        .R(\g_exp.u_exp_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[3] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_50 ),
        .D(\FSM_onehot_state[3]_i_1_n_0 ),
        .Q(recip_start),
        .R(\g_exp.u_exp_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[4] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_50 ),
        .D(\FSM_onehot_state[4]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[4] ),
        .R(\g_exp.u_exp_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[5] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_50 ),
        .D(p_0_in13_in),
        .Q(\FSM_onehot_state_reg_n_0_[5] ),
        .R(\g_exp.u_exp_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[6] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_50 ),
        .D(p_0_in3_in),
        .Q(p_0_in13_in),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \acc_reg[0] 
       (.C(clk),
        .CE(acc),
        .D(\g_exp.u_exp_n_49 ),
        .Q(\acc_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \acc_reg[10] 
       (.C(clk),
        .CE(acc),
        .D(\g_exp.u_exp_n_39 ),
        .Q(\acc_reg_n_0_[10] ),
        .R(1'b0));
  FDRE \acc_reg[11] 
       (.C(clk),
        .CE(acc),
        .D(\g_exp.u_exp_n_38 ),
        .Q(\acc_reg_n_0_[11] ),
        .R(1'b0));
  FDRE \acc_reg[12] 
       (.C(clk),
        .CE(acc),
        .D(\g_exp.u_exp_n_37 ),
        .Q(\acc_reg_n_0_[12] ),
        .R(1'b0));
  FDRE \acc_reg[13] 
       (.C(clk),
        .CE(acc),
        .D(\g_exp.u_exp_n_36 ),
        .Q(\acc_reg_n_0_[13] ),
        .R(1'b0));
  FDRE \acc_reg[14] 
       (.C(clk),
        .CE(acc),
        .D(\g_exp.u_exp_n_35 ),
        .Q(\acc_reg_n_0_[14] ),
        .R(1'b0));
  FDRE \acc_reg[15] 
       (.C(clk),
        .CE(acc),
        .D(\g_exp.u_exp_n_34 ),
        .Q(\acc_reg_n_0_[15] ),
        .R(1'b0));
  FDRE \acc_reg[16] 
       (.C(clk),
        .CE(acc),
        .D(\g_exp.u_exp_n_33 ),
        .Q(\acc_reg_n_0_[16] ),
        .R(1'b0));
  FDRE \acc_reg[17] 
       (.C(clk),
        .CE(acc),
        .D(\g_exp.u_exp_n_32 ),
        .Q(\acc_reg_n_0_[17] ),
        .R(1'b0));
  FDRE \acc_reg[18] 
       (.C(clk),
        .CE(acc),
        .D(\g_exp.u_exp_n_31 ),
        .Q(\acc_reg_n_0_[18] ),
        .R(1'b0));
  FDRE \acc_reg[19] 
       (.C(clk),
        .CE(acc),
        .D(\g_exp.u_exp_n_30 ),
        .Q(\acc_reg_n_0_[19] ),
        .R(1'b0));
  FDRE \acc_reg[1] 
       (.C(clk),
        .CE(acc),
        .D(\g_exp.u_exp_n_48 ),
        .Q(\acc_reg_n_0_[1] ),
        .R(1'b0));
  FDRE \acc_reg[20] 
       (.C(clk),
        .CE(acc),
        .D(\g_exp.u_exp_n_29 ),
        .Q(\acc_reg_n_0_[20] ),
        .R(1'b0));
  FDRE \acc_reg[21] 
       (.C(clk),
        .CE(acc),
        .D(\g_exp.u_exp_n_28 ),
        .Q(\acc_reg_n_0_[21] ),
        .R(1'b0));
  FDRE \acc_reg[22] 
       (.C(clk),
        .CE(acc),
        .D(\g_exp.u_exp_n_27 ),
        .Q(\acc_reg_n_0_[22] ),
        .R(1'b0));
  FDRE \acc_reg[23] 
       (.C(clk),
        .CE(acc),
        .D(\g_exp.u_exp_n_26 ),
        .Q(\acc_reg_n_0_[23] ),
        .R(1'b0));
  FDRE \acc_reg[24] 
       (.C(clk),
        .CE(acc),
        .D(\g_exp.u_exp_n_25 ),
        .Q(\acc_reg_n_0_[24] ),
        .R(1'b0));
  FDRE \acc_reg[2] 
       (.C(clk),
        .CE(acc),
        .D(\g_exp.u_exp_n_47 ),
        .Q(\acc_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \acc_reg[3] 
       (.C(clk),
        .CE(acc),
        .D(\g_exp.u_exp_n_46 ),
        .Q(\acc_reg_n_0_[3] ),
        .R(1'b0));
  FDRE \acc_reg[4] 
       (.C(clk),
        .CE(acc),
        .D(\g_exp.u_exp_n_45 ),
        .Q(\acc_reg_n_0_[4] ),
        .R(1'b0));
  FDRE \acc_reg[5] 
       (.C(clk),
        .CE(acc),
        .D(\g_exp.u_exp_n_44 ),
        .Q(\acc_reg_n_0_[5] ),
        .R(1'b0));
  FDRE \acc_reg[6] 
       (.C(clk),
        .CE(acc),
        .D(\g_exp.u_exp_n_43 ),
        .Q(\acc_reg_n_0_[6] ),
        .R(1'b0));
  FDRE \acc_reg[7] 
       (.C(clk),
        .CE(acc),
        .D(\g_exp.u_exp_n_42 ),
        .Q(\acc_reg_n_0_[7] ),
        .R(1'b0));
  FDRE \acc_reg[8] 
       (.C(clk),
        .CE(acc),
        .D(\g_exp.u_exp_n_41 ),
        .Q(\acc_reg_n_0_[8] ),
        .R(1'b0));
  FDRE \acc_reg[9] 
       (.C(clk),
        .CE(acc),
        .D(\g_exp.u_exp_n_40 ),
        .Q(\acc_reg_n_0_[9] ),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h80FFFFFF80808080)) 
    any_valid_i_1
       (.I0(p_0_in13_in),
        .I1(s_axis_tvalid),
        .I2(s_axis_tuser),
        .I3(start),
        .I4(p_0_in3_in),
        .I5(any_valid),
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
        .D(u_fifo_n_18),
        .Q(busy),
        .R(\g_exp.u_exp_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \credit[0]_i_1 
       (.I0(\credit_reg_n_0_[0] ),
        .O(\credit[0]_i_1_n_0 ));
  FDRE \credit_reg[0] 
       (.C(clk),
        .CE(u_fifo_n_12),
        .D(\credit[0]_i_1_n_0 ),
        .Q(\credit_reg_n_0_[0] ),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \credit_reg[1] 
       (.C(clk),
        .CE(u_fifo_n_12),
        .D(u_fifo_n_17),
        .Q(\credit_reg_n_0_[1] ),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \credit_reg[2] 
       (.C(clk),
        .CE(u_fifo_n_12),
        .D(u_fifo_n_16),
        .Q(\credit_reg_n_0_[2] ),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \credit_reg[3] 
       (.C(clk),
        .CE(u_fifo_n_12),
        .D(u_fifo_n_15),
        .Q(\credit_reg_n_0_[3] ),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \credit_reg[4] 
       (.C(clk),
        .CE(u_fifo_n_12),
        .D(u_fifo_n_14),
        .Q(\credit_reg_n_0_[4] ),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \credit_reg[5] 
       (.C(clk),
        .CE(u_fifo_n_12),
        .D(u_fifo_n_13),
        .Q(credit_reg),
        .R(\g_exp.u_exp_n_0 ));
  FDRE done_reg
       (.C(clk),
        .CE(1'b1),
        .D(u_fifo_n_19),
        .Q(done),
        .R(\g_exp.u_exp_n_0 ));
  FDRE err_sat_reg
       (.C(clk),
        .CE(1'b1),
        .D(u_requant_n_11),
        .Q(err_sat),
        .R(\g_exp.u_exp_n_0 ));
  LUT6 #(
    .INIT(64'h0AA07FFF0AA00880)) 
    err_tlast_i_1
       (.I0(p_0_in13_in),
        .I1(s_axis_tvalid),
        .I2(s_axis_tlast),
        .I3(wr_is_last),
        .I4(u_fifo_n_11),
        .I5(err_tlast),
        .O(err_tlast_i_1_n_0));
  FDRE err_tlast_reg
       (.C(clk),
        .CE(1'b1),
        .D(err_tlast_i_1_n_0),
        .Q(err_tlast),
        .R(\g_exp.u_exp_n_0 ));
  softmax_exp_unit \g_exp.u_exp 
       (.\<const0>_alias (\<const0>_alias ),
        .\<const1>_alias (\<const1>_alias ),
        .B(mul_b),
        .CO(\g_exp.u_exp_n_5 ),
        .D({\g_exp.u_exp_n_25 ,\g_exp.u_exp_n_26 ,\g_exp.u_exp_n_27 ,\g_exp.u_exp_n_28 ,\g_exp.u_exp_n_29 ,\g_exp.u_exp_n_30 ,\g_exp.u_exp_n_31 ,\g_exp.u_exp_n_32 ,\g_exp.u_exp_n_33 ,\g_exp.u_exp_n_34 ,\g_exp.u_exp_n_35 ,\g_exp.u_exp_n_36 ,\g_exp.u_exp_n_37 ,\g_exp.u_exp_n_38 ,\g_exp.u_exp_n_39 ,\g_exp.u_exp_n_40 ,\g_exp.u_exp_n_41 ,\g_exp.u_exp_n_42 ,\g_exp.u_exp_n_43 ,\g_exp.u_exp_n_44 ,\g_exp.u_exp_n_45 ,\g_exp.u_exp_n_46 ,\g_exp.u_exp_n_47 ,\g_exp.u_exp_n_48 ,\g_exp.u_exp_n_49 }),
        .DI(u_in_buf_n_10),
        .E(\g_exp.u_exp_n_50 ),
        .\FSM_onehot_state_reg[0] (\g_online_nat.u_on_nat_n_9 ),
        .O(\g_dlut.u_dlut/d9 ),
        .Q(x_max[6:0]),
        .S({u_max_n_14,u_max_n_15,u_max_n_16,u_max_n_17}),
        .\acc_reg[24] ({\FSM_onehot_state_reg_n_0_[5] ,\FSM_onehot_state_reg_n_0_[4] ,recip_start,st_out}),
        .\acc_reg[24]_0 (on_s20),
        .\acc_reg[24]_1 ({\acc_reg_n_0_[24] ,\acc_reg_n_0_[23] ,\acc_reg_n_0_[22] ,\acc_reg_n_0_[21] ,\acc_reg_n_0_[20] ,\acc_reg_n_0_[19] ,\acc_reg_n_0_[18] ,\acc_reg_n_0_[17] ,\acc_reg_n_0_[16] ,\acc_reg_n_0_[15] ,\acc_reg_n_0_[14] ,\acc_reg_n_0_[13] ,\acc_reg_n_0_[12] ,\acc_reg_n_0_[11] ,\acc_reg_n_0_[10] ,\acc_reg_n_0_[9] ,\acc_reg_n_0_[8] ,\acc_reg_n_0_[7] ,\acc_reg_n_0_[6] ,\acc_reg_n_0_[5] ,\acc_reg_n_0_[4] ,\acc_reg_n_0_[3] ,\acc_reg_n_0_[2] ,\acc_reg_n_0_[1] ,\acc_reg_n_0_[0] }),
        .any_valid(any_valid),
        .\b1_reg[16] (nat_e_q),
        .\b1_reg[16]_0 (recip_b[16:0]),
        .clk(clk),
        .d1(\g_dlut.u_dlut/d1 ),
        .iss_run(iss_run),
        .l1(l1),
        .last_o_reg(\g_exp.u_exp_n_52 ),
        .\max_q_reg[3] (\g_exp.u_exp_n_7 ),
        .\ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r (\g_exp.u_exp_n_55 ),
        .\ml_reg[3] (\ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r_n_0 ),
        .mv0(mv0),
        .\mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r (\g_exp.u_exp_n_54 ),
        .\mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r_0 (\g_online_nat.u_on_nat_n_7 ),
        .\mv_reg[3] (\mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r_n_0 ),
        .\n_reg[12] ({u_max_n_10,u_max_n_11,u_max_n_12,u_max_n_13}),
        .nat_e_last(nat_e_last),
        .nat_e_vld(nat_e_vld),
        .p_lo_reg_i_10_psdsp_n_alias(p_lo_reg_i_10_psdsp_n_alias),
        .p_lo_reg_i_11_psdsp_n_alias(p_lo_reg_i_11_psdsp_n_alias),
        .p_lo_reg_i_12_psdsp_n_alias(p_lo_reg_i_12_psdsp_n_alias),
        .p_lo_reg_i_13_psdsp_n_alias(p_lo_reg_i_13_psdsp_n_alias),
        .p_lo_reg_i_14_psdsp_n_alias(p_lo_reg_i_14_psdsp_n_alias),
        .p_lo_reg_i_15_psdsp_n_alias(p_lo_reg_i_15_psdsp_n_alias),
        .p_lo_reg_i_16_psdsp_n_alias(p_lo_reg_i_16_psdsp_n_alias),
        .p_lo_reg_i_17_psdsp_n_alias(p_lo_reg_i_17_psdsp_n_alias),
        .p_lo_reg_i_1_psdsp_n_alias(p_lo_reg_i_1_psdsp_n_alias),
        .p_lo_reg_i_2_psdsp_n_alias(p_lo_reg_i_2_psdsp_n_alias),
        .p_lo_reg_i_3_psdsp_n_alias(p_lo_reg_i_3_psdsp_n_alias),
        .p_lo_reg_i_4_psdsp_n_alias(p_lo_reg_i_4_psdsp_n_alias),
        .p_lo_reg_i_5_psdsp_n_alias(p_lo_reg_i_5_psdsp_n_alias),
        .p_lo_reg_i_6_psdsp_n_alias(p_lo_reg_i_6_psdsp_n_alias),
        .p_lo_reg_i_7_psdsp_n_alias(p_lo_reg_i_7_psdsp_n_alias),
        .p_lo_reg_i_8_psdsp_n_alias(p_lo_reg_i_8_psdsp_n_alias),
        .p_lo_reg_i_9_psdsp_n_alias(p_lo_reg_i_9_psdsp_n_alias),
        .\rdata_reg[6] (\g_exp.u_exp_n_6 ),
        .rst_n(rst_n),
        .rst_n_0(\g_exp.u_exp_n_0 ),
        .\t_a_reg[5] (h_q),
        .\u_reg[11] (buf_q[6:0]),
        .\u_reg[11]_0 ({u_in_buf_n_32,u_in_buf_n_33,u_in_buf_n_34,u_in_buf_n_35}),
        .\u_reg[12] (\g_sub.u_sub/u0 ),
        .\u_reg[8] ({u_in_buf_n_36,u_in_buf_n_37,u_in_buf_n_38,u_in_buf_n_39}),
        .v1(v1),
        .vld_a_reg(mode_full_q),
        .vld_o_reg(\g_exp.u_exp_n_51 ),
        .zero1(\g_dlut.u_dlut/zero1 ),
        .zero1_reg(u_max_n_9),
        .zero_reg(u_in_buf_n_0));
  softmax_online_nat \g_online_nat.u_on_nat 
       (.ADDRARDADDR({u_in_buf_n_22,u_in_buf_n_23,rom_addr[5:4],u_in_buf_n_24,u_in_buf_n_25,u_in_buf_n_26,rom_addr[0]}),
        .D(u_in_buf_n_30),
        .E(acc),
        .\FSM_onehot_state_reg[0] (u_fifo_n_1),
        .Q({p_0_in13_in,\FSM_onehot_state_reg_n_0_[5] ,\FSM_onehot_state_reg_n_0_[4] ,st_out}),
        .\acc_reg[0] (\g_exp.u_exp_n_51 ),
        .any_valid(any_valid),
        .clk(clk),
        .l1(l1),
        .\ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r (\g_exp.u_exp_n_52 ),
        .\mode_full_q_reg[0] (\g_online_nat.u_on_nat_n_7 ),
        .nat_e_last(nat_e_last),
        .nat_e_vld(nat_e_vld),
        .\out_e_q_reg[16]_0 (nat_e_q),
        .out_l0_reg_0(mode_full_q),
        .out_m0(out_m0),
        .out_m0_reg_0(\g_exp.u_exp_n_0 ),
        .out_m0_reg_1(u_in_buf_n_31),
        .out_sel_q(out_sel_q),
        .out_sel_q_reg_rep_0(\g_online_nat.u_on_nat_n_4 ),
        .out_sel_q_reg_rep__0_0(\g_online_nat.u_on_nat_n_5 ),
        .p_2_out(p_2_out),
        .rom_addr({rom_addr[7:6],rom_addr[3:1]}),
        .\rom_k_q_reg[3]_0 (u_in_buf_n_21),
        .\rom_k_q_reg[3]_1 (u_in_buf_n_29),
        .\rom_k_q_reg[4]_0 (u_in_buf_n_27),
        .\rom_k_q_reg[4]_1 (u_in_buf_n_28),
        .\s20_reg[28]_0 (on_s20),
        .s_axis_tlast(s_axis_tlast),
        .s_axis_tuser(s_axis_tuser),
        .s_axis_tvalid(s_axis_tvalid),
        .v1(v1),
        .v_b_reg_0(\g_online_nat.u_on_nat_n_9 ),
        .wr_is_last(wr_is_last),
        .wr_is_last_reg(n_last));
  FDRE \h_q_reg[0] 
       (.C(clk),
        .CE(u_fifo_n_11),
        .D(cfg_h[0]),
        .Q(h_q[0]),
        .R(1'b0));
  FDRE \h_q_reg[1] 
       (.C(clk),
        .CE(u_fifo_n_11),
        .D(cfg_h[1]),
        .Q(h_q[1]),
        .R(1'b0));
  FDRE iss_run_reg
       (.C(clk),
        .CE(1'b1),
        .D(u_recip_n_29),
        .Q(iss_run_reg_n_0),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \iters_q_reg[0] 
       (.C(clk),
        .CE(u_fifo_n_11),
        .D(cfg_iters[0]),
        .Q(iters_q[0]),
        .R(1'b0));
  FDRE \iters_q_reg[1] 
       (.C(clk),
        .CE(u_fifo_n_11),
        .D(cfg_iters[1]),
        .Q(iters_q[1]),
        .R(1'b0));
  FDRE \iters_q_reg[2] 
       (.C(clk),
        .CE(u_fifo_n_11),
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
        .R(\g_exp.u_exp_n_0 ));
  (* srl_bus_name = "\\ml_reg " *) 
  (* srl_name = "\\ml_reg[1]_srl2___g_exp.u_exp_g_iexp.u_iexp_last_2_reg_r " *) 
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
        .D(\g_exp.u_exp_n_55 ),
        .Q(ml),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \mode_full_q_reg[0] 
       (.C(clk),
        .CE(u_fifo_n_11),
        .D(cfg_mode[0]),
        .Q(mode_full_q[0]),
        .R(1'b0));
  FDRE \mode_full_q_reg[1] 
       (.C(clk),
        .CE(u_fifo_n_11),
        .D(cfg_mode[1]),
        .Q(mode_full_q[1]),
        .R(1'b0));
  (* srl_bus_name = "\\mv_reg " *) 
  (* srl_name = "\\mv_reg[1]_srl2___g_exp.u_exp_g_iexp.u_iexp_last_2_reg_r " *) 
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
        .D(\g_exp.u_exp_n_54 ),
        .Q(mv),
        .R(\g_exp.u_exp_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair117" *) 
  LUT5 #(
    .INIT(32'hFFFFFF54)) 
    \n_last_cfg[0]_i_1 
       (.I0(cfg_N[0]),
        .I1(\n_last_cfg[7]_i_2_n_0 ),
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
  (* SOFT_HLUTNM = "soft_lutpair115" *) 
  LUT4 #(
    .INIT(16'hA802)) 
    \n_last_cfg[2]_i_1 
       (.I0(\n_last_cfg[4]_i_2_n_0 ),
        .I1(cfg_N[1]),
        .I2(cfg_N[0]),
        .I3(cfg_N[2]),
        .O(\n_last_cfg[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair115" *) 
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
        .I1(\n_last_cfg[7]_i_2_n_0 ),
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
        .I2(\n_last_cfg[7]_i_2_n_0 ),
        .I3(cfg_N[7]),
        .I4(cfg_N[8]),
        .I5(u_fifo_n_11),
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
  (* SOFT_HLUTNM = "soft_lutpair117" *) 
  LUT5 #(
    .INIT(32'hFFEEFEEE)) 
    \n_last_cfg[7]_i_1 
       (.I0(cfg_N[8]),
        .I1(cfg_N[9]),
        .I2(cfg_N[0]),
        .I3(cfg_N[7]),
        .I4(\n_last_cfg[7]_i_2_n_0 ),
        .O(n_last_c[7]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \n_last_cfg[7]_i_2 
       (.I0(cfg_N[5]),
        .I1(cfg_N[3]),
        .I2(cfg_N[1]),
        .I3(cfg_N[2]),
        .I4(cfg_N[4]),
        .I5(cfg_N[6]),
        .O(\n_last_cfg[7]_i_2_n_0 ));
  FDRE \n_last_cfg_reg[0] 
       (.C(clk),
        .CE(u_fifo_n_11),
        .D(n_last_c[0]),
        .Q(n_last_cfg[0]),
        .R(1'b0));
  FDSE \n_last_cfg_reg[1] 
       (.C(clk),
        .CE(u_fifo_n_11),
        .D(\n_last_cfg[1]_i_1_n_0 ),
        .Q(n_last_cfg[1]),
        .S(\n_last_cfg[6]_i_1_n_0 ));
  FDSE \n_last_cfg_reg[2] 
       (.C(clk),
        .CE(u_fifo_n_11),
        .D(\n_last_cfg[2]_i_1_n_0 ),
        .Q(n_last_cfg[2]),
        .S(\n_last_cfg[6]_i_1_n_0 ));
  FDSE \n_last_cfg_reg[3] 
       (.C(clk),
        .CE(u_fifo_n_11),
        .D(\n_last_cfg[3]_i_1_n_0 ),
        .Q(n_last_cfg[3]),
        .S(\n_last_cfg[6]_i_1_n_0 ));
  FDSE \n_last_cfg_reg[4] 
       (.C(clk),
        .CE(u_fifo_n_11),
        .D(\n_last_cfg[4]_i_1_n_0 ),
        .Q(n_last_cfg[4]),
        .S(\n_last_cfg[6]_i_1_n_0 ));
  FDSE \n_last_cfg_reg[5] 
       (.C(clk),
        .CE(u_fifo_n_11),
        .D(\n_last_cfg[5]_i_1_n_0 ),
        .Q(n_last_cfg[5]),
        .S(\n_last_cfg[6]_i_1_n_0 ));
  FDSE \n_last_cfg_reg[6] 
       (.C(clk),
        .CE(u_fifo_n_11),
        .D(\n_last_cfg[6]_i_2_n_0 ),
        .Q(n_last_cfg[6]),
        .S(\n_last_cfg[6]_i_1_n_0 ));
  FDRE \n_last_cfg_reg[7] 
       (.C(clk),
        .CE(u_fifo_n_11),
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
        .O(rd_cnt0__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair126" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \rd_cnt[2]_i_1 
       (.I0(raddr[2]),
        .I1(raddr[1]),
        .I2(raddr[0]),
        .O(\rd_cnt[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair121" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \rd_cnt[3]_i_1 
       (.I0(raddr[2]),
        .I1(raddr[0]),
        .I2(raddr[1]),
        .I3(raddr[3]),
        .O(\rd_cnt[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair121" *) 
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
        .I1(raddr[2]),
        .I2(raddr[0]),
        .I3(raddr[1]),
        .I4(raddr[3]),
        .I5(raddr[4]),
        .O(rd_cnt0__0[5]));
  FDRE \rd_cnt_reg[0] 
       (.C(clk),
        .CE(issue),
        .D(\rd_cnt[0]_i_1_n_0 ),
        .Q(raddr[0]),
        .R(rd_cnt));
  FDRE \rd_cnt_reg[1] 
       (.C(clk),
        .CE(issue),
        .D(rd_cnt0__0[1]),
        .Q(raddr[1]),
        .R(rd_cnt));
  FDRE \rd_cnt_reg[2] 
       (.C(clk),
        .CE(issue),
        .D(\rd_cnt[2]_i_1_n_0 ),
        .Q(raddr[2]),
        .R(rd_cnt));
  FDRE \rd_cnt_reg[3] 
       (.C(clk),
        .CE(issue),
        .D(\rd_cnt[3]_i_1_n_0 ),
        .Q(raddr[3]),
        .R(rd_cnt));
  FDRE \rd_cnt_reg[4] 
       (.C(clk),
        .CE(issue),
        .D(\rd_cnt[4]_i_1_n_0 ),
        .Q(raddr[4]),
        .R(rd_cnt));
  FDRE \rd_cnt_reg[5] 
       (.C(clk),
        .CE(issue),
        .D(rd_cnt0__0[5]),
        .Q(raddr[5]),
        .R(rd_cnt));
  FDRE \rd_cnt_reg[6] 
       (.C(clk),
        .CE(issue),
        .D(rd_cnt0__0[6]),
        .Q(raddr[6]),
        .R(rd_cnt));
  FDRE \rd_cnt_reg[7] 
       (.C(clk),
        .CE(issue),
        .D(rd_cnt0__0[7]),
        .Q(raddr[7]),
        .R(rd_cnt));
  FDRE rd_is_last_reg
       (.C(clk),
        .CE(1'b1),
        .D(u_recip_n_28),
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
        .R(\g_exp.u_exp_n_0 ));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* KEEP = "yes" *) 
  (* ORIG_CELL_NAME = "s_tready_r_reg" *) 
  (* RTL_MAX_FANOUT = "found" *) 
  FDRE s_tready_r_reg_rep
       (.C(clk),
        .CE(1'b1),
        .D(s_tready_r_i_1_n_0),
        .Q(s_tready_r_reg_rep_n_0),
        .R(\g_exp.u_exp_n_0 ));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* KEEP = "yes" *) 
  (* ORIG_CELL_NAME = "s_tready_r_reg" *) 
  (* RTL_MAX_FANOUT = "found" *) 
  FDRE s_tready_r_reg_rep__0
       (.C(clk),
        .CE(1'b1),
        .D(s_tready_r_i_1_n_0),
        .Q(s_tready_r_reg_rep__0_n_0),
        .R(\g_exp.u_exp_n_0 ));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* KEEP = "yes" *) 
  (* ORIG_CELL_NAME = "s_tready_r_reg" *) 
  (* RTL_MAX_FANOUT = "found" *) 
  FDRE s_tready_r_reg_rep__1
       (.C(clk),
        .CE(1'b1),
        .D(s_tready_r_i_1_n_0),
        .Q(s_tready_r_reg_rep__1_n_0),
        .R(\g_exp.u_exp_n_0 ));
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
        .R(\g_exp.u_exp_n_0 ));
  FDRE \sat_cnt_reg[10] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[11]_i_1_n_5 ),
        .Q(sat_cnt[10]),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \sat_cnt_reg[11] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[11]_i_1_n_4 ),
        .Q(sat_cnt[11]),
        .R(\g_exp.u_exp_n_0 ));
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
        .R(\g_exp.u_exp_n_0 ));
  FDRE \sat_cnt_reg[13] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[15]_i_2_n_6 ),
        .Q(sat_cnt[13]),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \sat_cnt_reg[14] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[15]_i_2_n_5 ),
        .Q(sat_cnt[14]),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \sat_cnt_reg[15] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[15]_i_2_n_4 ),
        .Q(sat_cnt[15]),
        .R(\g_exp.u_exp_n_0 ));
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
        .R(\g_exp.u_exp_n_0 ));
  FDRE \sat_cnt_reg[2] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[3]_i_1_n_5 ),
        .Q(sat_cnt[2]),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \sat_cnt_reg[3] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[3]_i_1_n_4 ),
        .Q(sat_cnt[3]),
        .R(\g_exp.u_exp_n_0 ));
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
        .R(\g_exp.u_exp_n_0 ));
  FDRE \sat_cnt_reg[5] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[7]_i_1_n_6 ),
        .Q(sat_cnt[5]),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \sat_cnt_reg[6] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[7]_i_1_n_5 ),
        .Q(sat_cnt[6]),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \sat_cnt_reg[7] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[7]_i_1_n_4 ),
        .Q(sat_cnt[7]),
        .R(\g_exp.u_exp_n_0 ));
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
        .R(\g_exp.u_exp_n_0 ));
  FDRE \sat_cnt_reg[9] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[11]_i_1_n_6 ),
        .Q(sat_cnt[9]),
        .R(\g_exp.u_exp_n_0 ));
  softmax_out_fifo u_fifo
       (.D({u_fifo_n_13,u_fifo_n_14,u_fifo_n_15,u_fifo_n_16,u_fifo_n_17}),
        .E(u_fifo_n_12),
        .Q({\FSM_onehot_state_reg_n_0_[4] ,st_out,p_0_in3_in}),
        .busy(busy),
        .clk(clk),
        .\credit_reg[5] (iss_run_reg_n_0),
        .\credit_reg[5]_0 ({credit_reg,\credit_reg_n_0_[4] ,\credit_reg_n_0_[3] ,\credit_reg_n_0_[2] ,\credit_reg_n_0_[1] ,\credit_reg_n_0_[0] }),
        .done(done),
        .dout({m_axis_tlast,m_axis_tdata}),
        .dout_vld_reg_0(m_axis_tvalid),
        .dout_vld_reg_1(\g_exp.u_exp_n_0 ),
        .m_axis_tready(m_axis_tready),
        .m_axis_tready_0(u_fifo_n_1),
        .m_axis_tready_1(u_fifo_n_18),
        .m_axis_tready_2(u_fifo_n_19),
        .start(start),
        .start_0(u_fifo_n_11),
        .wr_data(wr_data),
        .\wr_ptr_reg[5]_0 (vld_o));
  softmax_in_buf u_in_buf
       (.ADDRARDADDR({u_in_buf_n_22,u_in_buf_n_23,u_in_buf_n_24,u_in_buf_n_25,u_in_buf_n_26}),
        .CO(\g_exp.u_exp_n_5 ),
        .D(u_in_buf_n_30),
        .DI(u_in_buf_n_10),
        .E(issue),
        .Q(credit_reg),
        .any_valid(any_valid),
        .clk(clk),
        .mem_reg_192_255_6_8_0({p_0_in13_in,\FSM_onehot_state_reg_n_0_[4] ,st_out}),
        .mem_reg_192_255_6_8_1(waddr),
        .out_m0(out_m0),
        .out_m0_reg(mode_full_q),
        .out_sel_q(out_sel_q),
        .rdata(buf_q),
        .\rdata_reg[0]_0 (raddr),
        .\rdata_reg[1]_0 (u_in_buf_n_28),
        .\rdata_reg[2]_0 (u_in_buf_n_27),
        .\rdata_reg[3]_0 (u_in_buf_n_29),
        .\rdata_reg[3]_1 ({u_in_buf_n_36,u_in_buf_n_37,u_in_buf_n_38,u_in_buf_n_39}),
        .\rdata_reg[6]_0 (\g_sub.u_sub/u0 ),
        .\rdata_reg[6]_1 (u_in_buf_n_21),
        .\rdata_reg[7]_0 ({u_in_buf_n_32,u_in_buf_n_33,u_in_buf_n_34,u_in_buf_n_35}),
        .\rdata_reg[8]_0 (u_in_buf_n_0),
        .\rdata_reg[8]_1 (u_in_buf_n_31),
        .\rdata_reg[8]_2 (iss_run_reg_n_0),
        .rom_addr(rom_addr),
        .rom_mf_q_reg(\g_online_nat.u_on_nat_n_4 ),
        .rom_mf_q_reg_0(\g_online_nat.u_on_nat_n_5 ),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tuser(s_axis_tuser),
        .s_axis_tvalid(s_axis_tvalid),
        .\u_reg[11] (x_max),
        .v1(v1),
        .zero_reg(\g_exp.u_exp_n_6 ));
  softmax_max u_max
       (.O(\g_dlut.u_dlut/d9 ),
        .Q(mode_full_q),
        .S({u_max_n_14,u_max_n_15,u_max_n_16,u_max_n_17}),
        .any_valid(any_valid),
        .clk(clk),
        .d1(\g_dlut.u_dlut/d1 ),
        .d1_reg(\g_exp.u_exp_n_7 ),
        .\max_q_reg[0]_0 (p_0_in13_in),
        .\max_q_reg[7]_0 (x_max),
        .\max_q_reg[7]_1 ({u_max_n_10,u_max_n_11,u_max_n_12,u_max_n_13}),
        .\mode_full_q_reg[0] (u_max_n_9),
        .rdata(buf_q),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tuser(s_axis_tuser),
        .s_axis_tvalid(s_axis_tvalid),
        .v1(v1),
        .zero1(\g_dlut.u_dlut/zero1 ));
  softmax_mul25 u_mul
       (.\<const0>_alias (\<const0>_alias ),
        .\<const1>_alias (\<const1>_alias ),
        .B(mul_b),
        .Q(st_out),
        .SS(sat0),
        .\c1_reg[24]_0 (recip_b[24:17]),
        .clk(clk),
        .in6(in6),
        .mv(mv),
        .out(rm),
        .p_hi_reg_0({mul_p[47:24],mul_p[16]}),
        .p_hi_reg_1({u_recip_n_30,u_recip_n_31,u_recip_n_32,u_recip_n_33,u_recip_n_34,u_recip_n_35,u_recip_n_36,u_recip_n_37}),
        .p_lo_reg_i_10_psdsp_n_alias(p_lo_reg_i_10_psdsp_n_alias),
        .p_lo_reg_i_11_psdsp_n_alias(p_lo_reg_i_11_psdsp_n_alias),
        .p_lo_reg_i_12_psdsp_n_alias(p_lo_reg_i_12_psdsp_n_alias),
        .p_lo_reg_i_13_psdsp_n_alias(p_lo_reg_i_13_psdsp_n_alias),
        .p_lo_reg_i_14_psdsp_n_alias(p_lo_reg_i_14_psdsp_n_alias),
        .p_lo_reg_i_15_psdsp_n_alias(p_lo_reg_i_15_psdsp_n_alias),
        .p_lo_reg_i_16_psdsp_n_alias(p_lo_reg_i_16_psdsp_n_alias),
        .p_lo_reg_i_17_psdsp_n_alias(p_lo_reg_i_17_psdsp_n_alias),
        .p_lo_reg_i_1_psdsp_n_alias(p_lo_reg_i_1_psdsp_n_alias),
        .p_lo_reg_i_2_psdsp_n_alias(p_lo_reg_i_2_psdsp_n_alias),
        .p_lo_reg_i_3_psdsp_n_alias(p_lo_reg_i_3_psdsp_n_alias),
        .p_lo_reg_i_4_psdsp_n_alias(p_lo_reg_i_4_psdsp_n_alias),
        .p_lo_reg_i_5_psdsp_n_alias(p_lo_reg_i_5_psdsp_n_alias),
        .p_lo_reg_i_6_psdsp_n_alias(p_lo_reg_i_6_psdsp_n_alias),
        .p_lo_reg_i_7_psdsp_n_alias(p_lo_reg_i_7_psdsp_n_alias),
        .p_lo_reg_i_8_psdsp_n_alias(p_lo_reg_i_8_psdsp_n_alias),
        .p_lo_reg_i_9_psdsp_n_alias(p_lo_reg_i_9_psdsp_n_alias));
  softmax_recip u_recip
       (.D(rd_cnt0__0[7:6]),
        .E(issue),
        .\FSM_sequential_st_reg[0]_0 (\g_exp.u_exp_n_0 ),
        .Q({\FSM_onehot_state_reg_n_0_[5] ,\FSM_onehot_state_reg_n_0_[4] ,recip_start,p_0_in2_in,st_out}),
        .SR(rd_cnt),
        .clk(clk),
        .in6(in6),
        .iss_run(iss_run),
        .iss_run_reg(\g_online_nat.u_on_nat_n_7 ),
        .iss_run_reg_0(credit_reg),
        .iss_run_reg_1(iss_run_reg_n_0),
        .\it_cnt_reg[2]_0 (iters_q),
        .\mul_b_reg[24]_0 ({u_recip_n_30,u_recip_n_31,u_recip_n_32,u_recip_n_33,u_recip_n_34,u_recip_n_35,u_recip_n_36,u_recip_n_37}),
        .\mul_b_reg[24]_1 (recip_b),
        .out(rm),
        .\rd_cnt_reg[7] (raddr),
        .rd_is_last_reg(u_recip_n_28),
        .rd_is_last_reg_0(u_recip_n_29),
        .rd_is_last_reg_1({\n_last_reg_n_0_[7] ,\n_last_reg_n_0_[6] ,\n_last_reg_n_0_[5] ,\n_last_reg_n_0_[4] ,\n_last_reg_n_0_[3] ,\n_last_reg_n_0_[2] ,\n_last_reg_n_0_[1] ,\n_last_reg_n_0_[0] }),
        .rd_is_last_reg_2(rd_is_last_reg_n_0),
        .rm0_carry__4_0({mul_p[47:24],mul_p[16]}),
        .\s_q_reg[24]_0 ({\acc_reg_n_0_[24] ,\acc_reg_n_0_[23] ,\acc_reg_n_0_[22] ,\acc_reg_n_0_[21] ,\acc_reg_n_0_[20] ,\acc_reg_n_0_[19] ,\acc_reg_n_0_[18] ,\acc_reg_n_0_[17] ,\acc_reg_n_0_[16] ,\acc_reg_n_0_[15] ,\acc_reg_n_0_[14] ,\acc_reg_n_0_[13] ,\acc_reg_n_0_[12] ,\acc_reg_n_0_[11] ,\acc_reg_n_0_[10] ,\acc_reg_n_0_[9] ,\acc_reg_n_0_[8] ,\acc_reg_n_0_[7] ,\acc_reg_n_0_[6] ,\acc_reg_n_0_[5] ,\acc_reg_n_0_[4] ,\acc_reg_n_0_[3] ,\acc_reg_n_0_[2] ,\acc_reg_n_0_[1] ,\acc_reg_n_0_[0] }));
  softmax_requant u_requant
       (.D(mul_p[39:32]),
        .E(mv),
        .Q({p_0_in13_in,\FSM_onehot_state_reg_n_0_[5] ,\FSM_onehot_state_reg_n_0_[4] ,recip_start,p_0_in2_in,st_out,p_0_in3_in}),
        .SS(sat0),
        .clk(clk),
        .err_sat(err_sat),
        .ml(ml),
        .sat_cnt(sat_cnt),
        .sat_reg_0(u_requant_n_10),
        .sat_reg_1(\g_exp.u_exp_n_0 ),
        .start(start),
        .start_0(u_requant_n_11),
        .vld_o_reg_0(vld_o),
        .wr_data(wr_data));
  FDRE v1_reg
       (.C(clk),
        .CE(1'b1),
        .D(issue),
        .Q(v1),
        .R(\g_exp.u_exp_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair127" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \wr_cnt[0]_i_1 
       (.I0(waddr[0]),
        .O(\wr_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair127" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \wr_cnt[1]_i_1 
       (.I0(waddr[0]),
        .I1(waddr[1]),
        .O(wr_cnt0[1]));
  (* SOFT_HLUTNM = "soft_lutpair124" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \wr_cnt[2]_i_1 
       (.I0(waddr[2]),
        .I1(waddr[1]),
        .I2(waddr[0]),
        .O(\wr_cnt[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair124" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \wr_cnt[3]_i_1 
       (.I0(waddr[3]),
        .I1(waddr[2]),
        .I2(waddr[0]),
        .I3(waddr[1]),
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
  (* SOFT_HLUTNM = "soft_lutpair122" *) 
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
        .I2(s_axis_tvalid),
        .I3(p_0_in13_in),
        .O(wr_cnt));
  LUT2 #(
    .INIT(4'h8)) 
    \wr_cnt[7]_i_2 
       (.I0(s_axis_tvalid),
        .I1(p_0_in13_in),
        .O(p_14_in));
  (* SOFT_HLUTNM = "soft_lutpair122" *) 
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
        .CE(p_14_in),
        .D(\wr_cnt[0]_i_1_n_0 ),
        .Q(waddr[0]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[1] 
       (.C(clk),
        .CE(p_14_in),
        .D(wr_cnt0[1]),
        .Q(waddr[1]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[2] 
       (.C(clk),
        .CE(p_14_in),
        .D(\wr_cnt[2]_i_1_n_0 ),
        .Q(waddr[2]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[3] 
       (.C(clk),
        .CE(p_14_in),
        .D(\wr_cnt[3]_i_1_n_0 ),
        .Q(waddr[3]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[4] 
       (.C(clk),
        .CE(p_14_in),
        .D(\wr_cnt[4]_i_1_n_0 ),
        .Q(waddr[4]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[5] 
       (.C(clk),
        .CE(p_14_in),
        .D(\wr_cnt[5]_i_1_n_0 ),
        .Q(waddr[5]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[6] 
       (.C(clk),
        .CE(p_14_in),
        .D(wr_cnt0[6]),
        .Q(waddr[6]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[7] 
       (.C(clk),
        .CE(p_14_in),
        .D(wr_cnt0[7]),
        .Q(waddr[7]),
        .R(wr_cnt));
  LUT6 #(
    .INIT(64'hEEEFEFEFEEE0E0E0)) 
    wr_is_last_i_1
       (.I0(wr_is_last_i_2_n_0),
        .I1(wr_is_last_i_3_n_0),
        .I2(u_fifo_n_11),
        .I3(s_axis_tvalid),
        .I4(p_0_in13_in),
        .I5(wr_is_last),
        .O(wr_is_last_i_1_n_0));
  LUT5 #(
    .INIT(32'h18844221)) 
    wr_is_last_i_10
       (.I0(n_last_cfg[1]),
        .I1(waddr[2]),
        .I2(waddr[1]),
        .I3(waddr[0]),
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
       (.I0(p_0_in13_in),
        .I1(s_axis_tvalid),
        .O(wr_is_last_i_7_n_0));
  LUT6 #(
    .INIT(64'h0000015401540154)) 
    wr_is_last_i_8
       (.I0(cfg_N[3]),
        .I1(cfg_N[0]),
        .I2(cfg_N[1]),
        .I3(cfg_N[2]),
        .I4(s_axis_tvalid),
        .I5(p_0_in13_in),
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
