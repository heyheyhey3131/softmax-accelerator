// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Mon Dec  7 15:00:59 2026
// Host        : luwenyuan running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               E:/AntigravityOutputs/rtl_projects/softmax_proj_combined/syn/full_online/softmax_top_funcsim.v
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
    iexp_vld,
    \rem_1_reg[4]_0 ,
    zero_1,
    zero_2,
    zero_3,
    zero_4,
    zero_5,
    zero_6,
    zero_7,
    zero_8,
    \g_on.l2_reg ,
    s_axis_tvalid_0,
    \FSM_onehot_state_reg[5] ,
    B,
    in21,
    \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ,
    \ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ,
    last_o_reg_0,
    clk,
    last_10,
    vld_i0,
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
    \FSM_onehot_state_reg[0] ,
    \FSM_onehot_state_reg[0]_0 ,
    \FSM_onehot_state_reg[0]_1 ,
    \FSM_onehot_state_reg[0]_2 ,
    s_axis_tvalid,
    \n_last_reg[0] ,
    wr_is_last,
    s_axis_tlast,
    \g_on.v2 ,
    pla_vld,
    \g_on.l2 ,
    pla_last,
    \b1_reg[16] ,
    \g_on.e2 ,
    \b1_reg[16]_0 ,
    \b1_reg[15] ,
    \b1_reg[14] ,
    \b1_reg[13] ,
    \b1_reg[12] ,
    \b1_reg[11] ,
    \b1_reg[10] ,
    \b1_reg[9] ,
    \b1_reg[8] ,
    \b1_reg[7] ,
    \b1_reg[6] ,
    \b1_reg[5] ,
    \b1_reg[4] ,
    \b1_reg[3] ,
    \b1_reg[2] ,
    \b1_reg[1] ,
    \b1_reg[0] ,
    \acc_reg[24] ,
    \mv_reg[3] ,
    \ml_reg[3] ,
    \rem_2_reg[8]_0 ,
    \z_7_reg[4]_0 );
  output last_5_reg_r_0;
  output iexp_last;
  output vld_1;
  output vld_2;
  output vld_3;
  output vld_4;
  output vld_5;
  output vld_6;
  output vld_7;
  output iexp_vld;
  output \rem_1_reg[4]_0 ;
  output zero_1;
  output zero_2;
  output zero_3;
  output zero_4;
  output zero_5;
  output zero_6;
  output zero_7;
  output zero_8;
  output [0:0]\g_on.l2_reg ;
  output [0:0]s_axis_tvalid_0;
  output [0:0]\FSM_onehot_state_reg[5] ;
  output [16:0]B;
  output [24:0]in21;
  output \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ;
  output \ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ;
  input last_o_reg_0;
  input clk;
  input last_10;
  input vld_i0;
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
  input \FSM_onehot_state_reg[0] ;
  input \FSM_onehot_state_reg[0]_0 ;
  input \FSM_onehot_state_reg[0]_1 ;
  input \FSM_onehot_state_reg[0]_2 ;
  input s_axis_tvalid;
  input [3:0]\n_last_reg[0] ;
  input wr_is_last;
  input s_axis_tlast;
  input \g_on.v2 ;
  input pla_vld;
  input \g_on.l2 ;
  input pla_last;
  input [16:0]\b1_reg[16] ;
  input [16:0]\g_on.e2 ;
  input \b1_reg[16]_0 ;
  input \b1_reg[15] ;
  input \b1_reg[14] ;
  input \b1_reg[13] ;
  input \b1_reg[12] ;
  input \b1_reg[11] ;
  input \b1_reg[10] ;
  input \b1_reg[9] ;
  input \b1_reg[8] ;
  input \b1_reg[7] ;
  input \b1_reg[6] ;
  input \b1_reg[5] ;
  input \b1_reg[4] ;
  input \b1_reg[3] ;
  input \b1_reg[2] ;
  input \b1_reg[1] ;
  input \b1_reg[0] ;
  input [24:0]\acc_reg[24] ;
  input \mv_reg[3] ;
  input \ml_reg[3] ;
  input [0:0]\rem_2_reg[8]_0 ;
  input [0:0]\z_7_reg[4]_0 ;

  wire [16:0]B;
  wire [0:0]D;
  wire [0:0]E;
  wire \FSM_onehot_state[6]_i_2_n_0 ;
  wire \FSM_onehot_state_reg[0] ;
  wire \FSM_onehot_state_reg[0]_0 ;
  wire \FSM_onehot_state_reg[0]_1 ;
  wire \FSM_onehot_state_reg[0]_2 ;
  wire [0:0]\FSM_onehot_state_reg[5] ;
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
  wire \acc_reg[11]_i_2_n_0 ;
  wire \acc_reg[15]_i_2_n_0 ;
  wire \acc_reg[19]_i_2_n_0 ;
  wire \acc_reg[23]_i_2_n_0 ;
  wire [24:0]\acc_reg[24] ;
  wire \acc_reg[3]_i_2_n_0 ;
  wire \acc_reg[7]_i_2_n_0 ;
  wire \b1_reg[0] ;
  wire \b1_reg[10] ;
  wire \b1_reg[11] ;
  wire \b1_reg[12] ;
  wire \b1_reg[13] ;
  wire \b1_reg[14] ;
  wire \b1_reg[15] ;
  wire [16:0]\b1_reg[16] ;
  wire \b1_reg[16]_0 ;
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
  wire [9:9]d3;
  wire \e_q[14]_i_1_n_0 ;
  wire \e_q[15]_i_1__0_n_0 ;
  wire \e_q[16]_i_1_n_0 ;
  wire \e_q[16]_i_2__0_n_0 ;
  wire [16:0]\g_on.e2 ;
  wire \g_on.l2 ;
  wire [0:0]\g_on.l2_reg ;
  wire \g_on.v2 ;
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
  wire iexp_vld;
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
  wire [3:0]\n_last_reg[0] ;
  wire ovf_8;
  wire ovf_80;
  wire ovf_82;
  wire ovf_8_i_4_n_0;
  wire ovf_8_i_5_n_0;
  wire ovf_8_i_6_n_0;
  wire ovf_8_i_7_n_0;
  wire [16:0]p_0_in;
  wire [14:0]p_1_in;
  wire p_lo_reg_i_18_n_0;
  wire p_lo_reg_i_19_n_0;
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
  wire p_lo_reg_i_30_n_0;
  wire p_lo_reg_i_31_n_0;
  wire p_lo_reg_i_32_n_0;
  wire p_lo_reg_i_33_n_0;
  wire p_lo_reg_i_34_n_0;
  wire pla_last;
  wire pla_vld;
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
  wire s_axis_tlast;
  wire s_axis_tvalid;
  wire [0:0]s_axis_tvalid_0;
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
  wire vld_i0;
  wire wr_is_last;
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
  wire [3:0]\NLW_acc_reg[24]_i_3_CO_UNCONNECTED ;
  wire [3:1]\NLW_acc_reg[24]_i_3_O_UNCONNECTED ;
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

  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFF4)) 
    \FSM_onehot_state[6]_i_1 
       (.I0(\FSM_onehot_state[6]_i_2_n_0 ),
        .I1(\FSM_onehot_state_reg[0] ),
        .I2(\FSM_onehot_state_reg[0]_0 ),
        .I3(s_axis_tvalid_0),
        .I4(\FSM_onehot_state_reg[0]_1 ),
        .I5(\FSM_onehot_state_reg[0]_2 ),
        .O(\g_on.l2_reg ));
  LUT3 #(
    .INIT(8'h01)) 
    \FSM_onehot_state[6]_i_2 
       (.I0(\g_on.l2 ),
        .I1(iexp_last),
        .I2(pla_last),
        .O(\FSM_onehot_state[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h555556A6AAAA56A6)) 
    \acc[11]_i_3 
       (.I0(\acc_reg[24] [11]),
        .I1(\b1_reg[11] ),
        .I2(\g_on.v2 ),
        .I3(\g_on.e2 [11]),
        .I4(iexp_vld),
        .I5(iexp_e[11]),
        .O(\acc[11]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h555556A6AAAA56A6)) 
    \acc[11]_i_4 
       (.I0(\acc_reg[24] [10]),
        .I1(\b1_reg[10] ),
        .I2(\g_on.v2 ),
        .I3(\g_on.e2 [10]),
        .I4(iexp_vld),
        .I5(iexp_e[10]),
        .O(\acc[11]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h555556A6AAAA56A6)) 
    \acc[11]_i_5 
       (.I0(\acc_reg[24] [9]),
        .I1(\b1_reg[9] ),
        .I2(\g_on.v2 ),
        .I3(\g_on.e2 [9]),
        .I4(iexp_vld),
        .I5(iexp_e[9]),
        .O(\acc[11]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h555556A6AAAA56A6)) 
    \acc[11]_i_6 
       (.I0(\acc_reg[24] [8]),
        .I1(\b1_reg[8] ),
        .I2(\g_on.v2 ),
        .I3(\g_on.e2 [8]),
        .I4(iexp_vld),
        .I5(iexp_e[8]),
        .O(\acc[11]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h555556A6AAAA56A6)) 
    \acc[15]_i_3 
       (.I0(\acc_reg[24] [15]),
        .I1(\b1_reg[15] ),
        .I2(\g_on.v2 ),
        .I3(\g_on.e2 [15]),
        .I4(iexp_vld),
        .I5(iexp_e[15]),
        .O(\acc[15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h555556A6AAAA56A6)) 
    \acc[15]_i_4 
       (.I0(\acc_reg[24] [14]),
        .I1(\b1_reg[14] ),
        .I2(\g_on.v2 ),
        .I3(\g_on.e2 [14]),
        .I4(iexp_vld),
        .I5(iexp_e[14]),
        .O(\acc[15]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h555556A6AAAA56A6)) 
    \acc[15]_i_5 
       (.I0(\acc_reg[24] [13]),
        .I1(\b1_reg[13] ),
        .I2(\g_on.v2 ),
        .I3(\g_on.e2 [13]),
        .I4(iexp_vld),
        .I5(iexp_e[13]),
        .O(\acc[15]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h555556A6AAAA56A6)) 
    \acc[15]_i_6 
       (.I0(\acc_reg[24] [12]),
        .I1(\b1_reg[12] ),
        .I2(\g_on.v2 ),
        .I3(\g_on.e2 [12]),
        .I4(iexp_vld),
        .I5(iexp_e[12]),
        .O(\acc[15]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h555556A6AAAA56A6)) 
    \acc[19]_i_3 
       (.I0(\acc_reg[24] [16]),
        .I1(\b1_reg[16]_0 ),
        .I2(\g_on.v2 ),
        .I3(\g_on.e2 [16]),
        .I4(iexp_vld),
        .I5(iexp_e[16]),
        .O(\acc[19]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFFFEAAAA)) 
    \acc[24]_i_1 
       (.I0(\n_last_reg[0] [2]),
        .I1(\g_on.v2 ),
        .I2(iexp_vld),
        .I3(pla_vld),
        .I4(\n_last_reg[0] [1]),
        .O(\FSM_onehot_state_reg[5] ));
  LUT6 #(
    .INIT(64'h555556A6AAAA56A6)) 
    \acc[3]_i_3 
       (.I0(\acc_reg[24] [3]),
        .I1(\b1_reg[3] ),
        .I2(\g_on.v2 ),
        .I3(\g_on.e2 [3]),
        .I4(iexp_vld),
        .I5(iexp_e[3]),
        .O(\acc[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h555556A6AAAA56A6)) 
    \acc[3]_i_4 
       (.I0(\acc_reg[24] [2]),
        .I1(\b1_reg[2] ),
        .I2(\g_on.v2 ),
        .I3(\g_on.e2 [2]),
        .I4(iexp_vld),
        .I5(iexp_e[2]),
        .O(\acc[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h555556A6AAAA56A6)) 
    \acc[3]_i_5 
       (.I0(\acc_reg[24] [1]),
        .I1(\b1_reg[1] ),
        .I2(\g_on.v2 ),
        .I3(\g_on.e2 [1]),
        .I4(iexp_vld),
        .I5(iexp_e[1]),
        .O(\acc[3]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h555556A6AAAA56A6)) 
    \acc[3]_i_6 
       (.I0(\acc_reg[24] [0]),
        .I1(\b1_reg[0] ),
        .I2(\g_on.v2 ),
        .I3(\g_on.e2 [0]),
        .I4(iexp_vld),
        .I5(iexp_e[0]),
        .O(\acc[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h555556A6AAAA56A6)) 
    \acc[7]_i_3 
       (.I0(\acc_reg[24] [7]),
        .I1(\b1_reg[7] ),
        .I2(\g_on.v2 ),
        .I3(\g_on.e2 [7]),
        .I4(iexp_vld),
        .I5(iexp_e[7]),
        .O(\acc[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h555556A6AAAA56A6)) 
    \acc[7]_i_4 
       (.I0(\acc_reg[24] [6]),
        .I1(\b1_reg[6] ),
        .I2(\g_on.v2 ),
        .I3(\g_on.e2 [6]),
        .I4(iexp_vld),
        .I5(iexp_e[6]),
        .O(\acc[7]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h555556A6AAAA56A6)) 
    \acc[7]_i_5 
       (.I0(\acc_reg[24] [5]),
        .I1(\b1_reg[5] ),
        .I2(\g_on.v2 ),
        .I3(\g_on.e2 [5]),
        .I4(iexp_vld),
        .I5(iexp_e[5]),
        .O(\acc[7]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h555556A6AAAA56A6)) 
    \acc[7]_i_6 
       (.I0(\acc_reg[24] [4]),
        .I1(\b1_reg[4] ),
        .I2(\g_on.v2 ),
        .I3(\g_on.e2 [4]),
        .I4(iexp_vld),
        .I5(iexp_e[4]),
        .O(\acc[7]_i_6_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[11]_i_2 
       (.CI(\acc_reg[7]_i_2_n_0 ),
        .CO({\acc_reg[11]_i_2_n_0 ,\NLW_acc_reg[11]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(\acc_reg[24] [11:8]),
        .O(in21[11:8]),
        .S({\acc[11]_i_3_n_0 ,\acc[11]_i_4_n_0 ,\acc[11]_i_5_n_0 ,\acc[11]_i_6_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[15]_i_2 
       (.CI(\acc_reg[11]_i_2_n_0 ),
        .CO({\acc_reg[15]_i_2_n_0 ,\NLW_acc_reg[15]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(\acc_reg[24] [15:12]),
        .O(in21[15:12]),
        .S({\acc[15]_i_3_n_0 ,\acc[15]_i_4_n_0 ,\acc[15]_i_5_n_0 ,\acc[15]_i_6_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[19]_i_2 
       (.CI(\acc_reg[15]_i_2_n_0 ),
        .CO({\acc_reg[19]_i_2_n_0 ,\NLW_acc_reg[19]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\acc_reg[24] [16]}),
        .O(in21[19:16]),
        .S({\acc_reg[24] [19:17],\acc[19]_i_3_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[23]_i_2 
       (.CI(\acc_reg[19]_i_2_n_0 ),
        .CO({\acc_reg[23]_i_2_n_0 ,\NLW_acc_reg[23]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in21[23:20]),
        .S(\acc_reg[24] [23:20]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[24]_i_3 
       (.CI(\acc_reg[23]_i_2_n_0 ),
        .CO(\NLW_acc_reg[24]_i_3_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_acc_reg[24]_i_3_O_UNCONNECTED [3:1],in21[24]}),
        .S({1'b0,1'b0,1'b0,\acc_reg[24] [24]}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[3]_i_2 
       (.CI(1'b0),
        .CO({\acc_reg[3]_i_2_n_0 ,\NLW_acc_reg[3]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(\acc_reg[24] [3:0]),
        .O(in21[3:0]),
        .S({\acc[3]_i_3_n_0 ,\acc[3]_i_4_n_0 ,\acc[3]_i_5_n_0 ,\acc[3]_i_6_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[7]_i_2 
       (.CI(\acc_reg[3]_i_2_n_0 ),
        .CO({\acc_reg[7]_i_2_n_0 ,\NLW_acc_reg[7]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(\acc_reg[24] [7:4]),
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
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \hh_4[2]_i_1 
       (.I0(uh[1]),
        .I1(uh[0]),
        .O(\hh_4[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \hh_4[3]_i_1 
       (.I0(uh[0]),
        .I1(uh[1]),
        .I2(uh[2]),
        .O(\hh_4[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'h2878)) 
    \hh_4[4]_i_1 
       (.I0(uh[0]),
        .I1(uh[3]),
        .I2(uh[2]),
        .I3(uh[1]),
        .O(\hh_4[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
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
  (* \PinAttr:I1:HOLD_DETOUR  = "153" *) 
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
  (* \PinAttr:I1:HOLD_DETOUR  = "154" *) 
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
  (* \PinAttr:I1:HOLD_DETOUR  = "153" *) 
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
  (* \PinAttr:I1:HOLD_DETOUR  = "153" *) 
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
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \ll_4[2]_i_1 
       (.I0(\u_3_reg_n_0_[1] ),
        .I1(\u_3_reg_n_0_[0] ),
        .O(ll_40[2]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'h48)) 
    \ll_4[3]_i_1 
       (.I0(\u_3_reg_n_0_[2] ),
        .I1(\u_3_reg_n_0_[0] ),
        .I2(\u_3_reg_n_0_[1] ),
        .O(ll_40[3]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'h468A)) 
    \ll_4[4]_i_1 
       (.I0(\u_3_reg_n_0_[2] ),
        .I1(\u_3_reg_n_0_[0] ),
        .I2(\u_3_reg_n_0_[1] ),
        .I3(\u_3_reg_n_0_[3] ),
        .O(ll_40[4]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h1478E488)) 
    \ll_4[5]_i_1 
       (.I0(\u_3_reg_n_0_[3] ),
        .I1(\u_3_reg_n_0_[1] ),
        .I2(\u_3_reg_n_0_[0] ),
        .I3(\u_3_reg_n_0_[2] ),
        .I4(\u_3_reg_n_0_[4] ),
        .O(ll_40[5]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'hE0F82878)) 
    \ll_4[6]_i_1 
       (.I0(\u_3_reg_n_0_[1] ),
        .I1(\u_3_reg_n_0_[4] ),
        .I2(\u_3_reg_n_0_[3] ),
        .I3(\u_3_reg_n_0_[2] ),
        .I4(\u_3_reg_n_0_[0] ),
        .O(ll_40[6]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'hB480BC80)) 
    \ll_4[7]_i_1 
       (.I0(\u_3_reg_n_0_[1] ),
        .I1(\u_3_reg_n_0_[4] ),
        .I2(\u_3_reg_n_0_[3] ),
        .I3(\u_3_reg_n_0_[2] ),
        .I4(\u_3_reg_n_0_[0] ),
        .O(ll_40[7]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'hC700CF00)) 
    \ll_4[8]_i_1 
       (.I0(\u_3_reg_n_0_[0] ),
        .I1(\u_3_reg_n_0_[2] ),
        .I2(\u_3_reg_n_0_[3] ),
        .I3(\u_3_reg_n_0_[4] ),
        .I4(\u_3_reg_n_0_[1] ),
        .O(ll_40[8]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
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
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h8)) 
    ml_reg_gate
       (.I0(\ml_reg[3] ),
        .I1(last_3_reg_r_n_0),
        .O(\ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h8)) 
    mv_reg_gate
       (.I0(\mv_reg[3] ),
        .I1(last_3_reg_r_n_0),
        .O(\mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ));
  LUT4 #(
    .INIT(16'h8880)) 
    \n_last[7]_i_1 
       (.I0(s_axis_tvalid),
        .I1(\n_last_reg[0] [3]),
        .I2(wr_is_last),
        .I3(s_axis_tlast),
        .O(s_axis_tvalid_0));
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
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_1
       (.I0(p_lo_reg_i_18_n_0),
        .I1(\n_last_reg[0] [0]),
        .I2(\b1_reg[16] [16]),
        .O(B[16]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_10
       (.I0(p_lo_reg_i_27_n_0),
        .I1(\n_last_reg[0] [0]),
        .I2(\b1_reg[16] [7]),
        .O(B[7]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_11
       (.I0(p_lo_reg_i_28_n_0),
        .I1(\n_last_reg[0] [0]),
        .I2(\b1_reg[16] [6]),
        .O(B[6]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_12
       (.I0(p_lo_reg_i_29_n_0),
        .I1(\n_last_reg[0] [0]),
        .I2(\b1_reg[16] [5]),
        .O(B[5]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_13
       (.I0(p_lo_reg_i_30_n_0),
        .I1(\n_last_reg[0] [0]),
        .I2(\b1_reg[16] [4]),
        .O(B[4]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_14
       (.I0(p_lo_reg_i_31_n_0),
        .I1(\n_last_reg[0] [0]),
        .I2(\b1_reg[16] [3]),
        .O(B[3]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_15
       (.I0(p_lo_reg_i_32_n_0),
        .I1(\n_last_reg[0] [0]),
        .I2(\b1_reg[16] [2]),
        .O(B[2]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_16
       (.I0(p_lo_reg_i_33_n_0),
        .I1(\n_last_reg[0] [0]),
        .I2(\b1_reg[16] [1]),
        .O(B[1]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_17
       (.I0(p_lo_reg_i_34_n_0),
        .I1(\n_last_reg[0] [0]),
        .I2(\b1_reg[16] [0]),
        .O(B[0]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    p_lo_reg_i_18
       (.I0(iexp_e[16]),
        .I1(iexp_vld),
        .I2(\g_on.e2 [16]),
        .I3(\g_on.v2 ),
        .I4(\b1_reg[16]_0 ),
        .O(p_lo_reg_i_18_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    p_lo_reg_i_19
       (.I0(iexp_e[15]),
        .I1(iexp_vld),
        .I2(\g_on.e2 [15]),
        .I3(\g_on.v2 ),
        .I4(\b1_reg[15] ),
        .O(p_lo_reg_i_19_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_2
       (.I0(p_lo_reg_i_19_n_0),
        .I1(\n_last_reg[0] [0]),
        .I2(\b1_reg[16] [15]),
        .O(B[15]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    p_lo_reg_i_20
       (.I0(iexp_e[14]),
        .I1(iexp_vld),
        .I2(\g_on.e2 [14]),
        .I3(\g_on.v2 ),
        .I4(\b1_reg[14] ),
        .O(p_lo_reg_i_20_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    p_lo_reg_i_21
       (.I0(iexp_e[13]),
        .I1(iexp_vld),
        .I2(\g_on.e2 [13]),
        .I3(\g_on.v2 ),
        .I4(\b1_reg[13] ),
        .O(p_lo_reg_i_21_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    p_lo_reg_i_22
       (.I0(iexp_e[12]),
        .I1(iexp_vld),
        .I2(\g_on.e2 [12]),
        .I3(\g_on.v2 ),
        .I4(\b1_reg[12] ),
        .O(p_lo_reg_i_22_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    p_lo_reg_i_23
       (.I0(iexp_e[11]),
        .I1(iexp_vld),
        .I2(\g_on.e2 [11]),
        .I3(\g_on.v2 ),
        .I4(\b1_reg[11] ),
        .O(p_lo_reg_i_23_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    p_lo_reg_i_24
       (.I0(iexp_e[10]),
        .I1(iexp_vld),
        .I2(\g_on.e2 [10]),
        .I3(\g_on.v2 ),
        .I4(\b1_reg[10] ),
        .O(p_lo_reg_i_24_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    p_lo_reg_i_25
       (.I0(iexp_e[9]),
        .I1(iexp_vld),
        .I2(\g_on.e2 [9]),
        .I3(\g_on.v2 ),
        .I4(\b1_reg[9] ),
        .O(p_lo_reg_i_25_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    p_lo_reg_i_26
       (.I0(iexp_e[8]),
        .I1(iexp_vld),
        .I2(\g_on.e2 [8]),
        .I3(\g_on.v2 ),
        .I4(\b1_reg[8] ),
        .O(p_lo_reg_i_26_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    p_lo_reg_i_27
       (.I0(iexp_e[7]),
        .I1(iexp_vld),
        .I2(\g_on.e2 [7]),
        .I3(\g_on.v2 ),
        .I4(\b1_reg[7] ),
        .O(p_lo_reg_i_27_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    p_lo_reg_i_28
       (.I0(iexp_e[6]),
        .I1(iexp_vld),
        .I2(\g_on.e2 [6]),
        .I3(\g_on.v2 ),
        .I4(\b1_reg[6] ),
        .O(p_lo_reg_i_28_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    p_lo_reg_i_29
       (.I0(iexp_e[5]),
        .I1(iexp_vld),
        .I2(\g_on.e2 [5]),
        .I3(\g_on.v2 ),
        .I4(\b1_reg[5] ),
        .O(p_lo_reg_i_29_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_3
       (.I0(p_lo_reg_i_20_n_0),
        .I1(\n_last_reg[0] [0]),
        .I2(\b1_reg[16] [14]),
        .O(B[14]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    p_lo_reg_i_30
       (.I0(iexp_e[4]),
        .I1(iexp_vld),
        .I2(\g_on.e2 [4]),
        .I3(\g_on.v2 ),
        .I4(\b1_reg[4] ),
        .O(p_lo_reg_i_30_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    p_lo_reg_i_31
       (.I0(iexp_e[3]),
        .I1(iexp_vld),
        .I2(\g_on.e2 [3]),
        .I3(\g_on.v2 ),
        .I4(\b1_reg[3] ),
        .O(p_lo_reg_i_31_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    p_lo_reg_i_32
       (.I0(iexp_e[2]),
        .I1(iexp_vld),
        .I2(\g_on.e2 [2]),
        .I3(\g_on.v2 ),
        .I4(\b1_reg[2] ),
        .O(p_lo_reg_i_32_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    p_lo_reg_i_33
       (.I0(iexp_e[1]),
        .I1(iexp_vld),
        .I2(\g_on.e2 [1]),
        .I3(\g_on.v2 ),
        .I4(\b1_reg[1] ),
        .O(p_lo_reg_i_33_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    p_lo_reg_i_34
       (.I0(iexp_e[0]),
        .I1(iexp_vld),
        .I2(\g_on.e2 [0]),
        .I3(\g_on.v2 ),
        .I4(\b1_reg[0] ),
        .O(p_lo_reg_i_34_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_4
       (.I0(p_lo_reg_i_21_n_0),
        .I1(\n_last_reg[0] [0]),
        .I2(\b1_reg[16] [13]),
        .O(B[13]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_5
       (.I0(p_lo_reg_i_22_n_0),
        .I1(\n_last_reg[0] [0]),
        .I2(\b1_reg[16] [12]),
        .O(B[12]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_6
       (.I0(p_lo_reg_i_23_n_0),
        .I1(\n_last_reg[0] [0]),
        .I2(\b1_reg[16] [11]),
        .O(B[11]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_7
       (.I0(p_lo_reg_i_24_n_0),
        .I1(\n_last_reg[0] [0]),
        .I2(\b1_reg[16] [10]),
        .O(B[10]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_8
       (.I0(p_lo_reg_i_25_n_0),
        .I1(\n_last_reg[0] [0]),
        .I2(\b1_reg[16] [9]),
        .O(B[9]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_9
       (.I0(p_lo_reg_i_26_n_0),
        .I1(\n_last_reg[0] [0]),
        .I2(\b1_reg[16] [8]),
        .O(B[8]));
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
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h01FE)) 
    \rem_2[3]_i_1 
       (.I0(\rem_2[7]_i_2_n_0 ),
        .I1(\rem_2[6]_i_2_n_0 ),
        .I2(\rem_2[6]_i_4_n_0 ),
        .I3(\rem_1_reg_n_0_[3] ),
        .O(\rem_2[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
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
        .D(vld_i0),
        .Q(vld_1),
        .R(last_o_reg_0));
  FDRE vld_2_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_1),
        .Q(vld_2),
        .R(last_o_reg_0));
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
        .Q(iexp_vld),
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
    p_2_out,
    mv0,
    \FSM_onehot_state_reg[4] ,
    last_o_reg_0,
    vld_i03_out,
    clk,
    zero_a_reg_0,
    last_a0,
    last_o_reg_1,
    iexp_last,
    \g_on.l2 ,
    \FSM_onehot_state_reg[0] ,
    iexp_vld,
    \g_on.v2 ,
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
  output [0:0]p_2_out;
  output mv0;
  output \FSM_onehot_state_reg[4] ;
  input last_o_reg_0;
  input vld_i03_out;
  input clk;
  input zero_a_reg_0;
  input last_a0;
  input last_o_reg_1;
  input iexp_last;
  input \g_on.l2 ;
  input [1:0]\FSM_onehot_state_reg[0] ;
  input iexp_vld;
  input \g_on.v2 ;
  input [1:0]\w_b_reg[15]_0 ;
  input [0:0]E;
  input [3:0]D;
  input [6:0]\idx_a_reg[6]_0 ;

  wire [23:8]C;
  wire [3:0]D;
  wire [0:0]E;
  wire [1:0]\FSM_onehot_state_reg[0] ;
  wire \FSM_onehot_state_reg[4] ;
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
  wire \g_on.l2 ;
  wire \g_on.v2 ;
  wire [6:0]idx_a;
  wire [6:0]\idx_a_reg[6]_0 ;
  wire iexp_last;
  wire iexp_vld;
  wire last_a0;
  wire \last_d_reg_srl4___g_exp.u_exp_g_iexp.u_iexp_last_4_reg_r_n_0 ;
  wire \last_e_reg_g_exp.u_exp_g_iexp.u_iexp_last_5_reg_r_n_0 ;
  wire last_e_reg_gate_n_0;
  wire last_o_reg_0;
  wire last_o_reg_1;
  wire m_d0;
  wire mv0;
  wire [0:0]p_2_out;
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

  LUT4 #(
    .INIT(16'hAAA8)) 
    \FSM_onehot_state[6]_i_3 
       (.I0(\FSM_onehot_state_reg[0] [1]),
        .I1(pla_vld),
        .I2(iexp_vld),
        .I3(\g_on.v2 ),
        .O(\FSM_onehot_state_reg[4] ));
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
  (* \PinAttr:D:HOLD_DETOUR  = "202" *) 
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
        .I1(last_o_reg_1),
        .O(last_e_reg_gate_n_0));
  FDRE last_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(last_e_reg_gate_n_0),
        .Q(pla_last),
        .R(last_o_reg_0));
  LUT4 #(
    .INIT(16'hAAA8)) 
    \ml_reg[1]_srl2___g_exp.u_exp_g_iexp.u_iexp_last_2_reg_r_i_1 
       (.I0(mv0),
        .I1(pla_last),
        .I2(iexp_last),
        .I3(\g_on.l2 ),
        .O(p_2_out));
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mv_reg[1]_srl2___g_exp.u_exp_g_iexp.u_iexp_last_2_reg_r_i_1 
       (.I0(\FSM_onehot_state_reg[0] [0]),
        .I1(pla_vld),
        .I2(iexp_vld),
        .I3(\g_on.v2 ),
        .O(mv0));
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
    CO,
    O,
    E,
    s_axis_tvalid_0,
    p_2_out,
    mv0,
    \FSM_onehot_state_reg[5] ,
    B,
    in21,
    \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ,
    \ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ,
    clk,
    zero_reg,
    Q,
    S,
    DI,
    \u_reg[11] ,
    \FSM_onehot_state_reg[0] ,
    \FSM_onehot_state_reg[0]_0 ,
    \FSM_onehot_state_reg[0]_1 ,
    l1,
    vld_a_reg,
    v1,
    s_axis_tvalid,
    \n_last_reg[0] ,
    wr_is_last,
    s_axis_tlast,
    \b1_reg[16] ,
    \acc_reg[24] ,
    \mv_reg[3] ,
    \ml_reg[3] ,
    D,
    \u_reg[12] ,
    \g_on.k1_reg[4]_0 ,
    \t_a_reg[5] ,
    rst_n);
  output rst_n_0;
  output [0:0]CO;
  output [0:0]O;
  output [0:0]E;
  output [0:0]s_axis_tvalid_0;
  output [0:0]p_2_out;
  output mv0;
  output [0:0]\FSM_onehot_state_reg[5] ;
  output [16:0]B;
  output [24:0]in21;
  output \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ;
  output \ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ;
  input clk;
  input zero_reg;
  input [6:0]Q;
  input [3:0]S;
  input [0:0]DI;
  input [3:0]\u_reg[11] ;
  input \FSM_onehot_state_reg[0] ;
  input \FSM_onehot_state_reg[0]_0 ;
  input \FSM_onehot_state_reg[0]_1 ;
  input l1;
  input [1:0]vld_a_reg;
  input v1;
  input s_axis_tvalid;
  input [3:0]\n_last_reg[0] ;
  input wr_is_last;
  input s_axis_tlast;
  input [16:0]\b1_reg[16] ;
  input [24:0]\acc_reg[24] ;
  input \mv_reg[3] ;
  input \ml_reg[3] ;
  input [7:0]D;
  input [0:0]\u_reg[12] ;
  input [4:0]\g_on.k1_reg[4]_0 ;
  input [1:0]\t_a_reg[5] ;
  input rst_n;

  wire [16:0]B;
  wire [0:0]CO;
  wire [7:0]D;
  wire [0:0]DI;
  wire [0:0]E;
  wire \FSM_onehot_state_reg[0] ;
  wire \FSM_onehot_state_reg[0]_0 ;
  wire \FSM_onehot_state_reg[0]_1 ;
  wire [0:0]\FSM_onehot_state_reg[5] ;
  wire [0:0]O;
  wire [6:0]Q;
  wire [3:0]S;
  wire [24:0]\acc_reg[24] ;
  wire [16:0]\b1_reg[16] ;
  wire clk;
  wire \g_iexp.u_iexp_n_0 ;
  wire \g_iexp.u_iexp_n_10 ;
  wire [16:0]\g_on.e2 ;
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
  wire \g_pla.u_pla_n_22 ;
  wire \g_pla.u_pla_n_3 ;
  wire \g_pla.u_pla_n_4 ;
  wire \g_pla.u_pla_n_5 ;
  wire \g_pla.u_pla_n_6 ;
  wire \g_pla.u_pla_n_7 ;
  wire \g_pla.u_pla_n_8 ;
  wire \g_pla.u_pla_n_9 ;
  wire \g_sub.u_sub_n_22 ;
  wire \g_sub.u_sub_n_25 ;
  wire \g_sub.u_sub_n_26 ;
  wire \g_sub.u_sub_n_27 ;
  wire \g_sub.u_sub_n_28 ;
  wire \g_sub.u_sub_n_29 ;
  wire \g_sub.u_sub_n_30 ;
  wire \g_sub.u_sub_n_8 ;
  wire \g_sub.u_sub_n_9 ;
  wire ge1b;
  wire hh_40;
  wire idx_a0;
  wire [6:0]idx_c;
  wire iexp_last;
  wire iexp_vld;
  wire [24:0]in21;
  wire l1;
  wire l_70;
  wire last_10;
  wire last_a0;
  wire ls_80;
  wire \ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ;
  wire \ml_reg[3] ;
  wire mv0;
  wire \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ;
  wire \mv_reg[3] ;
  wire [3:0]\n_last_reg[0] ;
  wire [0:0]p_2_out;
  wire pla_last;
  wire pla_vld;
  wire rem_10;
  wire rem_20;
  wire rst_n;
  wire rst_n_0;
  wire s_axis_tlast;
  wire s_axis_tvalid;
  wire [0:0]s_axis_tvalid_0;
  wire sc_vld;
  wire sc_zero;
  wire sq_50;
  wire t1_60;
  wire [1:0]\t_a_reg[5] ;
  wire [8:5]t_c;
  wire u_30;
  wire [3:0]\u_reg[11] ;
  wire [0:0]\u_reg[12] ;
  wire v1;
  wire vld_1;
  wire vld_2;
  wire vld_3;
  wire vld_4;
  wire vld_5;
  wire vld_6;
  wire vld_7;
  wire [1:0]vld_a_reg;
  wire vld_i0;
  wire vld_i03_out;
  wire wr_is_last;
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
  softmax_exp_iexp \g_iexp.u_iexp 
       (.B(B),
        .D(ge1b),
        .E(u_30),
        .\FSM_onehot_state_reg[0] (\g_pla.u_pla_n_22 ),
        .\FSM_onehot_state_reg[0]_0 (\FSM_onehot_state_reg[0] ),
        .\FSM_onehot_state_reg[0]_1 (\FSM_onehot_state_reg[0]_0 ),
        .\FSM_onehot_state_reg[0]_2 (\FSM_onehot_state_reg[0]_1 ),
        .\FSM_onehot_state_reg[5] (\FSM_onehot_state_reg[5] ),
        .\acc_reg[24] (\acc_reg[24] ),
        .\b1_reg[0] (\g_pla.u_pla_n_16 ),
        .\b1_reg[10] (\g_pla.u_pla_n_6 ),
        .\b1_reg[11] (\g_pla.u_pla_n_5 ),
        .\b1_reg[12] (\g_pla.u_pla_n_4 ),
        .\b1_reg[13] (\g_pla.u_pla_n_3 ),
        .\b1_reg[14] (\g_pla.u_pla_n_2 ),
        .\b1_reg[15] (\g_pla.u_pla_n_1 ),
        .\b1_reg[16] (\b1_reg[16] ),
        .\b1_reg[16]_0 (\g_pla.u_pla_n_18 ),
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
        .\g_on.e2 (\g_on.e2 ),
        .\g_on.l2 (\g_on.l2 ),
        .\g_on.l2_reg (E),
        .\g_on.v2 (\g_on.v2 ),
        .iexp_last(iexp_last),
        .iexp_vld(iexp_vld),
        .in21(in21),
        .last_10(last_10),
        .last_5_reg_r_0(\g_iexp.u_iexp_n_0 ),
        .last_o_reg_0(rst_n_0),
        .ls_80(ls_80),
        .\ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r (\ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ),
        .\ml_reg[3] (\ml_reg[3] ),
        .\mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r (\mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r ),
        .\mv_reg[3] (\mv_reg[3] ),
        .\n_last_reg[0] (\n_last_reg[0] ),
        .pla_last(pla_last),
        .pla_vld(pla_vld),
        .rem_10(rem_10),
        .\rem_1_reg[10]_0 (\g_sub.u_sub_n_30 ),
        .\rem_1_reg[3]_0 (\g_sub.u_sub_n_9 ),
        .\rem_1_reg[4]_0 (\g_iexp.u_iexp_n_10 ),
        .\rem_1_reg[4]_1 (\g_sub.u_sub_n_22 ),
        .\rem_1_reg[5]_0 (\g_sub.u_sub_n_25 ),
        .\rem_1_reg[6]_0 (\g_sub.u_sub_n_26 ),
        .\rem_1_reg[7]_0 (\g_sub.u_sub_n_27 ),
        .\rem_1_reg[8]_0 (\g_sub.u_sub_n_28 ),
        .\rem_1_reg[9]_0 (\g_sub.u_sub_n_29 ),
        .\rem_2_reg[8]_0 (rem_20),
        .s_axis_tlast(s_axis_tlast),
        .s_axis_tvalid(s_axis_tvalid),
        .s_axis_tvalid_0(s_axis_tvalid_0),
        .vld_1(vld_1),
        .vld_2(vld_2),
        .vld_3(vld_3),
        .vld_4(vld_4),
        .vld_5(vld_5),
        .vld_6(vld_6),
        .vld_7(vld_7),
        .vld_i0(vld_i0),
        .wr_is_last(wr_is_last),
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
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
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
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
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
        .Q(\g_on.e2 [0]),
        .R(1'b0));
  FDRE \g_on.e2_reg[10] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[10]_i_1_n_0 ),
        .Q(\g_on.e2 [10]),
        .R(1'b0));
  FDRE \g_on.e2_reg[11] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[11]_i_1_n_0 ),
        .Q(\g_on.e2 [11]),
        .R(1'b0));
  FDRE \g_on.e2_reg[12] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[12]_i_1_n_0 ),
        .Q(\g_on.e2 [12]),
        .R(1'b0));
  FDRE \g_on.e2_reg[13] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[13]_i_1_n_0 ),
        .Q(\g_on.e2 [13]),
        .R(1'b0));
  FDRE \g_on.e2_reg[14] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[14]_i_1_n_0 ),
        .Q(\g_on.e2 [14]),
        .R(1'b0));
  FDRE \g_on.e2_reg[15] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[15]_i_1_n_0 ),
        .Q(\g_on.e2 [15]),
        .R(1'b0));
  FDRE \g_on.e2_reg[16] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[16]_i_1_n_0 ),
        .Q(\g_on.e2 [16]),
        .R(1'b0));
  FDRE \g_on.e2_reg[1] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[1]_i_1_n_0 ),
        .Q(\g_on.e2 [1]),
        .R(1'b0));
  FDRE \g_on.e2_reg[2] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[2]_i_1_n_0 ),
        .Q(\g_on.e2 [2]),
        .R(1'b0));
  FDRE \g_on.e2_reg[3] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[3]_i_1_n_0 ),
        .Q(\g_on.e2 [3]),
        .R(1'b0));
  FDRE \g_on.e2_reg[4] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[4]_i_1_n_0 ),
        .Q(\g_on.e2 [4]),
        .R(1'b0));
  FDRE \g_on.e2_reg[5] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[5]_i_1_n_0 ),
        .Q(\g_on.e2 [5]),
        .R(1'b0));
  FDRE \g_on.e2_reg[6] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[6]_i_1_n_0 ),
        .Q(\g_on.e2 [6]),
        .R(1'b0));
  FDRE \g_on.e2_reg[7] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[7]_i_1_n_0 ),
        .Q(\g_on.e2 [7]),
        .R(1'b0));
  FDRE \g_on.e2_reg[8] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[8]_i_1_n_0 ),
        .Q(\g_on.e2 [8]),
        .R(1'b0));
  FDRE \g_on.e2_reg[9] 
       (.C(clk),
        .CE(\g_on.v1 ),
        .D(\g_on.e2[9]_i_1_n_0 ),
        .Q(\g_on.e2 [9]),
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
  LUT4 #(
    .INIT(16'h8000)) 
    \g_on.l1_i_1 
       (.I0(l1),
        .I1(vld_a_reg[1]),
        .I2(vld_a_reg[0]),
        .I3(v1),
        .O(\g_on.l10 ));
  FDRE \g_on.l1_reg 
       (.C(clk),
        .CE(1'b1),
        .D(\g_on.l10 ),
        .Q(\g_on.l1 ),
        .R(rst_n_0));
  FDRE \g_on.l2_reg 
       (.C(clk),
        .CE(1'b1),
        .D(\g_on.l1 ),
        .Q(\g_on.l2 ),
        .R(rst_n_0));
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
  LUT3 #(
    .INIT(8'h80)) 
    \g_on.v1_i_1 
       (.I0(v1),
        .I1(vld_a_reg[0]),
        .I2(vld_a_reg[1]),
        .O(\g_on.v10 ));
  FDRE \g_on.v1_reg 
       (.C(clk),
        .CE(1'b1),
        .D(\g_on.v10 ),
        .Q(\g_on.v1 ),
        .R(rst_n_0));
  FDRE \g_on.v2_reg 
       (.C(clk),
        .CE(1'b1),
        .D(\g_on.v1 ),
        .Q(\g_on.v2 ),
        .R(rst_n_0));
  softmax_exp_pla \g_pla.u_pla 
       (.D(t_c),
        .E(idx_a0),
        .\FSM_onehot_state_reg[0] (\n_last_reg[0] [1:0]),
        .\FSM_onehot_state_reg[4] (\g_pla.u_pla_n_22 ),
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
        .\g_on.l2 (\g_on.l2 ),
        .\g_on.v2 (\g_on.v2 ),
        .\idx_a_reg[6]_0 (idx_c),
        .iexp_last(iexp_last),
        .iexp_vld(iexp_vld),
        .last_a0(last_a0),
        .last_o_reg_0(rst_n_0),
        .last_o_reg_1(\g_iexp.u_iexp_n_0 ),
        .mv0(mv0),
        .p_2_out(p_2_out),
        .pla_last(pla_last),
        .pla_vld(pla_vld),
        .vld_i03_out(vld_i03_out),
        .\w_b_reg[15]_0 (\t_a_reg[5] ),
        .zero_a(zero_a),
        .zero_a_reg_0(\g_sub.u_sub_n_8 ));
  softmax_sub_clamp \g_sub.u_sub 
       (.CO(CO),
        .D(ge1b),
        .DI(DI),
        .E(idx_a0),
        .O(O),
        .Q(Q),
        .S(S),
        .clk(clk),
        .\h_q_reg[1] (idx_c),
        .\h_q_reg[1]_0 (t_c),
        .l1(l1),
        .last_10(last_10),
        .last_a0(last_a0),
        .\n_reg[10]_0 (\g_sub.u_sub_n_30 ),
        .\n_reg[12]_0 (\g_sub.u_sub_n_9 ),
        .\n_reg[12]_1 (D),
        .\n_reg[5]_0 (\g_sub.u_sub_n_25 ),
        .\n_reg[5]_1 (\g_sub.u_sub_n_26 ),
        .\n_reg[7]_0 (\g_sub.u_sub_n_27 ),
        .\n_reg[8]_0 (\g_sub.u_sub_n_28 ),
        .\n_reg[9]_0 (\g_sub.u_sub_n_29 ),
        .rem_10(rem_10),
        .\rem_1_reg[4] (\g_sub.u_sub_n_22 ),
        .\rem_1_reg[4]_0 (\g_iexp.u_iexp_n_10 ),
        .sc_vld(sc_vld),
        .sc_zero(sc_zero),
        .\t_a_reg[5] (\t_a_reg[5] ),
        .\u_reg[11]_0 (\u_reg[11] ),
        .\u_reg[12]_0 (\u_reg[12] ),
        .v1(v1),
        .vld_a_reg(vld_a_reg),
        .vld_i0(vld_i0),
        .vld_i03_out(vld_i03_out),
        .vld_o_reg_0(rst_n_0),
        .zero_a(zero_a),
        .zero_reg_0(\g_sub.u_sub_n_8 ),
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
  LUT2 #(
    .INIT(4'h2)) 
    \z_7[4]_i_1 
       (.I0(vld_6),
        .I1(zero_6),
        .O(l_70));
  LUT5 #(
    .INIT(32'hFBFF0800)) 
    zero_1_i_1
       (.I0(sc_zero),
        .I1(sc_vld),
        .I2(vld_a_reg[1]),
        .I3(vld_a_reg[0]),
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
   (\rdata_reg[6]_0 ,
    \rdata_reg[6]_1 ,
    E,
    DI,
    \rdata_reg[6]_2 ,
    \max_q_reg[7] ,
    \rdata_reg[7]_0 ,
    S,
    \rdata_reg[7]_1 ,
    O,
    \rdata_reg[7]_2 ,
    Q,
    \rdata_reg[7]_3 ,
    \g_on.k1_reg[4] ,
    CO,
    mem_reg_192_255_3_5_0,
    s_axis_tvalid,
    clk,
    s_axis_tdata,
    \rdata_reg[0]_0 );
  output \rdata_reg[6]_0 ;
  output [0:0]\rdata_reg[6]_1 ;
  output [0:0]E;
  output [0:0]DI;
  output [6:0]\rdata_reg[6]_2 ;
  output [4:0]\max_q_reg[7] ;
  output [3:0]\rdata_reg[7]_0 ;
  output [3:0]S;
  output [0:0]\rdata_reg[7]_1 ;
  input [0:0]O;
  input \rdata_reg[7]_2 ;
  input [2:0]Q;
  input [0:0]\rdata_reg[7]_3 ;
  input [7:0]\g_on.k1_reg[4] ;
  input [0:0]CO;
  input [7:0]mem_reg_192_255_3_5_0;
  input s_axis_tvalid;
  input clk;
  input [7:0]s_axis_tdata;
  input [7:0]\rdata_reg[0]_0 ;

  wire [0:0]CO;
  wire [0:0]DI;
  wire [0:0]E;
  wire [0:0]O;
  wire [2:0]Q;
  wire [3:0]S;
  wire clk;
  wire \g_on.k1[4]_i_2_n_0 ;
  wire [7:0]\g_on.k1_reg[4] ;
  wire [4:0]\max_q_reg[7] ;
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
  wire mem_reg_192_255_0_2_i_1_n_0;
  wire mem_reg_192_255_0_2_n_0;
  wire mem_reg_192_255_0_2_n_1;
  wire mem_reg_192_255_0_2_n_2;
  wire [7:0]mem_reg_192_255_3_5_0;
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
  wire [7:7]rdata;
  wire [7:0]rdata0;
  wire [7:0]\rdata_reg[0]_0 ;
  wire \rdata_reg[6]_0 ;
  wire [0:0]\rdata_reg[6]_1 ;
  wire [6:0]\rdata_reg[6]_2 ;
  wire [3:0]\rdata_reg[7]_0 ;
  wire [0:0]\rdata_reg[7]_1 ;
  wire \rdata_reg[7]_2 ;
  wire [0:0]\rdata_reg[7]_3 ;
  wire [7:0]s_axis_tdata;
  wire s_axis_tvalid;
  wire zero_reg_i_2_n_3;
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
  wire [3:1]NLW_zero_reg_i_2_CO_UNCONNECTED;
  wire [3:0]NLW_zero_reg_i_2_O_UNCONNECTED;

  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \g_on.k1[0]_i_1 
       (.I0(\rdata_reg[6]_2 [3]),
        .I1(\g_on.k1_reg[4] [3]),
        .O(\max_q_reg[7] [0]));
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT4 #(
    .INIT(16'h6966)) 
    \g_on.k1[1]_i_1 
       (.I0(\rdata_reg[6]_2 [4]),
        .I1(\g_on.k1_reg[4] [4]),
        .I2(\g_on.k1_reg[4] [3]),
        .I3(\rdata_reg[6]_2 [3]),
        .O(\max_q_reg[7] [1]));
  LUT6 #(
    .INIT(64'h6696969966966696)) 
    \g_on.k1[2]_i_1 
       (.I0(\rdata_reg[6]_2 [5]),
        .I1(\g_on.k1_reg[4] [5]),
        .I2(\rdata_reg[6]_2 [4]),
        .I3(\g_on.k1_reg[4] [4]),
        .I4(\g_on.k1_reg[4] [3]),
        .I5(\rdata_reg[6]_2 [3]),
        .O(\max_q_reg[7] [2]));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \g_on.k1[3]_i_1 
       (.I0(\rdata_reg[6]_2 [6]),
        .I1(\g_on.k1_reg[4] [6]),
        .I2(\g_on.k1[4]_i_2_n_0 ),
        .O(\max_q_reg[7] [3]));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT5 #(
    .INIT(32'h96996696)) 
    \g_on.k1[4]_i_1 
       (.I0(\g_on.k1_reg[4] [7]),
        .I1(rdata),
        .I2(\rdata_reg[6]_2 [6]),
        .I3(\g_on.k1_reg[4] [6]),
        .I4(\g_on.k1[4]_i_2_n_0 ),
        .O(\max_q_reg[7] [4]));
  LUT6 #(
    .INIT(64'h2F02FFFF00002F02)) 
    \g_on.k1[4]_i_2 
       (.I0(\rdata_reg[6]_2 [3]),
        .I1(\g_on.k1_reg[4] [3]),
        .I2(\g_on.k1_reg[4] [4]),
        .I3(\rdata_reg[6]_2 [4]),
        .I4(\g_on.k1_reg[4] [5]),
        .I5(\rdata_reg[6]_2 [5]),
        .O(\g_on.k1[4]_i_2_n_0 ));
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
        .ADDRD(mem_reg_192_255_3_5_0[5:0]),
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
       (.I0(mem_reg_192_255_3_5_0[6]),
        .I1(mem_reg_192_255_3_5_0[7]),
        .I2(s_axis_tvalid),
        .I3(Q[2]),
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
        .ADDRD(mem_reg_192_255_3_5_0[5:0]),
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
        .ADDRD(mem_reg_192_255_3_5_0[5:0]),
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
        .ADDRD(mem_reg_192_255_3_5_0[5:0]),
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
       (.I0(mem_reg_192_255_3_5_0[6]),
        .I1(mem_reg_192_255_3_5_0[7]),
        .I2(Q[2]),
        .I3(s_axis_tvalid),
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
        .ADDRD(mem_reg_192_255_3_5_0[5:0]),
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
        .ADDRD(mem_reg_192_255_3_5_0[5:0]),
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
        .ADDRD(mem_reg_192_255_3_5_0[5:0]),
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
       (.I0(mem_reg_192_255_3_5_0[6]),
        .I1(mem_reg_192_255_3_5_0[7]),
        .I2(s_axis_tvalid),
        .I3(Q[2]),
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
        .ADDRD(mem_reg_192_255_3_5_0[5:0]),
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
        .ADDRD(mem_reg_192_255_3_5_0[5:0]),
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
        .ADDRD(mem_reg_192_255_3_5_0[5:0]),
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
       (.I0(mem_reg_192_255_3_5_0[7]),
        .I1(mem_reg_192_255_3_5_0[6]),
        .I2(Q[2]),
        .I3(s_axis_tvalid),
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
        .ADDRD(mem_reg_192_255_3_5_0[5:0]),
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
        .ADDRD(mem_reg_192_255_3_5_0[5:0]),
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
  LUT2 #(
    .INIT(4'h9)) 
    \n[12]_i_2 
       (.I0(rdata),
        .I1(\g_on.k1_reg[4] [7]),
        .O(\rdata_reg[7]_1 ));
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
        .Q(\rdata_reg[6]_2 [0]),
        .R(1'b0));
  FDRE \rdata_reg[1] 
       (.C(clk),
        .CE(E),
        .D(rdata0[1]),
        .Q(\rdata_reg[6]_2 [1]),
        .R(1'b0));
  FDRE \rdata_reg[2] 
       (.C(clk),
        .CE(E),
        .D(rdata0[2]),
        .Q(\rdata_reg[6]_2 [2]),
        .R(1'b0));
  FDRE \rdata_reg[3] 
       (.C(clk),
        .CE(E),
        .D(rdata0[3]),
        .Q(\rdata_reg[6]_2 [3]),
        .R(1'b0));
  FDRE \rdata_reg[4] 
       (.C(clk),
        .CE(E),
        .D(rdata0[4]),
        .Q(\rdata_reg[6]_2 [4]),
        .R(1'b0));
  FDRE \rdata_reg[5] 
       (.C(clk),
        .CE(E),
        .D(rdata0[5]),
        .Q(\rdata_reg[6]_2 [5]),
        .R(1'b0));
  FDRE \rdata_reg[6] 
       (.C(clk),
        .CE(E),
        .D(rdata0[6]),
        .Q(\rdata_reg[6]_2 [6]),
        .R(1'b0));
  FDRE \rdata_reg[7] 
       (.C(clk),
        .CE(E),
        .D(rdata0[7]),
        .Q(rdata),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    s_carry__0_i_1
       (.I0(rdata),
        .O(DI));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry__0_i_2
       (.I0(rdata),
        .I1(\g_on.k1_reg[4] [7]),
        .O(\rdata_reg[7]_0 [3]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry__0_i_3
       (.I0(\rdata_reg[6]_2 [6]),
        .I1(\g_on.k1_reg[4] [6]),
        .O(\rdata_reg[7]_0 [2]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry__0_i_4
       (.I0(\rdata_reg[6]_2 [5]),
        .I1(\g_on.k1_reg[4] [5]),
        .O(\rdata_reg[7]_0 [1]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry__0_i_5
       (.I0(\rdata_reg[6]_2 [4]),
        .I1(\g_on.k1_reg[4] [4]),
        .O(\rdata_reg[7]_0 [0]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry_i_1
       (.I0(\rdata_reg[6]_2 [3]),
        .I1(\g_on.k1_reg[4] [3]),
        .O(S[3]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry_i_2
       (.I0(\rdata_reg[6]_2 [2]),
        .I1(\g_on.k1_reg[4] [2]),
        .O(S[2]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry_i_3
       (.I0(\rdata_reg[6]_2 [1]),
        .I1(\g_on.k1_reg[4] [1]),
        .O(S[1]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry_i_4
       (.I0(\rdata_reg[6]_2 [0]),
        .I1(\g_on.k1_reg[4] [0]),
        .O(S[0]));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \u[12]_i_1 
       (.I0(O),
        .O(\rdata_reg[6]_1 ));
  LUT4 #(
    .INIT(16'hAA08)) 
    v1_i_1
       (.I0(\rdata_reg[7]_2 ),
        .I1(Q[0]),
        .I2(\rdata_reg[7]_3 ),
        .I3(Q[1]),
        .O(E));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT2 #(
    .INIT(4'h1)) 
    zero_i_1
       (.I0(zero_reg_i_2_n_3),
        .I1(O),
        .O(\rdata_reg[6]_0 ));
  CARRY4 zero_reg_i_2
       (.CI(CO),
        .CO({NLW_zero_reg_i_2_CO_UNCONNECTED[3:1],zero_reg_i_2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_zero_reg_i_2_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,1'b1}));
endmodule

module softmax_max
   (\FSM_onehot_state_reg[6] ,
    SR,
    \max_q_reg[7]_0 ,
    \s_axis_tdata[7] ,
    \s_axis_tdata[7]_0 ,
    D,
    Q,
    s_axis_tvalid,
    \k_a_reg[4] ,
    wr_first,
    s_axis_tdata,
    \n_reg[12] ,
    \n_reg[12]_0 ,
    clk);
  output [0:0]\FSM_onehot_state_reg[6] ;
  output [0:0]SR;
  output [7:0]\max_q_reg[7]_0 ;
  output [3:0]\s_axis_tdata[7] ;
  output [4:0]\s_axis_tdata[7]_0 ;
  output [7:0]D;
  input [0:0]Q;
  input s_axis_tvalid;
  input [1:0]\k_a_reg[4] ;
  input wr_first;
  input [7:0]s_axis_tdata;
  input [0:0]\n_reg[12] ;
  input [6:0]\n_reg[12]_0 ;
  input clk;

  wire [7:0]D;
  wire [0:0]\FSM_onehot_state_reg[6] ;
  wire [0:0]Q;
  wire [0:0]SR;
  wire clk;
  wire \ds_a[4]_i_3_n_0 ;
  wire \ds_a[4]_i_4_n_0 ;
  wire \k_a[4]_i_3_n_0 ;
  wire [1:0]\k_a_reg[4] ;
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
  wire [7:0]\max_q_reg[7]_0 ;
  wire \n[12]_i_3_n_0 ;
  wire \n[12]_i_4_n_0 ;
  wire \n[12]_i_5_n_0 ;
  wire \n[8]_i_2_n_0 ;
  wire \n[8]_i_3_n_0 ;
  wire \n[8]_i_4_n_0 ;
  wire \n[8]_i_5_n_0 ;
  wire [0:0]\n_reg[12] ;
  wire [6:0]\n_reg[12]_0 ;
  wire \n_reg[8]_i_1_n_0 ;
  wire [7:0]s_axis_tdata;
  wire [3:0]\s_axis_tdata[7] ;
  wire [4:0]\s_axis_tdata[7]_0 ;
  wire s_axis_tvalid;
  wire wr_first;
  wire [2:0]NLW_max_q2_carry_CO_UNCONNECTED;
  wire [3:0]NLW_max_q2_carry_O_UNCONNECTED;
  wire [3:0]\NLW_n_reg[12]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_n_reg[8]_i_1_CO_UNCONNECTED ;

  LUT2 #(
    .INIT(4'h6)) 
    \ds_a[0]_i_1 
       (.I0(s_axis_tdata[3]),
        .I1(\max_q_reg[7]_0 [3]),
        .O(\s_axis_tdata[7]_0 [0]));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT4 #(
    .INIT(16'h4BB4)) 
    \ds_a[1]_i_1 
       (.I0(s_axis_tdata[3]),
        .I1(\max_q_reg[7]_0 [3]),
        .I2(\max_q_reg[7]_0 [4]),
        .I3(s_axis_tdata[4]),
        .O(\s_axis_tdata[7]_0 [1]));
  LUT6 #(
    .INIT(64'h6966666699996966)) 
    \ds_a[2]_i_1 
       (.I0(\max_q_reg[7]_0 [5]),
        .I1(s_axis_tdata[5]),
        .I2(s_axis_tdata[3]),
        .I3(\max_q_reg[7]_0 [3]),
        .I4(\max_q_reg[7]_0 [4]),
        .I5(s_axis_tdata[4]),
        .O(\s_axis_tdata[7]_0 [2]));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT3 #(
    .INIT(8'h69)) 
    \ds_a[3]_i_1 
       (.I0(\max_q_reg[7]_0 [6]),
        .I1(s_axis_tdata[6]),
        .I2(\ds_a[4]_i_4_n_0 ),
        .O(\s_axis_tdata[7]_0 [3]));
  LUT6 #(
    .INIT(64'h8000800080000000)) 
    \ds_a[4]_i_1 
       (.I0(Q),
        .I1(s_axis_tvalid),
        .I2(\k_a_reg[4] [1]),
        .I3(\k_a_reg[4] [0]),
        .I4(\ds_a[4]_i_3_n_0 ),
        .I5(wr_first),
        .O(SR));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT5 #(
    .INIT(32'h66969699)) 
    \ds_a[4]_i_2 
       (.I0(s_axis_tdata[7]),
        .I1(\max_q_reg[7]_0 [7]),
        .I2(\max_q_reg[7]_0 [6]),
        .I3(s_axis_tdata[6]),
        .I4(\ds_a[4]_i_4_n_0 ),
        .O(\s_axis_tdata[7]_0 [4]));
  LUT6 #(
    .INIT(64'h0000000071F33071)) 
    \ds_a[4]_i_3 
       (.I0(\k_a[4]_i_3_n_0 ),
        .I1(\max_q_reg[7]_0 [7]),
        .I2(s_axis_tdata[7]),
        .I3(s_axis_tdata[6]),
        .I4(\max_q_reg[7]_0 [6]),
        .I5(wr_first),
        .O(\ds_a[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBB2BFFFF0000BB2B)) 
    \ds_a[4]_i_4 
       (.I0(s_axis_tdata[4]),
        .I1(\max_q_reg[7]_0 [4]),
        .I2(\max_q_reg[7]_0 [3]),
        .I3(s_axis_tdata[3]),
        .I4(\max_q_reg[7]_0 [5]),
        .I5(s_axis_tdata[5]),
        .O(\ds_a[4]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT4 #(
    .INIT(16'h2DD2)) 
    \k_a[1]_i_1 
       (.I0(s_axis_tdata[3]),
        .I1(\max_q_reg[7]_0 [3]),
        .I2(\max_q_reg[7]_0 [4]),
        .I3(s_axis_tdata[4]),
        .O(\s_axis_tdata[7] [0]));
  LUT6 #(
    .INIT(64'h44D4BB2BBB2B44D4)) 
    \k_a[2]_i_1 
       (.I0(\max_q_reg[7]_0 [4]),
        .I1(s_axis_tdata[4]),
        .I2(s_axis_tdata[3]),
        .I3(\max_q_reg[7]_0 [3]),
        .I4(\max_q_reg[7]_0 [5]),
        .I5(s_axis_tdata[5]),
        .O(\s_axis_tdata[7] [1]));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \k_a[3]_i_1 
       (.I0(s_axis_tdata[6]),
        .I1(\max_q_reg[7]_0 [6]),
        .I2(\k_a[4]_i_3_n_0 ),
        .O(\s_axis_tdata[7] [2]));
  LUT5 #(
    .INIT(32'h00008000)) 
    \k_a[4]_i_1 
       (.I0(Q),
        .I1(s_axis_tvalid),
        .I2(\k_a_reg[4] [1]),
        .I3(\k_a_reg[4] [0]),
        .I4(\ds_a[4]_i_3_n_0 ),
        .O(\FSM_onehot_state_reg[6] ));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT5 #(
    .INIT(32'h96996696)) 
    \k_a[4]_i_2 
       (.I0(s_axis_tdata[7]),
        .I1(\max_q_reg[7]_0 [7]),
        .I2(\k_a[4]_i_3_n_0 ),
        .I3(\max_q_reg[7]_0 [6]),
        .I4(s_axis_tdata[6]),
        .O(\s_axis_tdata[7] [3]));
  LUT6 #(
    .INIT(64'h40F4FFFF000040F4)) 
    \k_a[4]_i_3 
       (.I0(\max_q_reg[7]_0 [3]),
        .I1(s_axis_tdata[3]),
        .I2(s_axis_tdata[4]),
        .I3(\max_q_reg[7]_0 [4]),
        .I4(\max_q_reg[7]_0 [5]),
        .I5(s_axis_tdata[5]),
        .O(\k_a[4]_i_3_n_0 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 max_q2_carry
       (.CI(1'b0),
        .CO({max_q2_carry_n_0,NLW_max_q2_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({max_q2_carry_i_1_n_0,max_q2_carry_i_2_n_0,max_q2_carry_i_3_n_0,max_q2_carry_i_4_n_0}),
        .O(NLW_max_q2_carry_O_UNCONNECTED[3:0]),
        .S({max_q2_carry_i_5_n_0,max_q2_carry_i_6_n_0,max_q2_carry_i_7_n_0,max_q2_carry_i_8_n_0}));
  LUT4 #(
    .INIT(16'h22B2)) 
    max_q2_carry_i_1
       (.I0(\max_q_reg[7]_0 [7]),
        .I1(s_axis_tdata[7]),
        .I2(s_axis_tdata[6]),
        .I3(\max_q_reg[7]_0 [6]),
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
    .INIT(16'h20F2)) 
    max_q2_carry_i_3
       (.I0(s_axis_tdata[2]),
        .I1(\max_q_reg[7]_0 [2]),
        .I2(s_axis_tdata[3]),
        .I3(\max_q_reg[7]_0 [3]),
        .O(max_q2_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    max_q2_carry_i_4
       (.I0(s_axis_tdata[1]),
        .I1(\max_q_reg[7]_0 [1]),
        .I2(s_axis_tdata[0]),
        .I3(\max_q_reg[7]_0 [0]),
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
       (.I0(\max_q_reg[7]_0 [5]),
        .I1(s_axis_tdata[5]),
        .I2(\max_q_reg[7]_0 [4]),
        .I3(s_axis_tdata[4]),
        .O(max_q2_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    max_q2_carry_i_7
       (.I0(\max_q_reg[7]_0 [3]),
        .I1(s_axis_tdata[3]),
        .I2(\max_q_reg[7]_0 [2]),
        .I3(s_axis_tdata[2]),
        .O(max_q2_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    max_q2_carry_i_8
       (.I0(\max_q_reg[7]_0 [1]),
        .I1(s_axis_tdata[1]),
        .I2(\max_q_reg[7]_0 [0]),
        .I3(s_axis_tdata[0]),
        .O(max_q2_carry_i_8_n_0));
  LUT4 #(
    .INIT(16'hE000)) 
    \max_q[7]_i_1 
       (.I0(max_q2_carry_n_0),
        .I1(wr_first),
        .I2(s_axis_tvalid),
        .I3(Q),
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
  LUT2 #(
    .INIT(4'h9)) 
    \n[12]_i_3 
       (.I0(\max_q_reg[7]_0 [6]),
        .I1(\n_reg[12]_0 [6]),
        .O(\n[12]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \n[12]_i_4 
       (.I0(\max_q_reg[7]_0 [5]),
        .I1(\n_reg[12]_0 [5]),
        .O(\n[12]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \n[12]_i_5 
       (.I0(\max_q_reg[7]_0 [4]),
        .I1(\n_reg[12]_0 [4]),
        .O(\n[12]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \n[8]_i_2 
       (.I0(\max_q_reg[7]_0 [3]),
        .I1(\n_reg[12]_0 [3]),
        .O(\n[8]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \n[8]_i_3 
       (.I0(\max_q_reg[7]_0 [2]),
        .I1(\n_reg[12]_0 [2]),
        .O(\n[8]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \n[8]_i_4 
       (.I0(\max_q_reg[7]_0 [1]),
        .I1(\n_reg[12]_0 [1]),
        .O(\n[8]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \n[8]_i_5 
       (.I0(\max_q_reg[7]_0 [0]),
        .I1(\n_reg[12]_0 [0]),
        .O(\n[8]_i_5_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \n_reg[12]_i_1 
       (.CI(\n_reg[8]_i_1_n_0 ),
        .CO(\NLW_n_reg[12]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,\max_q_reg[7]_0 [6:4]}),
        .O(D[7:4]),
        .S({\n_reg[12] ,\n[12]_i_3_n_0 ,\n[12]_i_4_n_0 ,\n[12]_i_5_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \n_reg[8]_i_1 
       (.CI(1'b0),
        .CO({\n_reg[8]_i_1_n_0 ,\NLW_n_reg[8]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b1),
        .DI(\max_q_reg[7]_0 [3:0]),
        .O(D[3:0]),
        .S({\n[8]_i_2_n_0 ,\n[8]_i_3_n_0 ,\n[8]_i_4_n_0 ,\n[8]_i_5_n_0 }));
endmodule

module softmax_mul25
   (p_lo_d,
    P,
    SS,
    in6,
    clk,
    Q,
    mul_b,
    out,
    \c1_reg[24]_0 ,
    E);
  output [0:0]p_lo_d;
  output [23:0]P;
  output [0:0]SS;
  output [23:0]in6;
  input clk;
  input [0:0]Q;
  input [24:0]mul_b;
  input [23:0]out;
  input [7:0]\c1_reg[24]_0 ;
  input [0:0]E;

  wire [0:0]E;
  wire [23:0]P;
  wire [0:0]Q;
  wire [0:0]SS;
  wire [16:0]b1;
  wire [31:17]c1;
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
  wire [23:0]out;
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

  FDRE \b1_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[0]),
        .Q(b1[0]),
        .R(1'b0));
  FDRE \b1_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[10]),
        .Q(b1[10]),
        .R(1'b0));
  FDRE \b1_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[11]),
        .Q(b1[11]),
        .R(1'b0));
  FDRE \b1_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[12]),
        .Q(b1[12]),
        .R(1'b0));
  FDRE \b1_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[13]),
        .Q(b1[13]),
        .R(1'b0));
  FDRE \b1_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[14]),
        .Q(b1[14]),
        .R(1'b0));
  FDRE \b1_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[15]),
        .Q(b1[15]),
        .R(1'b0));
  FDRE \b1_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[16]),
        .Q(b1[16]),
        .R(1'b0));
  FDRE \b1_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[1]),
        .Q(b1[1]),
        .R(1'b0));
  FDRE \b1_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[2]),
        .Q(b1[2]),
        .R(1'b0));
  FDRE \b1_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[3]),
        .Q(b1[3]),
        .R(1'b0));
  FDRE \b1_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[4]),
        .Q(b1[4]),
        .R(1'b0));
  FDRE \b1_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[5]),
        .Q(b1[5]),
        .R(1'b0));
  FDRE \b1_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[6]),
        .Q(b1[6]),
        .R(1'b0));
  FDRE \b1_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[7]),
        .Q(b1[7]),
        .R(1'b0));
  FDRE \b1_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[8]),
        .Q(b1[8]),
        .R(1'b0));
  FDRE \b1_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[9]),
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
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[12]_i_4 
       (.I0(P[3]),
        .O(\mul_b[12]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[12]_i_5 
       (.I0(P[2]),
        .O(\mul_b[12]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[12]_i_6 
       (.I0(P[1]),
        .O(\mul_b[12]_i_6_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[16]_i_3 
       (.I0(P[8]),
        .O(\mul_b[16]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[16]_i_4 
       (.I0(P[7]),
        .O(\mul_b[16]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[16]_i_5 
       (.I0(P[6]),
        .O(\mul_b[16]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[16]_i_6 
       (.I0(P[5]),
        .O(\mul_b[16]_i_6_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[20]_i_3 
       (.I0(P[12]),
        .O(\mul_b[20]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[20]_i_4 
       (.I0(P[11]),
        .O(\mul_b[20]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[20]_i_5 
       (.I0(P[10]),
        .O(\mul_b[20]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[20]_i_6 
       (.I0(P[9]),
        .O(\mul_b[20]_i_6_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[24]_i_4 
       (.I0(P[15]),
        .O(\mul_b[24]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[24]_i_5 
       (.I0(P[14]),
        .O(\mul_b[24]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[24]_i_6 
       (.I0(P[13]),
        .O(\mul_b[24]_i_6_n_0 ));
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
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[4]_i_5 
       (.I0(p_hi_reg_n_103),
        .O(\mul_b[4]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[4]_i_6 
       (.I0(p_hi_reg_n_104),
        .O(\mul_b[4]_i_6_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[4]_i_7 
       (.I0(p_hi_reg_n_105),
        .O(\mul_b[4]_i_7_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[8]_i_3 
       (.I0(P[0]),
        .O(\mul_b[8]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[8]_i_4 
       (.I0(p_hi_reg_n_99),
        .O(\mul_b[8]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[8]_i_5 
       (.I0(p_hi_reg_n_100),
        .O(\mul_b[8]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[8]_i_6 
       (.I0(p_hi_reg_n_101),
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
        .P({NLW_p_hi_reg_P_UNCONNECTED[47:33],p_hi_reg_n_73,p_hi_reg_n_74,P,p_hi_reg_n_99,p_hi_reg_n_100,p_hi_reg_n_101,p_hi_reg_n_102,p_hi_reg_n_103,p_hi_reg_n_104,p_hi_reg_n_105}),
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
        .B({1'b0,mul_b[16:0]}),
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
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAAAA8)) 
    sat_i_1
       (.I0(E),
        .I1(sat_i_2_n_0),
        .I2(P[23]),
        .I3(P[16]),
        .I4(P[22]),
        .I5(P[19]),
        .O(SS));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    sat_i_2
       (.I0(p_hi_reg_n_73),
        .I1(P[20]),
        .I2(P[21]),
        .I3(p_hi_reg_n_74),
        .I4(P[17]),
        .I5(P[18]),
        .O(sat_i_2_n_0));
endmodule

module softmax_online_acc
   (D,
    \FSM_onehot_state_reg[3] ,
    v_b_reg_0,
    clk,
    wr_first,
    Q,
    \lo_a_reg[0]_0 ,
    in21,
    \FSM_onehot_state_reg[0] ,
    \FSM_onehot_state_reg[0]_0 ,
    s_axis_tvalid,
    SR,
    \ds_a_reg[4]_0 ,
    \k_a_reg[4]_0 ,
    \k_a_reg[4]_1 ,
    s_axis_tdata);
  output [24:0]D;
  output \FSM_onehot_state_reg[3] ;
  input v_b_reg_0;
  input clk;
  input wr_first;
  input [1:0]Q;
  input [2:0]\lo_a_reg[0]_0 ;
  input [24:0]in21;
  input \FSM_onehot_state_reg[0] ;
  input \FSM_onehot_state_reg[0]_0 ;
  input s_axis_tvalid;
  input [0:0]SR;
  input [4:0]\ds_a_reg[4]_0 ;
  input [0:0]\k_a_reg[4]_0 ;
  input [3:0]\k_a_reg[4]_1 ;
  input [2:0]s_axis_tdata;

  wire [24:0]D;
  wire \FSM_onehot_state_reg[0] ;
  wire \FSM_onehot_state_reg[0]_0 ;
  wire \FSM_onehot_state_reg[3] ;
  wire [1:0]Q;
  wire [0:0]SR;
  wire clk;
  wire clr_a;
  (* MAX_FANOUT = "16" *) (* RTL_MAX_FANOUT = "found" *) wire clr_b;
  wire clr_b_reg0;
  (* MAX_FANOUT = "16" *) (* RTL_MAX_FANOUT = "found" *) wire clr_b_reg_rep_n_0;
  wire clr_b_rep_i_1_n_0;
  wire [4:0]ds_a;
  wire [4:0]\ds_a_reg[4]_0 ;
  wire [4:0]ds_b;
  wire \ds_b[4]_i_1_n_0 ;
  wire \ds_b_reg[0]_rep_n_0 ;
  wire \ds_b_reg[1]_rep_n_0 ;
  wire \ds_b_reg[2]_rep__0_n_0 ;
  wire \ds_b_reg[2]_rep_n_0 ;
  wire \ds_b_reg[3]_rep__0_n_0 ;
  wire \ds_b_reg[3]_rep_n_0 ;
  wire \ds_b_reg[4]_rep__0_n_0 ;
  wire \ds_b_reg[4]_rep_n_0 ;
  wire en0;
  wire [24:0]in21;
  wire [4:0]k_a;
  wire [0:0]\k_a_reg[4]_0 ;
  wire [3:0]\k_a_reg[4]_1 ;
  wire [2:0]lo_a;
  wire [2:0]\lo_a_reg[0]_0 ;
  wire [28:0]s20;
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
  wire \s20[23]_i_5_n_0 ;
  wire \s20[23]_i_6_n_0 ;
  wire \s20[23]_i_7_n_0 ;
  wire \s20[23]_i_8_n_0 ;
  wire \s20[23]_i_9_n_0 ;
  wire \s20[27]_i_10_n_0 ;
  wire \s20[27]_i_11_n_0 ;
  wire \s20[27]_i_6_n_0 ;
  wire \s20[27]_i_7_n_0 ;
  wire \s20[27]_i_8_n_0 ;
  wire \s20[27]_i_9_n_0 ;
  wire \s20[28]_i_2_n_0 ;
  wire \s20[28]_i_3_n_0 ;
  wire \s20[3]_i_10_n_0 ;
  wire \s20[3]_i_11_n_0 ;
  wire \s20[3]_i_12_n_0 ;
  wire \s20[3]_i_13_n_0 ;
  wire \s20[3]_i_14_n_0 ;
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
  wire [2:0]s_axis_tdata;
  wire s_axis_tvalid;
  wire [27:21]s_sh;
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
  wire v_b_reg_0;
  wire wr_first;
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
    \FSM_onehot_state[6]_i_5 
       (.I0(\FSM_onehot_state_reg[0] ),
        .I1(\lo_a_reg[0]_0 [0]),
        .I2(\lo_a_reg[0]_0 [1]),
        .I3(v_a),
        .I4(v_b),
        .I5(\FSM_onehot_state_reg[0]_0 ),
        .O(\FSM_onehot_state_reg[3] ));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \acc[0]_i_1 
       (.I0(s20[4]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\lo_a_reg[0]_0 [1]),
        .I4(in21[0]),
        .O(D[0]));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \acc[10]_i_1 
       (.I0(s20[14]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\lo_a_reg[0]_0 [1]),
        .I4(in21[10]),
        .O(D[10]));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \acc[11]_i_1 
       (.I0(s20[15]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\lo_a_reg[0]_0 [1]),
        .I4(in21[11]),
        .O(D[11]));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \acc[12]_i_1 
       (.I0(s20[16]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\lo_a_reg[0]_0 [1]),
        .I4(in21[12]),
        .O(D[12]));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \acc[13]_i_1 
       (.I0(s20[17]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\lo_a_reg[0]_0 [1]),
        .I4(in21[13]),
        .O(D[13]));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \acc[14]_i_1 
       (.I0(s20[18]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\lo_a_reg[0]_0 [1]),
        .I4(in21[14]),
        .O(D[14]));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \acc[15]_i_1 
       (.I0(s20[19]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\lo_a_reg[0]_0 [1]),
        .I4(in21[15]),
        .O(D[15]));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \acc[16]_i_1 
       (.I0(s20[20]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\lo_a_reg[0]_0 [1]),
        .I4(in21[16]),
        .O(D[16]));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \acc[17]_i_1 
       (.I0(s20[21]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\lo_a_reg[0]_0 [1]),
        .I4(in21[17]),
        .O(D[17]));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \acc[18]_i_1 
       (.I0(s20[22]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\lo_a_reg[0]_0 [1]),
        .I4(in21[18]),
        .O(D[18]));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \acc[19]_i_1 
       (.I0(s20[23]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\lo_a_reg[0]_0 [1]),
        .I4(in21[19]),
        .O(D[19]));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \acc[1]_i_1 
       (.I0(s20[5]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\lo_a_reg[0]_0 [1]),
        .I4(in21[1]),
        .O(D[1]));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \acc[20]_i_1 
       (.I0(s20[24]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\lo_a_reg[0]_0 [1]),
        .I4(in21[20]),
        .O(D[20]));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \acc[21]_i_1 
       (.I0(s20[25]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\lo_a_reg[0]_0 [1]),
        .I4(in21[21]),
        .O(D[21]));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \acc[22]_i_1 
       (.I0(s20[26]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\lo_a_reg[0]_0 [1]),
        .I4(in21[22]),
        .O(D[22]));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \acc[23]_i_1 
       (.I0(s20[27]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\lo_a_reg[0]_0 [1]),
        .I4(in21[23]),
        .O(D[23]));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \acc[24]_i_2 
       (.I0(s20[28]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\lo_a_reg[0]_0 [1]),
        .I4(in21[24]),
        .O(D[24]));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \acc[2]_i_1 
       (.I0(s20[6]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\lo_a_reg[0]_0 [1]),
        .I4(in21[2]),
        .O(D[2]));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \acc[3]_i_1 
       (.I0(s20[7]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\lo_a_reg[0]_0 [1]),
        .I4(in21[3]),
        .O(D[3]));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \acc[4]_i_1 
       (.I0(s20[8]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\lo_a_reg[0]_0 [1]),
        .I4(in21[4]),
        .O(D[4]));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \acc[5]_i_1 
       (.I0(s20[9]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\lo_a_reg[0]_0 [1]),
        .I4(in21[5]),
        .O(D[5]));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \acc[6]_i_1 
       (.I0(s20[10]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\lo_a_reg[0]_0 [1]),
        .I4(in21[6]),
        .O(D[6]));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \acc[7]_i_1 
       (.I0(s20[11]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\lo_a_reg[0]_0 [1]),
        .I4(in21[7]),
        .O(D[7]));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \acc[8]_i_1 
       (.I0(s20[12]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\lo_a_reg[0]_0 [1]),
        .I4(in21[8]),
        .O(D[8]));
  LUT5 #(
    .INIT(32'h80FF8000)) 
    \acc[9]_i_1 
       (.I0(s20[13]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\lo_a_reg[0]_0 [1]),
        .I4(in21[9]),
        .O(D[9]));
  FDRE clr_a_reg
       (.C(clk),
        .CE(en0),
        .D(wr_first),
        .Q(clr_a),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hEAAAEAAAEAAAAAAA)) 
    clr_b_i_1
       (.I0(clr_a),
        .I1(ds_a[3]),
        .I2(ds_a[2]),
        .I3(ds_a[4]),
        .I4(ds_a[0]),
        .I5(ds_a[1]),
        .O(clr_b_reg0));
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "clr_b_reg" *) 
  (* RTL_MAX_FANOUT = "found" *) 
  FDRE clr_b_reg
       (.C(clk),
        .CE(v_a),
        .D(clr_b_reg0),
        .Q(clr_b),
        .R(1'b0));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "clr_b_reg" *) 
  (* RTL_MAX_FANOUT = "found" *) 
  FDRE clr_b_reg_rep
       (.C(clk),
        .CE(v_a),
        .D(clr_b_rep_i_1_n_0),
        .Q(clr_b_reg_rep_n_0),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hEAAAEAAAEAAAAAAA)) 
    clr_b_rep_i_1
       (.I0(clr_a),
        .I1(ds_a[3]),
        .I2(ds_a[2]),
        .I3(ds_a[4]),
        .I4(ds_a[0]),
        .I5(ds_a[1]),
        .O(clr_b_rep_i_1_n_0));
  FDRE \ds_a_reg[0] 
       (.C(clk),
        .CE(en0),
        .D(\ds_a_reg[4]_0 [0]),
        .Q(ds_a[0]),
        .R(SR));
  FDRE \ds_a_reg[1] 
       (.C(clk),
        .CE(en0),
        .D(\ds_a_reg[4]_0 [1]),
        .Q(ds_a[1]),
        .R(SR));
  FDRE \ds_a_reg[2] 
       (.C(clk),
        .CE(en0),
        .D(\ds_a_reg[4]_0 [2]),
        .Q(ds_a[2]),
        .R(SR));
  FDRE \ds_a_reg[3] 
       (.C(clk),
        .CE(en0),
        .D(\ds_a_reg[4]_0 [3]),
        .Q(ds_a[3]),
        .R(SR));
  FDRE \ds_a_reg[4] 
       (.C(clk),
        .CE(en0),
        .D(\ds_a_reg[4]_0 [4]),
        .Q(ds_a[4]),
        .R(SR));
  LUT6 #(
    .INIT(64'h8000800080000000)) 
    \ds_b[4]_i_1 
       (.I0(v_a),
        .I1(ds_a[3]),
        .I2(ds_a[2]),
        .I3(ds_a[4]),
        .I4(ds_a[0]),
        .I5(ds_a[1]),
        .O(\ds_b[4]_i_1_n_0 ));
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b_reg[0]" *) 
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[0] 
       (.C(clk),
        .CE(v_a),
        .D(ds_a[0]),
        .Q(ds_b[0]),
        .R(\ds_b[4]_i_1_n_0 ));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b_reg[0]" *) 
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[0]_rep 
       (.C(clk),
        .CE(v_a),
        .D(ds_a[0]),
        .Q(\ds_b_reg[0]_rep_n_0 ),
        .R(\ds_b[4]_i_1_n_0 ));
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b_reg[1]" *) 
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[1] 
       (.C(clk),
        .CE(v_a),
        .D(ds_a[1]),
        .Q(ds_b[1]),
        .R(\ds_b[4]_i_1_n_0 ));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b_reg[1]" *) 
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[1]_rep 
       (.C(clk),
        .CE(v_a),
        .D(ds_a[1]),
        .Q(\ds_b_reg[1]_rep_n_0 ),
        .R(\ds_b[4]_i_1_n_0 ));
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b_reg[2]" *) 
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[2] 
       (.C(clk),
        .CE(v_a),
        .D(ds_a[2]),
        .Q(ds_b[2]),
        .R(\ds_b[4]_i_1_n_0 ));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b_reg[2]" *) 
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[2]_rep 
       (.C(clk),
        .CE(v_a),
        .D(ds_a[2]),
        .Q(\ds_b_reg[2]_rep_n_0 ),
        .R(\ds_b[4]_i_1_n_0 ));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b_reg[2]" *) 
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[2]_rep__0 
       (.C(clk),
        .CE(v_a),
        .D(ds_a[2]),
        .Q(\ds_b_reg[2]_rep__0_n_0 ),
        .R(\ds_b[4]_i_1_n_0 ));
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b_reg[3]" *) 
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[3] 
       (.C(clk),
        .CE(v_a),
        .D(ds_a[3]),
        .Q(ds_b[3]),
        .R(\ds_b[4]_i_1_n_0 ));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b_reg[3]" *) 
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[3]_rep 
       (.C(clk),
        .CE(v_a),
        .D(ds_a[3]),
        .Q(\ds_b_reg[3]_rep_n_0 ),
        .R(\ds_b[4]_i_1_n_0 ));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b_reg[3]" *) 
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[3]_rep__0 
       (.C(clk),
        .CE(v_a),
        .D(ds_a[3]),
        .Q(\ds_b_reg[3]_rep__0_n_0 ),
        .R(\ds_b[4]_i_1_n_0 ));
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b_reg[4]" *) 
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[4] 
       (.C(clk),
        .CE(v_a),
        .D(ds_a[4]),
        .Q(ds_b[4]),
        .R(\ds_b[4]_i_1_n_0 ));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b_reg[4]" *) 
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[4]_rep 
       (.C(clk),
        .CE(v_a),
        .D(ds_a[4]),
        .Q(\ds_b_reg[4]_rep_n_0 ),
        .R(\ds_b[4]_i_1_n_0 ));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b_reg[4]" *) 
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[4]_rep__0 
       (.C(clk),
        .CE(v_a),
        .D(ds_a[4]),
        .Q(\ds_b_reg[4]_rep__0_n_0 ),
        .R(\ds_b[4]_i_1_n_0 ));
  FDRE \k_a_reg[0] 
       (.C(clk),
        .CE(en0),
        .D(\ds_a_reg[4]_0 [0]),
        .Q(k_a[0]),
        .R(\k_a_reg[4]_0 ));
  FDRE \k_a_reg[1] 
       (.C(clk),
        .CE(en0),
        .D(\k_a_reg[4]_1 [0]),
        .Q(k_a[1]),
        .R(\k_a_reg[4]_0 ));
  FDRE \k_a_reg[2] 
       (.C(clk),
        .CE(en0),
        .D(\k_a_reg[4]_1 [1]),
        .Q(k_a[2]),
        .R(\k_a_reg[4]_0 ));
  FDRE \k_a_reg[3] 
       (.C(clk),
        .CE(en0),
        .D(\k_a_reg[4]_1 [2]),
        .Q(k_a[3]),
        .R(\k_a_reg[4]_0 ));
  FDRE \k_a_reg[4] 
       (.C(clk),
        .CE(en0),
        .D(\k_a_reg[4]_1 [3]),
        .Q(k_a[4]),
        .R(\k_a_reg[4]_0 ));
  FDRE \lo_a_reg[0] 
       (.C(clk),
        .CE(en0),
        .D(s_axis_tdata[0]),
        .Q(lo_a[0]),
        .R(1'b0));
  FDRE \lo_a_reg[1] 
       (.C(clk),
        .CE(en0),
        .D(s_axis_tdata[1]),
        .Q(lo_a[1]),
        .R(1'b0));
  FDRE \lo_a_reg[2] 
       (.C(clk),
        .CE(en0),
        .D(s_axis_tdata[2]),
        .Q(lo_a[2]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h5404FFFF54040000)) 
    \s20[11]_i_10 
       (.I0(\ds_b_reg[4]_rep_n_0 ),
        .I1(s20[15]),
        .I2(\ds_b_reg[3]_rep_n_0 ),
        .I3(s20[23]),
        .I4(\ds_b_reg[2]_rep_n_0 ),
        .I5(\s20[7]_i_10_n_0 ),
        .O(\s20[11]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h5404FFFF54040000)) 
    \s20[11]_i_11 
       (.I0(\ds_b_reg[4]_rep_n_0 ),
        .I1(s20[14]),
        .I2(\ds_b_reg[3]_rep_n_0 ),
        .I3(s20[22]),
        .I4(\ds_b_reg[2]_rep_n_0 ),
        .I5(\s20[7]_i_12_n_0 ),
        .O(\s20[11]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h5404FFFF54040000)) 
    \s20[11]_i_12 
       (.I0(\ds_b_reg[4]_rep_n_0 ),
        .I1(s20[13]),
        .I2(\ds_b_reg[3]_rep_n_0 ),
        .I3(s20[21]),
        .I4(\ds_b_reg[2]_rep__0_n_0 ),
        .I5(\s20[7]_i_14_n_0 ),
        .O(\s20[11]_i_12_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \s20[11]_i_13 
       (.I0(s20[20]),
        .I1(\ds_b_reg[3]_rep_n_0 ),
        .I2(s20[28]),
        .I3(\ds_b_reg[4]_rep_n_0 ),
        .I4(s20[12]),
        .O(\s20[11]_i_13_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \s20[11]_i_14 
       (.I0(s20[16]),
        .I1(\ds_b_reg[3]_rep__0_n_0 ),
        .I2(s20[24]),
        .I3(\ds_b_reg[4]_rep__0_n_0 ),
        .I4(s20[8]),
        .O(\s20[11]_i_14_n_0 ));
  LUT5 #(
    .INIT(32'hDCDF2320)) 
    \s20[11]_i_2 
       (.I0(\s20[15]_i_9_n_0 ),
        .I1(clr_b),
        .I2(ds_b[0]),
        .I3(\s20[11]_i_6_n_0 ),
        .I4(t_b[11]),
        .O(\s20[11]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hDCDF2320)) 
    \s20[11]_i_3 
       (.I0(\s20[11]_i_6_n_0 ),
        .I1(clr_b),
        .I2(ds_b[0]),
        .I3(\s20[11]_i_7_n_0 ),
        .I4(t_b[10]),
        .O(\s20[11]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hDCDF2320)) 
    \s20[11]_i_4 
       (.I0(\s20[11]_i_7_n_0 ),
        .I1(clr_b),
        .I2(ds_b[0]),
        .I3(\s20[11]_i_8_n_0 ),
        .I4(t_b[9]),
        .O(\s20[11]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hDCDF2320)) 
    \s20[11]_i_5 
       (.I0(\s20[11]_i_8_n_0 ),
        .I1(clr_b),
        .I2(ds_b[0]),
        .I3(\s20[11]_i_9_n_0 ),
        .I4(t_b[8]),
        .O(\s20[11]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'h74)) 
    \s20[11]_i_6 
       (.I0(\s20[15]_i_12_n_0 ),
        .I1(\ds_b_reg[1]_rep_n_0 ),
        .I2(\s20[11]_i_10_n_0 ),
        .O(\s20[11]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \s20[11]_i_7 
       (.I0(\s20[15]_i_13_n_0 ),
        .I1(\ds_b_reg[1]_rep_n_0 ),
        .I2(\s20[11]_i_11_n_0 ),
        .O(\s20[11]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \s20[11]_i_8 
       (.I0(\s20[11]_i_10_n_0 ),
        .I1(\ds_b_reg[1]_rep_n_0 ),
        .I2(\s20[11]_i_12_n_0 ),
        .O(\s20[11]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hFF00B8B8)) 
    \s20[11]_i_9 
       (.I0(\s20[11]_i_13_n_0 ),
        .I1(\ds_b_reg[2]_rep__0_n_0 ),
        .I2(\s20[11]_i_14_n_0 ),
        .I3(\s20[11]_i_11_n_0 ),
        .I4(\ds_b_reg[1]_rep_n_0 ),
        .O(\s20[11]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hABFBFFFFABFB0000)) 
    \s20[15]_i_10 
       (.I0(\ds_b_reg[4]_rep_n_0 ),
        .I1(s20[19]),
        .I2(\ds_b_reg[3]_rep_n_0 ),
        .I3(s20[27]),
        .I4(\ds_b_reg[2]_rep_n_0 ),
        .I5(\s20[15]_i_14_n_0 ),
        .O(\s20[15]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hABFBFFFFABFB0000)) 
    \s20[15]_i_11 
       (.I0(\ds_b_reg[4]_rep_n_0 ),
        .I1(s20[18]),
        .I2(\ds_b_reg[3]_rep_n_0 ),
        .I3(s20[26]),
        .I4(\ds_b_reg[2]_rep_n_0 ),
        .I5(\s20[15]_i_15_n_0 ),
        .O(\s20[15]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hABFBFFFFABFB0000)) 
    \s20[15]_i_12 
       (.I0(\ds_b_reg[4]_rep_n_0 ),
        .I1(s20[17]),
        .I2(\ds_b_reg[3]_rep_n_0 ),
        .I3(s20[25]),
        .I4(\ds_b_reg[2]_rep_n_0 ),
        .I5(\s20[15]_i_16_n_0 ),
        .O(\s20[15]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h5404FFFF54040000)) 
    \s20[15]_i_13 
       (.I0(\ds_b_reg[4]_rep_n_0 ),
        .I1(s20[16]),
        .I2(\ds_b_reg[3]_rep_n_0 ),
        .I3(s20[24]),
        .I4(\ds_b_reg[2]_rep_n_0 ),
        .I5(\s20[11]_i_13_n_0 ),
        .O(\s20[15]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'hABFB)) 
    \s20[15]_i_14 
       (.I0(\ds_b_reg[4]_rep_n_0 ),
        .I1(s20[15]),
        .I2(\ds_b_reg[3]_rep_n_0 ),
        .I3(s20[23]),
        .O(\s20[15]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'hABFB)) 
    \s20[15]_i_15 
       (.I0(\ds_b_reg[4]_rep_n_0 ),
        .I1(s20[14]),
        .I2(\ds_b_reg[3]_rep_n_0 ),
        .I3(s20[22]),
        .O(\s20[15]_i_15_n_0 ));
  LUT4 #(
    .INIT(16'hABFB)) 
    \s20[15]_i_16 
       (.I0(\ds_b_reg[4]_rep_n_0 ),
        .I1(s20[13]),
        .I2(\ds_b_reg[3]_rep_n_0 ),
        .I3(s20[21]),
        .O(\s20[15]_i_16_n_0 ));
  LUT5 #(
    .INIT(32'hFBEA0415)) 
    \s20[15]_i_2 
       (.I0(clr_b_reg_rep_n_0),
        .I1(\ds_b_reg[0]_rep_n_0 ),
        .I2(\s20[19]_i_9_n_0 ),
        .I3(\s20[15]_i_6_n_0 ),
        .I4(t_b[15]),
        .O(\s20[15]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFBEA0415)) 
    \s20[15]_i_3 
       (.I0(clr_b),
        .I1(ds_b[0]),
        .I2(\s20[15]_i_6_n_0 ),
        .I3(\s20[15]_i_7_n_0 ),
        .I4(t_b[14]),
        .O(\s20[15]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFBEA0415)) 
    \s20[15]_i_4 
       (.I0(clr_b),
        .I1(ds_b[0]),
        .I2(\s20[15]_i_7_n_0 ),
        .I3(\s20[15]_i_8_n_0 ),
        .I4(t_b[13]),
        .O(\s20[15]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hEAFB1504)) 
    \s20[15]_i_5 
       (.I0(clr_b),
        .I1(ds_b[0]),
        .I2(\s20[15]_i_8_n_0 ),
        .I3(\s20[15]_i_9_n_0 ),
        .I4(t_b[12]),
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
        .I1(\ds_b_reg[1]_rep_n_0 ),
        .I2(\s20[15]_i_11_n_0 ),
        .O(\s20[15]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \s20[15]_i_8 
       (.I0(\s20[15]_i_10_n_0 ),
        .I1(\ds_b_reg[1]_rep_n_0 ),
        .I2(\s20[15]_i_12_n_0 ),
        .O(\s20[15]_i_8_n_0 ));
  LUT3 #(
    .INIT(8'h74)) 
    \s20[15]_i_9 
       (.I0(\s20[15]_i_11_n_0 ),
        .I1(\ds_b_reg[1]_rep_n_0 ),
        .I2(\s20[15]_i_13_n_0 ),
        .O(\s20[15]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hFCFCF4F7FFFFF4F7)) 
    \s20[19]_i_10 
       (.I0(s20[23]),
        .I1(\ds_b_reg[2]_rep_n_0 ),
        .I2(ds_b[4]),
        .I3(s20[19]),
        .I4(ds_b[3]),
        .I5(s20[27]),
        .O(\s20[19]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hFCFCF4F7FFFFF4F7)) 
    \s20[19]_i_11 
       (.I0(s20[22]),
        .I1(ds_b[2]),
        .I2(ds_b[4]),
        .I3(s20[18]),
        .I4(ds_b[3]),
        .I5(s20[26]),
        .O(\s20[19]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hFCFCF4F7FFFFF4F7)) 
    \s20[19]_i_12 
       (.I0(s20[21]),
        .I1(ds_b[2]),
        .I2(ds_b[4]),
        .I3(s20[17]),
        .I4(ds_b[3]),
        .I5(s20[25]),
        .O(\s20[19]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hABFBFFFFABFB0000)) 
    \s20[19]_i_13 
       (.I0(ds_b[4]),
        .I1(s20[20]),
        .I2(ds_b[3]),
        .I3(s20[28]),
        .I4(\ds_b_reg[2]_rep_n_0 ),
        .I5(\s20[19]_i_14_n_0 ),
        .O(\s20[19]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'hABFB)) 
    \s20[19]_i_14 
       (.I0(\ds_b_reg[4]_rep_n_0 ),
        .I1(s20[16]),
        .I2(\ds_b_reg[3]_rep_n_0 ),
        .I3(s20[24]),
        .O(\s20[19]_i_14_n_0 ));
  LUT5 #(
    .INIT(32'hFBEA0415)) 
    \s20[19]_i_2 
       (.I0(clr_b_reg_rep_n_0),
        .I1(\ds_b_reg[0]_rep_n_0 ),
        .I2(\s20[23]_i_9_n_0 ),
        .I3(\s20[19]_i_6_n_0 ),
        .I4(t_b[19]),
        .O(\s20[19]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFBEA0415)) 
    \s20[19]_i_3 
       (.I0(clr_b_reg_rep_n_0),
        .I1(\ds_b_reg[0]_rep_n_0 ),
        .I2(\s20[19]_i_6_n_0 ),
        .I3(\s20[19]_i_7_n_0 ),
        .I4(t_b[18]),
        .O(\s20[19]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFBEA0415)) 
    \s20[19]_i_4 
       (.I0(clr_b_reg_rep_n_0),
        .I1(\ds_b_reg[0]_rep_n_0 ),
        .I2(\s20[19]_i_7_n_0 ),
        .I3(\s20[19]_i_8_n_0 ),
        .I4(t_b[17]),
        .O(\s20[19]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFBEA0415)) 
    \s20[19]_i_5 
       (.I0(clr_b_reg_rep_n_0),
        .I1(\ds_b_reg[0]_rep_n_0 ),
        .I2(\s20[19]_i_8_n_0 ),
        .I3(\s20[19]_i_9_n_0 ),
        .I4(t_b[16]),
        .O(\s20[19]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hF4F7FFFFF4F70000)) 
    \s20[19]_i_6 
       (.I0(s20[25]),
        .I1(ds_b[2]),
        .I2(\s20[27]_i_6_n_0 ),
        .I3(s20[21]),
        .I4(ds_b[1]),
        .I5(\s20[19]_i_10_n_0 ),
        .O(\s20[19]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \s20[19]_i_7 
       (.I0(\s20[23]_i_12_n_0 ),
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
    .INIT(32'hFFF4FFF7)) 
    \s20[23]_i_10 
       (.I0(s20[26]),
        .I1(\ds_b_reg[2]_rep_n_0 ),
        .I2(ds_b[3]),
        .I3(ds_b[4]),
        .I4(s20[22]),
        .O(\s20[23]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'hFFF4FFF7)) 
    \s20[23]_i_11 
       (.I0(s20[25]),
        .I1(ds_b[2]),
        .I2(ds_b[3]),
        .I3(ds_b[4]),
        .I4(s20[21]),
        .O(\s20[23]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hFCFCF4F7FFFFF4F7)) 
    \s20[23]_i_12 
       (.I0(s20[24]),
        .I1(\ds_b_reg[2]_rep_n_0 ),
        .I2(ds_b[4]),
        .I3(s20[20]),
        .I4(ds_b[3]),
        .I5(s20[28]),
        .O(\s20[23]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'h0035)) 
    \s20[23]_i_2 
       (.I0(\s20[23]_i_6_n_0 ),
        .I1(\s20[27]_i_11_n_0 ),
        .I2(\ds_b_reg[0]_rep_n_0 ),
        .I3(clr_b_reg_rep_n_0),
        .O(s_sh[23]));
  LUT4 #(
    .INIT(16'h0035)) 
    \s20[23]_i_3 
       (.I0(\s20[23]_i_7_n_0 ),
        .I1(\s20[23]_i_6_n_0 ),
        .I2(\ds_b_reg[0]_rep_n_0 ),
        .I3(clr_b_reg_rep_n_0),
        .O(s_sh[22]));
  LUT4 #(
    .INIT(16'h0035)) 
    \s20[23]_i_4 
       (.I0(\s20[23]_i_8_n_0 ),
        .I1(\s20[23]_i_7_n_0 ),
        .I2(\ds_b_reg[0]_rep_n_0 ),
        .I3(clr_b_reg_rep_n_0),
        .O(s_sh[21]));
  LUT5 #(
    .INIT(32'hFBEA0415)) 
    \s20[23]_i_5 
       (.I0(clr_b_reg_rep_n_0),
        .I1(\ds_b_reg[0]_rep_n_0 ),
        .I2(\s20[23]_i_8_n_0 ),
        .I3(\s20[23]_i_9_n_0 ),
        .I4(t_b[20]),
        .O(\s20[23]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFFCFFFCFFF44FF77)) 
    \s20[23]_i_6 
       (.I0(s20[25]),
        .I1(ds_b[1]),
        .I2(s20[27]),
        .I3(\s20[27]_i_6_n_0 ),
        .I4(s20[23]),
        .I5(\ds_b_reg[2]_rep_n_0 ),
        .O(\s20[23]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hDDCFFFFFDDCF0000)) 
    \s20[23]_i_7 
       (.I0(s20[28]),
        .I1(\s20[27]_i_6_n_0 ),
        .I2(s20[24]),
        .I3(ds_b[2]),
        .I4(ds_b[1]),
        .I5(\s20[23]_i_10_n_0 ),
        .O(\s20[23]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hDDCFFFFFDDCF0000)) 
    \s20[23]_i_8 
       (.I0(s20[27]),
        .I1(\s20[27]_i_6_n_0 ),
        .I2(s20[23]),
        .I3(ds_b[2]),
        .I4(ds_b[1]),
        .I5(\s20[23]_i_11_n_0 ),
        .O(\s20[23]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hF4F7FFFFF4F70000)) 
    \s20[23]_i_9 
       (.I0(s20[26]),
        .I1(ds_b[2]),
        .I2(\s20[27]_i_6_n_0 ),
        .I3(s20[22]),
        .I4(ds_b[1]),
        .I5(\s20[23]_i_12_n_0 ),
        .O(\s20[23]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFCDFD)) 
    \s20[27]_i_10 
       (.I0(s20[25]),
        .I1(ds_b[2]),
        .I2(ds_b[1]),
        .I3(s20[27]),
        .I4(ds_b[3]),
        .I5(ds_b[4]),
        .O(\s20[27]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hFFCFFFCFFF44FF77)) 
    \s20[27]_i_11 
       (.I0(s20[26]),
        .I1(ds_b[1]),
        .I2(s20[28]),
        .I3(\s20[27]_i_6_n_0 ),
        .I4(s20[24]),
        .I5(\ds_b_reg[2]_rep_n_0 ),
        .O(\s20[27]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h000E000200000000)) 
    \s20[27]_i_2 
       (.I0(s20[27]),
        .I1(\ds_b_reg[0]_rep_n_0 ),
        .I2(clr_b_reg_rep_n_0),
        .I3(\s20[27]_i_6_n_0 ),
        .I4(s20[28]),
        .I5(\s20[27]_i_7_n_0 ),
        .O(s_sh[27]));
  LUT6 #(
    .INIT(64'h00000000020200FF)) 
    \s20[27]_i_3 
       (.I0(\s20[27]_i_8_n_0 ),
        .I1(ds_b[1]),
        .I2(ds_b[2]),
        .I3(\s20[27]_i_9_n_0 ),
        .I4(\ds_b_reg[0]_rep_n_0 ),
        .I5(clr_b_reg_rep_n_0),
        .O(s_sh[26]));
  LUT4 #(
    .INIT(16'h0035)) 
    \s20[27]_i_4 
       (.I0(\s20[27]_i_10_n_0 ),
        .I1(\s20[27]_i_9_n_0 ),
        .I2(\ds_b_reg[0]_rep_n_0 ),
        .I3(clr_b_reg_rep_n_0),
        .O(s_sh[25]));
  LUT4 #(
    .INIT(16'h0035)) 
    \s20[27]_i_5 
       (.I0(\s20[27]_i_11_n_0 ),
        .I1(\s20[27]_i_10_n_0 ),
        .I2(\ds_b_reg[0]_rep_n_0 ),
        .I3(clr_b_reg_rep_n_0),
        .O(s_sh[24]));
  LUT2 #(
    .INIT(4'hE)) 
    \s20[27]_i_6 
       (.I0(ds_b[4]),
        .I1(ds_b[3]),
        .O(\s20[27]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \s20[27]_i_7 
       (.I0(ds_b[2]),
        .I1(ds_b[1]),
        .O(\s20[27]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'h02)) 
    \s20[27]_i_8 
       (.I0(s20[27]),
        .I1(ds_b[3]),
        .I2(ds_b[4]),
        .O(\s20[27]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFCDFD)) 
    \s20[27]_i_9 
       (.I0(s20[26]),
        .I1(ds_b[2]),
        .I2(ds_b[1]),
        .I3(s20[28]),
        .I4(ds_b[3]),
        .I5(ds_b[4]),
        .O(\s20[27]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h0000001000000000)) 
    \s20[28]_i_2 
       (.I0(ds_b[2]),
        .I1(ds_b[1]),
        .I2(s20[28]),
        .I3(ds_b[3]),
        .I4(ds_b[4]),
        .I5(\s20[28]_i_3_n_0 ),
        .O(\s20[28]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \s20[28]_i_3 
       (.I0(\ds_b_reg[0]_rep_n_0 ),
        .I1(clr_b_reg_rep_n_0),
        .O(\s20[28]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s20[3]_i_10 
       (.I0(s20[27]),
        .I1(s20[11]),
        .I2(\ds_b_reg[3]_rep__0_n_0 ),
        .I3(s20[19]),
        .I4(\ds_b_reg[4]_rep__0_n_0 ),
        .I5(s20[3]),
        .O(\s20[3]_i_10_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \s20[3]_i_11 
       (.I0(\s20[7]_i_13_n_0 ),
        .I1(\ds_b_reg[2]_rep__0_n_0 ),
        .I2(\s20[3]_i_14_n_0 ),
        .O(\s20[3]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s20[3]_i_12 
       (.I0(s20[25]),
        .I1(s20[9]),
        .I2(\ds_b_reg[3]_rep__0_n_0 ),
        .I3(s20[17]),
        .I4(\ds_b_reg[4]_rep__0_n_0 ),
        .I5(s20[1]),
        .O(\s20[3]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s20[3]_i_13 
       (.I0(s20[24]),
        .I1(s20[8]),
        .I2(\ds_b_reg[3]_rep__0_n_0 ),
        .I3(s20[16]),
        .I4(\ds_b_reg[4]_rep__0_n_0 ),
        .I5(s20[0]),
        .O(\s20[3]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s20[3]_i_14 
       (.I0(s20[26]),
        .I1(s20[10]),
        .I2(\ds_b_reg[3]_rep__0_n_0 ),
        .I3(s20[18]),
        .I4(\ds_b_reg[4]_rep__0_n_0 ),
        .I5(s20[2]),
        .O(\s20[3]_i_14_n_0 ));
  LUT5 #(
    .INIT(32'hDCDF2320)) 
    \s20[3]_i_2 
       (.I0(\s20[7]_i_9_n_0 ),
        .I1(clr_b),
        .I2(ds_b[0]),
        .I3(\s20[3]_i_6_n_0 ),
        .I4(t_b[3]),
        .O(\s20[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hDCDF2320)) 
    \s20[3]_i_3 
       (.I0(\s20[3]_i_6_n_0 ),
        .I1(clr_b),
        .I2(ds_b[0]),
        .I3(\s20[3]_i_7_n_0 ),
        .I4(t_b[2]),
        .O(\s20[3]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hDFDC2023)) 
    \s20[3]_i_4 
       (.I0(\s20[3]_i_7_n_0 ),
        .I1(clr_b),
        .I2(ds_b[0]),
        .I3(\s20[3]_i_8_n_0 ),
        .I4(t_b[1]),
        .O(\s20[3]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFEEE0111)) 
    \s20[3]_i_5 
       (.I0(clr_b),
        .I1(\s20[3]_i_9_n_0 ),
        .I2(ds_b[0]),
        .I3(\s20[3]_i_8_n_0 ),
        .I4(t_b[0]),
        .O(\s20[3]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hB8B8B8B8FF33CC00)) 
    \s20[3]_i_6 
       (.I0(\s20[7]_i_14_n_0 ),
        .I1(\ds_b_reg[2]_rep__0_n_0 ),
        .I2(\s20[7]_i_15_n_0 ),
        .I3(\s20[7]_i_11_n_0 ),
        .I4(\s20[3]_i_10_n_0 ),
        .I5(\ds_b_reg[1]_rep_n_0 ),
        .O(\s20[3]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \s20[3]_i_7 
       (.I0(\s20[11]_i_14_n_0 ),
        .I1(\ds_b_reg[2]_rep__0_n_0 ),
        .I2(\s20[7]_i_16_n_0 ),
        .I3(\ds_b_reg[1]_rep_n_0 ),
        .I4(\s20[3]_i_11_n_0 ),
        .O(\s20[3]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h470047CC473347FF)) 
    \s20[3]_i_8 
       (.I0(\s20[7]_i_11_n_0 ),
        .I1(\ds_b_reg[2]_rep__0_n_0 ),
        .I2(\s20[3]_i_10_n_0 ),
        .I3(\ds_b_reg[1]_rep_n_0 ),
        .I4(\s20[7]_i_15_n_0 ),
        .I5(\s20[3]_i_12_n_0 ),
        .O(\s20[3]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h0000015155550151)) 
    \s20[3]_i_9 
       (.I0(\ds_b_reg[0]_rep_n_0 ),
        .I1(\s20[3]_i_13_n_0 ),
        .I2(\ds_b_reg[2]_rep__0_n_0 ),
        .I3(\s20[7]_i_16_n_0 ),
        .I4(\ds_b_reg[1]_rep_n_0 ),
        .I5(\s20[3]_i_11_n_0 ),
        .O(\s20[3]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \s20[7]_i_10 
       (.I0(s20[19]),
        .I1(\ds_b_reg[3]_rep__0_n_0 ),
        .I2(s20[27]),
        .I3(\ds_b_reg[4]_rep__0_n_0 ),
        .I4(s20[11]),
        .O(\s20[7]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \s20[7]_i_11 
       (.I0(s20[15]),
        .I1(\ds_b_reg[3]_rep__0_n_0 ),
        .I2(s20[23]),
        .I3(\ds_b_reg[4]_rep__0_n_0 ),
        .I4(s20[7]),
        .O(\s20[7]_i_11_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \s20[7]_i_12 
       (.I0(s20[18]),
        .I1(\ds_b_reg[3]_rep__0_n_0 ),
        .I2(s20[26]),
        .I3(\ds_b_reg[4]_rep__0_n_0 ),
        .I4(s20[10]),
        .O(\s20[7]_i_12_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \s20[7]_i_13 
       (.I0(s20[14]),
        .I1(\ds_b_reg[3]_rep__0_n_0 ),
        .I2(s20[22]),
        .I3(\ds_b_reg[4]_rep__0_n_0 ),
        .I4(s20[6]),
        .O(\s20[7]_i_13_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \s20[7]_i_14 
       (.I0(s20[17]),
        .I1(\ds_b_reg[3]_rep__0_n_0 ),
        .I2(s20[25]),
        .I3(\ds_b_reg[4]_rep__0_n_0 ),
        .I4(s20[9]),
        .O(\s20[7]_i_14_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \s20[7]_i_15 
       (.I0(s20[13]),
        .I1(\ds_b_reg[3]_rep__0_n_0 ),
        .I2(s20[21]),
        .I3(\ds_b_reg[4]_rep__0_n_0 ),
        .I4(s20[5]),
        .O(\s20[7]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s20[7]_i_16 
       (.I0(s20[28]),
        .I1(s20[12]),
        .I2(\ds_b_reg[3]_rep__0_n_0 ),
        .I3(s20[20]),
        .I4(\ds_b_reg[4]_rep__0_n_0 ),
        .I5(s20[4]),
        .O(\s20[7]_i_16_n_0 ));
  LUT5 #(
    .INIT(32'hDCDF2320)) 
    \s20[7]_i_2 
       (.I0(\s20[11]_i_9_n_0 ),
        .I1(clr_b),
        .I2(ds_b[0]),
        .I3(\s20[7]_i_6_n_0 ),
        .I4(t_b[7]),
        .O(\s20[7]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hDCDF2320)) 
    \s20[7]_i_3 
       (.I0(\s20[7]_i_6_n_0 ),
        .I1(clr_b),
        .I2(ds_b[0]),
        .I3(\s20[7]_i_7_n_0 ),
        .I4(t_b[6]),
        .O(\s20[7]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hDCDF2320)) 
    \s20[7]_i_4 
       (.I0(\s20[7]_i_7_n_0 ),
        .I1(clr_b),
        .I2(ds_b[0]),
        .I3(\s20[7]_i_8_n_0 ),
        .I4(t_b[5]),
        .O(\s20[7]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hDCDF2320)) 
    \s20[7]_i_5 
       (.I0(\s20[7]_i_8_n_0 ),
        .I1(clr_b),
        .I2(ds_b[0]),
        .I3(\s20[7]_i_9_n_0 ),
        .I4(t_b[4]),
        .O(\s20[7]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hFF00B8B8)) 
    \s20[7]_i_6 
       (.I0(\s20[7]_i_10_n_0 ),
        .I1(\ds_b_reg[2]_rep__0_n_0 ),
        .I2(\s20[7]_i_11_n_0 ),
        .I3(\s20[11]_i_12_n_0 ),
        .I4(\ds_b_reg[1]_rep_n_0 ),
        .O(\s20[7]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s20[7]_i_7 
       (.I0(\s20[11]_i_13_n_0 ),
        .I1(\s20[11]_i_14_n_0 ),
        .I2(\ds_b_reg[1]_rep_n_0 ),
        .I3(\s20[7]_i_12_n_0 ),
        .I4(\ds_b_reg[2]_rep__0_n_0 ),
        .I5(\s20[7]_i_13_n_0 ),
        .O(\s20[7]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s20[7]_i_8 
       (.I0(\s20[7]_i_10_n_0 ),
        .I1(\s20[7]_i_11_n_0 ),
        .I2(\ds_b_reg[1]_rep_n_0 ),
        .I3(\s20[7]_i_14_n_0 ),
        .I4(\ds_b_reg[2]_rep__0_n_0 ),
        .I5(\s20[7]_i_15_n_0 ),
        .O(\s20[7]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s20[7]_i_9 
       (.I0(\s20[7]_i_12_n_0 ),
        .I1(\s20[7]_i_13_n_0 ),
        .I2(\ds_b_reg[1]_rep_n_0 ),
        .I3(\s20[11]_i_14_n_0 ),
        .I4(\ds_b_reg[2]_rep__0_n_0 ),
        .I5(\s20[7]_i_16_n_0 ),
        .O(\s20[7]_i_9_n_0 ));
  FDRE \s20_reg[0] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[3]_i_1_n_7 ),
        .Q(s20[0]),
        .R(1'b0));
  FDRE \s20_reg[10] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[11]_i_1_n_5 ),
        .Q(s20[10]),
        .R(1'b0));
  FDRE \s20_reg[11] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[11]_i_1_n_4 ),
        .Q(s20[11]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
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
        .Q(s20[12]),
        .R(1'b0));
  FDRE \s20_reg[13] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[15]_i_1_n_6 ),
        .Q(s20[13]),
        .R(1'b0));
  FDRE \s20_reg[14] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[15]_i_1_n_5 ),
        .Q(s20[14]),
        .R(1'b0));
  FDRE \s20_reg[15] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[15]_i_1_n_4 ),
        .Q(s20[15]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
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
        .Q(s20[16]),
        .R(1'b0));
  FDRE \s20_reg[17] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[19]_i_1_n_6 ),
        .Q(s20[17]),
        .R(1'b0));
  FDRE \s20_reg[18] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[19]_i_1_n_5 ),
        .Q(s20[18]),
        .R(1'b0));
  FDRE \s20_reg[19] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[19]_i_1_n_4 ),
        .Q(s20[19]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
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
        .Q(s20[1]),
        .R(1'b0));
  FDRE \s20_reg[20] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[23]_i_1_n_7 ),
        .Q(s20[20]),
        .R(1'b0));
  FDRE \s20_reg[21] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[23]_i_1_n_6 ),
        .Q(s20[21]),
        .R(1'b0));
  FDRE \s20_reg[22] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[23]_i_1_n_5 ),
        .Q(s20[22]),
        .R(1'b0));
  FDRE \s20_reg[23] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[23]_i_1_n_4 ),
        .Q(s20[23]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \s20_reg[23]_i_1 
       (.CI(\s20_reg[19]_i_1_n_0 ),
        .CO({\s20_reg[23]_i_1_n_0 ,\NLW_s20_reg[23]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,t_b[20]}),
        .O({\s20_reg[23]_i_1_n_4 ,\s20_reg[23]_i_1_n_5 ,\s20_reg[23]_i_1_n_6 ,\s20_reg[23]_i_1_n_7 }),
        .S({s_sh[23:21],\s20[23]_i_5_n_0 }));
  FDRE \s20_reg[24] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[27]_i_1_n_7 ),
        .Q(s20[24]),
        .R(1'b0));
  FDRE \s20_reg[25] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[27]_i_1_n_6 ),
        .Q(s20[25]),
        .R(1'b0));
  FDRE \s20_reg[26] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[27]_i_1_n_5 ),
        .Q(s20[26]),
        .R(1'b0));
  FDRE \s20_reg[27] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[27]_i_1_n_4 ),
        .Q(s20[27]),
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
        .CE(v_b),
        .D(\s20_reg[28]_i_1_n_7 ),
        .Q(s20[28]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \s20_reg[28]_i_1 
       (.CI(\s20_reg[27]_i_1_n_0 ),
        .CO(\NLW_s20_reg[28]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_s20_reg[28]_i_1_O_UNCONNECTED [3:1],\s20_reg[28]_i_1_n_7 }),
        .S({1'b0,1'b0,1'b0,\s20[28]_i_2_n_0 }));
  FDRE \s20_reg[2] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[3]_i_1_n_5 ),
        .Q(s20[2]),
        .R(1'b0));
  FDRE \s20_reg[3] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[3]_i_1_n_4 ),
        .Q(s20[3]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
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
        .Q(s20[4]),
        .R(1'b0));
  FDRE \s20_reg[5] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[7]_i_1_n_6 ),
        .Q(s20[5]),
        .R(1'b0));
  FDRE \s20_reg[6] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[7]_i_1_n_5 ),
        .Q(s20[6]),
        .R(1'b0));
  FDRE \s20_reg[7] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[7]_i_1_n_4 ),
        .Q(s20[7]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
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
        .Q(s20[8]),
        .R(1'b0));
  FDRE \s20_reg[9] 
       (.C(clk),
        .CE(v_b),
        .D(\s20_reg[11]_i_1_n_6 ),
        .Q(s20[9]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hB8FFB833B8CCB800)) 
    \t_b[0]_i_1 
       (.I0(\t_b[3]_i_2_n_0 ),
        .I1(k_a[1]),
        .I2(\t_b[1]_i_2_n_0 ),
        .I3(k_a[0]),
        .I4(\t_b[2]_i_2_n_0 ),
        .I5(\t_b[0]_i_2_n_0 ),
        .O(\t_b[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h3B202F3221223A20)) 
    \t_b[0]_i_2 
       (.I0(k_a[2]),
        .I1(k_a[3]),
        .I2(k_a[4]),
        .I3(lo_a[0]),
        .I4(lo_a[2]),
        .I5(lo_a[1]),
        .O(\t_b[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[10]_i_1 
       (.I0(\t_b[13]_i_2_n_0 ),
        .I1(\t_b[11]_i_2_n_0 ),
        .I2(k_a[0]),
        .I3(\t_b[12]_i_2_n_0 ),
        .I4(k_a[1]),
        .I5(\t_b[10]_i_2_n_0 ),
        .O(\t_b[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000065211240)) 
    \t_b[10]_i_2 
       (.I0(k_a[2]),
        .I1(k_a[3]),
        .I2(lo_a[2]),
        .I3(lo_a[0]),
        .I4(lo_a[1]),
        .I5(k_a[4]),
        .O(\t_b[10]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[11]_i_1 
       (.I0(\t_b[14]_i_2_n_0 ),
        .I1(\t_b[12]_i_2_n_0 ),
        .I2(k_a[0]),
        .I3(\t_b[13]_i_2_n_0 ),
        .I4(k_a[1]),
        .I5(\t_b[11]_i_2_n_0 ),
        .O(\t_b[11]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000057307200)) 
    \t_b[11]_i_2 
       (.I0(k_a[2]),
        .I1(k_a[3]),
        .I2(lo_a[1]),
        .I3(lo_a[2]),
        .I4(lo_a[0]),
        .I5(k_a[4]),
        .O(\t_b[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[12]_i_1 
       (.I0(\t_b[15]_i_2_n_0 ),
        .I1(\t_b[13]_i_2_n_0 ),
        .I2(k_a[0]),
        .I3(\t_b[14]_i_2_n_0 ),
        .I4(k_a[1]),
        .I5(\t_b[12]_i_2_n_0 ),
        .O(\t_b[12]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000075474644)) 
    \t_b[12]_i_2 
       (.I0(k_a[2]),
        .I1(k_a[3]),
        .I2(lo_a[2]),
        .I3(lo_a[1]),
        .I4(lo_a[0]),
        .I5(k_a[4]),
        .O(\t_b[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[13]_i_1 
       (.I0(\t_b[16]_i_3_n_0 ),
        .I1(\t_b[14]_i_2_n_0 ),
        .I2(k_a[0]),
        .I3(\t_b[15]_i_2_n_0 ),
        .I4(k_a[1]),
        .I5(\t_b[13]_i_2_n_0 ),
        .O(\t_b[13]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000001331120)) 
    \t_b[13]_i_2 
       (.I0(k_a[2]),
        .I1(k_a[4]),
        .I2(lo_a[1]),
        .I3(lo_a[0]),
        .I4(lo_a[2]),
        .I5(k_a[3]),
        .O(\t_b[13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[14]_i_1 
       (.I0(\t_b[17]_i_2_n_0 ),
        .I1(\t_b[15]_i_2_n_0 ),
        .I2(k_a[0]),
        .I3(\t_b[16]_i_3_n_0 ),
        .I4(k_a[1]),
        .I5(\t_b[14]_i_2_n_0 ),
        .O(\t_b[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000030122100)) 
    \t_b[14]_i_2 
       (.I0(k_a[2]),
        .I1(k_a[4]),
        .I2(lo_a[1]),
        .I3(lo_a[0]),
        .I4(lo_a[2]),
        .I5(k_a[3]),
        .O(\t_b[14]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[15]_i_1 
       (.I0(\t_b[16]_i_2_n_0 ),
        .I1(\t_b[16]_i_3_n_0 ),
        .I2(k_a[0]),
        .I3(\t_b[17]_i_2_n_0 ),
        .I4(k_a[1]),
        .I5(\t_b[15]_i_2_n_0 ),
        .O(\t_b[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000023311000)) 
    \t_b[15]_i_2 
       (.I0(k_a[2]),
        .I1(k_a[4]),
        .I2(lo_a[1]),
        .I3(lo_a[0]),
        .I4(lo_a[2]),
        .I5(k_a[3]),
        .O(\t_b[15]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[16]_i_1 
       (.I0(\t_b[19]_i_2_n_0 ),
        .I1(\t_b[17]_i_2_n_0 ),
        .I2(k_a[0]),
        .I3(\t_b[16]_i_2_n_0 ),
        .I4(k_a[1]),
        .I5(\t_b[16]_i_3_n_0 ),
        .O(\t_b[16]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000004410)) 
    \t_b[16]_i_2 
       (.I0(k_a[3]),
        .I1(lo_a[1]),
        .I2(lo_a[2]),
        .I3(lo_a[0]),
        .I4(k_a[4]),
        .I5(k_a[2]),
        .O(\t_b[16]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000032222332)) 
    \t_b[16]_i_3 
       (.I0(k_a[2]),
        .I1(k_a[4]),
        .I2(lo_a[0]),
        .I3(lo_a[1]),
        .I4(lo_a[2]),
        .I5(k_a[3]),
        .O(\t_b[16]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT5 #(
    .INIT(32'hFF00B8B8)) 
    \t_b[17]_i_1 
       (.I0(\t_b[19]_i_2_n_0 ),
        .I1(k_a[1]),
        .I2(\t_b[17]_i_2_n_0 ),
        .I3(\t_b[18]_i_2_n_0 ),
        .I4(k_a[0]),
        .O(\t_b[17]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000054)) 
    \t_b[17]_i_2 
       (.I0(k_a[3]),
        .I1(lo_a[1]),
        .I2(lo_a[2]),
        .I3(lo_a[0]),
        .I4(k_a[4]),
        .I5(k_a[2]),
        .O(\t_b[17]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT4 #(
    .INIT(16'h2F20)) 
    \t_b[18]_i_1 
       (.I0(\t_b[19]_i_2_n_0 ),
        .I1(k_a[1]),
        .I2(k_a[0]),
        .I3(\t_b[18]_i_2_n_0 ),
        .O(\t_b[18]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h01FF0100)) 
    \t_b[18]_i_2 
       (.I0(k_a[3]),
        .I1(k_a[4]),
        .I2(k_a[2]),
        .I3(k_a[1]),
        .I4(\t_b[16]_i_2_n_0 ),
        .O(\t_b[18]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000001FF0100)) 
    \t_b[19]_i_1 
       (.I0(k_a[2]),
        .I1(k_a[4]),
        .I2(k_a[3]),
        .I3(k_a[0]),
        .I4(\t_b[19]_i_2_n_0 ),
        .I5(k_a[1]),
        .O(\t_b[19]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000005400)) 
    \t_b[19]_i_2 
       (.I0(k_a[3]),
        .I1(lo_a[0]),
        .I2(lo_a[1]),
        .I3(lo_a[2]),
        .I4(k_a[4]),
        .I5(k_a[2]),
        .O(\t_b[19]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hB8B8B8B8FF33CC00)) 
    \t_b[1]_i_1 
       (.I0(\t_b[4]_i_2_n_0 ),
        .I1(k_a[1]),
        .I2(\t_b[2]_i_2_n_0 ),
        .I3(\t_b[3]_i_2_n_0 ),
        .I4(\t_b[1]_i_2_n_0 ),
        .I5(k_a[0]),
        .O(\t_b[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000A0D0E1A191700)) 
    \t_b[1]_i_2 
       (.I0(k_a[2]),
        .I1(k_a[3]),
        .I2(k_a[4]),
        .I3(lo_a[1]),
        .I4(lo_a[2]),
        .I5(lo_a[0]),
        .O(\t_b[1]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00000001)) 
    \t_b[20]_i_1 
       (.I0(k_a[1]),
        .I1(k_a[3]),
        .I2(k_a[4]),
        .I3(k_a[2]),
        .I4(k_a[0]),
        .O(\t_b[20]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[2]_i_1 
       (.I0(\t_b[5]_i_2_n_0 ),
        .I1(\t_b[3]_i_2_n_0 ),
        .I2(k_a[0]),
        .I3(\t_b[4]_i_2_n_0 ),
        .I4(k_a[1]),
        .I5(\t_b[2]_i_2_n_0 ),
        .O(\t_b[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h1808071116070800)) 
    \t_b[2]_i_2 
       (.I0(k_a[2]),
        .I1(k_a[3]),
        .I2(k_a[4]),
        .I3(lo_a[0]),
        .I4(lo_a[1]),
        .I5(lo_a[2]),
        .O(\t_b[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[3]_i_1 
       (.I0(\t_b[6]_i_2_n_0 ),
        .I1(\t_b[4]_i_2_n_0 ),
        .I2(k_a[0]),
        .I3(\t_b[5]_i_2_n_0 ),
        .I4(k_a[1]),
        .I5(\t_b[3]_i_2_n_0 ),
        .O(\t_b[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h151E0F031E0B0300)) 
    \t_b[3]_i_2 
       (.I0(k_a[2]),
        .I1(k_a[3]),
        .I2(k_a[4]),
        .I3(lo_a[0]),
        .I4(lo_a[2]),
        .I5(lo_a[1]),
        .O(\t_b[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[4]_i_1 
       (.I0(\t_b[7]_i_2_n_0 ),
        .I1(\t_b[5]_i_2_n_0 ),
        .I2(k_a[0]),
        .I3(\t_b[6]_i_2_n_0 ),
        .I4(k_a[1]),
        .I5(\t_b[4]_i_2_n_0 ),
        .O(\t_b[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h11111111D07D0190)) 
    \t_b[4]_i_2 
       (.I0(k_a[2]),
        .I1(k_a[3]),
        .I2(lo_a[1]),
        .I3(lo_a[2]),
        .I4(lo_a[0]),
        .I5(k_a[4]),
        .O(\t_b[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[5]_i_1 
       (.I0(\t_b[8]_i_2_n_0 ),
        .I1(\t_b[6]_i_2_n_0 ),
        .I2(k_a[0]),
        .I3(\t_b[7]_i_2_n_0 ),
        .I4(k_a[1]),
        .I5(\t_b[5]_i_2_n_0 ),
        .O(\t_b[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000001257E7C0)) 
    \t_b[5]_i_2 
       (.I0(k_a[2]),
        .I1(lo_a[2]),
        .I2(k_a[3]),
        .I3(lo_a[1]),
        .I4(lo_a[0]),
        .I5(k_a[4]),
        .O(\t_b[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[6]_i_1 
       (.I0(\t_b[9]_i_2_n_0 ),
        .I1(\t_b[7]_i_2_n_0 ),
        .I2(k_a[0]),
        .I3(\t_b[8]_i_2_n_0 ),
        .I4(k_a[1]),
        .I5(\t_b[6]_i_2_n_0 ),
        .O(\t_b[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000000CB433480)) 
    \t_b[6]_i_2 
       (.I0(k_a[2]),
        .I1(k_a[3]),
        .I2(lo_a[2]),
        .I3(lo_a[0]),
        .I4(lo_a[1]),
        .I5(k_a[4]),
        .O(\t_b[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[7]_i_1 
       (.I0(\t_b[10]_i_2_n_0 ),
        .I1(\t_b[8]_i_2_n_0 ),
        .I2(k_a[0]),
        .I3(\t_b[9]_i_2_n_0 ),
        .I4(k_a[1]),
        .I5(\t_b[7]_i_2_n_0 ),
        .O(\t_b[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000000AF71F510)) 
    \t_b[7]_i_2 
       (.I0(k_a[2]),
        .I1(k_a[3]),
        .I2(lo_a[1]),
        .I3(lo_a[2]),
        .I4(lo_a[0]),
        .I5(k_a[4]),
        .O(\t_b[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[8]_i_1 
       (.I0(\t_b[11]_i_2_n_0 ),
        .I1(\t_b[9]_i_2_n_0 ),
        .I2(k_a[0]),
        .I3(\t_b[10]_i_2_n_0 ),
        .I4(k_a[1]),
        .I5(\t_b[8]_i_2_n_0 ),
        .O(\t_b[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000000E888BEC8)) 
    \t_b[8]_i_2 
       (.I0(k_a[2]),
        .I1(k_a[3]),
        .I2(lo_a[1]),
        .I3(lo_a[0]),
        .I4(lo_a[2]),
        .I5(k_a[4]),
        .O(\t_b[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b[9]_i_1 
       (.I0(\t_b[12]_i_2_n_0 ),
        .I1(\t_b[10]_i_2_n_0 ),
        .I2(k_a[0]),
        .I3(\t_b[11]_i_2_n_0 ),
        .I4(k_a[1]),
        .I5(\t_b[9]_i_2_n_0 ),
        .O(\t_b[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000003652360)) 
    \t_b[9]_i_2 
       (.I0(k_a[2]),
        .I1(k_a[3]),
        .I2(lo_a[2]),
        .I3(lo_a[0]),
        .I4(lo_a[1]),
        .I5(k_a[4]),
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
  LUT4 #(
    .INIT(16'h8000)) 
    v_a_i_1
       (.I0(Q[0]),
        .I1(Q[1]),
        .I2(s_axis_tvalid),
        .I3(\lo_a_reg[0]_0 [2]),
        .O(en0));
  FDRE v_a_reg
       (.C(clk),
        .CE(1'b1),
        .D(en0),
        .Q(v_a),
        .R(v_b_reg_0));
  FDRE v_b_reg
       (.C(clk),
        .CE(1'b1),
        .D(v_a),
        .Q(v_b),
        .R(v_b_reg_0));
endmodule

module softmax_out_fifo
   (dout_vld_reg_0,
    start_0,
    E,
    D,
    m_axis_tready_0,
    dout,
    \dout_reg[8]_0 ,
    \dout_reg[8]_1 ,
    dout_vld_reg_1,
    clk,
    m_axis_tready,
    start,
    Q,
    \credit_reg[0] ,
    \credit_reg[0]_0 ,
    busy,
    done,
    \wr_ptr_reg[5]_0 ,
    wr_data);
  output dout_vld_reg_0;
  output start_0;
  output [0:0]E;
  output [4:0]D;
  output m_axis_tready_0;
  output [8:0]dout;
  output \dout_reg[8]_0 ;
  output \dout_reg[8]_1 ;
  input dout_vld_reg_1;
  input clk;
  input m_axis_tready;
  input start;
  input [2:0]Q;
  input \credit_reg[0] ;
  input [5:0]\credit_reg[0]_0 ;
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
  wire \credit_reg[0] ;
  wire [5:0]\credit_reg[0]_0 ;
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
  wire dout_vld_reg_1;
  wire m_axis_tready;
  wire m_axis_tready_0;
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

  LUT4 #(
    .INIT(16'h8000)) 
    \FSM_onehot_state[6]_i_7 
       (.I0(m_axis_tready),
        .I1(dout_vld_reg_0),
        .I2(Q[1]),
        .I3(dout[8]),
        .O(m_axis_tready_0));
  LUT6 #(
    .INIT(64'hBFFFFFFFAAAAAAAA)) 
    busy_i_2
       (.I0(start_0),
        .I1(dout[8]),
        .I2(Q[1]),
        .I3(dout_vld_reg_0),
        .I4(m_axis_tready),
        .I5(busy),
        .O(\dout_reg[8]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT3 #(
    .INIT(8'h69)) 
    \credit[1]_i_1 
       (.I0(\credit_reg[0]_0 [0]),
        .I1(\credit[4]_i_2_n_0 ),
        .I2(\credit_reg[0]_0 [1]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT4 #(
    .INIT(16'h78E1)) 
    \credit[2]_i_1 
       (.I0(\credit_reg[0]_0 [0]),
        .I1(\credit[4]_i_2_n_0 ),
        .I2(\credit_reg[0]_0 [2]),
        .I3(\credit_reg[0]_0 [1]),
        .O(D[1]));
  LUT5 #(
    .INIT(32'h7FFE8001)) 
    \credit[3]_i_1 
       (.I0(\credit_reg[0]_0 [0]),
        .I1(\credit[4]_i_2_n_0 ),
        .I2(\credit_reg[0]_0 [1]),
        .I3(\credit_reg[0]_0 [2]),
        .I4(\credit_reg[0]_0 [3]),
        .O(D[2]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAA9)) 
    \credit[4]_i_1 
       (.I0(\credit_reg[0]_0 [4]),
        .I1(\credit_reg[0]_0 [0]),
        .I2(\credit[4]_i_2_n_0 ),
        .I3(\credit_reg[0]_0 [1]),
        .I4(\credit_reg[0]_0 [3]),
        .I5(\credit_reg[0]_0 [2]),
        .O(D[3]));
  LUT6 #(
    .INIT(64'h7000707000000000)) 
    \credit[4]_i_2 
       (.I0(m_axis_tready),
        .I1(dout_vld_reg_0),
        .I2(Q[1]),
        .I3(Q[2]),
        .I4(\credit_reg[0]_0 [5]),
        .I5(\credit_reg[0] ),
        .O(\credit[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h5DFFA200A200A200)) 
    \credit[5]_i_1 
       (.I0(\credit_reg[0] ),
        .I1(\credit_reg[0]_0 [5]),
        .I2(Q[2]),
        .I3(Q[1]),
        .I4(dout_vld_reg_0),
        .I5(m_axis_tready),
        .O(E));
  LUT5 #(
    .INIT(32'h6AAAAAA9)) 
    \credit[5]_i_2 
       (.I0(\credit_reg[0]_0 [5]),
        .I1(\credit_reg[0]_0 [4]),
        .I2(\credit_reg[0]_0 [2]),
        .I3(\credit_reg[0]_0 [3]),
        .I4(\credit[5]_i_3_n_0 ),
        .O(D[4]));
  LUT4 #(
    .INIT(16'hD554)) 
    \credit[5]_i_3 
       (.I0(\credit_reg[0]_0 [2]),
        .I1(\credit_reg[0]_0 [1]),
        .I2(\credit[4]_i_2_n_0 ),
        .I3(\credit_reg[0]_0 [0]),
        .O(\credit[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hD5555555C0000000)) 
    done_i_1
       (.I0(start_0),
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
        .R(dout_vld_reg_1));
  LUT2 #(
    .INIT(4'h8)) 
    \h_q[1]_i_1 
       (.I0(start),
        .I1(Q[0]),
        .O(start_0));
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
  LUT1 #(
    .INIT(2'h1)) 
    \rd_ptr[0]_i_1 
       (.I0(rd_ptr_reg[0]),
        .O(p_0_in[0]));
  (* \PinAttr:I1:HOLD_DETOUR  = "195" *) 
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rd_ptr[1]_i_1 
       (.I0(rd_ptr_reg[0]),
        .I1(rd_ptr_reg[1]),
        .O(p_0_in[1]));
  (* \PinAttr:I1:HOLD_DETOUR  = "195" *) 
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \rd_ptr[2]_i_1 
       (.I0(rd_ptr_reg[2]),
        .I1(rd_ptr_reg[1]),
        .I2(rd_ptr_reg[0]),
        .O(p_0_in[2]));
  (* \PinAttr:I2:HOLD_DETOUR  = "199" *) 
  (* SOFT_HLUTNM = "soft_lutpair70" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \rd_ptr[3]_i_1 
       (.I0(rd_ptr_reg[3]),
        .I1(rd_ptr_reg[0]),
        .I2(rd_ptr_reg[1]),
        .I3(rd_ptr_reg[2]),
        .O(p_0_in[3]));
  (* \PinAttr:I2:HOLD_DETOUR  = "199" *) 
  (* SOFT_HLUTNM = "soft_lutpair70" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \rd_ptr[4]_i_1 
       (.I0(rd_ptr_reg[4]),
        .I1(rd_ptr_reg[2]),
        .I2(rd_ptr_reg[1]),
        .I3(rd_ptr_reg[0]),
        .I4(rd_ptr_reg[3]),
        .O(p_0_in[4]));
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
  LUT1 #(
    .INIT(2'h1)) 
    \wr_ptr[0]_i_1 
       (.I0(wr_ptr_reg[0]),
        .O(p_0_in__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \wr_ptr[1]_i_1 
       (.I0(wr_ptr_reg[0]),
        .I1(wr_ptr_reg[1]),
        .O(p_0_in__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \wr_ptr[2]_i_1 
       (.I0(wr_ptr_reg[2]),
        .I1(wr_ptr_reg[1]),
        .I2(wr_ptr_reg[0]),
        .O(p_0_in__0[2]));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \wr_ptr[3]_i_1 
       (.I0(wr_ptr_reg[3]),
        .I1(wr_ptr_reg[0]),
        .I2(wr_ptr_reg[1]),
        .I3(wr_ptr_reg[2]),
        .O(p_0_in__0[3]));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \wr_ptr[4]_i_1 
       (.I0(wr_ptr_reg[4]),
        .I1(wr_ptr_reg[2]),
        .I2(wr_ptr_reg[1]),
        .I3(wr_ptr_reg[0]),
        .I4(wr_ptr_reg[3]),
        .O(p_0_in__0[4]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \wr_ptr[5]_i_1 
       (.I0(\wr_ptr_reg_n_0_[5] ),
        .I1(wr_ptr_reg[3]),
        .I2(wr_ptr_reg[0]),
        .I3(wr_ptr_reg[1]),
        .I4(wr_ptr_reg[2]),
        .I5(wr_ptr_reg[4]),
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
    \mode_full_q_reg[1] ,
    SR,
    D,
    \FSM_onehot_state_reg[2] ,
    mul_b,
    \mul_b_reg[24]_0 ,
    rd_is_last_reg,
    \FSM_onehot_state_reg[4] ,
    Q,
    \FSM_onehot_state[6]_i_5 ,
    iss_run_reg,
    iss_run_reg_0,
    rd_is_last_reg_0,
    P,
    \rd_cnt_reg[7] ,
    \s_q_reg[24]_0 ,
    in6,
    p_lo_d,
    rd_is_last_reg_1,
    \FSM_sequential_st_reg[2]_0 ,
    clk,
    \it_cnt_reg[2]_0 );
  output [23:0]out;
  output \mode_full_q_reg[1] ;
  output [0:0]SR;
  output [5:0]D;
  output \FSM_onehot_state_reg[2] ;
  output [7:0]mul_b;
  output [24:0]\mul_b_reg[24]_0 ;
  output rd_is_last_reg;
  output \FSM_onehot_state_reg[4] ;
  input [4:0]Q;
  input [1:0]\FSM_onehot_state[6]_i_5 ;
  input [0:0]iss_run_reg;
  input iss_run_reg_0;
  input [7:0]rd_is_last_reg_0;
  input [23:0]P;
  input [7:0]\rd_cnt_reg[7] ;
  input [24:0]\s_q_reg[24]_0 ;
  input [23:0]in6;
  input [0:0]p_lo_d;
  input rd_is_last_reg_1;
  input \FSM_sequential_st_reg[2]_0 ;
  input clk;
  input [2:0]\it_cnt_reg[2]_0 ;

  wire [5:0]D;
  wire [1:0]\FSM_onehot_state[6]_i_5 ;
  wire \FSM_onehot_state_reg[2] ;
  wire \FSM_onehot_state_reg[4] ;
  wire \FSM_sequential_st[0]_i_1_n_0 ;
  wire \FSM_sequential_st[1]_i_1_n_0 ;
  wire \FSM_sequential_st[2]_i_1_n_0 ;
  wire \FSM_sequential_st[2]_i_2_n_0 ;
  wire \FSM_sequential_st_reg[2]_0 ;
  wire [23:0]P;
  wire [4:0]Q;
  wire [0:0]SR;
  wire [16:16]acc_p;
  wire clk;
  wire [3:0]\g_lod_legacy.k ;
  wire [3:0]\g_lod_legacy.k_r ;
  wire \g_lod_legacy.k_r[0]_i_2_n_0 ;
  wire \g_lod_legacy.k_r[0]_i_3_n_0 ;
  wire \g_lod_legacy.k_r[1]_i_2_n_0 ;
  wire \g_lod_legacy.k_r[1]_i_3_n_0 ;
  wire \g_lod_legacy.k_r[1]_i_4_n_0 ;
  wire \g_lod_legacy.k_r[1]_i_5_n_0 ;
  wire \g_lod_legacy.k_r[1]_i_6_n_0 ;
  wire \g_lod_legacy.k_r[2]_i_2_n_0 ;
  wire \g_lod_legacy.k_r[2]_i_3_n_0 ;
  wire \g_lod_legacy.k_r[3]_i_3_n_0 ;
  wire \g_lod_legacy.k_r[3]_i_4_n_0 ;
  wire \g_lod_legacy.k_r[3]_i_5_n_0 ;
  wire \g_lod_legacy.k_r[3]_i_6_n_0 ;
  wire \g_lod_legacy.k_r[3]_i_7_n_0 ;
  wire \g_lod_legacy.k_r[3]_i_8_n_0 ;
  (* MAX_FANOUT = "12" *) (* RTL_MAX_FANOUT = "found" *) wire guard;
  wire i__carry__0_i_1_n_0;
  wire i__carry__0_i_2_n_0;
  wire i__carry__0_i_3_n_0;
  wire i__carry__0_i_4_n_0;
  wire i__carry__1_i_1_n_0;
  wire i__carry__1_i_2_n_0;
  wire i__carry__1_i_3_n_0;
  wire i__carry__1_i_4_n_0;
  wire i__carry__2_i_1_n_0;
  wire i__carry__2_i_2_n_0;
  wire i__carry__2_i_3_n_0;
  wire i__carry__2_i_4_n_0;
  wire i__carry__3_i_1_n_0;
  wire i__carry__3_i_2_n_0;
  wire i__carry__3_i_3_n_0;
  wire i__carry__3_i_4_n_0;
  wire i__carry__4_i_1_n_0;
  wire i__carry__4_i_2_n_0;
  wire i__carry__4_i_3_n_0;
  wire i__carry__4_i_4_n_0;
  wire i__carry_i_1_n_0;
  wire i__carry_i_2_n_0;
  wire i__carry_i_3_n_0;
  wire i__carry_i_4_n_0;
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
  wire [0:0]p_lo_d;
  wire \rd_cnt[7]_i_3_n_0 ;
  wire [7:0]\rd_cnt_reg[7] ;
  wire rd_is_last_i_2_n_0;
  wire rd_is_last_i_3_n_0;
  wire rd_is_last_i_4_n_0;
  wire rd_is_last_i_5_n_0;
  wire rd_is_last_i_6_n_0;
  wire rd_is_last_i_7_n_0;
  wire rd_is_last_reg;
  wire [7:0]rd_is_last_reg_0;
  wire rd_is_last_reg_1;
  wire \rm0_inferred__0/i__carry__0_n_0 ;
  wire \rm0_inferred__0/i__carry__1_n_0 ;
  wire \rm0_inferred__0/i__carry__2_n_0 ;
  wire \rm0_inferred__0/i__carry__3_n_0 ;
  wire \rm0_inferred__0/i__carry_n_0 ;
  wire \rm[10]_i_1_n_0 ;
  wire \rm[11]_i_1_n_0 ;
  wire \rm[12]_i_1_n_0 ;
  wire \rm[13]_i_1_n_0 ;
  wire \rm[14]_i_1_n_0 ;
  wire \rm[15]_i_1_n_0 ;
  wire \rm[16]_i_1_n_0 ;
  wire \rm[17]_i_1_n_0 ;
  wire \rm[18]_i_1_n_0 ;
  wire \rm[19]_i_1_n_0 ;
  wire \rm[20]_i_1_n_0 ;
  wire \rm[21]_i_1_n_0 ;
  wire \rm[22]_i_1_n_0 ;
  wire \rm[23]_i_1_n_0 ;
  wire \rm[23]_i_2_n_0 ;
  wire \rm[9]_i_1_n_0 ;
  wire [24:0]s_q;
  wire \s_q[24]_i_1_n_0 ;
  wire [0:0]s_q_0;
  wire [24:0]\s_q_reg[24]_0 ;
  wire [2:0]st;
  wire wcnt0;
  wire \wcnt[0]_i_1_n_0 ;
  wire \wcnt[1]_i_1_n_0 ;
  wire \wcnt[2]_i_1_n_0 ;
  wire \wcnt_reg_n_0_[0] ;
  wire \wcnt_reg_n_0_[1] ;
  wire \wcnt_reg_n_0_[2] ;
  wire [2:0]\NLW_rm0_inferred__0/i__carry_CO_UNCONNECTED ;
  wire [2:0]\NLW_rm0_inferred__0/i__carry__0_CO_UNCONNECTED ;
  wire [2:0]\NLW_rm0_inferred__0/i__carry__1_CO_UNCONNECTED ;
  wire [2:0]\NLW_rm0_inferred__0/i__carry__2_CO_UNCONNECTED ;
  wire [2:0]\NLW_rm0_inferred__0/i__carry__3_CO_UNCONNECTED ;
  wire [3:0]\NLW_rm0_inferred__0/i__carry__4_CO_UNCONNECTED ;

  LUT4 #(
    .INIT(16'h0020)) 
    \FSM_onehot_state[6]_i_4 
       (.I0(Q[1]),
        .I1(st[1]),
        .I2(st[2]),
        .I3(st[0]),
        .O(\FSM_onehot_state_reg[2] ));
  LUT2 #(
    .INIT(4'h8)) 
    \FSM_onehot_state[6]_i_6 
       (.I0(\FSM_onehot_state[6]_i_5 [1]),
        .I1(\FSM_onehot_state[6]_i_5 [0]),
        .O(\mode_full_q_reg[1] ));
  LUT5 #(
    .INIT(32'h46434646)) 
    \FSM_sequential_st[0]_i_1 
       (.I0(\mul_b[24]_i_1_n_0 ),
        .I1(st[0]),
        .I2(st[2]),
        .I3(st[1]),
        .I4(Q[2]),
        .O(\FSM_sequential_st[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h337F0050337F0040)) 
    \FSM_sequential_st[1]_i_1 
       (.I0(\FSM_sequential_st[2]_i_2_n_0 ),
        .I1(\mul_b[24]_i_1_n_0 ),
        .I2(st[0]),
        .I3(st[2]),
        .I4(st[1]),
        .I5(Q[2]),
        .O(\FSM_sequential_st[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h338030A033803080)) 
    \FSM_sequential_st[2]_i_1 
       (.I0(\FSM_sequential_st[2]_i_2_n_0 ),
        .I1(\mul_b[24]_i_1_n_0 ),
        .I2(st[0]),
        .I3(st[2]),
        .I4(st[1]),
        .I5(Q[2]),
        .O(\FSM_sequential_st[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h1001)) 
    \FSM_sequential_st[2]_i_2 
       (.I0(\it_cnt_reg_n_0_[1] ),
        .I1(\it_cnt_reg_n_0_[2] ),
        .I2(\it_cnt_reg_n_0_[0] ),
        .I3(st[1]),
        .O(\FSM_sequential_st[2]_i_2_n_0 ));
  (* FSM_ENCODED_STATES = "R_IDLE:000,R_LOD:001,R_M2:011,R_M1:010,R_DONE:100" *) 
  FDRE \FSM_sequential_st_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_st[0]_i_1_n_0 ),
        .Q(st[0]),
        .R(\FSM_sequential_st_reg[2]_0 ));
  (* FSM_ENCODED_STATES = "R_IDLE:000,R_LOD:001,R_M2:011,R_M1:010,R_DONE:100" *) 
  FDRE \FSM_sequential_st_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_st[1]_i_1_n_0 ),
        .Q(st[1]),
        .R(\FSM_sequential_st_reg[2]_0 ));
  (* FSM_ENCODED_STATES = "R_IDLE:000,R_LOD:001,R_M2:011,R_M1:010,R_DONE:100" *) 
  FDRE \FSM_sequential_st_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_st[2]_i_1_n_0 ),
        .Q(st[2]),
        .R(\FSM_sequential_st_reg[2]_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF00105415)) 
    \g_lod_legacy.k_r[0]_i_1 
       (.I0(\g_lod_legacy.k_r[0]_i_2_n_0 ),
        .I1(\s_q_reg[24]_0 [20]),
        .I2(\g_lod_legacy.k_r[3]_i_3_n_0 ),
        .I3(\s_q_reg[24]_0 [19]),
        .I4(\s_q_reg[24]_0 [21]),
        .I5(\g_lod_legacy.k_r[0]_i_3_n_0 ),
        .O(\g_lod_legacy.k [0]));
  LUT6 #(
    .INIT(64'h555555575555DFF7)) 
    \g_lod_legacy.k_r[0]_i_2 
       (.I0(\g_lod_legacy.k_r[1]_i_6_n_0 ),
        .I1(\s_q_reg[24]_0 [17]),
        .I2(\s_q_reg[24]_0 [16]),
        .I3(\g_lod_legacy.k_r[1]_i_5_n_0 ),
        .I4(\g_lod_legacy.k_r[3]_i_4_n_0 ),
        .I5(\s_q_reg[24]_0 [18]),
        .O(\g_lod_legacy.k_r[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFFD0D20)) 
    \g_lod_legacy.k_r[0]_i_3 
       (.I0(\g_lod_legacy.k_r[3]_i_3_n_0 ),
        .I1(\g_lod_legacy.k_r[3]_i_4_n_0 ),
        .I2(\s_q_reg[24]_0 [23]),
        .I3(\s_q_reg[24]_0 [22]),
        .I4(\s_q_reg[24]_0 [24]),
        .O(\g_lod_legacy.k_r[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFEEEAEAEA)) 
    \g_lod_legacy.k_r[1]_i_1 
       (.I0(\g_lod_legacy.k_r[2]_i_2_n_0 ),
        .I1(\g_lod_legacy.k_r[1]_i_2_n_0 ),
        .I2(\s_q_reg[24]_0 [18]),
        .I3(\s_q_reg[24]_0 [17]),
        .I4(\g_lod_legacy.k_r[1]_i_3_n_0 ),
        .I5(\g_lod_legacy.k_r[1]_i_4_n_0 ),
        .O(\g_lod_legacy.k [1]));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \g_lod_legacy.k_r[1]_i_2 
       (.I0(\s_q_reg[24]_0 [22]),
        .I1(\s_q_reg[24]_0 [23]),
        .I2(\s_q_reg[24]_0 [24]),
        .I3(\s_q_reg[24]_0 [20]),
        .I4(\s_q_reg[24]_0 [19]),
        .I5(\s_q_reg[24]_0 [21]),
        .O(\g_lod_legacy.k_r[1]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \g_lod_legacy.k_r[1]_i_3 
       (.I0(\s_q_reg[24]_0 [16]),
        .I1(\g_lod_legacy.k_r[1]_i_5_n_0 ),
        .O(\g_lod_legacy.k_r[1]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB8AA0000)) 
    \g_lod_legacy.k_r[1]_i_4 
       (.I0(\s_q_reg[24]_0 [21]),
        .I1(\s_q_reg[24]_0 [20]),
        .I2(\s_q_reg[24]_0 [19]),
        .I3(\g_lod_legacy.k_r[3]_i_3_n_0 ),
        .I4(\g_lod_legacy.k_r[1]_i_6_n_0 ),
        .O(\g_lod_legacy.k_r[1]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \g_lod_legacy.k_r[1]_i_5 
       (.I0(\g_lod_legacy.k_r[3]_i_8_n_0 ),
        .I1(\s_q_reg[24]_0 [0]),
        .I2(\s_q_reg[24]_0 [6]),
        .I3(\s_q_reg[24]_0 [1]),
        .I4(\s_q_reg[24]_0 [4]),
        .I5(\g_lod_legacy.k_r[3]_i_5_n_0 ),
        .O(\g_lod_legacy.k_r[1]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'h01)) 
    \g_lod_legacy.k_r[1]_i_6 
       (.I0(\s_q_reg[24]_0 [24]),
        .I1(\s_q_reg[24]_0 [23]),
        .I2(\s_q_reg[24]_0 [22]),
        .O(\g_lod_legacy.k_r[1]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAAAAB)) 
    \g_lod_legacy.k_r[2]_i_1 
       (.I0(\g_lod_legacy.k_r[2]_i_2_n_0 ),
        .I1(\g_lod_legacy.k_r[2]_i_3_n_0 ),
        .I2(\s_q_reg[24]_0 [24]),
        .I3(\s_q_reg[24]_0 [23]),
        .I4(\s_q_reg[24]_0 [22]),
        .O(\g_lod_legacy.k [2]));
  LUT5 #(
    .INIT(32'h00004644)) 
    \g_lod_legacy.k_r[2]_i_2 
       (.I0(\s_q_reg[24]_0 [23]),
        .I1(\s_q_reg[24]_0 [22]),
        .I2(\g_lod_legacy.k_r[3]_i_4_n_0 ),
        .I3(\g_lod_legacy.k_r[3]_i_3_n_0 ),
        .I4(\s_q_reg[24]_0 [24]),
        .O(\g_lod_legacy.k_r[2]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h0023)) 
    \g_lod_legacy.k_r[2]_i_3 
       (.I0(\g_lod_legacy.k_r[3]_i_3_n_0 ),
        .I1(\s_q_reg[24]_0 [20]),
        .I2(\s_q_reg[24]_0 [19]),
        .I3(\s_q_reg[24]_0 [21]),
        .O(\g_lod_legacy.k_r[2]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h0004)) 
    \g_lod_legacy.k_r[3]_i_1 
       (.I0(st[2]),
        .I1(Q[2]),
        .I2(st[1]),
        .I3(st[0]),
        .O(s_q_0));
  LUT5 #(
    .INIT(32'hFFFBAAAA)) 
    \g_lod_legacy.k_r[3]_i_2 
       (.I0(\s_q_reg[24]_0 [24]),
        .I1(\g_lod_legacy.k_r[3]_i_3_n_0 ),
        .I2(\g_lod_legacy.k_r[3]_i_4_n_0 ),
        .I3(\s_q_reg[24]_0 [22]),
        .I4(\s_q_reg[24]_0 [23]),
        .O(\g_lod_legacy.k [3]));
  LUT5 #(
    .INIT(32'h00000001)) 
    \g_lod_legacy.k_r[3]_i_3 
       (.I0(\s_q_reg[24]_0 [16]),
        .I1(\s_q_reg[24]_0 [18]),
        .I2(\s_q_reg[24]_0 [17]),
        .I3(\g_lod_legacy.k_r[3]_i_5_n_0 ),
        .I4(\g_lod_legacy.k_r[3]_i_6_n_0 ),
        .O(\g_lod_legacy.k_r[3]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hFE)) 
    \g_lod_legacy.k_r[3]_i_4 
       (.I0(\s_q_reg[24]_0 [21]),
        .I1(\s_q_reg[24]_0 [19]),
        .I2(\s_q_reg[24]_0 [20]),
        .O(\g_lod_legacy.k_r[3]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \g_lod_legacy.k_r[3]_i_5 
       (.I0(\s_q_reg[24]_0 [11]),
        .I1(\s_q_reg[24]_0 [3]),
        .I2(\s_q_reg[24]_0 [15]),
        .I3(\s_q_reg[24]_0 [8]),
        .I4(\g_lod_legacy.k_r[3]_i_7_n_0 ),
        .O(\g_lod_legacy.k_r[3]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \g_lod_legacy.k_r[3]_i_6 
       (.I0(\s_q_reg[24]_0 [4]),
        .I1(\s_q_reg[24]_0 [1]),
        .I2(\s_q_reg[24]_0 [6]),
        .I3(\s_q_reg[24]_0 [0]),
        .I4(\g_lod_legacy.k_r[3]_i_8_n_0 ),
        .O(\g_lod_legacy.k_r[3]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \g_lod_legacy.k_r[3]_i_7 
       (.I0(\s_q_reg[24]_0 [12]),
        .I1(\s_q_reg[24]_0 [13]),
        .I2(\s_q_reg[24]_0 [5]),
        .I3(\s_q_reg[24]_0 [10]),
        .O(\g_lod_legacy.k_r[3]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \g_lod_legacy.k_r[3]_i_8 
       (.I0(\s_q_reg[24]_0 [9]),
        .I1(\s_q_reg[24]_0 [14]),
        .I2(\s_q_reg[24]_0 [2]),
        .I3(\s_q_reg[24]_0 [7]),
        .O(\g_lod_legacy.k_r[3]_i_8_n_0 ));
  FDRE \g_lod_legacy.k_r_reg[0] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_lod_legacy.k [0]),
        .Q(\g_lod_legacy.k_r [0]),
        .R(1'b0));
  FDRE \g_lod_legacy.k_r_reg[1] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_lod_legacy.k [1]),
        .Q(\g_lod_legacy.k_r [1]),
        .R(1'b0));
  FDRE \g_lod_legacy.k_r_reg[2] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_lod_legacy.k [2]),
        .Q(\g_lod_legacy.k_r [2]),
        .R(1'b0));
  FDRE \g_lod_legacy.k_r_reg[3] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_lod_legacy.k [3]),
        .Q(\g_lod_legacy.k_r [3]),
        .R(1'b0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry__0_i_1
       (.I0(out[7]),
        .I1(P[7]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry__0_i_1_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry__0_i_2
       (.I0(out[6]),
        .I1(P[6]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry__0_i_2_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry__0_i_3
       (.I0(out[5]),
        .I1(P[5]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry__0_i_3_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry__0_i_4
       (.I0(out[4]),
        .I1(P[4]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry__0_i_4_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry__1_i_1
       (.I0(out[11]),
        .I1(P[11]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry__1_i_1_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry__1_i_2
       (.I0(out[10]),
        .I1(P[10]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry__1_i_2_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry__1_i_3
       (.I0(out[9]),
        .I1(P[9]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry__1_i_3_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry__1_i_4
       (.I0(out[8]),
        .I1(P[8]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry__1_i_4_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry__2_i_1
       (.I0(out[15]),
        .I1(P[15]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry__2_i_1_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry__2_i_2
       (.I0(out[14]),
        .I1(P[14]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry__2_i_2_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry__2_i_3
       (.I0(out[13]),
        .I1(P[13]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry__2_i_3_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry__2_i_4
       (.I0(out[12]),
        .I1(P[12]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry__2_i_4_n_0));
  LUT5 #(
    .INIT(32'hAAA6AAAA)) 
    i__carry__3_i_1
       (.I0(out[19]),
        .I1(\wcnt_reg_n_0_[2] ),
        .I2(\wcnt_reg_n_0_[1] ),
        .I3(\wcnt_reg_n_0_[0] ),
        .I4(P[19]),
        .O(i__carry__3_i_1_n_0));
  LUT5 #(
    .INIT(32'hAAA6AAAA)) 
    i__carry__3_i_2
       (.I0(out[18]),
        .I1(\wcnt_reg_n_0_[2] ),
        .I2(\wcnt_reg_n_0_[1] ),
        .I3(\wcnt_reg_n_0_[0] ),
        .I4(P[18]),
        .O(i__carry__3_i_2_n_0));
  LUT5 #(
    .INIT(32'hAAA6AAAA)) 
    i__carry__3_i_3
       (.I0(out[17]),
        .I1(\wcnt_reg_n_0_[2] ),
        .I2(\wcnt_reg_n_0_[1] ),
        .I3(\wcnt_reg_n_0_[0] ),
        .I4(P[17]),
        .O(i__carry__3_i_3_n_0));
  LUT5 #(
    .INIT(32'hAAA6AAAA)) 
    i__carry__3_i_4
       (.I0(out[16]),
        .I1(\wcnt_reg_n_0_[2] ),
        .I2(\wcnt_reg_n_0_[1] ),
        .I3(\wcnt_reg_n_0_[0] ),
        .I4(P[16]),
        .O(i__carry__3_i_4_n_0));
  LUT5 #(
    .INIT(32'hAAA6AAAA)) 
    i__carry__4_i_1
       (.I0(out[23]),
        .I1(\wcnt_reg_n_0_[2] ),
        .I2(\wcnt_reg_n_0_[1] ),
        .I3(\wcnt_reg_n_0_[0] ),
        .I4(P[23]),
        .O(i__carry__4_i_1_n_0));
  LUT5 #(
    .INIT(32'hAAA6AAAA)) 
    i__carry__4_i_2
       (.I0(out[22]),
        .I1(\wcnt_reg_n_0_[2] ),
        .I2(\wcnt_reg_n_0_[1] ),
        .I3(\wcnt_reg_n_0_[0] ),
        .I4(P[22]),
        .O(i__carry__4_i_2_n_0));
  LUT5 #(
    .INIT(32'hAAA6AAAA)) 
    i__carry__4_i_3
       (.I0(out[21]),
        .I1(\wcnt_reg_n_0_[2] ),
        .I2(\wcnt_reg_n_0_[1] ),
        .I3(\wcnt_reg_n_0_[0] ),
        .I4(P[21]),
        .O(i__carry__4_i_3_n_0));
  LUT5 #(
    .INIT(32'hAAA6AAAA)) 
    i__carry__4_i_4
       (.I0(out[20]),
        .I1(\wcnt_reg_n_0_[2] ),
        .I2(\wcnt_reg_n_0_[1] ),
        .I3(\wcnt_reg_n_0_[0] ),
        .I4(P[20]),
        .O(i__carry__4_i_4_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry_i_1
       (.I0(out[3]),
        .I1(P[3]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry_i_1_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry_i_2
       (.I0(out[2]),
        .I1(P[2]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry_i_2_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry_i_3
       (.I0(out[1]),
        .I1(P[1]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry_i_3_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry_i_4
       (.I0(out[0]),
        .I1(P[0]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry_i_4_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFF4500FF00)) 
    iss_run_i_1
       (.I0(Q[3]),
        .I1(iss_run_reg),
        .I2(Q[0]),
        .I3(iss_run_reg_0),
        .I4(rd_is_last_reg_1),
        .I5(iss_run),
        .O(\FSM_onehot_state_reg[4] ));
  LUT6 #(
    .INIT(64'h0400FFFF04000400)) 
    iss_run_i_2
       (.I0(st[0]),
        .I1(st[2]),
        .I2(st[1]),
        .I3(Q[1]),
        .I4(\mode_full_q_reg[1] ),
        .I5(Q[4]),
        .O(iss_run));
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
  LUT3 #(
    .INIT(8'h6A)) 
    \rd_cnt[2]_i_1 
       (.I0(\rd_cnt_reg[7] [2]),
        .I1(\rd_cnt_reg[7] [1]),
        .I2(\rd_cnt_reg[7] [0]),
        .O(D[0]));
  LUT4 #(
    .INIT(16'h6AAA)) 
    \rd_cnt[3]_i_1 
       (.I0(\rd_cnt_reg[7] [3]),
        .I1(\rd_cnt_reg[7] [0]),
        .I2(\rd_cnt_reg[7] [1]),
        .I3(\rd_cnt_reg[7] [2]),
        .O(D[1]));
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \rd_cnt[4]_i_1 
       (.I0(\rd_cnt_reg[7] [4]),
        .I1(\rd_cnt_reg[7] [2]),
        .I2(\rd_cnt_reg[7] [1]),
        .I3(\rd_cnt_reg[7] [0]),
        .I4(\rd_cnt_reg[7] [3]),
        .O(D[2]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \rd_cnt[5]_i_1 
       (.I0(\rd_cnt_reg[7] [5]),
        .I1(\rd_cnt_reg[7] [3]),
        .I2(\rd_cnt_reg[7] [0]),
        .I3(\rd_cnt_reg[7] [1]),
        .I4(\rd_cnt_reg[7] [2]),
        .I5(\rd_cnt_reg[7] [4]),
        .O(D[3]));
  LUT2 #(
    .INIT(4'h6)) 
    \rd_cnt[6]_i_1 
       (.I0(\rd_cnt_reg[7] [6]),
        .I1(\rd_cnt[7]_i_3_n_0 ),
        .O(D[4]));
  LUT5 #(
    .INIT(32'hAABAAAAA)) 
    \rd_cnt[7]_i_1 
       (.I0(Q[4]),
        .I1(st[0]),
        .I2(st[2]),
        .I3(st[1]),
        .I4(Q[1]),
        .O(SR));
  LUT3 #(
    .INIT(8'h6A)) 
    \rd_cnt[7]_i_2 
       (.I0(\rd_cnt_reg[7] [7]),
        .I1(\rd_cnt[7]_i_3_n_0 ),
        .I2(\rd_cnt_reg[7] [6]),
        .O(D[5]));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \rd_cnt[7]_i_3 
       (.I0(\rd_cnt_reg[7] [5]),
        .I1(\rd_cnt_reg[7] [3]),
        .I2(\rd_cnt_reg[7] [0]),
        .I3(\rd_cnt_reg[7] [1]),
        .I4(\rd_cnt_reg[7] [2]),
        .I5(\rd_cnt_reg[7] [4]),
        .O(\rd_cnt[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h75FF753075007530)) 
    rd_is_last_i_1
       (.I0(rd_is_last_i_2_n_0),
        .I1(rd_is_last_i_3_n_0),
        .I2(rd_is_last_i_4_n_0),
        .I3(SR),
        .I4(rd_is_last_i_5_n_0),
        .I5(rd_is_last_reg_1),
        .O(rd_is_last_reg));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    rd_is_last_i_2
       (.I0(rd_is_last_reg_0[2]),
        .I1(rd_is_last_reg_0[0]),
        .I2(rd_is_last_reg_0[3]),
        .I3(rd_is_last_reg_0[1]),
        .I4(rd_is_last_i_6_n_0),
        .O(rd_is_last_i_2_n_0));
  LUT6 #(
    .INIT(64'h6FF6FFFFFFFF6FF6)) 
    rd_is_last_i_3
       (.I0(D[2]),
        .I1(rd_is_last_reg_0[4]),
        .I2(D[3]),
        .I3(rd_is_last_reg_0[5]),
        .I4(rd_is_last_reg_0[7]),
        .I5(D[5]),
        .O(rd_is_last_i_3_n_0));
  LUT6 #(
    .INIT(64'h0041000000000041)) 
    rd_is_last_i_4
       (.I0(SR),
        .I1(D[0]),
        .I2(rd_is_last_reg_0[2]),
        .I3(rd_is_last_i_7_n_0),
        .I4(rd_is_last_reg_0[6]),
        .I5(D[4]),
        .O(rd_is_last_i_4_n_0));
  LUT4 #(
    .INIT(16'h45FF)) 
    rd_is_last_i_5
       (.I0(Q[3]),
        .I1(iss_run_reg),
        .I2(Q[0]),
        .I3(iss_run_reg_0),
        .O(rd_is_last_i_5_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    rd_is_last_i_6
       (.I0(rd_is_last_reg_0[7]),
        .I1(rd_is_last_reg_0[5]),
        .I2(rd_is_last_reg_0[6]),
        .I3(rd_is_last_reg_0[4]),
        .O(rd_is_last_i_6_n_0));
  LUT6 #(
    .INIT(64'hBDDBFFFFFFFFBDDB)) 
    rd_is_last_i_7
       (.I0(\rd_cnt_reg[7] [0]),
        .I1(rd_is_last_reg_0[0]),
        .I2(rd_is_last_reg_0[1]),
        .I3(\rd_cnt_reg[7] [1]),
        .I4(rd_is_last_reg_0[3]),
        .I5(D[1]),
        .O(rd_is_last_i_7_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rm0_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({\rm0_inferred__0/i__carry_n_0 ,\NLW_rm0_inferred__0/i__carry_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(out[3:0]),
        .O(in8[3:0]),
        .S({i__carry_i_1_n_0,i__carry_i_2_n_0,i__carry_i_3_n_0,i__carry_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rm0_inferred__0/i__carry__0 
       (.CI(\rm0_inferred__0/i__carry_n_0 ),
        .CO({\rm0_inferred__0/i__carry__0_n_0 ,\NLW_rm0_inferred__0/i__carry__0_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(out[7:4]),
        .O(in8[7:4]),
        .S({i__carry__0_i_1_n_0,i__carry__0_i_2_n_0,i__carry__0_i_3_n_0,i__carry__0_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rm0_inferred__0/i__carry__1 
       (.CI(\rm0_inferred__0/i__carry__0_n_0 ),
        .CO({\rm0_inferred__0/i__carry__1_n_0 ,\NLW_rm0_inferred__0/i__carry__1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(out[11:8]),
        .O(in8[11:8]),
        .S({i__carry__1_i_1_n_0,i__carry__1_i_2_n_0,i__carry__1_i_3_n_0,i__carry__1_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rm0_inferred__0/i__carry__2 
       (.CI(\rm0_inferred__0/i__carry__1_n_0 ),
        .CO({\rm0_inferred__0/i__carry__2_n_0 ,\NLW_rm0_inferred__0/i__carry__2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(out[15:12]),
        .O(in8[15:12]),
        .S({i__carry__2_i_1_n_0,i__carry__2_i_2_n_0,i__carry__2_i_3_n_0,i__carry__2_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rm0_inferred__0/i__carry__3 
       (.CI(\rm0_inferred__0/i__carry__2_n_0 ),
        .CO({\rm0_inferred__0/i__carry__3_n_0 ,\NLW_rm0_inferred__0/i__carry__3_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(out[19:16]),
        .O(in8[19:16]),
        .S({i__carry__3_i_1_n_0,i__carry__3_i_2_n_0,i__carry__3_i_3_n_0,i__carry__3_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \rm0_inferred__0/i__carry__4 
       (.CI(\rm0_inferred__0/i__carry__3_n_0 ),
        .CO(\NLW_rm0_inferred__0/i__carry__4_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,out[22:20]}),
        .O(in8[23:20]),
        .S({i__carry__4_i_1_n_0,i__carry__4_i_2_n_0,i__carry__4_i_3_n_0,i__carry__4_i_4_n_0}));
  LUT5 #(
    .INIT(32'h8BBBBBBB)) 
    \rm[10]_i_1 
       (.I0(in8[10]),
        .I1(st[1]),
        .I2(\g_lod_legacy.k_r [2]),
        .I3(\g_lod_legacy.k_r [3]),
        .I4(\g_lod_legacy.k_r [1]),
        .O(\rm[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h888BBBBBBBBBBBBB)) 
    \rm[11]_i_1 
       (.I0(in8[11]),
        .I1(st[1]),
        .I2(\g_lod_legacy.k_r [0]),
        .I3(\g_lod_legacy.k_r [1]),
        .I4(\g_lod_legacy.k_r [2]),
        .I5(\g_lod_legacy.k_r [3]),
        .O(\rm[11]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h8BBB)) 
    \rm[12]_i_1 
       (.I0(in8[12]),
        .I1(st[1]),
        .I2(\g_lod_legacy.k_r [3]),
        .I3(\g_lod_legacy.k_r [2]),
        .O(\rm[12]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFF150015FFFF00FF)) 
    \rm[13]_i_1 
       (.I0(\g_lod_legacy.k_r [2]),
        .I1(\g_lod_legacy.k_r [1]),
        .I2(\g_lod_legacy.k_r [0]),
        .I3(st[1]),
        .I4(in8[13]),
        .I5(\g_lod_legacy.k_r [3]),
        .O(\rm[13]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFF005757)) 
    \rm[14]_i_1 
       (.I0(\g_lod_legacy.k_r [3]),
        .I1(\g_lod_legacy.k_r [2]),
        .I2(\g_lod_legacy.k_r [1]),
        .I3(in8[14]),
        .I4(st[1]),
        .O(\rm[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFF010001FFFF00FF)) 
    \rm[15]_i_1 
       (.I0(\g_lod_legacy.k_r [2]),
        .I1(\g_lod_legacy.k_r [1]),
        .I2(\g_lod_legacy.k_r [0]),
        .I3(st[1]),
        .I4(in8[15]),
        .I5(\g_lod_legacy.k_r [3]),
        .O(\rm[15]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hC5)) 
    \rm[16]_i_1 
       (.I0(\g_lod_legacy.k_r [3]),
        .I1(in8[16]),
        .I2(st[1]),
        .O(\rm[16]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAA0000AAAA3FFF)) 
    \rm[17]_i_1 
       (.I0(in8[17]),
        .I1(\g_lod_legacy.k_r [0]),
        .I2(\g_lod_legacy.k_r [1]),
        .I3(\g_lod_legacy.k_r [2]),
        .I4(st[1]),
        .I5(\g_lod_legacy.k_r [3]),
        .O(\rm[17]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAA00AA3F)) 
    \rm[18]_i_1 
       (.I0(in8[18]),
        .I1(\g_lod_legacy.k_r [2]),
        .I2(\g_lod_legacy.k_r [1]),
        .I3(st[1]),
        .I4(\g_lod_legacy.k_r [3]),
        .O(\rm[18]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hC0D1C0D1C0D1C0F3)) 
    \rm[19]_i_1 
       (.I0(\g_lod_legacy.k_r [2]),
        .I1(st[1]),
        .I2(in8[19]),
        .I3(\g_lod_legacy.k_r [3]),
        .I4(\g_lod_legacy.k_r [0]),
        .I5(\g_lod_legacy.k_r [1]),
        .O(\rm[19]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hF011)) 
    \rm[20]_i_1 
       (.I0(\g_lod_legacy.k_r [2]),
        .I1(\g_lod_legacy.k_r [3]),
        .I2(in8[20]),
        .I3(st[1]),
        .O(\rm[20]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAA0000AAAA003F)) 
    \rm[21]_i_1 
       (.I0(in8[21]),
        .I1(\g_lod_legacy.k_r [1]),
        .I2(\g_lod_legacy.k_r [0]),
        .I3(\g_lod_legacy.k_r [3]),
        .I4(st[1]),
        .I5(\g_lod_legacy.k_r [2]),
        .O(\rm[21]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFF000101)) 
    \rm[22]_i_1 
       (.I0(\g_lod_legacy.k_r [2]),
        .I1(\g_lod_legacy.k_r [1]),
        .I2(\g_lod_legacy.k_r [3]),
        .I3(in8[22]),
        .I4(st[1]),
        .O(\rm[22]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \rm[23]_i_1 
       (.I0(st[0]),
        .I1(st[2]),
        .O(\rm[23]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAA00AA00AA00AA03)) 
    \rm[23]_i_2 
       (.I0(in8[23]),
        .I1(\g_lod_legacy.k_r [2]),
        .I2(\g_lod_legacy.k_r [3]),
        .I3(st[1]),
        .I4(\g_lod_legacy.k_r [0]),
        .I5(\g_lod_legacy.k_r [1]),
        .O(\rm[23]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h04)) 
    \rm[8]_i_1 
       (.I0(st[2]),
        .I1(st[0]),
        .I2(st[1]),
        .O(wcnt0));
  LUT6 #(
    .INIT(64'h8BBBBBBBBBBBBBBB)) 
    \rm[9]_i_1 
       (.I0(in8[9]),
        .I1(st[1]),
        .I2(\g_lod_legacy.k_r [2]),
        .I3(\g_lod_legacy.k_r [3]),
        .I4(\g_lod_legacy.k_r [0]),
        .I5(\g_lod_legacy.k_r [1]),
        .O(\rm[9]_i_1_n_0 ));
  (* KEEP = "yes" *) 
  FDSE \rm_reg[0] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(in8[0]),
        .Q(out[0]),
        .S(wcnt0));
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
  FDSE \rm_reg[1] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(in8[1]),
        .Q(out[1]),
        .S(wcnt0));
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
  FDSE \rm_reg[2] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(in8[2]),
        .Q(out[2]),
        .S(wcnt0));
  (* KEEP = "yes" *) 
  FDSE \rm_reg[3] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(in8[3]),
        .Q(out[3]),
        .S(wcnt0));
  (* KEEP = "yes" *) 
  FDSE \rm_reg[4] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(in8[4]),
        .Q(out[4]),
        .S(wcnt0));
  (* KEEP = "yes" *) 
  FDSE \rm_reg[5] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(in8[5]),
        .Q(out[5]),
        .S(wcnt0));
  (* KEEP = "yes" *) 
  FDSE \rm_reg[6] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(in8[6]),
        .Q(out[6]),
        .S(wcnt0));
  (* KEEP = "yes" *) 
  FDSE \rm_reg[7] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(in8[7]),
        .Q(out[7]),
        .S(wcnt0));
  (* KEEP = "yes" *) 
  FDSE \rm_reg[8] 
       (.C(clk),
        .CE(\rm[23]_i_1_n_0 ),
        .D(in8[8]),
        .Q(out[8]),
        .S(wcnt0));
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
  LUT5 #(
    .INIT(32'h00010000)) 
    \s_q[16]_i_2 
       (.I0(\s_q_reg[24]_0 [16]),
        .I1(\s_q_reg[24]_0 [18]),
        .I2(\s_q_reg[24]_0 [17]),
        .I3(\g_lod_legacy.k_r[3]_i_4_n_0 ),
        .I4(\g_lod_legacy.k_r[1]_i_6_n_0 ),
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
        .CE(s_q_0),
        .D(\s_q_reg[24]_0 [0]),
        .Q(s_q[0]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[10] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[24]_0 [10]),
        .Q(s_q[10]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[11] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[24]_0 [11]),
        .Q(s_q[11]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[12] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[24]_0 [12]),
        .Q(s_q[12]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[13] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[24]_0 [13]),
        .Q(s_q[13]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[14] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[24]_0 [14]),
        .Q(s_q[14]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[15] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[24]_0 [15]),
        .Q(s_q[15]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[16] 
       (.C(clk),
        .CE(s_q_0),
        .D(acc_p),
        .Q(s_q[16]),
        .R(1'b0));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[17] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[24]_0 [17]),
        .Q(s_q[17]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[18] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[24]_0 [18]),
        .Q(s_q[18]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[19] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[24]_0 [19]),
        .Q(s_q[19]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[1] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[24]_0 [1]),
        .Q(s_q[1]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[20] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[24]_0 [20]),
        .Q(s_q[20]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[21] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[24]_0 [21]),
        .Q(s_q[21]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[22] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[24]_0 [22]),
        .Q(s_q[22]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[23] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[24]_0 [23]),
        .Q(s_q[23]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[24] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[24]_0 [24]),
        .Q(s_q[24]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[2] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[24]_0 [2]),
        .Q(s_q[2]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[3] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[24]_0 [3]),
        .Q(s_q[3]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[4] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[24]_0 [4]),
        .Q(s_q[4]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[5] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[24]_0 [5]),
        .Q(s_q[5]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[6] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[24]_0 [6]),
        .Q(s_q[6]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[7] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[24]_0 [7]),
        .Q(s_q[7]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[8] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[24]_0 [8]),
        .Q(s_q[8]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[9] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[24]_0 [9]),
        .Q(s_q[9]),
        .R(\s_q[24]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA510051AA)) 
    \wcnt[0]_i_1 
       (.I0(\wcnt_reg_n_0_[0] ),
        .I1(\wcnt_reg_n_0_[2] ),
        .I2(\wcnt_reg_n_0_[1] ),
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
  wire \sat_cnt[15]_i_6_n_0 ;
  wire sat_reg_0;
  wire sat_reg_1;
  wire start;
  wire start_0;
  wire [0:0]vld_o_reg_0;
  wire [8:0]wr_data;

  LUT5 #(
    .INIT(32'hF777F400)) 
    err_sat_i_1
       (.I0(start),
        .I1(Q[0]),
        .I2(err_sat_i_2_n_0),
        .I3(rq_sat),
        .I4(err_sat),
        .O(start_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    err_sat_i_2
       (.I0(Q[2]),
        .I1(Q[4]),
        .I2(Q[3]),
        .I3(Q[5]),
        .I4(Q[6]),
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
    .INIT(32'hAAAAA8AA)) 
    \sat_cnt[15]_i_1 
       (.I0(rq_sat),
        .I1(\sat_cnt[15]_i_3_n_0 ),
        .I2(\sat_cnt[15]_i_4_n_0 ),
        .I3(\sat_cnt[15]_i_5_n_0 ),
        .I4(\sat_cnt[15]_i_6_n_0 ),
        .O(sat_reg_0));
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
    CO,
    O,
    vld_i0,
    last_a0,
    E,
    vld_i03_out,
    zero_reg_0,
    \n_reg[12]_0 ,
    D,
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
    vld_o_reg_0,
    clk,
    zero_reg_1,
    Q,
    S,
    DI,
    \u_reg[11]_0 ,
    l1,
    vld_a_reg,
    v1,
    zero_a,
    \t_a_reg[5] ,
    \rem_1_reg[4]_0 ,
    \n_reg[12]_1 ,
    \u_reg[12]_0 );
  output sc_vld;
  output sc_zero;
  output [0:0]CO;
  output [0:0]O;
  output vld_i0;
  output last_a0;
  output [0:0]E;
  output vld_i03_out;
  output zero_reg_0;
  output \n_reg[12]_0 ;
  output [0:0]D;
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
  input vld_o_reg_0;
  input clk;
  input zero_reg_1;
  input [6:0]Q;
  input [3:0]S;
  input [0:0]DI;
  input [3:0]\u_reg[11]_0 ;
  input l1;
  input [1:0]vld_a_reg;
  input v1;
  input zero_a;
  input [1:0]\t_a_reg[5] ;
  input \rem_1_reg[4]_0 ;
  input [7:0]\n_reg[12]_1 ;
  input [0:0]\u_reg[12]_0 ;

  wire [0:0]CO;
  wire [0:0]D;
  wire [0:0]DI;
  wire [0:0]E;
  wire [0:0]O;
  wire [6:0]Q;
  wire [3:0]S;
  wire clk;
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
  wire \n_reg[10]_0 ;
  wire \n_reg[12]_0 ;
  wire [7:0]\n_reg[12]_1 ;
  wire \n_reg[5]_0 ;
  wire \n_reg[5]_1 ;
  wire \n_reg[7]_0 ;
  wire \n_reg[8]_0 ;
  wire \n_reg[9]_0 ;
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
  wire [3:0]\u_reg[11]_0 ;
  wire [0:0]\u_reg[12]_0 ;
  wire v1;
  wire [1:0]vld_a_reg;
  wire vld_i0;
  wire vld_i01_out;
  wire vld_i03_out;
  wire vld_o_reg_0;
  wire \z_1[1]_i_2_n_0 ;
  wire \z_1[1]_i_3_n_0 ;
  wire \z_1_reg[1]_i_1_n_7 ;
  wire zero_a;
  wire zero_reg_0;
  wire zero_reg_1;
  wire [3:0]\NLW_rem_1_reg[10]_i_3_CO_UNCONNECTED ;
  wire [3:1]\NLW_rem_1_reg[10]_i_3_O_UNCONNECTED ;
  wire [2:0]\NLW_rem_1_reg[9]_i_2_CO_UNCONNECTED ;
  wire [0:0]\NLW_rem_1_reg[9]_i_2_O_UNCONNECTED ;
  wire [2:0]\NLW_rem_1_reg[9]_i_3_CO_UNCONNECTED ;
  wire [2:0]NLW_s_carry_CO_UNCONNECTED;
  wire [2:0]NLW_s_carry__0_CO_UNCONNECTED;
  wire [3:0]\NLW_z_1_reg[1]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_z_1_reg[1]_i_1_O_UNCONNECTED ;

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
    .INIT(16'h2000)) 
    \last_7_reg_srl7___g_exp.u_exp_g_iexp.u_iexp_last_7_reg_r_i_1 
       (.I0(vld_a_reg[0]),
        .I1(vld_a_reg[1]),
        .I2(sc_vld),
        .I3(sc_last),
        .O(last_10));
  LUT4 #(
    .INIT(16'hA200)) 
    \last_d_reg_srl4___g_exp.u_exp_g_iexp.u_iexp_last_4_reg_r_i_1 
       (.I0(sc_last),
        .I1(vld_a_reg[0]),
        .I2(vld_a_reg[1]),
        .I3(sc_vld),
        .O(last_a0));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT4 #(
    .INIT(16'h2A00)) 
    last_o_i_1
       (.I0(l1),
        .I1(vld_a_reg[1]),
        .I2(vld_a_reg[0]),
        .I3(v1),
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
        .D(\n_reg[12]_1 [5]),
        .Q(sc_n[10]),
        .R(1'b0));
  FDRE \n_reg[11] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(\n_reg[12]_1 [6]),
        .Q(sc_n[11]),
        .R(1'b0));
  FDRE \n_reg[12] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(\n_reg[12]_1 [7]),
        .Q(sc_n[12]),
        .R(1'b0));
  FDRE \n_reg[5] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(\n_reg[12]_1 [0]),
        .Q(sc_n[5]),
        .R(1'b0));
  FDRE \n_reg[6] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(\n_reg[12]_1 [1]),
        .Q(sc_n[6]),
        .R(1'b0));
  FDRE \n_reg[7] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(\n_reg[12]_1 [2]),
        .Q(sc_n[7]),
        .R(1'b0));
  FDRE \n_reg[8] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(\n_reg[12]_1 [3]),
        .Q(sc_n[8]),
        .R(1'b0));
  FDRE \n_reg[9] 
       (.C(clk),
        .CE(vld_i01_out),
        .D(\n_reg[12]_1 [4]),
        .Q(sc_n[9]),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h0020)) 
    \rem_1[10]_i_1 
       (.I0(vld_a_reg[0]),
        .I1(vld_a_reg[1]),
        .I2(sc_vld),
        .I3(sc_zero),
        .O(rem_10));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rem_1[10]_i_2 
       (.I0(\z_1_reg[1]_i_1_n_7 ),
        .I1(D),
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
        .I1(D),
        .O(\n_reg[12]_0 ));
  LUT4 #(
    .INIT(16'hFACA)) 
    \rem_1[4]_i_1 
       (.I0(\rem_1_reg[4]_0 ),
        .I1(\rem_1_reg[10]_i_3_n_1 ),
        .I2(rem_10),
        .I3(D),
        .O(\rem_1_reg[4] ));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT3 #(
    .INIT(8'h1E)) 
    \rem_1[5]_i_1 
       (.I0(D),
        .I1(\rem_1_reg[10]_i_3_n_1 ),
        .I2(sc_n[5]),
        .O(\n_reg[5]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT5 #(
    .INIT(32'hB8BB7444)) 
    \rem_1[6]_i_1 
       (.I0(sc_n[5]),
        .I1(D),
        .I2(\rem_1_reg[9]_i_3_n_7 ),
        .I3(\rem_1_reg[10]_i_3_n_1 ),
        .I4(sc_n[6]),
        .O(\n_reg[5]_1 ));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rem_1[7]_i_1 
       (.I0(\rem_1_reg[9]_i_2_n_6 ),
        .I1(D),
        .I2(\rem_1_reg[9]_i_3_n_6 ),
        .I3(\rem_1_reg[10]_i_3_n_1 ),
        .I4(sc_n[7]),
        .O(\n_reg[7]_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rem_1[8]_i_1 
       (.I0(\rem_1_reg[9]_i_2_n_5 ),
        .I1(D),
        .I2(\rem_1_reg[9]_i_3_n_5 ),
        .I3(\rem_1_reg[10]_i_3_n_1 ),
        .I4(sc_n[8]),
        .O(\n_reg[8]_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \rem_1[9]_i_1 
       (.I0(\rem_1_reg[9]_i_2_n_4 ),
        .I1(D),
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
        .DI(Q[3:0]),
        .O({s_carry_n_4,s_carry_n_5,s_carry_n_6,s_carry_n_7}),
        .S(S));
  CARRY4 s_carry__0
       (.CI(s_carry_n_0),
        .CO({CO,NLW_s_carry__0_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({DI,Q[6:4]}),
        .O({O,s_carry__0_n_5,s_carry__0_n_6,s_carry__0_n_7}),
        .S(\u_reg[11]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT4 #(
    .INIT(16'h8870)) 
    \t_a[5]_i_1 
       (.I0(\t_a_reg[5] [1]),
        .I1(\t_a_reg[5] [0]),
        .I2(sc_u[5]),
        .I3(sc_u[12]),
        .O(\h_q_reg[1]_0 [0]));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT4 #(
    .INIT(16'h4430)) 
    \t_a[6]_i_1 
       (.I0(\t_a_reg[5] [0]),
        .I1(\t_a_reg[5] [1]),
        .I2(sc_u[6]),
        .I3(sc_u[12]),
        .O(\h_q_reg[1]_0 [1]));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT4 #(
    .INIT(16'h0098)) 
    \t_a[7]_i_1 
       (.I0(\t_a_reg[5] [0]),
        .I1(sc_u[12]),
        .I2(sc_u[7]),
        .I3(\t_a_reg[5] [1]),
        .O(\h_q_reg[1]_0 [2]));
  LUT4 #(
    .INIT(16'h00D0)) 
    \t_a[8]_i_1 
       (.I0(vld_a_reg[0]),
        .I1(vld_a_reg[1]),
        .I2(sc_vld),
        .I3(sc_zero),
        .O(E));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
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
    .INIT(8'h20)) 
    vld_1_i_1
       (.I0(sc_vld),
        .I1(vld_a_reg[1]),
        .I2(vld_a_reg[0]),
        .O(vld_i0));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    vld_a_i_1
       (.I0(sc_vld),
        .I1(vld_a_reg[1]),
        .I2(vld_a_reg[0]),
        .O(vld_i03_out));
  LUT3 #(
    .INIT(8'h2A)) 
    vld_o_i_1
       (.I0(v1),
        .I1(vld_a_reg[0]),
        .I2(vld_a_reg[1]),
        .O(vld_i01_out));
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
  LUT1 #(
    .INIT(2'h1)) 
    \z_1[1]_i_3 
       (.I0(sc_n[10]),
        .O(\z_1[1]_i_3_n_0 ));
  CARRY4 \z_1_reg[1]_i_1 
       (.CI(\rem_1_reg[9]_i_2_n_0 ),
        .CO({\NLW_z_1_reg[1]_i_1_CO_UNCONNECTED [3],D,\NLW_z_1_reg[1]_i_1_CO_UNCONNECTED [1:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,sc_n[12],1'b0,sc_n[10]}),
        .O({\NLW_z_1_reg[1]_i_1_O_UNCONNECTED [3:1],\z_1_reg[1]_i_1_n_7 }),
        .S({1'b0,\z_1[1]_i_2_n_0 ,sc_n[11],\z_1[1]_i_3_n_0 }));
  LUT5 #(
    .INIT(32'hBFBB8088)) 
    zero_a_i_1
       (.I0(sc_zero),
        .I1(sc_vld),
        .I2(vld_a_reg[1]),
        .I3(vld_a_reg[0]),
        .I4(zero_a),
        .O(zero_reg_0));
  FDRE zero_reg
       (.C(clk),
        .CE(vld_i01_out),
        .D(zero_reg_1),
        .Q(sc_zero),
        .R(1'b0));
endmodule

(* ECO_CHECKSUM = "6cac405b" *) (* EN_ANY_ON = "1'b1" *) (* EN_DIRECT_LUT = "0" *) 
(* EN_DLUT = "1'b0" *) (* EN_EXP_UNIT = "1'b1" *) (* EN_IEXP = "1'b1" *) 
(* EN_MASK = "0" *) (* EN_ONLINE = "1" *) (* EN_ON_B2 = "1'b1" *) 
(* EN_ON_NAT = "1'b0" *) (* EN_PLA = "1'b1" *) (* EN_TOP1 = "0" *) 
(* FIFO_AW = "5" *) (* FIX_H = "-1" *) (* FIX_H_V = "2'b01" *) 
(* FIX_MODE = "-1" *) (* FIX_MODE_V = "2'b00" *) (* IB_DW = "8" *) 
(* IN_BUF_STYLE = "distributed" *) (* LM = "4" *) (* S_EXP = "3'b011" *) 
(* S_IDLE = "3'b000" *) (* S_LOAD = "3'b001" *) (* S_MAX = "3'b010" *) 
(* S_OUT = "3'b110" *) (* S_RECIP = "3'b101" *) (* S_SUM = "3'b100" *) 
(* USE_SEED_LUT = "0" *) 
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
  wire [3:0]dn0_out;
  wire done;
  wire [0:0]ds_a;
  wire err_sat;
  wire err_tlast;
  wire err_tlast_i_1_n_0;
  wire \g_exp.u_exp_n_0 ;
  wire \g_exp.u_exp_n_1 ;
  wire \g_exp.u_exp_n_2 ;
  wire \g_exp.u_exp_n_3 ;
  wire \g_exp.u_exp_n_50 ;
  wire \g_exp.u_exp_n_51 ;
  wire [4:0]\g_on.kdiff ;
  wire \g_online.u_on_n_0 ;
  wire \g_online.u_on_n_1 ;
  wire \g_online.u_on_n_10 ;
  wire \g_online.u_on_n_11 ;
  wire \g_online.u_on_n_12 ;
  wire \g_online.u_on_n_13 ;
  wire \g_online.u_on_n_14 ;
  wire \g_online.u_on_n_15 ;
  wire \g_online.u_on_n_16 ;
  wire \g_online.u_on_n_17 ;
  wire \g_online.u_on_n_18 ;
  wire \g_online.u_on_n_19 ;
  wire \g_online.u_on_n_2 ;
  wire \g_online.u_on_n_20 ;
  wire \g_online.u_on_n_21 ;
  wire \g_online.u_on_n_22 ;
  wire \g_online.u_on_n_23 ;
  wire \g_online.u_on_n_24 ;
  wire \g_online.u_on_n_25 ;
  wire \g_online.u_on_n_3 ;
  wire \g_online.u_on_n_4 ;
  wire \g_online.u_on_n_5 ;
  wire \g_online.u_on_n_6 ;
  wire \g_online.u_on_n_7 ;
  wire \g_online.u_on_n_8 ;
  wire \g_online.u_on_n_9 ;
  wire \g_sub.u_sub/u0 ;
  wire [1:0]h_q;
  wire [24:0]in21;
  wire [24:1]in6;
  wire in_valid;
  wire iss_run0;
  wire iss_run_reg_n_0;
  wire issue;
  wire [2:0]iters_q;
  wire [0:0]k_a;
  wire l1;
  wire [7:0]m_axis_tdata;
  wire m_axis_tlast;
  wire m_axis_tready;
  wire m_axis_tvalid;
  wire [4:0]m_old;
  wire [3:3]ml;
  wire \ml_reg[1]_srl2___g_exp.u_exp_g_iexp.u_iexp_last_2_reg_r_n_0 ;
  wire \ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r_n_0 ;
  wire [1:0]mode_full_q;
  wire [24:0]mul_b;
  wire [3:3]mv;
  wire mv0;
  wire \mv_reg[1]_srl2___g_exp.u_exp_g_iexp.u_iexp_last_2_reg_r_n_0 ;
  wire \mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r_n_0 ;
  wire [0:0]n_last;
  wire [6:0]n_last_c;
  wire [7:0]n_last_cfg;
  wire \n_last_cfg[2]_i_2_n_0 ;
  wire \n_last_cfg[3]_i_2_n_0 ;
  wire \n_last_cfg[3]_i_3_n_0 ;
  wire \n_last_cfg[4]_i_2_n_0 ;
  wire \n_last_cfg[5]_i_2_n_0 ;
  wire \n_last_cfg[6]_i_2_n_0 ;
  wire \n_last_cfg[7]_i_1_n_0 ;
  wire \n_last_cfg[7]_i_2_n_0 ;
  wire \n_last_cfg[7]_i_3_n_0 ;
  wire \n_last_reg_n_0_[0] ;
  wire \n_last_reg_n_0_[1] ;
  wire \n_last_reg_n_0_[2] ;
  wire \n_last_reg_n_0_[3] ;
  wire \n_last_reg_n_0_[4] ;
  wire \n_last_reg_n_0_[5] ;
  wire \n_last_reg_n_0_[6] ;
  wire \n_last_reg_n_0_[7] ;
  wire p_0_in14_in;
  wire p_0_in2_in;
  wire p_0_in3_in;
  wire [0:0]p_2_out;
  wire [16:16]p_lo_d;
  wire [7:0]raddr;
  wire [0:0]rd_cnt;
  wire [7:0]rd_cnt0__0;
  wire rd_is_last_reg_n_0;
  wire [6:0]rdata;
  wire recip_start;
  wire [23:0]rm;
  wire rst_n;
  wire [7:0]s_axis_tdata;
  wire s_axis_tlast;
  wire s_axis_tvalid;
  (* MAX_FANOUT = "1" *) (* RTL_KEEP = "true" *) (* RTL_MAX_FANOUT = "found" *) wire s_tready_r;
  wire s_tready_r_i_1_n_0;
  (* MAX_FANOUT = "1" *) (* RTL_KEEP = "true" *) (* RTL_MAX_FANOUT = "found" *) wire s_tready_r_reg_rep__0_n_0;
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
  wire [8:1]sel0;
  wire st_out;
  wire start;
  wire u_fifo_n_1;
  wire u_fifo_n_18;
  wire u_fifo_n_19;
  wire u_fifo_n_2;
  wire u_fifo_n_3;
  wire u_fifo_n_4;
  wire u_fifo_n_5;
  wire u_fifo_n_6;
  wire u_fifo_n_7;
  wire u_fifo_n_8;
  wire u_in_buf_n_0;
  wire u_in_buf_n_12;
  wire u_in_buf_n_13;
  wire u_in_buf_n_14;
  wire u_in_buf_n_16;
  wire u_in_buf_n_17;
  wire u_in_buf_n_18;
  wire u_in_buf_n_19;
  wire u_in_buf_n_20;
  wire u_in_buf_n_21;
  wire u_in_buf_n_22;
  wire u_in_buf_n_23;
  wire u_in_buf_n_24;
  wire u_in_buf_n_3;
  wire u_max_n_10;
  wire u_max_n_13;
  wire u_max_n_14;
  wire u_max_n_16;
  wire u_max_n_7;
  wire u_max_n_8;
  wire u_max_n_9;
  wire u_mul_n_1;
  wire u_mul_n_10;
  wire u_mul_n_11;
  wire u_mul_n_12;
  wire u_mul_n_13;
  wire u_mul_n_14;
  wire u_mul_n_15;
  wire u_mul_n_16;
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
  wire u_mul_n_9;
  wire u_recip_n_24;
  wire u_recip_n_32;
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
  wire u_recip_n_62;
  wire u_recip_n_63;
  wire u_recip_n_64;
  wire u_recip_n_65;
  wire u_recip_n_66;
  wire u_recip_n_67;
  wire u_requant_n_10;
  wire u_requant_n_11;
  wire [3:1]up1_out;
  wire v1;
  wire vld_o;
  wire [7:0]waddr;
  wire [0:0]wr_cnt;
  wire [7:0]wr_cnt0;
  wire \wr_cnt[7]_i_4_n_0 ;
  wire [8:0]wr_data;
  wire wr_first;
  wire wr_first_i_1_n_0;
  wire wr_is_last;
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
  (* SOFT_HLUTNM = "soft_lutpair96" *) 
  LUT4 #(
    .INIT(16'hEAAA)) 
    \FSM_onehot_state[3]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[4] ),
        .I1(\FSM_onehot_state_reg_n_0_[5] ),
        .I2(mode_full_q[1]),
        .I3(mode_full_q[0]),
        .O(\FSM_onehot_state[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair96" *) 
  LUT3 #(
    .INIT(8'h2A)) 
    \FSM_onehot_state[4]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[5] ),
        .I1(mode_full_q[0]),
        .I2(mode_full_q[1]),
        .O(\FSM_onehot_state[4]_i_1_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDSE #(
    .INIT(1'b1)) 
    \FSM_onehot_state_reg[0] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_3 ),
        .D(st_out),
        .Q(p_0_in3_in),
        .S(\g_exp.u_exp_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[1] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_3 ),
        .D(p_0_in2_in),
        .Q(st_out),
        .R(\g_exp.u_exp_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[2] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_3 ),
        .D(recip_start),
        .Q(p_0_in2_in),
        .R(\g_exp.u_exp_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[3] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_3 ),
        .D(\FSM_onehot_state[3]_i_1_n_0 ),
        .Q(recip_start),
        .R(\g_exp.u_exp_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[4] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_3 ),
        .D(\FSM_onehot_state[4]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[4] ),
        .R(\g_exp.u_exp_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[5] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_3 ),
        .D(p_0_in14_in),
        .Q(\FSM_onehot_state_reg_n_0_[5] ),
        .R(\g_exp.u_exp_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_RECIP:0000100,S_OUT:0000010,S_EXP:0010000,S_SUM:0001000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[6] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_3 ),
        .D(p_0_in3_in),
        .Q(p_0_in14_in),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \acc_reg[0] 
       (.C(clk),
        .CE(acc),
        .D(\g_online.u_on_n_24 ),
        .Q(\acc_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \acc_reg[10] 
       (.C(clk),
        .CE(acc),
        .D(\g_online.u_on_n_14 ),
        .Q(\acc_reg_n_0_[10] ),
        .R(1'b0));
  FDRE \acc_reg[11] 
       (.C(clk),
        .CE(acc),
        .D(\g_online.u_on_n_13 ),
        .Q(\acc_reg_n_0_[11] ),
        .R(1'b0));
  FDRE \acc_reg[12] 
       (.C(clk),
        .CE(acc),
        .D(\g_online.u_on_n_12 ),
        .Q(\acc_reg_n_0_[12] ),
        .R(1'b0));
  FDRE \acc_reg[13] 
       (.C(clk),
        .CE(acc),
        .D(\g_online.u_on_n_11 ),
        .Q(\acc_reg_n_0_[13] ),
        .R(1'b0));
  FDRE \acc_reg[14] 
       (.C(clk),
        .CE(acc),
        .D(\g_online.u_on_n_10 ),
        .Q(\acc_reg_n_0_[14] ),
        .R(1'b0));
  FDRE \acc_reg[15] 
       (.C(clk),
        .CE(acc),
        .D(\g_online.u_on_n_9 ),
        .Q(\acc_reg_n_0_[15] ),
        .R(1'b0));
  FDRE \acc_reg[16] 
       (.C(clk),
        .CE(acc),
        .D(\g_online.u_on_n_8 ),
        .Q(\acc_reg_n_0_[16] ),
        .R(1'b0));
  FDRE \acc_reg[17] 
       (.C(clk),
        .CE(acc),
        .D(\g_online.u_on_n_7 ),
        .Q(sel0[1]),
        .R(1'b0));
  FDRE \acc_reg[18] 
       (.C(clk),
        .CE(acc),
        .D(\g_online.u_on_n_6 ),
        .Q(sel0[2]),
        .R(1'b0));
  FDRE \acc_reg[19] 
       (.C(clk),
        .CE(acc),
        .D(\g_online.u_on_n_5 ),
        .Q(sel0[3]),
        .R(1'b0));
  FDRE \acc_reg[1] 
       (.C(clk),
        .CE(acc),
        .D(\g_online.u_on_n_23 ),
        .Q(\acc_reg_n_0_[1] ),
        .R(1'b0));
  FDRE \acc_reg[20] 
       (.C(clk),
        .CE(acc),
        .D(\g_online.u_on_n_4 ),
        .Q(sel0[4]),
        .R(1'b0));
  FDRE \acc_reg[21] 
       (.C(clk),
        .CE(acc),
        .D(\g_online.u_on_n_3 ),
        .Q(sel0[5]),
        .R(1'b0));
  FDRE \acc_reg[22] 
       (.C(clk),
        .CE(acc),
        .D(\g_online.u_on_n_2 ),
        .Q(sel0[6]),
        .R(1'b0));
  FDRE \acc_reg[23] 
       (.C(clk),
        .CE(acc),
        .D(\g_online.u_on_n_1 ),
        .Q(sel0[7]),
        .R(1'b0));
  FDRE \acc_reg[24] 
       (.C(clk),
        .CE(acc),
        .D(\g_online.u_on_n_0 ),
        .Q(sel0[8]),
        .R(1'b0));
  FDRE \acc_reg[2] 
       (.C(clk),
        .CE(acc),
        .D(\g_online.u_on_n_22 ),
        .Q(\acc_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \acc_reg[3] 
       (.C(clk),
        .CE(acc),
        .D(\g_online.u_on_n_21 ),
        .Q(\acc_reg_n_0_[3] ),
        .R(1'b0));
  FDRE \acc_reg[4] 
       (.C(clk),
        .CE(acc),
        .D(\g_online.u_on_n_20 ),
        .Q(\acc_reg_n_0_[4] ),
        .R(1'b0));
  FDRE \acc_reg[5] 
       (.C(clk),
        .CE(acc),
        .D(\g_online.u_on_n_19 ),
        .Q(\acc_reg_n_0_[5] ),
        .R(1'b0));
  FDRE \acc_reg[6] 
       (.C(clk),
        .CE(acc),
        .D(\g_online.u_on_n_18 ),
        .Q(\acc_reg_n_0_[6] ),
        .R(1'b0));
  FDRE \acc_reg[7] 
       (.C(clk),
        .CE(acc),
        .D(\g_online.u_on_n_17 ),
        .Q(\acc_reg_n_0_[7] ),
        .R(1'b0));
  FDRE \acc_reg[8] 
       (.C(clk),
        .CE(acc),
        .D(\g_online.u_on_n_16 ),
        .Q(\acc_reg_n_0_[8] ),
        .R(1'b0));
  FDRE \acc_reg[9] 
       (.C(clk),
        .CE(acc),
        .D(\g_online.u_on_n_15 ),
        .Q(\acc_reg_n_0_[9] ),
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
        .CE(u_fifo_n_2),
        .D(\credit[0]_i_1_n_0 ),
        .Q(\credit_reg_n_0_[0] ),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \credit_reg[1] 
       (.C(clk),
        .CE(u_fifo_n_2),
        .D(u_fifo_n_7),
        .Q(\credit_reg_n_0_[1] ),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \credit_reg[2] 
       (.C(clk),
        .CE(u_fifo_n_2),
        .D(u_fifo_n_6),
        .Q(\credit_reg_n_0_[2] ),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \credit_reg[3] 
       (.C(clk),
        .CE(u_fifo_n_2),
        .D(u_fifo_n_5),
        .Q(\credit_reg_n_0_[3] ),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \credit_reg[4] 
       (.C(clk),
        .CE(u_fifo_n_2),
        .D(u_fifo_n_4),
        .Q(\credit_reg_n_0_[4] ),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \credit_reg[5] 
       (.C(clk),
        .CE(u_fifo_n_2),
        .D(u_fifo_n_3),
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
  (* \PinAttr:I2:HOLD_DETOUR  = "234" *) 
  LUT6 #(
    .INIT(64'h3D557D553C002800)) 
    err_tlast_i_1
       (.I0(u_fifo_n_1),
        .I1(s_axis_tlast),
        .I2(wr_is_last),
        .I3(p_0_in14_in),
        .I4(s_axis_tvalid),
        .I5(err_tlast),
        .O(err_tlast_i_1_n_0));
  FDRE err_tlast_reg
       (.C(clk),
        .CE(1'b1),
        .D(err_tlast_i_1_n_0),
        .Q(err_tlast),
        .R(\g_exp.u_exp_n_0 ));
  softmax_exp_unit \g_exp.u_exp 
       (.B(mul_b[16:0]),
        .CO(\g_exp.u_exp_n_1 ),
        .D(d),
        .DI(u_in_buf_n_3),
        .E(\g_exp.u_exp_n_3 ),
        .\FSM_onehot_state_reg[0] (u_recip_n_32),
        .\FSM_onehot_state_reg[0]_0 (u_fifo_n_1),
        .\FSM_onehot_state_reg[0]_1 (\g_online.u_on_n_25 ),
        .\FSM_onehot_state_reg[5] (acc),
        .O(\g_exp.u_exp_n_2 ),
        .Q(rdata),
        .S({u_in_buf_n_20,u_in_buf_n_21,u_in_buf_n_22,u_in_buf_n_23}),
        .\acc_reg[24] ({sel0,\acc_reg_n_0_[16] ,\acc_reg_n_0_[15] ,\acc_reg_n_0_[14] ,\acc_reg_n_0_[13] ,\acc_reg_n_0_[12] ,\acc_reg_n_0_[11] ,\acc_reg_n_0_[10] ,\acc_reg_n_0_[9] ,\acc_reg_n_0_[8] ,\acc_reg_n_0_[7] ,\acc_reg_n_0_[6] ,\acc_reg_n_0_[5] ,\acc_reg_n_0_[4] ,\acc_reg_n_0_[3] ,\acc_reg_n_0_[2] ,\acc_reg_n_0_[1] ,\acc_reg_n_0_[0] }),
        .\b1_reg[16] ({u_recip_n_49,u_recip_n_50,u_recip_n_51,u_recip_n_52,u_recip_n_53,u_recip_n_54,u_recip_n_55,u_recip_n_56,u_recip_n_57,u_recip_n_58,u_recip_n_59,u_recip_n_60,u_recip_n_61,u_recip_n_62,u_recip_n_63,u_recip_n_64,u_recip_n_65}),
        .clk(clk),
        .\g_on.k1_reg[4]_0 ({\g_on.kdiff [4],u_in_buf_n_12,u_in_buf_n_13,u_in_buf_n_14,\g_on.kdiff [0]}),
        .in21(in21),
        .l1(l1),
        .\ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r (\g_exp.u_exp_n_51 ),
        .\ml_reg[3] (\ml_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r_n_0 ),
        .mv0(mv0),
        .\mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r (\g_exp.u_exp_n_50 ),
        .\mv_reg[3] (\mv_reg[2]_g_exp.u_exp_g_iexp.u_iexp_last_3_reg_r_n_0 ),
        .\n_last_reg[0] ({p_0_in14_in,\FSM_onehot_state_reg_n_0_[5] ,\FSM_onehot_state_reg_n_0_[4] ,st_out}),
        .p_2_out(p_2_out),
        .rst_n(rst_n),
        .rst_n_0(\g_exp.u_exp_n_0 ),
        .s_axis_tlast(s_axis_tlast),
        .s_axis_tvalid(s_axis_tvalid),
        .s_axis_tvalid_0(n_last),
        .\t_a_reg[5] (h_q),
        .\u_reg[11] ({u_in_buf_n_16,u_in_buf_n_17,u_in_buf_n_18,u_in_buf_n_19}),
        .\u_reg[12] (\g_sub.u_sub/u0 ),
        .v1(v1),
        .vld_a_reg(mode_full_q),
        .wr_is_last(wr_is_last),
        .zero_reg(u_in_buf_n_0));
  softmax_online_acc \g_online.u_on 
       (.D({\g_online.u_on_n_0 ,\g_online.u_on_n_1 ,\g_online.u_on_n_2 ,\g_online.u_on_n_3 ,\g_online.u_on_n_4 ,\g_online.u_on_n_5 ,\g_online.u_on_n_6 ,\g_online.u_on_n_7 ,\g_online.u_on_n_8 ,\g_online.u_on_n_9 ,\g_online.u_on_n_10 ,\g_online.u_on_n_11 ,\g_online.u_on_n_12 ,\g_online.u_on_n_13 ,\g_online.u_on_n_14 ,\g_online.u_on_n_15 ,\g_online.u_on_n_16 ,\g_online.u_on_n_17 ,\g_online.u_on_n_18 ,\g_online.u_on_n_19 ,\g_online.u_on_n_20 ,\g_online.u_on_n_21 ,\g_online.u_on_n_22 ,\g_online.u_on_n_23 ,\g_online.u_on_n_24 }),
        .\FSM_onehot_state_reg[0] (u_recip_n_24),
        .\FSM_onehot_state_reg[0]_0 (u_fifo_n_8),
        .\FSM_onehot_state_reg[3] (\g_online.u_on_n_25 ),
        .Q(mode_full_q),
        .SR(ds_a),
        .clk(clk),
        .\ds_a_reg[4]_0 ({u_max_n_14,up1_out[3],u_max_n_16,up1_out[1],dn0_out[0]}),
        .in21(in21),
        .\k_a_reg[4]_0 (k_a),
        .\k_a_reg[4]_1 ({u_max_n_10,dn0_out[3:2],u_max_n_13}),
        .\lo_a_reg[0]_0 ({p_0_in14_in,\FSM_onehot_state_reg_n_0_[5] ,recip_start}),
        .s_axis_tdata(s_axis_tdata[2:0]),
        .s_axis_tvalid(s_axis_tvalid),
        .v_b_reg_0(\g_exp.u_exp_n_0 ),
        .wr_first(wr_first));
  FDRE \h_q_reg[0] 
       (.C(clk),
        .CE(u_fifo_n_1),
        .D(cfg_h[0]),
        .Q(h_q[0]),
        .R(1'b0));
  FDRE \h_q_reg[1] 
       (.C(clk),
        .CE(u_fifo_n_1),
        .D(cfg_h[1]),
        .Q(h_q[1]),
        .R(1'b0));
  FDRE iss_run_reg
       (.C(clk),
        .CE(1'b1),
        .D(u_recip_n_67),
        .Q(iss_run_reg_n_0),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \iters_q_reg[0] 
       (.C(clk),
        .CE(u_fifo_n_1),
        .D(cfg_iters[0]),
        .Q(iters_q[0]),
        .R(1'b0));
  FDRE \iters_q_reg[1] 
       (.C(clk),
        .CE(u_fifo_n_1),
        .D(cfg_iters[1]),
        .Q(iters_q[1]),
        .R(1'b0));
  FDRE \iters_q_reg[2] 
       (.C(clk),
        .CE(u_fifo_n_1),
        .D(cfg_iters[2]),
        .Q(iters_q[2]),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h88880080)) 
    l1_i_1
       (.I0(rd_is_last_reg_n_0),
        .I1(iss_run_reg_n_0),
        .I2(st_out),
        .I3(credit_reg),
        .I4(\FSM_onehot_state_reg_n_0_[4] ),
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
        .D(\g_exp.u_exp_n_51 ),
        .Q(ml),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \mode_full_q_reg[0] 
       (.C(clk),
        .CE(u_fifo_n_1),
        .D(cfg_mode[0]),
        .Q(mode_full_q[0]),
        .R(1'b0));
  FDRE \mode_full_q_reg[1] 
       (.C(clk),
        .CE(u_fifo_n_1),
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
        .D(\g_exp.u_exp_n_50 ),
        .Q(mv),
        .R(\g_exp.u_exp_n_0 ));
  LUT5 #(
    .INIT(32'hFBAAFFFB)) 
    \n_last_cfg[0]_i_1 
       (.I0(cfg_N[9]),
        .I1(\n_last_cfg[7]_i_2_n_0 ),
        .I2(cfg_N[7]),
        .I3(cfg_N[8]),
        .I4(cfg_N[0]),
        .O(n_last_c[0]));
  LUT6 #(
    .INIT(64'hFFFFFF99FF9FFF09)) 
    \n_last_cfg[1]_i_1 
       (.I0(cfg_N[1]),
        .I1(cfg_N[0]),
        .I2(\n_last_cfg[7]_i_2_n_0 ),
        .I3(cfg_N[9]),
        .I4(cfg_N[8]),
        .I5(cfg_N[7]),
        .O(n_last_c[1]));
  LUT6 #(
    .INIT(64'hFFFFF6FFF6F6F0F6)) 
    \n_last_cfg[2]_i_1 
       (.I0(cfg_N[2]),
        .I1(\n_last_cfg[2]_i_2_n_0 ),
        .I2(cfg_N[9]),
        .I3(\n_last_cfg[7]_i_2_n_0 ),
        .I4(cfg_N[7]),
        .I5(cfg_N[8]),
        .O(n_last_c[2]));
  LUT2 #(
    .INIT(4'h1)) 
    \n_last_cfg[2]_i_2 
       (.I0(cfg_N[1]),
        .I1(cfg_N[0]),
        .O(\n_last_cfg[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA2A2A2A2A2A2A22A)) 
    \n_last_cfg[3]_i_1 
       (.I0(\n_last_cfg[3]_i_2_n_0 ),
        .I1(\n_last_cfg[3]_i_3_n_0 ),
        .I2(cfg_N[3]),
        .I3(cfg_N[1]),
        .I4(cfg_N[0]),
        .I5(cfg_N[2]),
        .O(n_last_c[3]));
  LUT4 #(
    .INIT(16'hFEFF)) 
    \n_last_cfg[3]_i_2 
       (.I0(cfg_N[7]),
        .I1(cfg_N[8]),
        .I2(cfg_N[9]),
        .I3(\n_last_cfg[7]_i_2_n_0 ),
        .O(\n_last_cfg[3]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h0455)) 
    \n_last_cfg[3]_i_3 
       (.I0(cfg_N[9]),
        .I1(\n_last_cfg[7]_i_2_n_0 ),
        .I2(cfg_N[7]),
        .I3(cfg_N[8]),
        .O(\n_last_cfg[3]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFFEFEECE)) 
    \n_last_cfg[4]_i_1 
       (.I0(\n_last_cfg[4]_i_2_n_0 ),
        .I1(cfg_N[9]),
        .I2(\n_last_cfg[7]_i_2_n_0 ),
        .I3(cfg_N[7]),
        .I4(cfg_N[8]),
        .O(n_last_c[4]));
  LUT5 #(
    .INIT(32'hAAAAAAA9)) 
    \n_last_cfg[4]_i_2 
       (.I0(cfg_N[4]),
        .I1(cfg_N[2]),
        .I2(cfg_N[0]),
        .I3(cfg_N[1]),
        .I4(cfg_N[3]),
        .O(\n_last_cfg[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFF9F9F9F8)) 
    \n_last_cfg[5]_i_1 
       (.I0(cfg_N[5]),
        .I1(\n_last_cfg[5]_i_2_n_0 ),
        .I2(cfg_N[9]),
        .I3(cfg_N[6]),
        .I4(cfg_N[7]),
        .I5(cfg_N[8]),
        .O(n_last_c[5]));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \n_last_cfg[5]_i_2 
       (.I0(cfg_N[1]),
        .I1(cfg_N[0]),
        .I2(cfg_N[2]),
        .I3(cfg_N[3]),
        .I4(cfg_N[4]),
        .O(\n_last_cfg[5]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFCFEC)) 
    \n_last_cfg[6]_i_1 
       (.I0(cfg_N[7]),
        .I1(cfg_N[9]),
        .I2(\n_last_cfg[6]_i_2_n_0 ),
        .I3(cfg_N[6]),
        .I4(cfg_N[8]),
        .O(n_last_c[6]));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \n_last_cfg[6]_i_2 
       (.I0(cfg_N[5]),
        .I1(cfg_N[4]),
        .I2(cfg_N[3]),
        .I3(cfg_N[2]),
        .I4(cfg_N[0]),
        .I5(cfg_N[1]),
        .O(\n_last_cfg[6]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hFFF4)) 
    \n_last_cfg[7]_i_1 
       (.I0(\n_last_cfg[7]_i_2_n_0 ),
        .I1(cfg_N[7]),
        .I2(cfg_N[9]),
        .I3(cfg_N[8]),
        .O(\n_last_cfg[7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000001)) 
    \n_last_cfg[7]_i_2 
       (.I0(\n_last_cfg[7]_i_3_n_0 ),
        .I1(cfg_N[3]),
        .I2(cfg_N[4]),
        .I3(cfg_N[5]),
        .I4(cfg_N[6]),
        .O(\n_last_cfg[7]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hFE)) 
    \n_last_cfg[7]_i_3 
       (.I0(cfg_N[2]),
        .I1(cfg_N[0]),
        .I2(cfg_N[1]),
        .O(\n_last_cfg[7]_i_3_n_0 ));
  FDRE \n_last_cfg_reg[0] 
       (.C(clk),
        .CE(u_fifo_n_1),
        .D(n_last_c[0]),
        .Q(n_last_cfg[0]),
        .R(1'b0));
  FDRE \n_last_cfg_reg[1] 
       (.C(clk),
        .CE(u_fifo_n_1),
        .D(n_last_c[1]),
        .Q(n_last_cfg[1]),
        .R(1'b0));
  FDRE \n_last_cfg_reg[2] 
       (.C(clk),
        .CE(u_fifo_n_1),
        .D(n_last_c[2]),
        .Q(n_last_cfg[2]),
        .R(1'b0));
  FDRE \n_last_cfg_reg[3] 
       (.C(clk),
        .CE(u_fifo_n_1),
        .D(n_last_c[3]),
        .Q(n_last_cfg[3]),
        .R(1'b0));
  FDRE \n_last_cfg_reg[4] 
       (.C(clk),
        .CE(u_fifo_n_1),
        .D(n_last_c[4]),
        .Q(n_last_cfg[4]),
        .R(1'b0));
  FDRE \n_last_cfg_reg[5] 
       (.C(clk),
        .CE(u_fifo_n_1),
        .D(n_last_c[5]),
        .Q(n_last_cfg[5]),
        .R(1'b0));
  FDRE \n_last_cfg_reg[6] 
       (.C(clk),
        .CE(u_fifo_n_1),
        .D(n_last_c[6]),
        .Q(n_last_cfg[6]),
        .R(1'b0));
  FDRE \n_last_cfg_reg[7] 
       (.C(clk),
        .CE(u_fifo_n_1),
        .D(\n_last_cfg[7]_i_1_n_0 ),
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
  (* SOFT_HLUTNM = "soft_lutpair98" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \rd_cnt[0]_i_1 
       (.I0(raddr[0]),
        .O(rd_cnt0__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair98" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rd_cnt[1]_i_1 
       (.I0(raddr[0]),
        .I1(raddr[1]),
        .O(rd_cnt0__0[1]));
  FDRE \rd_cnt_reg[0] 
       (.C(clk),
        .CE(issue),
        .D(rd_cnt0__0[0]),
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
        .D(rd_cnt0__0[2]),
        .Q(raddr[2]),
        .R(rd_cnt));
  FDRE \rd_cnt_reg[3] 
       (.C(clk),
        .CE(issue),
        .D(rd_cnt0__0[3]),
        .Q(raddr[3]),
        .R(rd_cnt));
  FDRE \rd_cnt_reg[4] 
       (.C(clk),
        .CE(issue),
        .D(rd_cnt0__0[4]),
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
        .D(u_recip_n_66),
        .Q(rd_is_last_reg_n_0),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hF2F2F202FEFEF202)) 
    s_tready_r_i_1
       (.I0(s_tready_r_reg_rep__0_n_0),
        .I1(p_0_in14_in),
        .I2(p_0_in3_in),
        .I3(start),
        .I4(s_tready_r_reg_rep_n_0),
        .I5(n_last),
        .O(s_tready_r_i_1_n_0));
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
       (.D({u_fifo_n_3,u_fifo_n_4,u_fifo_n_5,u_fifo_n_6,u_fifo_n_7}),
        .E(u_fifo_n_2),
        .Q({\FSM_onehot_state_reg_n_0_[4] ,st_out,p_0_in3_in}),
        .busy(busy),
        .clk(clk),
        .\credit_reg[0] (iss_run_reg_n_0),
        .\credit_reg[0]_0 ({credit_reg,\credit_reg_n_0_[4] ,\credit_reg_n_0_[3] ,\credit_reg_n_0_[2] ,\credit_reg_n_0_[1] ,\credit_reg_n_0_[0] }),
        .done(done),
        .dout({m_axis_tlast,m_axis_tdata}),
        .\dout_reg[8]_0 (u_fifo_n_18),
        .\dout_reg[8]_1 (u_fifo_n_19),
        .dout_vld_reg_0(m_axis_tvalid),
        .dout_vld_reg_1(\g_exp.u_exp_n_0 ),
        .m_axis_tready(m_axis_tready),
        .m_axis_tready_0(u_fifo_n_8),
        .start(start),
        .start_0(u_fifo_n_1),
        .wr_data(wr_data),
        .\wr_ptr_reg[5]_0 (vld_o));
  softmax_in_buf u_in_buf
       (.CO(\g_exp.u_exp_n_1 ),
        .DI(u_in_buf_n_3),
        .E(issue),
        .O(\g_exp.u_exp_n_2 ),
        .Q({p_0_in14_in,\FSM_onehot_state_reg_n_0_[4] ,st_out}),
        .S({u_in_buf_n_20,u_in_buf_n_21,u_in_buf_n_22,u_in_buf_n_23}),
        .clk(clk),
        .\g_on.k1_reg[4] ({m_old,u_max_n_7,u_max_n_8,u_max_n_9}),
        .\max_q_reg[7] ({\g_on.kdiff [4],u_in_buf_n_12,u_in_buf_n_13,u_in_buf_n_14,\g_on.kdiff [0]}),
        .mem_reg_192_255_3_5_0(waddr),
        .\rdata_reg[0]_0 (raddr),
        .\rdata_reg[6]_0 (u_in_buf_n_0),
        .\rdata_reg[6]_1 (\g_sub.u_sub/u0 ),
        .\rdata_reg[6]_2 (rdata),
        .\rdata_reg[7]_0 ({u_in_buf_n_16,u_in_buf_n_17,u_in_buf_n_18,u_in_buf_n_19}),
        .\rdata_reg[7]_1 (u_in_buf_n_24),
        .\rdata_reg[7]_2 (iss_run_reg_n_0),
        .\rdata_reg[7]_3 (credit_reg),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tvalid(s_axis_tvalid));
  softmax_max u_max
       (.D(d),
        .\FSM_onehot_state_reg[6] (k_a),
        .Q(p_0_in14_in),
        .SR(ds_a),
        .clk(clk),
        .\k_a_reg[4] (mode_full_q),
        .\max_q_reg[7]_0 ({m_old,u_max_n_7,u_max_n_8,u_max_n_9}),
        .\n_reg[12] (u_in_buf_n_24),
        .\n_reg[12]_0 (rdata),
        .s_axis_tdata(s_axis_tdata),
        .\s_axis_tdata[7] ({u_max_n_10,dn0_out[3:2],u_max_n_13}),
        .\s_axis_tdata[7]_0 ({u_max_n_14,up1_out[3],u_max_n_16,up1_out[1],dn0_out[0]}),
        .s_axis_tvalid(s_axis_tvalid),
        .wr_first(wr_first));
  softmax_mul25 u_mul
       (.E(mv),
        .P({u_mul_n_1,u_mul_n_2,u_mul_n_3,u_mul_n_4,u_mul_n_5,u_mul_n_6,u_mul_n_7,u_mul_n_8,u_mul_n_9,u_mul_n_10,u_mul_n_11,u_mul_n_12,u_mul_n_13,u_mul_n_14,u_mul_n_15,u_mul_n_16,u_mul_n_17,u_mul_n_18,u_mul_n_19,u_mul_n_20,u_mul_n_21,u_mul_n_22,u_mul_n_23,u_mul_n_24}),
        .Q(st_out),
        .SS(sat0),
        .\c1_reg[24]_0 ({u_recip_n_41,u_recip_n_42,u_recip_n_43,u_recip_n_44,u_recip_n_45,u_recip_n_46,u_recip_n_47,u_recip_n_48}),
        .clk(clk),
        .in6(in6),
        .mul_b(mul_b),
        .out(rm),
        .p_lo_d(p_lo_d));
  softmax_recip u_recip
       (.D(rd_cnt0__0[7:2]),
        .\FSM_onehot_state[6]_i_5 (mode_full_q),
        .\FSM_onehot_state_reg[2] (u_recip_n_32),
        .\FSM_onehot_state_reg[4] (u_recip_n_67),
        .\FSM_sequential_st_reg[2]_0 (\g_exp.u_exp_n_0 ),
        .P({u_mul_n_1,u_mul_n_2,u_mul_n_3,u_mul_n_4,u_mul_n_5,u_mul_n_6,u_mul_n_7,u_mul_n_8,u_mul_n_9,u_mul_n_10,u_mul_n_11,u_mul_n_12,u_mul_n_13,u_mul_n_14,u_mul_n_15,u_mul_n_16,u_mul_n_17,u_mul_n_18,u_mul_n_19,u_mul_n_20,u_mul_n_21,u_mul_n_22,u_mul_n_23,u_mul_n_24}),
        .Q({\FSM_onehot_state_reg_n_0_[5] ,\FSM_onehot_state_reg_n_0_[4] ,recip_start,p_0_in2_in,st_out}),
        .SR(rd_cnt),
        .clk(clk),
        .in6(in6),
        .iss_run_reg(credit_reg),
        .iss_run_reg_0(iss_run_reg_n_0),
        .\it_cnt_reg[2]_0 (iters_q),
        .\mode_full_q_reg[1] (u_recip_n_24),
        .mul_b(mul_b[24:17]),
        .\mul_b_reg[24]_0 ({u_recip_n_41,u_recip_n_42,u_recip_n_43,u_recip_n_44,u_recip_n_45,u_recip_n_46,u_recip_n_47,u_recip_n_48,u_recip_n_49,u_recip_n_50,u_recip_n_51,u_recip_n_52,u_recip_n_53,u_recip_n_54,u_recip_n_55,u_recip_n_56,u_recip_n_57,u_recip_n_58,u_recip_n_59,u_recip_n_60,u_recip_n_61,u_recip_n_62,u_recip_n_63,u_recip_n_64,u_recip_n_65}),
        .out(rm),
        .p_lo_d(p_lo_d),
        .\rd_cnt_reg[7] (raddr),
        .rd_is_last_reg(u_recip_n_66),
        .rd_is_last_reg_0({\n_last_reg_n_0_[7] ,\n_last_reg_n_0_[6] ,\n_last_reg_n_0_[5] ,\n_last_reg_n_0_[4] ,\n_last_reg_n_0_[3] ,\n_last_reg_n_0_[2] ,\n_last_reg_n_0_[1] ,\n_last_reg_n_0_[0] }),
        .rd_is_last_reg_1(rd_is_last_reg_n_0),
        .\s_q_reg[24]_0 ({sel0,\acc_reg_n_0_[16] ,\acc_reg_n_0_[15] ,\acc_reg_n_0_[14] ,\acc_reg_n_0_[13] ,\acc_reg_n_0_[12] ,\acc_reg_n_0_[11] ,\acc_reg_n_0_[10] ,\acc_reg_n_0_[9] ,\acc_reg_n_0_[8] ,\acc_reg_n_0_[7] ,\acc_reg_n_0_[6] ,\acc_reg_n_0_[5] ,\acc_reg_n_0_[4] ,\acc_reg_n_0_[3] ,\acc_reg_n_0_[2] ,\acc_reg_n_0_[1] ,\acc_reg_n_0_[0] }));
  softmax_requant u_requant
       (.D({u_mul_n_9,u_mul_n_10,u_mul_n_11,u_mul_n_12,u_mul_n_13,u_mul_n_14,u_mul_n_15,u_mul_n_16}),
        .E(mv),
        .Q({p_0_in14_in,\FSM_onehot_state_reg_n_0_[5] ,\FSM_onehot_state_reg_n_0_[4] ,recip_start,p_0_in2_in,st_out,p_0_in3_in}),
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
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \wr_cnt[0]_i_1 
       (.I0(waddr[0]),
        .O(wr_cnt0[0]));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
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
    .INIT(16'h7000)) 
    \wr_cnt[7]_i_1 
       (.I0(s_axis_tvalid),
        .I1(p_0_in14_in),
        .I2(p_0_in3_in),
        .I3(start),
        .O(wr_cnt));
  LUT2 #(
    .INIT(4'h8)) 
    \wr_cnt[7]_i_2 
       (.I0(s_axis_tvalid),
        .I1(p_0_in14_in),
        .O(in_valid));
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
        .CE(in_valid),
        .D(wr_cnt0[0]),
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
        .D(wr_cnt0[2]),
        .Q(waddr[2]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[3] 
       (.C(clk),
        .CE(in_valid),
        .D(wr_cnt0[3]),
        .Q(waddr[3]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[4] 
       (.C(clk),
        .CE(in_valid),
        .D(wr_cnt0[4]),
        .Q(waddr[4]),
        .R(wr_cnt));
  FDRE \wr_cnt_reg[5] 
       (.C(clk),
        .CE(in_valid),
        .D(wr_cnt0[5]),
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
        .I3(p_0_in14_in),
        .I4(s_axis_tvalid),
        .O(wr_first_i_1_n_0));
  FDRE wr_first_reg
       (.C(clk),
        .CE(1'b1),
        .D(wr_first_i_1_n_0),
        .Q(wr_first),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h44FF4F4F44004F4F)) 
    wr_is_last_i_1
       (.I0(wr_is_last_i_2_n_0),
        .I1(wr_is_last_i_3_n_0),
        .I2(wr_is_last_i_4_n_0),
        .I3(u_fifo_n_1),
        .I4(wr_is_last_i_5_n_0),
        .I5(wr_is_last),
        .O(wr_is_last_i_1_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFB)) 
    wr_is_last_i_2
       (.I0(n_last_c[6]),
        .I1(wr_is_last_i_5_n_0),
        .I2(\n_last_cfg[7]_i_1_n_0 ),
        .I3(n_last_c[5]),
        .I4(n_last_c[4]),
        .I5(n_last_c[2]),
        .O(wr_is_last_i_2_n_0));
  LUT5 #(
    .INIT(32'h33337333)) 
    wr_is_last_i_3
       (.I0(cfg_N[3]),
        .I1(\n_last_cfg[3]_i_2_n_0 ),
        .I2(\n_last_cfg[3]_i_3_n_0 ),
        .I3(cfg_N[0]),
        .I4(cfg_N[1]),
        .O(wr_is_last_i_3_n_0));
  LUT5 #(
    .INIT(32'hFFFFFFBE)) 
    wr_is_last_i_4
       (.I0(wr_is_last_i_6_n_0),
        .I1(wr_cnt0[3]),
        .I2(n_last_cfg[3]),
        .I3(wr_is_last_i_7_n_0),
        .I4(wr_is_last_i_8_n_0),
        .O(wr_is_last_i_4_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    wr_is_last_i_5
       (.I0(p_0_in14_in),
        .I1(s_axis_tvalid),
        .O(wr_is_last_i_5_n_0));
  LUT6 #(
    .INIT(64'hFFFFDEB77BDEFFFF)) 
    wr_is_last_i_6
       (.I0(n_last_cfg[2]),
        .I1(waddr[1]),
        .I2(waddr[2]),
        .I3(n_last_cfg[1]),
        .I4(n_last_cfg[0]),
        .I5(waddr[0]),
        .O(wr_is_last_i_6_n_0));
  LUT5 #(
    .INIT(32'hE77BBDDE)) 
    wr_is_last_i_7
       (.I0(n_last_cfg[4]),
        .I1(waddr[5]),
        .I2(wr_is_last_i_9_n_0),
        .I3(waddr[4]),
        .I4(n_last_cfg[5]),
        .O(wr_is_last_i_7_n_0));
  LUT5 #(
    .INIT(32'hE77BBDDE)) 
    wr_is_last_i_8
       (.I0(n_last_cfg[6]),
        .I1(waddr[7]),
        .I2(\wr_cnt[7]_i_4_n_0 ),
        .I3(waddr[6]),
        .I4(n_last_cfg[7]),
        .O(wr_is_last_i_8_n_0));
  LUT4 #(
    .INIT(16'h8000)) 
    wr_is_last_i_9
       (.I0(waddr[3]),
        .I1(waddr[0]),
        .I2(waddr[1]),
        .I3(waddr[2]),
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
