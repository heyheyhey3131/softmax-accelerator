// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Mon Dec  7 15:01:56 2026
// Host        : luwenyuan running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               E:/AntigravityOutputs/rtl_projects/softmax_proj_combined/syn/pla_h0p5_nodsp/softmax_top_funcsim.v
// Design      : softmax_top
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module softmax_exp_pla
   (rst_n_0,
    zero_a,
    last_o_reg_0,
    acc0,
    p_2_out,
    mv0,
    mul_b,
    \e_q_reg[3]_0 ,
    \e_q_reg[7]_0 ,
    \e_q_reg[11]_0 ,
    \e_q_reg[15]_0 ,
    \e_q_reg[16]_0 ,
    \acc_reg[23] ,
    \acc_reg[24] ,
    \mv_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r ,
    \ml_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r ,
    sc_vld,
    clk,
    zero_a_reg_0,
    last_a0,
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
    \acc_reg[11]_1 ,
    \acc_reg[11]_2 ,
    \acc_reg[15] ,
    \acc_reg[15]_0 ,
    \acc_reg[15]_1 ,
    \acc_reg[15]_2 ,
    acc_reg,
    iss_run,
    \FSM_onehot_state_reg[0] ,
    \FSM_onehot_state_reg[0]_0 ,
    start,
    s_axis_tlast,
    wr_is_last,
    s_axis_tvalid,
    rst_n,
    \b1_reg[16] ,
    sel0,
    \mv_reg[3] ,
    \ml_reg[3] ,
    Q,
    sc_zero,
    idx_a0);
  output rst_n_0;
  output zero_a;
  output [0:0]last_o_reg_0;
  output acc0;
  output [0:0]p_2_out;
  output mv0;
  output [16:0]mul_b;
  output [3:0]\e_q_reg[3]_0 ;
  output [3:0]\e_q_reg[7]_0 ;
  output [3:0]\e_q_reg[11]_0 ;
  output [3:0]\e_q_reg[15]_0 ;
  output [3:0]\e_q_reg[16]_0 ;
  output [3:0]\acc_reg[23] ;
  output [0:0]\acc_reg[24] ;
  output \mv_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r ;
  output \ml_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r ;
  input sc_vld;
  input clk;
  input zero_a_reg_0;
  input last_a0;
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
  input \acc_reg[11]_1 ;
  input \acc_reg[11]_2 ;
  input \acc_reg[15] ;
  input \acc_reg[15]_0 ;
  input \acc_reg[15]_1 ;
  input \acc_reg[15]_2 ;
  input [0:0]acc_reg;
  input iss_run;
  input \FSM_onehot_state_reg[0] ;
  input [4:0]\FSM_onehot_state_reg[0]_0 ;
  input start;
  input s_axis_tlast;
  input wr_is_last;
  input s_axis_tvalid;
  input rst_n;
  input [16:0]\b1_reg[16] ;
  input [7:0]sel0;
  input \mv_reg[3] ;
  input \ml_reg[3] ;
  input [7:0]Q;
  input sc_zero;
  input idx_a0;

  wire [23:8]C;
  wire \FSM_onehot_state[6]_i_3_n_0 ;
  wire \FSM_onehot_state_reg[0] ;
  wire [4:0]\FSM_onehot_state_reg[0]_0 ;
  wire [7:0]Q;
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
  wire [0:0]acc_reg;
  wire \acc_reg[0]_i_2_n_0 ;
  wire \acc_reg[11] ;
  wire \acc_reg[11]_0 ;
  wire \acc_reg[11]_1 ;
  wire \acc_reg[11]_2 ;
  wire \acc_reg[12]_i_1_n_0 ;
  wire \acc_reg[15] ;
  wire \acc_reg[15]_0 ;
  wire \acc_reg[15]_1 ;
  wire \acc_reg[15]_2 ;
  wire \acc_reg[16]_i_1_n_0 ;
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
  (* RTL_KEEP = "true" *) wire [15:0]b_b;
  wire \b_b[15]_i_1_n_0 ;
  wire [15:0]b_c;
  wire clk;
  wire [20:0]d1;
  wire [16:16]e_q;
  wire \e_q[15]_i_1_n_0 ;
  wire \e_q[15]_i_3_n_0 ;
  wire \e_q[15]_i_4_n_0 ;
  wire \e_q[15]_i_5_n_0 ;
  wire \e_q[15]_i_6_n_0 ;
  wire \e_q[16]_i_1_n_0 ;
  wire [3:0]\e_q_reg[11]_0 ;
  wire [3:0]\e_q_reg[15]_0 ;
  wire [3:0]\e_q_reg[16]_0 ;
  wire [3:0]\e_q_reg[3]_0 ;
  wire [3:0]\e_q_reg[7]_0 ;
  wire \e_q_reg_n_0_[0] ;
  wire \e_q_reg_n_0_[10] ;
  wire \e_q_reg_n_0_[11] ;
  wire \e_q_reg_n_0_[12] ;
  wire \e_q_reg_n_0_[13] ;
  wire \e_q_reg_n_0_[14] ;
  wire \e_q_reg_n_0_[15] ;
  wire \e_q_reg_n_0_[16] ;
  wire \e_q_reg_n_0_[1] ;
  wire \e_q_reg_n_0_[2] ;
  wire \e_q_reg_n_0_[3] ;
  wire \e_q_reg_n_0_[4] ;
  wire \e_q_reg_n_0_[5] ;
  wire \e_q_reg_n_0_[6] ;
  wire \e_q_reg_n_0_[7] ;
  wire \e_q_reg_n_0_[8] ;
  wire \e_q_reg_n_0_[9] ;
  wire exp_e_last;
  wire exp_e_vld;
  wire [4:0]idx_a;
  wire idx_a0;
  wire \idx_a[4]_i_1_n_0 ;
  wire iss_run;
  wire last_a0;
  wire last_a_reg_r_n_0;
  wire last_b_reg_r_n_0;
  wire last_c_reg_r_n_0;
  wire last_d_reg_r_n_0;
  wire \last_d_reg_srl4___g_exp.u_exp_g_pla.u_pla_last_d_reg_r_n_0 ;
  wire \last_e_reg_g_exp.u_exp_g_pla.u_pla_last_e_reg_r_n_0 ;
  wire last_e_reg_gate_n_0;
  wire last_e_reg_r_n_0;
  wire [0:0]last_o_reg_0;
  wire [24:5]m_d;
  wire m_d0;
  wire \m_d[11]_i_13_n_0 ;
  wire \m_d[11]_i_14_n_0 ;
  wire \m_d[11]_i_15_n_0 ;
  wire \m_d[11]_i_17_n_0 ;
  wire \m_d[11]_i_18_n_0 ;
  wire \m_d[11]_i_20_n_0 ;
  wire \m_d[11]_i_21_n_0 ;
  wire \m_d[11]_i_22_n_0 ;
  wire \m_d[11]_i_2_n_0 ;
  wire \m_d[11]_i_3_n_0 ;
  wire \m_d[11]_i_4_n_0 ;
  wire \m_d[11]_i_5_n_0 ;
  wire \m_d[11]_i_6_n_0 ;
  wire \m_d[11]_i_7_n_0 ;
  wire \m_d[11]_i_8_n_0 ;
  wire \m_d[11]_i_9_n_0 ;
  wire \m_d[15]_i_13_n_0 ;
  wire \m_d[15]_i_14_n_0 ;
  wire \m_d[15]_i_15_n_0 ;
  wire \m_d[15]_i_16_n_0 ;
  wire \m_d[15]_i_17_n_0 ;
  wire \m_d[15]_i_18_n_0 ;
  wire \m_d[15]_i_19_n_0 ;
  wire \m_d[15]_i_20_n_0 ;
  wire \m_d[15]_i_25_n_0 ;
  wire \m_d[15]_i_26_n_0 ;
  wire \m_d[15]_i_27_n_0 ;
  wire \m_d[15]_i_28_n_0 ;
  wire \m_d[15]_i_2_n_0 ;
  wire \m_d[15]_i_39_n_0 ;
  wire \m_d[15]_i_3_n_0 ;
  wire \m_d[15]_i_4_n_0 ;
  wire \m_d[15]_i_5_n_0 ;
  wire \m_d[15]_i_6_n_0 ;
  wire \m_d[15]_i_7_n_0 ;
  wire \m_d[15]_i_8_n_0 ;
  wire \m_d[15]_i_9_n_0 ;
  wire \m_d[19]_i_13_n_0 ;
  wire \m_d[19]_i_14_n_0 ;
  wire \m_d[19]_i_15_n_0 ;
  wire \m_d[19]_i_16_n_0 ;
  wire \m_d[19]_i_17_n_0 ;
  wire \m_d[19]_i_18_n_0 ;
  wire \m_d[19]_i_19_n_0 ;
  wire \m_d[19]_i_20_n_0 ;
  wire \m_d[19]_i_25_n_0 ;
  wire \m_d[19]_i_26_n_0 ;
  wire \m_d[19]_i_27_n_0 ;
  wire \m_d[19]_i_28_n_0 ;
  wire \m_d[19]_i_2_n_0 ;
  wire \m_d[19]_i_3_n_0 ;
  wire \m_d[19]_i_4_n_0 ;
  wire \m_d[19]_i_5_n_0 ;
  wire \m_d[19]_i_6_n_0 ;
  wire \m_d[19]_i_7_n_0 ;
  wire \m_d[19]_i_8_n_0 ;
  wire \m_d[19]_i_9_n_0 ;
  wire \m_d[23]_i_13_n_0 ;
  wire \m_d[23]_i_14_n_0 ;
  wire \m_d[23]_i_15_n_0 ;
  wire \m_d[23]_i_16_n_0 ;
  wire \m_d[23]_i_17_n_0 ;
  wire \m_d[23]_i_18_n_0 ;
  wire \m_d[23]_i_19_n_0 ;
  wire \m_d[23]_i_20_n_0 ;
  wire \m_d[23]_i_25_n_0 ;
  wire \m_d[23]_i_26_n_0 ;
  wire \m_d[23]_i_27_n_0 ;
  wire \m_d[23]_i_28_n_0 ;
  wire \m_d[23]_i_3_n_0 ;
  wire \m_d[23]_i_4_n_0 ;
  wire \m_d[23]_i_5_n_0 ;
  wire \m_d[23]_i_7_n_0 ;
  wire \m_d[23]_i_8_n_0 ;
  wire \m_d[23]_i_9_n_0 ;
  wire \m_d[24]_i_10_n_0 ;
  wire \m_d[24]_i_12_n_0 ;
  wire \m_d[24]_i_13_n_0 ;
  wire \m_d[24]_i_14_n_0 ;
  wire \m_d[24]_i_16_n_0 ;
  wire \m_d[24]_i_17_n_0 ;
  wire \m_d[24]_i_18_n_0 ;
  wire \m_d[7]_i_2_n_0 ;
  wire \m_d[7]_i_3_n_0 ;
  wire \m_d[7]_i_6_n_0 ;
  wire \m_d[7]_i_7_n_0 ;
  wire \m_d[7]_i_8_n_0 ;
  wire \m_d_reg[11]_i_10_n_0 ;
  wire \m_d_reg[11]_i_10_n_4 ;
  wire \m_d_reg[11]_i_10_n_5 ;
  wire \m_d_reg[11]_i_11_n_0 ;
  wire \m_d_reg[11]_i_11_n_4 ;
  wire \m_d_reg[11]_i_11_n_5 ;
  wire \m_d_reg[11]_i_11_n_6 ;
  wire \m_d_reg[11]_i_12_n_4 ;
  wire \m_d_reg[11]_i_12_n_5 ;
  wire \m_d_reg[11]_i_12_n_6 ;
  wire \m_d_reg[11]_i_1_n_0 ;
  wire \m_d_reg[11]_i_1_n_4 ;
  wire \m_d_reg[11]_i_1_n_5 ;
  wire \m_d_reg[11]_i_1_n_6 ;
  wire \m_d_reg[11]_i_1_n_7 ;
  wire \m_d_reg[15]_i_10_n_0 ;
  wire \m_d_reg[15]_i_10_n_4 ;
  wire \m_d_reg[15]_i_10_n_5 ;
  wire \m_d_reg[15]_i_10_n_6 ;
  wire \m_d_reg[15]_i_10_n_7 ;
  wire \m_d_reg[15]_i_11_n_0 ;
  wire \m_d_reg[15]_i_11_n_4 ;
  wire \m_d_reg[15]_i_11_n_5 ;
  wire \m_d_reg[15]_i_11_n_6 ;
  wire \m_d_reg[15]_i_11_n_7 ;
  wire \m_d_reg[15]_i_12_n_4 ;
  wire \m_d_reg[15]_i_12_n_5 ;
  wire \m_d_reg[15]_i_1_n_0 ;
  wire \m_d_reg[15]_i_1_n_4 ;
  wire \m_d_reg[15]_i_1_n_5 ;
  wire \m_d_reg[15]_i_1_n_6 ;
  wire \m_d_reg[15]_i_1_n_7 ;
  wire \m_d_reg[19]_i_10_n_0 ;
  wire \m_d_reg[19]_i_10_n_4 ;
  wire \m_d_reg[19]_i_10_n_5 ;
  wire \m_d_reg[19]_i_10_n_6 ;
  wire \m_d_reg[19]_i_10_n_7 ;
  wire \m_d_reg[19]_i_11_n_0 ;
  wire \m_d_reg[19]_i_11_n_4 ;
  wire \m_d_reg[19]_i_11_n_5 ;
  wire \m_d_reg[19]_i_11_n_6 ;
  wire \m_d_reg[19]_i_11_n_7 ;
  wire \m_d_reg[19]_i_12_n_4 ;
  wire \m_d_reg[19]_i_12_n_5 ;
  wire \m_d_reg[19]_i_12_n_6 ;
  wire \m_d_reg[19]_i_1_n_0 ;
  wire \m_d_reg[19]_i_1_n_4 ;
  wire \m_d_reg[19]_i_1_n_5 ;
  wire \m_d_reg[19]_i_1_n_6 ;
  wire \m_d_reg[19]_i_1_n_7 ;
  wire \m_d_reg[23]_i_10_n_0 ;
  wire \m_d_reg[23]_i_10_n_4 ;
  wire \m_d_reg[23]_i_10_n_5 ;
  wire \m_d_reg[23]_i_10_n_6 ;
  wire \m_d_reg[23]_i_10_n_7 ;
  wire \m_d_reg[23]_i_11_n_0 ;
  wire \m_d_reg[23]_i_11_n_4 ;
  wire \m_d_reg[23]_i_11_n_5 ;
  wire \m_d_reg[23]_i_11_n_6 ;
  wire \m_d_reg[23]_i_11_n_7 ;
  wire \m_d_reg[23]_i_1_n_0 ;
  wire \m_d_reg[23]_i_1_n_4 ;
  wire \m_d_reg[23]_i_1_n_5 ;
  wire \m_d_reg[23]_i_1_n_6 ;
  wire \m_d_reg[23]_i_1_n_7 ;
  wire \m_d_reg[24]_i_1_n_7 ;
  wire \m_d_reg[24]_i_4_n_6 ;
  wire \m_d_reg[24]_i_4_n_7 ;
  wire \m_d_reg[24]_i_5_n_4 ;
  wire \m_d_reg[24]_i_5_n_5 ;
  wire \m_d_reg[24]_i_5_n_6 ;
  wire \m_d_reg[24]_i_5_n_7 ;
  wire \m_d_reg[7]_i_1_n_0 ;
  wire \m_d_reg[7]_i_1_n_4 ;
  wire \m_d_reg[7]_i_1_n_5 ;
  wire \m_d_reg[7]_i_1_n_6 ;
  wire \ml_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r ;
  wire \ml_reg[3] ;
  wire [16:0]mul_b;
  wire mv0;
  wire \mv_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r ;
  wire \mv_reg[3] ;
  wire [0:0]p_2_out;
  wire rst_n;
  wire rst_n_0;
  wire s_axis_tlast;
  wire s_axis_tvalid;
  wire s_e0;
  wire \s_e[11]_i_3_n_0 ;
  wire \s_e[11]_i_4_n_0 ;
  wire \s_e[11]_i_5_n_0 ;
  wire \s_e[11]_i_6_n_0 ;
  wire \s_e[11]_i_8_n_0 ;
  wire \s_e[15]_i_2_n_0 ;
  wire \s_e[15]_i_3_n_0 ;
  wire \s_e[15]_i_4_n_0 ;
  wire \s_e[15]_i_5_n_0 ;
  wire \s_e[19]_i_2_n_0 ;
  wire \s_e[19]_i_3_n_0 ;
  wire \s_e[19]_i_4_n_0 ;
  wire \s_e[19]_i_5_n_0 ;
  wire \s_e[23]_i_2_n_0 ;
  wire \s_e[23]_i_3_n_0 ;
  wire \s_e[23]_i_4_n_0 ;
  wire \s_e[23]_i_5_n_0 ;
  wire \s_e_reg[11]_i_1_n_0 ;
  wire \s_e_reg[11]_i_1_n_4 ;
  wire \s_e_reg[11]_i_1_n_5 ;
  wire \s_e_reg[11]_i_1_n_6 ;
  wire \s_e_reg[11]_i_1_n_7 ;
  wire \s_e_reg[11]_i_2_n_0 ;
  wire \s_e_reg[15]_i_1_n_0 ;
  wire \s_e_reg[15]_i_1_n_4 ;
  wire \s_e_reg[15]_i_1_n_5 ;
  wire \s_e_reg[15]_i_1_n_6 ;
  wire \s_e_reg[15]_i_1_n_7 ;
  wire \s_e_reg[19]_i_1_n_0 ;
  wire \s_e_reg[19]_i_1_n_4 ;
  wire \s_e_reg[19]_i_1_n_5 ;
  wire \s_e_reg[19]_i_1_n_6 ;
  wire \s_e_reg[19]_i_1_n_7 ;
  wire \s_e_reg[23]_i_1_n_0 ;
  wire \s_e_reg[23]_i_1_n_4 ;
  wire \s_e_reg[23]_i_1_n_5 ;
  wire \s_e_reg[23]_i_1_n_6 ;
  wire \s_e_reg[23]_i_1_n_7 ;
  wire \s_e_reg[25]_i_2_n_6 ;
  wire \s_e_reg[25]_i_2_n_7 ;
  wire \s_e_reg_n_0_[10] ;
  wire \s_e_reg_n_0_[11] ;
  wire \s_e_reg_n_0_[12] ;
  wire \s_e_reg_n_0_[13] ;
  wire \s_e_reg_n_0_[14] ;
  wire \s_e_reg_n_0_[15] ;
  wire \s_e_reg_n_0_[16] ;
  wire \s_e_reg_n_0_[17] ;
  wire \s_e_reg_n_0_[18] ;
  wire \s_e_reg_n_0_[19] ;
  wire \s_e_reg_n_0_[20] ;
  wire \s_e_reg_n_0_[21] ;
  wire \s_e_reg_n_0_[22] ;
  wire \s_e_reg_n_0_[23] ;
  wire \s_e_reg_n_0_[24] ;
  wire \s_e_reg_n_0_[25] ;
  wire \s_e_reg_n_0_[8] ;
  wire \s_e_reg_n_0_[9] ;
  wire sc_vld;
  wire sc_zero;
  wire [7:0]sel0;
  wire start;
  wire [7:5]t_a;
  wire \t_a[5]_i_1_n_0 ;
  wire \t_a[6]_i_1_n_0 ;
  wire \t_a[7]_i_1_n_0 ;
  (* RTL_KEEP = "true" *) wire [7:5]t_b;
  wire [8:5]t_c2;
  wire u_rom_n_10;
  wire u_rom_n_11;
  wire u_rom_n_12;
  wire u_rom_n_13;
  wire u_rom_n_14;
  wire u_rom_n_15;
  wire u_rom_n_16;
  wire u_rom_n_17;
  wire u_rom_n_18;
  wire u_rom_n_19;
  wire u_rom_n_20;
  wire u_rom_n_21;
  wire u_rom_n_22;
  wire u_rom_n_23;
  wire u_rom_n_24;
  wire u_rom_n_25;
  wire u_rom_n_26;
  wire u_rom_n_27;
  wire u_rom_n_28;
  wire u_rom_n_29;
  wire u_rom_n_30;
  wire u_rom_n_9;
  wire vld_a;
  wire vld_b;
  wire vld_c;
  wire vld_d;
  wire vld_e;
  (* RTL_KEEP = "true" *) wire [15:0]w_b;
  wire w_b_reg0;
  wire [15:0]w_c;
  wire w_c0;
  wire wr_is_last;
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
  wire [2:0]\NLW_acc_reg[0]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_acc_reg[12]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_acc_reg[16]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_acc_reg[20]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_acc_reg[24]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_acc_reg[24]_i_1_O_UNCONNECTED ;
  wire [2:0]\NLW_acc_reg[4]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_acc_reg[8]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_d_reg[11]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_d_reg[11]_i_10_CO_UNCONNECTED ;
  wire [1:0]\NLW_m_d_reg[11]_i_10_O_UNCONNECTED ;
  wire [2:0]\NLW_m_d_reg[11]_i_11_CO_UNCONNECTED ;
  wire [0:0]\NLW_m_d_reg[11]_i_11_O_UNCONNECTED ;
  wire [3:0]\NLW_m_d_reg[11]_i_12_CO_UNCONNECTED ;
  wire [0:0]\NLW_m_d_reg[11]_i_12_O_UNCONNECTED ;
  wire [2:0]\NLW_m_d_reg[15]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_d_reg[15]_i_10_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_d_reg[15]_i_11_CO_UNCONNECTED ;
  wire [3:0]\NLW_m_d_reg[15]_i_12_CO_UNCONNECTED ;
  wire [1:0]\NLW_m_d_reg[15]_i_12_O_UNCONNECTED ;
  wire [2:0]\NLW_m_d_reg[19]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_d_reg[19]_i_10_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_d_reg[19]_i_11_CO_UNCONNECTED ;
  wire [3:0]\NLW_m_d_reg[19]_i_12_CO_UNCONNECTED ;
  wire [0:0]\NLW_m_d_reg[19]_i_12_O_UNCONNECTED ;
  wire [2:0]\NLW_m_d_reg[23]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_d_reg[23]_i_10_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_d_reg[23]_i_11_CO_UNCONNECTED ;
  wire [3:0]\NLW_m_d_reg[24]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_m_d_reg[24]_i_1_O_UNCONNECTED ;
  wire [3:0]\NLW_m_d_reg[24]_i_4_CO_UNCONNECTED ;
  wire [3:2]\NLW_m_d_reg[24]_i_4_O_UNCONNECTED ;
  wire [3:0]\NLW_m_d_reg[24]_i_5_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_d_reg[7]_i_1_CO_UNCONNECTED ;
  wire [0:0]\NLW_m_d_reg[7]_i_1_O_UNCONNECTED ;
  wire [2:0]\NLW_s_e_reg[11]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_s_e_reg[11]_i_2_CO_UNCONNECTED ;
  wire [3:0]\NLW_s_e_reg[11]_i_2_O_UNCONNECTED ;
  wire [2:0]\NLW_s_e_reg[15]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_s_e_reg[19]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_s_e_reg[23]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_s_e_reg[25]_i_2_CO_UNCONNECTED ;
  wire [3:2]\NLW_s_e_reg[25]_i_2_O_UNCONNECTED ;

  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFEA)) 
    \FSM_onehot_state[6]_i_1 
       (.I0(iss_run),
        .I1(acc0),
        .I2(exp_e_last),
        .I3(\FSM_onehot_state_reg[0] ),
        .I4(\FSM_onehot_state_reg[0]_0 [2]),
        .I5(\FSM_onehot_state[6]_i_3_n_0 ),
        .O(last_o_reg_0));
  LUT6 #(
    .INIT(64'hFFF8888888888888)) 
    \FSM_onehot_state[6]_i_3 
       (.I0(\FSM_onehot_state_reg[0]_0 [0]),
        .I1(start),
        .I2(s_axis_tlast),
        .I3(wr_is_last),
        .I4(\FSM_onehot_state_reg[0]_0 [4]),
        .I5(s_axis_tvalid),
        .O(\FSM_onehot_state[6]_i_3_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  GND GND_1
       (.G(t_c2[8]));
  LUT2 #(
    .INIT(4'h8)) 
    \acc[0]_i_1 
       (.I0(exp_e_vld),
        .I1(\FSM_onehot_state_reg[0]_0 [3]),
        .O(acc0));
  LUT2 #(
    .INIT(4'h6)) 
    \acc[0]_i_3 
       (.I0(\e_q_reg_n_0_[3] ),
        .I1(\acc_reg[3]_2 ),
        .O(\acc[0]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc[0]_i_4 
       (.I0(\e_q_reg_n_0_[2] ),
        .I1(\acc_reg[3]_1 ),
        .O(\acc[0]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc[0]_i_5 
       (.I0(\e_q_reg_n_0_[1] ),
        .I1(\acc_reg[3]_0 ),
        .O(\acc[0]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc[0]_i_6 
       (.I0(\e_q_reg_n_0_[0] ),
        .I1(\acc_reg[3] ),
        .O(\acc[0]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc[12]_i_2 
       (.I0(\e_q_reg_n_0_[15] ),
        .I1(\acc_reg[15]_2 ),
        .O(\acc[12]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc[12]_i_3 
       (.I0(\e_q_reg_n_0_[14] ),
        .I1(\acc_reg[15]_1 ),
        .O(\acc[12]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc[12]_i_4 
       (.I0(\e_q_reg_n_0_[13] ),
        .I1(\acc_reg[15]_0 ),
        .O(\acc[12]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc[12]_i_5 
       (.I0(\e_q_reg_n_0_[12] ),
        .I1(\acc_reg[15] ),
        .O(\acc[12]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc[16]_i_2 
       (.I0(\e_q_reg_n_0_[16] ),
        .I1(acc_reg),
        .O(\acc[16]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc[4]_i_2 
       (.I0(\e_q_reg_n_0_[7] ),
        .I1(\acc_reg[7]_2 ),
        .O(\acc[4]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc[4]_i_3 
       (.I0(\e_q_reg_n_0_[6] ),
        .I1(\acc_reg[7]_1 ),
        .O(\acc[4]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc[4]_i_4 
       (.I0(\e_q_reg_n_0_[5] ),
        .I1(\acc_reg[7]_0 ),
        .O(\acc[4]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc[4]_i_5 
       (.I0(\e_q_reg_n_0_[4] ),
        .I1(\acc_reg[7] ),
        .O(\acc[4]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc[8]_i_2 
       (.I0(\e_q_reg_n_0_[11] ),
        .I1(\acc_reg[11]_2 ),
        .O(\acc[8]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc[8]_i_3 
       (.I0(\e_q_reg_n_0_[10] ),
        .I1(\acc_reg[11]_1 ),
        .O(\acc[8]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc[8]_i_4 
       (.I0(\e_q_reg_n_0_[9] ),
        .I1(\acc_reg[11]_0 ),
        .O(\acc[8]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc[8]_i_5 
       (.I0(\e_q_reg_n_0_[8] ),
        .I1(\acc_reg[11] ),
        .O(\acc[8]_i_5_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[0]_i_2 
       (.CI(1'b0),
        .CO({\acc_reg[0]_i_2_n_0 ,\NLW_acc_reg[0]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\e_q_reg_n_0_[3] ,\e_q_reg_n_0_[2] ,\e_q_reg_n_0_[1] ,\e_q_reg_n_0_[0] }),
        .O(\e_q_reg[3]_0 ),
        .S({\acc[0]_i_3_n_0 ,\acc[0]_i_4_n_0 ,\acc[0]_i_5_n_0 ,\acc[0]_i_6_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[12]_i_1 
       (.CI(\acc_reg[8]_i_1_n_0 ),
        .CO({\acc_reg[12]_i_1_n_0 ,\NLW_acc_reg[12]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\e_q_reg_n_0_[15] ,\e_q_reg_n_0_[14] ,\e_q_reg_n_0_[13] ,\e_q_reg_n_0_[12] }),
        .O(\e_q_reg[15]_0 ),
        .S({\acc[12]_i_2_n_0 ,\acc[12]_i_3_n_0 ,\acc[12]_i_4_n_0 ,\acc[12]_i_5_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[16]_i_1 
       (.CI(\acc_reg[12]_i_1_n_0 ),
        .CO({\acc_reg[16]_i_1_n_0 ,\NLW_acc_reg[16]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\e_q_reg_n_0_[16] }),
        .O(\e_q_reg[16]_0 ),
        .S({sel0[2:0],\acc[16]_i_2_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[20]_i_1 
       (.CI(\acc_reg[16]_i_1_n_0 ),
        .CO({\acc_reg[20]_i_1_n_0 ,\NLW_acc_reg[20]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\acc_reg[23] ),
        .S(sel0[6:3]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[24]_i_1 
       (.CI(\acc_reg[20]_i_1_n_0 ),
        .CO(\NLW_acc_reg[24]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_acc_reg[24]_i_1_O_UNCONNECTED [3:1],\acc_reg[24] }),
        .S({1'b0,1'b0,1'b0,sel0[7]}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[4]_i_1 
       (.CI(\acc_reg[0]_i_2_n_0 ),
        .CO({\acc_reg[4]_i_1_n_0 ,\NLW_acc_reg[4]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\e_q_reg_n_0_[7] ,\e_q_reg_n_0_[6] ,\e_q_reg_n_0_[5] ,\e_q_reg_n_0_[4] }),
        .O(\e_q_reg[7]_0 ),
        .S({\acc[4]_i_2_n_0 ,\acc[4]_i_3_n_0 ,\acc[4]_i_4_n_0 ,\acc[4]_i_5_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc_reg[8]_i_1 
       (.CI(\acc_reg[4]_i_1_n_0 ),
        .CO({\acc_reg[8]_i_1_n_0 ,\NLW_acc_reg[8]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\e_q_reg_n_0_[11] ,\e_q_reg_n_0_[10] ,\e_q_reg_n_0_[9] ,\e_q_reg_n_0_[8] }),
        .O(\e_q_reg[11]_0 ),
        .S({\acc[8]_i_2_n_0 ,\acc[8]_i_3_n_0 ,\acc[8]_i_4_n_0 ,\acc[8]_i_5_n_0 }));
  LUT3 #(
    .INIT(8'hB8)) 
    \b1[0]_i_1 
       (.I0(\e_q_reg_n_0_[0] ),
        .I1(\FSM_onehot_state_reg[0]_0 [1]),
        .I2(\b1_reg[16] [0]),
        .O(mul_b[0]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \b1[10]_i_1 
       (.I0(\e_q_reg_n_0_[10] ),
        .I1(\FSM_onehot_state_reg[0]_0 [1]),
        .I2(\b1_reg[16] [10]),
        .O(mul_b[10]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \b1[11]_i_1 
       (.I0(\e_q_reg_n_0_[11] ),
        .I1(\FSM_onehot_state_reg[0]_0 [1]),
        .I2(\b1_reg[16] [11]),
        .O(mul_b[11]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \b1[12]_i_1 
       (.I0(\e_q_reg_n_0_[12] ),
        .I1(\FSM_onehot_state_reg[0]_0 [1]),
        .I2(\b1_reg[16] [12]),
        .O(mul_b[12]));
  (* \PinAttr:I2:HOLD_DETOUR  = "162" *) 
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \b1[13]_i_1 
       (.I0(\e_q_reg_n_0_[13] ),
        .I1(\FSM_onehot_state_reg[0]_0 [1]),
        .I2(\b1_reg[16] [13]),
        .O(mul_b[13]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \b1[14]_i_1 
       (.I0(\e_q_reg_n_0_[14] ),
        .I1(\FSM_onehot_state_reg[0]_0 [1]),
        .I2(\b1_reg[16] [14]),
        .O(mul_b[14]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \b1[15]_i_1 
       (.I0(\e_q_reg_n_0_[15] ),
        .I1(\FSM_onehot_state_reg[0]_0 [1]),
        .I2(\b1_reg[16] [15]),
        .O(mul_b[15]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \b1[16]_i_1 
       (.I0(\e_q_reg_n_0_[16] ),
        .I1(\FSM_onehot_state_reg[0]_0 [1]),
        .I2(\b1_reg[16] [16]),
        .O(mul_b[16]));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \b1[1]_i_1 
       (.I0(\e_q_reg_n_0_[1] ),
        .I1(\FSM_onehot_state_reg[0]_0 [1]),
        .I2(\b1_reg[16] [1]),
        .O(mul_b[1]));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \b1[2]_i_1 
       (.I0(\e_q_reg_n_0_[2] ),
        .I1(\FSM_onehot_state_reg[0]_0 [1]),
        .I2(\b1_reg[16] [2]),
        .O(mul_b[2]));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \b1[3]_i_1 
       (.I0(\e_q_reg_n_0_[3] ),
        .I1(\FSM_onehot_state_reg[0]_0 [1]),
        .I2(\b1_reg[16] [3]),
        .O(mul_b[3]));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \b1[4]_i_1 
       (.I0(\e_q_reg_n_0_[4] ),
        .I1(\FSM_onehot_state_reg[0]_0 [1]),
        .I2(\b1_reg[16] [4]),
        .O(mul_b[4]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \b1[5]_i_1 
       (.I0(\e_q_reg_n_0_[5] ),
        .I1(\FSM_onehot_state_reg[0]_0 [1]),
        .I2(\b1_reg[16] [5]),
        .O(mul_b[5]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \b1[6]_i_1 
       (.I0(\e_q_reg_n_0_[6] ),
        .I1(\FSM_onehot_state_reg[0]_0 [1]),
        .I2(\b1_reg[16] [6]),
        .O(mul_b[6]));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \b1[7]_i_1 
       (.I0(\e_q_reg_n_0_[7] ),
        .I1(\FSM_onehot_state_reg[0]_0 [1]),
        .I2(\b1_reg[16] [7]),
        .O(mul_b[7]));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \b1[8]_i_1 
       (.I0(\e_q_reg_n_0_[8] ),
        .I1(\FSM_onehot_state_reg[0]_0 [1]),
        .I2(\b1_reg[16] [8]),
        .O(mul_b[8]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \b1[9]_i_1 
       (.I0(\e_q_reg_n_0_[9] ),
        .I1(\FSM_onehot_state_reg[0]_0 [1]),
        .I2(\b1_reg[16] [9]),
        .O(mul_b[9]));
  LUT4 #(
    .INIT(16'h0040)) 
    \b_b[15]_i_1 
       (.I0(zero_a),
        .I1(vld_a),
        .I2(idx_a[3]),
        .I3(idx_a[4]),
        .O(\b_b[15]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \b_b[3]_i_1 
       (.I0(vld_a),
        .I1(zero_a),
        .O(w_b_reg0));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[0] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(d1[0]),
        .Q(b_b[0]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[10] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(u_rom_n_15),
        .Q(b_b[10]),
        .R(\b_b[15]_i_1_n_0 ));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[11] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(u_rom_n_16),
        .Q(b_b[11]),
        .R(\b_b[15]_i_1_n_0 ));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[12] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(u_rom_n_17),
        .Q(b_b[12]),
        .R(\b_b[15]_i_1_n_0 ));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[13] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(u_rom_n_28),
        .Q(b_b[13]),
        .R(\b_b[15]_i_1_n_0 ));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[14] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(u_rom_n_27),
        .Q(b_b[14]),
        .R(\b_b[15]_i_1_n_0 ));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[15] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(u_rom_n_26),
        .Q(b_b[15]),
        .R(\b_b[15]_i_1_n_0 ));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[1] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(d1[1]),
        .Q(b_b[1]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[2] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(d1[2]),
        .Q(b_b[2]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[3] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(d1[3]),
        .Q(b_b[3]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[4] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(u_rom_n_9),
        .Q(b_b[4]),
        .R(\b_b[15]_i_1_n_0 ));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[5] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(u_rom_n_10),
        .Q(b_b[5]),
        .R(\b_b[15]_i_1_n_0 ));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[6] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(u_rom_n_11),
        .Q(b_b[6]),
        .R(\b_b[15]_i_1_n_0 ));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[7] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(u_rom_n_12),
        .Q(b_b[7]),
        .R(\b_b[15]_i_1_n_0 ));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[8] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(u_rom_n_13),
        .Q(b_b[8]),
        .R(\b_b[15]_i_1_n_0 ));
  (* KEEP = "yes" *) 
  FDRE \b_b_reg[9] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(u_rom_n_14),
        .Q(b_b[9]),
        .R(\b_b[15]_i_1_n_0 ));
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
  LUT1 #(
    .INIT(2'h1)) 
    busy_i_1
       (.I0(rst_n),
        .O(rst_n_0));
  LUT3 #(
    .INIT(8'hEA)) 
    \e_q[15]_i_1 
       (.I0(e_q),
        .I1(zero_e),
        .I2(vld_e),
        .O(\e_q[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAAAA8088)) 
    \e_q[15]_i_2 
       (.I0(vld_e),
        .I1(\s_e_reg_n_0_[24] ),
        .I2(\e_q[15]_i_3_n_0 ),
        .I3(\e_q[15]_i_4_n_0 ),
        .I4(\s_e_reg_n_0_[25] ),
        .O(e_q));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \e_q[15]_i_3 
       (.I0(\s_e_reg_n_0_[17] ),
        .I1(\s_e_reg_n_0_[15] ),
        .I2(\s_e_reg_n_0_[22] ),
        .I3(\s_e_reg_n_0_[11] ),
        .I4(\e_q[15]_i_5_n_0 ),
        .O(\e_q[15]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h00000001)) 
    \e_q[15]_i_4 
       (.I0(\s_e_reg_n_0_[23] ),
        .I1(\s_e_reg_n_0_[9] ),
        .I2(\s_e_reg_n_0_[16] ),
        .I3(\s_e_reg_n_0_[13] ),
        .I4(\e_q[15]_i_6_n_0 ),
        .O(\e_q[15]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \e_q[15]_i_5 
       (.I0(\s_e_reg_n_0_[14] ),
        .I1(\s_e_reg_n_0_[19] ),
        .I2(\s_e_reg_n_0_[10] ),
        .I3(\s_e_reg_n_0_[20] ),
        .O(\e_q[15]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \e_q[15]_i_6 
       (.I0(\s_e_reg_n_0_[8] ),
        .I1(\s_e_reg_n_0_[21] ),
        .I2(\s_e_reg_n_0_[12] ),
        .I3(\s_e_reg_n_0_[18] ),
        .O(\e_q[15]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h00FCEEEE)) 
    \e_q[16]_i_1 
       (.I0(\e_q_reg_n_0_[16] ),
        .I1(e_q),
        .I2(\s_e_reg_n_0_[24] ),
        .I3(zero_e),
        .I4(vld_e),
        .O(\e_q[16]_i_1_n_0 ));
  FDRE \e_q_reg[0] 
       (.C(clk),
        .CE(vld_e),
        .D(\s_e_reg_n_0_[8] ),
        .Q(\e_q_reg_n_0_[0] ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[10] 
       (.C(clk),
        .CE(vld_e),
        .D(\s_e_reg_n_0_[18] ),
        .Q(\e_q_reg_n_0_[10] ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[11] 
       (.C(clk),
        .CE(vld_e),
        .D(\s_e_reg_n_0_[19] ),
        .Q(\e_q_reg_n_0_[11] ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[12] 
       (.C(clk),
        .CE(vld_e),
        .D(\s_e_reg_n_0_[20] ),
        .Q(\e_q_reg_n_0_[12] ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[13] 
       (.C(clk),
        .CE(vld_e),
        .D(\s_e_reg_n_0_[21] ),
        .Q(\e_q_reg_n_0_[13] ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[14] 
       (.C(clk),
        .CE(vld_e),
        .D(\s_e_reg_n_0_[22] ),
        .Q(\e_q_reg_n_0_[14] ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[15] 
       (.C(clk),
        .CE(vld_e),
        .D(\s_e_reg_n_0_[23] ),
        .Q(\e_q_reg_n_0_[15] ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(\e_q[16]_i_1_n_0 ),
        .Q(\e_q_reg_n_0_[16] ),
        .R(1'b0));
  FDRE \e_q_reg[1] 
       (.C(clk),
        .CE(vld_e),
        .D(\s_e_reg_n_0_[9] ),
        .Q(\e_q_reg_n_0_[1] ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[2] 
       (.C(clk),
        .CE(vld_e),
        .D(\s_e_reg_n_0_[10] ),
        .Q(\e_q_reg_n_0_[2] ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[3] 
       (.C(clk),
        .CE(vld_e),
        .D(\s_e_reg_n_0_[11] ),
        .Q(\e_q_reg_n_0_[3] ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[4] 
       (.C(clk),
        .CE(vld_e),
        .D(\s_e_reg_n_0_[12] ),
        .Q(\e_q_reg_n_0_[4] ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[5] 
       (.C(clk),
        .CE(vld_e),
        .D(\s_e_reg_n_0_[13] ),
        .Q(\e_q_reg_n_0_[5] ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[6] 
       (.C(clk),
        .CE(vld_e),
        .D(\s_e_reg_n_0_[14] ),
        .Q(\e_q_reg_n_0_[6] ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[7] 
       (.C(clk),
        .CE(vld_e),
        .D(\s_e_reg_n_0_[15] ),
        .Q(\e_q_reg_n_0_[7] ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[8] 
       (.C(clk),
        .CE(vld_e),
        .D(\s_e_reg_n_0_[16] ),
        .Q(\e_q_reg_n_0_[8] ),
        .R(\e_q[15]_i_1_n_0 ));
  FDRE \e_q_reg[9] 
       (.C(clk),
        .CE(vld_e),
        .D(\s_e_reg_n_0_[17] ),
        .Q(\e_q_reg_n_0_[9] ),
        .R(\e_q[15]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h20)) 
    \idx_a[4]_i_1 
       (.I0(Q[7]),
        .I1(sc_zero),
        .I2(sc_vld),
        .O(\idx_a[4]_i_1_n_0 ));
  FDSE \idx_a_reg[0] 
       (.C(clk),
        .CE(idx_a0),
        .D(Q[2]),
        .Q(idx_a[0]),
        .S(\idx_a[4]_i_1_n_0 ));
  FDSE \idx_a_reg[1] 
       (.C(clk),
        .CE(idx_a0),
        .D(Q[3]),
        .Q(idx_a[1]),
        .S(\idx_a[4]_i_1_n_0 ));
  FDSE \idx_a_reg[2] 
       (.C(clk),
        .CE(idx_a0),
        .D(Q[4]),
        .Q(idx_a[2]),
        .S(\idx_a[4]_i_1_n_0 ));
  FDSE \idx_a_reg[3] 
       (.C(clk),
        .CE(idx_a0),
        .D(Q[5]),
        .Q(idx_a[3]),
        .S(\idx_a[4]_i_1_n_0 ));
  FDSE \idx_a_reg[4] 
       (.C(clk),
        .CE(idx_a0),
        .D(Q[6]),
        .Q(idx_a[4]),
        .S(\idx_a[4]_i_1_n_0 ));
  FDRE last_a_reg_r
       (.C(clk),
        .CE(1'b1),
        .D(1'b1),
        .Q(last_a_reg_r_n_0),
        .R(rst_n_0));
  FDRE last_b_reg_r
       (.C(clk),
        .CE(1'b1),
        .D(last_a_reg_r_n_0),
        .Q(last_b_reg_r_n_0),
        .R(rst_n_0));
  FDRE last_c_reg_r
       (.C(clk),
        .CE(1'b1),
        .D(last_b_reg_r_n_0),
        .Q(last_c_reg_r_n_0),
        .R(rst_n_0));
  FDRE last_d_reg_r
       (.C(clk),
        .CE(1'b1),
        .D(last_c_reg_r_n_0),
        .Q(last_d_reg_r_n_0),
        .R(rst_n_0));
  (* srl_name = "\\g_exp.u_exp/g_pla.u_pla/last_d_reg_srl4___g_exp.u_exp_g_pla.u_pla_last_d_reg_r " *) 
  SRL16E \last_d_reg_srl4___g_exp.u_exp_g_pla.u_pla_last_d_reg_r 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(clk),
        .D(last_a0),
        .Q(\last_d_reg_srl4___g_exp.u_exp_g_pla.u_pla_last_d_reg_r_n_0 ));
  FDRE \last_e_reg_g_exp.u_exp_g_pla.u_pla_last_e_reg_r 
       (.C(clk),
        .CE(1'b1),
        .D(\last_d_reg_srl4___g_exp.u_exp_g_pla.u_pla_last_d_reg_r_n_0 ),
        .Q(\last_e_reg_g_exp.u_exp_g_pla.u_pla_last_e_reg_r_n_0 ),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h8)) 
    last_e_reg_gate
       (.I0(\last_e_reg_g_exp.u_exp_g_pla.u_pla_last_e_reg_r_n_0 ),
        .I1(last_e_reg_r_n_0),
        .O(last_e_reg_gate_n_0));
  FDRE last_e_reg_r
       (.C(clk),
        .CE(1'b1),
        .D(last_d_reg_r_n_0),
        .Q(last_e_reg_r_n_0),
        .R(rst_n_0));
  FDRE last_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(last_e_reg_gate_n_0),
        .Q(exp_e_last),
        .R(rst_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[11]_i_13 
       (.I0(t_c2[6]),
        .I1(w_c[1]),
        .O(\m_d[11]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'h7888)) 
    \m_d[11]_i_14 
       (.I0(t_c2[6]),
        .I1(w_c[1]),
        .I2(t_c2[7]),
        .I3(w_c[0]),
        .O(\m_d[11]_i_14_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[11]_i_15 
       (.I0(w_c[0]),
        .I1(t_c2[6]),
        .O(\m_d[11]_i_15_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[11]_i_17 
       (.I0(t_c2[5]),
        .I1(w_c[1]),
        .O(\m_d[11]_i_17_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[11]_i_18 
       (.I0(t_c2[5]),
        .I1(w_c[0]),
        .O(\m_d[11]_i_18_n_0 ));
  (* HLUTNM = "lutpair10" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \m_d[11]_i_2 
       (.I0(\m_d_reg[15]_i_10_n_5 ),
        .I1(\m_d_reg[15]_i_11_n_5 ),
        .I2(\m_d_reg[15]_i_12_n_5 ),
        .O(\m_d[11]_i_2_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[11]_i_21 
       (.I0(w_c[1]),
        .I1(t_c2[5]),
        .O(\m_d[11]_i_21_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[11]_i_22 
       (.I0(w_c[0]),
        .I1(t_c2[5]),
        .O(\m_d[11]_i_22_n_0 ));
  (* HLUTNM = "lutpair9" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[11]_i_3 
       (.I0(\m_d_reg[15]_i_10_n_6 ),
        .I1(\m_d_reg[15]_i_11_n_6 ),
        .O(\m_d[11]_i_3_n_0 ));
  (* OPT_MODIFIED = "POST_PROCESS_NETLIST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[11]_i_32 
       (.I0(w_c[2]),
        .I1(t_c2[5]),
        .O(\m_d[11]_i_20_n_0 ));
  (* HLUTNM = "lutpair8" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[11]_i_4 
       (.I0(\m_d_reg[15]_i_10_n_7 ),
        .I1(\m_d_reg[15]_i_11_n_7 ),
        .O(\m_d[11]_i_4_n_0 ));
  (* HLUTNM = "lutpair7" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \m_d[11]_i_5 
       (.I0(\m_d_reg[11]_i_10_n_4 ),
        .I1(\m_d_reg[11]_i_11_n_4 ),
        .I2(\m_d_reg[11]_i_12_n_4 ),
        .O(\m_d[11]_i_5_n_0 ));
  (* HLUTNM = "lutpair11" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \m_d[11]_i_6 
       (.I0(\m_d_reg[15]_i_10_n_4 ),
        .I1(\m_d_reg[15]_i_11_n_4 ),
        .I2(\m_d_reg[15]_i_12_n_4 ),
        .I3(\m_d[11]_i_2_n_0 ),
        .O(\m_d[11]_i_6_n_0 ));
  (* HLUTNM = "lutpair10" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \m_d[11]_i_7 
       (.I0(\m_d_reg[15]_i_10_n_5 ),
        .I1(\m_d_reg[15]_i_11_n_5 ),
        .I2(\m_d_reg[15]_i_12_n_5 ),
        .I3(\m_d[11]_i_3_n_0 ),
        .O(\m_d[11]_i_7_n_0 ));
  (* HLUTNM = "lutpair9" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \m_d[11]_i_8 
       (.I0(\m_d_reg[15]_i_10_n_6 ),
        .I1(\m_d_reg[15]_i_11_n_6 ),
        .I2(\m_d[11]_i_4_n_0 ),
        .O(\m_d[11]_i_8_n_0 ));
  (* HLUTNM = "lutpair8" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \m_d[11]_i_9 
       (.I0(\m_d_reg[15]_i_10_n_7 ),
        .I1(\m_d_reg[15]_i_11_n_7 ),
        .I2(\m_d[11]_i_5_n_0 ),
        .O(\m_d[11]_i_9_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \m_d[15]_i_13 
       (.I0(t_c2[7]),
        .I1(w_c[3]),
        .I2(t_c2[6]),
        .I3(w_c[4]),
        .O(\m_d[15]_i_13_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \m_d[15]_i_14 
       (.I0(t_c2[7]),
        .I1(w_c[2]),
        .I2(t_c2[6]),
        .I3(w_c[3]),
        .O(\m_d[15]_i_14_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h7888)) 
    \m_d[15]_i_15 
       (.I0(t_c2[7]),
        .I1(w_c[2]),
        .I2(w_c[3]),
        .I3(t_c2[6]),
        .O(\m_d[15]_i_15_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[15]_i_16 
       (.I0(t_c2[7]),
        .I1(w_c[1]),
        .O(\m_d[15]_i_16_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    \m_d[15]_i_17 
       (.I0(\m_d[15]_i_13_n_0 ),
        .I1(t_c2[7]),
        .I2(w_c[4]),
        .I3(w_c[5]),
        .I4(t_c2[6]),
        .O(\m_d[15]_i_17_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    \m_d[15]_i_18 
       (.I0(\m_d[15]_i_14_n_0 ),
        .I1(t_c2[7]),
        .I2(w_c[3]),
        .I3(w_c[4]),
        .I4(t_c2[6]),
        .O(\m_d[15]_i_18_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h93)) 
    \m_d[15]_i_19 
       (.I0(w_c[2]),
        .I1(\m_d[15]_i_39_n_0 ),
        .I2(t_c2[7]),
        .O(\m_d[15]_i_19_n_0 ));
  (* HLUTNM = "lutpair14" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \m_d[15]_i_2 
       (.I0(\m_d_reg[19]_i_10_n_5 ),
        .I1(\m_d_reg[19]_i_11_n_5 ),
        .I2(\m_d_reg[19]_i_12_n_5 ),
        .O(\m_d[15]_i_2_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h7888)) 
    \m_d[15]_i_20 
       (.I0(w_c[1]),
        .I1(t_c2[7]),
        .I2(t_c2[6]),
        .I3(w_c[2]),
        .O(\m_d[15]_i_20_n_0 ));
  (* HLUTNM = "lutpair13" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \m_d[15]_i_3 
       (.I0(\m_d_reg[19]_i_10_n_6 ),
        .I1(\m_d_reg[19]_i_11_n_6 ),
        .I2(\m_d_reg[19]_i_12_n_6 ),
        .O(\m_d[15]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_d[15]_i_39 
       (.I0(w_c[3]),
        .I1(t_c2[6]),
        .O(\m_d[15]_i_39_n_0 ));
  (* HLUTNM = "lutpair12" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[15]_i_4 
       (.I0(\m_d_reg[19]_i_10_n_7 ),
        .I1(\m_d_reg[19]_i_11_n_7 ),
        .O(\m_d[15]_i_4_n_0 ));
  (* OPT_MODIFIED = "POST_PROCESS_NETLIST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[15]_i_40 
       (.I0(w_c[6]),
        .I1(t_c2[5]),
        .O(\m_d[15]_i_25_n_0 ));
  (* OPT_MODIFIED = "POST_PROCESS_NETLIST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[15]_i_41 
       (.I0(w_c[5]),
        .I1(t_c2[5]),
        .O(\m_d[15]_i_26_n_0 ));
  (* OPT_MODIFIED = "POST_PROCESS_NETLIST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[15]_i_42 
       (.I0(w_c[4]),
        .I1(t_c2[5]),
        .O(\m_d[15]_i_27_n_0 ));
  (* OPT_MODIFIED = "POST_PROCESS_NETLIST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[15]_i_43 
       (.I0(w_c[3]),
        .I1(t_c2[5]),
        .O(\m_d[15]_i_28_n_0 ));
  (* HLUTNM = "lutpair11" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \m_d[15]_i_5 
       (.I0(\m_d_reg[15]_i_10_n_4 ),
        .I1(\m_d_reg[15]_i_11_n_4 ),
        .I2(\m_d_reg[15]_i_12_n_4 ),
        .O(\m_d[15]_i_5_n_0 ));
  (* HLUTNM = "lutpair15" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \m_d[15]_i_6 
       (.I0(\m_d_reg[19]_i_10_n_4 ),
        .I1(\m_d_reg[19]_i_11_n_4 ),
        .I2(\m_d_reg[19]_i_12_n_4 ),
        .I3(\m_d[15]_i_2_n_0 ),
        .O(\m_d[15]_i_6_n_0 ));
  (* HLUTNM = "lutpair14" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \m_d[15]_i_7 
       (.I0(\m_d_reg[19]_i_10_n_5 ),
        .I1(\m_d_reg[19]_i_11_n_5 ),
        .I2(\m_d_reg[19]_i_12_n_5 ),
        .I3(\m_d[15]_i_3_n_0 ),
        .O(\m_d[15]_i_7_n_0 ));
  (* HLUTNM = "lutpair13" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \m_d[15]_i_8 
       (.I0(\m_d_reg[19]_i_10_n_6 ),
        .I1(\m_d_reg[19]_i_11_n_6 ),
        .I2(\m_d_reg[19]_i_12_n_6 ),
        .I3(\m_d[15]_i_4_n_0 ),
        .O(\m_d[15]_i_8_n_0 ));
  (* HLUTNM = "lutpair12" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \m_d[15]_i_9 
       (.I0(\m_d_reg[19]_i_10_n_7 ),
        .I1(\m_d_reg[19]_i_11_n_7 ),
        .I2(\m_d[15]_i_5_n_0 ),
        .O(\m_d[15]_i_9_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \m_d[19]_i_13 
       (.I0(t_c2[7]),
        .I1(w_c[7]),
        .I2(t_c2[6]),
        .I3(w_c[8]),
        .O(\m_d[19]_i_13_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \m_d[19]_i_14 
       (.I0(t_c2[7]),
        .I1(w_c[6]),
        .I2(t_c2[6]),
        .I3(w_c[7]),
        .O(\m_d[19]_i_14_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \m_d[19]_i_15 
       (.I0(t_c2[7]),
        .I1(w_c[5]),
        .I2(t_c2[6]),
        .I3(w_c[6]),
        .O(\m_d[19]_i_15_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \m_d[19]_i_16 
       (.I0(t_c2[7]),
        .I1(w_c[4]),
        .I2(t_c2[6]),
        .I3(w_c[5]),
        .O(\m_d[19]_i_16_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    \m_d[19]_i_17 
       (.I0(\m_d[19]_i_13_n_0 ),
        .I1(t_c2[7]),
        .I2(w_c[8]),
        .I3(w_c[9]),
        .I4(t_c2[6]),
        .O(\m_d[19]_i_17_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    \m_d[19]_i_18 
       (.I0(\m_d[19]_i_14_n_0 ),
        .I1(t_c2[7]),
        .I2(w_c[7]),
        .I3(w_c[8]),
        .I4(t_c2[6]),
        .O(\m_d[19]_i_18_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    \m_d[19]_i_19 
       (.I0(\m_d[19]_i_15_n_0 ),
        .I1(t_c2[7]),
        .I2(w_c[6]),
        .I3(w_c[7]),
        .I4(t_c2[6]),
        .O(\m_d[19]_i_19_n_0 ));
  (* HLUTNM = "lutpair18" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[19]_i_2 
       (.I0(\m_d_reg[23]_i_10_n_5 ),
        .I1(\m_d_reg[23]_i_11_n_5 ),
        .O(\m_d[19]_i_2_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    \m_d[19]_i_20 
       (.I0(\m_d[19]_i_16_n_0 ),
        .I1(t_c2[7]),
        .I2(w_c[5]),
        .I3(w_c[6]),
        .I4(t_c2[6]),
        .O(\m_d[19]_i_20_n_0 ));
  (* HLUTNM = "lutpair17" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[19]_i_3 
       (.I0(\m_d_reg[23]_i_10_n_6 ),
        .I1(\m_d_reg[23]_i_11_n_6 ),
        .O(\m_d[19]_i_3_n_0 ));
  (* HLUTNM = "lutpair16" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[19]_i_4 
       (.I0(\m_d_reg[23]_i_10_n_7 ),
        .I1(\m_d_reg[23]_i_11_n_7 ),
        .O(\m_d[19]_i_4_n_0 ));
  (* OPT_MODIFIED = "POST_PROCESS_NETLIST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[19]_i_41 
       (.I0(w_c[10]),
        .I1(t_c2[5]),
        .O(\m_d[19]_i_25_n_0 ));
  (* OPT_MODIFIED = "POST_PROCESS_NETLIST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[19]_i_42 
       (.I0(w_c[9]),
        .I1(t_c2[5]),
        .O(\m_d[19]_i_26_n_0 ));
  (* OPT_MODIFIED = "POST_PROCESS_NETLIST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[19]_i_43 
       (.I0(w_c[8]),
        .I1(t_c2[5]),
        .O(\m_d[19]_i_27_n_0 ));
  (* OPT_MODIFIED = "POST_PROCESS_NETLIST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[19]_i_44 
       (.I0(w_c[7]),
        .I1(t_c2[5]),
        .O(\m_d[19]_i_28_n_0 ));
  (* HLUTNM = "lutpair15" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \m_d[19]_i_5 
       (.I0(\m_d_reg[19]_i_10_n_4 ),
        .I1(\m_d_reg[19]_i_11_n_4 ),
        .I2(\m_d_reg[19]_i_12_n_4 ),
        .O(\m_d[19]_i_5_n_0 ));
  (* HLUTNM = "lutpair19" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \m_d[19]_i_6 
       (.I0(\m_d_reg[23]_i_10_n_4 ),
        .I1(\m_d_reg[23]_i_11_n_4 ),
        .I2(\m_d[19]_i_2_n_0 ),
        .O(\m_d[19]_i_6_n_0 ));
  (* HLUTNM = "lutpair18" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \m_d[19]_i_7 
       (.I0(\m_d_reg[23]_i_10_n_5 ),
        .I1(\m_d_reg[23]_i_11_n_5 ),
        .I2(\m_d[19]_i_3_n_0 ),
        .O(\m_d[19]_i_7_n_0 ));
  (* HLUTNM = "lutpair17" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \m_d[19]_i_8 
       (.I0(\m_d_reg[23]_i_10_n_6 ),
        .I1(\m_d_reg[23]_i_11_n_6 ),
        .I2(\m_d[19]_i_4_n_0 ),
        .O(\m_d[19]_i_8_n_0 ));
  (* HLUTNM = "lutpair16" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \m_d[19]_i_9 
       (.I0(\m_d_reg[23]_i_10_n_7 ),
        .I1(\m_d_reg[23]_i_11_n_7 ),
        .I2(\m_d[19]_i_5_n_0 ),
        .O(\m_d[19]_i_9_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \m_d[23]_i_13 
       (.I0(t_c2[7]),
        .I1(w_c[11]),
        .I2(t_c2[6]),
        .I3(w_c[12]),
        .O(\m_d[23]_i_13_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \m_d[23]_i_14 
       (.I0(t_c2[7]),
        .I1(w_c[10]),
        .I2(t_c2[6]),
        .I3(w_c[11]),
        .O(\m_d[23]_i_14_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \m_d[23]_i_15 
       (.I0(t_c2[7]),
        .I1(w_c[9]),
        .I2(t_c2[6]),
        .I3(w_c[10]),
        .O(\m_d[23]_i_15_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \m_d[23]_i_16 
       (.I0(t_c2[7]),
        .I1(w_c[8]),
        .I2(t_c2[6]),
        .I3(w_c[9]),
        .O(\m_d[23]_i_16_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    \m_d[23]_i_17 
       (.I0(\m_d[23]_i_13_n_0 ),
        .I1(t_c2[7]),
        .I2(w_c[12]),
        .I3(w_c[13]),
        .I4(t_c2[6]),
        .O(\m_d[23]_i_17_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    \m_d[23]_i_18 
       (.I0(\m_d[23]_i_14_n_0 ),
        .I1(t_c2[7]),
        .I2(w_c[11]),
        .I3(w_c[12]),
        .I4(t_c2[6]),
        .O(\m_d[23]_i_18_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    \m_d[23]_i_19 
       (.I0(\m_d[23]_i_15_n_0 ),
        .I1(t_c2[7]),
        .I2(w_c[10]),
        .I3(w_c[11]),
        .I4(t_c2[6]),
        .O(\m_d[23]_i_19_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    \m_d[23]_i_20 
       (.I0(\m_d[23]_i_16_n_0 ),
        .I1(t_c2[7]),
        .I2(w_c[9]),
        .I3(w_c[10]),
        .I4(t_c2[6]),
        .O(\m_d[23]_i_20_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[23]_i_25 
       (.I0(w_c[14]),
        .I1(t_c2[5]),
        .O(\m_d[23]_i_25_n_0 ));
  (* HLUTNM = "lutpair21" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[23]_i_3 
       (.I0(\m_d_reg[24]_i_5_n_6 ),
        .I1(\m_d_reg[24]_i_4_n_6 ),
        .O(\m_d[23]_i_3_n_0 ));
  (* OPT_MODIFIED = "POST_PROCESS_NETLIST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[23]_i_37 
       (.I0(w_c[13]),
        .I1(t_c2[5]),
        .O(\m_d[23]_i_26_n_0 ));
  (* OPT_MODIFIED = "POST_PROCESS_NETLIST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[23]_i_38 
       (.I0(w_c[12]),
        .I1(t_c2[5]),
        .O(\m_d[23]_i_27_n_0 ));
  (* OPT_MODIFIED = "POST_PROCESS_NETLIST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[23]_i_39 
       (.I0(w_c[11]),
        .I1(t_c2[5]),
        .O(\m_d[23]_i_28_n_0 ));
  (* HLUTNM = "lutpair20" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[23]_i_4 
       (.I0(\m_d_reg[24]_i_5_n_7 ),
        .I1(\m_d_reg[24]_i_4_n_7 ),
        .O(\m_d[23]_i_4_n_0 ));
  (* HLUTNM = "lutpair19" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[23]_i_5 
       (.I0(\m_d_reg[23]_i_10_n_4 ),
        .I1(\m_d_reg[23]_i_11_n_4 ),
        .O(\m_d[23]_i_5_n_0 ));
  (* HLUTNM = "lutpair22" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \m_d[23]_i_7 
       (.I0(\m_d_reg[24]_i_5_n_5 ),
        .I1(\m_d[23]_i_3_n_0 ),
        .O(\m_d[23]_i_7_n_0 ));
  (* HLUTNM = "lutpair21" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \m_d[23]_i_8 
       (.I0(\m_d_reg[24]_i_5_n_6 ),
        .I1(\m_d_reg[24]_i_4_n_6 ),
        .I2(\m_d[23]_i_4_n_0 ),
        .O(\m_d[23]_i_8_n_0 ));
  (* HLUTNM = "lutpair20" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \m_d[23]_i_9 
       (.I0(\m_d_reg[24]_i_5_n_7 ),
        .I1(\m_d_reg[24]_i_4_n_7 ),
        .I2(\m_d[23]_i_5_n_0 ),
        .O(\m_d[23]_i_9_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[24]_i_10 
       (.I0(t_c2[5]),
        .I1(w_c[15]),
        .O(\m_d[24]_i_10_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \m_d[24]_i_12 
       (.I0(t_c2[7]),
        .I1(w_c[14]),
        .I2(t_c2[6]),
        .I3(w_c[15]),
        .O(\m_d[24]_i_12_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \m_d[24]_i_13 
       (.I0(t_c2[7]),
        .I1(w_c[13]),
        .I2(t_c2[6]),
        .I3(w_c[14]),
        .O(\m_d[24]_i_13_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \m_d[24]_i_14 
       (.I0(t_c2[7]),
        .I1(w_c[12]),
        .I2(t_c2[6]),
        .I3(w_c[13]),
        .O(\m_d[24]_i_14_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h7000)) 
    \m_d[24]_i_16 
       (.I0(t_c2[6]),
        .I1(w_c[14]),
        .I2(w_c[15]),
        .I3(t_c2[7]),
        .O(\m_d[24]_i_16_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    \m_d[24]_i_17 
       (.I0(\m_d[24]_i_13_n_0 ),
        .I1(t_c2[7]),
        .I2(w_c[14]),
        .I3(w_c[15]),
        .I4(t_c2[6]),
        .O(\m_d[24]_i_17_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    \m_d[24]_i_18 
       (.I0(\m_d[24]_i_14_n_0 ),
        .I1(t_c2[7]),
        .I2(w_c[13]),
        .I3(w_c[14]),
        .I4(t_c2[6]),
        .O(\m_d[24]_i_18_n_0 ));
  (* HLUTNM = "lutpair6" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \m_d[7]_i_2 
       (.I0(\m_d_reg[11]_i_10_n_5 ),
        .I1(\m_d_reg[11]_i_11_n_5 ),
        .I2(\m_d_reg[11]_i_12_n_5 ),
        .O(\m_d[7]_i_2_n_0 ));
  (* HLUTNM = "lutpair5" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_d[7]_i_3 
       (.I0(\m_d_reg[11]_i_11_n_6 ),
        .I1(\m_d_reg[11]_i_12_n_6 ),
        .O(\m_d[7]_i_3_n_0 ));
  (* HLUTNM = "lutpair7" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \m_d[7]_i_6 
       (.I0(\m_d_reg[11]_i_10_n_4 ),
        .I1(\m_d_reg[11]_i_11_n_4 ),
        .I2(\m_d_reg[11]_i_12_n_4 ),
        .I3(\m_d[7]_i_2_n_0 ),
        .O(\m_d[7]_i_6_n_0 ));
  (* HLUTNM = "lutpair6" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \m_d[7]_i_7 
       (.I0(\m_d_reg[11]_i_10_n_5 ),
        .I1(\m_d_reg[11]_i_11_n_5 ),
        .I2(\m_d_reg[11]_i_12_n_5 ),
        .I3(\m_d[7]_i_3_n_0 ),
        .O(\m_d[7]_i_7_n_0 ));
  (* HLUTNM = "lutpair5" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \m_d[7]_i_8 
       (.I0(\m_d_reg[11]_i_11_n_6 ),
        .I1(\m_d_reg[11]_i_12_n_6 ),
        .O(\m_d[7]_i_8_n_0 ));
  FDRE \m_d_reg[10] 
       (.C(clk),
        .CE(m_d0),
        .D(\m_d_reg[11]_i_1_n_5 ),
        .Q(m_d[10]),
        .R(1'b0));
  FDRE \m_d_reg[11] 
       (.C(clk),
        .CE(m_d0),
        .D(\m_d_reg[11]_i_1_n_4 ),
        .Q(m_d[11]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_d_reg[11]_i_1 
       (.CI(\m_d_reg[7]_i_1_n_0 ),
        .CO({\m_d_reg[11]_i_1_n_0 ,\NLW_m_d_reg[11]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_d[11]_i_2_n_0 ,\m_d[11]_i_3_n_0 ,\m_d[11]_i_4_n_0 ,\m_d[11]_i_5_n_0 }),
        .O({\m_d_reg[11]_i_1_n_4 ,\m_d_reg[11]_i_1_n_5 ,\m_d_reg[11]_i_1_n_6 ,\m_d_reg[11]_i_1_n_7 }),
        .S({\m_d[11]_i_6_n_0 ,\m_d[11]_i_7_n_0 ,\m_d[11]_i_8_n_0 ,\m_d[11]_i_9_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_d_reg[11]_i_10 
       (.CI(1'b0),
        .CO({\m_d_reg[11]_i_10_n_0 ,\NLW_m_d_reg[11]_i_10_CO_UNCONNECTED [2:0]}),
        .CYINIT(t_c2[8]),
        .DI({\m_d[11]_i_13_n_0 ,1'b0,1'b0,1'b0}),
        .O({\m_d_reg[11]_i_10_n_4 ,\m_d_reg[11]_i_10_n_5 ,\NLW_m_d_reg[11]_i_10_O_UNCONNECTED [1:0]}),
        .S({\m_d[11]_i_14_n_0 ,\m_d[11]_i_15_n_0 ,1'b0,1'b0}));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_d_reg[11]_i_11 
       (.CI(1'b0),
        .CO({\m_d_reg[11]_i_11_n_0 ,\NLW_m_d_reg[11]_i_11_CO_UNCONNECTED [2:0]}),
        .CYINIT(t_c2[8]),
        .DI({t_c2[8],\m_d[11]_i_17_n_0 ,\m_d[11]_i_18_n_0 ,t_c2[8]}),
        .O({\m_d_reg[11]_i_11_n_4 ,\m_d_reg[11]_i_11_n_5 ,\m_d_reg[11]_i_11_n_6 ,\NLW_m_d_reg[11]_i_11_O_UNCONNECTED [0]}),
        .S({\m_d[11]_i_20_n_0 ,\m_d[11]_i_21_n_0 ,\m_d[11]_i_22_n_0 ,t_c2[8]}));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_d_reg[11]_i_12 
       (.CI(1'b0),
        .CO(\NLW_m_d_reg[11]_i_12_CO_UNCONNECTED [3:0]),
        .CYINIT(t_c2[8]),
        .DI({t_c2[8],t_c2[8],t_c2[8],t_c2[8]}),
        .O({\m_d_reg[11]_i_12_n_4 ,\m_d_reg[11]_i_12_n_5 ,\m_d_reg[11]_i_12_n_6 ,\NLW_m_d_reg[11]_i_12_O_UNCONNECTED [0]}),
        .S({t_c2[8],t_c2[8],t_c2[8],t_c2[8]}));
  FDRE \m_d_reg[12] 
       (.C(clk),
        .CE(m_d0),
        .D(\m_d_reg[15]_i_1_n_7 ),
        .Q(m_d[12]),
        .R(1'b0));
  FDRE \m_d_reg[13] 
       (.C(clk),
        .CE(m_d0),
        .D(\m_d_reg[15]_i_1_n_6 ),
        .Q(m_d[13]),
        .R(1'b0));
  FDRE \m_d_reg[14] 
       (.C(clk),
        .CE(m_d0),
        .D(\m_d_reg[15]_i_1_n_5 ),
        .Q(m_d[14]),
        .R(1'b0));
  FDRE \m_d_reg[15] 
       (.C(clk),
        .CE(m_d0),
        .D(\m_d_reg[15]_i_1_n_4 ),
        .Q(m_d[15]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_d_reg[15]_i_1 
       (.CI(\m_d_reg[11]_i_1_n_0 ),
        .CO({\m_d_reg[15]_i_1_n_0 ,\NLW_m_d_reg[15]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_d[15]_i_2_n_0 ,\m_d[15]_i_3_n_0 ,\m_d[15]_i_4_n_0 ,\m_d[15]_i_5_n_0 }),
        .O({\m_d_reg[15]_i_1_n_4 ,\m_d_reg[15]_i_1_n_5 ,\m_d_reg[15]_i_1_n_6 ,\m_d_reg[15]_i_1_n_7 }),
        .S({\m_d[15]_i_6_n_0 ,\m_d[15]_i_7_n_0 ,\m_d[15]_i_8_n_0 ,\m_d[15]_i_9_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_d_reg[15]_i_10 
       (.CI(\m_d_reg[11]_i_10_n_0 ),
        .CO({\m_d_reg[15]_i_10_n_0 ,\NLW_m_d_reg[15]_i_10_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_d[15]_i_13_n_0 ,\m_d[15]_i_14_n_0 ,\m_d[15]_i_15_n_0 ,\m_d[15]_i_16_n_0 }),
        .O({\m_d_reg[15]_i_10_n_4 ,\m_d_reg[15]_i_10_n_5 ,\m_d_reg[15]_i_10_n_6 ,\m_d_reg[15]_i_10_n_7 }),
        .S({\m_d[15]_i_17_n_0 ,\m_d[15]_i_18_n_0 ,\m_d[15]_i_19_n_0 ,\m_d[15]_i_20_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_d_reg[15]_i_11 
       (.CI(\m_d_reg[11]_i_11_n_0 ),
        .CO({\m_d_reg[15]_i_11_n_0 ,\NLW_m_d_reg[15]_i_11_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({t_c2[8],t_c2[8],t_c2[8],t_c2[8]}),
        .O({\m_d_reg[15]_i_11_n_4 ,\m_d_reg[15]_i_11_n_5 ,\m_d_reg[15]_i_11_n_6 ,\m_d_reg[15]_i_11_n_7 }),
        .S({\m_d[15]_i_25_n_0 ,\m_d[15]_i_26_n_0 ,\m_d[15]_i_27_n_0 ,\m_d[15]_i_28_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_d_reg[15]_i_12 
       (.CI(1'b0),
        .CO(\NLW_m_d_reg[15]_i_12_CO_UNCONNECTED [3:0]),
        .CYINIT(t_c2[8]),
        .DI({t_c2[8],t_c2[8],t_c2[8],t_c2[8]}),
        .O({\m_d_reg[15]_i_12_n_4 ,\m_d_reg[15]_i_12_n_5 ,\NLW_m_d_reg[15]_i_12_O_UNCONNECTED [1:0]}),
        .S({t_c2[8],t_c2[8],t_c2[8],t_c2[8]}));
  FDRE \m_d_reg[16] 
       (.C(clk),
        .CE(m_d0),
        .D(\m_d_reg[19]_i_1_n_7 ),
        .Q(m_d[16]),
        .R(1'b0));
  FDRE \m_d_reg[17] 
       (.C(clk),
        .CE(m_d0),
        .D(\m_d_reg[19]_i_1_n_6 ),
        .Q(m_d[17]),
        .R(1'b0));
  FDRE \m_d_reg[18] 
       (.C(clk),
        .CE(m_d0),
        .D(\m_d_reg[19]_i_1_n_5 ),
        .Q(m_d[18]),
        .R(1'b0));
  FDRE \m_d_reg[19] 
       (.C(clk),
        .CE(m_d0),
        .D(\m_d_reg[19]_i_1_n_4 ),
        .Q(m_d[19]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_d_reg[19]_i_1 
       (.CI(\m_d_reg[15]_i_1_n_0 ),
        .CO({\m_d_reg[19]_i_1_n_0 ,\NLW_m_d_reg[19]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_d[19]_i_2_n_0 ,\m_d[19]_i_3_n_0 ,\m_d[19]_i_4_n_0 ,\m_d[19]_i_5_n_0 }),
        .O({\m_d_reg[19]_i_1_n_4 ,\m_d_reg[19]_i_1_n_5 ,\m_d_reg[19]_i_1_n_6 ,\m_d_reg[19]_i_1_n_7 }),
        .S({\m_d[19]_i_6_n_0 ,\m_d[19]_i_7_n_0 ,\m_d[19]_i_8_n_0 ,\m_d[19]_i_9_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_d_reg[19]_i_10 
       (.CI(\m_d_reg[15]_i_10_n_0 ),
        .CO({\m_d_reg[19]_i_10_n_0 ,\NLW_m_d_reg[19]_i_10_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_d[19]_i_13_n_0 ,\m_d[19]_i_14_n_0 ,\m_d[19]_i_15_n_0 ,\m_d[19]_i_16_n_0 }),
        .O({\m_d_reg[19]_i_10_n_4 ,\m_d_reg[19]_i_10_n_5 ,\m_d_reg[19]_i_10_n_6 ,\m_d_reg[19]_i_10_n_7 }),
        .S({\m_d[19]_i_17_n_0 ,\m_d[19]_i_18_n_0 ,\m_d[19]_i_19_n_0 ,\m_d[19]_i_20_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_d_reg[19]_i_11 
       (.CI(\m_d_reg[15]_i_11_n_0 ),
        .CO({\m_d_reg[19]_i_11_n_0 ,\NLW_m_d_reg[19]_i_11_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({t_c2[8],t_c2[8],t_c2[8],t_c2[8]}),
        .O({\m_d_reg[19]_i_11_n_4 ,\m_d_reg[19]_i_11_n_5 ,\m_d_reg[19]_i_11_n_6 ,\m_d_reg[19]_i_11_n_7 }),
        .S({\m_d[19]_i_25_n_0 ,\m_d[19]_i_26_n_0 ,\m_d[19]_i_27_n_0 ,\m_d[19]_i_28_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_d_reg[19]_i_12 
       (.CI(1'b0),
        .CO(\NLW_m_d_reg[19]_i_12_CO_UNCONNECTED [3:0]),
        .CYINIT(t_c2[8]),
        .DI({t_c2[8],t_c2[8],t_c2[8],t_c2[8]}),
        .O({\m_d_reg[19]_i_12_n_4 ,\m_d_reg[19]_i_12_n_5 ,\m_d_reg[19]_i_12_n_6 ,\NLW_m_d_reg[19]_i_12_O_UNCONNECTED [0]}),
        .S({t_c2[8],t_c2[8],t_c2[8],t_c2[8]}));
  FDRE \m_d_reg[20] 
       (.C(clk),
        .CE(m_d0),
        .D(\m_d_reg[23]_i_1_n_7 ),
        .Q(m_d[20]),
        .R(1'b0));
  FDRE \m_d_reg[21] 
       (.C(clk),
        .CE(m_d0),
        .D(\m_d_reg[23]_i_1_n_6 ),
        .Q(m_d[21]),
        .R(1'b0));
  FDRE \m_d_reg[22] 
       (.C(clk),
        .CE(m_d0),
        .D(\m_d_reg[23]_i_1_n_5 ),
        .Q(m_d[22]),
        .R(1'b0));
  FDRE \m_d_reg[23] 
       (.C(clk),
        .CE(m_d0),
        .D(\m_d_reg[23]_i_1_n_4 ),
        .Q(m_d[23]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_d_reg[23]_i_1 
       (.CI(\m_d_reg[19]_i_1_n_0 ),
        .CO({\m_d_reg[23]_i_1_n_0 ,\NLW_m_d_reg[23]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({t_c2[8],\m_d[23]_i_3_n_0 ,\m_d[23]_i_4_n_0 ,\m_d[23]_i_5_n_0 }),
        .O({\m_d_reg[23]_i_1_n_4 ,\m_d_reg[23]_i_1_n_5 ,\m_d_reg[23]_i_1_n_6 ,\m_d_reg[23]_i_1_n_7 }),
        .S({\m_d_reg[24]_i_5_n_4 ,\m_d[23]_i_7_n_0 ,\m_d[23]_i_8_n_0 ,\m_d[23]_i_9_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_d_reg[23]_i_10 
       (.CI(\m_d_reg[19]_i_10_n_0 ),
        .CO({\m_d_reg[23]_i_10_n_0 ,\NLW_m_d_reg[23]_i_10_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_d[23]_i_13_n_0 ,\m_d[23]_i_14_n_0 ,\m_d[23]_i_15_n_0 ,\m_d[23]_i_16_n_0 }),
        .O({\m_d_reg[23]_i_10_n_4 ,\m_d_reg[23]_i_10_n_5 ,\m_d_reg[23]_i_10_n_6 ,\m_d_reg[23]_i_10_n_7 }),
        .S({\m_d[23]_i_17_n_0 ,\m_d[23]_i_18_n_0 ,\m_d[23]_i_19_n_0 ,\m_d[23]_i_20_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_d_reg[23]_i_11 
       (.CI(\m_d_reg[19]_i_11_n_0 ),
        .CO({\m_d_reg[23]_i_11_n_0 ,\NLW_m_d_reg[23]_i_11_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({t_c2[8],t_c2[8],t_c2[8],t_c2[8]}),
        .O({\m_d_reg[23]_i_11_n_4 ,\m_d_reg[23]_i_11_n_5 ,\m_d_reg[23]_i_11_n_6 ,\m_d_reg[23]_i_11_n_7 }),
        .S({\m_d[23]_i_25_n_0 ,\m_d[23]_i_26_n_0 ,\m_d[23]_i_27_n_0 ,\m_d[23]_i_28_n_0 }));
  FDRE \m_d_reg[24] 
       (.C(clk),
        .CE(m_d0),
        .D(\m_d_reg[24]_i_1_n_7 ),
        .Q(m_d[24]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_d_reg[24]_i_1 
       (.CI(\m_d_reg[23]_i_1_n_0 ),
        .CO(\NLW_m_d_reg[24]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_m_d_reg[24]_i_1_O_UNCONNECTED [3:1],\m_d_reg[24]_i_1_n_7 }),
        .S({1'b0,1'b0,1'b0,t_c2[8]}));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_d_reg[24]_i_4 
       (.CI(\m_d_reg[23]_i_11_n_0 ),
        .CO(\NLW_m_d_reg[24]_i_4_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,t_c2[8]}),
        .O({\NLW_m_d_reg[24]_i_4_O_UNCONNECTED [3:2],\m_d_reg[24]_i_4_n_6 ,\m_d_reg[24]_i_4_n_7 }),
        .S({1'b0,1'b0,1'b0,\m_d[24]_i_10_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_d_reg[24]_i_5 
       (.CI(\m_d_reg[23]_i_10_n_0 ),
        .CO(\NLW_m_d_reg[24]_i_5_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({t_c2[8],\m_d[24]_i_12_n_0 ,\m_d[24]_i_13_n_0 ,\m_d[24]_i_14_n_0 }),
        .O({\m_d_reg[24]_i_5_n_4 ,\m_d_reg[24]_i_5_n_5 ,\m_d_reg[24]_i_5_n_6 ,\m_d_reg[24]_i_5_n_7 }),
        .S({t_c2[8],\m_d[24]_i_16_n_0 ,\m_d[24]_i_17_n_0 ,\m_d[24]_i_18_n_0 }));
  FDRE \m_d_reg[5] 
       (.C(clk),
        .CE(m_d0),
        .D(\m_d_reg[7]_i_1_n_6 ),
        .Q(m_d[5]),
        .R(1'b0));
  FDRE \m_d_reg[6] 
       (.C(clk),
        .CE(m_d0),
        .D(\m_d_reg[7]_i_1_n_5 ),
        .Q(m_d[6]),
        .R(1'b0));
  FDRE \m_d_reg[7] 
       (.C(clk),
        .CE(m_d0),
        .D(\m_d_reg[7]_i_1_n_4 ),
        .Q(m_d[7]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_d_reg[7]_i_1 
       (.CI(1'b0),
        .CO({\m_d_reg[7]_i_1_n_0 ,\NLW_m_d_reg[7]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(t_c2[8]),
        .DI({\m_d[7]_i_2_n_0 ,\m_d[7]_i_3_n_0 ,t_c2[8],t_c2[8]}),
        .O({\m_d_reg[7]_i_1_n_4 ,\m_d_reg[7]_i_1_n_5 ,\m_d_reg[7]_i_1_n_6 ,\NLW_m_d_reg[7]_i_1_O_UNCONNECTED [0]}),
        .S({\m_d[7]_i_6_n_0 ,\m_d[7]_i_7_n_0 ,\m_d[7]_i_8_n_0 ,t_c2[8]}));
  FDRE \m_d_reg[8] 
       (.C(clk),
        .CE(m_d0),
        .D(\m_d_reg[11]_i_1_n_7 ),
        .Q(m_d[8]),
        .R(1'b0));
  FDRE \m_d_reg[9] 
       (.C(clk),
        .CE(m_d0),
        .D(\m_d_reg[11]_i_1_n_6 ),
        .Q(m_d[9]),
        .R(1'b0));
  LUT3 #(
    .INIT(8'h80)) 
    \ml_reg[1]_srl2___g_exp.u_exp_g_pla.u_pla_last_b_reg_r_i_1 
       (.I0(exp_e_last),
        .I1(\FSM_onehot_state_reg[0]_0 [1]),
        .I2(exp_e_vld),
        .O(p_2_out));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT2 #(
    .INIT(4'h8)) 
    ml_reg_gate
       (.I0(\ml_reg[3] ),
        .I1(last_c_reg_r_n_0),
        .O(\ml_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r ));
  LUT2 #(
    .INIT(4'h8)) 
    \mv_reg[1]_srl2___g_exp.u_exp_g_pla.u_pla_last_b_reg_r_i_1 
       (.I0(exp_e_vld),
        .I1(\FSM_onehot_state_reg[0]_0 [1]),
        .O(mv0));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT2 #(
    .INIT(4'h8)) 
    mv_reg_gate
       (.I0(\mv_reg[3] ),
        .I1(last_c_reg_r_n_0),
        .O(\mv_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r ));
  LUT2 #(
    .INIT(4'h6)) 
    \s_e[11]_i_3 
       (.I0(m_d[11]),
        .I1(C[11]),
        .O(\s_e[11]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \s_e[11]_i_4 
       (.I0(m_d[10]),
        .I1(C[10]),
        .O(\s_e[11]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \s_e[11]_i_5 
       (.I0(m_d[9]),
        .I1(C[9]),
        .O(\s_e[11]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \s_e[11]_i_6 
       (.I0(m_d[8]),
        .I1(C[8]),
        .O(\s_e[11]_i_6_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \s_e[11]_i_8 
       (.I0(m_d[7]),
        .O(\s_e[11]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \s_e[15]_i_2 
       (.I0(m_d[15]),
        .I1(C[15]),
        .O(\s_e[15]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \s_e[15]_i_3 
       (.I0(m_d[14]),
        .I1(C[14]),
        .O(\s_e[15]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \s_e[15]_i_4 
       (.I0(m_d[13]),
        .I1(C[13]),
        .O(\s_e[15]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \s_e[15]_i_5 
       (.I0(m_d[12]),
        .I1(C[12]),
        .O(\s_e[15]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \s_e[19]_i_2 
       (.I0(m_d[19]),
        .I1(C[19]),
        .O(\s_e[19]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \s_e[19]_i_3 
       (.I0(m_d[18]),
        .I1(C[18]),
        .O(\s_e[19]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \s_e[19]_i_4 
       (.I0(m_d[17]),
        .I1(C[17]),
        .O(\s_e[19]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \s_e[19]_i_5 
       (.I0(m_d[16]),
        .I1(C[16]),
        .O(\s_e[19]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \s_e[23]_i_2 
       (.I0(m_d[23]),
        .I1(C[23]),
        .O(\s_e[23]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \s_e[23]_i_3 
       (.I0(m_d[22]),
        .I1(C[22]),
        .O(\s_e[23]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \s_e[23]_i_4 
       (.I0(m_d[21]),
        .I1(C[21]),
        .O(\s_e[23]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \s_e[23]_i_5 
       (.I0(m_d[20]),
        .I1(C[20]),
        .O(\s_e[23]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \s_e[25]_i_1 
       (.I0(vld_d),
        .I1(zero_d),
        .O(s_e0));
  FDRE \s_e_reg[10] 
       (.C(clk),
        .CE(s_e0),
        .D(\s_e_reg[11]_i_1_n_5 ),
        .Q(\s_e_reg_n_0_[10] ),
        .R(1'b0));
  FDRE \s_e_reg[11] 
       (.C(clk),
        .CE(s_e0),
        .D(\s_e_reg[11]_i_1_n_4 ),
        .Q(\s_e_reg_n_0_[11] ),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \s_e_reg[11]_i_1 
       (.CI(\s_e_reg[11]_i_2_n_0 ),
        .CO({\s_e_reg[11]_i_1_n_0 ,\NLW_s_e_reg[11]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(m_d[11:8]),
        .O({\s_e_reg[11]_i_1_n_4 ,\s_e_reg[11]_i_1_n_5 ,\s_e_reg[11]_i_1_n_6 ,\s_e_reg[11]_i_1_n_7 }),
        .S({\s_e[11]_i_3_n_0 ,\s_e[11]_i_4_n_0 ,\s_e[11]_i_5_n_0 ,\s_e[11]_i_6_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \s_e_reg[11]_i_2 
       (.CI(1'b0),
        .CO({\s_e_reg[11]_i_2_n_0 ,\NLW_s_e_reg[11]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(t_c2[8]),
        .DI({m_d[7],1'b0,1'b0,1'b0}),
        .O(\NLW_s_e_reg[11]_i_2_O_UNCONNECTED [3:0]),
        .S({\s_e[11]_i_8_n_0 ,m_d[6:5],t_c2[8]}));
  FDRE \s_e_reg[12] 
       (.C(clk),
        .CE(s_e0),
        .D(\s_e_reg[15]_i_1_n_7 ),
        .Q(\s_e_reg_n_0_[12] ),
        .R(1'b0));
  FDRE \s_e_reg[13] 
       (.C(clk),
        .CE(s_e0),
        .D(\s_e_reg[15]_i_1_n_6 ),
        .Q(\s_e_reg_n_0_[13] ),
        .R(1'b0));
  FDRE \s_e_reg[14] 
       (.C(clk),
        .CE(s_e0),
        .D(\s_e_reg[15]_i_1_n_5 ),
        .Q(\s_e_reg_n_0_[14] ),
        .R(1'b0));
  FDRE \s_e_reg[15] 
       (.C(clk),
        .CE(s_e0),
        .D(\s_e_reg[15]_i_1_n_4 ),
        .Q(\s_e_reg_n_0_[15] ),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \s_e_reg[15]_i_1 
       (.CI(\s_e_reg[11]_i_1_n_0 ),
        .CO({\s_e_reg[15]_i_1_n_0 ,\NLW_s_e_reg[15]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(m_d[15:12]),
        .O({\s_e_reg[15]_i_1_n_4 ,\s_e_reg[15]_i_1_n_5 ,\s_e_reg[15]_i_1_n_6 ,\s_e_reg[15]_i_1_n_7 }),
        .S({\s_e[15]_i_2_n_0 ,\s_e[15]_i_3_n_0 ,\s_e[15]_i_4_n_0 ,\s_e[15]_i_5_n_0 }));
  FDRE \s_e_reg[16] 
       (.C(clk),
        .CE(s_e0),
        .D(\s_e_reg[19]_i_1_n_7 ),
        .Q(\s_e_reg_n_0_[16] ),
        .R(1'b0));
  FDRE \s_e_reg[17] 
       (.C(clk),
        .CE(s_e0),
        .D(\s_e_reg[19]_i_1_n_6 ),
        .Q(\s_e_reg_n_0_[17] ),
        .R(1'b0));
  FDRE \s_e_reg[18] 
       (.C(clk),
        .CE(s_e0),
        .D(\s_e_reg[19]_i_1_n_5 ),
        .Q(\s_e_reg_n_0_[18] ),
        .R(1'b0));
  FDRE \s_e_reg[19] 
       (.C(clk),
        .CE(s_e0),
        .D(\s_e_reg[19]_i_1_n_4 ),
        .Q(\s_e_reg_n_0_[19] ),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \s_e_reg[19]_i_1 
       (.CI(\s_e_reg[15]_i_1_n_0 ),
        .CO({\s_e_reg[19]_i_1_n_0 ,\NLW_s_e_reg[19]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(m_d[19:16]),
        .O({\s_e_reg[19]_i_1_n_4 ,\s_e_reg[19]_i_1_n_5 ,\s_e_reg[19]_i_1_n_6 ,\s_e_reg[19]_i_1_n_7 }),
        .S({\s_e[19]_i_2_n_0 ,\s_e[19]_i_3_n_0 ,\s_e[19]_i_4_n_0 ,\s_e[19]_i_5_n_0 }));
  FDRE \s_e_reg[20] 
       (.C(clk),
        .CE(s_e0),
        .D(\s_e_reg[23]_i_1_n_7 ),
        .Q(\s_e_reg_n_0_[20] ),
        .R(1'b0));
  FDRE \s_e_reg[21] 
       (.C(clk),
        .CE(s_e0),
        .D(\s_e_reg[23]_i_1_n_6 ),
        .Q(\s_e_reg_n_0_[21] ),
        .R(1'b0));
  FDRE \s_e_reg[22] 
       (.C(clk),
        .CE(s_e0),
        .D(\s_e_reg[23]_i_1_n_5 ),
        .Q(\s_e_reg_n_0_[22] ),
        .R(1'b0));
  FDRE \s_e_reg[23] 
       (.C(clk),
        .CE(s_e0),
        .D(\s_e_reg[23]_i_1_n_4 ),
        .Q(\s_e_reg_n_0_[23] ),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \s_e_reg[23]_i_1 
       (.CI(\s_e_reg[19]_i_1_n_0 ),
        .CO({\s_e_reg[23]_i_1_n_0 ,\NLW_s_e_reg[23]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(m_d[23:20]),
        .O({\s_e_reg[23]_i_1_n_4 ,\s_e_reg[23]_i_1_n_5 ,\s_e_reg[23]_i_1_n_6 ,\s_e_reg[23]_i_1_n_7 }),
        .S({\s_e[23]_i_2_n_0 ,\s_e[23]_i_3_n_0 ,\s_e[23]_i_4_n_0 ,\s_e[23]_i_5_n_0 }));
  FDRE \s_e_reg[24] 
       (.C(clk),
        .CE(s_e0),
        .D(\s_e_reg[25]_i_2_n_7 ),
        .Q(\s_e_reg_n_0_[24] ),
        .R(1'b0));
  FDRE \s_e_reg[25] 
       (.C(clk),
        .CE(s_e0),
        .D(\s_e_reg[25]_i_2_n_6 ),
        .Q(\s_e_reg_n_0_[25] ),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \s_e_reg[25]_i_2 
       (.CI(\s_e_reg[23]_i_1_n_0 ),
        .CO(\NLW_s_e_reg[25]_i_2_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_s_e_reg[25]_i_2_O_UNCONNECTED [3:2],\s_e_reg[25]_i_2_n_6 ,\s_e_reg[25]_i_2_n_7 }),
        .S({1'b0,1'b0,1'b0,m_d[24]}));
  FDRE \s_e_reg[8] 
       (.C(clk),
        .CE(s_e0),
        .D(\s_e_reg[11]_i_1_n_7 ),
        .Q(\s_e_reg_n_0_[8] ),
        .R(1'b0));
  FDRE \s_e_reg[9] 
       (.C(clk),
        .CE(s_e0),
        .D(\s_e_reg[11]_i_1_n_6 ),
        .Q(\s_e_reg_n_0_[9] ),
        .R(1'b0));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \t_a[5]_i_1 
       (.I0(Q[0]),
        .I1(Q[7]),
        .I2(sc_vld),
        .I3(sc_zero),
        .I4(t_a[5]),
        .O(\t_a[5]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \t_a[6]_i_1 
       (.I0(Q[1]),
        .I1(Q[7]),
        .I2(sc_vld),
        .I3(sc_zero),
        .I4(t_a[6]),
        .O(\t_a[6]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \t_a[7]_i_1 
       (.I0(Q[7]),
        .I1(sc_vld),
        .I2(sc_zero),
        .I3(t_a[7]),
        .O(\t_a[7]_i_1_n_0 ));
  FDRE \t_a_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(\t_a[5]_i_1_n_0 ),
        .Q(t_a[5]),
        .R(1'b0));
  FDRE \t_a_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(\t_a[6]_i_1_n_0 ),
        .Q(t_a[6]),
        .R(1'b0));
  FDRE \t_a_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(\t_a[7]_i_1_n_0 ),
        .Q(t_a[7]),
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
  FDRE \t_c2_reg[5] 
       (.C(clk),
        .CE(w_c0),
        .D(t_b[5]),
        .Q(t_c2[5]),
        .R(1'b0));
  FDRE \t_c2_reg[6] 
       (.C(clk),
        .CE(w_c0),
        .D(t_b[6]),
        .Q(t_c2[6]),
        .R(1'b0));
  FDRE \t_c2_reg[7] 
       (.C(clk),
        .CE(w_c0),
        .D(t_b[7]),
        .Q(t_c2[7]),
        .R(1'b0));
  softmax_pla_rom u_rom
       (.d1({d1[20:16],d1[3:0]}),
        .idx_a(idx_a),
        .\idx_a_reg[2] (u_rom_n_23),
        .\idx_a_reg[2]_0 (u_rom_n_26),
        .\idx_a_reg[2]_1 (u_rom_n_27),
        .\idx_a_reg[2]_2 (u_rom_n_28),
        .\idx_a_reg[2]_3 (u_rom_n_29),
        .\idx_a_reg[2]_4 (u_rom_n_30),
        .\idx_a_reg[4] (u_rom_n_9),
        .\idx_a_reg[4]_0 (u_rom_n_10),
        .\idx_a_reg[4]_1 (u_rom_n_11),
        .\idx_a_reg[4]_10 (u_rom_n_20),
        .\idx_a_reg[4]_11 (u_rom_n_21),
        .\idx_a_reg[4]_12 (u_rom_n_22),
        .\idx_a_reg[4]_13 (u_rom_n_24),
        .\idx_a_reg[4]_14 (u_rom_n_25),
        .\idx_a_reg[4]_2 (u_rom_n_12),
        .\idx_a_reg[4]_3 (u_rom_n_13),
        .\idx_a_reg[4]_4 (u_rom_n_14),
        .\idx_a_reg[4]_5 (u_rom_n_15),
        .\idx_a_reg[4]_6 (u_rom_n_16),
        .\idx_a_reg[4]_7 (u_rom_n_17),
        .\idx_a_reg[4]_8 (u_rom_n_18),
        .\idx_a_reg[4]_9 (u_rom_n_19));
  FDRE vld_a_reg
       (.C(clk),
        .CE(1'b1),
        .D(sc_vld),
        .Q(vld_a),
        .R(rst_n_0));
  FDRE vld_b_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_a),
        .Q(vld_b),
        .R(rst_n_0));
  FDRE vld_c_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_b),
        .Q(vld_c),
        .R(rst_n_0));
  FDRE vld_d_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_c),
        .Q(vld_d),
        .R(rst_n_0));
  FDRE vld_e_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_d),
        .Q(vld_e),
        .R(rst_n_0));
  FDRE vld_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(vld_e),
        .Q(exp_e_vld),
        .R(rst_n_0));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[0] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(d1[16]),
        .Q(w_b[0]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[10] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(u_rom_n_23),
        .Q(w_b[10]),
        .R(\b_b[15]_i_1_n_0 ));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[11] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(u_rom_n_24),
        .Q(w_b[11]),
        .R(\b_b[15]_i_1_n_0 ));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[12] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(u_rom_n_25),
        .Q(w_b[12]),
        .R(\b_b[15]_i_1_n_0 ));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[13] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(u_rom_n_30),
        .Q(w_b[13]),
        .R(\b_b[15]_i_1_n_0 ));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[14] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(u_rom_n_29),
        .Q(w_b[14]),
        .R(\b_b[15]_i_1_n_0 ));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[15] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(u_rom_n_26),
        .Q(w_b[15]),
        .R(\b_b[15]_i_1_n_0 ));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[1] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(d1[17]),
        .Q(w_b[1]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[2] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(d1[18]),
        .Q(w_b[2]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[3] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(d1[19]),
        .Q(w_b[3]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[4] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(d1[20]),
        .Q(w_b[4]),
        .R(1'b0));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[5] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(u_rom_n_18),
        .Q(w_b[5]),
        .R(\b_b[15]_i_1_n_0 ));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[6] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(u_rom_n_19),
        .Q(w_b[6]),
        .R(\b_b[15]_i_1_n_0 ));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[7] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(u_rom_n_20),
        .Q(w_b[7]),
        .R(\b_b[15]_i_1_n_0 ));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[8] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(u_rom_n_21),
        .Q(w_b[8]),
        .R(\b_b[15]_i_1_n_0 ));
  (* KEEP = "yes" *) 
  FDRE \w_b_reg[9] 
       (.C(clk),
        .CE(w_b_reg0),
        .D(u_rom_n_22),
        .Q(w_b[9]),
        .R(\b_b[15]_i_1_n_0 ));
  FDRE \w_c_reg[0] 
       (.C(clk),
        .CE(w_c0),
        .D(w_b[0]),
        .Q(w_c[0]),
        .R(1'b0));
  FDRE \w_c_reg[10] 
       (.C(clk),
        .CE(w_c0),
        .D(w_b[10]),
        .Q(w_c[10]),
        .R(1'b0));
  FDRE \w_c_reg[11] 
       (.C(clk),
        .CE(w_c0),
        .D(w_b[11]),
        .Q(w_c[11]),
        .R(1'b0));
  FDRE \w_c_reg[12] 
       (.C(clk),
        .CE(w_c0),
        .D(w_b[12]),
        .Q(w_c[12]),
        .R(1'b0));
  FDRE \w_c_reg[13] 
       (.C(clk),
        .CE(w_c0),
        .D(w_b[13]),
        .Q(w_c[13]),
        .R(1'b0));
  FDRE \w_c_reg[14] 
       (.C(clk),
        .CE(w_c0),
        .D(w_b[14]),
        .Q(w_c[14]),
        .R(1'b0));
  FDRE \w_c_reg[15] 
       (.C(clk),
        .CE(w_c0),
        .D(w_b[15]),
        .Q(w_c[15]),
        .R(1'b0));
  FDRE \w_c_reg[1] 
       (.C(clk),
        .CE(w_c0),
        .D(w_b[1]),
        .Q(w_c[1]),
        .R(1'b0));
  FDRE \w_c_reg[2] 
       (.C(clk),
        .CE(w_c0),
        .D(w_b[2]),
        .Q(w_c[2]),
        .R(1'b0));
  FDRE \w_c_reg[3] 
       (.C(clk),
        .CE(w_c0),
        .D(w_b[3]),
        .Q(w_c[3]),
        .R(1'b0));
  FDRE \w_c_reg[4] 
       (.C(clk),
        .CE(w_c0),
        .D(w_b[4]),
        .Q(w_c[4]),
        .R(1'b0));
  FDRE \w_c_reg[5] 
       (.C(clk),
        .CE(w_c0),
        .D(w_b[5]),
        .Q(w_c[5]),
        .R(1'b0));
  FDRE \w_c_reg[6] 
       (.C(clk),
        .CE(w_c0),
        .D(w_b[6]),
        .Q(w_c[6]),
        .R(1'b0));
  FDRE \w_c_reg[7] 
       (.C(clk),
        .CE(w_c0),
        .D(w_b[7]),
        .Q(w_c[7]),
        .R(1'b0));
  FDRE \w_c_reg[8] 
       (.C(clk),
        .CE(w_c0),
        .D(w_b[8]),
        .Q(w_c[8]),
        .R(1'b0));
  FDRE \w_c_reg[9] 
       (.C(clk),
        .CE(w_c0),
        .D(w_b[9]),
        .Q(w_c[9]),
        .R(1'b0));
  FDRE zero_a_reg
       (.C(clk),
        .CE(1'b1),
        .D(zero_a_reg_0),
        .Q(zero_a),
        .R(1'b0));
  (* \PinAttr:I2:HOLD_DETOUR  = "194" *) 
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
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
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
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
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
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
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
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
    last_o_reg,
    acc0,
    p_2_out,
    mv0,
    mul_b,
    \e_q_reg[3] ,
    \e_q_reg[7] ,
    \e_q_reg[11] ,
    \e_q_reg[15] ,
    \e_q_reg[16] ,
    \acc_reg[23] ,
    \acc_reg[24] ,
    \mv_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r ,
    \ml_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r ,
    E,
    clk,
    zero_reg,
    Q,
    S,
    \u_reg[11] ,
    \u_reg[11]_0 ,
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
    \acc_reg[11]_1 ,
    \acc_reg[11]_2 ,
    \acc_reg[15] ,
    \acc_reg[15]_0 ,
    \acc_reg[15]_1 ,
    \acc_reg[15]_2 ,
    acc_reg,
    iss_run,
    \FSM_onehot_state_reg[0] ,
    \FSM_onehot_state_reg[0]_0 ,
    start,
    s_axis_tlast,
    wr_is_last,
    s_axis_tvalid,
    rst_n,
    \b1_reg[16] ,
    sel0,
    l1,
    \mv_reg[3] ,
    \ml_reg[3] ,
    D);
  output rst_n_0;
  output [0:0]CO;
  output [0:0]O;
  output [0:0]last_o_reg;
  output acc0;
  output [0:0]p_2_out;
  output mv0;
  output [16:0]mul_b;
  output [3:0]\e_q_reg[3] ;
  output [3:0]\e_q_reg[7] ;
  output [3:0]\e_q_reg[11] ;
  output [3:0]\e_q_reg[15] ;
  output [3:0]\e_q_reg[16] ;
  output [3:0]\acc_reg[23] ;
  output [0:0]\acc_reg[24] ;
  output \mv_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r ;
  output \ml_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r ;
  input [0:0]E;
  input clk;
  input zero_reg;
  input [6:0]Q;
  input [3:0]S;
  input [0:0]\u_reg[11] ;
  input [3:0]\u_reg[11]_0 ;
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
  input \acc_reg[11]_1 ;
  input \acc_reg[11]_2 ;
  input \acc_reg[15] ;
  input \acc_reg[15]_0 ;
  input \acc_reg[15]_1 ;
  input \acc_reg[15]_2 ;
  input [0:0]acc_reg;
  input iss_run;
  input \FSM_onehot_state_reg[0] ;
  input [4:0]\FSM_onehot_state_reg[0]_0 ;
  input start;
  input s_axis_tlast;
  input wr_is_last;
  input s_axis_tvalid;
  input rst_n;
  input [16:0]\b1_reg[16] ;
  input [7:0]sel0;
  input l1;
  input \mv_reg[3] ;
  input \ml_reg[3] ;
  input [0:0]D;

  wire [0:0]CO;
  wire [0:0]D;
  wire [0:0]E;
  wire \FSM_onehot_state_reg[0] ;
  wire [4:0]\FSM_onehot_state_reg[0]_0 ;
  wire [0:0]O;
  wire [6:0]Q;
  wire [3:0]S;
  wire acc0;
  wire [0:0]acc_reg;
  wire \acc_reg[11] ;
  wire \acc_reg[11]_0 ;
  wire \acc_reg[11]_1 ;
  wire \acc_reg[11]_2 ;
  wire \acc_reg[15] ;
  wire \acc_reg[15]_0 ;
  wire \acc_reg[15]_1 ;
  wire \acc_reg[15]_2 ;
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
  wire [3:0]\e_q_reg[11] ;
  wire [3:0]\e_q_reg[15] ;
  wire [3:0]\e_q_reg[16] ;
  wire [3:0]\e_q_reg[3] ;
  wire [3:0]\e_q_reg[7] ;
  wire \g_sub.u_sub_n_4 ;
  wire idx_a0;
  wire iss_run;
  wire l1;
  wire last_a0;
  wire [0:0]last_o_reg;
  wire \ml_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r ;
  wire \ml_reg[3] ;
  wire [16:0]mul_b;
  wire mv0;
  wire \mv_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r ;
  wire \mv_reg[3] ;
  wire [0:0]p_2_out;
  wire rst_n;
  wire rst_n_0;
  wire s_axis_tlast;
  wire s_axis_tvalid;
  wire [12:5]sc_u;
  wire sc_vld;
  wire sc_zero;
  wire [7:0]sel0;
  wire start;
  wire [0:0]\u_reg[11] ;
  wire [3:0]\u_reg[11]_0 ;
  wire wr_is_last;
  wire zero_a;
  wire zero_reg;

  softmax_exp_pla \g_pla.u_pla 
       (.\FSM_onehot_state_reg[0] (\FSM_onehot_state_reg[0] ),
        .\FSM_onehot_state_reg[0]_0 (\FSM_onehot_state_reg[0]_0 ),
        .Q(sc_u),
        .acc0(acc0),
        .acc_reg(acc_reg),
        .\acc_reg[11] (\acc_reg[11] ),
        .\acc_reg[11]_0 (\acc_reg[11]_0 ),
        .\acc_reg[11]_1 (\acc_reg[11]_1 ),
        .\acc_reg[11]_2 (\acc_reg[11]_2 ),
        .\acc_reg[15] (\acc_reg[15] ),
        .\acc_reg[15]_0 (\acc_reg[15]_0 ),
        .\acc_reg[15]_1 (\acc_reg[15]_1 ),
        .\acc_reg[15]_2 (\acc_reg[15]_2 ),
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
        .\e_q_reg[11]_0 (\e_q_reg[11] ),
        .\e_q_reg[15]_0 (\e_q_reg[15] ),
        .\e_q_reg[16]_0 (\e_q_reg[16] ),
        .\e_q_reg[3]_0 (\e_q_reg[3] ),
        .\e_q_reg[7]_0 (\e_q_reg[7] ),
        .idx_a0(idx_a0),
        .iss_run(iss_run),
        .last_a0(last_a0),
        .last_o_reg_0(last_o_reg),
        .\ml_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r (\ml_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r ),
        .\ml_reg[3] (\ml_reg[3] ),
        .mul_b(mul_b),
        .mv0(mv0),
        .\mv_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r (\mv_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r ),
        .\mv_reg[3] (\mv_reg[3] ),
        .p_2_out(p_2_out),
        .rst_n(rst_n),
        .rst_n_0(rst_n_0),
        .s_axis_tlast(s_axis_tlast),
        .s_axis_tvalid(s_axis_tvalid),
        .sc_vld(sc_vld),
        .sc_zero(sc_zero),
        .sel0(sel0),
        .start(start),
        .wr_is_last(wr_is_last),
        .zero_a(zero_a),
        .zero_a_reg_0(\g_sub.u_sub_n_4 ));
  softmax_sub_clamp \g_sub.u_sub 
       (.CO(CO),
        .D(D),
        .E(E),
        .O(O),
        .Q(Q),
        .S(S),
        .clk(clk),
        .idx_a0(idx_a0),
        .l1(l1),
        .last_a0(last_a0),
        .last_o_reg_0(rst_n_0),
        .sc_vld(sc_vld),
        .sc_zero(sc_zero),
        .\u_reg[11]_0 (\u_reg[11] ),
        .\u_reg[11]_1 (\u_reg[11]_0 ),
        .\u_reg[12]_0 (sc_u),
        .zero_a(zero_a),
        .zero_reg_0(\g_sub.u_sub_n_4 ),
        .zero_reg_1(zero_reg));
endmodule

module softmax_in_buf
   (\max_q_reg[7] ,
    D,
    E,
    \rdata_reg[7]_0 ,
    \rdata_reg[6]_0 ,
    S,
    O,
    \rdata_reg[7]_1 ,
    Q,
    \rdata_reg[7]_2 ,
    CO,
    \u_reg[11] ,
    clk,
    s_axis_tdata,
    \rdata_reg[0]_0 ,
    mem_reg_192_255_3_5_0,
    s_axis_tvalid);
  output \max_q_reg[7] ;
  output [0:0]D;
  output [0:0]E;
  output [3:0]\rdata_reg[7]_0 ;
  output [6:0]\rdata_reg[6]_0 ;
  output [3:0]S;
  input [0:0]O;
  input \rdata_reg[7]_1 ;
  input [2:0]Q;
  input [0:0]\rdata_reg[7]_2 ;
  input [0:0]CO;
  input [7:0]\u_reg[11] ;
  input clk;
  input [7:0]s_axis_tdata;
  input [7:0]\rdata_reg[0]_0 ;
  input [7:0]mem_reg_192_255_3_5_0;
  input s_axis_tvalid;

  wire [0:0]CO;
  wire [0:0]D;
  wire [0:0]E;
  wire [0:0]O;
  wire [2:0]Q;
  wire [3:0]S;
  wire clk;
  wire \max_q_reg[7] ;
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
  wire [6:0]\rdata_reg[6]_0 ;
  wire [3:0]\rdata_reg[7]_0 ;
  wire \rdata_reg[7]_1 ;
  wire [0:0]\rdata_reg[7]_2 ;
  wire [7:0]s_axis_tdata;
  wire s_axis_tvalid;
  wire [7:0]\u_reg[11] ;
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
    .INIT(16'h0008)) 
    mem_reg_0_63_0_2_i_1
       (.I0(s_axis_tvalid),
        .I1(Q[2]),
        .I2(mem_reg_192_255_3_5_0[6]),
        .I3(mem_reg_192_255_3_5_0[7]),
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
       (.I0(s_axis_tvalid),
        .I1(Q[2]),
        .I2(mem_reg_192_255_3_5_0[6]),
        .I3(mem_reg_192_255_3_5_0[7]),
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
        .Q(\rdata_reg[6]_0 [0]),
        .R(1'b0));
  FDRE \rdata_reg[1] 
       (.C(clk),
        .CE(E),
        .D(rdata0[1]),
        .Q(\rdata_reg[6]_0 [1]),
        .R(1'b0));
  FDRE \rdata_reg[2] 
       (.C(clk),
        .CE(E),
        .D(rdata0[2]),
        .Q(\rdata_reg[6]_0 [2]),
        .R(1'b0));
  FDRE \rdata_reg[3] 
       (.C(clk),
        .CE(E),
        .D(rdata0[3]),
        .Q(\rdata_reg[6]_0 [3]),
        .R(1'b0));
  FDRE \rdata_reg[4] 
       (.C(clk),
        .CE(E),
        .D(rdata0[4]),
        .Q(\rdata_reg[6]_0 [4]),
        .R(1'b0));
  FDRE \rdata_reg[5] 
       (.C(clk),
        .CE(E),
        .D(rdata0[5]),
        .Q(\rdata_reg[6]_0 [5]),
        .R(1'b0));
  FDRE \rdata_reg[6] 
       (.C(clk),
        .CE(E),
        .D(rdata0[6]),
        .Q(\rdata_reg[6]_0 [6]),
        .R(1'b0));
  FDRE \rdata_reg[7] 
       (.C(clk),
        .CE(E),
        .D(rdata0[7]),
        .Q(rdata),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry__0_i_1
       (.I0(rdata),
        .I1(\u_reg[11] [7]),
        .O(\rdata_reg[7]_0 [3]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry__0_i_2
       (.I0(\rdata_reg[6]_0 [6]),
        .I1(\u_reg[11] [6]),
        .O(\rdata_reg[7]_0 [2]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry__0_i_3
       (.I0(\rdata_reg[6]_0 [5]),
        .I1(\u_reg[11] [5]),
        .O(\rdata_reg[7]_0 [1]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry__0_i_4
       (.I0(\rdata_reg[6]_0 [4]),
        .I1(\u_reg[11] [4]),
        .O(\rdata_reg[7]_0 [0]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry_i_1
       (.I0(\rdata_reg[6]_0 [3]),
        .I1(\u_reg[11] [3]),
        .O(S[3]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry_i_2
       (.I0(\rdata_reg[6]_0 [2]),
        .I1(\u_reg[11] [2]),
        .O(S[2]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry_i_3
       (.I0(\rdata_reg[6]_0 [1]),
        .I1(\u_reg[11] [1]),
        .O(S[1]));
  LUT2 #(
    .INIT(4'h9)) 
    s_carry_i_4
       (.I0(\rdata_reg[6]_0 [0]),
        .I1(\u_reg[11] [0]),
        .O(S[0]));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \u[12]_i_1 
       (.I0(O),
        .O(D));
  LUT4 #(
    .INIT(16'hAA08)) 
    v1_i_1
       (.I0(\rdata_reg[7]_1 ),
        .I1(Q[0]),
        .I2(\rdata_reg[7]_2 ),
        .I3(Q[1]),
        .O(E));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT2 #(
    .INIT(4'h1)) 
    zero_i_1
       (.I0(zero_reg_i_2_n_3),
        .I1(O),
        .O(\max_q_reg[7] ));
  CARRY4 zero_reg_i_2
       (.CI(CO),
        .CO({NLW_zero_reg_i_2_CO_UNCONNECTED[3:1],zero_reg_i_2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_zero_reg_i_2_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,1'b1}));
endmodule

module softmax_max
   (\max_q_reg[7]_0 ,
    s_axis_tvalid,
    Q,
    wr_first,
    s_axis_tdata,
    clk);
  output [7:0]\max_q_reg[7]_0 ;
  input s_axis_tvalid;
  input [0:0]Q;
  input wr_first;
  input [7:0]s_axis_tdata;
  input clk;

  wire [0:0]Q;
  wire clk;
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
  wire [7:0]s_axis_tdata;
  wire s_axis_tvalid;
  wire wr_first;
  wire [2:0]NLW_max_q2_carry_CO_UNCONNECTED;
  wire [3:0]NLW_max_q2_carry_O_UNCONNECTED;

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
    .INIT(16'h22B2)) 
    max_q2_carry_i_2
       (.I0(s_axis_tdata[5]),
        .I1(\max_q_reg[7]_0 [5]),
        .I2(s_axis_tdata[4]),
        .I3(\max_q_reg[7]_0 [4]),
        .O(max_q2_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    max_q2_carry_i_3
       (.I0(s_axis_tdata[3]),
        .I1(\max_q_reg[7]_0 [3]),
        .I2(s_axis_tdata[2]),
        .I3(\max_q_reg[7]_0 [2]),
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
       (.I0(s_axis_tdata[7]),
        .I1(\max_q_reg[7]_0 [7]),
        .I2(\max_q_reg[7]_0 [6]),
        .I3(s_axis_tdata[6]),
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
    .INIT(16'h8880)) 
    \max_q[7]_i_1 
       (.I0(s_axis_tvalid),
        .I1(Q),
        .I2(wr_first),
        .I3(max_q2_carry_n_0),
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
endmodule

module softmax_mul25
   (p_lo_d,
    SS,
    \p_hi_reg[30]_0 ,
    in6,
    clk,
    Q,
    mul_b,
    \c1_reg[24]_0 ,
    E,
    D);
  output [0:0]p_lo_d;
  output [0:0]SS;
  output [23:0]\p_hi_reg[30]_0 ;
  output [23:0]in6;
  input clk;
  input [0:0]Q;
  input [16:0]mul_b;
  input [7:0]\c1_reg[24]_0 ;
  input [0:0]E;
  input [23:0]D;

  wire [23:0]D;
  wire [0:0]E;
  wire [0:0]Q;
  wire [0:0]SS;
  wire [23:0]a1;
  wire \a1[1]_repN ;
  wire \a1[1]_repN_1 ;
  wire \a1[1]_repN_2 ;
  wire \a1[1]_repN_3 ;
  wire \a1[1]_repN_4 ;
  wire \a1[2]_repN ;
  wire \a1[2]_repN_1 ;
  wire \a1[2]_repN_2 ;
  wire \a1[2]_repN_3 ;
  wire \a1[2]_repN_4 ;
  wire \a1[2]_repN_5 ;
  wire \a1[2]_repN_6 ;
  wire \a1[3]_repN ;
  wire \a1[3]_repN_1 ;
  wire \a1[3]_repN_2 ;
  wire \a1[5]_repN ;
  wire \a1[5]_repN_1 ;
  wire \a1[5]_repN_2 ;
  wire [23:0]a2;
  wire [16:0]b1;
  wire \b1[10]_repN ;
  wire \b1[10]_repN_1 ;
  wire \b1[10]_repN_2 ;
  wire \b1[11]_repN ;
  wire \b1[11]_repN_1 ;
  wire \b1[11]_repN_2 ;
  wire \b1[11]_repN_3 ;
  wire \b1[1]_repN ;
  wire \b1[1]_repN_1 ;
  wire \b1[1]_repN_2 ;
  wire \b1[2]_repN ;
  wire \b1[2]_repN_1 ;
  wire \b1[2]_repN_2 ;
  wire \b1[2]_repN_3 ;
  wire \b1[2]_repN_4 ;
  wire \b1[2]_repN_5 ;
  wire \b1[4]_repN ;
  wire \b1[8]_repN ;
  wire [31:17]c1;
  wire [7:0]\c1_reg[24]_0 ;
  wire [31:0]c2;
  wire clk;
  wire [23:0]in6;
  wire [31:0]m_hi;
  wire \m_hi[11]_i_10_n_0 ;
  wire \m_hi[11]_i_11_n_0 ;
  wire \m_hi[11]_i_12_n_0 ;
  wire \m_hi[11]_i_13_n_0 ;
  wire \m_hi[11]_i_14_n_0 ;
  wire \m_hi[11]_i_16_n_0 ;
  wire \m_hi[11]_i_17_n_0 ;
  wire \m_hi[11]_i_18_n_0 ;
  wire \m_hi[11]_i_19_n_0 ;
  wire \m_hi[11]_i_20_n_0 ;
  wire \m_hi[11]_i_21_n_0 ;
  wire \m_hi[11]_i_22_n_0 ;
  wire \m_hi[11]_i_23_n_0 ;
  wire \m_hi[11]_i_24_n_0 ;
  wire \m_hi[11]_i_25_n_0 ;
  wire \m_hi[11]_i_26_n_0 ;
  wire \m_hi[11]_i_27_n_0 ;
  wire \m_hi[11]_i_28_n_0 ;
  wire \m_hi[11]_i_29_n_0 ;
  wire \m_hi[11]_i_2_n_0 ;
  wire \m_hi[11]_i_30_n_0 ;
  wire \m_hi[11]_i_3_n_0 ;
  wire \m_hi[11]_i_4_n_0 ;
  wire \m_hi[11]_i_5_n_0 ;
  wire \m_hi[11]_i_6_n_0 ;
  wire \m_hi[11]_i_7_n_0 ;
  wire \m_hi[11]_i_8_n_0 ;
  wire \m_hi[11]_i_9_n_0 ;
  wire \m_hi[15]_i_10_n_0 ;
  wire \m_hi[15]_i_11_n_0 ;
  wire \m_hi[15]_i_12_n_0 ;
  wire \m_hi[15]_i_13_n_0 ;
  wire \m_hi[15]_i_14_n_0 ;
  wire \m_hi[15]_i_15_n_0 ;
  wire \m_hi[15]_i_16_n_0 ;
  wire \m_hi[15]_i_17_n_0 ;
  wire \m_hi[15]_i_18_n_0 ;
  wire \m_hi[15]_i_19_n_0 ;
  wire \m_hi[15]_i_20_n_0 ;
  wire \m_hi[15]_i_21_n_0 ;
  wire \m_hi[15]_i_24_n_0 ;
  wire \m_hi[15]_i_25_n_0 ;
  wire \m_hi[15]_i_26_n_0 ;
  wire \m_hi[15]_i_27_n_0 ;
  wire \m_hi[15]_i_28_n_0 ;
  wire \m_hi[15]_i_29_n_0 ;
  wire \m_hi[15]_i_2_n_0 ;
  wire \m_hi[15]_i_30_n_0 ;
  wire \m_hi[15]_i_31_n_0 ;
  wire \m_hi[15]_i_32_n_0 ;
  wire \m_hi[15]_i_33_n_0 ;
  wire \m_hi[15]_i_34_n_0 ;
  wire \m_hi[15]_i_35_n_0 ;
  wire \m_hi[15]_i_36_n_0 ;
  wire \m_hi[15]_i_37_n_0 ;
  wire \m_hi[15]_i_38_n_0 ;
  wire \m_hi[15]_i_39_n_0 ;
  wire \m_hi[15]_i_3_n_0 ;
  wire \m_hi[15]_i_40_n_0 ;
  wire \m_hi[15]_i_41_n_0 ;
  wire \m_hi[15]_i_42_n_0 ;
  wire \m_hi[15]_i_43_n_0 ;
  wire \m_hi[15]_i_44_n_0 ;
  wire \m_hi[15]_i_45_n_0 ;
  wire \m_hi[15]_i_46_n_0 ;
  wire \m_hi[15]_i_47_n_0 ;
  wire \m_hi[15]_i_4_n_0 ;
  wire \m_hi[15]_i_5_n_0 ;
  wire \m_hi[15]_i_6_n_0 ;
  wire \m_hi[15]_i_7_n_0 ;
  wire \m_hi[15]_i_8_n_0 ;
  wire \m_hi[15]_i_9_n_0 ;
  wire \m_hi[19]_i_10_n_0 ;
  wire \m_hi[19]_i_11_n_0 ;
  wire \m_hi[19]_i_12_n_0 ;
  wire \m_hi[19]_i_13_n_0 ;
  wire \m_hi[19]_i_14_n_0 ;
  wire \m_hi[19]_i_15_n_0 ;
  wire \m_hi[19]_i_16_n_0 ;
  wire \m_hi[19]_i_17_n_0 ;
  wire \m_hi[19]_i_18_n_0 ;
  wire \m_hi[19]_i_19_n_0 ;
  wire \m_hi[19]_i_20_n_0 ;
  wire \m_hi[19]_i_21_n_0 ;
  wire \m_hi[19]_i_24_n_0 ;
  wire \m_hi[19]_i_25_n_0 ;
  wire \m_hi[19]_i_26_n_0 ;
  wire \m_hi[19]_i_27_n_0 ;
  wire \m_hi[19]_i_28_n_0 ;
  wire \m_hi[19]_i_29_n_0 ;
  wire \m_hi[19]_i_2_n_0 ;
  wire \m_hi[19]_i_30_n_0 ;
  wire \m_hi[19]_i_31_n_0 ;
  wire \m_hi[19]_i_32_n_0 ;
  wire \m_hi[19]_i_33_n_0 ;
  wire \m_hi[19]_i_34_n_0 ;
  wire \m_hi[19]_i_35_n_0 ;
  wire \m_hi[19]_i_36_n_0 ;
  wire \m_hi[19]_i_37_n_0 ;
  wire \m_hi[19]_i_38_n_0 ;
  wire \m_hi[19]_i_39_n_0 ;
  wire \m_hi[19]_i_3_n_0 ;
  wire \m_hi[19]_i_40_n_0 ;
  wire \m_hi[19]_i_41_n_0 ;
  wire \m_hi[19]_i_42_n_0 ;
  wire \m_hi[19]_i_43_n_0 ;
  wire \m_hi[19]_i_44_n_0 ;
  wire \m_hi[19]_i_45_n_0 ;
  wire \m_hi[19]_i_46_n_0 ;
  wire \m_hi[19]_i_47_n_0 ;
  wire \m_hi[19]_i_4_n_0 ;
  wire \m_hi[19]_i_5_n_0 ;
  wire \m_hi[19]_i_6_n_0 ;
  wire \m_hi[19]_i_7_n_0 ;
  wire \m_hi[19]_i_8_n_0 ;
  wire \m_hi[19]_i_9_n_0 ;
  wire \m_hi[23]_i_10_n_0 ;
  wire \m_hi[23]_i_11_n_0 ;
  wire \m_hi[23]_i_12_n_0 ;
  wire \m_hi[23]_i_13_n_0 ;
  wire \m_hi[23]_i_14_n_0 ;
  wire \m_hi[23]_i_15_n_0 ;
  wire \m_hi[23]_i_16_n_0 ;
  wire \m_hi[23]_i_17_n_0 ;
  wire \m_hi[23]_i_18_n_0 ;
  wire \m_hi[23]_i_19_n_0 ;
  wire \m_hi[23]_i_20_n_0 ;
  wire \m_hi[23]_i_21_n_0 ;
  wire \m_hi[23]_i_24_n_0 ;
  wire \m_hi[23]_i_25_n_0 ;
  wire \m_hi[23]_i_26_n_0 ;
  wire \m_hi[23]_i_27_n_0 ;
  wire \m_hi[23]_i_28_n_0 ;
  wire \m_hi[23]_i_29_n_0 ;
  wire \m_hi[23]_i_2_n_0 ;
  wire \m_hi[23]_i_30_n_0 ;
  wire \m_hi[23]_i_31_n_0 ;
  wire \m_hi[23]_i_32_n_0 ;
  wire \m_hi[23]_i_33_n_0 ;
  wire \m_hi[23]_i_34_n_0 ;
  wire \m_hi[23]_i_35_n_0 ;
  wire \m_hi[23]_i_36_n_0 ;
  wire \m_hi[23]_i_37_n_0 ;
  wire \m_hi[23]_i_38_n_0 ;
  wire \m_hi[23]_i_39_n_0 ;
  wire \m_hi[23]_i_3_n_0 ;
  wire \m_hi[23]_i_40_n_0 ;
  wire \m_hi[23]_i_41_n_0 ;
  wire \m_hi[23]_i_42_n_0 ;
  wire \m_hi[23]_i_43_n_0 ;
  wire \m_hi[23]_i_44_n_0 ;
  wire \m_hi[23]_i_45_n_0 ;
  wire \m_hi[23]_i_46_n_0 ;
  wire \m_hi[23]_i_47_n_0 ;
  wire \m_hi[23]_i_4_n_0 ;
  wire \m_hi[23]_i_5_n_0 ;
  wire \m_hi[23]_i_6_n_0 ;
  wire \m_hi[23]_i_7_n_0 ;
  wire \m_hi[23]_i_8_n_0 ;
  wire \m_hi[23]_i_9_n_0 ;
  wire \m_hi[27]_i_10_n_0 ;
  wire \m_hi[27]_i_11_n_0 ;
  wire \m_hi[27]_i_12_n_0 ;
  wire \m_hi[27]_i_13_n_0 ;
  wire \m_hi[27]_i_14_n_0 ;
  wire \m_hi[27]_i_15_n_0 ;
  wire \m_hi[27]_i_16_n_0 ;
  wire \m_hi[27]_i_17_n_0 ;
  wire \m_hi[27]_i_18_n_0 ;
  wire \m_hi[27]_i_19_n_0 ;
  wire \m_hi[27]_i_20_n_0 ;
  wire \m_hi[27]_i_21_n_0 ;
  wire \m_hi[27]_i_24_n_0 ;
  wire \m_hi[27]_i_25_n_0 ;
  wire \m_hi[27]_i_26_n_0 ;
  wire \m_hi[27]_i_27_n_0 ;
  wire \m_hi[27]_i_28_n_0 ;
  wire \m_hi[27]_i_29_n_0 ;
  wire \m_hi[27]_i_2_n_0 ;
  wire \m_hi[27]_i_30_n_0 ;
  wire \m_hi[27]_i_31_n_0 ;
  wire \m_hi[27]_i_32_n_0 ;
  wire \m_hi[27]_i_33_n_0 ;
  wire \m_hi[27]_i_34_n_0 ;
  wire \m_hi[27]_i_35_n_0 ;
  wire \m_hi[27]_i_36_n_0 ;
  wire \m_hi[27]_i_37_n_0 ;
  wire \m_hi[27]_i_38_n_0 ;
  wire \m_hi[27]_i_39_n_0 ;
  wire \m_hi[27]_i_3_n_0 ;
  wire \m_hi[27]_i_40_n_0 ;
  wire \m_hi[27]_i_41_n_0 ;
  wire \m_hi[27]_i_42_n_0 ;
  wire \m_hi[27]_i_43_n_0 ;
  wire \m_hi[27]_i_44_n_0 ;
  wire \m_hi[27]_i_45_n_0 ;
  wire \m_hi[27]_i_46_n_0 ;
  wire \m_hi[27]_i_47_n_0 ;
  wire \m_hi[27]_i_4_n_0 ;
  wire \m_hi[27]_i_5_n_0 ;
  wire \m_hi[27]_i_6_n_0 ;
  wire \m_hi[27]_i_7_n_0 ;
  wire \m_hi[27]_i_8_n_0 ;
  wire \m_hi[27]_i_9_n_0 ;
  wire \m_hi[31]_i_10_n_0 ;
  wire \m_hi[31]_i_11_n_0 ;
  wire \m_hi[31]_i_12_n_0 ;
  wire \m_hi[31]_i_13_n_0 ;
  wire \m_hi[31]_i_14_n_0 ;
  wire \m_hi[31]_i_15_n_0 ;
  wire \m_hi[31]_i_18_n_0 ;
  wire \m_hi[31]_i_19_n_0 ;
  wire \m_hi[31]_i_20_n_0 ;
  wire \m_hi[31]_i_21_n_0 ;
  wire \m_hi[31]_i_22_n_0 ;
  wire \m_hi[31]_i_23_n_0 ;
  wire \m_hi[31]_i_26_n_0 ;
  wire \m_hi[31]_i_27_n_0 ;
  wire \m_hi[31]_i_28_n_0 ;
  wire \m_hi[31]_i_29_n_0 ;
  wire \m_hi[31]_i_2_n_0 ;
  wire \m_hi[31]_i_30_n_0 ;
  wire \m_hi[31]_i_31_n_0 ;
  wire \m_hi[31]_i_32_n_0 ;
  wire \m_hi[31]_i_33_n_0 ;
  wire \m_hi[31]_i_34_n_0 ;
  wire \m_hi[31]_i_35_n_0 ;
  wire \m_hi[31]_i_36_n_0 ;
  wire \m_hi[31]_i_37_n_0 ;
  wire \m_hi[31]_i_38_n_0 ;
  wire \m_hi[31]_i_39_n_0 ;
  wire \m_hi[31]_i_3_n_0 ;
  wire \m_hi[31]_i_40_n_0 ;
  wire \m_hi[31]_i_41_n_0 ;
  wire \m_hi[31]_i_42_n_0 ;
  wire \m_hi[31]_i_4_n_0 ;
  wire \m_hi[31]_i_5_n_0 ;
  wire \m_hi[31]_i_6_n_0 ;
  wire \m_hi[31]_i_7_n_0 ;
  wire \m_hi[31]_i_8_n_0 ;
  wire \m_hi[31]_i_9_n_0 ;
  wire \m_hi[3]_i_10_n_0 ;
  wire \m_hi[3]_i_11_n_0 ;
  wire \m_hi[3]_i_12_n_0 ;
  wire \m_hi[3]_i_13_n_0 ;
  wire \m_hi[3]_i_15_n_0 ;
  wire \m_hi[3]_i_16_n_0 ;
  wire \m_hi[3]_i_3_n_0 ;
  wire \m_hi[3]_i_7_n_0 ;
  wire \m_hi[3]_i_8_n_0 ;
  wire \m_hi[3]_i_9_n_0 ;
  wire \m_hi[7]_i_10_n_0 ;
  wire \m_hi[7]_i_11_n_0 ;
  wire \m_hi[7]_i_12_n_0 ;
  wire \m_hi[7]_i_13_n_0 ;
  wire \m_hi[7]_i_14_n_0 ;
  wire \m_hi[7]_i_15_n_0 ;
  wire \m_hi[7]_i_16_n_0 ;
  wire \m_hi[7]_i_17_n_0 ;
  wire \m_hi[7]_i_18_n_0 ;
  wire \m_hi[7]_i_19_n_0 ;
  wire \m_hi[7]_i_20_n_0 ;
  wire \m_hi[7]_i_21_n_0 ;
  wire \m_hi[7]_i_2_n_0 ;
  wire \m_hi[7]_i_3_n_0 ;
  wire \m_hi[7]_i_5_n_0 ;
  wire \m_hi[7]_i_6_n_0 ;
  wire \m_hi[7]_i_7_n_0 ;
  wire \m_hi[7]_i_8_n_0 ;
  wire \m_hi[7]_i_9_n_0 ;
  wire \m_hi_reg[11]_i_15_n_0 ;
  wire \m_hi_reg[11]_i_15_n_4 ;
  wire \m_hi_reg[11]_i_15_n_5 ;
  wire \m_hi_reg[11]_i_15_n_6 ;
  wire \m_hi_reg[11]_i_15_n_7 ;
  wire \m_hi_reg[11]_i_1_n_0 ;
  wire \m_hi_reg[11]_i_1_n_4 ;
  wire \m_hi_reg[11]_i_1_n_5 ;
  wire \m_hi_reg[11]_i_1_n_6 ;
  wire \m_hi_reg[11]_i_1_n_7 ;
  wire \m_hi_reg[15]_i_1_n_0 ;
  wire \m_hi_reg[15]_i_1_n_4 ;
  wire \m_hi_reg[15]_i_1_n_5 ;
  wire \m_hi_reg[15]_i_1_n_6 ;
  wire \m_hi_reg[15]_i_1_n_7 ;
  wire \m_hi_reg[15]_i_22_n_0 ;
  wire \m_hi_reg[15]_i_22_n_4 ;
  wire \m_hi_reg[15]_i_22_n_5 ;
  wire \m_hi_reg[15]_i_22_n_6 ;
  wire \m_hi_reg[15]_i_22_n_7 ;
  wire \m_hi_reg[15]_i_23_n_0 ;
  wire \m_hi_reg[15]_i_23_n_4 ;
  wire \m_hi_reg[15]_i_23_n_5 ;
  wire \m_hi_reg[15]_i_23_n_6 ;
  wire \m_hi_reg[15]_i_23_n_7 ;
  wire \m_hi_reg[19]_i_1_n_0 ;
  wire \m_hi_reg[19]_i_1_n_4 ;
  wire \m_hi_reg[19]_i_1_n_5 ;
  wire \m_hi_reg[19]_i_1_n_6 ;
  wire \m_hi_reg[19]_i_1_n_7 ;
  wire \m_hi_reg[19]_i_22_n_0 ;
  wire \m_hi_reg[19]_i_22_n_4 ;
  wire \m_hi_reg[19]_i_22_n_5 ;
  wire \m_hi_reg[19]_i_22_n_6 ;
  wire \m_hi_reg[19]_i_22_n_7 ;
  wire \m_hi_reg[19]_i_23_n_0 ;
  wire \m_hi_reg[19]_i_23_n_4 ;
  wire \m_hi_reg[19]_i_23_n_5 ;
  wire \m_hi_reg[19]_i_23_n_6 ;
  wire \m_hi_reg[19]_i_23_n_7 ;
  wire \m_hi_reg[23]_i_1_n_0 ;
  wire \m_hi_reg[23]_i_1_n_4 ;
  wire \m_hi_reg[23]_i_1_n_5 ;
  wire \m_hi_reg[23]_i_1_n_6 ;
  wire \m_hi_reg[23]_i_1_n_7 ;
  wire \m_hi_reg[23]_i_22_n_0 ;
  wire \m_hi_reg[23]_i_22_n_4 ;
  wire \m_hi_reg[23]_i_22_n_5 ;
  wire \m_hi_reg[23]_i_22_n_6 ;
  wire \m_hi_reg[23]_i_22_n_7 ;
  wire \m_hi_reg[23]_i_23_n_0 ;
  wire \m_hi_reg[23]_i_23_n_4 ;
  wire \m_hi_reg[23]_i_23_n_5 ;
  wire \m_hi_reg[23]_i_23_n_6 ;
  wire \m_hi_reg[23]_i_23_n_7 ;
  wire \m_hi_reg[27]_i_1_n_0 ;
  wire \m_hi_reg[27]_i_1_n_4 ;
  wire \m_hi_reg[27]_i_1_n_5 ;
  wire \m_hi_reg[27]_i_1_n_6 ;
  wire \m_hi_reg[27]_i_1_n_7 ;
  wire \m_hi_reg[27]_i_22_n_0 ;
  wire \m_hi_reg[27]_i_22_n_4 ;
  wire \m_hi_reg[27]_i_22_n_5 ;
  wire \m_hi_reg[27]_i_22_n_6 ;
  wire \m_hi_reg[27]_i_22_n_7 ;
  wire \m_hi_reg[27]_i_23_n_0 ;
  wire \m_hi_reg[27]_i_23_n_4 ;
  wire \m_hi_reg[27]_i_23_n_5 ;
  wire \m_hi_reg[27]_i_23_n_6 ;
  wire \m_hi_reg[27]_i_23_n_7 ;
  wire \m_hi_reg[31]_i_17_n_6 ;
  wire \m_hi_reg[31]_i_17_n_7 ;
  wire \m_hi_reg[31]_i_1_n_4 ;
  wire \m_hi_reg[31]_i_1_n_5 ;
  wire \m_hi_reg[31]_i_1_n_6 ;
  wire \m_hi_reg[31]_i_1_n_7 ;
  wire \m_hi_reg[31]_i_24_n_0 ;
  wire \m_hi_reg[31]_i_24_n_4 ;
  wire \m_hi_reg[31]_i_24_n_5 ;
  wire \m_hi_reg[31]_i_24_n_6 ;
  wire \m_hi_reg[31]_i_24_n_7 ;
  wire \m_hi_reg[31]_i_25_n_5 ;
  wire \m_hi_reg[31]_i_25_n_6 ;
  wire \m_hi_reg[31]_i_25_n_7 ;
  wire \m_hi_reg[3]_i_14_n_4 ;
  wire \m_hi_reg[3]_i_1_n_0 ;
  wire \m_hi_reg[3]_i_1_n_4 ;
  wire \m_hi_reg[3]_i_1_n_5 ;
  wire \m_hi_reg[3]_i_1_n_6 ;
  wire \m_hi_reg[3]_i_1_n_7 ;
  wire \m_hi_reg[3]_i_2_n_0 ;
  wire \m_hi_reg[3]_i_2_n_4 ;
  wire \m_hi_reg[3]_i_2_n_5 ;
  wire \m_hi_reg[3]_i_2_n_6 ;
  wire \m_hi_reg[3]_i_2_n_7 ;
  wire \m_hi_reg[7]_i_1_n_0 ;
  wire \m_hi_reg[7]_i_1_n_4 ;
  wire \m_hi_reg[7]_i_1_n_5 ;
  wire \m_hi_reg[7]_i_1_n_6 ;
  wire \m_hi_reg[7]_i_1_n_7 ;
  wire \m_hi_reg[7]_i_4_n_0 ;
  wire \m_hi_reg[7]_i_4_n_4 ;
  wire \m_hi_reg[7]_i_4_n_5 ;
  wire \m_hi_reg[7]_i_4_n_6 ;
  wire \m_hi_reg[7]_i_4_n_7 ;
  wire [40:0]m_lo;
  wire \m_lo[11]_i_13_n_0 ;
  wire \m_lo[11]_i_17_n_0 ;
  wire \m_lo[11]_i_18_n_0 ;
  wire \m_lo[11]_i_25_n_0 ;
  wire \m_lo[11]_i_26_n_0 ;
  wire \m_lo[11]_i_27_n_0 ;
  wire \m_lo[11]_i_28_n_0 ;
  wire \m_lo[11]_i_29_n_0 ;
  wire \m_lo[11]_i_2_n_0 ;
  wire \m_lo[11]_i_30_n_0 ;
  wire \m_lo[11]_i_31_n_0 ;
  wire \m_lo[11]_i_32_n_0 ;
  wire \m_lo[11]_i_33_n_0 ;
  wire \m_lo[11]_i_34_n_0 ;
  wire \m_lo[11]_i_35_n_0 ;
  wire \m_lo[11]_i_36_n_0 ;
  wire \m_lo[11]_i_37_n_0 ;
  wire \m_lo[11]_i_3_n_0 ;
  wire \m_lo[11]_i_4_n_0 ;
  wire \m_lo[11]_i_5_n_0 ;
  wire \m_lo[11]_i_6_n_0 ;
  wire \m_lo[11]_i_7_n_0 ;
  wire \m_lo[11]_i_8_n_0 ;
  wire \m_lo[11]_i_9_n_0 ;
  wire \m_lo[15]_i_13_n_0 ;
  wire \m_lo[15]_i_14_n_0 ;
  wire \m_lo[15]_i_15_n_0 ;
  wire \m_lo[15]_i_16_n_0 ;
  wire \m_lo[15]_i_17_n_0 ;
  wire \m_lo[15]_i_18_n_0 ;
  wire \m_lo[15]_i_19_n_0 ;
  wire \m_lo[15]_i_20_n_0 ;
  wire \m_lo[15]_i_25_n_0 ;
  wire \m_lo[15]_i_26_n_0 ;
  wire \m_lo[15]_i_27_n_0 ;
  wire \m_lo[15]_i_28_n_0 ;
  wire \m_lo[15]_i_29_n_0 ;
  wire \m_lo[15]_i_2_n_0 ;
  wire \m_lo[15]_i_30_n_0 ;
  wire \m_lo[15]_i_31_n_0 ;
  wire \m_lo[15]_i_32_n_0 ;
  wire \m_lo[15]_i_33_n_0 ;
  wire \m_lo[15]_i_34_n_0 ;
  wire \m_lo[15]_i_35_n_0 ;
  wire \m_lo[15]_i_36_n_0 ;
  wire \m_lo[15]_i_37_n_0 ;
  wire \m_lo[15]_i_38_n_0 ;
  wire \m_lo[15]_i_39_n_0 ;
  wire \m_lo[15]_i_3_n_0 ;
  wire \m_lo[15]_i_40_n_0 ;
  wire \m_lo[15]_i_41_n_0 ;
  wire \m_lo[15]_i_42_n_0 ;
  wire \m_lo[15]_i_43_n_0 ;
  wire \m_lo[15]_i_44_n_0 ;
  wire \m_lo[15]_i_45_n_0 ;
  wire \m_lo[15]_i_46_n_0 ;
  wire \m_lo[15]_i_47_n_0 ;
  wire \m_lo[15]_i_48_n_0 ;
  wire \m_lo[15]_i_49_n_0 ;
  wire \m_lo[15]_i_4_n_0 ;
  wire \m_lo[15]_i_5_n_0 ;
  wire \m_lo[15]_i_6_n_0 ;
  wire \m_lo[15]_i_7_n_0 ;
  wire \m_lo[15]_i_8_n_0 ;
  wire \m_lo[15]_i_9_n_0 ;
  wire \m_lo[19]_i_13_n_0 ;
  wire \m_lo[19]_i_14_n_0 ;
  wire \m_lo[19]_i_15_n_0 ;
  wire \m_lo[19]_i_16_n_0 ;
  wire \m_lo[19]_i_17_n_0 ;
  wire \m_lo[19]_i_18_n_0 ;
  wire \m_lo[19]_i_19_n_0 ;
  wire \m_lo[19]_i_20_n_0 ;
  wire \m_lo[19]_i_22_n_0 ;
  wire \m_lo[19]_i_23_n_0 ;
  wire \m_lo[19]_i_24_n_0 ;
  wire \m_lo[19]_i_25_n_0 ;
  wire \m_lo[19]_i_26_n_0 ;
  wire \m_lo[19]_i_27_n_0 ;
  wire \m_lo[19]_i_28_n_0 ;
  wire \m_lo[19]_i_29_n_0 ;
  wire \m_lo[19]_i_2_n_0 ;
  wire \m_lo[19]_i_33_n_0 ;
  wire \m_lo[19]_i_34_n_0 ;
  wire \m_lo[19]_i_35_n_0 ;
  wire \m_lo[19]_i_36_n_0 ;
  wire \m_lo[19]_i_37_n_0 ;
  wire \m_lo[19]_i_38_n_0 ;
  wire \m_lo[19]_i_39_n_0 ;
  wire \m_lo[19]_i_3_n_0 ;
  wire \m_lo[19]_i_40_n_0 ;
  wire \m_lo[19]_i_41_n_0 ;
  wire \m_lo[19]_i_42_n_0 ;
  wire \m_lo[19]_i_43_n_0 ;
  wire \m_lo[19]_i_44_n_0 ;
  wire \m_lo[19]_i_45_n_0 ;
  wire \m_lo[19]_i_46_n_0 ;
  wire \m_lo[19]_i_47_n_0 ;
  wire \m_lo[19]_i_48_n_0 ;
  wire \m_lo[19]_i_49_n_0 ;
  wire \m_lo[19]_i_4_n_0 ;
  wire \m_lo[19]_i_50_n_0 ;
  wire \m_lo[19]_i_51_n_0 ;
  wire \m_lo[19]_i_52_n_0 ;
  wire \m_lo[19]_i_53_n_0 ;
  wire \m_lo[19]_i_54_n_0 ;
  wire \m_lo[19]_i_55_n_0 ;
  wire \m_lo[19]_i_56_n_0 ;
  wire \m_lo[19]_i_57_n_0 ;
  wire \m_lo[19]_i_58_n_0 ;
  wire \m_lo[19]_i_59_n_0 ;
  wire \m_lo[19]_i_5_n_0 ;
  wire \m_lo[19]_i_60_n_0 ;
  wire \m_lo[19]_i_61_n_0 ;
  wire \m_lo[19]_i_62_n_0 ;
  wire \m_lo[19]_i_63_n_0 ;
  wire \m_lo[19]_i_64_n_0 ;
  wire \m_lo[19]_i_65_n_0 ;
  wire \m_lo[19]_i_66_n_0 ;
  wire \m_lo[19]_i_67_n_0 ;
  wire \m_lo[19]_i_68_n_0 ;
  wire \m_lo[19]_i_69_n_0 ;
  wire \m_lo[19]_i_6_n_0 ;
  wire \m_lo[19]_i_70_n_0 ;
  wire \m_lo[19]_i_71_n_0 ;
  wire \m_lo[19]_i_72_n_0 ;
  wire \m_lo[19]_i_73_n_0 ;
  wire \m_lo[19]_i_7_n_0 ;
  wire \m_lo[19]_i_8_n_0 ;
  wire \m_lo[19]_i_9_n_0 ;
  wire \m_lo[23]_i_13_n_0 ;
  wire \m_lo[23]_i_14_n_0 ;
  wire \m_lo[23]_i_15_n_0 ;
  wire \m_lo[23]_i_16_n_0 ;
  wire \m_lo[23]_i_17_n_0 ;
  wire \m_lo[23]_i_18_n_0 ;
  wire \m_lo[23]_i_19_n_0 ;
  wire \m_lo[23]_i_20_n_0 ;
  wire \m_lo[23]_i_21_n_0 ;
  wire \m_lo[23]_i_22_n_0 ;
  wire \m_lo[23]_i_23_n_0 ;
  wire \m_lo[23]_i_24_n_0 ;
  wire \m_lo[23]_i_25_n_0 ;
  wire \m_lo[23]_i_26_n_0 ;
  wire \m_lo[23]_i_27_n_0 ;
  wire \m_lo[23]_i_28_n_0 ;
  wire \m_lo[23]_i_29_n_0 ;
  wire \m_lo[23]_i_2_n_0 ;
  wire \m_lo[23]_i_30_n_0 ;
  wire \m_lo[23]_i_31_n_0 ;
  wire \m_lo[23]_i_32_n_0 ;
  wire \m_lo[23]_i_33_n_0 ;
  wire \m_lo[23]_i_34_n_0 ;
  wire \m_lo[23]_i_35_n_0 ;
  wire \m_lo[23]_i_36_n_0 ;
  wire \m_lo[23]_i_3_n_0 ;
  wire \m_lo[23]_i_40_n_0 ;
  wire \m_lo[23]_i_41_n_0 ;
  wire \m_lo[23]_i_42_n_0 ;
  wire \m_lo[23]_i_43_n_0 ;
  wire \m_lo[23]_i_44_n_0 ;
  wire \m_lo[23]_i_45_n_0 ;
  wire \m_lo[23]_i_46_n_0 ;
  wire \m_lo[23]_i_47_n_0 ;
  wire \m_lo[23]_i_48_n_0 ;
  wire \m_lo[23]_i_49_n_0 ;
  wire \m_lo[23]_i_4_n_0 ;
  wire \m_lo[23]_i_50_n_0 ;
  wire \m_lo[23]_i_51_n_0 ;
  wire \m_lo[23]_i_52_n_0 ;
  wire \m_lo[23]_i_53_n_0 ;
  wire \m_lo[23]_i_54_n_0 ;
  wire \m_lo[23]_i_55_n_0 ;
  wire \m_lo[23]_i_56_n_0 ;
  wire \m_lo[23]_i_57_n_0 ;
  wire \m_lo[23]_i_58_n_0 ;
  wire \m_lo[23]_i_59_n_0 ;
  wire \m_lo[23]_i_5_n_0 ;
  wire \m_lo[23]_i_60_n_0 ;
  wire \m_lo[23]_i_61_n_0 ;
  wire \m_lo[23]_i_62_n_0 ;
  wire \m_lo[23]_i_63_n_0 ;
  wire \m_lo[23]_i_64_n_0 ;
  wire \m_lo[23]_i_65_n_0 ;
  wire \m_lo[23]_i_66_n_0 ;
  wire \m_lo[23]_i_67_n_0 ;
  wire \m_lo[23]_i_68_n_0 ;
  wire \m_lo[23]_i_69_n_0 ;
  wire \m_lo[23]_i_6_n_0 ;
  wire \m_lo[23]_i_70_n_0 ;
  wire \m_lo[23]_i_71_n_0 ;
  wire \m_lo[23]_i_72_n_0 ;
  wire \m_lo[23]_i_73_n_0 ;
  wire \m_lo[23]_i_74_n_0 ;
  wire \m_lo[23]_i_75_n_0 ;
  wire \m_lo[23]_i_76_n_0 ;
  wire \m_lo[23]_i_77_n_0 ;
  wire \m_lo[23]_i_78_n_0 ;
  wire \m_lo[23]_i_79_n_0 ;
  wire \m_lo[23]_i_7_n_0 ;
  wire \m_lo[23]_i_80_n_0 ;
  wire \m_lo[23]_i_8_n_0 ;
  wire \m_lo[23]_i_9_n_0 ;
  wire \m_lo[27]_i_13_n_0 ;
  wire \m_lo[27]_i_14_n_0 ;
  wire \m_lo[27]_i_15_n_0 ;
  wire \m_lo[27]_i_16_n_0 ;
  wire \m_lo[27]_i_17_n_0 ;
  wire \m_lo[27]_i_18_n_0 ;
  wire \m_lo[27]_i_19_n_0 ;
  wire \m_lo[27]_i_20_n_0 ;
  wire \m_lo[27]_i_21_n_0 ;
  wire \m_lo[27]_i_22_n_0 ;
  wire \m_lo[27]_i_23_n_0 ;
  wire \m_lo[27]_i_24_n_0 ;
  wire \m_lo[27]_i_25_n_0 ;
  wire \m_lo[27]_i_26_n_0 ;
  wire \m_lo[27]_i_27_n_0 ;
  wire \m_lo[27]_i_28_n_0 ;
  wire \m_lo[27]_i_29_n_0 ;
  wire \m_lo[27]_i_2_n_0 ;
  wire \m_lo[27]_i_30_n_0 ;
  wire \m_lo[27]_i_31_n_0 ;
  wire \m_lo[27]_i_32_n_0 ;
  wire \m_lo[27]_i_33_n_0 ;
  wire \m_lo[27]_i_34_n_0 ;
  wire \m_lo[27]_i_35_n_0 ;
  wire \m_lo[27]_i_36_n_0 ;
  wire \m_lo[27]_i_3_n_0 ;
  wire \m_lo[27]_i_41_n_0 ;
  wire \m_lo[27]_i_42_n_0 ;
  wire \m_lo[27]_i_43_n_0 ;
  wire \m_lo[27]_i_44_n_0 ;
  wire \m_lo[27]_i_45_n_0 ;
  wire \m_lo[27]_i_46_n_0 ;
  wire \m_lo[27]_i_47_n_0 ;
  wire \m_lo[27]_i_48_n_0 ;
  wire \m_lo[27]_i_49_n_0 ;
  wire \m_lo[27]_i_4_n_0 ;
  wire \m_lo[27]_i_50_n_0 ;
  wire \m_lo[27]_i_51_n_0 ;
  wire \m_lo[27]_i_52_n_0 ;
  wire \m_lo[27]_i_53_n_0 ;
  wire \m_lo[27]_i_54_n_0 ;
  wire \m_lo[27]_i_55_n_0 ;
  wire \m_lo[27]_i_56_n_0 ;
  wire \m_lo[27]_i_57_n_0 ;
  wire \m_lo[27]_i_58_n_0 ;
  wire \m_lo[27]_i_59_n_0 ;
  wire \m_lo[27]_i_5_n_0 ;
  wire \m_lo[27]_i_60_n_0 ;
  wire \m_lo[27]_i_61_n_0 ;
  wire \m_lo[27]_i_62_n_0 ;
  wire \m_lo[27]_i_63_n_0 ;
  wire \m_lo[27]_i_64_n_0 ;
  wire \m_lo[27]_i_65_n_0 ;
  wire \m_lo[27]_i_66_n_0 ;
  wire \m_lo[27]_i_67_n_0 ;
  wire \m_lo[27]_i_68_n_0 ;
  wire \m_lo[27]_i_69_n_0 ;
  wire \m_lo[27]_i_6_n_0 ;
  wire \m_lo[27]_i_70_n_0 ;
  wire \m_lo[27]_i_71_n_0 ;
  wire \m_lo[27]_i_72_n_0 ;
  wire \m_lo[27]_i_73_n_0 ;
  wire \m_lo[27]_i_74_n_0 ;
  wire \m_lo[27]_i_75_n_0 ;
  wire \m_lo[27]_i_76_n_0 ;
  wire \m_lo[27]_i_77_n_0 ;
  wire \m_lo[27]_i_78_n_0 ;
  wire \m_lo[27]_i_79_n_0 ;
  wire \m_lo[27]_i_7_n_0 ;
  wire \m_lo[27]_i_80_n_0 ;
  wire \m_lo[27]_i_81_n_0 ;
  wire \m_lo[27]_i_82_n_0 ;
  wire \m_lo[27]_i_83_n_0 ;
  wire \m_lo[27]_i_84_n_0 ;
  wire \m_lo[27]_i_85_n_0 ;
  wire \m_lo[27]_i_86_n_0 ;
  wire \m_lo[27]_i_87_n_0 ;
  wire \m_lo[27]_i_88_n_0 ;
  wire \m_lo[27]_i_89_n_0 ;
  wire \m_lo[27]_i_8_n_0 ;
  wire \m_lo[27]_i_90_n_0 ;
  wire \m_lo[27]_i_91_n_0 ;
  wire \m_lo[27]_i_92_n_0 ;
  wire \m_lo[27]_i_9_n_0 ;
  wire \m_lo[31]_i_13_n_0 ;
  wire \m_lo[31]_i_14_n_0 ;
  wire \m_lo[31]_i_15_n_0 ;
  wire \m_lo[31]_i_16_n_0 ;
  wire \m_lo[31]_i_17_n_0 ;
  wire \m_lo[31]_i_18_n_0 ;
  wire \m_lo[31]_i_19_n_0 ;
  wire \m_lo[31]_i_20_n_0 ;
  wire \m_lo[31]_i_21_n_0 ;
  wire \m_lo[31]_i_22_n_0 ;
  wire \m_lo[31]_i_23_n_0 ;
  wire \m_lo[31]_i_24_n_0 ;
  wire \m_lo[31]_i_25_n_0 ;
  wire \m_lo[31]_i_26_n_0 ;
  wire \m_lo[31]_i_27_n_0 ;
  wire \m_lo[31]_i_28_n_0 ;
  wire \m_lo[31]_i_29_n_0 ;
  wire \m_lo[31]_i_2_n_0 ;
  wire \m_lo[31]_i_30_n_0 ;
  wire \m_lo[31]_i_31_n_0 ;
  wire \m_lo[31]_i_32_n_0 ;
  wire \m_lo[31]_i_33_n_0 ;
  wire \m_lo[31]_i_34_n_0 ;
  wire \m_lo[31]_i_35_n_0 ;
  wire \m_lo[31]_i_36_n_0 ;
  wire \m_lo[31]_i_3_n_0 ;
  wire \m_lo[31]_i_41_n_0 ;
  wire \m_lo[31]_i_42_n_0 ;
  wire \m_lo[31]_i_43_n_0 ;
  wire \m_lo[31]_i_44_n_0 ;
  wire \m_lo[31]_i_45_n_0 ;
  wire \m_lo[31]_i_46_n_0 ;
  wire \m_lo[31]_i_47_n_0 ;
  wire \m_lo[31]_i_48_n_0 ;
  wire \m_lo[31]_i_49_n_0 ;
  wire \m_lo[31]_i_4_n_0 ;
  wire \m_lo[31]_i_50_n_0 ;
  wire \m_lo[31]_i_51_n_0 ;
  wire \m_lo[31]_i_52_n_0 ;
  wire \m_lo[31]_i_53_n_0 ;
  wire \m_lo[31]_i_54_n_0 ;
  wire \m_lo[31]_i_55_n_0 ;
  wire \m_lo[31]_i_56_n_0 ;
  wire \m_lo[31]_i_57_n_0 ;
  wire \m_lo[31]_i_58_n_0 ;
  wire \m_lo[31]_i_59_n_0 ;
  wire \m_lo[31]_i_5_n_0 ;
  wire \m_lo[31]_i_60_n_0 ;
  wire \m_lo[31]_i_61_n_0 ;
  wire \m_lo[31]_i_62_n_0 ;
  wire \m_lo[31]_i_63_n_0 ;
  wire \m_lo[31]_i_64_n_0 ;
  wire \m_lo[31]_i_65_n_0 ;
  wire \m_lo[31]_i_66_n_0 ;
  wire \m_lo[31]_i_67_n_0 ;
  wire \m_lo[31]_i_68_n_0 ;
  wire \m_lo[31]_i_69_n_0 ;
  wire \m_lo[31]_i_6_n_0 ;
  wire \m_lo[31]_i_70_n_0 ;
  wire \m_lo[31]_i_71_n_0 ;
  wire \m_lo[31]_i_72_n_0 ;
  wire \m_lo[31]_i_73_n_0 ;
  wire \m_lo[31]_i_74_n_0 ;
  wire \m_lo[31]_i_75_n_0 ;
  wire \m_lo[31]_i_76_n_0 ;
  wire \m_lo[31]_i_77_n_0 ;
  wire \m_lo[31]_i_78_n_0 ;
  wire \m_lo[31]_i_79_n_0 ;
  wire \m_lo[31]_i_7_n_0 ;
  wire \m_lo[31]_i_80_n_0 ;
  wire \m_lo[31]_i_81_n_0 ;
  wire \m_lo[31]_i_82_n_0 ;
  wire \m_lo[31]_i_83_n_0 ;
  wire \m_lo[31]_i_84_n_0 ;
  wire \m_lo[31]_i_85_n_0 ;
  wire \m_lo[31]_i_86_n_0 ;
  wire \m_lo[31]_i_87_n_0 ;
  wire \m_lo[31]_i_88_n_0 ;
  wire \m_lo[31]_i_89_n_0 ;
  wire \m_lo[31]_i_8_n_0 ;
  wire \m_lo[31]_i_90_n_0 ;
  wire \m_lo[31]_i_91_n_0 ;
  wire \m_lo[31]_i_92_n_0 ;
  wire \m_lo[31]_i_9_n_0 ;
  wire \m_lo[35]_i_13_n_0 ;
  wire \m_lo[35]_i_14_n_0 ;
  wire \m_lo[35]_i_15_n_0 ;
  wire \m_lo[35]_i_16_n_0 ;
  wire \m_lo[35]_i_17_n_0 ;
  wire \m_lo[35]_i_18_n_0 ;
  wire \m_lo[35]_i_19_n_0 ;
  wire \m_lo[35]_i_20_n_0 ;
  wire \m_lo[35]_i_21_n_0 ;
  wire \m_lo[35]_i_22_n_0 ;
  wire \m_lo[35]_i_23_n_0 ;
  wire \m_lo[35]_i_24_n_0 ;
  wire \m_lo[35]_i_25_n_0 ;
  wire \m_lo[35]_i_26_n_0 ;
  wire \m_lo[35]_i_27_n_0 ;
  wire \m_lo[35]_i_28_n_0 ;
  wire \m_lo[35]_i_29_n_0 ;
  wire \m_lo[35]_i_2_n_0 ;
  wire \m_lo[35]_i_30_n_0 ;
  wire \m_lo[35]_i_31_n_0 ;
  wire \m_lo[35]_i_32_n_0 ;
  wire \m_lo[35]_i_33_n_0 ;
  wire \m_lo[35]_i_34_n_0 ;
  wire \m_lo[35]_i_35_n_0 ;
  wire \m_lo[35]_i_36_n_0 ;
  wire \m_lo[35]_i_3_n_0 ;
  wire \m_lo[35]_i_41_n_0 ;
  wire \m_lo[35]_i_42_n_0 ;
  wire \m_lo[35]_i_43_n_0 ;
  wire \m_lo[35]_i_44_n_0 ;
  wire \m_lo[35]_i_45_n_0 ;
  wire \m_lo[35]_i_46_n_0 ;
  wire \m_lo[35]_i_47_n_0 ;
  wire \m_lo[35]_i_48_n_0 ;
  wire \m_lo[35]_i_49_n_0 ;
  wire \m_lo[35]_i_4_n_0 ;
  wire \m_lo[35]_i_50_n_0 ;
  wire \m_lo[35]_i_51_n_0 ;
  wire \m_lo[35]_i_52_n_0 ;
  wire \m_lo[35]_i_53_n_0 ;
  wire \m_lo[35]_i_54_n_0 ;
  wire \m_lo[35]_i_55_n_0 ;
  wire \m_lo[35]_i_56_n_0 ;
  wire \m_lo[35]_i_57_n_0 ;
  wire \m_lo[35]_i_58_n_0 ;
  wire \m_lo[35]_i_59_n_0 ;
  wire \m_lo[35]_i_5_n_0 ;
  wire \m_lo[35]_i_60_n_0 ;
  wire \m_lo[35]_i_61_n_0 ;
  wire \m_lo[35]_i_62_n_0 ;
  wire \m_lo[35]_i_63_n_0 ;
  wire \m_lo[35]_i_64_n_0 ;
  wire \m_lo[35]_i_65_n_0 ;
  wire \m_lo[35]_i_66_n_0 ;
  wire \m_lo[35]_i_67_n_0 ;
  wire \m_lo[35]_i_68_n_0 ;
  wire \m_lo[35]_i_69_n_0 ;
  wire \m_lo[35]_i_6_n_0 ;
  wire \m_lo[35]_i_70_n_0 ;
  wire \m_lo[35]_i_71_n_0 ;
  wire \m_lo[35]_i_72_n_0 ;
  wire \m_lo[35]_i_73_n_0 ;
  wire \m_lo[35]_i_74_n_0 ;
  wire \m_lo[35]_i_75_n_0 ;
  wire \m_lo[35]_i_76_n_0 ;
  wire \m_lo[35]_i_77_n_0 ;
  wire \m_lo[35]_i_78_n_0 ;
  wire \m_lo[35]_i_79_n_0 ;
  wire \m_lo[35]_i_7_n_0 ;
  wire \m_lo[35]_i_80_n_0 ;
  wire \m_lo[35]_i_81_n_0 ;
  wire \m_lo[35]_i_82_n_0 ;
  wire \m_lo[35]_i_83_n_0 ;
  wire \m_lo[35]_i_8_n_0 ;
  wire \m_lo[35]_i_9_n_0 ;
  wire \m_lo[39]_i_15_n_0 ;
  wire \m_lo[39]_i_16_n_0 ;
  wire \m_lo[39]_i_19_n_0 ;
  wire \m_lo[39]_i_20_n_0 ;
  wire \m_lo[39]_i_21_n_0 ;
  wire \m_lo[39]_i_22_n_0 ;
  wire \m_lo[39]_i_23_n_0 ;
  wire \m_lo[39]_i_24_n_0 ;
  wire \m_lo[39]_i_25_n_0 ;
  wire \m_lo[39]_i_26_n_0 ;
  wire \m_lo[39]_i_27_n_0 ;
  wire \m_lo[39]_i_28_n_0 ;
  wire \m_lo[39]_i_29_n_0 ;
  wire \m_lo[39]_i_2_n_0 ;
  wire \m_lo[39]_i_30_n_0 ;
  wire \m_lo[39]_i_31_n_0 ;
  wire \m_lo[39]_i_32_n_0 ;
  wire \m_lo[39]_i_33_n_0 ;
  wire \m_lo[39]_i_34_n_0 ;
  wire \m_lo[39]_i_35_n_0 ;
  wire \m_lo[39]_i_36_n_0 ;
  wire \m_lo[39]_i_3_n_0 ;
  wire \m_lo[39]_i_41_n_0 ;
  wire \m_lo[39]_i_42_n_0 ;
  wire \m_lo[39]_i_43_n_0 ;
  wire \m_lo[39]_i_44_n_0 ;
  wire \m_lo[39]_i_45_n_0 ;
  wire \m_lo[39]_i_46_n_0 ;
  wire \m_lo[39]_i_47_n_0 ;
  wire \m_lo[39]_i_48_n_0 ;
  wire \m_lo[39]_i_49_n_0 ;
  wire \m_lo[39]_i_4_n_0 ;
  wire \m_lo[39]_i_50_n_0 ;
  wire \m_lo[39]_i_51_n_0 ;
  wire \m_lo[39]_i_52_n_0 ;
  wire \m_lo[39]_i_53_n_0 ;
  wire \m_lo[39]_i_54_n_0 ;
  wire \m_lo[39]_i_55_n_0 ;
  wire \m_lo[39]_i_56_n_0 ;
  wire \m_lo[39]_i_57_n_0 ;
  wire \m_lo[39]_i_58_n_0 ;
  wire \m_lo[39]_i_59_n_0 ;
  wire \m_lo[39]_i_5_n_0 ;
  wire \m_lo[39]_i_60_n_0 ;
  wire \m_lo[39]_i_61_n_0 ;
  wire \m_lo[39]_i_62_n_0 ;
  wire \m_lo[39]_i_63_n_0 ;
  wire \m_lo[39]_i_64_n_0 ;
  wire \m_lo[39]_i_65_n_0 ;
  wire \m_lo[39]_i_66_n_0 ;
  wire \m_lo[39]_i_67_n_0 ;
  wire \m_lo[39]_i_68_n_0 ;
  wire \m_lo[39]_i_6_n_0 ;
  wire \m_lo[39]_i_7_n_0 ;
  wire \m_lo[39]_i_8_n_0 ;
  wire \m_lo[39]_i_9_n_0 ;
  wire \m_lo[3]_i_3_n_0 ;
  wire \m_lo[3]_i_5_n_0 ;
  wire \m_lo[3]_i_6_n_0 ;
  wire \m_lo[3]_i_7_n_0 ;
  wire \m_lo[40]_i_10_n_0 ;
  wire \m_lo[40]_i_11_n_0 ;
  wire \m_lo[40]_i_12_n_0 ;
  wire \m_lo[40]_i_13_n_0 ;
  wire \m_lo[40]_i_14_n_0 ;
  wire \m_lo[40]_i_15_n_0 ;
  wire \m_lo[40]_i_16_n_0 ;
  wire \m_lo[40]_i_17_n_0 ;
  wire \m_lo[40]_i_18_n_0 ;
  wire \m_lo[40]_i_19_n_0 ;
  wire \m_lo[40]_i_20_n_0 ;
  wire \m_lo[40]_i_43_n_0 ;
  wire \m_lo[40]_i_44_n_0 ;
  wire \m_lo[40]_i_45_n_0 ;
  wire \m_lo[40]_i_46_n_0 ;
  wire \m_lo[40]_i_47_n_0 ;
  wire \m_lo[40]_i_48_n_0 ;
  wire \m_lo[40]_i_49_n_0 ;
  wire \m_lo[40]_i_9_n_0 ;
  wire \m_lo[7]_i_21_n_0 ;
  wire \m_lo[7]_i_22_n_0 ;
  wire \m_lo[7]_i_23_n_0 ;
  wire \m_lo[7]_i_24_n_0 ;
  wire \m_lo[7]_i_25_n_0 ;
  wire \m_lo[7]_i_26_n_0 ;
  wire \m_lo[7]_i_27_n_0 ;
  wire \m_lo[7]_i_28_n_0 ;
  wire \m_lo[7]_i_2_n_0 ;
  wire \m_lo[7]_i_3_n_0 ;
  wire \m_lo[7]_i_4_n_0 ;
  wire \m_lo[7]_i_5_n_0 ;
  wire \m_lo[7]_i_6_n_0 ;
  wire \m_lo[7]_i_7_n_0 ;
  wire \m_lo[7]_i_8_n_0 ;
  wire \m_lo[7]_i_9_n_0 ;
  wire \m_lo_reg[11]_i_10_n_0 ;
  wire \m_lo_reg[11]_i_10_n_4 ;
  wire \m_lo_reg[11]_i_10_n_5 ;
  wire \m_lo_reg[11]_i_10_n_6 ;
  wire \m_lo_reg[11]_i_10_n_7 ;
  wire \m_lo_reg[11]_i_11_n_0 ;
  wire \m_lo_reg[11]_i_11_n_4 ;
  wire \m_lo_reg[11]_i_11_n_5 ;
  wire \m_lo_reg[11]_i_11_n_6 ;
  wire \m_lo_reg[11]_i_11_n_7 ;
  wire \m_lo_reg[11]_i_1_n_0 ;
  wire \m_lo_reg[11]_i_1_n_4 ;
  wire \m_lo_reg[11]_i_1_n_5 ;
  wire \m_lo_reg[11]_i_1_n_6 ;
  wire \m_lo_reg[11]_i_1_n_7 ;
  wire \m_lo_reg[11]_i_21_n_0 ;
  wire \m_lo_reg[11]_i_21_n_4 ;
  wire \m_lo_reg[11]_i_21_n_5 ;
  wire \m_lo_reg[11]_i_21_n_6 ;
  wire \m_lo_reg[11]_i_21_n_7 ;
  wire \m_lo_reg[11]_i_24_n_4 ;
  wire \m_lo_reg[15]_i_10_n_0 ;
  wire \m_lo_reg[15]_i_10_n_4 ;
  wire \m_lo_reg[15]_i_10_n_5 ;
  wire \m_lo_reg[15]_i_10_n_6 ;
  wire \m_lo_reg[15]_i_10_n_7 ;
  wire \m_lo_reg[15]_i_11_n_0 ;
  wire \m_lo_reg[15]_i_11_n_4 ;
  wire \m_lo_reg[15]_i_11_n_5 ;
  wire \m_lo_reg[15]_i_11_n_6 ;
  wire \m_lo_reg[15]_i_11_n_7 ;
  wire \m_lo_reg[15]_i_1_n_0 ;
  wire \m_lo_reg[15]_i_1_n_4 ;
  wire \m_lo_reg[15]_i_1_n_5 ;
  wire \m_lo_reg[15]_i_1_n_6 ;
  wire \m_lo_reg[15]_i_1_n_7 ;
  wire \m_lo_reg[15]_i_21_n_0 ;
  wire \m_lo_reg[15]_i_21_n_4 ;
  wire \m_lo_reg[15]_i_21_n_5 ;
  wire \m_lo_reg[15]_i_21_n_6 ;
  wire \m_lo_reg[15]_i_21_n_7 ;
  wire \m_lo_reg[15]_i_23_n_0 ;
  wire \m_lo_reg[15]_i_23_n_4 ;
  wire \m_lo_reg[15]_i_23_n_5 ;
  wire \m_lo_reg[15]_i_24_n_0 ;
  wire \m_lo_reg[15]_i_24_n_4 ;
  wire \m_lo_reg[15]_i_24_n_5 ;
  wire \m_lo_reg[15]_i_24_n_6 ;
  wire \m_lo_reg[15]_i_24_n_7 ;
  wire \m_lo_reg[19]_i_10_n_0 ;
  wire \m_lo_reg[19]_i_10_n_4 ;
  wire \m_lo_reg[19]_i_10_n_5 ;
  wire \m_lo_reg[19]_i_10_n_6 ;
  wire \m_lo_reg[19]_i_10_n_7 ;
  wire \m_lo_reg[19]_i_11_n_0 ;
  wire \m_lo_reg[19]_i_11_n_4 ;
  wire \m_lo_reg[19]_i_11_n_5 ;
  wire \m_lo_reg[19]_i_11_n_6 ;
  wire \m_lo_reg[19]_i_11_n_7 ;
  wire \m_lo_reg[19]_i_12_n_0 ;
  wire \m_lo_reg[19]_i_12_n_4 ;
  wire \m_lo_reg[19]_i_12_n_5 ;
  wire \m_lo_reg[19]_i_12_n_6 ;
  wire \m_lo_reg[19]_i_12_n_7 ;
  wire \m_lo_reg[19]_i_1_n_0 ;
  wire \m_lo_reg[19]_i_1_n_4 ;
  wire \m_lo_reg[19]_i_1_n_5 ;
  wire \m_lo_reg[19]_i_1_n_6 ;
  wire \m_lo_reg[19]_i_1_n_7 ;
  wire \m_lo_reg[19]_i_21_n_0 ;
  wire \m_lo_reg[19]_i_21_n_4 ;
  wire \m_lo_reg[19]_i_21_n_5 ;
  wire \m_lo_reg[19]_i_21_n_6 ;
  wire \m_lo_reg[19]_i_21_n_7 ;
  wire \m_lo_reg[19]_i_30_n_0 ;
  wire \m_lo_reg[19]_i_30_n_4 ;
  wire \m_lo_reg[19]_i_30_n_5 ;
  wire \m_lo_reg[19]_i_30_n_6 ;
  wire \m_lo_reg[19]_i_31_n_0 ;
  wire \m_lo_reg[19]_i_31_n_4 ;
  wire \m_lo_reg[19]_i_31_n_5 ;
  wire \m_lo_reg[19]_i_31_n_6 ;
  wire \m_lo_reg[19]_i_31_n_7 ;
  wire \m_lo_reg[19]_i_32_n_0 ;
  wire \m_lo_reg[19]_i_32_n_4 ;
  wire \m_lo_reg[19]_i_32_n_5 ;
  wire \m_lo_reg[19]_i_32_n_6 ;
  wire \m_lo_reg[19]_i_32_n_7 ;
  wire \m_lo_reg[23]_i_10_n_0 ;
  wire \m_lo_reg[23]_i_10_n_4 ;
  wire \m_lo_reg[23]_i_10_n_5 ;
  wire \m_lo_reg[23]_i_10_n_6 ;
  wire \m_lo_reg[23]_i_10_n_7 ;
  wire \m_lo_reg[23]_i_11_n_0 ;
  wire \m_lo_reg[23]_i_11_n_4 ;
  wire \m_lo_reg[23]_i_11_n_5 ;
  wire \m_lo_reg[23]_i_11_n_6 ;
  wire \m_lo_reg[23]_i_11_n_7 ;
  wire \m_lo_reg[23]_i_12_n_0 ;
  wire \m_lo_reg[23]_i_12_n_4 ;
  wire \m_lo_reg[23]_i_12_n_5 ;
  wire \m_lo_reg[23]_i_12_n_6 ;
  wire \m_lo_reg[23]_i_12_n_7 ;
  wire \m_lo_reg[23]_i_1_n_0 ;
  wire \m_lo_reg[23]_i_1_n_4 ;
  wire \m_lo_reg[23]_i_1_n_5 ;
  wire \m_lo_reg[23]_i_1_n_6 ;
  wire \m_lo_reg[23]_i_1_n_7 ;
  wire \m_lo_reg[23]_i_37_n_0 ;
  wire \m_lo_reg[23]_i_37_n_4 ;
  wire \m_lo_reg[23]_i_37_n_5 ;
  wire \m_lo_reg[23]_i_37_n_6 ;
  wire \m_lo_reg[23]_i_37_n_7 ;
  wire \m_lo_reg[23]_i_38_n_0 ;
  wire \m_lo_reg[23]_i_38_n_4 ;
  wire \m_lo_reg[23]_i_38_n_5 ;
  wire \m_lo_reg[23]_i_38_n_6 ;
  wire \m_lo_reg[23]_i_38_n_7 ;
  wire \m_lo_reg[23]_i_39_n_0 ;
  wire \m_lo_reg[23]_i_39_n_4 ;
  wire \m_lo_reg[23]_i_39_n_5 ;
  wire \m_lo_reg[23]_i_39_n_6 ;
  wire \m_lo_reg[23]_i_39_n_7 ;
  wire \m_lo_reg[27]_i_10_n_0 ;
  wire \m_lo_reg[27]_i_10_n_4 ;
  wire \m_lo_reg[27]_i_10_n_5 ;
  wire \m_lo_reg[27]_i_10_n_6 ;
  wire \m_lo_reg[27]_i_10_n_7 ;
  wire \m_lo_reg[27]_i_11_n_0 ;
  wire \m_lo_reg[27]_i_11_n_4 ;
  wire \m_lo_reg[27]_i_11_n_5 ;
  wire \m_lo_reg[27]_i_11_n_6 ;
  wire \m_lo_reg[27]_i_11_n_7 ;
  wire \m_lo_reg[27]_i_12_n_0 ;
  wire \m_lo_reg[27]_i_12_n_4 ;
  wire \m_lo_reg[27]_i_12_n_5 ;
  wire \m_lo_reg[27]_i_12_n_6 ;
  wire \m_lo_reg[27]_i_12_n_7 ;
  wire \m_lo_reg[27]_i_1_n_0 ;
  wire \m_lo_reg[27]_i_1_n_4 ;
  wire \m_lo_reg[27]_i_1_n_5 ;
  wire \m_lo_reg[27]_i_1_n_6 ;
  wire \m_lo_reg[27]_i_1_n_7 ;
  wire \m_lo_reg[27]_i_37_n_0 ;
  wire \m_lo_reg[27]_i_37_n_4 ;
  wire \m_lo_reg[27]_i_37_n_5 ;
  wire \m_lo_reg[27]_i_37_n_6 ;
  wire \m_lo_reg[27]_i_37_n_7 ;
  wire \m_lo_reg[27]_i_38_n_0 ;
  wire \m_lo_reg[27]_i_38_n_4 ;
  wire \m_lo_reg[27]_i_38_n_5 ;
  wire \m_lo_reg[27]_i_38_n_6 ;
  wire \m_lo_reg[27]_i_38_n_7 ;
  wire \m_lo_reg[27]_i_39_n_0 ;
  wire \m_lo_reg[27]_i_39_n_4 ;
  wire \m_lo_reg[27]_i_39_n_5 ;
  wire \m_lo_reg[27]_i_39_n_6 ;
  wire \m_lo_reg[27]_i_39_n_7 ;
  wire \m_lo_reg[27]_i_40_n_0 ;
  wire \m_lo_reg[27]_i_40_n_4 ;
  wire \m_lo_reg[27]_i_40_n_5 ;
  wire \m_lo_reg[27]_i_40_n_6 ;
  wire \m_lo_reg[27]_i_40_n_7 ;
  wire \m_lo_reg[31]_i_10_n_0 ;
  wire \m_lo_reg[31]_i_10_n_4 ;
  wire \m_lo_reg[31]_i_10_n_5 ;
  wire \m_lo_reg[31]_i_10_n_6 ;
  wire \m_lo_reg[31]_i_10_n_7 ;
  wire \m_lo_reg[31]_i_11_n_0 ;
  wire \m_lo_reg[31]_i_11_n_4 ;
  wire \m_lo_reg[31]_i_11_n_5 ;
  wire \m_lo_reg[31]_i_11_n_6 ;
  wire \m_lo_reg[31]_i_11_n_7 ;
  wire \m_lo_reg[31]_i_12_n_0 ;
  wire \m_lo_reg[31]_i_12_n_4 ;
  wire \m_lo_reg[31]_i_12_n_5 ;
  wire \m_lo_reg[31]_i_12_n_6 ;
  wire \m_lo_reg[31]_i_12_n_7 ;
  wire \m_lo_reg[31]_i_1_n_0 ;
  wire \m_lo_reg[31]_i_1_n_4 ;
  wire \m_lo_reg[31]_i_1_n_5 ;
  wire \m_lo_reg[31]_i_1_n_6 ;
  wire \m_lo_reg[31]_i_1_n_7 ;
  wire \m_lo_reg[31]_i_37_n_0 ;
  wire \m_lo_reg[31]_i_37_n_4 ;
  wire \m_lo_reg[31]_i_37_n_5 ;
  wire \m_lo_reg[31]_i_37_n_6 ;
  wire \m_lo_reg[31]_i_37_n_7 ;
  wire \m_lo_reg[31]_i_38_n_0 ;
  wire \m_lo_reg[31]_i_38_n_4 ;
  wire \m_lo_reg[31]_i_38_n_5 ;
  wire \m_lo_reg[31]_i_38_n_6 ;
  wire \m_lo_reg[31]_i_38_n_7 ;
  wire \m_lo_reg[31]_i_39_n_0 ;
  wire \m_lo_reg[31]_i_39_n_4 ;
  wire \m_lo_reg[31]_i_39_n_5 ;
  wire \m_lo_reg[31]_i_39_n_6 ;
  wire \m_lo_reg[31]_i_39_n_7 ;
  wire \m_lo_reg[31]_i_40_n_0 ;
  wire \m_lo_reg[31]_i_40_n_4 ;
  wire \m_lo_reg[31]_i_40_n_5 ;
  wire \m_lo_reg[31]_i_40_n_6 ;
  wire \m_lo_reg[31]_i_40_n_7 ;
  wire \m_lo_reg[35]_i_10_n_0 ;
  wire \m_lo_reg[35]_i_10_n_4 ;
  wire \m_lo_reg[35]_i_10_n_5 ;
  wire \m_lo_reg[35]_i_10_n_6 ;
  wire \m_lo_reg[35]_i_10_n_7 ;
  wire \m_lo_reg[35]_i_11_n_0 ;
  wire \m_lo_reg[35]_i_11_n_4 ;
  wire \m_lo_reg[35]_i_11_n_5 ;
  wire \m_lo_reg[35]_i_11_n_6 ;
  wire \m_lo_reg[35]_i_11_n_7 ;
  wire \m_lo_reg[35]_i_12_n_0 ;
  wire \m_lo_reg[35]_i_12_n_4 ;
  wire \m_lo_reg[35]_i_12_n_5 ;
  wire \m_lo_reg[35]_i_12_n_6 ;
  wire \m_lo_reg[35]_i_12_n_7 ;
  wire \m_lo_reg[35]_i_1_n_0 ;
  wire \m_lo_reg[35]_i_1_n_4 ;
  wire \m_lo_reg[35]_i_1_n_5 ;
  wire \m_lo_reg[35]_i_1_n_6 ;
  wire \m_lo_reg[35]_i_1_n_7 ;
  wire \m_lo_reg[35]_i_37_n_0 ;
  wire \m_lo_reg[35]_i_37_n_4 ;
  wire \m_lo_reg[35]_i_37_n_5 ;
  wire \m_lo_reg[35]_i_37_n_6 ;
  wire \m_lo_reg[35]_i_37_n_7 ;
  wire \m_lo_reg[35]_i_38_n_0 ;
  wire \m_lo_reg[35]_i_38_n_4 ;
  wire \m_lo_reg[35]_i_38_n_5 ;
  wire \m_lo_reg[35]_i_38_n_6 ;
  wire \m_lo_reg[35]_i_38_n_7 ;
  wire \m_lo_reg[35]_i_39_n_0 ;
  wire \m_lo_reg[35]_i_39_n_4 ;
  wire \m_lo_reg[35]_i_39_n_5 ;
  wire \m_lo_reg[35]_i_39_n_6 ;
  wire \m_lo_reg[35]_i_39_n_7 ;
  wire \m_lo_reg[35]_i_40_n_5 ;
  wire \m_lo_reg[35]_i_40_n_6 ;
  wire \m_lo_reg[35]_i_40_n_7 ;
  wire \m_lo_reg[39]_i_10_n_0 ;
  wire \m_lo_reg[39]_i_10_n_4 ;
  wire \m_lo_reg[39]_i_10_n_5 ;
  wire \m_lo_reg[39]_i_10_n_6 ;
  wire \m_lo_reg[39]_i_10_n_7 ;
  wire \m_lo_reg[39]_i_11_n_0 ;
  wire \m_lo_reg[39]_i_11_n_4 ;
  wire \m_lo_reg[39]_i_11_n_5 ;
  wire \m_lo_reg[39]_i_11_n_6 ;
  wire \m_lo_reg[39]_i_11_n_7 ;
  wire \m_lo_reg[39]_i_12_n_0 ;
  wire \m_lo_reg[39]_i_12_n_4 ;
  wire \m_lo_reg[39]_i_12_n_5 ;
  wire \m_lo_reg[39]_i_12_n_6 ;
  wire \m_lo_reg[39]_i_12_n_7 ;
  wire \m_lo_reg[39]_i_1_n_0 ;
  wire \m_lo_reg[39]_i_1_n_4 ;
  wire \m_lo_reg[39]_i_1_n_5 ;
  wire \m_lo_reg[39]_i_1_n_6 ;
  wire \m_lo_reg[39]_i_1_n_7 ;
  wire \m_lo_reg[39]_i_37_n_0 ;
  wire \m_lo_reg[39]_i_37_n_4 ;
  wire \m_lo_reg[39]_i_37_n_5 ;
  wire \m_lo_reg[39]_i_37_n_6 ;
  wire \m_lo_reg[39]_i_37_n_7 ;
  wire \m_lo_reg[39]_i_38_n_0 ;
  wire \m_lo_reg[39]_i_38_n_4 ;
  wire \m_lo_reg[39]_i_38_n_5 ;
  wire \m_lo_reg[39]_i_38_n_6 ;
  wire \m_lo_reg[39]_i_38_n_7 ;
  wire \m_lo_reg[39]_i_39_n_6 ;
  wire \m_lo_reg[39]_i_39_n_7 ;
  wire \m_lo_reg[3]_i_1_n_0 ;
  wire \m_lo_reg[3]_i_1_n_4 ;
  wire \m_lo_reg[3]_i_1_n_5 ;
  wire \m_lo_reg[3]_i_1_n_6 ;
  wire \m_lo_reg[3]_i_1_n_7 ;
  wire \m_lo_reg[40]_i_1_n_7 ;
  wire \m_lo_reg[40]_i_36_n_4 ;
  wire \m_lo_reg[40]_i_36_n_5 ;
  wire \m_lo_reg[40]_i_36_n_6 ;
  wire \m_lo_reg[40]_i_36_n_7 ;
  wire \m_lo_reg[40]_i_37_n_7 ;
  wire \m_lo_reg[40]_i_3_n_5 ;
  wire \m_lo_reg[40]_i_3_n_6 ;
  wire \m_lo_reg[40]_i_3_n_7 ;
  wire \m_lo_reg[40]_i_4_n_0 ;
  wire \m_lo_reg[40]_i_4_n_4 ;
  wire \m_lo_reg[40]_i_4_n_5 ;
  wire \m_lo_reg[40]_i_4_n_6 ;
  wire \m_lo_reg[40]_i_4_n_7 ;
  wire \m_lo_reg[40]_i_5_n_7 ;
  wire \m_lo_reg[40]_i_6_n_7 ;
  wire \m_lo_reg[7]_i_10_n_0 ;
  wire \m_lo_reg[7]_i_10_n_4 ;
  wire \m_lo_reg[7]_i_10_n_6 ;
  wire \m_lo_reg[7]_i_11_n_0 ;
  wire \m_lo_reg[7]_i_11_n_4 ;
  wire \m_lo_reg[7]_i_11_n_5 ;
  wire \m_lo_reg[7]_i_11_n_6 ;
  wire \m_lo_reg[7]_i_11_n_7 ;
  wire \m_lo_reg[7]_i_1_n_0 ;
  wire \m_lo_reg[7]_i_1_n_4 ;
  wire \m_lo_reg[7]_i_1_n_5 ;
  wire \m_lo_reg[7]_i_1_n_6 ;
  wire \m_lo_reg[7]_i_1_n_7 ;
  wire \m_lo_reg[7]_i_20_n_0 ;
  wire \m_lo_reg[7]_i_20_n_4 ;
  wire \m_lo_reg[7]_i_20_n_5 ;
  wire \m_lo_reg[7]_i_20_n_6 ;
  wire \m_lo_reg[7]_i_20_n_7 ;
  wire [16:0]mul_b;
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
  wire \p_hi[11]_i_2_n_0 ;
  wire \p_hi[11]_i_3_n_0 ;
  wire \p_hi[11]_i_4_n_0 ;
  wire \p_hi[11]_i_5_n_0 ;
  wire \p_hi[15]_i_2_n_0 ;
  wire \p_hi[15]_i_3_n_0 ;
  wire \p_hi[15]_i_4_n_0 ;
  wire \p_hi[15]_i_5_n_0 ;
  wire \p_hi[19]_i_2_n_0 ;
  wire \p_hi[19]_i_3_n_0 ;
  wire \p_hi[19]_i_4_n_0 ;
  wire \p_hi[19]_i_5_n_0 ;
  wire \p_hi[23]_i_2_n_0 ;
  wire \p_hi[23]_i_3_n_0 ;
  wire \p_hi[23]_i_4_n_0 ;
  wire \p_hi[23]_i_5_n_0 ;
  wire \p_hi[27]_i_2_n_0 ;
  wire \p_hi[3]_i_2_n_0 ;
  wire \p_hi[3]_i_3_n_0 ;
  wire \p_hi[3]_i_4_n_0 ;
  wire \p_hi[3]_i_5_n_0 ;
  wire \p_hi[7]_i_2_n_0 ;
  wire \p_hi[7]_i_3_n_0 ;
  wire \p_hi[7]_i_4_n_0 ;
  wire \p_hi[7]_i_5_n_0 ;
  wire \p_hi_reg[11]_i_1_n_0 ;
  wire \p_hi_reg[11]_i_1_n_4 ;
  wire \p_hi_reg[11]_i_1_n_5 ;
  wire \p_hi_reg[11]_i_1_n_6 ;
  wire \p_hi_reg[11]_i_1_n_7 ;
  wire \p_hi_reg[15]_i_1_n_0 ;
  wire \p_hi_reg[15]_i_1_n_4 ;
  wire \p_hi_reg[15]_i_1_n_5 ;
  wire \p_hi_reg[15]_i_1_n_6 ;
  wire \p_hi_reg[15]_i_1_n_7 ;
  wire \p_hi_reg[19]_i_1_n_0 ;
  wire \p_hi_reg[19]_i_1_n_4 ;
  wire \p_hi_reg[19]_i_1_n_5 ;
  wire \p_hi_reg[19]_i_1_n_6 ;
  wire \p_hi_reg[19]_i_1_n_7 ;
  wire \p_hi_reg[23]_i_1_n_0 ;
  wire \p_hi_reg[23]_i_1_n_4 ;
  wire \p_hi_reg[23]_i_1_n_5 ;
  wire \p_hi_reg[23]_i_1_n_6 ;
  wire \p_hi_reg[23]_i_1_n_7 ;
  wire \p_hi_reg[27]_i_1_n_0 ;
  wire \p_hi_reg[27]_i_1_n_4 ;
  wire \p_hi_reg[27]_i_1_n_5 ;
  wire \p_hi_reg[27]_i_1_n_6 ;
  wire \p_hi_reg[27]_i_1_n_7 ;
  wire [23:0]\p_hi_reg[30]_0 ;
  wire \p_hi_reg[31]_i_1_n_0 ;
  wire \p_hi_reg[31]_i_1_n_4 ;
  wire \p_hi_reg[31]_i_1_n_5 ;
  wire \p_hi_reg[31]_i_1_n_6 ;
  wire \p_hi_reg[31]_i_1_n_7 ;
  wire \p_hi_reg[32]_i_1_n_7 ;
  wire \p_hi_reg[3]_i_1_n_0 ;
  wire \p_hi_reg[3]_i_1_n_4 ;
  wire \p_hi_reg[3]_i_1_n_5 ;
  wire \p_hi_reg[3]_i_1_n_6 ;
  wire \p_hi_reg[3]_i_1_n_7 ;
  wire \p_hi_reg[7]_i_1_n_0 ;
  wire \p_hi_reg[7]_i_1_n_4 ;
  wire \p_hi_reg[7]_i_1_n_5 ;
  wire \p_hi_reg[7]_i_1_n_6 ;
  wire \p_hi_reg[7]_i_1_n_7 ;
  wire \p_hi_reg_n_0_[0] ;
  wire \p_hi_reg_n_0_[1] ;
  wire \p_hi_reg_n_0_[2] ;
  wire \p_hi_reg_n_0_[31] ;
  wire \p_hi_reg_n_0_[32] ;
  wire \p_hi_reg_n_0_[3] ;
  wire \p_hi_reg_n_0_[4] ;
  wire \p_hi_reg_n_0_[5] ;
  wire \p_hi_reg_n_0_[6] ;
  wire [41:17]p_lo;
  wire \p_lo[19]_i_10_n_0 ;
  wire \p_lo[19]_i_11_n_0 ;
  wire \p_lo[19]_i_13_n_0 ;
  wire \p_lo[19]_i_14_n_0 ;
  wire \p_lo[19]_i_15_n_0 ;
  wire \p_lo[19]_i_16_n_0 ;
  wire \p_lo[19]_i_18_n_0 ;
  wire \p_lo[19]_i_19_n_0 ;
  wire \p_lo[19]_i_20_n_0 ;
  wire \p_lo[19]_i_21_n_0 ;
  wire \p_lo[19]_i_22_n_0 ;
  wire \p_lo[19]_i_23_n_0 ;
  wire \p_lo[19]_i_24_n_0 ;
  wire \p_lo[19]_i_25_n_0 ;
  wire \p_lo[19]_i_3_n_0 ;
  wire \p_lo[19]_i_4_n_0 ;
  wire \p_lo[19]_i_5_n_0 ;
  wire \p_lo[19]_i_6_n_0 ;
  wire \p_lo[19]_i_8_n_0 ;
  wire \p_lo[19]_i_9_n_0 ;
  wire \p_lo[23]_i_2_n_0 ;
  wire \p_lo[23]_i_3_n_0 ;
  wire \p_lo[23]_i_4_n_0 ;
  wire \p_lo[23]_i_5_n_0 ;
  wire \p_lo[27]_i_2_n_0 ;
  wire \p_lo[31]_i_2_n_0 ;
  wire [0:0]p_lo_d;
  wire \p_lo_reg[19]_i_12_n_0 ;
  wire \p_lo_reg[19]_i_17_n_0 ;
  wire \p_lo_reg[19]_i_1_n_0 ;
  wire \p_lo_reg[19]_i_1_n_4 ;
  wire \p_lo_reg[19]_i_1_n_5 ;
  wire \p_lo_reg[19]_i_1_n_6 ;
  wire \p_lo_reg[19]_i_1_n_7 ;
  wire \p_lo_reg[19]_i_2_n_0 ;
  wire \p_lo_reg[19]_i_7_n_0 ;
  wire \p_lo_reg[23]_i_1_n_0 ;
  wire \p_lo_reg[23]_i_1_n_4 ;
  wire \p_lo_reg[23]_i_1_n_5 ;
  wire \p_lo_reg[23]_i_1_n_6 ;
  wire \p_lo_reg[23]_i_1_n_7 ;
  wire \p_lo_reg[27]_i_1_n_0 ;
  wire \p_lo_reg[27]_i_1_n_4 ;
  wire \p_lo_reg[27]_i_1_n_5 ;
  wire \p_lo_reg[27]_i_1_n_6 ;
  wire \p_lo_reg[27]_i_1_n_7 ;
  wire \p_lo_reg[31]_i_1_n_0 ;
  wire \p_lo_reg[31]_i_1_n_4 ;
  wire \p_lo_reg[31]_i_1_n_5 ;
  wire \p_lo_reg[31]_i_1_n_6 ;
  wire \p_lo_reg[31]_i_1_n_7 ;
  wire \p_lo_reg[35]_i_1_n_0 ;
  wire \p_lo_reg[35]_i_1_n_4 ;
  wire \p_lo_reg[35]_i_1_n_5 ;
  wire \p_lo_reg[35]_i_1_n_6 ;
  wire \p_lo_reg[35]_i_1_n_7 ;
  wire \p_lo_reg[39]_i_1_n_0 ;
  wire \p_lo_reg[39]_i_1_n_4 ;
  wire \p_lo_reg[39]_i_1_n_5 ;
  wire \p_lo_reg[39]_i_1_n_6 ;
  wire \p_lo_reg[39]_i_1_n_7 ;
  wire \p_lo_reg[41]_i_1_n_6 ;
  wire \p_lo_reg[41]_i_1_n_7 ;
  wire \p_lo_reg_n_0_[16] ;
  wire sat_i_2_n_0;
  wire [2:0]\NLW_m_hi_reg[11]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_hi_reg[11]_i_15_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_hi_reg[15]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_hi_reg[15]_i_22_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_hi_reg[15]_i_23_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_hi_reg[19]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_hi_reg[19]_i_22_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_hi_reg[19]_i_23_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_hi_reg[23]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_hi_reg[23]_i_22_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_hi_reg[23]_i_23_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_hi_reg[27]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_hi_reg[27]_i_22_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_hi_reg[27]_i_23_CO_UNCONNECTED ;
  wire [3:0]\NLW_m_hi_reg[31]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_m_hi_reg[31]_i_17_CO_UNCONNECTED ;
  wire [3:2]\NLW_m_hi_reg[31]_i_17_O_UNCONNECTED ;
  wire [2:0]\NLW_m_hi_reg[31]_i_24_CO_UNCONNECTED ;
  wire [3:0]\NLW_m_hi_reg[31]_i_25_CO_UNCONNECTED ;
  wire [3:3]\NLW_m_hi_reg[31]_i_25_O_UNCONNECTED ;
  wire [2:0]\NLW_m_hi_reg[3]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_m_hi_reg[3]_i_14_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_hi_reg[3]_i_14_O_UNCONNECTED ;
  wire [2:0]\NLW_m_hi_reg[3]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_hi_reg[7]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_hi_reg[7]_i_4_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[11]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[11]_i_10_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[11]_i_11_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[11]_i_21_CO_UNCONNECTED ;
  wire [3:0]\NLW_m_lo_reg[11]_i_24_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[11]_i_24_O_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[15]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[15]_i_10_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[15]_i_11_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[15]_i_21_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[15]_i_23_CO_UNCONNECTED ;
  wire [1:0]\NLW_m_lo_reg[15]_i_23_O_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[15]_i_24_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[19]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[19]_i_10_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[19]_i_11_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[19]_i_12_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[19]_i_21_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[19]_i_30_CO_UNCONNECTED ;
  wire [0:0]\NLW_m_lo_reg[19]_i_30_O_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[19]_i_31_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[19]_i_32_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[23]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[23]_i_10_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[23]_i_11_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[23]_i_12_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[23]_i_37_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[23]_i_38_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[23]_i_39_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[27]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[27]_i_10_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[27]_i_11_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[27]_i_12_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[27]_i_37_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[27]_i_38_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[27]_i_39_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[27]_i_40_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[31]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[31]_i_10_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[31]_i_11_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[31]_i_12_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[31]_i_37_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[31]_i_38_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[31]_i_39_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[31]_i_40_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[35]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[35]_i_10_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[35]_i_11_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[35]_i_12_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[35]_i_37_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[35]_i_38_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[35]_i_39_CO_UNCONNECTED ;
  wire [3:0]\NLW_m_lo_reg[35]_i_40_CO_UNCONNECTED ;
  wire [3:3]\NLW_m_lo_reg[35]_i_40_O_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[39]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[39]_i_10_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[39]_i_11_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[39]_i_12_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[39]_i_37_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[39]_i_38_CO_UNCONNECTED ;
  wire [3:0]\NLW_m_lo_reg[39]_i_39_CO_UNCONNECTED ;
  wire [3:2]\NLW_m_lo_reg[39]_i_39_O_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[3]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_m_lo_reg[40]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_m_lo_reg[40]_i_1_O_UNCONNECTED ;
  wire [3:0]\NLW_m_lo_reg[40]_i_3_CO_UNCONNECTED ;
  wire [3:3]\NLW_m_lo_reg[40]_i_3_O_UNCONNECTED ;
  wire [3:0]\NLW_m_lo_reg[40]_i_36_CO_UNCONNECTED ;
  wire [3:0]\NLW_m_lo_reg[40]_i_37_CO_UNCONNECTED ;
  wire [3:1]\NLW_m_lo_reg[40]_i_37_O_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[40]_i_4_CO_UNCONNECTED ;
  wire [3:0]\NLW_m_lo_reg[40]_i_5_CO_UNCONNECTED ;
  wire [3:1]\NLW_m_lo_reg[40]_i_5_O_UNCONNECTED ;
  wire [3:0]\NLW_m_lo_reg[40]_i_6_CO_UNCONNECTED ;
  wire [3:1]\NLW_m_lo_reg[40]_i_6_O_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[7]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[7]_i_10_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[7]_i_10_O_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[7]_i_11_CO_UNCONNECTED ;
  wire [2:0]\NLW_m_lo_reg[7]_i_20_CO_UNCONNECTED ;
  wire [2:0]\NLW_mul_b_reg[12]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_mul_b_reg[16]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_mul_b_reg[20]_i_2_CO_UNCONNECTED ;
  wire [3:0]\NLW_mul_b_reg[24]_i_3_CO_UNCONNECTED ;
  wire [2:0]\NLW_mul_b_reg[4]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_mul_b_reg[8]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_p_hi_reg[11]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_p_hi_reg[15]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_p_hi_reg[19]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_p_hi_reg[23]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_p_hi_reg[27]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_p_hi_reg[31]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_p_hi_reg[32]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_p_hi_reg[32]_i_1_O_UNCONNECTED ;
  wire [2:0]\NLW_p_hi_reg[3]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_p_hi_reg[7]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_p_lo_reg[19]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_p_lo_reg[19]_i_12_CO_UNCONNECTED ;
  wire [3:0]\NLW_p_lo_reg[19]_i_12_O_UNCONNECTED ;
  wire [2:0]\NLW_p_lo_reg[19]_i_17_CO_UNCONNECTED ;
  wire [3:0]\NLW_p_lo_reg[19]_i_17_O_UNCONNECTED ;
  wire [2:0]\NLW_p_lo_reg[19]_i_2_CO_UNCONNECTED ;
  wire [3:0]\NLW_p_lo_reg[19]_i_2_O_UNCONNECTED ;
  wire [2:0]\NLW_p_lo_reg[19]_i_7_CO_UNCONNECTED ;
  wire [3:0]\NLW_p_lo_reg[19]_i_7_O_UNCONNECTED ;
  wire [2:0]\NLW_p_lo_reg[23]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_p_lo_reg[27]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_p_lo_reg[31]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_p_lo_reg[35]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_p_lo_reg[39]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_p_lo_reg[41]_i_1_CO_UNCONNECTED ;
  wire [3:2]\NLW_p_lo_reg[41]_i_1_O_UNCONNECTED ;

  FDRE \a1_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(D[0]),
        .Q(a1[0]),
        .R(1'b0));
  FDRE \a1_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(D[10]),
        .Q(a1[10]),
        .R(1'b0));
  FDRE \a1_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(D[11]),
        .Q(a1[11]),
        .R(1'b0));
  FDRE \a1_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(D[12]),
        .Q(a1[12]),
        .R(1'b0));
  FDRE \a1_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(D[13]),
        .Q(a1[13]),
        .R(1'b0));
  FDRE \a1_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(D[14]),
        .Q(a1[14]),
        .R(1'b0));
  FDRE \a1_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(D[15]),
        .Q(a1[15]),
        .R(1'b0));
  FDRE \a1_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(D[16]),
        .Q(a1[16]),
        .R(1'b0));
  FDRE \a1_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(D[17]),
        .Q(a1[17]),
        .R(1'b0));
  FDRE \a1_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(D[18]),
        .Q(a1[18]),
        .R(1'b0));
  FDRE \a1_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(D[19]),
        .Q(a1[19]),
        .R(1'b0));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT CRITICAL_CELL_OPT" *) 
  FDRE \a1_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(D[1]),
        .Q(a1[1]),
        .R(1'b0));
  (* ORIG_CELL_NAME = "a1_reg[1]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \a1_reg[1]_replica 
       (.C(clk),
        .CE(1'b1),
        .D(D[1]),
        .Q(\a1[1]_repN ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "a1_reg[1]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \a1_reg[1]_replica_1 
       (.C(clk),
        .CE(1'b1),
        .D(D[1]),
        .Q(\a1[1]_repN_1 ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "a1_reg[1]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \a1_reg[1]_replica_2 
       (.C(clk),
        .CE(1'b1),
        .D(D[1]),
        .Q(\a1[1]_repN_2 ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "a1_reg[1]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \a1_reg[1]_replica_3 
       (.C(clk),
        .CE(1'b1),
        .D(D[1]),
        .Q(\a1[1]_repN_3 ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "a1_reg[1]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \a1_reg[1]_replica_4 
       (.C(clk),
        .CE(1'b1),
        .D(D[1]),
        .Q(\a1[1]_repN_4 ),
        .R(1'b0));
  FDRE \a1_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(D[20]),
        .Q(a1[20]),
        .R(1'b0));
  FDRE \a1_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(D[21]),
        .Q(a1[21]),
        .R(1'b0));
  FDRE \a1_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(D[22]),
        .Q(a1[22]),
        .R(1'b0));
  FDRE \a1_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(D[23]),
        .Q(a1[23]),
        .R(1'b0));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE \a1_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(D[2]),
        .Q(a1[2]),
        .R(1'b0));
  (* ORIG_CELL_NAME = "a1_reg[2]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \a1_reg[2]_replica 
       (.C(clk),
        .CE(1'b1),
        .D(D[2]),
        .Q(\a1[2]_repN ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "a1_reg[2]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \a1_reg[2]_replica_1 
       (.C(clk),
        .CE(1'b1),
        .D(D[2]),
        .Q(\a1[2]_repN_1 ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "a1_reg[2]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \a1_reg[2]_replica_2 
       (.C(clk),
        .CE(1'b1),
        .D(D[2]),
        .Q(\a1[2]_repN_2 ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "a1_reg[2]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \a1_reg[2]_replica_3 
       (.C(clk),
        .CE(1'b1),
        .D(D[2]),
        .Q(\a1[2]_repN_3 ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "a1_reg[2]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \a1_reg[2]_replica_4 
       (.C(clk),
        .CE(1'b1),
        .D(D[2]),
        .Q(\a1[2]_repN_4 ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "a1_reg[2]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT PLACEMENT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \a1_reg[2]_replica_5 
       (.C(clk),
        .CE(1'b1),
        .D(D[2]),
        .Q(\a1[2]_repN_5 ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "a1_reg[2]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \a1_reg[2]_replica_6 
       (.C(clk),
        .CE(1'b1),
        .D(D[2]),
        .Q(\a1[2]_repN_6 ),
        .R(1'b0));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE \a1_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(D[3]),
        .Q(a1[3]),
        .R(1'b0));
  (* ORIG_CELL_NAME = "a1_reg[3]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \a1_reg[3]_replica 
       (.C(clk),
        .CE(1'b1),
        .D(D[3]),
        .Q(\a1[3]_repN ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "a1_reg[3]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \a1_reg[3]_replica_1 
       (.C(clk),
        .CE(1'b1),
        .D(D[3]),
        .Q(\a1[3]_repN_1 ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "a1_reg[3]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \a1_reg[3]_replica_2 
       (.C(clk),
        .CE(1'b1),
        .D(D[3]),
        .Q(\a1[3]_repN_2 ),
        .R(1'b0));
  FDRE \a1_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(D[4]),
        .Q(a1[4]),
        .R(1'b0));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE \a1_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(D[5]),
        .Q(a1[5]),
        .R(1'b0));
  (* ORIG_CELL_NAME = "a1_reg[5]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \a1_reg[5]_replica 
       (.C(clk),
        .CE(1'b1),
        .D(D[5]),
        .Q(\a1[5]_repN ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "a1_reg[5]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \a1_reg[5]_replica_1 
       (.C(clk),
        .CE(1'b1),
        .D(D[5]),
        .Q(\a1[5]_repN_1 ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "a1_reg[5]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \a1_reg[5]_replica_2 
       (.C(clk),
        .CE(1'b1),
        .D(D[5]),
        .Q(\a1[5]_repN_2 ),
        .R(1'b0));
  FDRE \a1_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(D[6]),
        .Q(a1[6]),
        .R(1'b0));
  FDRE \a1_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(D[7]),
        .Q(a1[7]),
        .R(1'b0));
  FDRE \a1_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(D[8]),
        .Q(a1[8]),
        .R(1'b0));
  FDRE \a1_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(D[9]),
        .Q(a1[9]),
        .R(1'b0));
  FDRE \a2_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(a1[0]),
        .Q(a2[0]),
        .R(1'b0));
  FDRE \a2_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(a1[10]),
        .Q(a2[10]),
        .R(1'b0));
  FDRE \a2_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(a1[11]),
        .Q(a2[11]),
        .R(1'b0));
  FDRE \a2_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(a1[12]),
        .Q(a2[12]),
        .R(1'b0));
  FDRE \a2_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(a1[13]),
        .Q(a2[13]),
        .R(1'b0));
  FDRE \a2_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(a1[14]),
        .Q(a2[14]),
        .R(1'b0));
  FDRE \a2_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(a1[15]),
        .Q(a2[15]),
        .R(1'b0));
  FDRE \a2_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(a1[16]),
        .Q(a2[16]),
        .R(1'b0));
  FDRE \a2_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(a1[17]),
        .Q(a2[17]),
        .R(1'b0));
  FDRE \a2_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(a1[18]),
        .Q(a2[18]),
        .R(1'b0));
  FDRE \a2_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(a1[19]),
        .Q(a2[19]),
        .R(1'b0));
  FDRE \a2_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(a1[1]),
        .Q(a2[1]),
        .R(1'b0));
  FDRE \a2_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(a1[20]),
        .Q(a2[20]),
        .R(1'b0));
  FDRE \a2_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(a1[21]),
        .Q(a2[21]),
        .R(1'b0));
  FDRE \a2_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(a1[22]),
        .Q(a2[22]),
        .R(1'b0));
  FDRE \a2_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(a1[23]),
        .Q(a2[23]),
        .R(1'b0));
  FDRE \a2_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(a1[2]),
        .Q(a2[2]),
        .R(1'b0));
  FDRE \a2_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(a1[3]),
        .Q(a2[3]),
        .R(1'b0));
  FDRE \a2_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(a1[4]),
        .Q(a2[4]),
        .R(1'b0));
  FDRE \a2_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(a1[5]),
        .Q(a2[5]),
        .R(1'b0));
  FDRE \a2_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(a1[6]),
        .Q(a2[6]),
        .R(1'b0));
  FDRE \a2_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(a1[7]),
        .Q(a2[7]),
        .R(1'b0));
  FDRE \a2_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(a1[8]),
        .Q(a2[8]),
        .R(1'b0));
  FDRE \a2_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(a1[9]),
        .Q(a2[9]),
        .R(1'b0));
  FDRE \b1_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[0]),
        .Q(b1[0]),
        .R(1'b0));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE \b1_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[10]),
        .Q(b1[10]),
        .R(1'b0));
  (* ORIG_CELL_NAME = "b1_reg[10]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \b1_reg[10]_replica 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[10]),
        .Q(\b1[10]_repN ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "b1_reg[10]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \b1_reg[10]_replica_1 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[10]),
        .Q(\b1[10]_repN_1 ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "b1_reg[10]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \b1_reg[10]_replica_2 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[10]),
        .Q(\b1[10]_repN_2 ),
        .R(1'b0));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE \b1_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[11]),
        .Q(b1[11]),
        .R(1'b0));
  (* ORIG_CELL_NAME = "b1_reg[11]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \b1_reg[11]_replica 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[11]),
        .Q(\b1[11]_repN ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "b1_reg[11]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \b1_reg[11]_replica_1 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[11]),
        .Q(\b1[11]_repN_1 ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "b1_reg[11]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \b1_reg[11]_replica_2 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[11]),
        .Q(\b1[11]_repN_2 ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "b1_reg[11]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \b1_reg[11]_replica_3 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[11]),
        .Q(\b1[11]_repN_3 ),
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
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT PLACEMENT_OPT" *) 
  FDRE \b1_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[1]),
        .Q(b1[1]),
        .R(1'b0));
  (* ORIG_CELL_NAME = "b1_reg[1]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \b1_reg[1]_replica 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[1]),
        .Q(\b1[1]_repN ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "b1_reg[1]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \b1_reg[1]_replica_1 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[1]),
        .Q(\b1[1]_repN_1 ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "b1_reg[1]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \b1_reg[1]_replica_2 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[1]),
        .Q(\b1[1]_repN_2 ),
        .R(1'b0));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE \b1_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[2]),
        .Q(b1[2]),
        .R(1'b0));
  (* ORIG_CELL_NAME = "b1_reg[2]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \b1_reg[2]_replica 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[2]),
        .Q(\b1[2]_repN ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "b1_reg[2]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \b1_reg[2]_replica_1 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[2]),
        .Q(\b1[2]_repN_1 ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "b1_reg[2]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \b1_reg[2]_replica_2 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[2]),
        .Q(\b1[2]_repN_2 ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "b1_reg[2]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \b1_reg[2]_replica_3 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[2]),
        .Q(\b1[2]_repN_3 ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "b1_reg[2]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \b1_reg[2]_replica_4 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[2]),
        .Q(\b1[2]_repN_4 ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "b1_reg[2]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \b1_reg[2]_replica_5 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[2]),
        .Q(\b1[2]_repN_5 ),
        .R(1'b0));
  FDRE \b1_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[3]),
        .Q(b1[3]),
        .R(1'b0));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE \b1_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[4]),
        .Q(b1[4]),
        .R(1'b0));
  (* ORIG_CELL_NAME = "b1_reg[4]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \b1_reg[4]_replica 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[4]),
        .Q(\b1[4]_repN ),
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
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE \b1_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[8]),
        .Q(b1[8]),
        .R(1'b0));
  (* ORIG_CELL_NAME = "b1_reg[8]" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \b1_reg[8]_replica 
       (.C(clk),
        .CE(1'b1),
        .D(mul_b[8]),
        .Q(\b1[8]_repN ),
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
  FDRE \c2_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(b1[0]),
        .Q(c2[0]),
        .R(1'b0));
  FDRE \c2_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(b1[10]),
        .Q(c2[10]),
        .R(1'b0));
  FDRE \c2_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(b1[11]),
        .Q(c2[11]),
        .R(1'b0));
  FDRE \c2_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(b1[12]),
        .Q(c2[12]),
        .R(1'b0));
  FDRE \c2_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(b1[13]),
        .Q(c2[13]),
        .R(1'b0));
  FDRE \c2_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(b1[14]),
        .Q(c2[14]),
        .R(1'b0));
  FDRE \c2_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(b1[15]),
        .Q(c2[15]),
        .R(1'b0));
  FDRE \c2_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(b1[16]),
        .Q(c2[16]),
        .R(1'b0));
  FDRE \c2_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(c1[17]),
        .Q(c2[17]),
        .R(1'b0));
  FDRE \c2_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(c1[18]),
        .Q(c2[18]),
        .R(1'b0));
  FDRE \c2_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(c1[19]),
        .Q(c2[19]),
        .R(1'b0));
  FDRE \c2_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(b1[1]),
        .Q(c2[1]),
        .R(1'b0));
  FDRE \c2_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(c1[20]),
        .Q(c2[20]),
        .R(1'b0));
  FDRE \c2_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(c1[21]),
        .Q(c2[21]),
        .R(1'b0));
  FDRE \c2_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(c1[22]),
        .Q(c2[22]),
        .R(1'b0));
  FDRE \c2_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(c1[23]),
        .Q(c2[23]),
        .R(1'b0));
  FDRE \c2_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .D(c1[24]),
        .Q(c2[24]),
        .R(1'b0));
  FDRE \c2_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(b1[2]),
        .Q(c2[2]),
        .R(1'b0));
  FDRE \c2_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .D(c1[31]),
        .Q(c2[31]),
        .R(1'b0));
  FDRE \c2_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(b1[3]),
        .Q(c2[3]),
        .R(1'b0));
  FDRE \c2_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(b1[4]),
        .Q(c2[4]),
        .R(1'b0));
  FDRE \c2_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(b1[5]),
        .Q(c2[5]),
        .R(1'b0));
  FDRE \c2_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(b1[6]),
        .Q(c2[6]),
        .R(1'b0));
  FDRE \c2_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(b1[7]),
        .Q(c2[7]),
        .R(1'b0));
  FDRE \c2_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(b1[8]),
        .Q(c2[8]),
        .R(1'b0));
  FDRE \c2_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(b1[9]),
        .Q(c2[9]),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h7887)) 
    \m_hi[11]_i_10 
       (.I0(c2[24]),
        .I1(a2[3]),
        .I2(\m_hi_reg[15]_i_22_n_5 ),
        .I3(\m_hi_reg[15]_i_23_n_5 ),
        .O(\m_hi[11]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'hE888)) 
    \m_hi[11]_i_11 
       (.I0(\m_hi_reg[15]_i_22_n_6 ),
        .I1(\m_hi_reg[15]_i_23_n_6 ),
        .I2(c2[24]),
        .I3(a2[2]),
        .O(\m_hi[11]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'h7887)) 
    \m_hi[11]_i_12 
       (.I0(c2[24]),
        .I1(a2[2]),
        .I2(\m_hi_reg[15]_i_22_n_6 ),
        .I3(\m_hi_reg[15]_i_23_n_6 ),
        .O(\m_hi[11]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'hE888)) 
    \m_hi[11]_i_13 
       (.I0(\m_hi_reg[15]_i_22_n_7 ),
        .I1(\m_hi_reg[15]_i_23_n_7 ),
        .I2(c2[24]),
        .I3(a2[1]),
        .O(\m_hi[11]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'h7887)) 
    \m_hi[11]_i_14 
       (.I0(c2[24]),
        .I1(a2[1]),
        .I2(\m_hi_reg[15]_i_22_n_7 ),
        .I3(\m_hi_reg[15]_i_23_n_7 ),
        .O(\m_hi[11]_i_14_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[11]_i_16 
       (.I0(a2[4]),
        .I1(c2[23]),
        .O(\m_hi[11]_i_16_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[11]_i_17 
       (.I0(a2[3]),
        .I1(c2[23]),
        .O(\m_hi[11]_i_17_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \m_hi[11]_i_18 
       (.I0(\m_hi_reg[7]_i_4_n_5 ),
        .I1(\m_hi_reg[11]_i_15_n_5 ),
        .I2(c2[23]),
        .I3(a2[1]),
        .O(\m_hi[11]_i_18_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[11]_i_19 
       (.I0(a2[2]),
        .I1(c2[23]),
        .O(\m_hi[11]_i_19_n_0 ));
  LUT4 #(
    .INIT(16'h8F08)) 
    \m_hi[11]_i_2 
       (.I0(c2[23]),
        .I1(a2[4]),
        .I2(\m_hi[11]_i_10_n_0 ),
        .I3(\m_hi[11]_i_11_n_0 ),
        .O(\m_hi[11]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[11]_i_20 
       (.I0(a2[0]),
        .I1(c2[24]),
        .O(\m_hi[11]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[11]_i_21 
       (.I0(c2[22]),
        .I1(a2[1]),
        .I2(c2[21]),
        .I3(a2[2]),
        .I4(c2[20]),
        .I5(a2[3]),
        .O(\m_hi[11]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \m_hi[11]_i_22 
       (.I0(c2[21]),
        .I1(a2[2]),
        .I2(c2[22]),
        .I3(a2[1]),
        .I4(a2[3]),
        .I5(c2[20]),
        .O(\m_hi[11]_i_22_n_0 ));
  LUT4 #(
    .INIT(16'h7888)) 
    \m_hi[11]_i_23 
       (.I0(c2[21]),
        .I1(a2[1]),
        .I2(c2[22]),
        .I3(a2[0]),
        .O(\m_hi[11]_i_23_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \m_hi[11]_i_24 
       (.I0(c2[20]),
        .I1(a2[1]),
        .O(\m_hi[11]_i_24_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[11]_i_25 
       (.I0(\m_hi[11]_i_21_n_0 ),
        .I1(c2[21]),
        .I2(a2[3]),
        .I3(\m_hi[11]_i_29_n_0 ),
        .I4(a2[4]),
        .I5(c2[20]),
        .O(\m_hi[11]_i_25_n_0 ));
  LUT6 #(
    .INIT(64'h99C369C399339933)) 
    \m_hi[11]_i_26 
       (.I0(a2[2]),
        .I1(\m_hi[11]_i_30_n_0 ),
        .I2(a2[1]),
        .I3(c2[21]),
        .I4(a2[0]),
        .I5(c2[22]),
        .O(\m_hi[11]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \m_hi[11]_i_27 
       (.I0(a2[0]),
        .I1(c2[22]),
        .I2(a2[1]),
        .I3(c2[21]),
        .I4(c2[20]),
        .I5(a2[2]),
        .O(\m_hi[11]_i_27_n_0 ));
  LUT4 #(
    .INIT(16'h7888)) 
    \m_hi[11]_i_28 
       (.I0(c2[20]),
        .I1(a2[1]),
        .I2(c2[21]),
        .I3(a2[0]),
        .O(\m_hi[11]_i_28_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[11]_i_29 
       (.I0(a2[2]),
        .I1(c2[22]),
        .O(\m_hi[11]_i_29_n_0 ));
  LUT4 #(
    .INIT(16'h8F08)) 
    \m_hi[11]_i_3 
       (.I0(c2[23]),
        .I1(a2[3]),
        .I2(\m_hi[11]_i_12_n_0 ),
        .I3(\m_hi[11]_i_13_n_0 ),
        .O(\m_hi[11]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[11]_i_30 
       (.I0(a2[3]),
        .I1(c2[20]),
        .O(\m_hi[11]_i_30_n_0 ));
  LUT6 #(
    .INIT(64'h8A08080808080808)) 
    \m_hi[11]_i_4 
       (.I0(c2[23]),
        .I1(a2[2]),
        .I2(\m_hi[11]_i_14_n_0 ),
        .I3(a2[1]),
        .I4(\m_hi_reg[11]_i_15_n_5 ),
        .I5(\m_hi_reg[7]_i_4_n_5 ),
        .O(\m_hi[11]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h5995959595959595)) 
    \m_hi[11]_i_5 
       (.I0(\m_hi[11]_i_14_n_0 ),
        .I1(c2[23]),
        .I2(a2[2]),
        .I3(\m_hi_reg[7]_i_4_n_5 ),
        .I4(\m_hi_reg[11]_i_15_n_5 ),
        .I5(a2[1]),
        .O(\m_hi[11]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hD42B2BD42BD4D42B)) 
    \m_hi[11]_i_6 
       (.I0(\m_hi[11]_i_11_n_0 ),
        .I1(\m_hi[11]_i_10_n_0 ),
        .I2(\m_hi[11]_i_16_n_0 ),
        .I3(\m_hi[15]_i_16_n_0 ),
        .I4(\m_hi[15]_i_21_n_0 ),
        .I5(\m_hi[15]_i_17_n_0 ),
        .O(\m_hi[11]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hD42B2BD42BD4D42B)) 
    \m_hi[11]_i_7 
       (.I0(\m_hi[11]_i_13_n_0 ),
        .I1(\m_hi[11]_i_12_n_0 ),
        .I2(\m_hi[11]_i_17_n_0 ),
        .I3(\m_hi[11]_i_10_n_0 ),
        .I4(\m_hi[11]_i_16_n_0 ),
        .I5(\m_hi[11]_i_11_n_0 ),
        .O(\m_hi[11]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hD42B2BD42BD4D42B)) 
    \m_hi[11]_i_8 
       (.I0(\m_hi[11]_i_18_n_0 ),
        .I1(\m_hi[11]_i_14_n_0 ),
        .I2(\m_hi[11]_i_19_n_0 ),
        .I3(\m_hi[11]_i_12_n_0 ),
        .I4(\m_hi[11]_i_17_n_0 ),
        .I5(\m_hi[11]_i_13_n_0 ),
        .O(\m_hi[11]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h6969966996699696)) 
    \m_hi[11]_i_9 
       (.I0(\m_hi[11]_i_14_n_0 ),
        .I1(\m_hi[11]_i_19_n_0 ),
        .I2(\m_hi[11]_i_18_n_0 ),
        .I3(\m_hi[11]_i_20_n_0 ),
        .I4(\m_hi_reg[7]_i_4_n_4 ),
        .I5(\m_hi_reg[11]_i_15_n_4 ),
        .O(\m_hi[11]_i_9_n_0 ));
  LUT4 #(
    .INIT(16'h7887)) 
    \m_hi[15]_i_10 
       (.I0(c2[24]),
        .I1(a2[7]),
        .I2(\m_hi_reg[19]_i_22_n_5 ),
        .I3(\m_hi_reg[19]_i_23_n_5 ),
        .O(\m_hi[15]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'hE888)) 
    \m_hi[15]_i_11 
       (.I0(\m_hi_reg[19]_i_22_n_6 ),
        .I1(\m_hi_reg[19]_i_23_n_6 ),
        .I2(c2[24]),
        .I3(a2[6]),
        .O(\m_hi[15]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'h7887)) 
    \m_hi[15]_i_12 
       (.I0(c2[24]),
        .I1(a2[6]),
        .I2(\m_hi_reg[19]_i_22_n_6 ),
        .I3(\m_hi_reg[19]_i_23_n_6 ),
        .O(\m_hi[15]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'hE888)) 
    \m_hi[15]_i_13 
       (.I0(\m_hi_reg[19]_i_22_n_7 ),
        .I1(\m_hi_reg[19]_i_23_n_7 ),
        .I2(c2[24]),
        .I3(a2[5]),
        .O(\m_hi[15]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'h7887)) 
    \m_hi[15]_i_14 
       (.I0(c2[24]),
        .I1(a2[5]),
        .I2(\m_hi_reg[19]_i_22_n_7 ),
        .I3(\m_hi_reg[19]_i_23_n_7 ),
        .O(\m_hi[15]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'hE888)) 
    \m_hi[15]_i_15 
       (.I0(\m_hi_reg[15]_i_22_n_4 ),
        .I1(\m_hi_reg[15]_i_23_n_4 ),
        .I2(c2[24]),
        .I3(a2[4]),
        .O(\m_hi[15]_i_15_n_0 ));
  LUT4 #(
    .INIT(16'h7887)) 
    \m_hi[15]_i_16 
       (.I0(c2[24]),
        .I1(a2[4]),
        .I2(\m_hi_reg[15]_i_22_n_4 ),
        .I3(\m_hi_reg[15]_i_23_n_4 ),
        .O(\m_hi[15]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'hE888)) 
    \m_hi[15]_i_17 
       (.I0(\m_hi_reg[15]_i_22_n_5 ),
        .I1(\m_hi_reg[15]_i_23_n_5 ),
        .I2(c2[24]),
        .I3(a2[3]),
        .O(\m_hi[15]_i_17_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[15]_i_18 
       (.I0(a2[8]),
        .I1(c2[23]),
        .O(\m_hi[15]_i_18_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[15]_i_19 
       (.I0(a2[7]),
        .I1(c2[23]),
        .O(\m_hi[15]_i_19_n_0 ));
  LUT4 #(
    .INIT(16'h8F08)) 
    \m_hi[15]_i_2 
       (.I0(c2[23]),
        .I1(a2[8]),
        .I2(\m_hi[15]_i_10_n_0 ),
        .I3(\m_hi[15]_i_11_n_0 ),
        .O(\m_hi[15]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[15]_i_20 
       (.I0(a2[6]),
        .I1(c2[23]),
        .O(\m_hi[15]_i_20_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[15]_i_21 
       (.I0(a2[5]),
        .I1(c2[23]),
        .O(\m_hi[15]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[15]_i_24 
       (.I0(c2[22]),
        .I1(a2[5]),
        .I2(c2[21]),
        .I3(a2[6]),
        .I4(c2[20]),
        .I5(a2[7]),
        .O(\m_hi[15]_i_24_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[15]_i_25 
       (.I0(c2[22]),
        .I1(a2[4]),
        .I2(c2[21]),
        .I3(a2[5]),
        .I4(c2[20]),
        .I5(a2[6]),
        .O(\m_hi[15]_i_25_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[15]_i_26 
       (.I0(c2[22]),
        .I1(a2[3]),
        .I2(c2[21]),
        .I3(a2[4]),
        .I4(c2[20]),
        .I5(a2[5]),
        .O(\m_hi[15]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[15]_i_27 
       (.I0(c2[22]),
        .I1(a2[2]),
        .I2(c2[21]),
        .I3(a2[3]),
        .I4(c2[20]),
        .I5(a2[4]),
        .O(\m_hi[15]_i_27_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[15]_i_28 
       (.I0(\m_hi[15]_i_24_n_0 ),
        .I1(c2[21]),
        .I2(a2[7]),
        .I3(\m_hi[15]_i_40_n_0 ),
        .I4(a2[8]),
        .I5(c2[20]),
        .O(\m_hi[15]_i_28_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[15]_i_29 
       (.I0(\m_hi[15]_i_25_n_0 ),
        .I1(c2[21]),
        .I2(a2[6]),
        .I3(\m_hi[15]_i_41_n_0 ),
        .I4(a2[7]),
        .I5(c2[20]),
        .O(\m_hi[15]_i_29_n_0 ));
  LUT4 #(
    .INIT(16'h8F08)) 
    \m_hi[15]_i_3 
       (.I0(c2[23]),
        .I1(a2[7]),
        .I2(\m_hi[15]_i_12_n_0 ),
        .I3(\m_hi[15]_i_13_n_0 ),
        .O(\m_hi[15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[15]_i_30 
       (.I0(\m_hi[15]_i_26_n_0 ),
        .I1(c2[21]),
        .I2(a2[5]),
        .I3(\m_hi[15]_i_42_n_0 ),
        .I4(a2[6]),
        .I5(c2[20]),
        .O(\m_hi[15]_i_30_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[15]_i_31 
       (.I0(\m_hi[15]_i_27_n_0 ),
        .I1(c2[21]),
        .I2(a2[4]),
        .I3(\m_hi[15]_i_43_n_0 ),
        .I4(a2[5]),
        .I5(c2[20]),
        .O(\m_hi[15]_i_31_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[15]_i_32 
       (.I0(c2[19]),
        .I1(a2[8]),
        .I2(c2[18]),
        .I3(a2[9]),
        .I4(c2[17]),
        .I5(a2[10]),
        .O(\m_hi[15]_i_32_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[15]_i_33 
       (.I0(c2[19]),
        .I1(a2[7]),
        .I2(c2[18]),
        .I3(a2[8]),
        .I4(c2[17]),
        .I5(a2[9]),
        .O(\m_hi[15]_i_33_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[15]_i_34 
       (.I0(c2[19]),
        .I1(a2[6]),
        .I2(c2[18]),
        .I3(a2[7]),
        .I4(c2[17]),
        .I5(a2[8]),
        .O(\m_hi[15]_i_34_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[15]_i_35 
       (.I0(c2[19]),
        .I1(a2[5]),
        .I2(c2[18]),
        .I3(a2[6]),
        .I4(c2[17]),
        .I5(a2[7]),
        .O(\m_hi[15]_i_35_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[15]_i_36 
       (.I0(\m_hi[15]_i_32_n_0 ),
        .I1(c2[18]),
        .I2(a2[10]),
        .I3(\m_hi[15]_i_44_n_0 ),
        .I4(a2[11]),
        .I5(c2[17]),
        .O(\m_hi[15]_i_36_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[15]_i_37 
       (.I0(\m_hi[15]_i_33_n_0 ),
        .I1(c2[18]),
        .I2(a2[9]),
        .I3(\m_hi[15]_i_45_n_0 ),
        .I4(a2[10]),
        .I5(c2[17]),
        .O(\m_hi[15]_i_37_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[15]_i_38 
       (.I0(\m_hi[15]_i_34_n_0 ),
        .I1(c2[18]),
        .I2(a2[8]),
        .I3(\m_hi[15]_i_46_n_0 ),
        .I4(a2[9]),
        .I5(c2[17]),
        .O(\m_hi[15]_i_38_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[15]_i_39 
       (.I0(\m_hi[15]_i_35_n_0 ),
        .I1(c2[18]),
        .I2(a2[7]),
        .I3(\m_hi[15]_i_47_n_0 ),
        .I4(a2[8]),
        .I5(c2[17]),
        .O(\m_hi[15]_i_39_n_0 ));
  LUT4 #(
    .INIT(16'h8F08)) 
    \m_hi[15]_i_4 
       (.I0(c2[23]),
        .I1(a2[6]),
        .I2(\m_hi[15]_i_14_n_0 ),
        .I3(\m_hi[15]_i_15_n_0 ),
        .O(\m_hi[15]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[15]_i_40 
       (.I0(a2[6]),
        .I1(c2[22]),
        .O(\m_hi[15]_i_40_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[15]_i_41 
       (.I0(a2[5]),
        .I1(c2[22]),
        .O(\m_hi[15]_i_41_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[15]_i_42 
       (.I0(a2[4]),
        .I1(c2[22]),
        .O(\m_hi[15]_i_42_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[15]_i_43 
       (.I0(a2[3]),
        .I1(c2[22]),
        .O(\m_hi[15]_i_43_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[15]_i_44 
       (.I0(a2[9]),
        .I1(c2[19]),
        .O(\m_hi[15]_i_44_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[15]_i_45 
       (.I0(a2[8]),
        .I1(c2[19]),
        .O(\m_hi[15]_i_45_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[15]_i_46 
       (.I0(a2[7]),
        .I1(c2[19]),
        .O(\m_hi[15]_i_46_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[15]_i_47 
       (.I0(a2[6]),
        .I1(c2[19]),
        .O(\m_hi[15]_i_47_n_0 ));
  LUT4 #(
    .INIT(16'h8F08)) 
    \m_hi[15]_i_5 
       (.I0(c2[23]),
        .I1(a2[5]),
        .I2(\m_hi[15]_i_16_n_0 ),
        .I3(\m_hi[15]_i_17_n_0 ),
        .O(\m_hi[15]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hD42B2BD42BD4D42B)) 
    \m_hi[15]_i_6 
       (.I0(\m_hi[15]_i_11_n_0 ),
        .I1(\m_hi[15]_i_10_n_0 ),
        .I2(\m_hi[15]_i_18_n_0 ),
        .I3(\m_hi[19]_i_16_n_0 ),
        .I4(\m_hi[19]_i_21_n_0 ),
        .I5(\m_hi[19]_i_17_n_0 ),
        .O(\m_hi[15]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hD42B2BD42BD4D42B)) 
    \m_hi[15]_i_7 
       (.I0(\m_hi[15]_i_13_n_0 ),
        .I1(\m_hi[15]_i_12_n_0 ),
        .I2(\m_hi[15]_i_19_n_0 ),
        .I3(\m_hi[15]_i_10_n_0 ),
        .I4(\m_hi[15]_i_18_n_0 ),
        .I5(\m_hi[15]_i_11_n_0 ),
        .O(\m_hi[15]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hD42B2BD42BD4D42B)) 
    \m_hi[15]_i_8 
       (.I0(\m_hi[15]_i_15_n_0 ),
        .I1(\m_hi[15]_i_14_n_0 ),
        .I2(\m_hi[15]_i_20_n_0 ),
        .I3(\m_hi[15]_i_12_n_0 ),
        .I4(\m_hi[15]_i_19_n_0 ),
        .I5(\m_hi[15]_i_13_n_0 ),
        .O(\m_hi[15]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hD42B2BD42BD4D42B)) 
    \m_hi[15]_i_9 
       (.I0(\m_hi[15]_i_17_n_0 ),
        .I1(\m_hi[15]_i_16_n_0 ),
        .I2(\m_hi[15]_i_21_n_0 ),
        .I3(\m_hi[15]_i_14_n_0 ),
        .I4(\m_hi[15]_i_20_n_0 ),
        .I5(\m_hi[15]_i_15_n_0 ),
        .O(\m_hi[15]_i_9_n_0 ));
  LUT4 #(
    .INIT(16'h7887)) 
    \m_hi[19]_i_10 
       (.I0(c2[24]),
        .I1(a2[11]),
        .I2(\m_hi_reg[23]_i_22_n_5 ),
        .I3(\m_hi_reg[23]_i_23_n_5 ),
        .O(\m_hi[19]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'hE888)) 
    \m_hi[19]_i_11 
       (.I0(\m_hi_reg[23]_i_22_n_6 ),
        .I1(\m_hi_reg[23]_i_23_n_6 ),
        .I2(c2[24]),
        .I3(a2[10]),
        .O(\m_hi[19]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'h7887)) 
    \m_hi[19]_i_12 
       (.I0(c2[24]),
        .I1(a2[10]),
        .I2(\m_hi_reg[23]_i_22_n_6 ),
        .I3(\m_hi_reg[23]_i_23_n_6 ),
        .O(\m_hi[19]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'hE888)) 
    \m_hi[19]_i_13 
       (.I0(\m_hi_reg[23]_i_22_n_7 ),
        .I1(\m_hi_reg[23]_i_23_n_7 ),
        .I2(c2[24]),
        .I3(a2[9]),
        .O(\m_hi[19]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'h7887)) 
    \m_hi[19]_i_14 
       (.I0(c2[24]),
        .I1(a2[9]),
        .I2(\m_hi_reg[23]_i_22_n_7 ),
        .I3(\m_hi_reg[23]_i_23_n_7 ),
        .O(\m_hi[19]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'hE888)) 
    \m_hi[19]_i_15 
       (.I0(\m_hi_reg[19]_i_22_n_4 ),
        .I1(\m_hi_reg[19]_i_23_n_4 ),
        .I2(c2[24]),
        .I3(a2[8]),
        .O(\m_hi[19]_i_15_n_0 ));
  LUT4 #(
    .INIT(16'h7887)) 
    \m_hi[19]_i_16 
       (.I0(c2[24]),
        .I1(a2[8]),
        .I2(\m_hi_reg[19]_i_22_n_4 ),
        .I3(\m_hi_reg[19]_i_23_n_4 ),
        .O(\m_hi[19]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'hE888)) 
    \m_hi[19]_i_17 
       (.I0(\m_hi_reg[19]_i_22_n_5 ),
        .I1(\m_hi_reg[19]_i_23_n_5 ),
        .I2(c2[24]),
        .I3(a2[7]),
        .O(\m_hi[19]_i_17_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[19]_i_18 
       (.I0(a2[12]),
        .I1(c2[23]),
        .O(\m_hi[19]_i_18_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[19]_i_19 
       (.I0(a2[11]),
        .I1(c2[23]),
        .O(\m_hi[19]_i_19_n_0 ));
  LUT4 #(
    .INIT(16'h8F08)) 
    \m_hi[19]_i_2 
       (.I0(c2[23]),
        .I1(a2[12]),
        .I2(\m_hi[19]_i_10_n_0 ),
        .I3(\m_hi[19]_i_11_n_0 ),
        .O(\m_hi[19]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[19]_i_20 
       (.I0(a2[10]),
        .I1(c2[23]),
        .O(\m_hi[19]_i_20_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[19]_i_21 
       (.I0(a2[9]),
        .I1(c2[23]),
        .O(\m_hi[19]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[19]_i_24 
       (.I0(c2[22]),
        .I1(a2[9]),
        .I2(c2[21]),
        .I3(a2[10]),
        .I4(c2[20]),
        .I5(a2[11]),
        .O(\m_hi[19]_i_24_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[19]_i_25 
       (.I0(c2[22]),
        .I1(a2[8]),
        .I2(c2[21]),
        .I3(a2[9]),
        .I4(c2[20]),
        .I5(a2[10]),
        .O(\m_hi[19]_i_25_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[19]_i_26 
       (.I0(c2[22]),
        .I1(a2[7]),
        .I2(c2[21]),
        .I3(a2[8]),
        .I4(c2[20]),
        .I5(a2[9]),
        .O(\m_hi[19]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[19]_i_27 
       (.I0(c2[22]),
        .I1(a2[6]),
        .I2(c2[21]),
        .I3(a2[7]),
        .I4(c2[20]),
        .I5(a2[8]),
        .O(\m_hi[19]_i_27_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[19]_i_28 
       (.I0(\m_hi[19]_i_24_n_0 ),
        .I1(c2[21]),
        .I2(a2[11]),
        .I3(\m_hi[19]_i_40_n_0 ),
        .I4(a2[12]),
        .I5(c2[20]),
        .O(\m_hi[19]_i_28_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[19]_i_29 
       (.I0(\m_hi[19]_i_25_n_0 ),
        .I1(c2[21]),
        .I2(a2[10]),
        .I3(\m_hi[19]_i_41_n_0 ),
        .I4(a2[11]),
        .I5(c2[20]),
        .O(\m_hi[19]_i_29_n_0 ));
  LUT4 #(
    .INIT(16'h8F08)) 
    \m_hi[19]_i_3 
       (.I0(c2[23]),
        .I1(a2[11]),
        .I2(\m_hi[19]_i_12_n_0 ),
        .I3(\m_hi[19]_i_13_n_0 ),
        .O(\m_hi[19]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[19]_i_30 
       (.I0(\m_hi[19]_i_26_n_0 ),
        .I1(c2[21]),
        .I2(a2[9]),
        .I3(\m_hi[19]_i_42_n_0 ),
        .I4(a2[10]),
        .I5(c2[20]),
        .O(\m_hi[19]_i_30_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[19]_i_31 
       (.I0(\m_hi[19]_i_27_n_0 ),
        .I1(c2[21]),
        .I2(a2[8]),
        .I3(\m_hi[19]_i_43_n_0 ),
        .I4(a2[9]),
        .I5(c2[20]),
        .O(\m_hi[19]_i_31_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[19]_i_32 
       (.I0(c2[19]),
        .I1(a2[12]),
        .I2(c2[18]),
        .I3(a2[13]),
        .I4(c2[17]),
        .I5(a2[14]),
        .O(\m_hi[19]_i_32_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[19]_i_33 
       (.I0(c2[19]),
        .I1(a2[11]),
        .I2(c2[18]),
        .I3(a2[12]),
        .I4(c2[17]),
        .I5(a2[13]),
        .O(\m_hi[19]_i_33_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[19]_i_34 
       (.I0(c2[19]),
        .I1(a2[10]),
        .I2(c2[18]),
        .I3(a2[11]),
        .I4(c2[17]),
        .I5(a2[12]),
        .O(\m_hi[19]_i_34_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[19]_i_35 
       (.I0(c2[19]),
        .I1(a2[9]),
        .I2(c2[18]),
        .I3(a2[10]),
        .I4(c2[17]),
        .I5(a2[11]),
        .O(\m_hi[19]_i_35_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[19]_i_36 
       (.I0(\m_hi[19]_i_32_n_0 ),
        .I1(c2[18]),
        .I2(a2[14]),
        .I3(\m_hi[19]_i_44_n_0 ),
        .I4(a2[15]),
        .I5(c2[17]),
        .O(\m_hi[19]_i_36_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[19]_i_37 
       (.I0(\m_hi[19]_i_33_n_0 ),
        .I1(c2[18]),
        .I2(a2[13]),
        .I3(\m_hi[19]_i_45_n_0 ),
        .I4(a2[14]),
        .I5(c2[17]),
        .O(\m_hi[19]_i_37_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[19]_i_38 
       (.I0(\m_hi[19]_i_34_n_0 ),
        .I1(c2[18]),
        .I2(a2[12]),
        .I3(\m_hi[19]_i_46_n_0 ),
        .I4(a2[13]),
        .I5(c2[17]),
        .O(\m_hi[19]_i_38_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[19]_i_39 
       (.I0(\m_hi[19]_i_35_n_0 ),
        .I1(c2[18]),
        .I2(a2[11]),
        .I3(\m_hi[19]_i_47_n_0 ),
        .I4(a2[12]),
        .I5(c2[17]),
        .O(\m_hi[19]_i_39_n_0 ));
  LUT4 #(
    .INIT(16'h8F08)) 
    \m_hi[19]_i_4 
       (.I0(c2[23]),
        .I1(a2[10]),
        .I2(\m_hi[19]_i_14_n_0 ),
        .I3(\m_hi[19]_i_15_n_0 ),
        .O(\m_hi[19]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[19]_i_40 
       (.I0(a2[10]),
        .I1(c2[22]),
        .O(\m_hi[19]_i_40_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[19]_i_41 
       (.I0(a2[9]),
        .I1(c2[22]),
        .O(\m_hi[19]_i_41_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[19]_i_42 
       (.I0(a2[8]),
        .I1(c2[22]),
        .O(\m_hi[19]_i_42_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[19]_i_43 
       (.I0(a2[7]),
        .I1(c2[22]),
        .O(\m_hi[19]_i_43_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[19]_i_44 
       (.I0(a2[13]),
        .I1(c2[19]),
        .O(\m_hi[19]_i_44_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[19]_i_45 
       (.I0(a2[12]),
        .I1(c2[19]),
        .O(\m_hi[19]_i_45_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[19]_i_46 
       (.I0(a2[11]),
        .I1(c2[19]),
        .O(\m_hi[19]_i_46_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[19]_i_47 
       (.I0(a2[10]),
        .I1(c2[19]),
        .O(\m_hi[19]_i_47_n_0 ));
  LUT4 #(
    .INIT(16'h8F08)) 
    \m_hi[19]_i_5 
       (.I0(c2[23]),
        .I1(a2[9]),
        .I2(\m_hi[19]_i_16_n_0 ),
        .I3(\m_hi[19]_i_17_n_0 ),
        .O(\m_hi[19]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hD42B2BD42BD4D42B)) 
    \m_hi[19]_i_6 
       (.I0(\m_hi[19]_i_11_n_0 ),
        .I1(\m_hi[19]_i_10_n_0 ),
        .I2(\m_hi[19]_i_18_n_0 ),
        .I3(\m_hi[23]_i_16_n_0 ),
        .I4(\m_hi[23]_i_21_n_0 ),
        .I5(\m_hi[23]_i_17_n_0 ),
        .O(\m_hi[19]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hD42B2BD42BD4D42B)) 
    \m_hi[19]_i_7 
       (.I0(\m_hi[19]_i_13_n_0 ),
        .I1(\m_hi[19]_i_12_n_0 ),
        .I2(\m_hi[19]_i_19_n_0 ),
        .I3(\m_hi[19]_i_10_n_0 ),
        .I4(\m_hi[19]_i_18_n_0 ),
        .I5(\m_hi[19]_i_11_n_0 ),
        .O(\m_hi[19]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hD42B2BD42BD4D42B)) 
    \m_hi[19]_i_8 
       (.I0(\m_hi[19]_i_15_n_0 ),
        .I1(\m_hi[19]_i_14_n_0 ),
        .I2(\m_hi[19]_i_20_n_0 ),
        .I3(\m_hi[19]_i_12_n_0 ),
        .I4(\m_hi[19]_i_19_n_0 ),
        .I5(\m_hi[19]_i_13_n_0 ),
        .O(\m_hi[19]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hD42B2BD42BD4D42B)) 
    \m_hi[19]_i_9 
       (.I0(\m_hi[19]_i_17_n_0 ),
        .I1(\m_hi[19]_i_16_n_0 ),
        .I2(\m_hi[19]_i_21_n_0 ),
        .I3(\m_hi[19]_i_14_n_0 ),
        .I4(\m_hi[19]_i_20_n_0 ),
        .I5(\m_hi[19]_i_15_n_0 ),
        .O(\m_hi[19]_i_9_n_0 ));
  LUT4 #(
    .INIT(16'h7887)) 
    \m_hi[23]_i_10 
       (.I0(c2[24]),
        .I1(a2[15]),
        .I2(\m_hi_reg[27]_i_22_n_5 ),
        .I3(\m_hi_reg[27]_i_23_n_5 ),
        .O(\m_hi[23]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'hE888)) 
    \m_hi[23]_i_11 
       (.I0(\m_hi_reg[27]_i_22_n_6 ),
        .I1(\m_hi_reg[27]_i_23_n_6 ),
        .I2(c2[24]),
        .I3(a2[14]),
        .O(\m_hi[23]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'h7887)) 
    \m_hi[23]_i_12 
       (.I0(c2[24]),
        .I1(a2[14]),
        .I2(\m_hi_reg[27]_i_22_n_6 ),
        .I3(\m_hi_reg[27]_i_23_n_6 ),
        .O(\m_hi[23]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'hE888)) 
    \m_hi[23]_i_13 
       (.I0(\m_hi_reg[27]_i_22_n_7 ),
        .I1(\m_hi_reg[27]_i_23_n_7 ),
        .I2(c2[24]),
        .I3(a2[13]),
        .O(\m_hi[23]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'h7887)) 
    \m_hi[23]_i_14 
       (.I0(c2[24]),
        .I1(a2[13]),
        .I2(\m_hi_reg[27]_i_22_n_7 ),
        .I3(\m_hi_reg[27]_i_23_n_7 ),
        .O(\m_hi[23]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'hE888)) 
    \m_hi[23]_i_15 
       (.I0(\m_hi_reg[23]_i_22_n_4 ),
        .I1(\m_hi_reg[23]_i_23_n_4 ),
        .I2(c2[24]),
        .I3(a2[12]),
        .O(\m_hi[23]_i_15_n_0 ));
  LUT4 #(
    .INIT(16'h7887)) 
    \m_hi[23]_i_16 
       (.I0(c2[24]),
        .I1(a2[12]),
        .I2(\m_hi_reg[23]_i_22_n_4 ),
        .I3(\m_hi_reg[23]_i_23_n_4 ),
        .O(\m_hi[23]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'hE888)) 
    \m_hi[23]_i_17 
       (.I0(\m_hi_reg[23]_i_22_n_5 ),
        .I1(\m_hi_reg[23]_i_23_n_5 ),
        .I2(c2[24]),
        .I3(a2[11]),
        .O(\m_hi[23]_i_17_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[23]_i_18 
       (.I0(a2[16]),
        .I1(c2[23]),
        .O(\m_hi[23]_i_18_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[23]_i_19 
       (.I0(a2[15]),
        .I1(c2[23]),
        .O(\m_hi[23]_i_19_n_0 ));
  LUT4 #(
    .INIT(16'h8F08)) 
    \m_hi[23]_i_2 
       (.I0(c2[23]),
        .I1(a2[16]),
        .I2(\m_hi[23]_i_10_n_0 ),
        .I3(\m_hi[23]_i_11_n_0 ),
        .O(\m_hi[23]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[23]_i_20 
       (.I0(a2[14]),
        .I1(c2[23]),
        .O(\m_hi[23]_i_20_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[23]_i_21 
       (.I0(a2[13]),
        .I1(c2[23]),
        .O(\m_hi[23]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[23]_i_24 
       (.I0(c2[22]),
        .I1(a2[13]),
        .I2(c2[21]),
        .I3(a2[14]),
        .I4(c2[20]),
        .I5(a2[15]),
        .O(\m_hi[23]_i_24_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[23]_i_25 
       (.I0(c2[22]),
        .I1(a2[12]),
        .I2(c2[21]),
        .I3(a2[13]),
        .I4(c2[20]),
        .I5(a2[14]),
        .O(\m_hi[23]_i_25_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[23]_i_26 
       (.I0(c2[22]),
        .I1(a2[11]),
        .I2(c2[21]),
        .I3(a2[12]),
        .I4(c2[20]),
        .I5(a2[13]),
        .O(\m_hi[23]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[23]_i_27 
       (.I0(c2[22]),
        .I1(a2[10]),
        .I2(c2[21]),
        .I3(a2[11]),
        .I4(c2[20]),
        .I5(a2[12]),
        .O(\m_hi[23]_i_27_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[23]_i_28 
       (.I0(\m_hi[23]_i_24_n_0 ),
        .I1(c2[21]),
        .I2(a2[15]),
        .I3(\m_hi[23]_i_40_n_0 ),
        .I4(a2[16]),
        .I5(c2[20]),
        .O(\m_hi[23]_i_28_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[23]_i_29 
       (.I0(\m_hi[23]_i_25_n_0 ),
        .I1(c2[21]),
        .I2(a2[14]),
        .I3(\m_hi[23]_i_41_n_0 ),
        .I4(a2[15]),
        .I5(c2[20]),
        .O(\m_hi[23]_i_29_n_0 ));
  LUT4 #(
    .INIT(16'h8F08)) 
    \m_hi[23]_i_3 
       (.I0(c2[23]),
        .I1(a2[15]),
        .I2(\m_hi[23]_i_12_n_0 ),
        .I3(\m_hi[23]_i_13_n_0 ),
        .O(\m_hi[23]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[23]_i_30 
       (.I0(\m_hi[23]_i_26_n_0 ),
        .I1(c2[21]),
        .I2(a2[13]),
        .I3(\m_hi[23]_i_42_n_0 ),
        .I4(a2[14]),
        .I5(c2[20]),
        .O(\m_hi[23]_i_30_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[23]_i_31 
       (.I0(\m_hi[23]_i_27_n_0 ),
        .I1(c2[21]),
        .I2(a2[12]),
        .I3(\m_hi[23]_i_43_n_0 ),
        .I4(a2[13]),
        .I5(c2[20]),
        .O(\m_hi[23]_i_31_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[23]_i_32 
       (.I0(c2[19]),
        .I1(a2[16]),
        .I2(c2[18]),
        .I3(a2[17]),
        .I4(c2[17]),
        .I5(a2[18]),
        .O(\m_hi[23]_i_32_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[23]_i_33 
       (.I0(c2[19]),
        .I1(a2[15]),
        .I2(c2[18]),
        .I3(a2[16]),
        .I4(c2[17]),
        .I5(a2[17]),
        .O(\m_hi[23]_i_33_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[23]_i_34 
       (.I0(c2[19]),
        .I1(a2[14]),
        .I2(c2[18]),
        .I3(a2[15]),
        .I4(c2[17]),
        .I5(a2[16]),
        .O(\m_hi[23]_i_34_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[23]_i_35 
       (.I0(c2[19]),
        .I1(a2[13]),
        .I2(c2[18]),
        .I3(a2[14]),
        .I4(c2[17]),
        .I5(a2[15]),
        .O(\m_hi[23]_i_35_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[23]_i_36 
       (.I0(\m_hi[23]_i_32_n_0 ),
        .I1(c2[18]),
        .I2(a2[18]),
        .I3(\m_hi[23]_i_44_n_0 ),
        .I4(a2[19]),
        .I5(c2[17]),
        .O(\m_hi[23]_i_36_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[23]_i_37 
       (.I0(\m_hi[23]_i_33_n_0 ),
        .I1(c2[18]),
        .I2(a2[17]),
        .I3(\m_hi[23]_i_45_n_0 ),
        .I4(a2[18]),
        .I5(c2[17]),
        .O(\m_hi[23]_i_37_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[23]_i_38 
       (.I0(\m_hi[23]_i_34_n_0 ),
        .I1(c2[18]),
        .I2(a2[16]),
        .I3(\m_hi[23]_i_46_n_0 ),
        .I4(a2[17]),
        .I5(c2[17]),
        .O(\m_hi[23]_i_38_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[23]_i_39 
       (.I0(\m_hi[23]_i_35_n_0 ),
        .I1(c2[18]),
        .I2(a2[15]),
        .I3(\m_hi[23]_i_47_n_0 ),
        .I4(a2[16]),
        .I5(c2[17]),
        .O(\m_hi[23]_i_39_n_0 ));
  LUT4 #(
    .INIT(16'h8F08)) 
    \m_hi[23]_i_4 
       (.I0(c2[23]),
        .I1(a2[14]),
        .I2(\m_hi[23]_i_14_n_0 ),
        .I3(\m_hi[23]_i_15_n_0 ),
        .O(\m_hi[23]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[23]_i_40 
       (.I0(a2[14]),
        .I1(c2[22]),
        .O(\m_hi[23]_i_40_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[23]_i_41 
       (.I0(a2[13]),
        .I1(c2[22]),
        .O(\m_hi[23]_i_41_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[23]_i_42 
       (.I0(a2[12]),
        .I1(c2[22]),
        .O(\m_hi[23]_i_42_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[23]_i_43 
       (.I0(a2[11]),
        .I1(c2[22]),
        .O(\m_hi[23]_i_43_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[23]_i_44 
       (.I0(a2[17]),
        .I1(c2[19]),
        .O(\m_hi[23]_i_44_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[23]_i_45 
       (.I0(a2[16]),
        .I1(c2[19]),
        .O(\m_hi[23]_i_45_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[23]_i_46 
       (.I0(a2[15]),
        .I1(c2[19]),
        .O(\m_hi[23]_i_46_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[23]_i_47 
       (.I0(a2[14]),
        .I1(c2[19]),
        .O(\m_hi[23]_i_47_n_0 ));
  LUT4 #(
    .INIT(16'h8F08)) 
    \m_hi[23]_i_5 
       (.I0(c2[23]),
        .I1(a2[13]),
        .I2(\m_hi[23]_i_16_n_0 ),
        .I3(\m_hi[23]_i_17_n_0 ),
        .O(\m_hi[23]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hD42B2BD42BD4D42B)) 
    \m_hi[23]_i_6 
       (.I0(\m_hi[23]_i_11_n_0 ),
        .I1(\m_hi[23]_i_10_n_0 ),
        .I2(\m_hi[23]_i_18_n_0 ),
        .I3(\m_hi[27]_i_16_n_0 ),
        .I4(\m_hi[27]_i_21_n_0 ),
        .I5(\m_hi[27]_i_17_n_0 ),
        .O(\m_hi[23]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hD42B2BD42BD4D42B)) 
    \m_hi[23]_i_7 
       (.I0(\m_hi[23]_i_13_n_0 ),
        .I1(\m_hi[23]_i_12_n_0 ),
        .I2(\m_hi[23]_i_19_n_0 ),
        .I3(\m_hi[23]_i_10_n_0 ),
        .I4(\m_hi[23]_i_18_n_0 ),
        .I5(\m_hi[23]_i_11_n_0 ),
        .O(\m_hi[23]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hD42B2BD42BD4D42B)) 
    \m_hi[23]_i_8 
       (.I0(\m_hi[23]_i_15_n_0 ),
        .I1(\m_hi[23]_i_14_n_0 ),
        .I2(\m_hi[23]_i_20_n_0 ),
        .I3(\m_hi[23]_i_12_n_0 ),
        .I4(\m_hi[23]_i_19_n_0 ),
        .I5(\m_hi[23]_i_13_n_0 ),
        .O(\m_hi[23]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hD42B2BD42BD4D42B)) 
    \m_hi[23]_i_9 
       (.I0(\m_hi[23]_i_17_n_0 ),
        .I1(\m_hi[23]_i_16_n_0 ),
        .I2(\m_hi[23]_i_21_n_0 ),
        .I3(\m_hi[23]_i_14_n_0 ),
        .I4(\m_hi[23]_i_20_n_0 ),
        .I5(\m_hi[23]_i_15_n_0 ),
        .O(\m_hi[23]_i_9_n_0 ));
  LUT4 #(
    .INIT(16'h7887)) 
    \m_hi[27]_i_10 
       (.I0(c2[24]),
        .I1(a2[19]),
        .I2(\m_hi_reg[31]_i_24_n_5 ),
        .I3(\m_hi_reg[31]_i_25_n_5 ),
        .O(\m_hi[27]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'hE888)) 
    \m_hi[27]_i_11 
       (.I0(\m_hi_reg[31]_i_24_n_6 ),
        .I1(\m_hi_reg[31]_i_25_n_6 ),
        .I2(c2[24]),
        .I3(a2[18]),
        .O(\m_hi[27]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'h7887)) 
    \m_hi[27]_i_12 
       (.I0(c2[24]),
        .I1(a2[18]),
        .I2(\m_hi_reg[31]_i_24_n_6 ),
        .I3(\m_hi_reg[31]_i_25_n_6 ),
        .O(\m_hi[27]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'hE888)) 
    \m_hi[27]_i_13 
       (.I0(\m_hi_reg[31]_i_24_n_7 ),
        .I1(\m_hi_reg[31]_i_25_n_7 ),
        .I2(c2[24]),
        .I3(a2[17]),
        .O(\m_hi[27]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'h7887)) 
    \m_hi[27]_i_14 
       (.I0(c2[24]),
        .I1(a2[17]),
        .I2(\m_hi_reg[31]_i_24_n_7 ),
        .I3(\m_hi_reg[31]_i_25_n_7 ),
        .O(\m_hi[27]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'hE888)) 
    \m_hi[27]_i_15 
       (.I0(\m_hi_reg[27]_i_22_n_4 ),
        .I1(\m_hi_reg[27]_i_23_n_4 ),
        .I2(c2[24]),
        .I3(a2[16]),
        .O(\m_hi[27]_i_15_n_0 ));
  LUT4 #(
    .INIT(16'h7887)) 
    \m_hi[27]_i_16 
       (.I0(c2[24]),
        .I1(a2[16]),
        .I2(\m_hi_reg[27]_i_22_n_4 ),
        .I3(\m_hi_reg[27]_i_23_n_4 ),
        .O(\m_hi[27]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'hE888)) 
    \m_hi[27]_i_17 
       (.I0(\m_hi_reg[27]_i_22_n_5 ),
        .I1(\m_hi_reg[27]_i_23_n_5 ),
        .I2(c2[24]),
        .I3(a2[15]),
        .O(\m_hi[27]_i_17_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[27]_i_18 
       (.I0(a2[20]),
        .I1(c2[23]),
        .O(\m_hi[27]_i_18_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[27]_i_19 
       (.I0(a2[19]),
        .I1(c2[23]),
        .O(\m_hi[27]_i_19_n_0 ));
  LUT4 #(
    .INIT(16'h8F08)) 
    \m_hi[27]_i_2 
       (.I0(c2[23]),
        .I1(a2[20]),
        .I2(\m_hi[27]_i_10_n_0 ),
        .I3(\m_hi[27]_i_11_n_0 ),
        .O(\m_hi[27]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[27]_i_20 
       (.I0(a2[18]),
        .I1(c2[23]),
        .O(\m_hi[27]_i_20_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[27]_i_21 
       (.I0(a2[17]),
        .I1(c2[23]),
        .O(\m_hi[27]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[27]_i_24 
       (.I0(c2[22]),
        .I1(a2[17]),
        .I2(c2[21]),
        .I3(a2[18]),
        .I4(c2[20]),
        .I5(a2[19]),
        .O(\m_hi[27]_i_24_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[27]_i_25 
       (.I0(c2[22]),
        .I1(a2[16]),
        .I2(c2[21]),
        .I3(a2[17]),
        .I4(c2[20]),
        .I5(a2[18]),
        .O(\m_hi[27]_i_25_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[27]_i_26 
       (.I0(c2[22]),
        .I1(a2[15]),
        .I2(c2[21]),
        .I3(a2[16]),
        .I4(c2[20]),
        .I5(a2[17]),
        .O(\m_hi[27]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[27]_i_27 
       (.I0(c2[22]),
        .I1(a2[14]),
        .I2(c2[21]),
        .I3(a2[15]),
        .I4(c2[20]),
        .I5(a2[16]),
        .O(\m_hi[27]_i_27_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[27]_i_28 
       (.I0(\m_hi[27]_i_24_n_0 ),
        .I1(c2[21]),
        .I2(a2[19]),
        .I3(\m_hi[27]_i_40_n_0 ),
        .I4(a2[20]),
        .I5(c2[20]),
        .O(\m_hi[27]_i_28_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[27]_i_29 
       (.I0(\m_hi[27]_i_25_n_0 ),
        .I1(c2[21]),
        .I2(a2[18]),
        .I3(\m_hi[27]_i_41_n_0 ),
        .I4(a2[19]),
        .I5(c2[20]),
        .O(\m_hi[27]_i_29_n_0 ));
  LUT4 #(
    .INIT(16'h8F08)) 
    \m_hi[27]_i_3 
       (.I0(c2[23]),
        .I1(a2[19]),
        .I2(\m_hi[27]_i_12_n_0 ),
        .I3(\m_hi[27]_i_13_n_0 ),
        .O(\m_hi[27]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[27]_i_30 
       (.I0(\m_hi[27]_i_26_n_0 ),
        .I1(c2[21]),
        .I2(a2[17]),
        .I3(\m_hi[27]_i_42_n_0 ),
        .I4(a2[18]),
        .I5(c2[20]),
        .O(\m_hi[27]_i_30_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[27]_i_31 
       (.I0(\m_hi[27]_i_27_n_0 ),
        .I1(c2[21]),
        .I2(a2[16]),
        .I3(\m_hi[27]_i_43_n_0 ),
        .I4(a2[17]),
        .I5(c2[20]),
        .O(\m_hi[27]_i_31_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[27]_i_32 
       (.I0(c2[19]),
        .I1(a2[20]),
        .I2(c2[18]),
        .I3(a2[21]),
        .I4(c2[17]),
        .I5(a2[22]),
        .O(\m_hi[27]_i_32_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[27]_i_33 
       (.I0(c2[19]),
        .I1(a2[19]),
        .I2(c2[18]),
        .I3(a2[20]),
        .I4(c2[17]),
        .I5(a2[21]),
        .O(\m_hi[27]_i_33_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[27]_i_34 
       (.I0(c2[19]),
        .I1(a2[18]),
        .I2(c2[18]),
        .I3(a2[19]),
        .I4(c2[17]),
        .I5(a2[20]),
        .O(\m_hi[27]_i_34_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[27]_i_35 
       (.I0(c2[19]),
        .I1(a2[17]),
        .I2(c2[18]),
        .I3(a2[18]),
        .I4(c2[17]),
        .I5(a2[19]),
        .O(\m_hi[27]_i_35_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[27]_i_36 
       (.I0(\m_hi[27]_i_32_n_0 ),
        .I1(c2[18]),
        .I2(a2[22]),
        .I3(\m_hi[27]_i_44_n_0 ),
        .I4(a2[23]),
        .I5(c2[17]),
        .O(\m_hi[27]_i_36_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[27]_i_37 
       (.I0(\m_hi[27]_i_33_n_0 ),
        .I1(c2[18]),
        .I2(a2[21]),
        .I3(\m_hi[27]_i_45_n_0 ),
        .I4(a2[22]),
        .I5(c2[17]),
        .O(\m_hi[27]_i_37_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[27]_i_38 
       (.I0(\m_hi[27]_i_34_n_0 ),
        .I1(c2[18]),
        .I2(a2[20]),
        .I3(\m_hi[27]_i_46_n_0 ),
        .I4(a2[21]),
        .I5(c2[17]),
        .O(\m_hi[27]_i_38_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[27]_i_39 
       (.I0(\m_hi[27]_i_35_n_0 ),
        .I1(c2[18]),
        .I2(a2[19]),
        .I3(\m_hi[27]_i_47_n_0 ),
        .I4(a2[20]),
        .I5(c2[17]),
        .O(\m_hi[27]_i_39_n_0 ));
  LUT4 #(
    .INIT(16'h8F08)) 
    \m_hi[27]_i_4 
       (.I0(c2[23]),
        .I1(a2[18]),
        .I2(\m_hi[27]_i_14_n_0 ),
        .I3(\m_hi[27]_i_15_n_0 ),
        .O(\m_hi[27]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[27]_i_40 
       (.I0(a2[18]),
        .I1(c2[22]),
        .O(\m_hi[27]_i_40_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[27]_i_41 
       (.I0(a2[17]),
        .I1(c2[22]),
        .O(\m_hi[27]_i_41_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[27]_i_42 
       (.I0(a2[16]),
        .I1(c2[22]),
        .O(\m_hi[27]_i_42_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[27]_i_43 
       (.I0(a2[15]),
        .I1(c2[22]),
        .O(\m_hi[27]_i_43_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[27]_i_44 
       (.I0(a2[21]),
        .I1(c2[19]),
        .O(\m_hi[27]_i_44_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[27]_i_45 
       (.I0(a2[20]),
        .I1(c2[19]),
        .O(\m_hi[27]_i_45_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[27]_i_46 
       (.I0(a2[19]),
        .I1(c2[19]),
        .O(\m_hi[27]_i_46_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[27]_i_47 
       (.I0(a2[18]),
        .I1(c2[19]),
        .O(\m_hi[27]_i_47_n_0 ));
  LUT4 #(
    .INIT(16'h8F08)) 
    \m_hi[27]_i_5 
       (.I0(c2[23]),
        .I1(a2[17]),
        .I2(\m_hi[27]_i_16_n_0 ),
        .I3(\m_hi[27]_i_17_n_0 ),
        .O(\m_hi[27]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hD42B2BD42BD4D42B)) 
    \m_hi[27]_i_6 
       (.I0(\m_hi[27]_i_11_n_0 ),
        .I1(\m_hi[27]_i_10_n_0 ),
        .I2(\m_hi[27]_i_18_n_0 ),
        .I3(\m_hi[31]_i_13_n_0 ),
        .I4(\m_hi[31]_i_23_n_0 ),
        .I5(\m_hi[31]_i_14_n_0 ),
        .O(\m_hi[27]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hD42B2BD42BD4D42B)) 
    \m_hi[27]_i_7 
       (.I0(\m_hi[27]_i_13_n_0 ),
        .I1(\m_hi[27]_i_12_n_0 ),
        .I2(\m_hi[27]_i_19_n_0 ),
        .I3(\m_hi[27]_i_10_n_0 ),
        .I4(\m_hi[27]_i_18_n_0 ),
        .I5(\m_hi[27]_i_11_n_0 ),
        .O(\m_hi[27]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hD42B2BD42BD4D42B)) 
    \m_hi[27]_i_8 
       (.I0(\m_hi[27]_i_15_n_0 ),
        .I1(\m_hi[27]_i_14_n_0 ),
        .I2(\m_hi[27]_i_20_n_0 ),
        .I3(\m_hi[27]_i_12_n_0 ),
        .I4(\m_hi[27]_i_19_n_0 ),
        .I5(\m_hi[27]_i_13_n_0 ),
        .O(\m_hi[27]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hD42B2BD42BD4D42B)) 
    \m_hi[27]_i_9 
       (.I0(\m_hi[27]_i_17_n_0 ),
        .I1(\m_hi[27]_i_16_n_0 ),
        .I2(\m_hi[27]_i_21_n_0 ),
        .I3(\m_hi[27]_i_14_n_0 ),
        .I4(\m_hi[27]_i_20_n_0 ),
        .I5(\m_hi[27]_i_15_n_0 ),
        .O(\m_hi[27]_i_9_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \m_hi[31]_i_10 
       (.I0(\m_hi_reg[31]_i_17_n_7 ),
        .I1(c2[24]),
        .I2(a2[21]),
        .O(\m_hi[31]_i_10_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h87)) 
    \m_hi[31]_i_11 
       (.I0(c2[24]),
        .I1(a2[21]),
        .I2(\m_hi_reg[31]_i_17_n_7 ),
        .O(\m_hi[31]_i_11_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \m_hi[31]_i_12 
       (.I0(\m_hi_reg[31]_i_24_n_4 ),
        .I1(c2[24]),
        .I2(a2[20]),
        .O(\m_hi[31]_i_12_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h87)) 
    \m_hi[31]_i_13 
       (.I0(c2[24]),
        .I1(a2[20]),
        .I2(\m_hi_reg[31]_i_24_n_4 ),
        .O(\m_hi[31]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'hE888)) 
    \m_hi[31]_i_14 
       (.I0(\m_hi_reg[31]_i_24_n_5 ),
        .I1(\m_hi_reg[31]_i_25_n_5 ),
        .I2(c2[24]),
        .I3(a2[19]),
        .O(\m_hi[31]_i_14_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \m_hi[31]_i_15 
       (.I0(\m_hi_reg[31]_i_17_n_6 ),
        .I1(c2[24]),
        .I2(a2[22]),
        .O(\m_hi[31]_i_15_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[31]_i_18 
       (.I0(a2[23]),
        .I1(c2[24]),
        .O(\m_hi[31]_i_18_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[31]_i_19 
       (.I0(a2[23]),
        .I1(c2[23]),
        .O(\m_hi[31]_i_19_n_0 ));
  LUT4 #(
    .INIT(16'h8F08)) 
    \m_hi[31]_i_2 
       (.I0(c2[23]),
        .I1(a2[23]),
        .I2(\m_hi[31]_i_9_n_0 ),
        .I3(\m_hi[31]_i_10_n_0 ),
        .O(\m_hi[31]_i_2_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[31]_i_20 
       (.I0(c2[24]),
        .I1(a2[23]),
        .O(\m_hi[31]_i_20_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[31]_i_21 
       (.I0(a2[22]),
        .I1(c2[24]),
        .O(\m_hi[31]_i_21_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[31]_i_22 
       (.I0(a2[22]),
        .I1(c2[23]),
        .O(\m_hi[31]_i_22_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[31]_i_23 
       (.I0(a2[21]),
        .I1(c2[23]),
        .O(\m_hi[31]_i_23_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \m_hi[31]_i_26 
       (.I0(c2[22]),
        .I1(a2[22]),
        .I2(c2[21]),
        .I3(a2[23]),
        .O(\m_hi[31]_i_26_n_0 ));
  LUT4 #(
    .INIT(16'h7000)) 
    \m_hi[31]_i_27 
       (.I0(c2[21]),
        .I1(a2[22]),
        .I2(c2[22]),
        .I3(a2[23]),
        .O(\m_hi[31]_i_27_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[31]_i_28 
       (.I0(c2[22]),
        .I1(a2[21]),
        .I2(c2[21]),
        .I3(a2[22]),
        .I4(c2[20]),
        .I5(a2[23]),
        .O(\m_hi[31]_i_28_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[31]_i_29 
       (.I0(c2[22]),
        .I1(a2[20]),
        .I2(c2[21]),
        .I3(a2[21]),
        .I4(c2[20]),
        .I5(a2[22]),
        .O(\m_hi[31]_i_29_n_0 ));
  LUT4 #(
    .INIT(16'h8F08)) 
    \m_hi[31]_i_3 
       (.I0(c2[23]),
        .I1(a2[22]),
        .I2(\m_hi[31]_i_11_n_0 ),
        .I3(\m_hi[31]_i_12_n_0 ),
        .O(\m_hi[31]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[31]_i_30 
       (.I0(c2[22]),
        .I1(a2[19]),
        .I2(c2[21]),
        .I3(a2[20]),
        .I4(c2[20]),
        .I5(a2[21]),
        .O(\m_hi[31]_i_30_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[31]_i_31 
       (.I0(c2[22]),
        .I1(a2[18]),
        .I2(c2[21]),
        .I3(a2[19]),
        .I4(c2[20]),
        .I5(a2[20]),
        .O(\m_hi[31]_i_31_n_0 ));
  LUT6 #(
    .INIT(64'hE75F30007800F000)) 
    \m_hi[31]_i_32 
       (.I0(c2[20]),
        .I1(a2[21]),
        .I2(a2[22]),
        .I3(c2[22]),
        .I4(a2[23]),
        .I5(c2[21]),
        .O(\m_hi[31]_i_32_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[31]_i_33 
       (.I0(\m_hi[31]_i_29_n_0 ),
        .I1(c2[21]),
        .I2(a2[22]),
        .I3(\m_hi[31]_i_40_n_0 ),
        .I4(a2[23]),
        .I5(c2[20]),
        .O(\m_hi[31]_i_33_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[31]_i_34 
       (.I0(\m_hi[31]_i_30_n_0 ),
        .I1(c2[21]),
        .I2(a2[21]),
        .I3(\m_hi[31]_i_41_n_0 ),
        .I4(a2[22]),
        .I5(c2[20]),
        .O(\m_hi[31]_i_34_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[31]_i_35 
       (.I0(\m_hi[31]_i_31_n_0 ),
        .I1(c2[21]),
        .I2(a2[20]),
        .I3(\m_hi[31]_i_42_n_0 ),
        .I4(a2[21]),
        .I5(c2[20]),
        .O(\m_hi[31]_i_35_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \m_hi[31]_i_36 
       (.I0(c2[19]),
        .I1(a2[22]),
        .I2(c2[18]),
        .I3(a2[23]),
        .O(\m_hi[31]_i_36_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[31]_i_37 
       (.I0(c2[19]),
        .I1(a2[21]),
        .I2(c2[18]),
        .I3(a2[22]),
        .I4(c2[17]),
        .I5(a2[23]),
        .O(\m_hi[31]_i_37_n_0 ));
  LUT4 #(
    .INIT(16'h7000)) 
    \m_hi[31]_i_38 
       (.I0(c2[18]),
        .I1(a2[22]),
        .I2(c2[19]),
        .I3(a2[23]),
        .O(\m_hi[31]_i_38_n_0 ));
  LUT6 #(
    .INIT(64'hE75F30007800F000)) 
    \m_hi[31]_i_39 
       (.I0(c2[17]),
        .I1(a2[21]),
        .I2(a2[22]),
        .I3(c2[19]),
        .I4(a2[23]),
        .I5(c2[18]),
        .O(\m_hi[31]_i_39_n_0 ));
  LUT4 #(
    .INIT(16'h8F08)) 
    \m_hi[31]_i_4 
       (.I0(c2[23]),
        .I1(a2[21]),
        .I2(\m_hi[31]_i_13_n_0 ),
        .I3(\m_hi[31]_i_14_n_0 ),
        .O(\m_hi[31]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[31]_i_40 
       (.I0(a2[21]),
        .I1(c2[22]),
        .O(\m_hi[31]_i_40_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[31]_i_41 
       (.I0(a2[20]),
        .I1(c2[22]),
        .O(\m_hi[31]_i_41_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[31]_i_42 
       (.I0(a2[19]),
        .I1(c2[22]),
        .O(\m_hi[31]_i_42_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \m_hi[31]_i_5 
       (.I0(\m_hi[31]_i_15_n_0 ),
        .I1(\m_hi[31]_i_18_n_0 ),
        .O(\m_hi[31]_i_5_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'hB42DD2B4)) 
    \m_hi[31]_i_6 
       (.I0(\m_hi[31]_i_10_n_0 ),
        .I1(\m_hi[31]_i_19_n_0 ),
        .I2(\m_hi[31]_i_20_n_0 ),
        .I3(\m_hi_reg[31]_i_17_n_6 ),
        .I4(\m_hi[31]_i_21_n_0 ),
        .O(\m_hi[31]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hD42B2BD42BD4D42B)) 
    \m_hi[31]_i_7 
       (.I0(\m_hi[31]_i_12_n_0 ),
        .I1(\m_hi[31]_i_11_n_0 ),
        .I2(\m_hi[31]_i_22_n_0 ),
        .I3(\m_hi[31]_i_9_n_0 ),
        .I4(\m_hi[31]_i_19_n_0 ),
        .I5(\m_hi[31]_i_10_n_0 ),
        .O(\m_hi[31]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hD42B2BD42BD4D42B)) 
    \m_hi[31]_i_8 
       (.I0(\m_hi[31]_i_14_n_0 ),
        .I1(\m_hi[31]_i_13_n_0 ),
        .I2(\m_hi[31]_i_23_n_0 ),
        .I3(\m_hi[31]_i_11_n_0 ),
        .I4(\m_hi[31]_i_22_n_0 ),
        .I5(\m_hi[31]_i_12_n_0 ),
        .O(\m_hi[31]_i_8_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h87)) 
    \m_hi[31]_i_9 
       (.I0(c2[24]),
        .I1(a2[22]),
        .I2(\m_hi_reg[31]_i_17_n_6 ),
        .O(\m_hi[31]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h99C369C399339933)) 
    \m_hi[3]_i_10 
       (.I0(a2[2]),
        .I1(\m_hi[3]_i_15_n_0 ),
        .I2(a2[1]),
        .I3(c2[18]),
        .I4(a2[0]),
        .I5(c2[19]),
        .O(\m_hi[3]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \m_hi[3]_i_11 
       (.I0(a2[0]),
        .I1(c2[19]),
        .I2(a2[1]),
        .I3(c2[18]),
        .I4(c2[17]),
        .I5(a2[2]),
        .O(\m_hi[3]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'h7888)) 
    \m_hi[3]_i_12 
       (.I0(c2[17]),
        .I1(a2[1]),
        .I2(c2[18]),
        .I3(a2[0]),
        .O(\m_hi[3]_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \m_hi[3]_i_13 
       (.I0(a2[0]),
        .I1(c2[17]),
        .O(\m_hi[3]_i_13_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[3]_i_15 
       (.I0(a2[3]),
        .I1(c2[17]),
        .O(\m_hi[3]_i_15_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \m_hi[3]_i_16 
       (.I0(a2[0]),
        .I1(c2[20]),
        .O(\m_hi[3]_i_16_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \m_hi[3]_i_3 
       (.I0(\m_hi_reg[3]_i_2_n_4 ),
        .I1(\m_hi_reg[3]_i_14_n_4 ),
        .O(\m_hi[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \m_hi[3]_i_7 
       (.I0(c2[18]),
        .I1(a2[2]),
        .I2(c2[19]),
        .I3(a2[1]),
        .I4(a2[3]),
        .I5(c2[17]),
        .O(\m_hi[3]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h7888)) 
    \m_hi[3]_i_8 
       (.I0(c2[18]),
        .I1(a2[1]),
        .I2(c2[19]),
        .I3(a2[0]),
        .O(\m_hi[3]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \m_hi[3]_i_9 
       (.I0(c2[17]),
        .I1(a2[1]),
        .O(\m_hi[3]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[7]_i_10 
       (.I0(c2[19]),
        .I1(a2[3]),
        .I2(c2[18]),
        .I3(a2[4]),
        .I4(c2[17]),
        .I5(a2[5]),
        .O(\m_hi[7]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[7]_i_11 
       (.I0(c2[19]),
        .I1(a2[2]),
        .I2(c2[18]),
        .I3(a2[3]),
        .I4(c2[17]),
        .I5(a2[4]),
        .O(\m_hi[7]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[7]_i_12 
       (.I0(c2[19]),
        .I1(a2[1]),
        .I2(c2[18]),
        .I3(a2[2]),
        .I4(c2[17]),
        .I5(a2[3]),
        .O(\m_hi[7]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[7]_i_13 
       (.I0(\m_hi[7]_i_9_n_0 ),
        .I1(c2[18]),
        .I2(a2[6]),
        .I3(\m_hi[7]_i_18_n_0 ),
        .I4(a2[7]),
        .I5(c2[17]),
        .O(\m_hi[7]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[7]_i_14 
       (.I0(\m_hi[7]_i_10_n_0 ),
        .I1(c2[18]),
        .I2(a2[5]),
        .I3(\m_hi[7]_i_19_n_0 ),
        .I4(a2[6]),
        .I5(c2[17]),
        .O(\m_hi[7]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[7]_i_15 
       (.I0(\m_hi[7]_i_11_n_0 ),
        .I1(c2[18]),
        .I2(a2[4]),
        .I3(\m_hi[7]_i_20_n_0 ),
        .I4(a2[5]),
        .I5(c2[17]),
        .O(\m_hi[7]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_hi[7]_i_16 
       (.I0(\m_hi[7]_i_12_n_0 ),
        .I1(c2[18]),
        .I2(a2[3]),
        .I3(\m_hi[7]_i_21_n_0 ),
        .I4(a2[4]),
        .I5(c2[17]),
        .O(\m_hi[7]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h7887)) 
    \m_hi[7]_i_17 
       (.I0(c2[24]),
        .I1(a2[0]),
        .I2(\m_hi_reg[11]_i_15_n_4 ),
        .I3(\m_hi_reg[7]_i_4_n_4 ),
        .O(\m_hi[7]_i_17_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[7]_i_18 
       (.I0(a2[5]),
        .I1(c2[19]),
        .O(\m_hi[7]_i_18_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[7]_i_19 
       (.I0(a2[4]),
        .I1(c2[19]),
        .O(\m_hi[7]_i_19_n_0 ));
  LUT4 #(
    .INIT(16'h9666)) 
    \m_hi[7]_i_2 
       (.I0(\m_hi_reg[7]_i_4_n_4 ),
        .I1(\m_hi_reg[11]_i_15_n_4 ),
        .I2(a2[0]),
        .I3(c2[24]),
        .O(\m_hi[7]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[7]_i_20 
       (.I0(a2[3]),
        .I1(c2[19]),
        .O(\m_hi[7]_i_20_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_hi[7]_i_21 
       (.I0(a2[2]),
        .I1(c2[19]),
        .O(\m_hi[7]_i_21_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \m_hi[7]_i_3 
       (.I0(\m_hi_reg[7]_i_4_n_5 ),
        .I1(\m_hi_reg[11]_i_15_n_5 ),
        .O(\m_hi[7]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h6A959595)) 
    \m_hi[7]_i_5 
       (.I0(\m_hi[7]_i_17_n_0 ),
        .I1(a2[1]),
        .I2(c2[23]),
        .I3(\m_hi_reg[11]_i_15_n_5 ),
        .I4(\m_hi_reg[7]_i_4_n_5 ),
        .O(\m_hi[7]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h9666)) 
    \m_hi[7]_i_6 
       (.I0(\m_hi_reg[11]_i_15_n_5 ),
        .I1(\m_hi_reg[7]_i_4_n_5 ),
        .I2(c2[23]),
        .I3(a2[0]),
        .O(\m_hi[7]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \m_hi[7]_i_7 
       (.I0(\m_hi_reg[7]_i_4_n_6 ),
        .I1(\m_hi_reg[11]_i_15_n_6 ),
        .O(\m_hi[7]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \m_hi[7]_i_8 
       (.I0(\m_hi_reg[7]_i_4_n_7 ),
        .I1(\m_hi_reg[11]_i_15_n_7 ),
        .O(\m_hi[7]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_hi[7]_i_9 
       (.I0(c2[19]),
        .I1(a2[4]),
        .I2(c2[18]),
        .I3(a2[5]),
        .I4(c2[17]),
        .I5(a2[6]),
        .O(\m_hi[7]_i_9_n_0 ));
  FDRE \m_hi_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[3]_i_1_n_7 ),
        .Q(m_hi[0]),
        .R(1'b0));
  FDRE \m_hi_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[11]_i_1_n_5 ),
        .Q(m_hi[10]),
        .R(1'b0));
  FDRE \m_hi_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[11]_i_1_n_4 ),
        .Q(m_hi[11]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_hi_reg[11]_i_1 
       (.CI(\m_hi_reg[7]_i_1_n_0 ),
        .CO({\m_hi_reg[11]_i_1_n_0 ,\NLW_m_hi_reg[11]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_hi[11]_i_2_n_0 ,\m_hi[11]_i_3_n_0 ,\m_hi[11]_i_4_n_0 ,\m_hi[11]_i_5_n_0 }),
        .O({\m_hi_reg[11]_i_1_n_4 ,\m_hi_reg[11]_i_1_n_5 ,\m_hi_reg[11]_i_1_n_6 ,\m_hi_reg[11]_i_1_n_7 }),
        .S({\m_hi[11]_i_6_n_0 ,\m_hi[11]_i_7_n_0 ,\m_hi[11]_i_8_n_0 ,\m_hi[11]_i_9_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_hi_reg[11]_i_15 
       (.CI(1'b0),
        .CO({\m_hi_reg[11]_i_15_n_0 ,\NLW_m_hi_reg[11]_i_15_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_hi[11]_i_21_n_0 ,\m_hi[11]_i_22_n_0 ,\m_hi[11]_i_23_n_0 ,\m_hi[11]_i_24_n_0 }),
        .O({\m_hi_reg[11]_i_15_n_4 ,\m_hi_reg[11]_i_15_n_5 ,\m_hi_reg[11]_i_15_n_6 ,\m_hi_reg[11]_i_15_n_7 }),
        .S({\m_hi[11]_i_25_n_0 ,\m_hi[11]_i_26_n_0 ,\m_hi[11]_i_27_n_0 ,\m_hi[11]_i_28_n_0 }));
  FDRE \m_hi_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[15]_i_1_n_7 ),
        .Q(m_hi[12]),
        .R(1'b0));
  FDRE \m_hi_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[15]_i_1_n_6 ),
        .Q(m_hi[13]),
        .R(1'b0));
  FDRE \m_hi_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[15]_i_1_n_5 ),
        .Q(m_hi[14]),
        .R(1'b0));
  FDRE \m_hi_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[15]_i_1_n_4 ),
        .Q(m_hi[15]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_hi_reg[15]_i_1 
       (.CI(\m_hi_reg[11]_i_1_n_0 ),
        .CO({\m_hi_reg[15]_i_1_n_0 ,\NLW_m_hi_reg[15]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_hi[15]_i_2_n_0 ,\m_hi[15]_i_3_n_0 ,\m_hi[15]_i_4_n_0 ,\m_hi[15]_i_5_n_0 }),
        .O({\m_hi_reg[15]_i_1_n_4 ,\m_hi_reg[15]_i_1_n_5 ,\m_hi_reg[15]_i_1_n_6 ,\m_hi_reg[15]_i_1_n_7 }),
        .S({\m_hi[15]_i_6_n_0 ,\m_hi[15]_i_7_n_0 ,\m_hi[15]_i_8_n_0 ,\m_hi[15]_i_9_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_hi_reg[15]_i_22 
       (.CI(\m_hi_reg[11]_i_15_n_0 ),
        .CO({\m_hi_reg[15]_i_22_n_0 ,\NLW_m_hi_reg[15]_i_22_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_hi[15]_i_24_n_0 ,\m_hi[15]_i_25_n_0 ,\m_hi[15]_i_26_n_0 ,\m_hi[15]_i_27_n_0 }),
        .O({\m_hi_reg[15]_i_22_n_4 ,\m_hi_reg[15]_i_22_n_5 ,\m_hi_reg[15]_i_22_n_6 ,\m_hi_reg[15]_i_22_n_7 }),
        .S({\m_hi[15]_i_28_n_0 ,\m_hi[15]_i_29_n_0 ,\m_hi[15]_i_30_n_0 ,\m_hi[15]_i_31_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_hi_reg[15]_i_23 
       (.CI(\m_hi_reg[7]_i_4_n_0 ),
        .CO({\m_hi_reg[15]_i_23_n_0 ,\NLW_m_hi_reg[15]_i_23_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_hi[15]_i_32_n_0 ,\m_hi[15]_i_33_n_0 ,\m_hi[15]_i_34_n_0 ,\m_hi[15]_i_35_n_0 }),
        .O({\m_hi_reg[15]_i_23_n_4 ,\m_hi_reg[15]_i_23_n_5 ,\m_hi_reg[15]_i_23_n_6 ,\m_hi_reg[15]_i_23_n_7 }),
        .S({\m_hi[15]_i_36_n_0 ,\m_hi[15]_i_37_n_0 ,\m_hi[15]_i_38_n_0 ,\m_hi[15]_i_39_n_0 }));
  FDRE \m_hi_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[19]_i_1_n_7 ),
        .Q(m_hi[16]),
        .R(1'b0));
  FDRE \m_hi_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[19]_i_1_n_6 ),
        .Q(m_hi[17]),
        .R(1'b0));
  FDRE \m_hi_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[19]_i_1_n_5 ),
        .Q(m_hi[18]),
        .R(1'b0));
  FDRE \m_hi_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[19]_i_1_n_4 ),
        .Q(m_hi[19]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_hi_reg[19]_i_1 
       (.CI(\m_hi_reg[15]_i_1_n_0 ),
        .CO({\m_hi_reg[19]_i_1_n_0 ,\NLW_m_hi_reg[19]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_hi[19]_i_2_n_0 ,\m_hi[19]_i_3_n_0 ,\m_hi[19]_i_4_n_0 ,\m_hi[19]_i_5_n_0 }),
        .O({\m_hi_reg[19]_i_1_n_4 ,\m_hi_reg[19]_i_1_n_5 ,\m_hi_reg[19]_i_1_n_6 ,\m_hi_reg[19]_i_1_n_7 }),
        .S({\m_hi[19]_i_6_n_0 ,\m_hi[19]_i_7_n_0 ,\m_hi[19]_i_8_n_0 ,\m_hi[19]_i_9_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_hi_reg[19]_i_22 
       (.CI(\m_hi_reg[15]_i_22_n_0 ),
        .CO({\m_hi_reg[19]_i_22_n_0 ,\NLW_m_hi_reg[19]_i_22_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_hi[19]_i_24_n_0 ,\m_hi[19]_i_25_n_0 ,\m_hi[19]_i_26_n_0 ,\m_hi[19]_i_27_n_0 }),
        .O({\m_hi_reg[19]_i_22_n_4 ,\m_hi_reg[19]_i_22_n_5 ,\m_hi_reg[19]_i_22_n_6 ,\m_hi_reg[19]_i_22_n_7 }),
        .S({\m_hi[19]_i_28_n_0 ,\m_hi[19]_i_29_n_0 ,\m_hi[19]_i_30_n_0 ,\m_hi[19]_i_31_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_hi_reg[19]_i_23 
       (.CI(\m_hi_reg[15]_i_23_n_0 ),
        .CO({\m_hi_reg[19]_i_23_n_0 ,\NLW_m_hi_reg[19]_i_23_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_hi[19]_i_32_n_0 ,\m_hi[19]_i_33_n_0 ,\m_hi[19]_i_34_n_0 ,\m_hi[19]_i_35_n_0 }),
        .O({\m_hi_reg[19]_i_23_n_4 ,\m_hi_reg[19]_i_23_n_5 ,\m_hi_reg[19]_i_23_n_6 ,\m_hi_reg[19]_i_23_n_7 }),
        .S({\m_hi[19]_i_36_n_0 ,\m_hi[19]_i_37_n_0 ,\m_hi[19]_i_38_n_0 ,\m_hi[19]_i_39_n_0 }));
  FDRE \m_hi_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[3]_i_1_n_6 ),
        .Q(m_hi[1]),
        .R(1'b0));
  FDRE \m_hi_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[23]_i_1_n_7 ),
        .Q(m_hi[20]),
        .R(1'b0));
  FDRE \m_hi_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[23]_i_1_n_6 ),
        .Q(m_hi[21]),
        .R(1'b0));
  FDRE \m_hi_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[23]_i_1_n_5 ),
        .Q(m_hi[22]),
        .R(1'b0));
  FDRE \m_hi_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[23]_i_1_n_4 ),
        .Q(m_hi[23]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_hi_reg[23]_i_1 
       (.CI(\m_hi_reg[19]_i_1_n_0 ),
        .CO({\m_hi_reg[23]_i_1_n_0 ,\NLW_m_hi_reg[23]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_hi[23]_i_2_n_0 ,\m_hi[23]_i_3_n_0 ,\m_hi[23]_i_4_n_0 ,\m_hi[23]_i_5_n_0 }),
        .O({\m_hi_reg[23]_i_1_n_4 ,\m_hi_reg[23]_i_1_n_5 ,\m_hi_reg[23]_i_1_n_6 ,\m_hi_reg[23]_i_1_n_7 }),
        .S({\m_hi[23]_i_6_n_0 ,\m_hi[23]_i_7_n_0 ,\m_hi[23]_i_8_n_0 ,\m_hi[23]_i_9_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_hi_reg[23]_i_22 
       (.CI(\m_hi_reg[19]_i_22_n_0 ),
        .CO({\m_hi_reg[23]_i_22_n_0 ,\NLW_m_hi_reg[23]_i_22_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_hi[23]_i_24_n_0 ,\m_hi[23]_i_25_n_0 ,\m_hi[23]_i_26_n_0 ,\m_hi[23]_i_27_n_0 }),
        .O({\m_hi_reg[23]_i_22_n_4 ,\m_hi_reg[23]_i_22_n_5 ,\m_hi_reg[23]_i_22_n_6 ,\m_hi_reg[23]_i_22_n_7 }),
        .S({\m_hi[23]_i_28_n_0 ,\m_hi[23]_i_29_n_0 ,\m_hi[23]_i_30_n_0 ,\m_hi[23]_i_31_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_hi_reg[23]_i_23 
       (.CI(\m_hi_reg[19]_i_23_n_0 ),
        .CO({\m_hi_reg[23]_i_23_n_0 ,\NLW_m_hi_reg[23]_i_23_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_hi[23]_i_32_n_0 ,\m_hi[23]_i_33_n_0 ,\m_hi[23]_i_34_n_0 ,\m_hi[23]_i_35_n_0 }),
        .O({\m_hi_reg[23]_i_23_n_4 ,\m_hi_reg[23]_i_23_n_5 ,\m_hi_reg[23]_i_23_n_6 ,\m_hi_reg[23]_i_23_n_7 }),
        .S({\m_hi[23]_i_36_n_0 ,\m_hi[23]_i_37_n_0 ,\m_hi[23]_i_38_n_0 ,\m_hi[23]_i_39_n_0 }));
  FDRE \m_hi_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[27]_i_1_n_7 ),
        .Q(m_hi[24]),
        .R(1'b0));
  FDRE \m_hi_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[27]_i_1_n_6 ),
        .Q(m_hi[25]),
        .R(1'b0));
  FDRE \m_hi_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[27]_i_1_n_5 ),
        .Q(m_hi[26]),
        .R(1'b0));
  FDRE \m_hi_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[27]_i_1_n_4 ),
        .Q(m_hi[27]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_hi_reg[27]_i_1 
       (.CI(\m_hi_reg[23]_i_1_n_0 ),
        .CO({\m_hi_reg[27]_i_1_n_0 ,\NLW_m_hi_reg[27]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_hi[27]_i_2_n_0 ,\m_hi[27]_i_3_n_0 ,\m_hi[27]_i_4_n_0 ,\m_hi[27]_i_5_n_0 }),
        .O({\m_hi_reg[27]_i_1_n_4 ,\m_hi_reg[27]_i_1_n_5 ,\m_hi_reg[27]_i_1_n_6 ,\m_hi_reg[27]_i_1_n_7 }),
        .S({\m_hi[27]_i_6_n_0 ,\m_hi[27]_i_7_n_0 ,\m_hi[27]_i_8_n_0 ,\m_hi[27]_i_9_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_hi_reg[27]_i_22 
       (.CI(\m_hi_reg[23]_i_22_n_0 ),
        .CO({\m_hi_reg[27]_i_22_n_0 ,\NLW_m_hi_reg[27]_i_22_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_hi[27]_i_24_n_0 ,\m_hi[27]_i_25_n_0 ,\m_hi[27]_i_26_n_0 ,\m_hi[27]_i_27_n_0 }),
        .O({\m_hi_reg[27]_i_22_n_4 ,\m_hi_reg[27]_i_22_n_5 ,\m_hi_reg[27]_i_22_n_6 ,\m_hi_reg[27]_i_22_n_7 }),
        .S({\m_hi[27]_i_28_n_0 ,\m_hi[27]_i_29_n_0 ,\m_hi[27]_i_30_n_0 ,\m_hi[27]_i_31_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_hi_reg[27]_i_23 
       (.CI(\m_hi_reg[23]_i_23_n_0 ),
        .CO({\m_hi_reg[27]_i_23_n_0 ,\NLW_m_hi_reg[27]_i_23_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_hi[27]_i_32_n_0 ,\m_hi[27]_i_33_n_0 ,\m_hi[27]_i_34_n_0 ,\m_hi[27]_i_35_n_0 }),
        .O({\m_hi_reg[27]_i_23_n_4 ,\m_hi_reg[27]_i_23_n_5 ,\m_hi_reg[27]_i_23_n_6 ,\m_hi_reg[27]_i_23_n_7 }),
        .S({\m_hi[27]_i_36_n_0 ,\m_hi[27]_i_37_n_0 ,\m_hi[27]_i_38_n_0 ,\m_hi[27]_i_39_n_0 }));
  FDRE \m_hi_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[31]_i_1_n_7 ),
        .Q(m_hi[28]),
        .R(1'b0));
  FDRE \m_hi_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[31]_i_1_n_6 ),
        .Q(m_hi[29]),
        .R(1'b0));
  FDRE \m_hi_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[3]_i_1_n_5 ),
        .Q(m_hi[2]),
        .R(1'b0));
  FDRE \m_hi_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[31]_i_1_n_5 ),
        .Q(m_hi[30]),
        .R(1'b0));
  FDRE \m_hi_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[31]_i_1_n_4 ),
        .Q(m_hi[31]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_hi_reg[31]_i_1 
       (.CI(\m_hi_reg[27]_i_1_n_0 ),
        .CO(\NLW_m_hi_reg[31]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,\m_hi[31]_i_2_n_0 ,\m_hi[31]_i_3_n_0 ,\m_hi[31]_i_4_n_0 }),
        .O({\m_hi_reg[31]_i_1_n_4 ,\m_hi_reg[31]_i_1_n_5 ,\m_hi_reg[31]_i_1_n_6 ,\m_hi_reg[31]_i_1_n_7 }),
        .S({\m_hi[31]_i_5_n_0 ,\m_hi[31]_i_6_n_0 ,\m_hi[31]_i_7_n_0 ,\m_hi[31]_i_8_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_hi_reg[31]_i_17 
       (.CI(\m_hi_reg[31]_i_24_n_0 ),
        .CO(\NLW_m_hi_reg[31]_i_17_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\m_hi[31]_i_26_n_0 }),
        .O({\NLW_m_hi_reg[31]_i_17_O_UNCONNECTED [3:2],\m_hi_reg[31]_i_17_n_6 ,\m_hi_reg[31]_i_17_n_7 }),
        .S({1'b0,1'b0,1'b0,\m_hi[31]_i_27_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_hi_reg[31]_i_24 
       (.CI(\m_hi_reg[27]_i_22_n_0 ),
        .CO({\m_hi_reg[31]_i_24_n_0 ,\NLW_m_hi_reg[31]_i_24_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_hi[31]_i_28_n_0 ,\m_hi[31]_i_29_n_0 ,\m_hi[31]_i_30_n_0 ,\m_hi[31]_i_31_n_0 }),
        .O({\m_hi_reg[31]_i_24_n_4 ,\m_hi_reg[31]_i_24_n_5 ,\m_hi_reg[31]_i_24_n_6 ,\m_hi_reg[31]_i_24_n_7 }),
        .S({\m_hi[31]_i_32_n_0 ,\m_hi[31]_i_33_n_0 ,\m_hi[31]_i_34_n_0 ,\m_hi[31]_i_35_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_hi_reg[31]_i_25 
       (.CI(\m_hi_reg[27]_i_23_n_0 ),
        .CO(\NLW_m_hi_reg[31]_i_25_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\m_hi[31]_i_36_n_0 ,\m_hi[31]_i_37_n_0 }),
        .O({\NLW_m_hi_reg[31]_i_25_O_UNCONNECTED [3],\m_hi_reg[31]_i_25_n_5 ,\m_hi_reg[31]_i_25_n_6 ,\m_hi_reg[31]_i_25_n_7 }),
        .S({1'b0,1'b0,\m_hi[31]_i_38_n_0 ,\m_hi[31]_i_39_n_0 }));
  FDRE \m_hi_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[3]_i_1_n_4 ),
        .Q(m_hi[3]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_hi_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\m_hi_reg[3]_i_1_n_0 ,\NLW_m_hi_reg[3]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_hi_reg[3]_i_2_n_4 ,\m_hi_reg[3]_i_2_n_5 ,\m_hi_reg[3]_i_2_n_6 ,\m_hi_reg[3]_i_2_n_7 }),
        .O({\m_hi_reg[3]_i_1_n_4 ,\m_hi_reg[3]_i_1_n_5 ,\m_hi_reg[3]_i_1_n_6 ,\m_hi_reg[3]_i_1_n_7 }),
        .S({\m_hi[3]_i_3_n_0 ,\m_hi_reg[3]_i_2_n_5 ,\m_hi_reg[3]_i_2_n_6 ,\m_hi_reg[3]_i_2_n_7 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_hi_reg[3]_i_14 
       (.CI(1'b0),
        .CO(\NLW_m_hi_reg[3]_i_14_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\m_hi_reg[3]_i_14_n_4 ,\NLW_m_hi_reg[3]_i_14_O_UNCONNECTED [2:0]}),
        .S({\m_hi[3]_i_16_n_0 ,1'b0,1'b0,1'b0}));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_hi_reg[3]_i_2 
       (.CI(1'b0),
        .CO({\m_hi_reg[3]_i_2_n_0 ,\NLW_m_hi_reg[3]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_hi[3]_i_7_n_0 ,\m_hi[3]_i_8_n_0 ,\m_hi[3]_i_9_n_0 ,1'b0}),
        .O({\m_hi_reg[3]_i_2_n_4 ,\m_hi_reg[3]_i_2_n_5 ,\m_hi_reg[3]_i_2_n_6 ,\m_hi_reg[3]_i_2_n_7 }),
        .S({\m_hi[3]_i_10_n_0 ,\m_hi[3]_i_11_n_0 ,\m_hi[3]_i_12_n_0 ,\m_hi[3]_i_13_n_0 }));
  FDRE \m_hi_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[7]_i_1_n_7 ),
        .Q(m_hi[4]),
        .R(1'b0));
  FDRE \m_hi_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[7]_i_1_n_6 ),
        .Q(m_hi[5]),
        .R(1'b0));
  FDRE \m_hi_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[7]_i_1_n_5 ),
        .Q(m_hi[6]),
        .R(1'b0));
  FDRE \m_hi_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[7]_i_1_n_4 ),
        .Q(m_hi[7]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_hi_reg[7]_i_1 
       (.CI(\m_hi_reg[3]_i_1_n_0 ),
        .CO({\m_hi_reg[7]_i_1_n_0 ,\NLW_m_hi_reg[7]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_hi[7]_i_2_n_0 ,\m_hi[7]_i_3_n_0 ,\m_hi_reg[7]_i_4_n_6 ,\m_hi_reg[7]_i_4_n_7 }),
        .O({\m_hi_reg[7]_i_1_n_4 ,\m_hi_reg[7]_i_1_n_5 ,\m_hi_reg[7]_i_1_n_6 ,\m_hi_reg[7]_i_1_n_7 }),
        .S({\m_hi[7]_i_5_n_0 ,\m_hi[7]_i_6_n_0 ,\m_hi[7]_i_7_n_0 ,\m_hi[7]_i_8_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_hi_reg[7]_i_4 
       (.CI(\m_hi_reg[3]_i_2_n_0 ),
        .CO({\m_hi_reg[7]_i_4_n_0 ,\NLW_m_hi_reg[7]_i_4_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_hi[7]_i_9_n_0 ,\m_hi[7]_i_10_n_0 ,\m_hi[7]_i_11_n_0 ,\m_hi[7]_i_12_n_0 }),
        .O({\m_hi_reg[7]_i_4_n_4 ,\m_hi_reg[7]_i_4_n_5 ,\m_hi_reg[7]_i_4_n_6 ,\m_hi_reg[7]_i_4_n_7 }),
        .S({\m_hi[7]_i_13_n_0 ,\m_hi[7]_i_14_n_0 ,\m_hi[7]_i_15_n_0 ,\m_hi[7]_i_16_n_0 }));
  FDRE \m_hi_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[11]_i_1_n_7 ),
        .Q(m_hi[8]),
        .R(1'b0));
  FDRE \m_hi_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_hi_reg[11]_i_1_n_6 ),
        .Q(m_hi[9]),
        .R(1'b0));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[11]_i_13 
       (.I0(\m_lo_reg[15]_i_23_n_5 ),
        .I1(\m_lo_reg[15]_i_24_n_5 ),
        .O(\m_lo[11]_i_13_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8778)) 
    \m_lo[11]_i_17 
       (.I0(\m_lo_reg[15]_i_24_n_5 ),
        .I1(\m_lo_reg[15]_i_23_n_5 ),
        .I2(\m_lo_reg[15]_i_23_n_4 ),
        .I3(\m_lo_reg[15]_i_24_n_4 ),
        .O(\m_lo[11]_i_17_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \m_lo[11]_i_18 
       (.I0(\m_lo_reg[15]_i_23_n_5 ),
        .I1(\m_lo_reg[15]_i_24_n_5 ),
        .O(\m_lo[11]_i_18_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[11]_i_2 
       (.I0(\m_lo_reg[15]_i_10_n_5 ),
        .I1(\m_lo_reg[15]_i_11_n_5 ),
        .O(\m_lo[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[11]_i_25 
       (.I0(\b1[2]_repN_3 ),
        .I1(a1[4]),
        .I2(\b1[1]_repN ),
        .I3(\a1[5]_repN ),
        .I4(b1[0]),
        .I5(a1[6]),
        .O(\m_lo[11]_i_25_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[11]_i_26 
       (.I0(\b1[2]_repN_3 ),
        .I1(\a1[3]_repN ),
        .I2(\b1[1]_repN ),
        .I3(a1[4]),
        .I4(b1[0]),
        .I5(\a1[5]_repN ),
        .O(\m_lo[11]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[11]_i_27 
       (.I0(b1[2]),
        .I1(\a1[2]_repN_5 ),
        .I2(b1[1]),
        .I3(\a1[3]_repN ),
        .I4(b1[0]),
        .I5(a1[4]),
        .O(\m_lo[11]_i_27_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[11]_i_28 
       (.I0(\b1[2]_repN ),
        .I1(\a1[1]_repN_3 ),
        .I2(\b1[1]_repN ),
        .I3(\a1[2]_repN_5 ),
        .I4(b1[0]),
        .I5(\a1[3]_repN ),
        .O(\m_lo[11]_i_28_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[11]_i_29 
       (.I0(\m_lo[11]_i_25_n_0 ),
        .I1(\b1[1]_repN ),
        .I2(a1[6]),
        .I3(\m_lo[11]_i_34_n_0 ),
        .I4(a1[7]),
        .I5(b1[0]),
        .O(\m_lo[11]_i_29_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[11]_i_3 
       (.I0(\m_lo_reg[15]_i_10_n_6 ),
        .I1(\m_lo_reg[15]_i_11_n_6 ),
        .O(\m_lo[11]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[11]_i_30 
       (.I0(\m_lo[11]_i_26_n_0 ),
        .I1(\b1[1]_repN ),
        .I2(\a1[5]_repN ),
        .I3(\m_lo[11]_i_35_n_0 ),
        .I4(a1[6]),
        .I5(b1[0]),
        .O(\m_lo[11]_i_30_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[11]_i_31 
       (.I0(\m_lo[11]_i_27_n_0 ),
        .I1(\b1[1]_repN ),
        .I2(a1[4]),
        .I3(\m_lo[11]_i_36_n_0 ),
        .I4(\a1[5]_repN ),
        .I5(b1[0]),
        .O(\m_lo[11]_i_31_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[11]_i_32 
       (.I0(\m_lo[11]_i_28_n_0 ),
        .I1(\b1[1]_repN ),
        .I2(\a1[3]_repN_2 ),
        .I3(\m_lo[11]_i_37_n_0 ),
        .I4(a1[4]),
        .I5(b1[0]),
        .O(\m_lo[11]_i_32_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[11]_i_33 
       (.I0(a1[0]),
        .I1(b1[3]),
        .O(\m_lo[11]_i_33_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[11]_i_34 
       (.I0(\a1[5]_repN ),
        .I1(b1[2]),
        .O(\m_lo[11]_i_34_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[11]_i_35 
       (.I0(a1[4]),
        .I1(\b1[2]_repN_3 ),
        .O(\m_lo[11]_i_35_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[11]_i_36 
       (.I0(\a1[3]_repN ),
        .I1(\b1[2]_repN_3 ),
        .O(\m_lo[11]_i_36_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[11]_i_37 
       (.I0(\a1[2]_repN_5 ),
        .I1(\b1[2]_repN_3 ),
        .O(\m_lo[11]_i_37_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[11]_i_4 
       (.I0(\m_lo_reg[15]_i_10_n_7 ),
        .I1(\m_lo_reg[15]_i_11_n_7 ),
        .O(\m_lo[11]_i_4_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[11]_i_5 
       (.I0(\m_lo_reg[11]_i_10_n_4 ),
        .I1(\m_lo_reg[11]_i_11_n_4 ),
        .O(\m_lo[11]_i_5_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8778)) 
    \m_lo[11]_i_6 
       (.I0(\m_lo_reg[15]_i_11_n_5 ),
        .I1(\m_lo_reg[15]_i_10_n_5 ),
        .I2(\m_lo_reg[15]_i_11_n_4 ),
        .I3(\m_lo_reg[15]_i_10_n_4 ),
        .O(\m_lo[11]_i_6_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8778)) 
    \m_lo[11]_i_7 
       (.I0(\m_lo_reg[15]_i_11_n_6 ),
        .I1(\m_lo_reg[15]_i_10_n_6 ),
        .I2(\m_lo_reg[15]_i_11_n_5 ),
        .I3(\m_lo_reg[15]_i_10_n_5 ),
        .O(\m_lo[11]_i_7_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8778)) 
    \m_lo[11]_i_8 
       (.I0(\m_lo_reg[15]_i_11_n_7 ),
        .I1(\m_lo_reg[15]_i_10_n_7 ),
        .I2(\m_lo_reg[15]_i_11_n_6 ),
        .I3(\m_lo_reg[15]_i_10_n_6 ),
        .O(\m_lo[11]_i_8_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8778)) 
    \m_lo[11]_i_9 
       (.I0(\m_lo_reg[11]_i_11_n_4 ),
        .I1(\m_lo_reg[11]_i_10_n_4 ),
        .I2(\m_lo_reg[15]_i_11_n_7 ),
        .I3(\m_lo_reg[15]_i_10_n_7 ),
        .O(\m_lo[11]_i_9_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[15]_i_13 
       (.I0(\m_lo_reg[19]_i_30_n_5 ),
        .I1(\m_lo_reg[19]_i_31_n_5 ),
        .I2(\m_lo_reg[19]_i_32_n_5 ),
        .O(\m_lo[15]_i_13_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[15]_i_14 
       (.I0(\m_lo_reg[19]_i_30_n_6 ),
        .I1(\m_lo_reg[19]_i_31_n_6 ),
        .I2(\m_lo_reg[19]_i_32_n_6 ),
        .O(\m_lo[15]_i_14_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[15]_i_15 
       (.I0(\m_lo_reg[19]_i_31_n_7 ),
        .I1(\m_lo_reg[19]_i_32_n_7 ),
        .O(\m_lo[15]_i_15_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[15]_i_16 
       (.I0(\m_lo_reg[15]_i_23_n_4 ),
        .I1(\m_lo_reg[15]_i_24_n_4 ),
        .O(\m_lo[15]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[15]_i_17 
       (.I0(\m_lo_reg[19]_i_32_n_5 ),
        .I1(\m_lo_reg[19]_i_31_n_5 ),
        .I2(\m_lo_reg[19]_i_30_n_5 ),
        .I3(\m_lo_reg[19]_i_31_n_4 ),
        .I4(\m_lo_reg[19]_i_30_n_4 ),
        .I5(\m_lo_reg[19]_i_32_n_4 ),
        .O(\m_lo[15]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[15]_i_18 
       (.I0(\m_lo_reg[19]_i_32_n_6 ),
        .I1(\m_lo_reg[19]_i_31_n_6 ),
        .I2(\m_lo_reg[19]_i_30_n_6 ),
        .I3(\m_lo_reg[19]_i_31_n_5 ),
        .I4(\m_lo_reg[19]_i_30_n_5 ),
        .I5(\m_lo_reg[19]_i_32_n_5 ),
        .O(\m_lo[15]_i_18_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'h78878778)) 
    \m_lo[15]_i_19 
       (.I0(\m_lo_reg[19]_i_32_n_7 ),
        .I1(\m_lo_reg[19]_i_31_n_7 ),
        .I2(\m_lo_reg[19]_i_31_n_6 ),
        .I3(\m_lo_reg[19]_i_30_n_6 ),
        .I4(\m_lo_reg[19]_i_32_n_6 ),
        .O(\m_lo[15]_i_19_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[15]_i_2 
       (.I0(\m_lo_reg[19]_i_10_n_5 ),
        .I1(\m_lo_reg[19]_i_11_n_5 ),
        .I2(\m_lo_reg[19]_i_12_n_5 ),
        .O(\m_lo[15]_i_2_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8778)) 
    \m_lo[15]_i_20 
       (.I0(\m_lo_reg[15]_i_24_n_4 ),
        .I1(\m_lo_reg[15]_i_23_n_4 ),
        .I2(\m_lo_reg[19]_i_31_n_7 ),
        .I3(\m_lo_reg[19]_i_32_n_7 ),
        .O(\m_lo[15]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[15]_i_25 
       (.I0(\b1[2]_repN_3 ),
        .I1(a1[8]),
        .I2(\b1[1]_repN ),
        .I3(a1[9]),
        .I4(b1[0]),
        .I5(a1[10]),
        .O(\m_lo[15]_i_25_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[15]_i_26 
       (.I0(\b1[2]_repN_3 ),
        .I1(a1[7]),
        .I2(\b1[1]_repN ),
        .I3(a1[8]),
        .I4(b1[0]),
        .I5(a1[9]),
        .O(\m_lo[15]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[15]_i_27 
       (.I0(\b1[2]_repN ),
        .I1(a1[6]),
        .I2(\b1[1]_repN ),
        .I3(a1[7]),
        .I4(b1[0]),
        .I5(a1[8]),
        .O(\m_lo[15]_i_27_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[15]_i_28 
       (.I0(\b1[2]_repN_3 ),
        .I1(\a1[5]_repN ),
        .I2(\b1[1]_repN ),
        .I3(a1[6]),
        .I4(b1[0]),
        .I5(a1[7]),
        .O(\m_lo[15]_i_28_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[15]_i_29 
       (.I0(\m_lo[15]_i_25_n_0 ),
        .I1(\b1[1]_repN ),
        .I2(a1[10]),
        .I3(\m_lo[15]_i_44_n_0 ),
        .I4(a1[11]),
        .I5(b1[0]),
        .O(\m_lo[15]_i_29_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[15]_i_3 
       (.I0(\m_lo_reg[19]_i_10_n_6 ),
        .I1(\m_lo_reg[19]_i_11_n_6 ),
        .I2(\m_lo_reg[19]_i_12_n_6 ),
        .O(\m_lo[15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[15]_i_30 
       (.I0(\m_lo[15]_i_26_n_0 ),
        .I1(\b1[1]_repN ),
        .I2(a1[9]),
        .I3(\m_lo[15]_i_45_n_0 ),
        .I4(a1[10]),
        .I5(b1[0]),
        .O(\m_lo[15]_i_30_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[15]_i_31 
       (.I0(\m_lo[15]_i_27_n_0 ),
        .I1(\b1[1]_repN ),
        .I2(a1[8]),
        .I3(\m_lo[15]_i_46_n_0 ),
        .I4(a1[9]),
        .I5(b1[0]),
        .O(\m_lo[15]_i_31_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[15]_i_32 
       (.I0(\m_lo[15]_i_28_n_0 ),
        .I1(\b1[1]_repN ),
        .I2(a1[7]),
        .I3(\m_lo[15]_i_47_n_0 ),
        .I4(a1[8]),
        .I5(b1[0]),
        .O(\m_lo[15]_i_32_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[15]_i_33 
       (.I0(b1[6]),
        .I1(\a1[1]_repN ),
        .O(\m_lo[15]_i_33_n_0 ));
  LUT4 #(
    .INIT(16'h7888)) 
    \m_lo[15]_i_34 
       (.I0(b1[6]),
        .I1(\a1[1]_repN ),
        .I2(b1[7]),
        .I3(a1[0]),
        .O(\m_lo[15]_i_34_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[15]_i_35 
       (.I0(a1[0]),
        .I1(b1[6]),
        .O(\m_lo[15]_i_35_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[15]_i_36 
       (.I0(b1[5]),
        .I1(\a1[1]_repN ),
        .I2(b1[4]),
        .I3(\a1[2]_repN_2 ),
        .I4(b1[3]),
        .I5(a1[3]),
        .O(\m_lo[15]_i_36_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \m_lo[15]_i_37 
       (.I0(b1[4]),
        .I1(\a1[2]_repN_2 ),
        .I2(b1[5]),
        .I3(\a1[1]_repN ),
        .I4(a1[3]),
        .I5(b1[3]),
        .O(\m_lo[15]_i_37_n_0 ));
  LUT4 #(
    .INIT(16'h7888)) 
    \m_lo[15]_i_38 
       (.I0(\b1[4]_repN ),
        .I1(\a1[1]_repN ),
        .I2(b1[5]),
        .I3(a1[0]),
        .O(\m_lo[15]_i_38_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[15]_i_39 
       (.I0(b1[3]),
        .I1(\a1[1]_repN ),
        .O(\m_lo[15]_i_39_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[15]_i_4 
       (.I0(\m_lo_reg[19]_i_10_n_7 ),
        .I1(\m_lo_reg[19]_i_11_n_7 ),
        .I2(\m_lo_reg[19]_i_12_n_7 ),
        .O(\m_lo[15]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[15]_i_40 
       (.I0(\m_lo[15]_i_36_n_0 ),
        .I1(b1[4]),
        .I2(\a1[3]_repN ),
        .I3(\m_lo[15]_i_48_n_0 ),
        .I4(a1[4]),
        .I5(b1[3]),
        .O(\m_lo[15]_i_40_n_0 ));
  LUT6 #(
    .INIT(64'h99C369C399339933)) 
    \m_lo[15]_i_41 
       (.I0(\a1[2]_repN_2 ),
        .I1(\m_lo[15]_i_49_n_0 ),
        .I2(\a1[1]_repN ),
        .I3(b1[4]),
        .I4(a1[0]),
        .I5(b1[5]),
        .O(\m_lo[15]_i_41_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \m_lo[15]_i_42 
       (.I0(a1[0]),
        .I1(b1[5]),
        .I2(\a1[1]_repN ),
        .I3(b1[4]),
        .I4(b1[3]),
        .I5(\a1[2]_repN_2 ),
        .O(\m_lo[15]_i_42_n_0 ));
  LUT4 #(
    .INIT(16'h7888)) 
    \m_lo[15]_i_43 
       (.I0(b1[3]),
        .I1(\a1[1]_repN ),
        .I2(b1[4]),
        .I3(a1[0]),
        .O(\m_lo[15]_i_43_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[15]_i_44 
       (.I0(a1[9]),
        .I1(b1[2]),
        .O(\m_lo[15]_i_44_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[15]_i_45 
       (.I0(a1[8]),
        .I1(\b1[2]_repN_5 ),
        .O(\m_lo[15]_i_45_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[15]_i_46 
       (.I0(a1[7]),
        .I1(\b1[2]_repN_3 ),
        .O(\m_lo[15]_i_46_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[15]_i_47 
       (.I0(a1[6]),
        .I1(\b1[2]_repN_5 ),
        .O(\m_lo[15]_i_47_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[15]_i_48 
       (.I0(\a1[2]_repN_2 ),
        .I1(b1[5]),
        .O(\m_lo[15]_i_48_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[15]_i_49 
       (.I0(\a1[3]_repN ),
        .I1(b1[3]),
        .O(\m_lo[15]_i_49_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[15]_i_5 
       (.I0(\m_lo_reg[15]_i_10_n_4 ),
        .I1(\m_lo_reg[15]_i_11_n_4 ),
        .O(\m_lo[15]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[15]_i_6 
       (.I0(\m_lo_reg[19]_i_12_n_5 ),
        .I1(\m_lo_reg[19]_i_11_n_5 ),
        .I2(\m_lo_reg[19]_i_10_n_5 ),
        .I3(\m_lo_reg[19]_i_11_n_4 ),
        .I4(\m_lo_reg[19]_i_10_n_4 ),
        .I5(\m_lo_reg[19]_i_12_n_4 ),
        .O(\m_lo[15]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[15]_i_7 
       (.I0(\m_lo_reg[19]_i_12_n_6 ),
        .I1(\m_lo_reg[19]_i_11_n_6 ),
        .I2(\m_lo_reg[19]_i_10_n_6 ),
        .I3(\m_lo_reg[19]_i_11_n_5 ),
        .I4(\m_lo_reg[19]_i_10_n_5 ),
        .I5(\m_lo_reg[19]_i_12_n_5 ),
        .O(\m_lo[15]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[15]_i_8 
       (.I0(\m_lo_reg[19]_i_12_n_7 ),
        .I1(\m_lo_reg[19]_i_11_n_7 ),
        .I2(\m_lo_reg[19]_i_10_n_7 ),
        .I3(\m_lo_reg[19]_i_11_n_6 ),
        .I4(\m_lo_reg[19]_i_10_n_6 ),
        .I5(\m_lo_reg[19]_i_12_n_6 ),
        .O(\m_lo[15]_i_8_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'h78878778)) 
    \m_lo[15]_i_9 
       (.I0(\m_lo_reg[15]_i_11_n_4 ),
        .I1(\m_lo_reg[15]_i_10_n_4 ),
        .I2(\m_lo_reg[19]_i_11_n_7 ),
        .I3(\m_lo_reg[19]_i_10_n_7 ),
        .I4(\m_lo_reg[19]_i_12_n_7 ),
        .O(\m_lo[15]_i_9_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[19]_i_13 
       (.I0(\m_lo_reg[23]_i_37_n_5 ),
        .I1(\m_lo_reg[23]_i_38_n_5 ),
        .I2(\m_lo_reg[23]_i_39_n_5 ),
        .O(\m_lo[19]_i_13_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[19]_i_14 
       (.I0(\m_lo_reg[23]_i_37_n_6 ),
        .I1(\m_lo_reg[23]_i_38_n_6 ),
        .I2(\m_lo_reg[23]_i_39_n_6 ),
        .O(\m_lo[19]_i_14_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[19]_i_15 
       (.I0(\m_lo_reg[23]_i_37_n_7 ),
        .I1(\m_lo_reg[23]_i_38_n_7 ),
        .I2(\m_lo_reg[23]_i_39_n_7 ),
        .O(\m_lo[19]_i_15_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[19]_i_16 
       (.I0(\m_lo_reg[19]_i_30_n_4 ),
        .I1(\m_lo_reg[19]_i_31_n_4 ),
        .I2(\m_lo_reg[19]_i_32_n_4 ),
        .O(\m_lo[19]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[19]_i_17 
       (.I0(\m_lo_reg[23]_i_39_n_5 ),
        .I1(\m_lo_reg[23]_i_38_n_5 ),
        .I2(\m_lo_reg[23]_i_37_n_5 ),
        .I3(\m_lo_reg[23]_i_38_n_4 ),
        .I4(\m_lo_reg[23]_i_37_n_4 ),
        .I5(\m_lo_reg[23]_i_39_n_4 ),
        .O(\m_lo[19]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[19]_i_18 
       (.I0(\m_lo_reg[23]_i_39_n_6 ),
        .I1(\m_lo_reg[23]_i_38_n_6 ),
        .I2(\m_lo_reg[23]_i_37_n_6 ),
        .I3(\m_lo_reg[23]_i_38_n_5 ),
        .I4(\m_lo_reg[23]_i_37_n_5 ),
        .I5(\m_lo_reg[23]_i_39_n_5 ),
        .O(\m_lo[19]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[19]_i_19 
       (.I0(\m_lo_reg[23]_i_39_n_7 ),
        .I1(\m_lo_reg[23]_i_38_n_7 ),
        .I2(\m_lo_reg[23]_i_37_n_7 ),
        .I3(\m_lo_reg[23]_i_38_n_6 ),
        .I4(\m_lo_reg[23]_i_37_n_6 ),
        .I5(\m_lo_reg[23]_i_39_n_6 ),
        .O(\m_lo[19]_i_19_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[19]_i_2 
       (.I0(\m_lo_reg[23]_i_10_n_5 ),
        .I1(\m_lo_reg[23]_i_11_n_5 ),
        .I2(\m_lo_reg[23]_i_12_n_5 ),
        .O(\m_lo[19]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[19]_i_20 
       (.I0(\m_lo_reg[19]_i_32_n_4 ),
        .I1(\m_lo_reg[19]_i_31_n_4 ),
        .I2(\m_lo_reg[19]_i_30_n_4 ),
        .I3(\m_lo_reg[23]_i_38_n_7 ),
        .I4(\m_lo_reg[23]_i_37_n_7 ),
        .I5(\m_lo_reg[23]_i_39_n_7 ),
        .O(\m_lo[19]_i_20_n_0 ));
  LUT3 #(
    .INIT(8'h6A)) 
    \m_lo[19]_i_22 
       (.I0(\m_lo_reg[19]_i_21_n_4 ),
        .I1(b1[15]),
        .I2(a1[0]),
        .O(\m_lo[19]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \m_lo[19]_i_23 
       (.I0(b1[13]),
        .I1(\a1[2]_repN_6 ),
        .I2(b1[14]),
        .I3(\a1[1]_repN_1 ),
        .I4(\a1[3]_repN_2 ),
        .I5(b1[12]),
        .O(\m_lo[19]_i_23_n_0 ));
  LUT4 #(
    .INIT(16'h7888)) 
    \m_lo[19]_i_24 
       (.I0(b1[13]),
        .I1(\a1[1]_repN_1 ),
        .I2(b1[14]),
        .I3(a1[0]),
        .O(\m_lo[19]_i_24_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[19]_i_25 
       (.I0(b1[12]),
        .I1(\a1[1]_repN_1 ),
        .O(\m_lo[19]_i_25_n_0 ));
  LUT6 #(
    .INIT(64'h99C369C399339933)) 
    \m_lo[19]_i_26 
       (.I0(\a1[2]_repN_6 ),
        .I1(\m_lo[19]_i_41_n_0 ),
        .I2(\a1[1]_repN_1 ),
        .I3(b1[13]),
        .I4(a1[0]),
        .I5(b1[14]),
        .O(\m_lo[19]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \m_lo[19]_i_27 
       (.I0(a1[0]),
        .I1(b1[14]),
        .I2(\a1[1]_repN_1 ),
        .I3(b1[13]),
        .I4(b1[12]),
        .I5(\a1[2]_repN_1 ),
        .O(\m_lo[19]_i_27_n_0 ));
  LUT4 #(
    .INIT(16'h7888)) 
    \m_lo[19]_i_28 
       (.I0(b1[12]),
        .I1(\a1[1]_repN_1 ),
        .I2(b1[13]),
        .I3(a1[0]),
        .O(\m_lo[19]_i_28_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[19]_i_29 
       (.I0(a1[0]),
        .I1(b1[12]),
        .O(\m_lo[19]_i_29_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[19]_i_3 
       (.I0(\m_lo_reg[23]_i_10_n_6 ),
        .I1(\m_lo_reg[23]_i_11_n_6 ),
        .I2(\m_lo_reg[23]_i_12_n_6 ),
        .O(\m_lo[19]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[19]_i_33 
       (.I0(\b1[2]_repN_3 ),
        .I1(a1[12]),
        .I2(\b1[1]_repN ),
        .I3(a1[13]),
        .I4(b1[0]),
        .I5(a1[14]),
        .O(\m_lo[19]_i_33_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[19]_i_34 
       (.I0(\b1[2]_repN_3 ),
        .I1(a1[11]),
        .I2(\b1[1]_repN ),
        .I3(a1[12]),
        .I4(b1[0]),
        .I5(a1[13]),
        .O(\m_lo[19]_i_34_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[19]_i_35 
       (.I0(\b1[2]_repN_3 ),
        .I1(a1[10]),
        .I2(\b1[1]_repN ),
        .I3(a1[11]),
        .I4(b1[0]),
        .I5(a1[12]),
        .O(\m_lo[19]_i_35_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[19]_i_36 
       (.I0(\b1[2]_repN_3 ),
        .I1(a1[9]),
        .I2(\b1[1]_repN ),
        .I3(a1[10]),
        .I4(b1[0]),
        .I5(a1[11]),
        .O(\m_lo[19]_i_36_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[19]_i_37 
       (.I0(\m_lo[19]_i_33_n_0 ),
        .I1(\b1[1]_repN ),
        .I2(a1[14]),
        .I3(\m_lo[19]_i_63_n_0 ),
        .I4(a1[15]),
        .I5(b1[0]),
        .O(\m_lo[19]_i_37_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[19]_i_38 
       (.I0(\m_lo[19]_i_34_n_0 ),
        .I1(\b1[1]_repN ),
        .I2(a1[13]),
        .I3(\m_lo[19]_i_64_n_0 ),
        .I4(a1[14]),
        .I5(b1[0]),
        .O(\m_lo[19]_i_38_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[19]_i_39 
       (.I0(\m_lo[19]_i_35_n_0 ),
        .I1(\b1[1]_repN ),
        .I2(a1[12]),
        .I3(\m_lo[19]_i_65_n_0 ),
        .I4(a1[13]),
        .I5(b1[0]),
        .O(\m_lo[19]_i_39_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[19]_i_4 
       (.I0(\m_lo_reg[23]_i_10_n_7 ),
        .I1(\m_lo_reg[23]_i_11_n_7 ),
        .I2(\m_lo_reg[23]_i_12_n_7 ),
        .O(\m_lo[19]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[19]_i_40 
       (.I0(\m_lo[19]_i_36_n_0 ),
        .I1(\b1[1]_repN ),
        .I2(a1[11]),
        .I3(\m_lo[19]_i_66_n_0 ),
        .I4(a1[12]),
        .I5(b1[0]),
        .O(\m_lo[19]_i_40_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[19]_i_41 
       (.I0(\a1[3]_repN_2 ),
        .I1(b1[12]),
        .O(\m_lo[19]_i_41_n_0 ));
  LUT4 #(
    .INIT(16'h7888)) 
    \m_lo[19]_i_42 
       (.I0(\b1[10]_repN_1 ),
        .I1(\a1[1]_repN_4 ),
        .I2(\b1[11]_repN_1 ),
        .I3(a1[0]),
        .O(\m_lo[19]_i_42_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[19]_i_43 
       (.I0(b1[9]),
        .I1(\a1[1]_repN ),
        .O(\m_lo[19]_i_43_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \m_lo[19]_i_44 
       (.I0(a1[0]),
        .I1(\b1[11]_repN ),
        .I2(\a1[1]_repN ),
        .I3(\b1[10]_repN ),
        .I4(b1[9]),
        .I5(\a1[2]_repN_2 ),
        .O(\m_lo[19]_i_44_n_0 ));
  LUT4 #(
    .INIT(16'h7888)) 
    \m_lo[19]_i_45 
       (.I0(b1[9]),
        .I1(\a1[1]_repN ),
        .I2(\b1[10]_repN ),
        .I3(a1[0]),
        .O(\m_lo[19]_i_45_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[19]_i_46 
       (.I0(a1[0]),
        .I1(b1[9]),
        .O(\m_lo[19]_i_46_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[19]_i_47 
       (.I0(b1[8]),
        .I1(\a1[2]_repN ),
        .I2(b1[7]),
        .I3(\a1[3]_repN_1 ),
        .I4(b1[6]),
        .I5(a1[4]),
        .O(\m_lo[19]_i_47_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[19]_i_48 
       (.I0(\b1[8]_repN ),
        .I1(\a1[1]_repN ),
        .I2(b1[7]),
        .I3(\a1[2]_repN_2 ),
        .I4(b1[6]),
        .I5(\a1[3]_repN ),
        .O(\m_lo[19]_i_48_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \m_lo[19]_i_49 
       (.I0(b1[7]),
        .I1(\a1[2]_repN ),
        .I2(\b1[8]_repN ),
        .I3(\a1[1]_repN ),
        .I4(\a1[3]_repN_1 ),
        .I5(b1[6]),
        .O(\m_lo[19]_i_49_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[19]_i_5 
       (.I0(\m_lo_reg[19]_i_10_n_4 ),
        .I1(\m_lo_reg[19]_i_11_n_4 ),
        .I2(\m_lo_reg[19]_i_12_n_4 ),
        .O(\m_lo[19]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h7888)) 
    \m_lo[19]_i_50 
       (.I0(b1[7]),
        .I1(\a1[1]_repN ),
        .I2(\b1[8]_repN ),
        .I3(a1[0]),
        .O(\m_lo[19]_i_50_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[19]_i_51 
       (.I0(\m_lo[19]_i_47_n_0 ),
        .I1(b1[7]),
        .I2(a1[4]),
        .I3(\m_lo[19]_i_67_n_0 ),
        .I4(\a1[5]_repN_1 ),
        .I5(b1[6]),
        .O(\m_lo[19]_i_51_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[19]_i_52 
       (.I0(\m_lo[19]_i_48_n_0 ),
        .I1(b1[7]),
        .I2(\a1[3]_repN ),
        .I3(\m_lo[19]_i_68_n_0 ),
        .I4(a1[4]),
        .I5(b1[6]),
        .O(\m_lo[19]_i_52_n_0 ));
  LUT6 #(
    .INIT(64'h99C369C399339933)) 
    \m_lo[19]_i_53 
       (.I0(\a1[2]_repN_2 ),
        .I1(\m_lo[19]_i_69_n_0 ),
        .I2(\a1[1]_repN ),
        .I3(b1[7]),
        .I4(a1[0]),
        .I5(\b1[8]_repN ),
        .O(\m_lo[19]_i_53_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \m_lo[19]_i_54 
       (.I0(a1[0]),
        .I1(\b1[8]_repN ),
        .I2(\a1[1]_repN ),
        .I3(b1[7]),
        .I4(b1[6]),
        .I5(\a1[2]_repN_2 ),
        .O(\m_lo[19]_i_54_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[19]_i_55 
       (.I0(b1[5]),
        .I1(\a1[5]_repN_1 ),
        .I2(b1[4]),
        .I3(a1[6]),
        .I4(b1[3]),
        .I5(a1[7]),
        .O(\m_lo[19]_i_55_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[19]_i_56 
       (.I0(b1[5]),
        .I1(a1[4]),
        .I2(b1[4]),
        .I3(\a1[5]_repN_1 ),
        .I4(b1[3]),
        .I5(a1[6]),
        .O(\m_lo[19]_i_56_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[19]_i_57 
       (.I0(b1[5]),
        .I1(\a1[3]_repN ),
        .I2(b1[4]),
        .I3(a1[4]),
        .I4(b1[3]),
        .I5(\a1[5]_repN_1 ),
        .O(\m_lo[19]_i_57_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[19]_i_58 
       (.I0(b1[5]),
        .I1(\a1[2]_repN_2 ),
        .I2(b1[4]),
        .I3(\a1[3]_repN ),
        .I4(b1[3]),
        .I5(a1[4]),
        .O(\m_lo[19]_i_58_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[19]_i_59 
       (.I0(\m_lo[19]_i_55_n_0 ),
        .I1(b1[4]),
        .I2(a1[7]),
        .I3(\m_lo[19]_i_70_n_0 ),
        .I4(a1[8]),
        .I5(b1[3]),
        .O(\m_lo[19]_i_59_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[19]_i_6 
       (.I0(\m_lo_reg[23]_i_12_n_5 ),
        .I1(\m_lo_reg[23]_i_11_n_5 ),
        .I2(\m_lo_reg[23]_i_10_n_5 ),
        .I3(\m_lo_reg[23]_i_11_n_4 ),
        .I4(\m_lo_reg[23]_i_10_n_4 ),
        .I5(\m_lo_reg[23]_i_12_n_4 ),
        .O(\m_lo[19]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[19]_i_60 
       (.I0(\m_lo[19]_i_56_n_0 ),
        .I1(b1[4]),
        .I2(a1[6]),
        .I3(\m_lo[19]_i_71_n_0 ),
        .I4(a1[7]),
        .I5(b1[3]),
        .O(\m_lo[19]_i_60_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[19]_i_61 
       (.I0(\m_lo[19]_i_57_n_0 ),
        .I1(b1[4]),
        .I2(\a1[5]_repN_1 ),
        .I3(\m_lo[19]_i_72_n_0 ),
        .I4(a1[6]),
        .I5(b1[3]),
        .O(\m_lo[19]_i_61_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[19]_i_62 
       (.I0(\m_lo[19]_i_58_n_0 ),
        .I1(b1[4]),
        .I2(a1[4]),
        .I3(\m_lo[19]_i_73_n_0 ),
        .I4(\a1[5]_repN_1 ),
        .I5(b1[3]),
        .O(\m_lo[19]_i_62_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[19]_i_63 
       (.I0(a1[13]),
        .I1(\b1[2]_repN_3 ),
        .O(\m_lo[19]_i_63_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[19]_i_64 
       (.I0(a1[12]),
        .I1(\b1[2]_repN_5 ),
        .O(\m_lo[19]_i_64_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[19]_i_65 
       (.I0(a1[11]),
        .I1(\b1[2]_repN_3 ),
        .O(\m_lo[19]_i_65_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[19]_i_66 
       (.I0(a1[10]),
        .I1(\b1[2]_repN_3 ),
        .O(\m_lo[19]_i_66_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[19]_i_67 
       (.I0(\a1[3]_repN ),
        .I1(\b1[8]_repN ),
        .O(\m_lo[19]_i_67_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[19]_i_68 
       (.I0(\a1[2]_repN_2 ),
        .I1(\b1[8]_repN ),
        .O(\m_lo[19]_i_68_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[19]_i_69 
       (.I0(\a1[3]_repN ),
        .I1(b1[6]),
        .O(\m_lo[19]_i_69_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[19]_i_7 
       (.I0(\m_lo_reg[23]_i_12_n_6 ),
        .I1(\m_lo_reg[23]_i_11_n_6 ),
        .I2(\m_lo_reg[23]_i_10_n_6 ),
        .I3(\m_lo_reg[23]_i_11_n_5 ),
        .I4(\m_lo_reg[23]_i_10_n_5 ),
        .I5(\m_lo_reg[23]_i_12_n_5 ),
        .O(\m_lo[19]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[19]_i_70 
       (.I0(a1[6]),
        .I1(b1[5]),
        .O(\m_lo[19]_i_70_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[19]_i_71 
       (.I0(\a1[5]_repN_1 ),
        .I1(b1[5]),
        .O(\m_lo[19]_i_71_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[19]_i_72 
       (.I0(a1[4]),
        .I1(b1[5]),
        .O(\m_lo[19]_i_72_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[19]_i_73 
       (.I0(\a1[3]_repN ),
        .I1(b1[5]),
        .O(\m_lo[19]_i_73_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[19]_i_8 
       (.I0(\m_lo_reg[23]_i_12_n_7 ),
        .I1(\m_lo_reg[23]_i_11_n_7 ),
        .I2(\m_lo_reg[23]_i_10_n_7 ),
        .I3(\m_lo_reg[23]_i_11_n_6 ),
        .I4(\m_lo_reg[23]_i_10_n_6 ),
        .I5(\m_lo_reg[23]_i_12_n_6 ),
        .O(\m_lo[19]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[19]_i_9 
       (.I0(\m_lo_reg[19]_i_12_n_4 ),
        .I1(\m_lo_reg[19]_i_11_n_4 ),
        .I2(\m_lo_reg[19]_i_10_n_4 ),
        .I3(\m_lo_reg[23]_i_11_n_7 ),
        .I4(\m_lo_reg[23]_i_10_n_7 ),
        .I5(\m_lo_reg[23]_i_12_n_7 ),
        .O(\m_lo[19]_i_9_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[23]_i_13 
       (.I0(\m_lo_reg[27]_i_37_n_5 ),
        .I1(\m_lo_reg[27]_i_38_n_5 ),
        .I2(\m_lo_reg[27]_i_39_n_5 ),
        .O(\m_lo[23]_i_13_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[23]_i_14 
       (.I0(\m_lo_reg[27]_i_37_n_6 ),
        .I1(\m_lo_reg[27]_i_38_n_6 ),
        .I2(\m_lo_reg[27]_i_39_n_6 ),
        .O(\m_lo[23]_i_14_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[23]_i_15 
       (.I0(\m_lo_reg[27]_i_37_n_7 ),
        .I1(\m_lo_reg[27]_i_38_n_7 ),
        .I2(\m_lo_reg[27]_i_39_n_7 ),
        .O(\m_lo[23]_i_15_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[23]_i_16 
       (.I0(\m_lo_reg[23]_i_37_n_4 ),
        .I1(\m_lo_reg[23]_i_38_n_4 ),
        .I2(\m_lo_reg[23]_i_39_n_4 ),
        .O(\m_lo[23]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[23]_i_17 
       (.I0(\m_lo_reg[27]_i_39_n_5 ),
        .I1(\m_lo_reg[27]_i_38_n_5 ),
        .I2(\m_lo_reg[27]_i_37_n_5 ),
        .I3(\m_lo_reg[27]_i_38_n_4 ),
        .I4(\m_lo_reg[27]_i_37_n_4 ),
        .I5(\m_lo_reg[27]_i_39_n_4 ),
        .O(\m_lo[23]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[23]_i_18 
       (.I0(\m_lo_reg[27]_i_39_n_6 ),
        .I1(\m_lo_reg[27]_i_38_n_6 ),
        .I2(\m_lo_reg[27]_i_37_n_6 ),
        .I3(\m_lo_reg[27]_i_38_n_5 ),
        .I4(\m_lo_reg[27]_i_37_n_5 ),
        .I5(\m_lo_reg[27]_i_39_n_5 ),
        .O(\m_lo[23]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[23]_i_19 
       (.I0(\m_lo_reg[27]_i_39_n_7 ),
        .I1(\m_lo_reg[27]_i_38_n_7 ),
        .I2(\m_lo_reg[27]_i_37_n_7 ),
        .I3(\m_lo_reg[27]_i_38_n_6 ),
        .I4(\m_lo_reg[27]_i_37_n_6 ),
        .I5(\m_lo_reg[27]_i_39_n_6 ),
        .O(\m_lo[23]_i_19_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[23]_i_2 
       (.I0(\m_lo_reg[27]_i_10_n_5 ),
        .I1(\m_lo_reg[27]_i_11_n_5 ),
        .I2(\m_lo_reg[27]_i_12_n_5 ),
        .O(\m_lo[23]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[23]_i_20 
       (.I0(\m_lo_reg[23]_i_39_n_4 ),
        .I1(\m_lo_reg[23]_i_38_n_4 ),
        .I2(\m_lo_reg[23]_i_37_n_4 ),
        .I3(\m_lo_reg[27]_i_38_n_7 ),
        .I4(\m_lo_reg[27]_i_37_n_7 ),
        .I5(\m_lo_reg[27]_i_39_n_7 ),
        .O(\m_lo[23]_i_20_n_0 ));
  LUT5 #(
    .INIT(32'hF8808080)) 
    \m_lo[23]_i_21 
       (.I0(b1[16]),
        .I1(\a1[2]_repN_5 ),
        .I2(\m_lo_reg[27]_i_40_n_5 ),
        .I3(b1[15]),
        .I4(\a1[3]_repN ),
        .O(\m_lo[23]_i_21_n_0 ));
  LUT5 #(
    .INIT(32'hF8808080)) 
    \m_lo[23]_i_22 
       (.I0(b1[16]),
        .I1(\a1[1]_repN_4 ),
        .I2(\m_lo_reg[27]_i_40_n_6 ),
        .I3(b1[15]),
        .I4(\a1[2]_repN_5 ),
        .O(\m_lo[23]_i_22_n_0 ));
  LUT5 #(
    .INIT(32'h87787878)) 
    \m_lo[23]_i_23 
       (.I0(b1[15]),
        .I1(\a1[2]_repN_5 ),
        .I2(\m_lo_reg[27]_i_40_n_6 ),
        .I3(\a1[1]_repN_4 ),
        .I4(b1[16]),
        .O(\m_lo[23]_i_23_n_0 ));
  LUT3 #(
    .INIT(8'h6A)) 
    \m_lo[23]_i_24 
       (.I0(\m_lo_reg[27]_i_40_n_7 ),
        .I1(a1[0]),
        .I2(b1[16]),
        .O(\m_lo[23]_i_24_n_0 ));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    \m_lo[23]_i_25 
       (.I0(\m_lo[23]_i_21_n_0 ),
        .I1(b1[16]),
        .I2(a1[3]),
        .I3(\m_lo_reg[27]_i_40_n_4 ),
        .I4(a1[4]),
        .I5(b1[15]),
        .O(\m_lo[23]_i_25_n_0 ));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    \m_lo[23]_i_26 
       (.I0(\m_lo[23]_i_22_n_0 ),
        .I1(b1[16]),
        .I2(a1[2]),
        .I3(\m_lo_reg[27]_i_40_n_5 ),
        .I4(a1[3]),
        .I5(b1[15]),
        .O(\m_lo[23]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'h9669C3C36969C3C3)) 
    \m_lo[23]_i_27 
       (.I0(\a1[1]_repN_4 ),
        .I1(\m_lo_reg[27]_i_40_n_6 ),
        .I2(\m_lo[23]_i_40_n_0 ),
        .I3(a1[0]),
        .I4(b1[16]),
        .I5(\m_lo_reg[27]_i_40_n_7 ),
        .O(\m_lo[23]_i_27_n_0 ));
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    \m_lo[23]_i_28 
       (.I0(\m_lo_reg[27]_i_40_n_7 ),
        .I1(a1[0]),
        .I2(b1[16]),
        .I3(b1[15]),
        .I4(a1[1]),
        .O(\m_lo[23]_i_28_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[23]_i_29 
       (.I0(b1[14]),
        .I1(a1[4]),
        .I2(b1[13]),
        .I3(\a1[5]_repN ),
        .I4(b1[12]),
        .I5(a1[6]),
        .O(\m_lo[23]_i_29_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[23]_i_3 
       (.I0(\m_lo_reg[27]_i_10_n_6 ),
        .I1(\m_lo_reg[27]_i_11_n_6 ),
        .I2(\m_lo_reg[27]_i_12_n_6 ),
        .O(\m_lo[23]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[23]_i_30 
       (.I0(b1[14]),
        .I1(\a1[3]_repN_2 ),
        .I2(b1[13]),
        .I3(a1[4]),
        .I4(b1[12]),
        .I5(\a1[5]_repN ),
        .O(\m_lo[23]_i_30_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[23]_i_31 
       (.I0(b1[14]),
        .I1(\a1[2]_repN_6 ),
        .I2(b1[13]),
        .I3(\a1[3]_repN_2 ),
        .I4(b1[12]),
        .I5(a1[4]),
        .O(\m_lo[23]_i_31_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[23]_i_32 
       (.I0(b1[14]),
        .I1(\a1[1]_repN_1 ),
        .I2(b1[13]),
        .I3(\a1[2]_repN_6 ),
        .I4(b1[12]),
        .I5(\a1[3]_repN_2 ),
        .O(\m_lo[23]_i_32_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[23]_i_33 
       (.I0(\m_lo[23]_i_29_n_0 ),
        .I1(b1[13]),
        .I2(a1[6]),
        .I3(\m_lo[23]_i_41_n_0 ),
        .I4(a1[7]),
        .I5(b1[12]),
        .O(\m_lo[23]_i_33_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[23]_i_34 
       (.I0(\m_lo[23]_i_30_n_0 ),
        .I1(b1[13]),
        .I2(\a1[5]_repN ),
        .I3(\m_lo[23]_i_42_n_0 ),
        .I4(a1[6]),
        .I5(b1[12]),
        .O(\m_lo[23]_i_34_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[23]_i_35 
       (.I0(\m_lo[23]_i_31_n_0 ),
        .I1(b1[13]),
        .I2(a1[4]),
        .I3(\m_lo[23]_i_43_n_0 ),
        .I4(\a1[5]_repN ),
        .I5(b1[12]),
        .O(\m_lo[23]_i_35_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[23]_i_36 
       (.I0(\m_lo[23]_i_32_n_0 ),
        .I1(b1[13]),
        .I2(\a1[3]_repN_2 ),
        .I3(\m_lo[23]_i_44_n_0 ),
        .I4(a1[4]),
        .I5(b1[12]),
        .O(\m_lo[23]_i_36_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[23]_i_4 
       (.I0(\m_lo_reg[27]_i_10_n_7 ),
        .I1(\m_lo_reg[27]_i_11_n_7 ),
        .I2(\m_lo_reg[27]_i_12_n_7 ),
        .O(\m_lo[23]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[23]_i_40 
       (.I0(\a1[2]_repN_4 ),
        .I1(b1[15]),
        .O(\m_lo[23]_i_40_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[23]_i_41 
       (.I0(\a1[5]_repN ),
        .I1(b1[14]),
        .O(\m_lo[23]_i_41_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[23]_i_42 
       (.I0(a1[4]),
        .I1(b1[14]),
        .O(\m_lo[23]_i_42_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[23]_i_43 
       (.I0(\a1[3]_repN_2 ),
        .I1(b1[14]),
        .O(\m_lo[23]_i_43_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[23]_i_44 
       (.I0(\a1[2]_repN_6 ),
        .I1(b1[14]),
        .O(\m_lo[23]_i_44_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[23]_i_45 
       (.I0(\b1[11]_repN_1 ),
        .I1(\a1[3]_repN ),
        .I2(\b1[10]_repN_1 ),
        .I3(a1[4]),
        .I4(b1[9]),
        .I5(\a1[5]_repN ),
        .O(\m_lo[23]_i_45_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[23]_i_46 
       (.I0(\b1[11]_repN ),
        .I1(\a1[2]_repN_2 ),
        .I2(\b1[10]_repN ),
        .I3(\a1[3]_repN ),
        .I4(b1[9]),
        .I5(a1[4]),
        .O(\m_lo[23]_i_46_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[23]_i_47 
       (.I0(\b1[11]_repN_1 ),
        .I1(\a1[1]_repN_4 ),
        .I2(\b1[10]_repN_1 ),
        .I3(\a1[2]_repN_5 ),
        .I4(b1[9]),
        .I5(\a1[3]_repN ),
        .O(\m_lo[23]_i_47_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \m_lo[23]_i_48 
       (.I0(\b1[10]_repN ),
        .I1(\a1[2]_repN_2 ),
        .I2(\b1[11]_repN ),
        .I3(\a1[1]_repN ),
        .I4(\a1[3]_repN ),
        .I5(b1[9]),
        .O(\m_lo[23]_i_48_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[23]_i_49 
       (.I0(\m_lo[23]_i_45_n_0 ),
        .I1(\b1[10]_repN ),
        .I2(\a1[5]_repN_1 ),
        .I3(\m_lo[23]_i_69_n_0 ),
        .I4(a1[6]),
        .I5(b1[9]),
        .O(\m_lo[23]_i_49_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[23]_i_5 
       (.I0(\m_lo_reg[23]_i_10_n_4 ),
        .I1(\m_lo_reg[23]_i_11_n_4 ),
        .I2(\m_lo_reg[23]_i_12_n_4 ),
        .O(\m_lo[23]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[23]_i_50 
       (.I0(\m_lo[23]_i_46_n_0 ),
        .I1(\b1[10]_repN ),
        .I2(a1[4]),
        .I3(\m_lo[23]_i_70_n_0 ),
        .I4(\a1[5]_repN_1 ),
        .I5(b1[9]),
        .O(\m_lo[23]_i_50_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[23]_i_51 
       (.I0(\m_lo[23]_i_47_n_0 ),
        .I1(\b1[10]_repN ),
        .I2(\a1[3]_repN ),
        .I3(\m_lo[23]_i_71_n_0 ),
        .I4(a1[4]),
        .I5(b1[9]),
        .O(\m_lo[23]_i_51_n_0 ));
  LUT6 #(
    .INIT(64'h99C369C399339933)) 
    \m_lo[23]_i_52 
       (.I0(\a1[2]_repN_2 ),
        .I1(\m_lo[23]_i_72_n_0 ),
        .I2(\a1[1]_repN_2 ),
        .I3(\b1[10]_repN ),
        .I4(a1[0]),
        .I5(\b1[11]_repN ),
        .O(\m_lo[23]_i_52_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[23]_i_53 
       (.I0(\b1[8]_repN ),
        .I1(a1[6]),
        .I2(b1[7]),
        .I3(a1[7]),
        .I4(b1[6]),
        .I5(a1[8]),
        .O(\m_lo[23]_i_53_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[23]_i_54 
       (.I0(\b1[8]_repN ),
        .I1(\a1[5]_repN_1 ),
        .I2(b1[7]),
        .I3(a1[6]),
        .I4(b1[6]),
        .I5(a1[7]),
        .O(\m_lo[23]_i_54_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[23]_i_55 
       (.I0(\b1[8]_repN ),
        .I1(a1[4]),
        .I2(b1[7]),
        .I3(\a1[5]_repN_1 ),
        .I4(b1[6]),
        .I5(a1[6]),
        .O(\m_lo[23]_i_55_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[23]_i_56 
       (.I0(\b1[8]_repN ),
        .I1(\a1[3]_repN ),
        .I2(b1[7]),
        .I3(a1[4]),
        .I4(b1[6]),
        .I5(\a1[5]_repN_1 ),
        .O(\m_lo[23]_i_56_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[23]_i_57 
       (.I0(\m_lo[23]_i_53_n_0 ),
        .I1(b1[7]),
        .I2(a1[8]),
        .I3(\m_lo[23]_i_73_n_0 ),
        .I4(a1[9]),
        .I5(b1[6]),
        .O(\m_lo[23]_i_57_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[23]_i_58 
       (.I0(\m_lo[23]_i_54_n_0 ),
        .I1(b1[7]),
        .I2(a1[7]),
        .I3(\m_lo[23]_i_74_n_0 ),
        .I4(a1[8]),
        .I5(b1[6]),
        .O(\m_lo[23]_i_58_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[23]_i_59 
       (.I0(\m_lo[23]_i_55_n_0 ),
        .I1(b1[7]),
        .I2(a1[6]),
        .I3(\m_lo[23]_i_75_n_0 ),
        .I4(a1[7]),
        .I5(b1[6]),
        .O(\m_lo[23]_i_59_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[23]_i_6 
       (.I0(\m_lo_reg[27]_i_12_n_5 ),
        .I1(\m_lo_reg[27]_i_11_n_5 ),
        .I2(\m_lo_reg[27]_i_10_n_5 ),
        .I3(\m_lo_reg[27]_i_11_n_4 ),
        .I4(\m_lo_reg[27]_i_10_n_4 ),
        .I5(\m_lo_reg[27]_i_12_n_4 ),
        .O(\m_lo[23]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[23]_i_60 
       (.I0(\m_lo[23]_i_56_n_0 ),
        .I1(b1[7]),
        .I2(\a1[5]_repN_1 ),
        .I3(\m_lo[23]_i_76_n_0 ),
        .I4(a1[6]),
        .I5(b1[6]),
        .O(\m_lo[23]_i_60_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[23]_i_61 
       (.I0(b1[5]),
        .I1(a1[9]),
        .I2(b1[4]),
        .I3(a1[10]),
        .I4(b1[3]),
        .I5(a1[11]),
        .O(\m_lo[23]_i_61_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[23]_i_62 
       (.I0(b1[5]),
        .I1(a1[8]),
        .I2(\b1[4]_repN ),
        .I3(a1[9]),
        .I4(b1[3]),
        .I5(a1[10]),
        .O(\m_lo[23]_i_62_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[23]_i_63 
       (.I0(b1[5]),
        .I1(a1[7]),
        .I2(b1[4]),
        .I3(a1[8]),
        .I4(b1[3]),
        .I5(a1[9]),
        .O(\m_lo[23]_i_63_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[23]_i_64 
       (.I0(b1[5]),
        .I1(a1[6]),
        .I2(b1[4]),
        .I3(a1[7]),
        .I4(b1[3]),
        .I5(a1[8]),
        .O(\m_lo[23]_i_64_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[23]_i_65 
       (.I0(\m_lo[23]_i_61_n_0 ),
        .I1(b1[4]),
        .I2(a1[11]),
        .I3(\m_lo[23]_i_77_n_0 ),
        .I4(a1[12]),
        .I5(b1[3]),
        .O(\m_lo[23]_i_65_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[23]_i_66 
       (.I0(\m_lo[23]_i_62_n_0 ),
        .I1(b1[4]),
        .I2(a1[10]),
        .I3(\m_lo[23]_i_78_n_0 ),
        .I4(a1[11]),
        .I5(b1[3]),
        .O(\m_lo[23]_i_66_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[23]_i_67 
       (.I0(\m_lo[23]_i_63_n_0 ),
        .I1(b1[4]),
        .I2(a1[9]),
        .I3(\m_lo[23]_i_79_n_0 ),
        .I4(a1[10]),
        .I5(b1[3]),
        .O(\m_lo[23]_i_67_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[23]_i_68 
       (.I0(\m_lo[23]_i_64_n_0 ),
        .I1(b1[4]),
        .I2(a1[8]),
        .I3(\m_lo[23]_i_80_n_0 ),
        .I4(a1[9]),
        .I5(b1[3]),
        .O(\m_lo[23]_i_68_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[23]_i_69 
       (.I0(a1[4]),
        .I1(\b1[11]_repN_1 ),
        .O(\m_lo[23]_i_69_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[23]_i_7 
       (.I0(\m_lo_reg[27]_i_12_n_6 ),
        .I1(\m_lo_reg[27]_i_11_n_6 ),
        .I2(\m_lo_reg[27]_i_10_n_6 ),
        .I3(\m_lo_reg[27]_i_11_n_5 ),
        .I4(\m_lo_reg[27]_i_10_n_5 ),
        .I5(\m_lo_reg[27]_i_12_n_5 ),
        .O(\m_lo[23]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[23]_i_70 
       (.I0(\a1[3]_repN_1 ),
        .I1(\b1[11]_repN_2 ),
        .O(\m_lo[23]_i_70_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[23]_i_71 
       (.I0(\a1[2]_repN_3 ),
        .I1(\b1[11]_repN ),
        .O(\m_lo[23]_i_71_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[23]_i_72 
       (.I0(\a1[3]_repN ),
        .I1(b1[9]),
        .O(\m_lo[23]_i_72_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[23]_i_73 
       (.I0(a1[7]),
        .I1(\b1[8]_repN ),
        .O(\m_lo[23]_i_73_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[23]_i_74 
       (.I0(a1[6]),
        .I1(\b1[8]_repN ),
        .O(\m_lo[23]_i_74_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[23]_i_75 
       (.I0(\a1[5]_repN_2 ),
        .I1(\b1[8]_repN ),
        .O(\m_lo[23]_i_75_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[23]_i_76 
       (.I0(a1[4]),
        .I1(\b1[8]_repN ),
        .O(\m_lo[23]_i_76_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[23]_i_77 
       (.I0(a1[10]),
        .I1(b1[5]),
        .O(\m_lo[23]_i_77_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[23]_i_78 
       (.I0(a1[9]),
        .I1(b1[5]),
        .O(\m_lo[23]_i_78_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[23]_i_79 
       (.I0(a1[8]),
        .I1(b1[5]),
        .O(\m_lo[23]_i_79_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[23]_i_8 
       (.I0(\m_lo_reg[27]_i_12_n_7 ),
        .I1(\m_lo_reg[27]_i_11_n_7 ),
        .I2(\m_lo_reg[27]_i_10_n_7 ),
        .I3(\m_lo_reg[27]_i_11_n_6 ),
        .I4(\m_lo_reg[27]_i_10_n_6 ),
        .I5(\m_lo_reg[27]_i_12_n_6 ),
        .O(\m_lo[23]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[23]_i_80 
       (.I0(a1[7]),
        .I1(b1[5]),
        .O(\m_lo[23]_i_80_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[23]_i_9 
       (.I0(\m_lo_reg[23]_i_12_n_4 ),
        .I1(\m_lo_reg[23]_i_11_n_4 ),
        .I2(\m_lo_reg[23]_i_10_n_4 ),
        .I3(\m_lo_reg[27]_i_11_n_7 ),
        .I4(\m_lo_reg[27]_i_10_n_7 ),
        .I5(\m_lo_reg[27]_i_12_n_7 ),
        .O(\m_lo[23]_i_9_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[27]_i_13 
       (.I0(\m_lo_reg[31]_i_37_n_5 ),
        .I1(\m_lo_reg[31]_i_38_n_5 ),
        .I2(\m_lo_reg[31]_i_39_n_5 ),
        .O(\m_lo[27]_i_13_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[27]_i_14 
       (.I0(\m_lo_reg[31]_i_37_n_6 ),
        .I1(\m_lo_reg[31]_i_38_n_6 ),
        .I2(\m_lo_reg[31]_i_39_n_6 ),
        .O(\m_lo[27]_i_14_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[27]_i_15 
       (.I0(\m_lo_reg[31]_i_37_n_7 ),
        .I1(\m_lo_reg[31]_i_38_n_7 ),
        .I2(\m_lo_reg[31]_i_39_n_7 ),
        .O(\m_lo[27]_i_15_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[27]_i_16 
       (.I0(\m_lo_reg[27]_i_37_n_4 ),
        .I1(\m_lo_reg[27]_i_38_n_4 ),
        .I2(\m_lo_reg[27]_i_39_n_4 ),
        .O(\m_lo[27]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[27]_i_17 
       (.I0(\m_lo_reg[31]_i_39_n_5 ),
        .I1(\m_lo_reg[31]_i_38_n_5 ),
        .I2(\m_lo_reg[31]_i_37_n_5 ),
        .I3(\m_lo_reg[31]_i_38_n_4 ),
        .I4(\m_lo_reg[31]_i_37_n_4 ),
        .I5(\m_lo_reg[31]_i_39_n_4 ),
        .O(\m_lo[27]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[27]_i_18 
       (.I0(\m_lo_reg[31]_i_39_n_6 ),
        .I1(\m_lo_reg[31]_i_38_n_6 ),
        .I2(\m_lo_reg[31]_i_37_n_6 ),
        .I3(\m_lo_reg[31]_i_38_n_5 ),
        .I4(\m_lo_reg[31]_i_37_n_5 ),
        .I5(\m_lo_reg[31]_i_39_n_5 ),
        .O(\m_lo[27]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[27]_i_19 
       (.I0(\m_lo_reg[31]_i_39_n_7 ),
        .I1(\m_lo_reg[31]_i_38_n_7 ),
        .I2(\m_lo_reg[31]_i_37_n_7 ),
        .I3(\m_lo_reg[31]_i_38_n_6 ),
        .I4(\m_lo_reg[31]_i_37_n_6 ),
        .I5(\m_lo_reg[31]_i_39_n_6 ),
        .O(\m_lo[27]_i_19_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[27]_i_2 
       (.I0(\m_lo_reg[31]_i_10_n_5 ),
        .I1(\m_lo_reg[31]_i_11_n_5 ),
        .I2(\m_lo_reg[31]_i_12_n_5 ),
        .O(\m_lo[27]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[27]_i_20 
       (.I0(\m_lo_reg[27]_i_39_n_4 ),
        .I1(\m_lo_reg[27]_i_38_n_4 ),
        .I2(\m_lo_reg[27]_i_37_n_4 ),
        .I3(\m_lo_reg[31]_i_38_n_7 ),
        .I4(\m_lo_reg[31]_i_37_n_7 ),
        .I5(\m_lo_reg[31]_i_39_n_7 ),
        .O(\m_lo[27]_i_20_n_0 ));
  LUT5 #(
    .INIT(32'hF8808080)) 
    \m_lo[27]_i_21 
       (.I0(b1[16]),
        .I1(a1[6]),
        .I2(\m_lo_reg[31]_i_40_n_5 ),
        .I3(b1[15]),
        .I4(a1[7]),
        .O(\m_lo[27]_i_21_n_0 ));
  LUT5 #(
    .INIT(32'hF8808080)) 
    \m_lo[27]_i_22 
       (.I0(b1[16]),
        .I1(\a1[5]_repN ),
        .I2(\m_lo_reg[31]_i_40_n_6 ),
        .I3(b1[15]),
        .I4(a1[6]),
        .O(\m_lo[27]_i_22_n_0 ));
  LUT5 #(
    .INIT(32'hF8808080)) 
    \m_lo[27]_i_23 
       (.I0(b1[16]),
        .I1(a1[4]),
        .I2(\m_lo_reg[31]_i_40_n_7 ),
        .I3(b1[15]),
        .I4(\a1[5]_repN ),
        .O(\m_lo[27]_i_23_n_0 ));
  LUT5 #(
    .INIT(32'hF8808080)) 
    \m_lo[27]_i_24 
       (.I0(b1[16]),
        .I1(\a1[3]_repN ),
        .I2(\m_lo_reg[27]_i_40_n_4 ),
        .I3(b1[15]),
        .I4(a1[4]),
        .O(\m_lo[27]_i_24_n_0 ));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    \m_lo[27]_i_25 
       (.I0(\m_lo[27]_i_21_n_0 ),
        .I1(b1[16]),
        .I2(a1[7]),
        .I3(\m_lo_reg[31]_i_40_n_4 ),
        .I4(a1[8]),
        .I5(b1[15]),
        .O(\m_lo[27]_i_25_n_0 ));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    \m_lo[27]_i_26 
       (.I0(\m_lo[27]_i_22_n_0 ),
        .I1(b1[16]),
        .I2(a1[6]),
        .I3(\m_lo_reg[31]_i_40_n_5 ),
        .I4(a1[7]),
        .I5(b1[15]),
        .O(\m_lo[27]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    \m_lo[27]_i_27 
       (.I0(\m_lo[27]_i_23_n_0 ),
        .I1(b1[16]),
        .I2(a1[5]),
        .I3(\m_lo_reg[31]_i_40_n_6 ),
        .I4(a1[6]),
        .I5(b1[15]),
        .O(\m_lo[27]_i_27_n_0 ));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    \m_lo[27]_i_28 
       (.I0(\m_lo[27]_i_24_n_0 ),
        .I1(b1[16]),
        .I2(a1[4]),
        .I3(\m_lo_reg[31]_i_40_n_7 ),
        .I4(a1[5]),
        .I5(b1[15]),
        .O(\m_lo[27]_i_28_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[27]_i_29 
       (.I0(b1[14]),
        .I1(a1[8]),
        .I2(b1[13]),
        .I3(a1[9]),
        .I4(b1[12]),
        .I5(a1[10]),
        .O(\m_lo[27]_i_29_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[27]_i_3 
       (.I0(\m_lo_reg[31]_i_10_n_6 ),
        .I1(\m_lo_reg[31]_i_11_n_6 ),
        .I2(\m_lo_reg[31]_i_12_n_6 ),
        .O(\m_lo[27]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[27]_i_30 
       (.I0(b1[14]),
        .I1(a1[7]),
        .I2(b1[13]),
        .I3(a1[8]),
        .I4(b1[12]),
        .I5(a1[9]),
        .O(\m_lo[27]_i_30_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[27]_i_31 
       (.I0(b1[14]),
        .I1(a1[6]),
        .I2(b1[13]),
        .I3(a1[7]),
        .I4(b1[12]),
        .I5(a1[8]),
        .O(\m_lo[27]_i_31_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[27]_i_32 
       (.I0(b1[14]),
        .I1(\a1[5]_repN ),
        .I2(b1[13]),
        .I3(a1[6]),
        .I4(b1[12]),
        .I5(a1[7]),
        .O(\m_lo[27]_i_32_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[27]_i_33 
       (.I0(\m_lo[27]_i_29_n_0 ),
        .I1(b1[13]),
        .I2(a1[10]),
        .I3(\m_lo[27]_i_41_n_0 ),
        .I4(a1[11]),
        .I5(b1[12]),
        .O(\m_lo[27]_i_33_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[27]_i_34 
       (.I0(\m_lo[27]_i_30_n_0 ),
        .I1(b1[13]),
        .I2(a1[9]),
        .I3(\m_lo[27]_i_42_n_0 ),
        .I4(a1[10]),
        .I5(b1[12]),
        .O(\m_lo[27]_i_34_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[27]_i_35 
       (.I0(\m_lo[27]_i_31_n_0 ),
        .I1(b1[13]),
        .I2(a1[8]),
        .I3(\m_lo[27]_i_43_n_0 ),
        .I4(a1[9]),
        .I5(b1[12]),
        .O(\m_lo[27]_i_35_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[27]_i_36 
       (.I0(\m_lo[27]_i_32_n_0 ),
        .I1(b1[13]),
        .I2(a1[7]),
        .I3(\m_lo[27]_i_44_n_0 ),
        .I4(a1[8]),
        .I5(b1[12]),
        .O(\m_lo[27]_i_36_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[27]_i_4 
       (.I0(\m_lo_reg[31]_i_10_n_7 ),
        .I1(\m_lo_reg[31]_i_11_n_7 ),
        .I2(\m_lo_reg[31]_i_12_n_7 ),
        .O(\m_lo[27]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[27]_i_41 
       (.I0(a1[9]),
        .I1(b1[14]),
        .O(\m_lo[27]_i_41_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[27]_i_42 
       (.I0(a1[8]),
        .I1(b1[14]),
        .O(\m_lo[27]_i_42_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[27]_i_43 
       (.I0(a1[7]),
        .I1(b1[14]),
        .O(\m_lo[27]_i_43_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[27]_i_44 
       (.I0(a1[6]),
        .I1(b1[14]),
        .O(\m_lo[27]_i_44_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[27]_i_45 
       (.I0(\b1[11]_repN_1 ),
        .I1(a1[7]),
        .I2(\b1[10]_repN_1 ),
        .I3(a1[8]),
        .I4(b1[9]),
        .I5(a1[9]),
        .O(\m_lo[27]_i_45_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[27]_i_46 
       (.I0(\b1[11]_repN ),
        .I1(a1[6]),
        .I2(\b1[10]_repN ),
        .I3(a1[7]),
        .I4(b1[9]),
        .I5(a1[8]),
        .O(\m_lo[27]_i_46_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[27]_i_47 
       (.I0(\b1[11]_repN ),
        .I1(\a1[5]_repN_1 ),
        .I2(\b1[10]_repN ),
        .I3(a1[6]),
        .I4(b1[9]),
        .I5(a1[7]),
        .O(\m_lo[27]_i_47_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[27]_i_48 
       (.I0(\b1[11]_repN ),
        .I1(a1[4]),
        .I2(\b1[10]_repN ),
        .I3(\a1[5]_repN_1 ),
        .I4(b1[9]),
        .I5(a1[6]),
        .O(\m_lo[27]_i_48_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[27]_i_49 
       (.I0(\m_lo[27]_i_45_n_0 ),
        .I1(\b1[10]_repN ),
        .I2(a1[9]),
        .I3(\m_lo[27]_i_77_n_0 ),
        .I4(a1[10]),
        .I5(b1[9]),
        .O(\m_lo[27]_i_49_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[27]_i_5 
       (.I0(\m_lo_reg[27]_i_10_n_4 ),
        .I1(\m_lo_reg[27]_i_11_n_4 ),
        .I2(\m_lo_reg[27]_i_12_n_4 ),
        .O(\m_lo[27]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[27]_i_50 
       (.I0(\m_lo[27]_i_46_n_0 ),
        .I1(\b1[10]_repN ),
        .I2(a1[8]),
        .I3(\m_lo[27]_i_78_n_0 ),
        .I4(a1[9]),
        .I5(b1[9]),
        .O(\m_lo[27]_i_50_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[27]_i_51 
       (.I0(\m_lo[27]_i_47_n_0 ),
        .I1(\b1[10]_repN ),
        .I2(a1[7]),
        .I3(\m_lo[27]_i_79_n_0 ),
        .I4(a1[8]),
        .I5(b1[9]),
        .O(\m_lo[27]_i_51_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[27]_i_52 
       (.I0(\m_lo[27]_i_48_n_0 ),
        .I1(\b1[10]_repN ),
        .I2(a1[6]),
        .I3(\m_lo[27]_i_80_n_0 ),
        .I4(a1[7]),
        .I5(b1[9]),
        .O(\m_lo[27]_i_52_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[27]_i_53 
       (.I0(\b1[8]_repN ),
        .I1(a1[10]),
        .I2(b1[7]),
        .I3(a1[11]),
        .I4(b1[6]),
        .I5(a1[12]),
        .O(\m_lo[27]_i_53_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[27]_i_54 
       (.I0(\b1[8]_repN ),
        .I1(a1[9]),
        .I2(b1[7]),
        .I3(a1[10]),
        .I4(b1[6]),
        .I5(a1[11]),
        .O(\m_lo[27]_i_54_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[27]_i_55 
       (.I0(\b1[8]_repN ),
        .I1(a1[8]),
        .I2(b1[7]),
        .I3(a1[9]),
        .I4(b1[6]),
        .I5(a1[10]),
        .O(\m_lo[27]_i_55_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[27]_i_56 
       (.I0(\b1[8]_repN ),
        .I1(a1[7]),
        .I2(b1[7]),
        .I3(a1[8]),
        .I4(b1[6]),
        .I5(a1[9]),
        .O(\m_lo[27]_i_56_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[27]_i_57 
       (.I0(\m_lo[27]_i_53_n_0 ),
        .I1(b1[7]),
        .I2(a1[12]),
        .I3(\m_lo[27]_i_81_n_0 ),
        .I4(a1[13]),
        .I5(b1[6]),
        .O(\m_lo[27]_i_57_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[27]_i_58 
       (.I0(\m_lo[27]_i_54_n_0 ),
        .I1(b1[7]),
        .I2(a1[11]),
        .I3(\m_lo[27]_i_82_n_0 ),
        .I4(a1[12]),
        .I5(b1[6]),
        .O(\m_lo[27]_i_58_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[27]_i_59 
       (.I0(\m_lo[27]_i_55_n_0 ),
        .I1(b1[7]),
        .I2(a1[10]),
        .I3(\m_lo[27]_i_83_n_0 ),
        .I4(a1[11]),
        .I5(b1[6]),
        .O(\m_lo[27]_i_59_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[27]_i_6 
       (.I0(\m_lo_reg[31]_i_12_n_5 ),
        .I1(\m_lo_reg[31]_i_11_n_5 ),
        .I2(\m_lo_reg[31]_i_10_n_5 ),
        .I3(\m_lo_reg[31]_i_11_n_4 ),
        .I4(\m_lo_reg[31]_i_10_n_4 ),
        .I5(\m_lo_reg[31]_i_12_n_4 ),
        .O(\m_lo[27]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[27]_i_60 
       (.I0(\m_lo[27]_i_56_n_0 ),
        .I1(b1[7]),
        .I2(a1[9]),
        .I3(\m_lo[27]_i_84_n_0 ),
        .I4(a1[10]),
        .I5(b1[6]),
        .O(\m_lo[27]_i_60_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[27]_i_61 
       (.I0(b1[5]),
        .I1(a1[13]),
        .I2(b1[4]),
        .I3(a1[14]),
        .I4(b1[3]),
        .I5(a1[15]),
        .O(\m_lo[27]_i_61_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[27]_i_62 
       (.I0(b1[5]),
        .I1(a1[12]),
        .I2(b1[4]),
        .I3(a1[13]),
        .I4(b1[3]),
        .I5(a1[14]),
        .O(\m_lo[27]_i_62_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[27]_i_63 
       (.I0(b1[5]),
        .I1(a1[11]),
        .I2(b1[4]),
        .I3(a1[12]),
        .I4(b1[3]),
        .I5(a1[13]),
        .O(\m_lo[27]_i_63_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[27]_i_64 
       (.I0(b1[5]),
        .I1(a1[10]),
        .I2(\b1[4]_repN ),
        .I3(a1[11]),
        .I4(b1[3]),
        .I5(a1[12]),
        .O(\m_lo[27]_i_64_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[27]_i_65 
       (.I0(\m_lo[27]_i_61_n_0 ),
        .I1(b1[4]),
        .I2(a1[15]),
        .I3(\m_lo[27]_i_85_n_0 ),
        .I4(a1[16]),
        .I5(b1[3]),
        .O(\m_lo[27]_i_65_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[27]_i_66 
       (.I0(\m_lo[27]_i_62_n_0 ),
        .I1(b1[4]),
        .I2(a1[14]),
        .I3(\m_lo[27]_i_86_n_0 ),
        .I4(a1[15]),
        .I5(b1[3]),
        .O(\m_lo[27]_i_66_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[27]_i_67 
       (.I0(\m_lo[27]_i_63_n_0 ),
        .I1(b1[4]),
        .I2(a1[13]),
        .I3(\m_lo[27]_i_87_n_0 ),
        .I4(a1[14]),
        .I5(b1[3]),
        .O(\m_lo[27]_i_67_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[27]_i_68 
       (.I0(\m_lo[27]_i_64_n_0 ),
        .I1(b1[4]),
        .I2(a1[12]),
        .I3(\m_lo[27]_i_88_n_0 ),
        .I4(a1[13]),
        .I5(b1[3]),
        .O(\m_lo[27]_i_68_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[27]_i_69 
       (.I0(\b1[2]_repN_3 ),
        .I1(a1[16]),
        .I2(\b1[1]_repN ),
        .I3(a1[17]),
        .I4(b1[0]),
        .I5(a1[18]),
        .O(\m_lo[27]_i_69_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[27]_i_7 
       (.I0(\m_lo_reg[31]_i_12_n_6 ),
        .I1(\m_lo_reg[31]_i_11_n_6 ),
        .I2(\m_lo_reg[31]_i_10_n_6 ),
        .I3(\m_lo_reg[31]_i_11_n_5 ),
        .I4(\m_lo_reg[31]_i_10_n_5 ),
        .I5(\m_lo_reg[31]_i_12_n_5 ),
        .O(\m_lo[27]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[27]_i_70 
       (.I0(\b1[2]_repN_3 ),
        .I1(a1[15]),
        .I2(\b1[1]_repN ),
        .I3(a1[16]),
        .I4(b1[0]),
        .I5(a1[17]),
        .O(\m_lo[27]_i_70_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[27]_i_71 
       (.I0(\b1[2]_repN_3 ),
        .I1(a1[14]),
        .I2(\b1[1]_repN ),
        .I3(a1[15]),
        .I4(b1[0]),
        .I5(a1[16]),
        .O(\m_lo[27]_i_71_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[27]_i_72 
       (.I0(\b1[2]_repN_3 ),
        .I1(a1[13]),
        .I2(\b1[1]_repN ),
        .I3(a1[14]),
        .I4(b1[0]),
        .I5(a1[15]),
        .O(\m_lo[27]_i_72_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[27]_i_73 
       (.I0(\m_lo[27]_i_69_n_0 ),
        .I1(\b1[1]_repN ),
        .I2(a1[18]),
        .I3(\m_lo[27]_i_89_n_0 ),
        .I4(a1[19]),
        .I5(b1[0]),
        .O(\m_lo[27]_i_73_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[27]_i_74 
       (.I0(\m_lo[27]_i_70_n_0 ),
        .I1(\b1[1]_repN ),
        .I2(a1[17]),
        .I3(\m_lo[27]_i_90_n_0 ),
        .I4(a1[18]),
        .I5(b1[0]),
        .O(\m_lo[27]_i_74_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[27]_i_75 
       (.I0(\m_lo[27]_i_71_n_0 ),
        .I1(\b1[1]_repN ),
        .I2(a1[16]),
        .I3(\m_lo[27]_i_91_n_0 ),
        .I4(a1[17]),
        .I5(b1[0]),
        .O(\m_lo[27]_i_75_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[27]_i_76 
       (.I0(\m_lo[27]_i_72_n_0 ),
        .I1(\b1[1]_repN ),
        .I2(a1[15]),
        .I3(\m_lo[27]_i_92_n_0 ),
        .I4(a1[16]),
        .I5(b1[0]),
        .O(\m_lo[27]_i_76_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[27]_i_77 
       (.I0(a1[8]),
        .I1(\b1[11]_repN_3 ),
        .O(\m_lo[27]_i_77_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[27]_i_78 
       (.I0(a1[7]),
        .I1(\b1[11]_repN_1 ),
        .O(\m_lo[27]_i_78_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[27]_i_79 
       (.I0(a1[6]),
        .I1(\b1[11]_repN_2 ),
        .O(\m_lo[27]_i_79_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[27]_i_8 
       (.I0(\m_lo_reg[31]_i_12_n_7 ),
        .I1(\m_lo_reg[31]_i_11_n_7 ),
        .I2(\m_lo_reg[31]_i_10_n_7 ),
        .I3(\m_lo_reg[31]_i_11_n_6 ),
        .I4(\m_lo_reg[31]_i_10_n_6 ),
        .I5(\m_lo_reg[31]_i_12_n_6 ),
        .O(\m_lo[27]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[27]_i_80 
       (.I0(\a1[5]_repN ),
        .I1(\b1[11]_repN_1 ),
        .O(\m_lo[27]_i_80_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[27]_i_81 
       (.I0(a1[11]),
        .I1(\b1[8]_repN ),
        .O(\m_lo[27]_i_81_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[27]_i_82 
       (.I0(a1[10]),
        .I1(\b1[8]_repN ),
        .O(\m_lo[27]_i_82_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[27]_i_83 
       (.I0(a1[9]),
        .I1(\b1[8]_repN ),
        .O(\m_lo[27]_i_83_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[27]_i_84 
       (.I0(a1[8]),
        .I1(b1[8]),
        .O(\m_lo[27]_i_84_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[27]_i_85 
       (.I0(a1[14]),
        .I1(b1[5]),
        .O(\m_lo[27]_i_85_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[27]_i_86 
       (.I0(a1[13]),
        .I1(b1[5]),
        .O(\m_lo[27]_i_86_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[27]_i_87 
       (.I0(a1[12]),
        .I1(b1[5]),
        .O(\m_lo[27]_i_87_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[27]_i_88 
       (.I0(a1[11]),
        .I1(b1[5]),
        .O(\m_lo[27]_i_88_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[27]_i_89 
       (.I0(a1[17]),
        .I1(\b1[2]_repN_4 ),
        .O(\m_lo[27]_i_89_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[27]_i_9 
       (.I0(\m_lo_reg[27]_i_12_n_4 ),
        .I1(\m_lo_reg[27]_i_11_n_4 ),
        .I2(\m_lo_reg[27]_i_10_n_4 ),
        .I3(\m_lo_reg[31]_i_11_n_7 ),
        .I4(\m_lo_reg[31]_i_10_n_7 ),
        .I5(\m_lo_reg[31]_i_12_n_7 ),
        .O(\m_lo[27]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[27]_i_90 
       (.I0(a1[16]),
        .I1(\b1[2]_repN_4 ),
        .O(\m_lo[27]_i_90_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[27]_i_91 
       (.I0(a1[15]),
        .I1(\b1[2]_repN_3 ),
        .O(\m_lo[27]_i_91_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[27]_i_92 
       (.I0(a1[14]),
        .I1(\b1[2]_repN_3 ),
        .O(\m_lo[27]_i_92_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[31]_i_13 
       (.I0(\m_lo_reg[35]_i_37_n_5 ),
        .I1(\m_lo_reg[35]_i_38_n_5 ),
        .I2(\m_lo_reg[35]_i_39_n_5 ),
        .O(\m_lo[31]_i_13_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[31]_i_14 
       (.I0(\m_lo_reg[35]_i_37_n_6 ),
        .I1(\m_lo_reg[35]_i_38_n_6 ),
        .I2(\m_lo_reg[35]_i_39_n_6 ),
        .O(\m_lo[31]_i_14_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[31]_i_15 
       (.I0(\m_lo_reg[35]_i_37_n_7 ),
        .I1(\m_lo_reg[35]_i_38_n_7 ),
        .I2(\m_lo_reg[35]_i_39_n_7 ),
        .O(\m_lo[31]_i_15_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[31]_i_16 
       (.I0(\m_lo_reg[31]_i_37_n_4 ),
        .I1(\m_lo_reg[31]_i_38_n_4 ),
        .I2(\m_lo_reg[31]_i_39_n_4 ),
        .O(\m_lo[31]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[31]_i_17 
       (.I0(\m_lo_reg[35]_i_39_n_5 ),
        .I1(\m_lo_reg[35]_i_38_n_5 ),
        .I2(\m_lo_reg[35]_i_37_n_5 ),
        .I3(\m_lo_reg[35]_i_38_n_4 ),
        .I4(\m_lo_reg[35]_i_37_n_4 ),
        .I5(\m_lo_reg[35]_i_39_n_4 ),
        .O(\m_lo[31]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[31]_i_18 
       (.I0(\m_lo_reg[35]_i_39_n_6 ),
        .I1(\m_lo_reg[35]_i_38_n_6 ),
        .I2(\m_lo_reg[35]_i_37_n_6 ),
        .I3(\m_lo_reg[35]_i_38_n_5 ),
        .I4(\m_lo_reg[35]_i_37_n_5 ),
        .I5(\m_lo_reg[35]_i_39_n_5 ),
        .O(\m_lo[31]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[31]_i_19 
       (.I0(\m_lo_reg[35]_i_39_n_7 ),
        .I1(\m_lo_reg[35]_i_38_n_7 ),
        .I2(\m_lo_reg[35]_i_37_n_7 ),
        .I3(\m_lo_reg[35]_i_38_n_6 ),
        .I4(\m_lo_reg[35]_i_37_n_6 ),
        .I5(\m_lo_reg[35]_i_39_n_6 ),
        .O(\m_lo[31]_i_19_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[31]_i_2 
       (.I0(\m_lo_reg[35]_i_10_n_5 ),
        .I1(\m_lo_reg[35]_i_11_n_5 ),
        .I2(\m_lo_reg[35]_i_12_n_5 ),
        .O(\m_lo[31]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[31]_i_20 
       (.I0(\m_lo_reg[31]_i_39_n_4 ),
        .I1(\m_lo_reg[31]_i_38_n_4 ),
        .I2(\m_lo_reg[31]_i_37_n_4 ),
        .I3(\m_lo_reg[35]_i_38_n_7 ),
        .I4(\m_lo_reg[35]_i_37_n_7 ),
        .I5(\m_lo_reg[35]_i_39_n_7 ),
        .O(\m_lo[31]_i_20_n_0 ));
  LUT5 #(
    .INIT(32'hF8808080)) 
    \m_lo[31]_i_21 
       (.I0(b1[16]),
        .I1(a1[10]),
        .I2(\m_lo_reg[35]_i_40_n_5 ),
        .I3(b1[15]),
        .I4(a1[11]),
        .O(\m_lo[31]_i_21_n_0 ));
  LUT5 #(
    .INIT(32'hF8808080)) 
    \m_lo[31]_i_22 
       (.I0(b1[16]),
        .I1(a1[9]),
        .I2(\m_lo_reg[35]_i_40_n_6 ),
        .I3(b1[15]),
        .I4(a1[10]),
        .O(\m_lo[31]_i_22_n_0 ));
  LUT5 #(
    .INIT(32'hF8808080)) 
    \m_lo[31]_i_23 
       (.I0(b1[16]),
        .I1(a1[8]),
        .I2(\m_lo_reg[35]_i_40_n_7 ),
        .I3(b1[15]),
        .I4(a1[9]),
        .O(\m_lo[31]_i_23_n_0 ));
  LUT5 #(
    .INIT(32'hF8808080)) 
    \m_lo[31]_i_24 
       (.I0(b1[16]),
        .I1(a1[7]),
        .I2(\m_lo_reg[31]_i_40_n_4 ),
        .I3(b1[15]),
        .I4(a1[8]),
        .O(\m_lo[31]_i_24_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    \m_lo[31]_i_25 
       (.I0(\m_lo[31]_i_21_n_0 ),
        .I1(b1[16]),
        .I2(a1[11]),
        .I3(a1[12]),
        .I4(b1[15]),
        .O(\m_lo[31]_i_25_n_0 ));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    \m_lo[31]_i_26 
       (.I0(\m_lo[31]_i_22_n_0 ),
        .I1(b1[16]),
        .I2(a1[10]),
        .I3(\m_lo_reg[35]_i_40_n_5 ),
        .I4(a1[11]),
        .I5(b1[15]),
        .O(\m_lo[31]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    \m_lo[31]_i_27 
       (.I0(\m_lo[31]_i_23_n_0 ),
        .I1(b1[16]),
        .I2(a1[9]),
        .I3(\m_lo_reg[35]_i_40_n_6 ),
        .I4(a1[10]),
        .I5(b1[15]),
        .O(\m_lo[31]_i_27_n_0 ));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    \m_lo[31]_i_28 
       (.I0(\m_lo[31]_i_24_n_0 ),
        .I1(b1[16]),
        .I2(a1[8]),
        .I3(\m_lo_reg[35]_i_40_n_7 ),
        .I4(a1[9]),
        .I5(b1[15]),
        .O(\m_lo[31]_i_28_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[31]_i_29 
       (.I0(b1[14]),
        .I1(a1[12]),
        .I2(b1[13]),
        .I3(a1[13]),
        .I4(b1[12]),
        .I5(a1[14]),
        .O(\m_lo[31]_i_29_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[31]_i_3 
       (.I0(\m_lo_reg[35]_i_10_n_6 ),
        .I1(\m_lo_reg[35]_i_11_n_6 ),
        .I2(\m_lo_reg[35]_i_12_n_6 ),
        .O(\m_lo[31]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[31]_i_30 
       (.I0(b1[14]),
        .I1(a1[11]),
        .I2(b1[13]),
        .I3(a1[12]),
        .I4(b1[12]),
        .I5(a1[13]),
        .O(\m_lo[31]_i_30_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[31]_i_31 
       (.I0(b1[14]),
        .I1(a1[10]),
        .I2(b1[13]),
        .I3(a1[11]),
        .I4(b1[12]),
        .I5(a1[12]),
        .O(\m_lo[31]_i_31_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[31]_i_32 
       (.I0(b1[14]),
        .I1(a1[9]),
        .I2(b1[13]),
        .I3(a1[10]),
        .I4(b1[12]),
        .I5(a1[11]),
        .O(\m_lo[31]_i_32_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[31]_i_33 
       (.I0(\m_lo[31]_i_29_n_0 ),
        .I1(b1[13]),
        .I2(a1[14]),
        .I3(\m_lo[31]_i_41_n_0 ),
        .I4(a1[15]),
        .I5(b1[12]),
        .O(\m_lo[31]_i_33_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[31]_i_34 
       (.I0(\m_lo[31]_i_30_n_0 ),
        .I1(b1[13]),
        .I2(a1[13]),
        .I3(\m_lo[31]_i_42_n_0 ),
        .I4(a1[14]),
        .I5(b1[12]),
        .O(\m_lo[31]_i_34_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[31]_i_35 
       (.I0(\m_lo[31]_i_31_n_0 ),
        .I1(b1[13]),
        .I2(a1[12]),
        .I3(\m_lo[31]_i_43_n_0 ),
        .I4(a1[13]),
        .I5(b1[12]),
        .O(\m_lo[31]_i_35_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[31]_i_36 
       (.I0(\m_lo[31]_i_32_n_0 ),
        .I1(b1[13]),
        .I2(a1[11]),
        .I3(\m_lo[31]_i_44_n_0 ),
        .I4(a1[12]),
        .I5(b1[12]),
        .O(\m_lo[31]_i_36_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[31]_i_4 
       (.I0(\m_lo_reg[35]_i_10_n_7 ),
        .I1(\m_lo_reg[35]_i_11_n_7 ),
        .I2(\m_lo_reg[35]_i_12_n_7 ),
        .O(\m_lo[31]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[31]_i_41 
       (.I0(a1[13]),
        .I1(b1[14]),
        .O(\m_lo[31]_i_41_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[31]_i_42 
       (.I0(a1[12]),
        .I1(b1[14]),
        .O(\m_lo[31]_i_42_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[31]_i_43 
       (.I0(a1[11]),
        .I1(b1[14]),
        .O(\m_lo[31]_i_43_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[31]_i_44 
       (.I0(a1[10]),
        .I1(b1[14]),
        .O(\m_lo[31]_i_44_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[31]_i_45 
       (.I0(\b1[11]_repN_1 ),
        .I1(a1[11]),
        .I2(\b1[10]_repN_1 ),
        .I3(a1[12]),
        .I4(b1[9]),
        .I5(a1[13]),
        .O(\m_lo[31]_i_45_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[31]_i_46 
       (.I0(\b1[11]_repN_3 ),
        .I1(a1[10]),
        .I2(\b1[10]_repN ),
        .I3(a1[11]),
        .I4(b1[9]),
        .I5(a1[12]),
        .O(\m_lo[31]_i_46_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[31]_i_47 
       (.I0(\b1[11]_repN_1 ),
        .I1(a1[9]),
        .I2(\b1[10]_repN_1 ),
        .I3(a1[10]),
        .I4(b1[9]),
        .I5(a1[11]),
        .O(\m_lo[31]_i_47_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[31]_i_48 
       (.I0(\b1[11]_repN_1 ),
        .I1(a1[8]),
        .I2(\b1[10]_repN_1 ),
        .I3(a1[9]),
        .I4(b1[9]),
        .I5(a1[10]),
        .O(\m_lo[31]_i_48_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[31]_i_49 
       (.I0(\m_lo[31]_i_45_n_0 ),
        .I1(\b1[10]_repN ),
        .I2(a1[13]),
        .I3(\m_lo[31]_i_77_n_0 ),
        .I4(a1[14]),
        .I5(b1[9]),
        .O(\m_lo[31]_i_49_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[31]_i_5 
       (.I0(\m_lo_reg[31]_i_10_n_4 ),
        .I1(\m_lo_reg[31]_i_11_n_4 ),
        .I2(\m_lo_reg[31]_i_12_n_4 ),
        .O(\m_lo[31]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[31]_i_50 
       (.I0(\m_lo[31]_i_46_n_0 ),
        .I1(\b1[10]_repN ),
        .I2(a1[12]),
        .I3(\m_lo[31]_i_78_n_0 ),
        .I4(a1[13]),
        .I5(b1[9]),
        .O(\m_lo[31]_i_50_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[31]_i_51 
       (.I0(\m_lo[31]_i_47_n_0 ),
        .I1(\b1[10]_repN ),
        .I2(a1[11]),
        .I3(\m_lo[31]_i_79_n_0 ),
        .I4(a1[12]),
        .I5(b1[9]),
        .O(\m_lo[31]_i_51_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[31]_i_52 
       (.I0(\m_lo[31]_i_48_n_0 ),
        .I1(\b1[10]_repN ),
        .I2(a1[10]),
        .I3(\m_lo[31]_i_80_n_0 ),
        .I4(a1[11]),
        .I5(b1[9]),
        .O(\m_lo[31]_i_52_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[31]_i_53 
       (.I0(\b1[8]_repN ),
        .I1(a1[14]),
        .I2(b1[7]),
        .I3(a1[15]),
        .I4(b1[6]),
        .I5(a1[16]),
        .O(\m_lo[31]_i_53_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[31]_i_54 
       (.I0(\b1[8]_repN ),
        .I1(a1[13]),
        .I2(b1[7]),
        .I3(a1[14]),
        .I4(b1[6]),
        .I5(a1[15]),
        .O(\m_lo[31]_i_54_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[31]_i_55 
       (.I0(\b1[8]_repN ),
        .I1(a1[12]),
        .I2(b1[7]),
        .I3(a1[13]),
        .I4(b1[6]),
        .I5(a1[14]),
        .O(\m_lo[31]_i_55_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[31]_i_56 
       (.I0(\b1[8]_repN ),
        .I1(a1[11]),
        .I2(b1[7]),
        .I3(a1[12]),
        .I4(b1[6]),
        .I5(a1[13]),
        .O(\m_lo[31]_i_56_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[31]_i_57 
       (.I0(\m_lo[31]_i_53_n_0 ),
        .I1(b1[7]),
        .I2(a1[16]),
        .I3(\m_lo[31]_i_81_n_0 ),
        .I4(a1[17]),
        .I5(b1[6]),
        .O(\m_lo[31]_i_57_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[31]_i_58 
       (.I0(\m_lo[31]_i_54_n_0 ),
        .I1(b1[7]),
        .I2(a1[15]),
        .I3(\m_lo[31]_i_82_n_0 ),
        .I4(a1[16]),
        .I5(b1[6]),
        .O(\m_lo[31]_i_58_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[31]_i_59 
       (.I0(\m_lo[31]_i_55_n_0 ),
        .I1(b1[7]),
        .I2(a1[14]),
        .I3(\m_lo[31]_i_83_n_0 ),
        .I4(a1[15]),
        .I5(b1[6]),
        .O(\m_lo[31]_i_59_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[31]_i_6 
       (.I0(\m_lo_reg[35]_i_12_n_5 ),
        .I1(\m_lo_reg[35]_i_11_n_5 ),
        .I2(\m_lo_reg[35]_i_10_n_5 ),
        .I3(\m_lo_reg[35]_i_11_n_4 ),
        .I4(\m_lo_reg[35]_i_10_n_4 ),
        .I5(\m_lo_reg[35]_i_12_n_4 ),
        .O(\m_lo[31]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[31]_i_60 
       (.I0(\m_lo[31]_i_56_n_0 ),
        .I1(b1[7]),
        .I2(a1[13]),
        .I3(\m_lo[31]_i_84_n_0 ),
        .I4(a1[14]),
        .I5(b1[6]),
        .O(\m_lo[31]_i_60_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[31]_i_61 
       (.I0(b1[5]),
        .I1(a1[17]),
        .I2(\b1[4]_repN ),
        .I3(a1[18]),
        .I4(b1[3]),
        .I5(a1[19]),
        .O(\m_lo[31]_i_61_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[31]_i_62 
       (.I0(b1[5]),
        .I1(a1[16]),
        .I2(b1[4]),
        .I3(a1[17]),
        .I4(b1[3]),
        .I5(a1[18]),
        .O(\m_lo[31]_i_62_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[31]_i_63 
       (.I0(b1[5]),
        .I1(a1[15]),
        .I2(\b1[4]_repN ),
        .I3(a1[16]),
        .I4(b1[3]),
        .I5(a1[17]),
        .O(\m_lo[31]_i_63_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[31]_i_64 
       (.I0(b1[5]),
        .I1(a1[14]),
        .I2(b1[4]),
        .I3(a1[15]),
        .I4(b1[3]),
        .I5(a1[16]),
        .O(\m_lo[31]_i_64_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[31]_i_65 
       (.I0(\m_lo[31]_i_61_n_0 ),
        .I1(b1[4]),
        .I2(a1[19]),
        .I3(\m_lo[31]_i_85_n_0 ),
        .I4(a1[20]),
        .I5(b1[3]),
        .O(\m_lo[31]_i_65_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[31]_i_66 
       (.I0(\m_lo[31]_i_62_n_0 ),
        .I1(b1[4]),
        .I2(a1[18]),
        .I3(\m_lo[31]_i_86_n_0 ),
        .I4(a1[19]),
        .I5(b1[3]),
        .O(\m_lo[31]_i_66_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[31]_i_67 
       (.I0(\m_lo[31]_i_63_n_0 ),
        .I1(b1[4]),
        .I2(a1[17]),
        .I3(\m_lo[31]_i_87_n_0 ),
        .I4(a1[18]),
        .I5(b1[3]),
        .O(\m_lo[31]_i_67_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[31]_i_68 
       (.I0(\m_lo[31]_i_64_n_0 ),
        .I1(b1[4]),
        .I2(a1[16]),
        .I3(\m_lo[31]_i_88_n_0 ),
        .I4(a1[17]),
        .I5(b1[3]),
        .O(\m_lo[31]_i_68_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[31]_i_69 
       (.I0(\b1[2]_repN_4 ),
        .I1(a1[20]),
        .I2(\b1[1]_repN ),
        .I3(a1[21]),
        .I4(b1[0]),
        .I5(a1[22]),
        .O(\m_lo[31]_i_69_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[31]_i_7 
       (.I0(\m_lo_reg[35]_i_12_n_6 ),
        .I1(\m_lo_reg[35]_i_11_n_6 ),
        .I2(\m_lo_reg[35]_i_10_n_6 ),
        .I3(\m_lo_reg[35]_i_11_n_5 ),
        .I4(\m_lo_reg[35]_i_10_n_5 ),
        .I5(\m_lo_reg[35]_i_12_n_5 ),
        .O(\m_lo[31]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[31]_i_70 
       (.I0(\b1[2]_repN_2 ),
        .I1(a1[19]),
        .I2(\b1[1]_repN_2 ),
        .I3(a1[20]),
        .I4(b1[0]),
        .I5(a1[21]),
        .O(\m_lo[31]_i_70_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[31]_i_71 
       (.I0(\b1[2]_repN_4 ),
        .I1(a1[18]),
        .I2(\b1[1]_repN ),
        .I3(a1[19]),
        .I4(b1[0]),
        .I5(a1[20]),
        .O(\m_lo[31]_i_71_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[31]_i_72 
       (.I0(\b1[2]_repN_3 ),
        .I1(a1[17]),
        .I2(\b1[1]_repN ),
        .I3(a1[18]),
        .I4(b1[0]),
        .I5(a1[19]),
        .O(\m_lo[31]_i_72_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[31]_i_73 
       (.I0(\m_lo[31]_i_69_n_0 ),
        .I1(\b1[1]_repN ),
        .I2(a1[22]),
        .I3(\m_lo[31]_i_89_n_0 ),
        .I4(a1[23]),
        .I5(b1[0]),
        .O(\m_lo[31]_i_73_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[31]_i_74 
       (.I0(\m_lo[31]_i_70_n_0 ),
        .I1(\b1[1]_repN ),
        .I2(a1[21]),
        .I3(\m_lo[31]_i_90_n_0 ),
        .I4(a1[22]),
        .I5(b1[0]),
        .O(\m_lo[31]_i_74_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[31]_i_75 
       (.I0(\m_lo[31]_i_71_n_0 ),
        .I1(\b1[1]_repN ),
        .I2(a1[20]),
        .I3(\m_lo[31]_i_91_n_0 ),
        .I4(a1[21]),
        .I5(b1[0]),
        .O(\m_lo[31]_i_75_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[31]_i_76 
       (.I0(\m_lo[31]_i_72_n_0 ),
        .I1(\b1[1]_repN ),
        .I2(a1[19]),
        .I3(\m_lo[31]_i_92_n_0 ),
        .I4(a1[20]),
        .I5(b1[0]),
        .O(\m_lo[31]_i_76_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[31]_i_77 
       (.I0(a1[12]),
        .I1(\b1[11]_repN_1 ),
        .O(\m_lo[31]_i_77_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[31]_i_78 
       (.I0(a1[11]),
        .I1(\b1[11]_repN ),
        .O(\m_lo[31]_i_78_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[31]_i_79 
       (.I0(a1[10]),
        .I1(\b1[11]_repN_1 ),
        .O(\m_lo[31]_i_79_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[31]_i_8 
       (.I0(\m_lo_reg[35]_i_12_n_7 ),
        .I1(\m_lo_reg[35]_i_11_n_7 ),
        .I2(\m_lo_reg[35]_i_10_n_7 ),
        .I3(\m_lo_reg[35]_i_11_n_6 ),
        .I4(\m_lo_reg[35]_i_10_n_6 ),
        .I5(\m_lo_reg[35]_i_12_n_6 ),
        .O(\m_lo[31]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[31]_i_80 
       (.I0(a1[9]),
        .I1(\b1[11]_repN_1 ),
        .O(\m_lo[31]_i_80_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[31]_i_81 
       (.I0(a1[15]),
        .I1(\b1[8]_repN ),
        .O(\m_lo[31]_i_81_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[31]_i_82 
       (.I0(a1[14]),
        .I1(\b1[8]_repN ),
        .O(\m_lo[31]_i_82_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[31]_i_83 
       (.I0(a1[13]),
        .I1(\b1[8]_repN ),
        .O(\m_lo[31]_i_83_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[31]_i_84 
       (.I0(a1[12]),
        .I1(\b1[8]_repN ),
        .O(\m_lo[31]_i_84_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[31]_i_85 
       (.I0(a1[18]),
        .I1(b1[5]),
        .O(\m_lo[31]_i_85_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[31]_i_86 
       (.I0(a1[17]),
        .I1(b1[5]),
        .O(\m_lo[31]_i_86_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[31]_i_87 
       (.I0(a1[16]),
        .I1(b1[5]),
        .O(\m_lo[31]_i_87_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[31]_i_88 
       (.I0(a1[15]),
        .I1(b1[5]),
        .O(\m_lo[31]_i_88_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[31]_i_89 
       (.I0(a1[21]),
        .I1(\b1[2]_repN_4 ),
        .O(\m_lo[31]_i_89_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[31]_i_9 
       (.I0(\m_lo_reg[31]_i_12_n_4 ),
        .I1(\m_lo_reg[31]_i_11_n_4 ),
        .I2(\m_lo_reg[31]_i_10_n_4 ),
        .I3(\m_lo_reg[35]_i_11_n_7 ),
        .I4(\m_lo_reg[35]_i_10_n_7 ),
        .I5(\m_lo_reg[35]_i_12_n_7 ),
        .O(\m_lo[31]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[31]_i_90 
       (.I0(a1[20]),
        .I1(\b1[2]_repN_3 ),
        .O(\m_lo[31]_i_90_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[31]_i_91 
       (.I0(a1[19]),
        .I1(\b1[2]_repN_3 ),
        .O(\m_lo[31]_i_91_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[31]_i_92 
       (.I0(a1[18]),
        .I1(\b1[2]_repN_3 ),
        .O(\m_lo[31]_i_92_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[35]_i_13 
       (.I0(\m_lo_reg[39]_i_37_n_5 ),
        .I1(\m_lo_reg[39]_i_38_n_5 ),
        .O(\m_lo[35]_i_13_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[35]_i_14 
       (.I0(\m_lo_reg[39]_i_37_n_6 ),
        .I1(\m_lo_reg[39]_i_38_n_6 ),
        .I2(\m_lo_reg[39]_i_39_n_6 ),
        .O(\m_lo[35]_i_14_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[35]_i_15 
       (.I0(\m_lo_reg[39]_i_37_n_7 ),
        .I1(\m_lo_reg[39]_i_38_n_7 ),
        .I2(\m_lo_reg[39]_i_39_n_7 ),
        .O(\m_lo[35]_i_15_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[35]_i_16 
       (.I0(\m_lo_reg[35]_i_37_n_4 ),
        .I1(\m_lo_reg[35]_i_38_n_4 ),
        .I2(\m_lo_reg[35]_i_39_n_4 ),
        .O(\m_lo[35]_i_16_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8778)) 
    \m_lo[35]_i_17 
       (.I0(\m_lo_reg[39]_i_38_n_5 ),
        .I1(\m_lo_reg[39]_i_37_n_5 ),
        .I2(\m_lo_reg[39]_i_38_n_4 ),
        .I3(\m_lo_reg[39]_i_37_n_4 ),
        .O(\m_lo[35]_i_17_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \m_lo[35]_i_18 
       (.I0(\m_lo_reg[39]_i_39_n_6 ),
        .I1(\m_lo_reg[39]_i_38_n_6 ),
        .I2(\m_lo_reg[39]_i_37_n_6 ),
        .I3(\m_lo_reg[39]_i_38_n_5 ),
        .I4(\m_lo_reg[39]_i_37_n_5 ),
        .O(\m_lo[35]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[35]_i_19 
       (.I0(\m_lo_reg[39]_i_39_n_7 ),
        .I1(\m_lo_reg[39]_i_38_n_7 ),
        .I2(\m_lo_reg[39]_i_37_n_7 ),
        .I3(\m_lo_reg[39]_i_38_n_6 ),
        .I4(\m_lo_reg[39]_i_37_n_6 ),
        .I5(\m_lo_reg[39]_i_39_n_6 ),
        .O(\m_lo[35]_i_19_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[35]_i_2 
       (.I0(\m_lo_reg[39]_i_10_n_5 ),
        .I1(\m_lo_reg[39]_i_11_n_5 ),
        .I2(\m_lo_reg[39]_i_12_n_5 ),
        .O(\m_lo[35]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[35]_i_20 
       (.I0(\m_lo_reg[35]_i_39_n_4 ),
        .I1(\m_lo_reg[35]_i_38_n_4 ),
        .I2(\m_lo_reg[35]_i_37_n_4 ),
        .I3(\m_lo_reg[39]_i_38_n_7 ),
        .I4(\m_lo_reg[39]_i_37_n_7 ),
        .I5(\m_lo_reg[39]_i_39_n_7 ),
        .O(\m_lo[35]_i_20_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \m_lo[35]_i_21 
       (.I0(b1[16]),
        .I1(a1[14]),
        .I2(b1[15]),
        .I3(a1[15]),
        .O(\m_lo[35]_i_21_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \m_lo[35]_i_22 
       (.I0(b1[16]),
        .I1(a1[13]),
        .I2(b1[15]),
        .I3(a1[14]),
        .O(\m_lo[35]_i_22_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \m_lo[35]_i_23 
       (.I0(b1[16]),
        .I1(a1[12]),
        .I2(b1[15]),
        .I3(a1[13]),
        .O(\m_lo[35]_i_23_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \m_lo[35]_i_24 
       (.I0(b1[16]),
        .I1(a1[11]),
        .I2(b1[15]),
        .I3(a1[12]),
        .O(\m_lo[35]_i_24_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    \m_lo[35]_i_25 
       (.I0(\m_lo[35]_i_21_n_0 ),
        .I1(b1[16]),
        .I2(a1[15]),
        .I3(a1[16]),
        .I4(b1[15]),
        .O(\m_lo[35]_i_25_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    \m_lo[35]_i_26 
       (.I0(\m_lo[35]_i_22_n_0 ),
        .I1(b1[16]),
        .I2(a1[14]),
        .I3(a1[15]),
        .I4(b1[15]),
        .O(\m_lo[35]_i_26_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    \m_lo[35]_i_27 
       (.I0(\m_lo[35]_i_23_n_0 ),
        .I1(b1[16]),
        .I2(a1[13]),
        .I3(a1[14]),
        .I4(b1[15]),
        .O(\m_lo[35]_i_27_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    \m_lo[35]_i_28 
       (.I0(\m_lo[35]_i_24_n_0 ),
        .I1(b1[16]),
        .I2(a1[12]),
        .I3(a1[13]),
        .I4(b1[15]),
        .O(\m_lo[35]_i_28_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[35]_i_29 
       (.I0(b1[14]),
        .I1(a1[16]),
        .I2(b1[13]),
        .I3(a1[17]),
        .I4(b1[12]),
        .I5(a1[18]),
        .O(\m_lo[35]_i_29_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[35]_i_3 
       (.I0(\m_lo_reg[39]_i_10_n_6 ),
        .I1(\m_lo_reg[39]_i_11_n_6 ),
        .I2(\m_lo_reg[39]_i_12_n_6 ),
        .O(\m_lo[35]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[35]_i_30 
       (.I0(b1[14]),
        .I1(a1[15]),
        .I2(b1[13]),
        .I3(a1[16]),
        .I4(b1[12]),
        .I5(a1[17]),
        .O(\m_lo[35]_i_30_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[35]_i_31 
       (.I0(b1[14]),
        .I1(a1[14]),
        .I2(b1[13]),
        .I3(a1[15]),
        .I4(b1[12]),
        .I5(a1[16]),
        .O(\m_lo[35]_i_31_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[35]_i_32 
       (.I0(b1[14]),
        .I1(a1[13]),
        .I2(b1[13]),
        .I3(a1[14]),
        .I4(b1[12]),
        .I5(a1[15]),
        .O(\m_lo[35]_i_32_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[35]_i_33 
       (.I0(\m_lo[35]_i_29_n_0 ),
        .I1(b1[13]),
        .I2(a1[18]),
        .I3(\m_lo[35]_i_41_n_0 ),
        .I4(a1[19]),
        .I5(b1[12]),
        .O(\m_lo[35]_i_33_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[35]_i_34 
       (.I0(\m_lo[35]_i_30_n_0 ),
        .I1(b1[13]),
        .I2(a1[17]),
        .I3(\m_lo[35]_i_42_n_0 ),
        .I4(a1[18]),
        .I5(b1[12]),
        .O(\m_lo[35]_i_34_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[35]_i_35 
       (.I0(\m_lo[35]_i_31_n_0 ),
        .I1(b1[13]),
        .I2(a1[16]),
        .I3(\m_lo[35]_i_43_n_0 ),
        .I4(a1[17]),
        .I5(b1[12]),
        .O(\m_lo[35]_i_35_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[35]_i_36 
       (.I0(\m_lo[35]_i_32_n_0 ),
        .I1(b1[13]),
        .I2(a1[15]),
        .I3(\m_lo[35]_i_44_n_0 ),
        .I4(a1[16]),
        .I5(b1[12]),
        .O(\m_lo[35]_i_36_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[35]_i_4 
       (.I0(\m_lo_reg[39]_i_10_n_7 ),
        .I1(\m_lo_reg[39]_i_11_n_7 ),
        .I2(\m_lo_reg[39]_i_12_n_7 ),
        .O(\m_lo[35]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[35]_i_41 
       (.I0(a1[17]),
        .I1(b1[14]),
        .O(\m_lo[35]_i_41_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[35]_i_42 
       (.I0(a1[16]),
        .I1(b1[14]),
        .O(\m_lo[35]_i_42_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[35]_i_43 
       (.I0(a1[15]),
        .I1(b1[14]),
        .O(\m_lo[35]_i_43_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[35]_i_44 
       (.I0(a1[14]),
        .I1(b1[14]),
        .O(\m_lo[35]_i_44_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[35]_i_45 
       (.I0(\b1[11]_repN_1 ),
        .I1(a1[15]),
        .I2(\b1[10]_repN_2 ),
        .I3(a1[16]),
        .I4(b1[9]),
        .I5(a1[17]),
        .O(\m_lo[35]_i_45_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[35]_i_46 
       (.I0(\b1[11]_repN_1 ),
        .I1(a1[14]),
        .I2(\b1[10]_repN_2 ),
        .I3(a1[15]),
        .I4(b1[9]),
        .I5(a1[16]),
        .O(\m_lo[35]_i_46_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[35]_i_47 
       (.I0(\b1[11]_repN_3 ),
        .I1(a1[13]),
        .I2(\b1[10]_repN ),
        .I3(a1[14]),
        .I4(b1[9]),
        .I5(a1[15]),
        .O(\m_lo[35]_i_47_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[35]_i_48 
       (.I0(\b1[11]_repN_1 ),
        .I1(a1[12]),
        .I2(\b1[10]_repN_1 ),
        .I3(a1[13]),
        .I4(b1[9]),
        .I5(a1[14]),
        .O(\m_lo[35]_i_48_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[35]_i_49 
       (.I0(\m_lo[35]_i_45_n_0 ),
        .I1(\b1[10]_repN_2 ),
        .I2(a1[17]),
        .I3(\m_lo[35]_i_73_n_0 ),
        .I4(a1[18]),
        .I5(b1[9]),
        .O(\m_lo[35]_i_49_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[35]_i_5 
       (.I0(\m_lo_reg[35]_i_10_n_4 ),
        .I1(\m_lo_reg[35]_i_11_n_4 ),
        .I2(\m_lo_reg[35]_i_12_n_4 ),
        .O(\m_lo[35]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[35]_i_50 
       (.I0(\m_lo[35]_i_46_n_0 ),
        .I1(\b1[10]_repN_2 ),
        .I2(a1[16]),
        .I3(\m_lo[35]_i_74_n_0 ),
        .I4(a1[17]),
        .I5(b1[9]),
        .O(\m_lo[35]_i_50_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[35]_i_51 
       (.I0(\m_lo[35]_i_47_n_0 ),
        .I1(\b1[10]_repN_2 ),
        .I2(a1[15]),
        .I3(\m_lo[35]_i_75_n_0 ),
        .I4(a1[16]),
        .I5(b1[9]),
        .O(\m_lo[35]_i_51_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[35]_i_52 
       (.I0(\m_lo[35]_i_48_n_0 ),
        .I1(\b1[10]_repN_2 ),
        .I2(a1[14]),
        .I3(\m_lo[35]_i_76_n_0 ),
        .I4(a1[15]),
        .I5(b1[9]),
        .O(\m_lo[35]_i_52_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[35]_i_53 
       (.I0(\b1[8]_repN ),
        .I1(a1[18]),
        .I2(b1[7]),
        .I3(a1[19]),
        .I4(b1[6]),
        .I5(a1[20]),
        .O(\m_lo[35]_i_53_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[35]_i_54 
       (.I0(\b1[8]_repN ),
        .I1(a1[17]),
        .I2(b1[7]),
        .I3(a1[18]),
        .I4(b1[6]),
        .I5(a1[19]),
        .O(\m_lo[35]_i_54_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[35]_i_55 
       (.I0(\b1[8]_repN ),
        .I1(a1[16]),
        .I2(b1[7]),
        .I3(a1[17]),
        .I4(b1[6]),
        .I5(a1[18]),
        .O(\m_lo[35]_i_55_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[35]_i_56 
       (.I0(\b1[8]_repN ),
        .I1(a1[15]),
        .I2(b1[7]),
        .I3(a1[16]),
        .I4(b1[6]),
        .I5(a1[17]),
        .O(\m_lo[35]_i_56_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[35]_i_57 
       (.I0(\m_lo[35]_i_53_n_0 ),
        .I1(b1[7]),
        .I2(a1[20]),
        .I3(\m_lo[35]_i_77_n_0 ),
        .I4(a1[21]),
        .I5(b1[6]),
        .O(\m_lo[35]_i_57_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[35]_i_58 
       (.I0(\m_lo[35]_i_54_n_0 ),
        .I1(b1[7]),
        .I2(a1[19]),
        .I3(\m_lo[35]_i_78_n_0 ),
        .I4(a1[20]),
        .I5(b1[6]),
        .O(\m_lo[35]_i_58_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[35]_i_59 
       (.I0(\m_lo[35]_i_55_n_0 ),
        .I1(b1[7]),
        .I2(a1[18]),
        .I3(\m_lo[35]_i_79_n_0 ),
        .I4(a1[19]),
        .I5(b1[6]),
        .O(\m_lo[35]_i_59_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[35]_i_6 
       (.I0(\m_lo_reg[39]_i_12_n_5 ),
        .I1(\m_lo_reg[39]_i_11_n_5 ),
        .I2(\m_lo_reg[39]_i_10_n_5 ),
        .I3(\m_lo_reg[39]_i_11_n_4 ),
        .I4(\m_lo_reg[39]_i_10_n_4 ),
        .I5(\m_lo_reg[39]_i_12_n_4 ),
        .O(\m_lo[35]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[35]_i_60 
       (.I0(\m_lo[35]_i_56_n_0 ),
        .I1(b1[7]),
        .I2(a1[17]),
        .I3(\m_lo[35]_i_80_n_0 ),
        .I4(a1[18]),
        .I5(b1[6]),
        .O(\m_lo[35]_i_60_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[35]_i_61 
       (.I0(b1[5]),
        .I1(a1[21]),
        .I2(\b1[4]_repN ),
        .I3(a1[22]),
        .I4(b1[3]),
        .I5(a1[23]),
        .O(\m_lo[35]_i_61_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[35]_i_62 
       (.I0(b1[5]),
        .I1(a1[20]),
        .I2(\b1[4]_repN ),
        .I3(a1[21]),
        .I4(b1[3]),
        .I5(a1[22]),
        .O(\m_lo[35]_i_62_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[35]_i_63 
       (.I0(b1[5]),
        .I1(a1[19]),
        .I2(b1[4]),
        .I3(a1[20]),
        .I4(b1[3]),
        .I5(a1[21]),
        .O(\m_lo[35]_i_63_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[35]_i_64 
       (.I0(b1[5]),
        .I1(a1[18]),
        .I2(b1[4]),
        .I3(a1[19]),
        .I4(b1[3]),
        .I5(a1[20]),
        .O(\m_lo[35]_i_64_n_0 ));
  LUT6 #(
    .INIT(64'hE75F30007800F000)) 
    \m_lo[35]_i_65 
       (.I0(b1[3]),
        .I1(a1[21]),
        .I2(a1[22]),
        .I3(b1[5]),
        .I4(a1[23]),
        .I5(b1[4]),
        .O(\m_lo[35]_i_65_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[35]_i_66 
       (.I0(\m_lo[35]_i_62_n_0 ),
        .I1(b1[4]),
        .I2(a1[22]),
        .I3(\m_lo[35]_i_81_n_0 ),
        .I4(a1[23]),
        .I5(b1[3]),
        .O(\m_lo[35]_i_66_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[35]_i_67 
       (.I0(\m_lo[35]_i_63_n_0 ),
        .I1(b1[4]),
        .I2(a1[21]),
        .I3(\m_lo[35]_i_82_n_0 ),
        .I4(a1[22]),
        .I5(b1[3]),
        .O(\m_lo[35]_i_67_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[35]_i_68 
       (.I0(\m_lo[35]_i_64_n_0 ),
        .I1(b1[4]),
        .I2(a1[20]),
        .I3(\m_lo[35]_i_83_n_0 ),
        .I4(a1[21]),
        .I5(b1[3]),
        .O(\m_lo[35]_i_68_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \m_lo[35]_i_69 
       (.I0(\b1[2]_repN_4 ),
        .I1(a1[22]),
        .I2(\b1[1]_repN ),
        .I3(a1[23]),
        .O(\m_lo[35]_i_69_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[35]_i_7 
       (.I0(\m_lo_reg[39]_i_12_n_6 ),
        .I1(\m_lo_reg[39]_i_11_n_6 ),
        .I2(\m_lo_reg[39]_i_10_n_6 ),
        .I3(\m_lo_reg[39]_i_11_n_5 ),
        .I4(\m_lo_reg[39]_i_10_n_5 ),
        .I5(\m_lo_reg[39]_i_12_n_5 ),
        .O(\m_lo[35]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[35]_i_70 
       (.I0(\b1[2]_repN_1 ),
        .I1(a1[21]),
        .I2(\b1[1]_repN_1 ),
        .I3(a1[22]),
        .I4(b1[0]),
        .I5(a1[23]),
        .O(\m_lo[35]_i_70_n_0 ));
  LUT4 #(
    .INIT(16'h7000)) 
    \m_lo[35]_i_71 
       (.I0(\b1[1]_repN ),
        .I1(a1[22]),
        .I2(\b1[2]_repN_4 ),
        .I3(a1[23]),
        .O(\m_lo[35]_i_71_n_0 ));
  LUT6 #(
    .INIT(64'hE75F30007800F000)) 
    \m_lo[35]_i_72 
       (.I0(b1[0]),
        .I1(a1[21]),
        .I2(a1[22]),
        .I3(\b1[2]_repN_4 ),
        .I4(a1[23]),
        .I5(\b1[1]_repN ),
        .O(\m_lo[35]_i_72_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[35]_i_73 
       (.I0(a1[16]),
        .I1(\b1[11]_repN_1 ),
        .O(\m_lo[35]_i_73_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[35]_i_74 
       (.I0(a1[15]),
        .I1(\b1[11]_repN_1 ),
        .O(\m_lo[35]_i_74_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[35]_i_75 
       (.I0(a1[14]),
        .I1(\b1[11]_repN_1 ),
        .O(\m_lo[35]_i_75_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[35]_i_76 
       (.I0(a1[13]),
        .I1(\b1[11]_repN_1 ),
        .O(\m_lo[35]_i_76_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[35]_i_77 
       (.I0(a1[19]),
        .I1(\b1[8]_repN ),
        .O(\m_lo[35]_i_77_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[35]_i_78 
       (.I0(a1[18]),
        .I1(\b1[8]_repN ),
        .O(\m_lo[35]_i_78_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[35]_i_79 
       (.I0(a1[17]),
        .I1(\b1[8]_repN ),
        .O(\m_lo[35]_i_79_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[35]_i_8 
       (.I0(\m_lo_reg[39]_i_12_n_7 ),
        .I1(\m_lo_reg[39]_i_11_n_7 ),
        .I2(\m_lo_reg[39]_i_10_n_7 ),
        .I3(\m_lo_reg[39]_i_11_n_6 ),
        .I4(\m_lo_reg[39]_i_10_n_6 ),
        .I5(\m_lo_reg[39]_i_12_n_6 ),
        .O(\m_lo[35]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[35]_i_80 
       (.I0(a1[16]),
        .I1(\b1[8]_repN ),
        .O(\m_lo[35]_i_80_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[35]_i_81 
       (.I0(a1[21]),
        .I1(b1[5]),
        .O(\m_lo[35]_i_81_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[35]_i_82 
       (.I0(a1[20]),
        .I1(b1[5]),
        .O(\m_lo[35]_i_82_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[35]_i_83 
       (.I0(a1[19]),
        .I1(b1[5]),
        .O(\m_lo[35]_i_83_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[35]_i_9 
       (.I0(\m_lo_reg[35]_i_12_n_4 ),
        .I1(\m_lo_reg[35]_i_11_n_4 ),
        .I2(\m_lo_reg[35]_i_10_n_4 ),
        .I3(\m_lo_reg[39]_i_11_n_7 ),
        .I4(\m_lo_reg[39]_i_10_n_7 ),
        .I5(\m_lo_reg[39]_i_12_n_7 ),
        .O(\m_lo[35]_i_9_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[39]_i_15 
       (.I0(\m_lo_reg[40]_i_36_n_7 ),
        .I1(\m_lo_reg[40]_i_37_n_7 ),
        .O(\m_lo[39]_i_15_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[39]_i_16 
       (.I0(\m_lo_reg[39]_i_37_n_4 ),
        .I1(\m_lo_reg[39]_i_38_n_4 ),
        .O(\m_lo[39]_i_16_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \m_lo[39]_i_19 
       (.I0(\m_lo_reg[40]_i_37_n_7 ),
        .I1(\m_lo_reg[40]_i_36_n_7 ),
        .I2(\m_lo_reg[40]_i_36_n_6 ),
        .O(\m_lo[39]_i_19_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[39]_i_2 
       (.I0(\m_lo_reg[40]_i_4_n_5 ),
        .I1(\m_lo_reg[40]_i_3_n_5 ),
        .O(\m_lo[39]_i_2_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8778)) 
    \m_lo[39]_i_20 
       (.I0(\m_lo_reg[39]_i_38_n_4 ),
        .I1(\m_lo_reg[39]_i_37_n_4 ),
        .I2(\m_lo_reg[40]_i_37_n_7 ),
        .I3(\m_lo_reg[40]_i_36_n_7 ),
        .O(\m_lo[39]_i_20_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \m_lo[39]_i_21 
       (.I0(b1[16]),
        .I1(a1[18]),
        .I2(b1[15]),
        .I3(a1[19]),
        .O(\m_lo[39]_i_21_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \m_lo[39]_i_22 
       (.I0(b1[16]),
        .I1(a1[17]),
        .I2(b1[15]),
        .I3(a1[18]),
        .O(\m_lo[39]_i_22_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \m_lo[39]_i_23 
       (.I0(b1[16]),
        .I1(a1[16]),
        .I2(b1[15]),
        .I3(a1[17]),
        .O(\m_lo[39]_i_23_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \m_lo[39]_i_24 
       (.I0(b1[16]),
        .I1(a1[15]),
        .I2(b1[15]),
        .I3(a1[16]),
        .O(\m_lo[39]_i_24_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    \m_lo[39]_i_25 
       (.I0(\m_lo[39]_i_21_n_0 ),
        .I1(b1[16]),
        .I2(a1[19]),
        .I3(a1[20]),
        .I4(b1[15]),
        .O(\m_lo[39]_i_25_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    \m_lo[39]_i_26 
       (.I0(\m_lo[39]_i_22_n_0 ),
        .I1(b1[16]),
        .I2(a1[18]),
        .I3(a1[19]),
        .I4(b1[15]),
        .O(\m_lo[39]_i_26_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    \m_lo[39]_i_27 
       (.I0(\m_lo[39]_i_23_n_0 ),
        .I1(b1[16]),
        .I2(a1[17]),
        .I3(a1[18]),
        .I4(b1[15]),
        .O(\m_lo[39]_i_27_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    \m_lo[39]_i_28 
       (.I0(\m_lo[39]_i_24_n_0 ),
        .I1(b1[16]),
        .I2(a1[16]),
        .I3(a1[17]),
        .I4(b1[15]),
        .O(\m_lo[39]_i_28_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[39]_i_29 
       (.I0(b1[14]),
        .I1(a1[20]),
        .I2(b1[13]),
        .I3(a1[21]),
        .I4(b1[12]),
        .I5(a1[22]),
        .O(\m_lo[39]_i_29_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[39]_i_3 
       (.I0(\m_lo_reg[40]_i_4_n_6 ),
        .I1(\m_lo_reg[40]_i_3_n_6 ),
        .O(\m_lo[39]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[39]_i_30 
       (.I0(b1[14]),
        .I1(a1[19]),
        .I2(b1[13]),
        .I3(a1[20]),
        .I4(b1[12]),
        .I5(a1[21]),
        .O(\m_lo[39]_i_30_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[39]_i_31 
       (.I0(b1[14]),
        .I1(a1[18]),
        .I2(b1[13]),
        .I3(a1[19]),
        .I4(b1[12]),
        .I5(a1[20]),
        .O(\m_lo[39]_i_31_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[39]_i_32 
       (.I0(b1[14]),
        .I1(a1[17]),
        .I2(b1[13]),
        .I3(a1[18]),
        .I4(b1[12]),
        .I5(a1[19]),
        .O(\m_lo[39]_i_32_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[39]_i_33 
       (.I0(\m_lo[39]_i_29_n_0 ),
        .I1(b1[13]),
        .I2(a1[22]),
        .I3(\m_lo[39]_i_41_n_0 ),
        .I4(a1[23]),
        .I5(b1[12]),
        .O(\m_lo[39]_i_33_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[39]_i_34 
       (.I0(\m_lo[39]_i_30_n_0 ),
        .I1(b1[13]),
        .I2(a1[21]),
        .I3(\m_lo[39]_i_42_n_0 ),
        .I4(a1[22]),
        .I5(b1[12]),
        .O(\m_lo[39]_i_34_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[39]_i_35 
       (.I0(\m_lo[39]_i_31_n_0 ),
        .I1(b1[13]),
        .I2(a1[20]),
        .I3(\m_lo[39]_i_43_n_0 ),
        .I4(a1[21]),
        .I5(b1[12]),
        .O(\m_lo[39]_i_35_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[39]_i_36 
       (.I0(\m_lo[39]_i_32_n_0 ),
        .I1(b1[13]),
        .I2(a1[19]),
        .I3(\m_lo[39]_i_44_n_0 ),
        .I4(a1[20]),
        .I5(b1[12]),
        .O(\m_lo[39]_i_36_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[39]_i_4 
       (.I0(\m_lo_reg[40]_i_5_n_7 ),
        .I1(\m_lo_reg[40]_i_4_n_7 ),
        .I2(\m_lo_reg[40]_i_3_n_7 ),
        .O(\m_lo[39]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[39]_i_41 
       (.I0(a1[21]),
        .I1(b1[14]),
        .O(\m_lo[39]_i_41_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[39]_i_42 
       (.I0(a1[20]),
        .I1(b1[14]),
        .O(\m_lo[39]_i_42_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[39]_i_43 
       (.I0(a1[19]),
        .I1(b1[14]),
        .O(\m_lo[39]_i_43_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[39]_i_44 
       (.I0(a1[18]),
        .I1(b1[14]),
        .O(\m_lo[39]_i_44_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[39]_i_45 
       (.I0(\b1[11]_repN_1 ),
        .I1(a1[19]),
        .I2(\b1[10]_repN_2 ),
        .I3(a1[20]),
        .I4(b1[9]),
        .I5(a1[21]),
        .O(\m_lo[39]_i_45_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[39]_i_46 
       (.I0(\b1[11]_repN_1 ),
        .I1(a1[18]),
        .I2(\b1[10]_repN_2 ),
        .I3(a1[19]),
        .I4(b1[9]),
        .I5(a1[20]),
        .O(\m_lo[39]_i_46_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[39]_i_47 
       (.I0(\b1[11]_repN_1 ),
        .I1(a1[17]),
        .I2(\b1[10]_repN_2 ),
        .I3(a1[18]),
        .I4(b1[9]),
        .I5(a1[19]),
        .O(\m_lo[39]_i_47_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[39]_i_48 
       (.I0(\b1[11]_repN_1 ),
        .I1(a1[16]),
        .I2(\b1[10]_repN_2 ),
        .I3(a1[17]),
        .I4(b1[9]),
        .I5(a1[18]),
        .O(\m_lo[39]_i_48_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[39]_i_49 
       (.I0(\m_lo[39]_i_45_n_0 ),
        .I1(\b1[10]_repN_2 ),
        .I2(a1[21]),
        .I3(\m_lo[39]_i_63_n_0 ),
        .I4(a1[22]),
        .I5(b1[9]),
        .O(\m_lo[39]_i_49_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \m_lo[39]_i_5 
       (.I0(\m_lo_reg[39]_i_10_n_4 ),
        .I1(\m_lo_reg[39]_i_11_n_4 ),
        .I2(\m_lo_reg[39]_i_12_n_4 ),
        .O(\m_lo[39]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[39]_i_50 
       (.I0(\m_lo[39]_i_46_n_0 ),
        .I1(\b1[10]_repN_2 ),
        .I2(a1[20]),
        .I3(\m_lo[39]_i_64_n_0 ),
        .I4(a1[21]),
        .I5(b1[9]),
        .O(\m_lo[39]_i_50_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[39]_i_51 
       (.I0(\m_lo[39]_i_47_n_0 ),
        .I1(\b1[10]_repN_2 ),
        .I2(a1[19]),
        .I3(\m_lo[39]_i_65_n_0 ),
        .I4(a1[20]),
        .I5(b1[9]),
        .O(\m_lo[39]_i_51_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[39]_i_52 
       (.I0(\m_lo[39]_i_48_n_0 ),
        .I1(\b1[10]_repN_2 ),
        .I2(a1[18]),
        .I3(\m_lo[39]_i_66_n_0 ),
        .I4(a1[19]),
        .I5(b1[9]),
        .O(\m_lo[39]_i_52_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \m_lo[39]_i_53 
       (.I0(\b1[8]_repN ),
        .I1(a1[22]),
        .I2(b1[7]),
        .I3(a1[23]),
        .O(\m_lo[39]_i_53_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[39]_i_54 
       (.I0(\b1[8]_repN ),
        .I1(a1[21]),
        .I2(b1[7]),
        .I3(a1[22]),
        .I4(b1[6]),
        .I5(a1[23]),
        .O(\m_lo[39]_i_54_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[39]_i_55 
       (.I0(\b1[8]_repN ),
        .I1(a1[20]),
        .I2(b1[7]),
        .I3(a1[21]),
        .I4(b1[6]),
        .I5(a1[22]),
        .O(\m_lo[39]_i_55_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[39]_i_56 
       (.I0(\b1[8]_repN ),
        .I1(a1[19]),
        .I2(b1[7]),
        .I3(a1[20]),
        .I4(b1[6]),
        .I5(a1[21]),
        .O(\m_lo[39]_i_56_n_0 ));
  LUT4 #(
    .INIT(16'h7000)) 
    \m_lo[39]_i_57 
       (.I0(b1[7]),
        .I1(a1[22]),
        .I2(\b1[8]_repN ),
        .I3(a1[23]),
        .O(\m_lo[39]_i_57_n_0 ));
  LUT6 #(
    .INIT(64'hE75F30007800F000)) 
    \m_lo[39]_i_58 
       (.I0(b1[6]),
        .I1(a1[21]),
        .I2(a1[22]),
        .I3(\b1[8]_repN ),
        .I4(a1[23]),
        .I5(b1[7]),
        .O(\m_lo[39]_i_58_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[39]_i_59 
       (.I0(\m_lo[39]_i_55_n_0 ),
        .I1(b1[7]),
        .I2(a1[22]),
        .I3(\m_lo[39]_i_67_n_0 ),
        .I4(a1[23]),
        .I5(b1[6]),
        .O(\m_lo[39]_i_59_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \m_lo[39]_i_6 
       (.I0(\m_lo_reg[40]_i_3_n_5 ),
        .I1(\m_lo_reg[40]_i_4_n_5 ),
        .I2(\m_lo_reg[40]_i_4_n_4 ),
        .O(\m_lo[39]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[39]_i_60 
       (.I0(\m_lo[39]_i_56_n_0 ),
        .I1(b1[7]),
        .I2(a1[21]),
        .I3(\m_lo[39]_i_68_n_0 ),
        .I4(a1[22]),
        .I5(b1[6]),
        .O(\m_lo[39]_i_60_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \m_lo[39]_i_61 
       (.I0(b1[5]),
        .I1(a1[22]),
        .I2(b1[4]),
        .I3(a1[23]),
        .O(\m_lo[39]_i_61_n_0 ));
  LUT4 #(
    .INIT(16'h7000)) 
    \m_lo[39]_i_62 
       (.I0(b1[4]),
        .I1(a1[22]),
        .I2(b1[5]),
        .I3(a1[23]),
        .O(\m_lo[39]_i_62_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[39]_i_63 
       (.I0(a1[20]),
        .I1(\b1[11]_repN_1 ),
        .O(\m_lo[39]_i_63_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[39]_i_64 
       (.I0(a1[19]),
        .I1(\b1[11]_repN_1 ),
        .O(\m_lo[39]_i_64_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[39]_i_65 
       (.I0(a1[18]),
        .I1(\b1[11]_repN_1 ),
        .O(\m_lo[39]_i_65_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[39]_i_66 
       (.I0(a1[17]),
        .I1(\b1[11]_repN_1 ),
        .O(\m_lo[39]_i_66_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[39]_i_67 
       (.I0(a1[21]),
        .I1(\b1[8]_repN ),
        .O(\m_lo[39]_i_67_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[39]_i_68 
       (.I0(a1[20]),
        .I1(\b1[8]_repN ),
        .O(\m_lo[39]_i_68_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8778)) 
    \m_lo[39]_i_7 
       (.I0(\m_lo_reg[40]_i_3_n_6 ),
        .I1(\m_lo_reg[40]_i_4_n_6 ),
        .I2(\m_lo_reg[40]_i_4_n_5 ),
        .I3(\m_lo_reg[40]_i_3_n_5 ),
        .O(\m_lo[39]_i_7_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \m_lo[39]_i_8 
       (.I0(\m_lo_reg[40]_i_3_n_7 ),
        .I1(\m_lo_reg[40]_i_4_n_7 ),
        .I2(\m_lo_reg[40]_i_5_n_7 ),
        .I3(\m_lo_reg[40]_i_4_n_6 ),
        .I4(\m_lo_reg[40]_i_3_n_6 ),
        .O(\m_lo[39]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \m_lo[39]_i_9 
       (.I0(\m_lo_reg[39]_i_12_n_4 ),
        .I1(\m_lo_reg[39]_i_11_n_4 ),
        .I2(\m_lo_reg[39]_i_10_n_4 ),
        .I3(\m_lo_reg[40]_i_4_n_7 ),
        .I4(\m_lo_reg[40]_i_5_n_7 ),
        .I5(\m_lo_reg[40]_i_3_n_7 ),
        .O(\m_lo[39]_i_9_n_0 ));
  (* HLUTNM = "lutpair27" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[3]_i_3 
       (.I0(\m_lo_reg[7]_i_10_n_6 ),
        .I1(\m_lo_reg[7]_i_11_n_6 ),
        .O(\m_lo[3]_i_3_n_0 ));
  (* HLUTNM = "lutpair29" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \m_lo[3]_i_5 
       (.I0(\m_lo_reg[7]_i_10_n_4 ),
        .I1(\m_lo_reg[7]_i_11_n_4 ),
        .O(\m_lo[3]_i_5_n_0 ));
  (* HLUTNM = "lutpair28" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \m_lo[3]_i_6 
       (.I0(\m_lo_reg[7]_i_11_n_5 ),
        .I1(\m_lo[3]_i_3_n_0 ),
        .O(\m_lo[3]_i_6_n_0 ));
  (* HLUTNM = "lutpair27" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \m_lo[3]_i_7 
       (.I0(\m_lo_reg[7]_i_10_n_6 ),
        .I1(\m_lo_reg[7]_i_11_n_6 ),
        .O(\m_lo[3]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[40]_i_10 
       (.I0(b1[14]),
        .I1(a1[21]),
        .I2(b1[13]),
        .I3(a1[22]),
        .I4(b1[12]),
        .I5(a1[23]),
        .O(\m_lo[40]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h7000)) 
    \m_lo[40]_i_11 
       (.I0(b1[13]),
        .I1(a1[22]),
        .I2(b1[14]),
        .I3(a1[23]),
        .O(\m_lo[40]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hE75F30007800F000)) 
    \m_lo[40]_i_12 
       (.I0(b1[12]),
        .I1(a1[21]),
        .I2(a1[22]),
        .I3(b1[14]),
        .I4(a1[23]),
        .I5(b1[13]),
        .O(\m_lo[40]_i_12_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \m_lo[40]_i_13 
       (.I0(b1[16]),
        .I1(a1[22]),
        .I2(b1[15]),
        .I3(a1[23]),
        .O(\m_lo[40]_i_13_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \m_lo[40]_i_14 
       (.I0(b1[16]),
        .I1(a1[21]),
        .I2(b1[15]),
        .I3(a1[22]),
        .O(\m_lo[40]_i_14_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \m_lo[40]_i_15 
       (.I0(b1[16]),
        .I1(a1[20]),
        .I2(b1[15]),
        .I3(a1[21]),
        .O(\m_lo[40]_i_15_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \m_lo[40]_i_16 
       (.I0(b1[16]),
        .I1(a1[19]),
        .I2(b1[15]),
        .I3(a1[20]),
        .O(\m_lo[40]_i_16_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h7000)) 
    \m_lo[40]_i_17 
       (.I0(b1[15]),
        .I1(a1[22]),
        .I2(a1[23]),
        .I3(b1[16]),
        .O(\m_lo[40]_i_17_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    \m_lo[40]_i_18 
       (.I0(\m_lo[40]_i_14_n_0 ),
        .I1(b1[16]),
        .I2(a1[22]),
        .I3(a1[23]),
        .I4(b1[15]),
        .O(\m_lo[40]_i_18_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    \m_lo[40]_i_19 
       (.I0(\m_lo[40]_i_15_n_0 ),
        .I1(b1[16]),
        .I2(a1[21]),
        .I3(a1[22]),
        .I4(b1[15]),
        .O(\m_lo[40]_i_19_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    \m_lo[40]_i_20 
       (.I0(\m_lo[40]_i_16_n_0 ),
        .I1(b1[16]),
        .I2(a1[20]),
        .I3(a1[21]),
        .I4(b1[15]),
        .O(\m_lo[40]_i_20_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \m_lo[40]_i_43 
       (.I0(\b1[11]_repN_1 ),
        .I1(a1[22]),
        .I2(\b1[10]_repN_2 ),
        .I3(a1[23]),
        .O(\m_lo[40]_i_43_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[40]_i_44 
       (.I0(\b1[11]_repN_1 ),
        .I1(a1[21]),
        .I2(\b1[10]_repN_2 ),
        .I3(a1[22]),
        .I4(b1[9]),
        .I5(a1[23]),
        .O(\m_lo[40]_i_44_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \m_lo[40]_i_45 
       (.I0(\b1[11]_repN_1 ),
        .I1(a1[20]),
        .I2(\b1[10]_repN_2 ),
        .I3(a1[21]),
        .I4(b1[9]),
        .I5(a1[22]),
        .O(\m_lo[40]_i_45_n_0 ));
  LUT4 #(
    .INIT(16'h7000)) 
    \m_lo[40]_i_46 
       (.I0(\b1[10]_repN_2 ),
        .I1(a1[22]),
        .I2(\b1[11]_repN_1 ),
        .I3(a1[23]),
        .O(\m_lo[40]_i_46_n_0 ));
  LUT6 #(
    .INIT(64'hE75F30007800F000)) 
    \m_lo[40]_i_47 
       (.I0(b1[9]),
        .I1(a1[21]),
        .I2(a1[22]),
        .I3(\b1[11]_repN_1 ),
        .I4(a1[23]),
        .I5(\b1[10]_repN_2 ),
        .O(\m_lo[40]_i_47_n_0 ));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    \m_lo[40]_i_48 
       (.I0(\m_lo[40]_i_45_n_0 ),
        .I1(\b1[10]_repN_2 ),
        .I2(a1[22]),
        .I3(\m_lo[40]_i_49_n_0 ),
        .I4(a1[23]),
        .I5(b1[9]),
        .O(\m_lo[40]_i_48_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[40]_i_49 
       (.I0(a1[21]),
        .I1(\b1[11]_repN_1 ),
        .O(\m_lo[40]_i_49_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \m_lo[40]_i_9 
       (.I0(b1[14]),
        .I1(a1[22]),
        .I2(b1[13]),
        .I3(a1[23]),
        .O(\m_lo[40]_i_9_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[7]_i_2 
       (.I0(\m_lo_reg[11]_i_10_n_5 ),
        .I1(\m_lo_reg[11]_i_11_n_5 ),
        .O(\m_lo[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \m_lo[7]_i_21 
       (.I0(\b1[1]_repN ),
        .I1(\a1[2]_repN_5 ),
        .I2(\b1[2]_repN ),
        .I3(\a1[1]_repN_3 ),
        .I4(\a1[3]_repN ),
        .I5(b1[0]),
        .O(\m_lo[7]_i_21_n_0 ));
  LUT4 #(
    .INIT(16'h7888)) 
    \m_lo[7]_i_22 
       (.I0(\b1[1]_repN ),
        .I1(\a1[1]_repN_1 ),
        .I2(\b1[2]_repN_3 ),
        .I3(a1[0]),
        .O(\m_lo[7]_i_22_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[7]_i_23 
       (.I0(b1[0]),
        .I1(\a1[1]_repN_3 ),
        .O(\m_lo[7]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'h99C369C399339933)) 
    \m_lo[7]_i_24 
       (.I0(\a1[2]_repN_6 ),
        .I1(\m_lo[7]_i_28_n_0 ),
        .I2(\a1[1]_repN_3 ),
        .I3(\b1[1]_repN ),
        .I4(a1[0]),
        .I5(\b1[2]_repN_3 ),
        .O(\m_lo[7]_i_24_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \m_lo[7]_i_25 
       (.I0(a1[0]),
        .I1(\b1[2]_repN_3 ),
        .I2(\a1[1]_repN_3 ),
        .I3(\b1[1]_repN ),
        .I4(b1[0]),
        .I5(\a1[2]_repN_6 ),
        .O(\m_lo[7]_i_25_n_0 ));
  LUT4 #(
    .INIT(16'h7888)) 
    \m_lo[7]_i_26 
       (.I0(b1[0]),
        .I1(\a1[1]_repN_3 ),
        .I2(\b1[1]_repN ),
        .I3(a1[0]),
        .O(\m_lo[7]_i_26_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[7]_i_27 
       (.I0(a1[0]),
        .I1(b1[0]),
        .O(\m_lo[7]_i_27_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \m_lo[7]_i_28 
       (.I0(\a1[3]_repN ),
        .I1(b1[0]),
        .O(\m_lo[7]_i_28_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[7]_i_3 
       (.I0(\m_lo_reg[11]_i_10_n_6 ),
        .I1(\m_lo_reg[11]_i_11_n_6 ),
        .O(\m_lo[7]_i_3_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[7]_i_4 
       (.I0(\m_lo_reg[11]_i_10_n_7 ),
        .I1(\m_lo_reg[11]_i_11_n_7 ),
        .O(\m_lo[7]_i_4_n_0 ));
  (* HLUTNM = "lutpair29" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_lo[7]_i_5 
       (.I0(\m_lo_reg[7]_i_10_n_4 ),
        .I1(\m_lo_reg[7]_i_11_n_4 ),
        .O(\m_lo[7]_i_5_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8778)) 
    \m_lo[7]_i_6 
       (.I0(\m_lo_reg[11]_i_11_n_5 ),
        .I1(\m_lo_reg[11]_i_10_n_5 ),
        .I2(\m_lo_reg[11]_i_11_n_4 ),
        .I3(\m_lo_reg[11]_i_10_n_4 ),
        .O(\m_lo[7]_i_6_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \m_lo[7]_i_7 
       (.I0(\m_lo[7]_i_3_n_0 ),
        .I1(\m_lo_reg[11]_i_11_n_5 ),
        .I2(\m_lo_reg[11]_i_10_n_5 ),
        .O(\m_lo[7]_i_7_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \m_lo[7]_i_8 
       (.I0(\m_lo_reg[11]_i_10_n_6 ),
        .I1(\m_lo_reg[11]_i_11_n_6 ),
        .I2(\m_lo[7]_i_4_n_0 ),
        .O(\m_lo[7]_i_8_n_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \m_lo[7]_i_9 
       (.I0(\m_lo_reg[11]_i_10_n_7 ),
        .I1(\m_lo_reg[11]_i_11_n_7 ),
        .I2(\m_lo[7]_i_5_n_0 ),
        .O(\m_lo[7]_i_9_n_0 ));
  FDRE \m_lo_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[3]_i_1_n_7 ),
        .Q(m_lo[0]),
        .R(1'b0));
  FDRE \m_lo_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[11]_i_1_n_5 ),
        .Q(m_lo[10]),
        .R(1'b0));
  FDRE \m_lo_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[11]_i_1_n_4 ),
        .Q(m_lo[11]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[11]_i_1 
       (.CI(\m_lo_reg[7]_i_1_n_0 ),
        .CO({\m_lo_reg[11]_i_1_n_0 ,\NLW_m_lo_reg[11]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[11]_i_2_n_0 ,\m_lo[11]_i_3_n_0 ,\m_lo[11]_i_4_n_0 ,\m_lo[11]_i_5_n_0 }),
        .O({\m_lo_reg[11]_i_1_n_4 ,\m_lo_reg[11]_i_1_n_5 ,\m_lo_reg[11]_i_1_n_6 ,\m_lo_reg[11]_i_1_n_7 }),
        .S({\m_lo[11]_i_6_n_0 ,\m_lo[11]_i_7_n_0 ,\m_lo[11]_i_8_n_0 ,\m_lo[11]_i_9_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_lo_reg[11]_i_10 
       (.CI(\m_lo_reg[7]_i_10_n_0 ),
        .CO({\m_lo_reg[11]_i_10_n_0 ,\NLW_m_lo_reg[11]_i_10_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[11]_i_13_n_0 ,1'b0,1'b0,1'b0}),
        .O({\m_lo_reg[11]_i_10_n_4 ,\m_lo_reg[11]_i_10_n_5 ,\m_lo_reg[11]_i_10_n_6 ,\m_lo_reg[11]_i_10_n_7 }),
        .S({\m_lo[11]_i_17_n_0 ,\m_lo[11]_i_18_n_0 ,\m_lo_reg[15]_i_24_n_6 ,\m_lo_reg[15]_i_24_n_7 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[11]_i_11 
       (.CI(\m_lo_reg[7]_i_11_n_0 ),
        .CO({\m_lo_reg[11]_i_11_n_0 ,\NLW_m_lo_reg[11]_i_11_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\m_lo_reg[11]_i_11_n_4 ,\m_lo_reg[11]_i_11_n_5 ,\m_lo_reg[11]_i_11_n_6 ,\m_lo_reg[11]_i_11_n_7 }),
        .S({\m_lo_reg[11]_i_21_n_4 ,\m_lo_reg[11]_i_21_n_5 ,\m_lo_reg[11]_i_21_n_6 ,\m_lo_reg[11]_i_21_n_7 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[11]_i_21 
       (.CI(\m_lo_reg[7]_i_20_n_0 ),
        .CO({\m_lo_reg[11]_i_21_n_0 ,\NLW_m_lo_reg[11]_i_21_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[11]_i_25_n_0 ,\m_lo[11]_i_26_n_0 ,\m_lo[11]_i_27_n_0 ,\m_lo[11]_i_28_n_0 }),
        .O({\m_lo_reg[11]_i_21_n_4 ,\m_lo_reg[11]_i_21_n_5 ,\m_lo_reg[11]_i_21_n_6 ,\m_lo_reg[11]_i_21_n_7 }),
        .S({\m_lo[11]_i_29_n_0 ,\m_lo[11]_i_30_n_0 ,\m_lo[11]_i_31_n_0 ,\m_lo[11]_i_32_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_lo_reg[11]_i_24 
       (.CI(1'b0),
        .CO(\NLW_m_lo_reg[11]_i_24_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\m_lo_reg[11]_i_24_n_4 ,\NLW_m_lo_reg[11]_i_24_O_UNCONNECTED [2:0]}),
        .S({\m_lo[11]_i_33_n_0 ,1'b0,1'b0,1'b0}));
  FDRE \m_lo_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[15]_i_1_n_7 ),
        .Q(m_lo[12]),
        .R(1'b0));
  FDRE \m_lo_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[15]_i_1_n_6 ),
        .Q(m_lo[13]),
        .R(1'b0));
  FDRE \m_lo_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[15]_i_1_n_5 ),
        .Q(m_lo[14]),
        .R(1'b0));
  FDRE \m_lo_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[15]_i_1_n_4 ),
        .Q(m_lo[15]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[15]_i_1 
       (.CI(\m_lo_reg[11]_i_1_n_0 ),
        .CO({\m_lo_reg[15]_i_1_n_0 ,\NLW_m_lo_reg[15]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[15]_i_2_n_0 ,\m_lo[15]_i_3_n_0 ,\m_lo[15]_i_4_n_0 ,\m_lo[15]_i_5_n_0 }),
        .O({\m_lo_reg[15]_i_1_n_4 ,\m_lo_reg[15]_i_1_n_5 ,\m_lo_reg[15]_i_1_n_6 ,\m_lo_reg[15]_i_1_n_7 }),
        .S({\m_lo[15]_i_6_n_0 ,\m_lo[15]_i_7_n_0 ,\m_lo[15]_i_8_n_0 ,\m_lo[15]_i_9_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[15]_i_10 
       (.CI(\m_lo_reg[11]_i_10_n_0 ),
        .CO({\m_lo_reg[15]_i_10_n_0 ,\NLW_m_lo_reg[15]_i_10_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[15]_i_13_n_0 ,\m_lo[15]_i_14_n_0 ,\m_lo[15]_i_15_n_0 ,\m_lo[15]_i_16_n_0 }),
        .O({\m_lo_reg[15]_i_10_n_4 ,\m_lo_reg[15]_i_10_n_5 ,\m_lo_reg[15]_i_10_n_6 ,\m_lo_reg[15]_i_10_n_7 }),
        .S({\m_lo[15]_i_17_n_0 ,\m_lo[15]_i_18_n_0 ,\m_lo[15]_i_19_n_0 ,\m_lo[15]_i_20_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[15]_i_11 
       (.CI(\m_lo_reg[11]_i_11_n_0 ),
        .CO({\m_lo_reg[15]_i_11_n_0 ,\NLW_m_lo_reg[15]_i_11_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\m_lo_reg[15]_i_11_n_4 ,\m_lo_reg[15]_i_11_n_5 ,\m_lo_reg[15]_i_11_n_6 ,\m_lo_reg[15]_i_11_n_7 }),
        .S({\m_lo_reg[15]_i_21_n_4 ,\m_lo_reg[15]_i_21_n_5 ,\m_lo_reg[15]_i_21_n_6 ,\m_lo_reg[15]_i_21_n_7 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[15]_i_21 
       (.CI(\m_lo_reg[11]_i_21_n_0 ),
        .CO({\m_lo_reg[15]_i_21_n_0 ,\NLW_m_lo_reg[15]_i_21_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[15]_i_25_n_0 ,\m_lo[15]_i_26_n_0 ,\m_lo[15]_i_27_n_0 ,\m_lo[15]_i_28_n_0 }),
        .O({\m_lo_reg[15]_i_21_n_4 ,\m_lo_reg[15]_i_21_n_5 ,\m_lo_reg[15]_i_21_n_6 ,\m_lo_reg[15]_i_21_n_7 }),
        .S({\m_lo[15]_i_29_n_0 ,\m_lo[15]_i_30_n_0 ,\m_lo[15]_i_31_n_0 ,\m_lo[15]_i_32_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_lo_reg[15]_i_23 
       (.CI(1'b0),
        .CO({\m_lo_reg[15]_i_23_n_0 ,\NLW_m_lo_reg[15]_i_23_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[15]_i_33_n_0 ,1'b0,1'b0,1'b0}),
        .O({\m_lo_reg[15]_i_23_n_4 ,\m_lo_reg[15]_i_23_n_5 ,\NLW_m_lo_reg[15]_i_23_O_UNCONNECTED [1:0]}),
        .S({\m_lo[15]_i_34_n_0 ,\m_lo[15]_i_35_n_0 ,1'b0,1'b0}));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_lo_reg[15]_i_24 
       (.CI(1'b0),
        .CO({\m_lo_reg[15]_i_24_n_0 ,\NLW_m_lo_reg[15]_i_24_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[15]_i_36_n_0 ,\m_lo[15]_i_37_n_0 ,\m_lo[15]_i_38_n_0 ,\m_lo[15]_i_39_n_0 }),
        .O({\m_lo_reg[15]_i_24_n_4 ,\m_lo_reg[15]_i_24_n_5 ,\m_lo_reg[15]_i_24_n_6 ,\m_lo_reg[15]_i_24_n_7 }),
        .S({\m_lo[15]_i_40_n_0 ,\m_lo[15]_i_41_n_0 ,\m_lo[15]_i_42_n_0 ,\m_lo[15]_i_43_n_0 }));
  FDRE \m_lo_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[19]_i_1_n_7 ),
        .Q(m_lo[16]),
        .R(1'b0));
  FDRE \m_lo_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[19]_i_1_n_6 ),
        .Q(m_lo[17]),
        .R(1'b0));
  FDRE \m_lo_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[19]_i_1_n_5 ),
        .Q(m_lo[18]),
        .R(1'b0));
  FDRE \m_lo_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[19]_i_1_n_4 ),
        .Q(m_lo[19]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[19]_i_1 
       (.CI(\m_lo_reg[15]_i_1_n_0 ),
        .CO({\m_lo_reg[19]_i_1_n_0 ,\NLW_m_lo_reg[19]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[19]_i_2_n_0 ,\m_lo[19]_i_3_n_0 ,\m_lo[19]_i_4_n_0 ,\m_lo[19]_i_5_n_0 }),
        .O({\m_lo_reg[19]_i_1_n_4 ,\m_lo_reg[19]_i_1_n_5 ,\m_lo_reg[19]_i_1_n_6 ,\m_lo_reg[19]_i_1_n_7 }),
        .S({\m_lo[19]_i_6_n_0 ,\m_lo[19]_i_7_n_0 ,\m_lo[19]_i_8_n_0 ,\m_lo[19]_i_9_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[19]_i_10 
       (.CI(\m_lo_reg[15]_i_10_n_0 ),
        .CO({\m_lo_reg[19]_i_10_n_0 ,\NLW_m_lo_reg[19]_i_10_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[19]_i_13_n_0 ,\m_lo[19]_i_14_n_0 ,\m_lo[19]_i_15_n_0 ,\m_lo[19]_i_16_n_0 }),
        .O({\m_lo_reg[19]_i_10_n_4 ,\m_lo_reg[19]_i_10_n_5 ,\m_lo_reg[19]_i_10_n_6 ,\m_lo_reg[19]_i_10_n_7 }),
        .S({\m_lo[19]_i_17_n_0 ,\m_lo[19]_i_18_n_0 ,\m_lo[19]_i_19_n_0 ,\m_lo[19]_i_20_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[19]_i_11 
       (.CI(\m_lo_reg[15]_i_11_n_0 ),
        .CO({\m_lo_reg[19]_i_11_n_0 ,\NLW_m_lo_reg[19]_i_11_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo_reg[19]_i_21_n_4 ,1'b0,1'b0,1'b0}),
        .O({\m_lo_reg[19]_i_11_n_4 ,\m_lo_reg[19]_i_11_n_5 ,\m_lo_reg[19]_i_11_n_6 ,\m_lo_reg[19]_i_11_n_7 }),
        .S({\m_lo[19]_i_22_n_0 ,\m_lo_reg[19]_i_21_n_5 ,\m_lo_reg[19]_i_21_n_6 ,\m_lo_reg[19]_i_21_n_7 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_lo_reg[19]_i_12 
       (.CI(1'b0),
        .CO({\m_lo_reg[19]_i_12_n_0 ,\NLW_m_lo_reg[19]_i_12_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[19]_i_23_n_0 ,\m_lo[19]_i_24_n_0 ,\m_lo[19]_i_25_n_0 ,1'b0}),
        .O({\m_lo_reg[19]_i_12_n_4 ,\m_lo_reg[19]_i_12_n_5 ,\m_lo_reg[19]_i_12_n_6 ,\m_lo_reg[19]_i_12_n_7 }),
        .S({\m_lo[19]_i_26_n_0 ,\m_lo[19]_i_27_n_0 ,\m_lo[19]_i_28_n_0 ,\m_lo[19]_i_29_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[19]_i_21 
       (.CI(\m_lo_reg[15]_i_21_n_0 ),
        .CO({\m_lo_reg[19]_i_21_n_0 ,\NLW_m_lo_reg[19]_i_21_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[19]_i_33_n_0 ,\m_lo[19]_i_34_n_0 ,\m_lo[19]_i_35_n_0 ,\m_lo[19]_i_36_n_0 }),
        .O({\m_lo_reg[19]_i_21_n_4 ,\m_lo_reg[19]_i_21_n_5 ,\m_lo_reg[19]_i_21_n_6 ,\m_lo_reg[19]_i_21_n_7 }),
        .S({\m_lo[19]_i_37_n_0 ,\m_lo[19]_i_38_n_0 ,\m_lo[19]_i_39_n_0 ,\m_lo[19]_i_40_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_lo_reg[19]_i_30 
       (.CI(1'b0),
        .CO({\m_lo_reg[19]_i_30_n_0 ,\NLW_m_lo_reg[19]_i_30_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[19]_i_42_n_0 ,\m_lo[19]_i_43_n_0 ,1'b0,1'b0}),
        .O({\m_lo_reg[19]_i_30_n_4 ,\m_lo_reg[19]_i_30_n_5 ,\m_lo_reg[19]_i_30_n_6 ,\NLW_m_lo_reg[19]_i_30_O_UNCONNECTED [0]}),
        .S({\m_lo[19]_i_44_n_0 ,\m_lo[19]_i_45_n_0 ,\m_lo[19]_i_46_n_0 ,1'b0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[19]_i_31 
       (.CI(\m_lo_reg[15]_i_23_n_0 ),
        .CO({\m_lo_reg[19]_i_31_n_0 ,\NLW_m_lo_reg[19]_i_31_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[19]_i_47_n_0 ,\m_lo[19]_i_48_n_0 ,\m_lo[19]_i_49_n_0 ,\m_lo[19]_i_50_n_0 }),
        .O({\m_lo_reg[19]_i_31_n_4 ,\m_lo_reg[19]_i_31_n_5 ,\m_lo_reg[19]_i_31_n_6 ,\m_lo_reg[19]_i_31_n_7 }),
        .S({\m_lo[19]_i_51_n_0 ,\m_lo[19]_i_52_n_0 ,\m_lo[19]_i_53_n_0 ,\m_lo[19]_i_54_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[19]_i_32 
       (.CI(\m_lo_reg[15]_i_24_n_0 ),
        .CO({\m_lo_reg[19]_i_32_n_0 ,\NLW_m_lo_reg[19]_i_32_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[19]_i_55_n_0 ,\m_lo[19]_i_56_n_0 ,\m_lo[19]_i_57_n_0 ,\m_lo[19]_i_58_n_0 }),
        .O({\m_lo_reg[19]_i_32_n_4 ,\m_lo_reg[19]_i_32_n_5 ,\m_lo_reg[19]_i_32_n_6 ,\m_lo_reg[19]_i_32_n_7 }),
        .S({\m_lo[19]_i_59_n_0 ,\m_lo[19]_i_60_n_0 ,\m_lo[19]_i_61_n_0 ,\m_lo[19]_i_62_n_0 }));
  FDRE \m_lo_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[3]_i_1_n_6 ),
        .Q(m_lo[1]),
        .R(1'b0));
  FDRE \m_lo_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[23]_i_1_n_7 ),
        .Q(m_lo[20]),
        .R(1'b0));
  FDRE \m_lo_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[23]_i_1_n_6 ),
        .Q(m_lo[21]),
        .R(1'b0));
  FDRE \m_lo_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[23]_i_1_n_5 ),
        .Q(m_lo[22]),
        .R(1'b0));
  FDRE \m_lo_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[23]_i_1_n_4 ),
        .Q(m_lo[23]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[23]_i_1 
       (.CI(\m_lo_reg[19]_i_1_n_0 ),
        .CO({\m_lo_reg[23]_i_1_n_0 ,\NLW_m_lo_reg[23]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[23]_i_2_n_0 ,\m_lo[23]_i_3_n_0 ,\m_lo[23]_i_4_n_0 ,\m_lo[23]_i_5_n_0 }),
        .O({\m_lo_reg[23]_i_1_n_4 ,\m_lo_reg[23]_i_1_n_5 ,\m_lo_reg[23]_i_1_n_6 ,\m_lo_reg[23]_i_1_n_7 }),
        .S({\m_lo[23]_i_6_n_0 ,\m_lo[23]_i_7_n_0 ,\m_lo[23]_i_8_n_0 ,\m_lo[23]_i_9_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[23]_i_10 
       (.CI(\m_lo_reg[19]_i_10_n_0 ),
        .CO({\m_lo_reg[23]_i_10_n_0 ,\NLW_m_lo_reg[23]_i_10_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[23]_i_13_n_0 ,\m_lo[23]_i_14_n_0 ,\m_lo[23]_i_15_n_0 ,\m_lo[23]_i_16_n_0 }),
        .O({\m_lo_reg[23]_i_10_n_4 ,\m_lo_reg[23]_i_10_n_5 ,\m_lo_reg[23]_i_10_n_6 ,\m_lo_reg[23]_i_10_n_7 }),
        .S({\m_lo[23]_i_17_n_0 ,\m_lo[23]_i_18_n_0 ,\m_lo[23]_i_19_n_0 ,\m_lo[23]_i_20_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[23]_i_11 
       (.CI(\m_lo_reg[19]_i_11_n_0 ),
        .CO({\m_lo_reg[23]_i_11_n_0 ,\NLW_m_lo_reg[23]_i_11_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[23]_i_21_n_0 ,\m_lo[23]_i_22_n_0 ,\m_lo[23]_i_23_n_0 ,\m_lo[23]_i_24_n_0 }),
        .O({\m_lo_reg[23]_i_11_n_4 ,\m_lo_reg[23]_i_11_n_5 ,\m_lo_reg[23]_i_11_n_6 ,\m_lo_reg[23]_i_11_n_7 }),
        .S({\m_lo[23]_i_25_n_0 ,\m_lo[23]_i_26_n_0 ,\m_lo[23]_i_27_n_0 ,\m_lo[23]_i_28_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[23]_i_12 
       (.CI(\m_lo_reg[19]_i_12_n_0 ),
        .CO({\m_lo_reg[23]_i_12_n_0 ,\NLW_m_lo_reg[23]_i_12_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[23]_i_29_n_0 ,\m_lo[23]_i_30_n_0 ,\m_lo[23]_i_31_n_0 ,\m_lo[23]_i_32_n_0 }),
        .O({\m_lo_reg[23]_i_12_n_4 ,\m_lo_reg[23]_i_12_n_5 ,\m_lo_reg[23]_i_12_n_6 ,\m_lo_reg[23]_i_12_n_7 }),
        .S({\m_lo[23]_i_33_n_0 ,\m_lo[23]_i_34_n_0 ,\m_lo[23]_i_35_n_0 ,\m_lo[23]_i_36_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[23]_i_37 
       (.CI(\m_lo_reg[19]_i_30_n_0 ),
        .CO({\m_lo_reg[23]_i_37_n_0 ,\NLW_m_lo_reg[23]_i_37_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[23]_i_45_n_0 ,\m_lo[23]_i_46_n_0 ,\m_lo[23]_i_47_n_0 ,\m_lo[23]_i_48_n_0 }),
        .O({\m_lo_reg[23]_i_37_n_4 ,\m_lo_reg[23]_i_37_n_5 ,\m_lo_reg[23]_i_37_n_6 ,\m_lo_reg[23]_i_37_n_7 }),
        .S({\m_lo[23]_i_49_n_0 ,\m_lo[23]_i_50_n_0 ,\m_lo[23]_i_51_n_0 ,\m_lo[23]_i_52_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[23]_i_38 
       (.CI(\m_lo_reg[19]_i_31_n_0 ),
        .CO({\m_lo_reg[23]_i_38_n_0 ,\NLW_m_lo_reg[23]_i_38_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[23]_i_53_n_0 ,\m_lo[23]_i_54_n_0 ,\m_lo[23]_i_55_n_0 ,\m_lo[23]_i_56_n_0 }),
        .O({\m_lo_reg[23]_i_38_n_4 ,\m_lo_reg[23]_i_38_n_5 ,\m_lo_reg[23]_i_38_n_6 ,\m_lo_reg[23]_i_38_n_7 }),
        .S({\m_lo[23]_i_57_n_0 ,\m_lo[23]_i_58_n_0 ,\m_lo[23]_i_59_n_0 ,\m_lo[23]_i_60_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[23]_i_39 
       (.CI(\m_lo_reg[19]_i_32_n_0 ),
        .CO({\m_lo_reg[23]_i_39_n_0 ,\NLW_m_lo_reg[23]_i_39_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[23]_i_61_n_0 ,\m_lo[23]_i_62_n_0 ,\m_lo[23]_i_63_n_0 ,\m_lo[23]_i_64_n_0 }),
        .O({\m_lo_reg[23]_i_39_n_4 ,\m_lo_reg[23]_i_39_n_5 ,\m_lo_reg[23]_i_39_n_6 ,\m_lo_reg[23]_i_39_n_7 }),
        .S({\m_lo[23]_i_65_n_0 ,\m_lo[23]_i_66_n_0 ,\m_lo[23]_i_67_n_0 ,\m_lo[23]_i_68_n_0 }));
  FDRE \m_lo_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[27]_i_1_n_7 ),
        .Q(m_lo[24]),
        .R(1'b0));
  FDRE \m_lo_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[27]_i_1_n_6 ),
        .Q(m_lo[25]),
        .R(1'b0));
  FDRE \m_lo_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[27]_i_1_n_5 ),
        .Q(m_lo[26]),
        .R(1'b0));
  FDRE \m_lo_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[27]_i_1_n_4 ),
        .Q(m_lo[27]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[27]_i_1 
       (.CI(\m_lo_reg[23]_i_1_n_0 ),
        .CO({\m_lo_reg[27]_i_1_n_0 ,\NLW_m_lo_reg[27]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[27]_i_2_n_0 ,\m_lo[27]_i_3_n_0 ,\m_lo[27]_i_4_n_0 ,\m_lo[27]_i_5_n_0 }),
        .O({\m_lo_reg[27]_i_1_n_4 ,\m_lo_reg[27]_i_1_n_5 ,\m_lo_reg[27]_i_1_n_6 ,\m_lo_reg[27]_i_1_n_7 }),
        .S({\m_lo[27]_i_6_n_0 ,\m_lo[27]_i_7_n_0 ,\m_lo[27]_i_8_n_0 ,\m_lo[27]_i_9_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[27]_i_10 
       (.CI(\m_lo_reg[23]_i_10_n_0 ),
        .CO({\m_lo_reg[27]_i_10_n_0 ,\NLW_m_lo_reg[27]_i_10_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[27]_i_13_n_0 ,\m_lo[27]_i_14_n_0 ,\m_lo[27]_i_15_n_0 ,\m_lo[27]_i_16_n_0 }),
        .O({\m_lo_reg[27]_i_10_n_4 ,\m_lo_reg[27]_i_10_n_5 ,\m_lo_reg[27]_i_10_n_6 ,\m_lo_reg[27]_i_10_n_7 }),
        .S({\m_lo[27]_i_17_n_0 ,\m_lo[27]_i_18_n_0 ,\m_lo[27]_i_19_n_0 ,\m_lo[27]_i_20_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[27]_i_11 
       (.CI(\m_lo_reg[23]_i_11_n_0 ),
        .CO({\m_lo_reg[27]_i_11_n_0 ,\NLW_m_lo_reg[27]_i_11_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[27]_i_21_n_0 ,\m_lo[27]_i_22_n_0 ,\m_lo[27]_i_23_n_0 ,\m_lo[27]_i_24_n_0 }),
        .O({\m_lo_reg[27]_i_11_n_4 ,\m_lo_reg[27]_i_11_n_5 ,\m_lo_reg[27]_i_11_n_6 ,\m_lo_reg[27]_i_11_n_7 }),
        .S({\m_lo[27]_i_25_n_0 ,\m_lo[27]_i_26_n_0 ,\m_lo[27]_i_27_n_0 ,\m_lo[27]_i_28_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[27]_i_12 
       (.CI(\m_lo_reg[23]_i_12_n_0 ),
        .CO({\m_lo_reg[27]_i_12_n_0 ,\NLW_m_lo_reg[27]_i_12_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[27]_i_29_n_0 ,\m_lo[27]_i_30_n_0 ,\m_lo[27]_i_31_n_0 ,\m_lo[27]_i_32_n_0 }),
        .O({\m_lo_reg[27]_i_12_n_4 ,\m_lo_reg[27]_i_12_n_5 ,\m_lo_reg[27]_i_12_n_6 ,\m_lo_reg[27]_i_12_n_7 }),
        .S({\m_lo[27]_i_33_n_0 ,\m_lo[27]_i_34_n_0 ,\m_lo[27]_i_35_n_0 ,\m_lo[27]_i_36_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[27]_i_37 
       (.CI(\m_lo_reg[23]_i_37_n_0 ),
        .CO({\m_lo_reg[27]_i_37_n_0 ,\NLW_m_lo_reg[27]_i_37_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[27]_i_45_n_0 ,\m_lo[27]_i_46_n_0 ,\m_lo[27]_i_47_n_0 ,\m_lo[27]_i_48_n_0 }),
        .O({\m_lo_reg[27]_i_37_n_4 ,\m_lo_reg[27]_i_37_n_5 ,\m_lo_reg[27]_i_37_n_6 ,\m_lo_reg[27]_i_37_n_7 }),
        .S({\m_lo[27]_i_49_n_0 ,\m_lo[27]_i_50_n_0 ,\m_lo[27]_i_51_n_0 ,\m_lo[27]_i_52_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[27]_i_38 
       (.CI(\m_lo_reg[23]_i_38_n_0 ),
        .CO({\m_lo_reg[27]_i_38_n_0 ,\NLW_m_lo_reg[27]_i_38_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[27]_i_53_n_0 ,\m_lo[27]_i_54_n_0 ,\m_lo[27]_i_55_n_0 ,\m_lo[27]_i_56_n_0 }),
        .O({\m_lo_reg[27]_i_38_n_4 ,\m_lo_reg[27]_i_38_n_5 ,\m_lo_reg[27]_i_38_n_6 ,\m_lo_reg[27]_i_38_n_7 }),
        .S({\m_lo[27]_i_57_n_0 ,\m_lo[27]_i_58_n_0 ,\m_lo[27]_i_59_n_0 ,\m_lo[27]_i_60_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[27]_i_39 
       (.CI(\m_lo_reg[23]_i_39_n_0 ),
        .CO({\m_lo_reg[27]_i_39_n_0 ,\NLW_m_lo_reg[27]_i_39_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[27]_i_61_n_0 ,\m_lo[27]_i_62_n_0 ,\m_lo[27]_i_63_n_0 ,\m_lo[27]_i_64_n_0 }),
        .O({\m_lo_reg[27]_i_39_n_4 ,\m_lo_reg[27]_i_39_n_5 ,\m_lo_reg[27]_i_39_n_6 ,\m_lo_reg[27]_i_39_n_7 }),
        .S({\m_lo[27]_i_65_n_0 ,\m_lo[27]_i_66_n_0 ,\m_lo[27]_i_67_n_0 ,\m_lo[27]_i_68_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[27]_i_40 
       (.CI(\m_lo_reg[19]_i_21_n_0 ),
        .CO({\m_lo_reg[27]_i_40_n_0 ,\NLW_m_lo_reg[27]_i_40_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[27]_i_69_n_0 ,\m_lo[27]_i_70_n_0 ,\m_lo[27]_i_71_n_0 ,\m_lo[27]_i_72_n_0 }),
        .O({\m_lo_reg[27]_i_40_n_4 ,\m_lo_reg[27]_i_40_n_5 ,\m_lo_reg[27]_i_40_n_6 ,\m_lo_reg[27]_i_40_n_7 }),
        .S({\m_lo[27]_i_73_n_0 ,\m_lo[27]_i_74_n_0 ,\m_lo[27]_i_75_n_0 ,\m_lo[27]_i_76_n_0 }));
  FDRE \m_lo_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[31]_i_1_n_7 ),
        .Q(m_lo[28]),
        .R(1'b0));
  FDRE \m_lo_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[31]_i_1_n_6 ),
        .Q(m_lo[29]),
        .R(1'b0));
  FDRE \m_lo_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[3]_i_1_n_5 ),
        .Q(m_lo[2]),
        .R(1'b0));
  FDRE \m_lo_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[31]_i_1_n_5 ),
        .Q(m_lo[30]),
        .R(1'b0));
  FDRE \m_lo_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[31]_i_1_n_4 ),
        .Q(m_lo[31]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[31]_i_1 
       (.CI(\m_lo_reg[27]_i_1_n_0 ),
        .CO({\m_lo_reg[31]_i_1_n_0 ,\NLW_m_lo_reg[31]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[31]_i_2_n_0 ,\m_lo[31]_i_3_n_0 ,\m_lo[31]_i_4_n_0 ,\m_lo[31]_i_5_n_0 }),
        .O({\m_lo_reg[31]_i_1_n_4 ,\m_lo_reg[31]_i_1_n_5 ,\m_lo_reg[31]_i_1_n_6 ,\m_lo_reg[31]_i_1_n_7 }),
        .S({\m_lo[31]_i_6_n_0 ,\m_lo[31]_i_7_n_0 ,\m_lo[31]_i_8_n_0 ,\m_lo[31]_i_9_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[31]_i_10 
       (.CI(\m_lo_reg[27]_i_10_n_0 ),
        .CO({\m_lo_reg[31]_i_10_n_0 ,\NLW_m_lo_reg[31]_i_10_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[31]_i_13_n_0 ,\m_lo[31]_i_14_n_0 ,\m_lo[31]_i_15_n_0 ,\m_lo[31]_i_16_n_0 }),
        .O({\m_lo_reg[31]_i_10_n_4 ,\m_lo_reg[31]_i_10_n_5 ,\m_lo_reg[31]_i_10_n_6 ,\m_lo_reg[31]_i_10_n_7 }),
        .S({\m_lo[31]_i_17_n_0 ,\m_lo[31]_i_18_n_0 ,\m_lo[31]_i_19_n_0 ,\m_lo[31]_i_20_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[31]_i_11 
       (.CI(\m_lo_reg[27]_i_11_n_0 ),
        .CO({\m_lo_reg[31]_i_11_n_0 ,\NLW_m_lo_reg[31]_i_11_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[31]_i_21_n_0 ,\m_lo[31]_i_22_n_0 ,\m_lo[31]_i_23_n_0 ,\m_lo[31]_i_24_n_0 }),
        .O({\m_lo_reg[31]_i_11_n_4 ,\m_lo_reg[31]_i_11_n_5 ,\m_lo_reg[31]_i_11_n_6 ,\m_lo_reg[31]_i_11_n_7 }),
        .S({\m_lo[31]_i_25_n_0 ,\m_lo[31]_i_26_n_0 ,\m_lo[31]_i_27_n_0 ,\m_lo[31]_i_28_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[31]_i_12 
       (.CI(\m_lo_reg[27]_i_12_n_0 ),
        .CO({\m_lo_reg[31]_i_12_n_0 ,\NLW_m_lo_reg[31]_i_12_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[31]_i_29_n_0 ,\m_lo[31]_i_30_n_0 ,\m_lo[31]_i_31_n_0 ,\m_lo[31]_i_32_n_0 }),
        .O({\m_lo_reg[31]_i_12_n_4 ,\m_lo_reg[31]_i_12_n_5 ,\m_lo_reg[31]_i_12_n_6 ,\m_lo_reg[31]_i_12_n_7 }),
        .S({\m_lo[31]_i_33_n_0 ,\m_lo[31]_i_34_n_0 ,\m_lo[31]_i_35_n_0 ,\m_lo[31]_i_36_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[31]_i_37 
       (.CI(\m_lo_reg[27]_i_37_n_0 ),
        .CO({\m_lo_reg[31]_i_37_n_0 ,\NLW_m_lo_reg[31]_i_37_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[31]_i_45_n_0 ,\m_lo[31]_i_46_n_0 ,\m_lo[31]_i_47_n_0 ,\m_lo[31]_i_48_n_0 }),
        .O({\m_lo_reg[31]_i_37_n_4 ,\m_lo_reg[31]_i_37_n_5 ,\m_lo_reg[31]_i_37_n_6 ,\m_lo_reg[31]_i_37_n_7 }),
        .S({\m_lo[31]_i_49_n_0 ,\m_lo[31]_i_50_n_0 ,\m_lo[31]_i_51_n_0 ,\m_lo[31]_i_52_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[31]_i_38 
       (.CI(\m_lo_reg[27]_i_38_n_0 ),
        .CO({\m_lo_reg[31]_i_38_n_0 ,\NLW_m_lo_reg[31]_i_38_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[31]_i_53_n_0 ,\m_lo[31]_i_54_n_0 ,\m_lo[31]_i_55_n_0 ,\m_lo[31]_i_56_n_0 }),
        .O({\m_lo_reg[31]_i_38_n_4 ,\m_lo_reg[31]_i_38_n_5 ,\m_lo_reg[31]_i_38_n_6 ,\m_lo_reg[31]_i_38_n_7 }),
        .S({\m_lo[31]_i_57_n_0 ,\m_lo[31]_i_58_n_0 ,\m_lo[31]_i_59_n_0 ,\m_lo[31]_i_60_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[31]_i_39 
       (.CI(\m_lo_reg[27]_i_39_n_0 ),
        .CO({\m_lo_reg[31]_i_39_n_0 ,\NLW_m_lo_reg[31]_i_39_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[31]_i_61_n_0 ,\m_lo[31]_i_62_n_0 ,\m_lo[31]_i_63_n_0 ,\m_lo[31]_i_64_n_0 }),
        .O({\m_lo_reg[31]_i_39_n_4 ,\m_lo_reg[31]_i_39_n_5 ,\m_lo_reg[31]_i_39_n_6 ,\m_lo_reg[31]_i_39_n_7 }),
        .S({\m_lo[31]_i_65_n_0 ,\m_lo[31]_i_66_n_0 ,\m_lo[31]_i_67_n_0 ,\m_lo[31]_i_68_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[31]_i_40 
       (.CI(\m_lo_reg[27]_i_40_n_0 ),
        .CO({\m_lo_reg[31]_i_40_n_0 ,\NLW_m_lo_reg[31]_i_40_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[31]_i_69_n_0 ,\m_lo[31]_i_70_n_0 ,\m_lo[31]_i_71_n_0 ,\m_lo[31]_i_72_n_0 }),
        .O({\m_lo_reg[31]_i_40_n_4 ,\m_lo_reg[31]_i_40_n_5 ,\m_lo_reg[31]_i_40_n_6 ,\m_lo_reg[31]_i_40_n_7 }),
        .S({\m_lo[31]_i_73_n_0 ,\m_lo[31]_i_74_n_0 ,\m_lo[31]_i_75_n_0 ,\m_lo[31]_i_76_n_0 }));
  FDRE \m_lo_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[35]_i_1_n_7 ),
        .Q(m_lo[32]),
        .R(1'b0));
  FDRE \m_lo_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[35]_i_1_n_6 ),
        .Q(m_lo[33]),
        .R(1'b0));
  FDRE \m_lo_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[35]_i_1_n_5 ),
        .Q(m_lo[34]),
        .R(1'b0));
  FDRE \m_lo_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[35]_i_1_n_4 ),
        .Q(m_lo[35]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[35]_i_1 
       (.CI(\m_lo_reg[31]_i_1_n_0 ),
        .CO({\m_lo_reg[35]_i_1_n_0 ,\NLW_m_lo_reg[35]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[35]_i_2_n_0 ,\m_lo[35]_i_3_n_0 ,\m_lo[35]_i_4_n_0 ,\m_lo[35]_i_5_n_0 }),
        .O({\m_lo_reg[35]_i_1_n_4 ,\m_lo_reg[35]_i_1_n_5 ,\m_lo_reg[35]_i_1_n_6 ,\m_lo_reg[35]_i_1_n_7 }),
        .S({\m_lo[35]_i_6_n_0 ,\m_lo[35]_i_7_n_0 ,\m_lo[35]_i_8_n_0 ,\m_lo[35]_i_9_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[35]_i_10 
       (.CI(\m_lo_reg[31]_i_10_n_0 ),
        .CO({\m_lo_reg[35]_i_10_n_0 ,\NLW_m_lo_reg[35]_i_10_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[35]_i_13_n_0 ,\m_lo[35]_i_14_n_0 ,\m_lo[35]_i_15_n_0 ,\m_lo[35]_i_16_n_0 }),
        .O({\m_lo_reg[35]_i_10_n_4 ,\m_lo_reg[35]_i_10_n_5 ,\m_lo_reg[35]_i_10_n_6 ,\m_lo_reg[35]_i_10_n_7 }),
        .S({\m_lo[35]_i_17_n_0 ,\m_lo[35]_i_18_n_0 ,\m_lo[35]_i_19_n_0 ,\m_lo[35]_i_20_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[35]_i_11 
       (.CI(\m_lo_reg[31]_i_11_n_0 ),
        .CO({\m_lo_reg[35]_i_11_n_0 ,\NLW_m_lo_reg[35]_i_11_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[35]_i_21_n_0 ,\m_lo[35]_i_22_n_0 ,\m_lo[35]_i_23_n_0 ,\m_lo[35]_i_24_n_0 }),
        .O({\m_lo_reg[35]_i_11_n_4 ,\m_lo_reg[35]_i_11_n_5 ,\m_lo_reg[35]_i_11_n_6 ,\m_lo_reg[35]_i_11_n_7 }),
        .S({\m_lo[35]_i_25_n_0 ,\m_lo[35]_i_26_n_0 ,\m_lo[35]_i_27_n_0 ,\m_lo[35]_i_28_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[35]_i_12 
       (.CI(\m_lo_reg[31]_i_12_n_0 ),
        .CO({\m_lo_reg[35]_i_12_n_0 ,\NLW_m_lo_reg[35]_i_12_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[35]_i_29_n_0 ,\m_lo[35]_i_30_n_0 ,\m_lo[35]_i_31_n_0 ,\m_lo[35]_i_32_n_0 }),
        .O({\m_lo_reg[35]_i_12_n_4 ,\m_lo_reg[35]_i_12_n_5 ,\m_lo_reg[35]_i_12_n_6 ,\m_lo_reg[35]_i_12_n_7 }),
        .S({\m_lo[35]_i_33_n_0 ,\m_lo[35]_i_34_n_0 ,\m_lo[35]_i_35_n_0 ,\m_lo[35]_i_36_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[35]_i_37 
       (.CI(\m_lo_reg[31]_i_37_n_0 ),
        .CO({\m_lo_reg[35]_i_37_n_0 ,\NLW_m_lo_reg[35]_i_37_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[35]_i_45_n_0 ,\m_lo[35]_i_46_n_0 ,\m_lo[35]_i_47_n_0 ,\m_lo[35]_i_48_n_0 }),
        .O({\m_lo_reg[35]_i_37_n_4 ,\m_lo_reg[35]_i_37_n_5 ,\m_lo_reg[35]_i_37_n_6 ,\m_lo_reg[35]_i_37_n_7 }),
        .S({\m_lo[35]_i_49_n_0 ,\m_lo[35]_i_50_n_0 ,\m_lo[35]_i_51_n_0 ,\m_lo[35]_i_52_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[35]_i_38 
       (.CI(\m_lo_reg[31]_i_38_n_0 ),
        .CO({\m_lo_reg[35]_i_38_n_0 ,\NLW_m_lo_reg[35]_i_38_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[35]_i_53_n_0 ,\m_lo[35]_i_54_n_0 ,\m_lo[35]_i_55_n_0 ,\m_lo[35]_i_56_n_0 }),
        .O({\m_lo_reg[35]_i_38_n_4 ,\m_lo_reg[35]_i_38_n_5 ,\m_lo_reg[35]_i_38_n_6 ,\m_lo_reg[35]_i_38_n_7 }),
        .S({\m_lo[35]_i_57_n_0 ,\m_lo[35]_i_58_n_0 ,\m_lo[35]_i_59_n_0 ,\m_lo[35]_i_60_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[35]_i_39 
       (.CI(\m_lo_reg[31]_i_39_n_0 ),
        .CO({\m_lo_reg[35]_i_39_n_0 ,\NLW_m_lo_reg[35]_i_39_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[35]_i_61_n_0 ,\m_lo[35]_i_62_n_0 ,\m_lo[35]_i_63_n_0 ,\m_lo[35]_i_64_n_0 }),
        .O({\m_lo_reg[35]_i_39_n_4 ,\m_lo_reg[35]_i_39_n_5 ,\m_lo_reg[35]_i_39_n_6 ,\m_lo_reg[35]_i_39_n_7 }),
        .S({\m_lo[35]_i_65_n_0 ,\m_lo[35]_i_66_n_0 ,\m_lo[35]_i_67_n_0 ,\m_lo[35]_i_68_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_lo_reg[35]_i_40 
       (.CI(\m_lo_reg[31]_i_40_n_0 ),
        .CO(\NLW_m_lo_reg[35]_i_40_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\m_lo[35]_i_69_n_0 ,\m_lo[35]_i_70_n_0 }),
        .O({\NLW_m_lo_reg[35]_i_40_O_UNCONNECTED [3],\m_lo_reg[35]_i_40_n_5 ,\m_lo_reg[35]_i_40_n_6 ,\m_lo_reg[35]_i_40_n_7 }),
        .S({1'b0,1'b0,\m_lo[35]_i_71_n_0 ,\m_lo[35]_i_72_n_0 }));
  FDRE \m_lo_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[39]_i_1_n_7 ),
        .Q(m_lo[36]),
        .R(1'b0));
  FDRE \m_lo_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[39]_i_1_n_6 ),
        .Q(m_lo[37]),
        .R(1'b0));
  FDRE \m_lo_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[39]_i_1_n_5 ),
        .Q(m_lo[38]),
        .R(1'b0));
  FDRE \m_lo_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[39]_i_1_n_4 ),
        .Q(m_lo[39]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[39]_i_1 
       (.CI(\m_lo_reg[35]_i_1_n_0 ),
        .CO({\m_lo_reg[39]_i_1_n_0 ,\NLW_m_lo_reg[39]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[39]_i_2_n_0 ,\m_lo[39]_i_3_n_0 ,\m_lo[39]_i_4_n_0 ,\m_lo[39]_i_5_n_0 }),
        .O({\m_lo_reg[39]_i_1_n_4 ,\m_lo_reg[39]_i_1_n_5 ,\m_lo_reg[39]_i_1_n_6 ,\m_lo_reg[39]_i_1_n_7 }),
        .S({\m_lo[39]_i_6_n_0 ,\m_lo[39]_i_7_n_0 ,\m_lo[39]_i_8_n_0 ,\m_lo[39]_i_9_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_lo_reg[39]_i_10 
       (.CI(\m_lo_reg[35]_i_10_n_0 ),
        .CO({\m_lo_reg[39]_i_10_n_0 ,\NLW_m_lo_reg[39]_i_10_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\m_lo[39]_i_15_n_0 ,\m_lo[39]_i_16_n_0 }),
        .O({\m_lo_reg[39]_i_10_n_4 ,\m_lo_reg[39]_i_10_n_5 ,\m_lo_reg[39]_i_10_n_6 ,\m_lo_reg[39]_i_10_n_7 }),
        .S({\m_lo_reg[40]_i_36_n_4 ,\m_lo_reg[40]_i_36_n_5 ,\m_lo[39]_i_19_n_0 ,\m_lo[39]_i_20_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[39]_i_11 
       (.CI(\m_lo_reg[35]_i_11_n_0 ),
        .CO({\m_lo_reg[39]_i_11_n_0 ,\NLW_m_lo_reg[39]_i_11_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[39]_i_21_n_0 ,\m_lo[39]_i_22_n_0 ,\m_lo[39]_i_23_n_0 ,\m_lo[39]_i_24_n_0 }),
        .O({\m_lo_reg[39]_i_11_n_4 ,\m_lo_reg[39]_i_11_n_5 ,\m_lo_reg[39]_i_11_n_6 ,\m_lo_reg[39]_i_11_n_7 }),
        .S({\m_lo[39]_i_25_n_0 ,\m_lo[39]_i_26_n_0 ,\m_lo[39]_i_27_n_0 ,\m_lo[39]_i_28_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[39]_i_12 
       (.CI(\m_lo_reg[35]_i_12_n_0 ),
        .CO({\m_lo_reg[39]_i_12_n_0 ,\NLW_m_lo_reg[39]_i_12_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[39]_i_29_n_0 ,\m_lo[39]_i_30_n_0 ,\m_lo[39]_i_31_n_0 ,\m_lo[39]_i_32_n_0 }),
        .O({\m_lo_reg[39]_i_12_n_4 ,\m_lo_reg[39]_i_12_n_5 ,\m_lo_reg[39]_i_12_n_6 ,\m_lo_reg[39]_i_12_n_7 }),
        .S({\m_lo[39]_i_33_n_0 ,\m_lo[39]_i_34_n_0 ,\m_lo[39]_i_35_n_0 ,\m_lo[39]_i_36_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[39]_i_37 
       (.CI(\m_lo_reg[35]_i_37_n_0 ),
        .CO({\m_lo_reg[39]_i_37_n_0 ,\NLW_m_lo_reg[39]_i_37_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[39]_i_45_n_0 ,\m_lo[39]_i_46_n_0 ,\m_lo[39]_i_47_n_0 ,\m_lo[39]_i_48_n_0 }),
        .O({\m_lo_reg[39]_i_37_n_4 ,\m_lo_reg[39]_i_37_n_5 ,\m_lo_reg[39]_i_37_n_6 ,\m_lo_reg[39]_i_37_n_7 }),
        .S({\m_lo[39]_i_49_n_0 ,\m_lo[39]_i_50_n_0 ,\m_lo[39]_i_51_n_0 ,\m_lo[39]_i_52_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[39]_i_38 
       (.CI(\m_lo_reg[35]_i_38_n_0 ),
        .CO({\m_lo_reg[39]_i_38_n_0 ,\NLW_m_lo_reg[39]_i_38_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[39]_i_53_n_0 ,\m_lo[39]_i_54_n_0 ,\m_lo[39]_i_55_n_0 ,\m_lo[39]_i_56_n_0 }),
        .O({\m_lo_reg[39]_i_38_n_4 ,\m_lo_reg[39]_i_38_n_5 ,\m_lo_reg[39]_i_38_n_6 ,\m_lo_reg[39]_i_38_n_7 }),
        .S({\m_lo[39]_i_57_n_0 ,\m_lo[39]_i_58_n_0 ,\m_lo[39]_i_59_n_0 ,\m_lo[39]_i_60_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_lo_reg[39]_i_39 
       (.CI(\m_lo_reg[35]_i_39_n_0 ),
        .CO(\NLW_m_lo_reg[39]_i_39_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\m_lo[39]_i_61_n_0 }),
        .O({\NLW_m_lo_reg[39]_i_39_O_UNCONNECTED [3:2],\m_lo_reg[39]_i_39_n_6 ,\m_lo_reg[39]_i_39_n_7 }),
        .S({1'b0,1'b0,1'b0,\m_lo[39]_i_62_n_0 }));
  FDRE \m_lo_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[3]_i_1_n_4 ),
        .Q(m_lo[3]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_lo_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\m_lo_reg[3]_i_1_n_0 ,\NLW_m_lo_reg[3]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,\m_lo[3]_i_3_n_0 ,1'b0,1'b0}),
        .O({\m_lo_reg[3]_i_1_n_4 ,\m_lo_reg[3]_i_1_n_5 ,\m_lo_reg[3]_i_1_n_6 ,\m_lo_reg[3]_i_1_n_7 }),
        .S({\m_lo[3]_i_5_n_0 ,\m_lo[3]_i_6_n_0 ,\m_lo[3]_i_7_n_0 ,\m_lo_reg[7]_i_11_n_7 }));
  FDRE \m_lo_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[40]_i_1_n_7 ),
        .Q(m_lo[40]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_lo_reg[40]_i_1 
       (.CI(\m_lo_reg[39]_i_1_n_0 ),
        .CO(\NLW_m_lo_reg[40]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_m_lo_reg[40]_i_1_O_UNCONNECTED [3:1],\m_lo_reg[40]_i_1_n_7 }),
        .S({1'b0,1'b0,1'b0,\m_lo_reg[40]_i_6_n_7 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_lo_reg[40]_i_3 
       (.CI(\m_lo_reg[39]_i_12_n_0 ),
        .CO(\NLW_m_lo_reg[40]_i_3_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\m_lo[40]_i_9_n_0 ,\m_lo[40]_i_10_n_0 }),
        .O({\NLW_m_lo_reg[40]_i_3_O_UNCONNECTED [3],\m_lo_reg[40]_i_3_n_5 ,\m_lo_reg[40]_i_3_n_6 ,\m_lo_reg[40]_i_3_n_7 }),
        .S({1'b0,1'b0,\m_lo[40]_i_11_n_0 ,\m_lo[40]_i_12_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_lo_reg[40]_i_36 
       (.CI(\m_lo_reg[39]_i_37_n_0 ),
        .CO(\NLW_m_lo_reg[40]_i_36_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,\m_lo[40]_i_43_n_0 ,\m_lo[40]_i_44_n_0 ,\m_lo[40]_i_45_n_0 }),
        .O({\m_lo_reg[40]_i_36_n_4 ,\m_lo_reg[40]_i_36_n_5 ,\m_lo_reg[40]_i_36_n_6 ,\m_lo_reg[40]_i_36_n_7 }),
        .S({1'b0,\m_lo[40]_i_46_n_0 ,\m_lo[40]_i_47_n_0 ,\m_lo[40]_i_48_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_lo_reg[40]_i_37 
       (.CI(\m_lo_reg[39]_i_38_n_0 ),
        .CO(\NLW_m_lo_reg[40]_i_37_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_m_lo_reg[40]_i_37_O_UNCONNECTED [3:1],\m_lo_reg[40]_i_37_n_7 }),
        .S({1'b0,1'b0,1'b0,1'b0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[40]_i_4 
       (.CI(\m_lo_reg[39]_i_11_n_0 ),
        .CO({\m_lo_reg[40]_i_4_n_0 ,\NLW_m_lo_reg[40]_i_4_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[40]_i_13_n_0 ,\m_lo[40]_i_14_n_0 ,\m_lo[40]_i_15_n_0 ,\m_lo[40]_i_16_n_0 }),
        .O({\m_lo_reg[40]_i_4_n_4 ,\m_lo_reg[40]_i_4_n_5 ,\m_lo_reg[40]_i_4_n_6 ,\m_lo_reg[40]_i_4_n_7 }),
        .S({\m_lo[40]_i_17_n_0 ,\m_lo[40]_i_18_n_0 ,\m_lo[40]_i_19_n_0 ,\m_lo[40]_i_20_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_lo_reg[40]_i_5 
       (.CI(\m_lo_reg[39]_i_10_n_0 ),
        .CO(\NLW_m_lo_reg[40]_i_5_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_m_lo_reg[40]_i_5_O_UNCONNECTED [3:1],\m_lo_reg[40]_i_5_n_7 }),
        .S({1'b0,1'b0,1'b0,1'b0}));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_lo_reg[40]_i_6 
       (.CI(\m_lo_reg[40]_i_4_n_0 ),
        .CO(\NLW_m_lo_reg[40]_i_6_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_m_lo_reg[40]_i_6_O_UNCONNECTED [3:1],\m_lo_reg[40]_i_6_n_7 }),
        .S({1'b0,1'b0,1'b0,1'b0}));
  FDRE \m_lo_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[7]_i_1_n_7 ),
        .Q(m_lo[4]),
        .R(1'b0));
  FDRE \m_lo_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[7]_i_1_n_6 ),
        .Q(m_lo[5]),
        .R(1'b0));
  FDRE \m_lo_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[7]_i_1_n_5 ),
        .Q(m_lo[6]),
        .R(1'b0));
  FDRE \m_lo_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[7]_i_1_n_4 ),
        .Q(m_lo[7]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \m_lo_reg[7]_i_1 
       (.CI(\m_lo_reg[3]_i_1_n_0 ),
        .CO({\m_lo_reg[7]_i_1_n_0 ,\NLW_m_lo_reg[7]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[7]_i_2_n_0 ,\m_lo[7]_i_3_n_0 ,\m_lo[7]_i_4_n_0 ,\m_lo[7]_i_5_n_0 }),
        .O({\m_lo_reg[7]_i_1_n_4 ,\m_lo_reg[7]_i_1_n_5 ,\m_lo_reg[7]_i_1_n_6 ,\m_lo_reg[7]_i_1_n_7 }),
        .S({\m_lo[7]_i_6_n_0 ,\m_lo[7]_i_7_n_0 ,\m_lo[7]_i_8_n_0 ,\m_lo[7]_i_9_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_lo_reg[7]_i_10 
       (.CI(1'b0),
        .CO({\m_lo_reg[7]_i_10_n_0 ,\NLW_m_lo_reg[7]_i_10_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\m_lo_reg[7]_i_10_n_4 ,\NLW_m_lo_reg[7]_i_10_O_UNCONNECTED [2],\m_lo_reg[7]_i_10_n_6 ,\NLW_m_lo_reg[7]_i_10_O_UNCONNECTED [0]}),
        .S({\m_lo_reg[11]_i_24_n_4 ,1'b0,1'b0,1'b0}));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_lo_reg[7]_i_11 
       (.CI(1'b0),
        .CO({\m_lo_reg[7]_i_11_n_0 ,\NLW_m_lo_reg[7]_i_11_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\m_lo_reg[7]_i_11_n_4 ,\m_lo_reg[7]_i_11_n_5 ,\m_lo_reg[7]_i_11_n_6 ,\m_lo_reg[7]_i_11_n_7 }),
        .S({\m_lo_reg[7]_i_20_n_4 ,\m_lo_reg[7]_i_20_n_5 ,\m_lo_reg[7]_i_20_n_6 ,\m_lo_reg[7]_i_20_n_7 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \m_lo_reg[7]_i_20 
       (.CI(1'b0),
        .CO({\m_lo_reg[7]_i_20_n_0 ,\NLW_m_lo_reg[7]_i_20_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\m_lo[7]_i_21_n_0 ,\m_lo[7]_i_22_n_0 ,\m_lo[7]_i_23_n_0 ,1'b0}),
        .O({\m_lo_reg[7]_i_20_n_4 ,\m_lo_reg[7]_i_20_n_5 ,\m_lo_reg[7]_i_20_n_6 ,\m_lo_reg[7]_i_20_n_7 }),
        .S({\m_lo[7]_i_24_n_0 ,\m_lo[7]_i_25_n_0 ,\m_lo[7]_i_26_n_0 ,\m_lo[7]_i_27_n_0 }));
  FDRE \m_lo_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[11]_i_1_n_7 ),
        .Q(m_lo[8]),
        .R(1'b0));
  FDRE \m_lo_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(\m_lo_reg[11]_i_1_n_6 ),
        .Q(m_lo[9]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[12]_i_3 
       (.I0(\p_hi_reg[30]_0 [4]),
        .O(\mul_b[12]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[12]_i_4 
       (.I0(\p_hi_reg[30]_0 [3]),
        .O(\mul_b[12]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[12]_i_5 
       (.I0(\p_hi_reg[30]_0 [2]),
        .O(\mul_b[12]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[12]_i_6 
       (.I0(\p_hi_reg[30]_0 [1]),
        .O(\mul_b[12]_i_6_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[16]_i_3 
       (.I0(\p_hi_reg[30]_0 [8]),
        .O(\mul_b[16]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[16]_i_4 
       (.I0(\p_hi_reg[30]_0 [7]),
        .O(\mul_b[16]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[16]_i_5 
       (.I0(\p_hi_reg[30]_0 [6]),
        .O(\mul_b[16]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[16]_i_6 
       (.I0(\p_hi_reg[30]_0 [5]),
        .O(\mul_b[16]_i_6_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[20]_i_3 
       (.I0(\p_hi_reg[30]_0 [12]),
        .O(\mul_b[20]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[20]_i_4 
       (.I0(\p_hi_reg[30]_0 [11]),
        .O(\mul_b[20]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[20]_i_5 
       (.I0(\p_hi_reg[30]_0 [10]),
        .O(\mul_b[20]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[20]_i_6 
       (.I0(\p_hi_reg[30]_0 [9]),
        .O(\mul_b[20]_i_6_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[24]_i_4 
       (.I0(\p_hi_reg[30]_0 [15]),
        .O(\mul_b[24]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[24]_i_5 
       (.I0(\p_hi_reg[30]_0 [14]),
        .O(\mul_b[24]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[24]_i_6 
       (.I0(\p_hi_reg[30]_0 [13]),
        .O(\mul_b[24]_i_6_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[4]_i_3 
       (.I0(p_lo_d),
        .O(\mul_b[4]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[4]_i_4 
       (.I0(\p_hi_reg_n_0_[3] ),
        .O(\mul_b[4]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[4]_i_5 
       (.I0(\p_hi_reg_n_0_[2] ),
        .O(\mul_b[4]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[4]_i_6 
       (.I0(\p_hi_reg_n_0_[1] ),
        .O(\mul_b[4]_i_6_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[4]_i_7 
       (.I0(\p_hi_reg_n_0_[0] ),
        .O(\mul_b[4]_i_7_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[8]_i_3 
       (.I0(\p_hi_reg[30]_0 [0]),
        .O(\mul_b[8]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[8]_i_4 
       (.I0(\p_hi_reg_n_0_[6] ),
        .O(\mul_b[8]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[8]_i_5 
       (.I0(\p_hi_reg_n_0_[5] ),
        .O(\mul_b[8]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mul_b[8]_i_6 
       (.I0(\p_hi_reg_n_0_[4] ),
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
        .S({\p_hi_reg[30]_0 [16],\mul_b[24]_i_4_n_0 ,\mul_b[24]_i_5_n_0 ,\mul_b[24]_i_6_n_0 }));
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
  LUT2 #(
    .INIT(4'h6)) 
    \p_hi[11]_i_2 
       (.I0(m_hi[11]),
        .I1(p_lo[28]),
        .O(\p_hi[11]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_hi[11]_i_3 
       (.I0(m_hi[10]),
        .I1(p_lo[27]),
        .O(\p_hi[11]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_hi[11]_i_4 
       (.I0(m_hi[9]),
        .I1(p_lo[26]),
        .O(\p_hi[11]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_hi[11]_i_5 
       (.I0(m_hi[8]),
        .I1(p_lo[25]),
        .O(\p_hi[11]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_hi[15]_i_2 
       (.I0(m_hi[15]),
        .I1(p_lo[32]),
        .O(\p_hi[15]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_hi[15]_i_3 
       (.I0(m_hi[14]),
        .I1(p_lo[31]),
        .O(\p_hi[15]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_hi[15]_i_4 
       (.I0(m_hi[13]),
        .I1(p_lo[30]),
        .O(\p_hi[15]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_hi[15]_i_5 
       (.I0(m_hi[12]),
        .I1(p_lo[29]),
        .O(\p_hi[15]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_hi[19]_i_2 
       (.I0(m_hi[19]),
        .I1(p_lo[36]),
        .O(\p_hi[19]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_hi[19]_i_3 
       (.I0(m_hi[18]),
        .I1(p_lo[35]),
        .O(\p_hi[19]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_hi[19]_i_4 
       (.I0(m_hi[17]),
        .I1(p_lo[34]),
        .O(\p_hi[19]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_hi[19]_i_5 
       (.I0(m_hi[16]),
        .I1(p_lo[33]),
        .O(\p_hi[19]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_hi[23]_i_2 
       (.I0(m_hi[23]),
        .I1(p_lo[40]),
        .O(\p_hi[23]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_hi[23]_i_3 
       (.I0(m_hi[22]),
        .I1(p_lo[39]),
        .O(\p_hi[23]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_hi[23]_i_4 
       (.I0(m_hi[21]),
        .I1(p_lo[38]),
        .O(\p_hi[23]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_hi[23]_i_5 
       (.I0(m_hi[20]),
        .I1(p_lo[37]),
        .O(\p_hi[23]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_hi[27]_i_2 
       (.I0(m_hi[24]),
        .I1(p_lo[41]),
        .O(\p_hi[27]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_hi[3]_i_2 
       (.I0(m_hi[3]),
        .I1(p_lo[20]),
        .O(\p_hi[3]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_hi[3]_i_3 
       (.I0(m_hi[2]),
        .I1(p_lo[19]),
        .O(\p_hi[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_hi[3]_i_4 
       (.I0(m_hi[1]),
        .I1(p_lo[18]),
        .O(\p_hi[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_hi[3]_i_5 
       (.I0(m_hi[0]),
        .I1(p_lo[17]),
        .O(\p_hi[3]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_hi[7]_i_2 
       (.I0(m_hi[7]),
        .I1(p_lo[24]),
        .O(\p_hi[7]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_hi[7]_i_3 
       (.I0(m_hi[6]),
        .I1(p_lo[23]),
        .O(\p_hi[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_hi[7]_i_4 
       (.I0(m_hi[5]),
        .I1(p_lo[22]),
        .O(\p_hi[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_hi[7]_i_5 
       (.I0(m_hi[4]),
        .I1(p_lo[21]),
        .O(\p_hi[7]_i_5_n_0 ));
  FDRE \p_hi_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[3]_i_1_n_7 ),
        .Q(\p_hi_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \p_hi_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[11]_i_1_n_5 ),
        .Q(\p_hi_reg[30]_0 [3]),
        .R(1'b0));
  FDRE \p_hi_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[11]_i_1_n_4 ),
        .Q(\p_hi_reg[30]_0 [4]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_hi_reg[11]_i_1 
       (.CI(\p_hi_reg[7]_i_1_n_0 ),
        .CO({\p_hi_reg[11]_i_1_n_0 ,\NLW_p_hi_reg[11]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(m_hi[11:8]),
        .O({\p_hi_reg[11]_i_1_n_4 ,\p_hi_reg[11]_i_1_n_5 ,\p_hi_reg[11]_i_1_n_6 ,\p_hi_reg[11]_i_1_n_7 }),
        .S({\p_hi[11]_i_2_n_0 ,\p_hi[11]_i_3_n_0 ,\p_hi[11]_i_4_n_0 ,\p_hi[11]_i_5_n_0 }));
  FDRE \p_hi_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[15]_i_1_n_7 ),
        .Q(\p_hi_reg[30]_0 [5]),
        .R(1'b0));
  FDRE \p_hi_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[15]_i_1_n_6 ),
        .Q(\p_hi_reg[30]_0 [6]),
        .R(1'b0));
  FDRE \p_hi_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[15]_i_1_n_5 ),
        .Q(\p_hi_reg[30]_0 [7]),
        .R(1'b0));
  FDRE \p_hi_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[15]_i_1_n_4 ),
        .Q(\p_hi_reg[30]_0 [8]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_hi_reg[15]_i_1 
       (.CI(\p_hi_reg[11]_i_1_n_0 ),
        .CO({\p_hi_reg[15]_i_1_n_0 ,\NLW_p_hi_reg[15]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(m_hi[15:12]),
        .O({\p_hi_reg[15]_i_1_n_4 ,\p_hi_reg[15]_i_1_n_5 ,\p_hi_reg[15]_i_1_n_6 ,\p_hi_reg[15]_i_1_n_7 }),
        .S({\p_hi[15]_i_2_n_0 ,\p_hi[15]_i_3_n_0 ,\p_hi[15]_i_4_n_0 ,\p_hi[15]_i_5_n_0 }));
  FDRE \p_hi_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[19]_i_1_n_7 ),
        .Q(\p_hi_reg[30]_0 [9]),
        .R(1'b0));
  FDRE \p_hi_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[19]_i_1_n_6 ),
        .Q(\p_hi_reg[30]_0 [10]),
        .R(1'b0));
  FDRE \p_hi_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[19]_i_1_n_5 ),
        .Q(\p_hi_reg[30]_0 [11]),
        .R(1'b0));
  FDRE \p_hi_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[19]_i_1_n_4 ),
        .Q(\p_hi_reg[30]_0 [12]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_hi_reg[19]_i_1 
       (.CI(\p_hi_reg[15]_i_1_n_0 ),
        .CO({\p_hi_reg[19]_i_1_n_0 ,\NLW_p_hi_reg[19]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(m_hi[19:16]),
        .O({\p_hi_reg[19]_i_1_n_4 ,\p_hi_reg[19]_i_1_n_5 ,\p_hi_reg[19]_i_1_n_6 ,\p_hi_reg[19]_i_1_n_7 }),
        .S({\p_hi[19]_i_2_n_0 ,\p_hi[19]_i_3_n_0 ,\p_hi[19]_i_4_n_0 ,\p_hi[19]_i_5_n_0 }));
  FDRE \p_hi_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[3]_i_1_n_6 ),
        .Q(\p_hi_reg_n_0_[1] ),
        .R(1'b0));
  FDRE \p_hi_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[23]_i_1_n_7 ),
        .Q(\p_hi_reg[30]_0 [13]),
        .R(1'b0));
  FDRE \p_hi_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[23]_i_1_n_6 ),
        .Q(\p_hi_reg[30]_0 [14]),
        .R(1'b0));
  FDRE \p_hi_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[23]_i_1_n_5 ),
        .Q(\p_hi_reg[30]_0 [15]),
        .R(1'b0));
  FDRE \p_hi_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[23]_i_1_n_4 ),
        .Q(\p_hi_reg[30]_0 [16]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_hi_reg[23]_i_1 
       (.CI(\p_hi_reg[19]_i_1_n_0 ),
        .CO({\p_hi_reg[23]_i_1_n_0 ,\NLW_p_hi_reg[23]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(m_hi[23:20]),
        .O({\p_hi_reg[23]_i_1_n_4 ,\p_hi_reg[23]_i_1_n_5 ,\p_hi_reg[23]_i_1_n_6 ,\p_hi_reg[23]_i_1_n_7 }),
        .S({\p_hi[23]_i_2_n_0 ,\p_hi[23]_i_3_n_0 ,\p_hi[23]_i_4_n_0 ,\p_hi[23]_i_5_n_0 }));
  FDRE \p_hi_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[27]_i_1_n_7 ),
        .Q(\p_hi_reg[30]_0 [17]),
        .R(1'b0));
  FDRE \p_hi_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[27]_i_1_n_6 ),
        .Q(\p_hi_reg[30]_0 [18]),
        .R(1'b0));
  FDRE \p_hi_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[27]_i_1_n_5 ),
        .Q(\p_hi_reg[30]_0 [19]),
        .R(1'b0));
  FDRE \p_hi_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[27]_i_1_n_4 ),
        .Q(\p_hi_reg[30]_0 [20]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_hi_reg[27]_i_1 
       (.CI(\p_hi_reg[23]_i_1_n_0 ),
        .CO({\p_hi_reg[27]_i_1_n_0 ,\NLW_p_hi_reg[27]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,m_hi[24]}),
        .O({\p_hi_reg[27]_i_1_n_4 ,\p_hi_reg[27]_i_1_n_5 ,\p_hi_reg[27]_i_1_n_6 ,\p_hi_reg[27]_i_1_n_7 }),
        .S({m_hi[27:25],\p_hi[27]_i_2_n_0 }));
  FDRE \p_hi_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[31]_i_1_n_7 ),
        .Q(\p_hi_reg[30]_0 [21]),
        .R(1'b0));
  FDRE \p_hi_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[31]_i_1_n_6 ),
        .Q(\p_hi_reg[30]_0 [22]),
        .R(1'b0));
  FDRE \p_hi_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[3]_i_1_n_5 ),
        .Q(\p_hi_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \p_hi_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[31]_i_1_n_5 ),
        .Q(\p_hi_reg[30]_0 [23]),
        .R(1'b0));
  FDRE \p_hi_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[31]_i_1_n_4 ),
        .Q(\p_hi_reg_n_0_[31] ),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_hi_reg[31]_i_1 
       (.CI(\p_hi_reg[27]_i_1_n_0 ),
        .CO({\p_hi_reg[31]_i_1_n_0 ,\NLW_p_hi_reg[31]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\p_hi_reg[31]_i_1_n_4 ,\p_hi_reg[31]_i_1_n_5 ,\p_hi_reg[31]_i_1_n_6 ,\p_hi_reg[31]_i_1_n_7 }),
        .S(m_hi[31:28]));
  FDRE \p_hi_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[32]_i_1_n_7 ),
        .Q(\p_hi_reg_n_0_[32] ),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_hi_reg[32]_i_1 
       (.CI(\p_hi_reg[31]_i_1_n_0 ),
        .CO(\NLW_p_hi_reg[32]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_p_hi_reg[32]_i_1_O_UNCONNECTED [3:1],\p_hi_reg[32]_i_1_n_7 }),
        .S({1'b0,1'b0,1'b0,1'b0}));
  FDRE \p_hi_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[3]_i_1_n_4 ),
        .Q(\p_hi_reg_n_0_[3] ),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_hi_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\p_hi_reg[3]_i_1_n_0 ,\NLW_p_hi_reg[3]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(m_hi[3:0]),
        .O({\p_hi_reg[3]_i_1_n_4 ,\p_hi_reg[3]_i_1_n_5 ,\p_hi_reg[3]_i_1_n_6 ,\p_hi_reg[3]_i_1_n_7 }),
        .S({\p_hi[3]_i_2_n_0 ,\p_hi[3]_i_3_n_0 ,\p_hi[3]_i_4_n_0 ,\p_hi[3]_i_5_n_0 }));
  FDRE \p_hi_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[7]_i_1_n_7 ),
        .Q(\p_hi_reg_n_0_[4] ),
        .R(1'b0));
  FDRE \p_hi_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[7]_i_1_n_6 ),
        .Q(\p_hi_reg_n_0_[5] ),
        .R(1'b0));
  FDRE \p_hi_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[7]_i_1_n_5 ),
        .Q(\p_hi_reg_n_0_[6] ),
        .R(1'b0));
  FDRE \p_hi_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[7]_i_1_n_4 ),
        .Q(\p_hi_reg[30]_0 [0]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_hi_reg[7]_i_1 
       (.CI(\p_hi_reg[3]_i_1_n_0 ),
        .CO({\p_hi_reg[7]_i_1_n_0 ,\NLW_p_hi_reg[7]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(m_hi[7:4]),
        .O({\p_hi_reg[7]_i_1_n_4 ,\p_hi_reg[7]_i_1_n_5 ,\p_hi_reg[7]_i_1_n_6 ,\p_hi_reg[7]_i_1_n_7 }),
        .S({\p_hi[7]_i_2_n_0 ,\p_hi[7]_i_3_n_0 ,\p_hi[7]_i_4_n_0 ,\p_hi[7]_i_5_n_0 }));
  FDRE \p_hi_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[11]_i_1_n_7 ),
        .Q(\p_hi_reg[30]_0 [1]),
        .R(1'b0));
  FDRE \p_hi_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_hi_reg[11]_i_1_n_6 ),
        .Q(\p_hi_reg[30]_0 [2]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h6)) 
    \p_lo[19]_i_10 
       (.I0(m_lo[13]),
        .I1(c2[13]),
        .O(\p_lo[19]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_lo[19]_i_11 
       (.I0(m_lo[12]),
        .I1(c2[12]),
        .O(\p_lo[19]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_lo[19]_i_13 
       (.I0(m_lo[11]),
        .I1(c2[11]),
        .O(\p_lo[19]_i_13_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_lo[19]_i_14 
       (.I0(m_lo[10]),
        .I1(c2[10]),
        .O(\p_lo[19]_i_14_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_lo[19]_i_15 
       (.I0(m_lo[9]),
        .I1(c2[9]),
        .O(\p_lo[19]_i_15_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_lo[19]_i_16 
       (.I0(m_lo[8]),
        .I1(c2[8]),
        .O(\p_lo[19]_i_16_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_lo[19]_i_18 
       (.I0(m_lo[7]),
        .I1(c2[7]),
        .O(\p_lo[19]_i_18_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_lo[19]_i_19 
       (.I0(m_lo[6]),
        .I1(c2[6]),
        .O(\p_lo[19]_i_19_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_lo[19]_i_20 
       (.I0(m_lo[5]),
        .I1(c2[5]),
        .O(\p_lo[19]_i_20_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_lo[19]_i_21 
       (.I0(m_lo[4]),
        .I1(c2[4]),
        .O(\p_lo[19]_i_21_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_lo[19]_i_22 
       (.I0(m_lo[3]),
        .I1(c2[3]),
        .O(\p_lo[19]_i_22_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_lo[19]_i_23 
       (.I0(m_lo[2]),
        .I1(c2[2]),
        .O(\p_lo[19]_i_23_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_lo[19]_i_24 
       (.I0(m_lo[1]),
        .I1(c2[1]),
        .O(\p_lo[19]_i_24_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_lo[19]_i_25 
       (.I0(m_lo[0]),
        .I1(c2[0]),
        .O(\p_lo[19]_i_25_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_lo[19]_i_3 
       (.I0(m_lo[19]),
        .I1(c2[19]),
        .O(\p_lo[19]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_lo[19]_i_4 
       (.I0(m_lo[18]),
        .I1(c2[18]),
        .O(\p_lo[19]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_lo[19]_i_5 
       (.I0(m_lo[17]),
        .I1(c2[17]),
        .O(\p_lo[19]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_lo[19]_i_6 
       (.I0(m_lo[16]),
        .I1(c2[16]),
        .O(\p_lo[19]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_lo[19]_i_8 
       (.I0(m_lo[15]),
        .I1(c2[15]),
        .O(\p_lo[19]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_lo[19]_i_9 
       (.I0(m_lo[14]),
        .I1(c2[14]),
        .O(\p_lo[19]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_lo[23]_i_2 
       (.I0(m_lo[23]),
        .I1(c2[23]),
        .O(\p_lo[23]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_lo[23]_i_3 
       (.I0(m_lo[22]),
        .I1(c2[22]),
        .O(\p_lo[23]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_lo[23]_i_4 
       (.I0(m_lo[21]),
        .I1(c2[21]),
        .O(\p_lo[23]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_lo[23]_i_5 
       (.I0(m_lo[20]),
        .I1(c2[20]),
        .O(\p_lo[23]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_lo[27]_i_2 
       (.I0(m_lo[24]),
        .I1(c2[24]),
        .O(\p_lo[27]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \p_lo[31]_i_2 
       (.I0(m_lo[31]),
        .I1(c2[31]),
        .O(\p_lo[31]_i_2_n_0 ));
  FDRE \p_lo_d_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg_n_0_[16] ),
        .Q(p_lo_d),
        .R(1'b0));
  FDRE \p_lo_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg[19]_i_1_n_7 ),
        .Q(\p_lo_reg_n_0_[16] ),
        .R(1'b0));
  FDRE \p_lo_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg[19]_i_1_n_6 ),
        .Q(p_lo[17]),
        .R(1'b0));
  FDRE \p_lo_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg[19]_i_1_n_5 ),
        .Q(p_lo[18]),
        .R(1'b0));
  FDRE \p_lo_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg[19]_i_1_n_4 ),
        .Q(p_lo[19]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_lo_reg[19]_i_1 
       (.CI(\p_lo_reg[19]_i_2_n_0 ),
        .CO({\p_lo_reg[19]_i_1_n_0 ,\NLW_p_lo_reg[19]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(m_lo[19:16]),
        .O({\p_lo_reg[19]_i_1_n_4 ,\p_lo_reg[19]_i_1_n_5 ,\p_lo_reg[19]_i_1_n_6 ,\p_lo_reg[19]_i_1_n_7 }),
        .S({\p_lo[19]_i_3_n_0 ,\p_lo[19]_i_4_n_0 ,\p_lo[19]_i_5_n_0 ,\p_lo[19]_i_6_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_lo_reg[19]_i_12 
       (.CI(\p_lo_reg[19]_i_17_n_0 ),
        .CO({\p_lo_reg[19]_i_12_n_0 ,\NLW_p_lo_reg[19]_i_12_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(m_lo[7:4]),
        .O(\NLW_p_lo_reg[19]_i_12_O_UNCONNECTED [3:0]),
        .S({\p_lo[19]_i_18_n_0 ,\p_lo[19]_i_19_n_0 ,\p_lo[19]_i_20_n_0 ,\p_lo[19]_i_21_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_lo_reg[19]_i_17 
       (.CI(1'b0),
        .CO({\p_lo_reg[19]_i_17_n_0 ,\NLW_p_lo_reg[19]_i_17_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(m_lo[3:0]),
        .O(\NLW_p_lo_reg[19]_i_17_O_UNCONNECTED [3:0]),
        .S({\p_lo[19]_i_22_n_0 ,\p_lo[19]_i_23_n_0 ,\p_lo[19]_i_24_n_0 ,\p_lo[19]_i_25_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_lo_reg[19]_i_2 
       (.CI(\p_lo_reg[19]_i_7_n_0 ),
        .CO({\p_lo_reg[19]_i_2_n_0 ,\NLW_p_lo_reg[19]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(m_lo[15:12]),
        .O(\NLW_p_lo_reg[19]_i_2_O_UNCONNECTED [3:0]),
        .S({\p_lo[19]_i_8_n_0 ,\p_lo[19]_i_9_n_0 ,\p_lo[19]_i_10_n_0 ,\p_lo[19]_i_11_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_lo_reg[19]_i_7 
       (.CI(\p_lo_reg[19]_i_12_n_0 ),
        .CO({\p_lo_reg[19]_i_7_n_0 ,\NLW_p_lo_reg[19]_i_7_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(m_lo[11:8]),
        .O(\NLW_p_lo_reg[19]_i_7_O_UNCONNECTED [3:0]),
        .S({\p_lo[19]_i_13_n_0 ,\p_lo[19]_i_14_n_0 ,\p_lo[19]_i_15_n_0 ,\p_lo[19]_i_16_n_0 }));
  FDRE \p_lo_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg[23]_i_1_n_7 ),
        .Q(p_lo[20]),
        .R(1'b0));
  FDRE \p_lo_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg[23]_i_1_n_6 ),
        .Q(p_lo[21]),
        .R(1'b0));
  FDRE \p_lo_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg[23]_i_1_n_5 ),
        .Q(p_lo[22]),
        .R(1'b0));
  FDRE \p_lo_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg[23]_i_1_n_4 ),
        .Q(p_lo[23]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_lo_reg[23]_i_1 
       (.CI(\p_lo_reg[19]_i_1_n_0 ),
        .CO({\p_lo_reg[23]_i_1_n_0 ,\NLW_p_lo_reg[23]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(m_lo[23:20]),
        .O({\p_lo_reg[23]_i_1_n_4 ,\p_lo_reg[23]_i_1_n_5 ,\p_lo_reg[23]_i_1_n_6 ,\p_lo_reg[23]_i_1_n_7 }),
        .S({\p_lo[23]_i_2_n_0 ,\p_lo[23]_i_3_n_0 ,\p_lo[23]_i_4_n_0 ,\p_lo[23]_i_5_n_0 }));
  FDRE \p_lo_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg[27]_i_1_n_7 ),
        .Q(p_lo[24]),
        .R(1'b0));
  FDRE \p_lo_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg[27]_i_1_n_6 ),
        .Q(p_lo[25]),
        .R(1'b0));
  FDRE \p_lo_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg[27]_i_1_n_5 ),
        .Q(p_lo[26]),
        .R(1'b0));
  FDRE \p_lo_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg[27]_i_1_n_4 ),
        .Q(p_lo[27]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_lo_reg[27]_i_1 
       (.CI(\p_lo_reg[23]_i_1_n_0 ),
        .CO({\p_lo_reg[27]_i_1_n_0 ,\NLW_p_lo_reg[27]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(m_lo[27:24]),
        .O({\p_lo_reg[27]_i_1_n_4 ,\p_lo_reg[27]_i_1_n_5 ,\p_lo_reg[27]_i_1_n_6 ,\p_lo_reg[27]_i_1_n_7 }),
        .S({m_lo[27:25],\p_lo[27]_i_2_n_0 }));
  FDRE \p_lo_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg[31]_i_1_n_7 ),
        .Q(p_lo[28]),
        .R(1'b0));
  FDRE \p_lo_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg[31]_i_1_n_6 ),
        .Q(p_lo[29]),
        .R(1'b0));
  FDRE \p_lo_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg[31]_i_1_n_5 ),
        .Q(p_lo[30]),
        .R(1'b0));
  FDRE \p_lo_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg[31]_i_1_n_4 ),
        .Q(p_lo[31]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_lo_reg[31]_i_1 
       (.CI(\p_lo_reg[27]_i_1_n_0 ),
        .CO({\p_lo_reg[31]_i_1_n_0 ,\NLW_p_lo_reg[31]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(m_lo[31:28]),
        .O({\p_lo_reg[31]_i_1_n_4 ,\p_lo_reg[31]_i_1_n_5 ,\p_lo_reg[31]_i_1_n_6 ,\p_lo_reg[31]_i_1_n_7 }),
        .S({\p_lo[31]_i_2_n_0 ,m_lo[30:28]}));
  FDRE \p_lo_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg[35]_i_1_n_7 ),
        .Q(p_lo[32]),
        .R(1'b0));
  FDRE \p_lo_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg[35]_i_1_n_6 ),
        .Q(p_lo[33]),
        .R(1'b0));
  FDRE \p_lo_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg[35]_i_1_n_5 ),
        .Q(p_lo[34]),
        .R(1'b0));
  FDRE \p_lo_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg[35]_i_1_n_4 ),
        .Q(p_lo[35]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_lo_reg[35]_i_1 
       (.CI(\p_lo_reg[31]_i_1_n_0 ),
        .CO({\p_lo_reg[35]_i_1_n_0 ,\NLW_p_lo_reg[35]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\p_lo_reg[35]_i_1_n_4 ,\p_lo_reg[35]_i_1_n_5 ,\p_lo_reg[35]_i_1_n_6 ,\p_lo_reg[35]_i_1_n_7 }),
        .S(m_lo[35:32]));
  FDRE \p_lo_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg[39]_i_1_n_7 ),
        .Q(p_lo[36]),
        .R(1'b0));
  FDRE \p_lo_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg[39]_i_1_n_6 ),
        .Q(p_lo[37]),
        .R(1'b0));
  FDRE \p_lo_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg[39]_i_1_n_5 ),
        .Q(p_lo[38]),
        .R(1'b0));
  FDRE \p_lo_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg[39]_i_1_n_4 ),
        .Q(p_lo[39]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_lo_reg[39]_i_1 
       (.CI(\p_lo_reg[35]_i_1_n_0 ),
        .CO({\p_lo_reg[39]_i_1_n_0 ,\NLW_p_lo_reg[39]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\p_lo_reg[39]_i_1_n_4 ,\p_lo_reg[39]_i_1_n_5 ,\p_lo_reg[39]_i_1_n_6 ,\p_lo_reg[39]_i_1_n_7 }),
        .S(m_lo[39:36]));
  FDRE \p_lo_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg[41]_i_1_n_7 ),
        .Q(p_lo[40]),
        .R(1'b0));
  FDRE \p_lo_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .D(\p_lo_reg[41]_i_1_n_6 ),
        .Q(p_lo[41]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_lo_reg[41]_i_1 
       (.CI(\p_lo_reg[39]_i_1_n_0 ),
        .CO(\NLW_p_lo_reg[41]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_p_lo_reg[41]_i_1_O_UNCONNECTED [3:2],\p_lo_reg[41]_i_1_n_6 ,\p_lo_reg[41]_i_1_n_7 }),
        .S({1'b0,1'b0,1'b0,m_lo[40]}));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAAAA8)) 
    sat_i_1
       (.I0(E),
        .I1(sat_i_2_n_0),
        .I2(\p_hi_reg[30]_0 [23]),
        .I3(\p_hi_reg[30]_0 [16]),
        .I4(\p_hi_reg[30]_0 [22]),
        .I5(\p_hi_reg[30]_0 [19]),
        .O(SS));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    sat_i_2
       (.I0(\p_hi_reg_n_0_[32] ),
        .I1(\p_hi_reg[30]_0 [20]),
        .I2(\p_hi_reg[30]_0 [21]),
        .I3(\p_hi_reg_n_0_[31] ),
        .I4(\p_hi_reg[30]_0 [17]),
        .I5(\p_hi_reg[30]_0 [18]),
        .O(sat_i_2_n_0));
endmodule

module softmax_out_fifo
   (dout_vld_reg_0,
    start_0,
    D,
    E,
    m_axis_tready_0,
    dout,
    \dout_reg[8]_0 ,
    \dout_reg[8]_1 ,
    \rd_ptr_reg[0]_0 ,
    clk,
    m_axis_tready,
    start,
    Q,
    \credit_reg[5] ,
    \credit_reg[0] ,
    busy,
    done,
    \wr_ptr_reg[5]_0 ,
    wr_data);
  output dout_vld_reg_0;
  output start_0;
  output [4:0]D;
  output [0:0]E;
  output m_axis_tready_0;
  output [8:0]dout;
  output \dout_reg[8]_0 ;
  output \dout_reg[8]_1 ;
  input \rd_ptr_reg[0]_0 ;
  input clk;
  input m_axis_tready;
  input start;
  input [2:0]Q;
  input [5:0]\credit_reg[5] ;
  input \credit_reg[0] ;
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
  wire m_axis_tready;
  wire m_axis_tready_0;
  wire [5:0]p_0_in;
  wire [5:0]p_0_in__0;
  wire [4:0]rd_ptr_reg;
  wire \rd_ptr_reg[0]_0 ;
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
    \FSM_onehot_state[6]_i_2 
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
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'h69)) 
    \credit[1]_i_1 
       (.I0(\credit_reg[5] [0]),
        .I1(\credit[4]_i_2_n_0 ),
        .I2(\credit_reg[5] [1]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT4 #(
    .INIT(16'h78E1)) 
    \credit[2]_i_1 
       (.I0(\credit_reg[5] [0]),
        .I1(\credit[4]_i_2_n_0 ),
        .I2(\credit_reg[5] [2]),
        .I3(\credit_reg[5] [1]),
        .O(D[1]));
  LUT5 #(
    .INIT(32'h7FFE8001)) 
    \credit[3]_i_1 
       (.I0(\credit_reg[5] [0]),
        .I1(\credit[4]_i_2_n_0 ),
        .I2(\credit_reg[5] [1]),
        .I3(\credit_reg[5] [2]),
        .I4(\credit_reg[5] [3]),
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
  LUT6 #(
    .INIT(64'h7000707000000000)) 
    \credit[4]_i_2 
       (.I0(m_axis_tready),
        .I1(dout_vld_reg_0),
        .I2(Q[1]),
        .I3(Q[2]),
        .I4(\credit_reg[5] [5]),
        .I5(\credit_reg[0] ),
        .O(\credit[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h5DFFA200A200A200)) 
    \credit[5]_i_1 
       (.I0(\credit_reg[0] ),
        .I1(\credit_reg[5] [5]),
        .I2(Q[2]),
        .I3(Q[1]),
        .I4(dout_vld_reg_0),
        .I5(m_axis_tready),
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
        .R(\rd_ptr_reg[0]_0 ));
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
        .O(p_0_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rd_ptr[1]_i_1 
       (.I0(rd_ptr_reg[0]),
        .I1(rd_ptr_reg[1]),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \rd_ptr[2]_i_1 
       (.I0(rd_ptr_reg[2]),
        .I1(rd_ptr_reg[1]),
        .I2(rd_ptr_reg[0]),
        .O(p_0_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \rd_ptr[3]_i_1 
       (.I0(rd_ptr_reg[3]),
        .I1(rd_ptr_reg[0]),
        .I2(rd_ptr_reg[1]),
        .I3(rd_ptr_reg[2]),
        .O(p_0_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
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
        .R(\rd_ptr_reg[0]_0 ));
  FDRE \rd_ptr_reg[1] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in[1]),
        .Q(rd_ptr_reg[1]),
        .R(\rd_ptr_reg[0]_0 ));
  FDRE \rd_ptr_reg[2] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in[2]),
        .Q(rd_ptr_reg[2]),
        .R(\rd_ptr_reg[0]_0 ));
  FDRE \rd_ptr_reg[3] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in[3]),
        .Q(rd_ptr_reg[3]),
        .R(\rd_ptr_reg[0]_0 ));
  FDRE \rd_ptr_reg[4] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in[4]),
        .Q(rd_ptr_reg[4]),
        .R(\rd_ptr_reg[0]_0 ));
  FDRE \rd_ptr_reg[5] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in[5]),
        .Q(\rd_ptr_reg_n_0_[5] ),
        .R(\rd_ptr_reg[0]_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \wr_ptr[0]_i_1 
       (.I0(wr_ptr_reg[0]),
        .O(p_0_in__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \wr_ptr[1]_i_1 
       (.I0(wr_ptr_reg[0]),
        .I1(wr_ptr_reg[1]),
        .O(p_0_in__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \wr_ptr[2]_i_1 
       (.I0(wr_ptr_reg[2]),
        .I1(wr_ptr_reg[1]),
        .I2(wr_ptr_reg[0]),
        .O(p_0_in__0[2]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \wr_ptr[3]_i_1 
       (.I0(wr_ptr_reg[3]),
        .I1(wr_ptr_reg[0]),
        .I2(wr_ptr_reg[1]),
        .I3(wr_ptr_reg[2]),
        .O(p_0_in__0[3]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \wr_ptr[4]_i_1 
       (.I0(wr_ptr_reg[4]),
        .I1(wr_ptr_reg[2]),
        .I2(wr_ptr_reg[1]),
        .I3(wr_ptr_reg[0]),
        .I4(wr_ptr_reg[3]),
        .O(p_0_in__0[4]));
  (* \PinAttr:I4:HOLD_DETOUR  = "146" *) 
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
        .R(\rd_ptr_reg[0]_0 ));
  FDRE \wr_ptr_reg[1] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0[1]),
        .Q(wr_ptr_reg[1]),
        .R(\rd_ptr_reg[0]_0 ));
  FDRE \wr_ptr_reg[2] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0[2]),
        .Q(wr_ptr_reg[2]),
        .R(\rd_ptr_reg[0]_0 ));
  FDRE \wr_ptr_reg[3] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0[3]),
        .Q(wr_ptr_reg[3]),
        .R(\rd_ptr_reg[0]_0 ));
  FDRE \wr_ptr_reg[4] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0[4]),
        .Q(wr_ptr_reg[4]),
        .R(\rd_ptr_reg[0]_0 ));
  FDRE \wr_ptr_reg[5] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0[5]),
        .Q(\wr_ptr_reg_n_0_[5] ),
        .R(\rd_ptr_reg[0]_0 ));
endmodule

module softmax_pla_rom
   (d1,
    \idx_a_reg[4] ,
    \idx_a_reg[4]_0 ,
    \idx_a_reg[4]_1 ,
    \idx_a_reg[4]_2 ,
    \idx_a_reg[4]_3 ,
    \idx_a_reg[4]_4 ,
    \idx_a_reg[4]_5 ,
    \idx_a_reg[4]_6 ,
    \idx_a_reg[4]_7 ,
    \idx_a_reg[4]_8 ,
    \idx_a_reg[4]_9 ,
    \idx_a_reg[4]_10 ,
    \idx_a_reg[4]_11 ,
    \idx_a_reg[4]_12 ,
    \idx_a_reg[2] ,
    \idx_a_reg[4]_13 ,
    \idx_a_reg[4]_14 ,
    \idx_a_reg[2]_0 ,
    \idx_a_reg[2]_1 ,
    \idx_a_reg[2]_2 ,
    \idx_a_reg[2]_3 ,
    \idx_a_reg[2]_4 ,
    idx_a);
  output [8:0]d1;
  output \idx_a_reg[4] ;
  output \idx_a_reg[4]_0 ;
  output \idx_a_reg[4]_1 ;
  output \idx_a_reg[4]_2 ;
  output \idx_a_reg[4]_3 ;
  output \idx_a_reg[4]_4 ;
  output \idx_a_reg[4]_5 ;
  output \idx_a_reg[4]_6 ;
  output \idx_a_reg[4]_7 ;
  output \idx_a_reg[4]_8 ;
  output \idx_a_reg[4]_9 ;
  output \idx_a_reg[4]_10 ;
  output \idx_a_reg[4]_11 ;
  output \idx_a_reg[4]_12 ;
  output \idx_a_reg[2] ;
  output \idx_a_reg[4]_13 ;
  output \idx_a_reg[4]_14 ;
  output \idx_a_reg[2]_0 ;
  output \idx_a_reg[2]_1 ;
  output \idx_a_reg[2]_2 ;
  output \idx_a_reg[2]_3 ;
  output \idx_a_reg[2]_4 ;
  input [4:0]idx_a;

  wire [8:0]d1;
  wire [4:0]idx_a;
  wire \idx_a_reg[2] ;
  wire \idx_a_reg[2]_0 ;
  wire \idx_a_reg[2]_1 ;
  wire \idx_a_reg[2]_2 ;
  wire \idx_a_reg[2]_3 ;
  wire \idx_a_reg[2]_4 ;
  wire \idx_a_reg[4] ;
  wire \idx_a_reg[4]_0 ;
  wire \idx_a_reg[4]_1 ;
  wire \idx_a_reg[4]_10 ;
  wire \idx_a_reg[4]_11 ;
  wire \idx_a_reg[4]_12 ;
  wire \idx_a_reg[4]_13 ;
  wire \idx_a_reg[4]_14 ;
  wire \idx_a_reg[4]_2 ;
  wire \idx_a_reg[4]_3 ;
  wire \idx_a_reg[4]_4 ;
  wire \idx_a_reg[4]_5 ;
  wire \idx_a_reg[4]_6 ;
  wire \idx_a_reg[4]_7 ;
  wire \idx_a_reg[4]_8 ;
  wire \idx_a_reg[4]_9 ;

  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h42CC8CC0)) 
    \b_b[0]_i_1 
       (.I0(idx_a[4]),
        .I1(idx_a[3]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
        .O(d1[0]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'h30AA0000)) 
    \b_b[10]_i_1 
       (.I0(idx_a[4]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[3]),
        .O(\idx_a_reg[4]_5 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'hCCE00000)) 
    \b_b[11]_i_1 
       (.I0(idx_a[4]),
        .I1(idx_a[2]),
        .I2(idx_a[1]),
        .I3(idx_a[0]),
        .I4(idx_a[3]),
        .O(\idx_a_reg[4]_6 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'hECC00000)) 
    \b_b[12]_i_1 
       (.I0(idx_a[4]),
        .I1(idx_a[2]),
        .I2(idx_a[1]),
        .I3(idx_a[0]),
        .I4(idx_a[3]),
        .O(\idx_a_reg[4]_7 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \b_b[13]_i_1 
       (.I0(idx_a[2]),
        .I1(idx_a[1]),
        .I2(idx_a[3]),
        .O(\idx_a_reg[2]_2 ));
  LUT4 #(
    .INIT(16'h2000)) 
    \b_b[14]_i_1 
       (.I0(idx_a[2]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[3]),
        .O(\idx_a_reg[2]_1 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \b_b[15]_i_2 
       (.I0(idx_a[2]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[3]),
        .O(\idx_a_reg[2]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h86882862)) 
    \b_b[1]_i_1 
       (.I0(idx_a[4]),
        .I1(idx_a[3]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
        .O(d1[1]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hF484C08C)) 
    \b_b[2]_i_1 
       (.I0(idx_a[1]),
        .I1(idx_a[4]),
        .I2(idx_a[3]),
        .I3(idx_a[2]),
        .I4(idx_a[0]),
        .O(d1[2]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h7C448880)) 
    \b_b[3]_i_2 
       (.I0(idx_a[0]),
        .I1(idx_a[4]),
        .I2(idx_a[3]),
        .I3(idx_a[2]),
        .I4(idx_a[1]),
        .O(d1[3]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h02CAA202)) 
    \b_b[4]_i_1 
       (.I0(idx_a[4]),
        .I1(idx_a[0]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[3]),
        .O(\idx_a_reg[4] ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h332A22A8)) 
    \b_b[5]_i_1 
       (.I0(idx_a[4]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[3]),
        .O(\idx_a_reg[4]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'hC0800080)) 
    \b_b[6]_i_1 
       (.I0(idx_a[4]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[3]),
        .I4(idx_a[2]),
        .O(\idx_a_reg[4]_1 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h032A8A00)) 
    \b_b[7]_i_1 
       (.I0(idx_a[4]),
        .I1(idx_a[1]),
        .I2(idx_a[0]),
        .I3(idx_a[2]),
        .I4(idx_a[3]),
        .O(\idx_a_reg[4]_2 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'hF0A02800)) 
    \b_b[8]_i_1 
       (.I0(idx_a[4]),
        .I1(idx_a[1]),
        .I2(idx_a[0]),
        .I3(idx_a[2]),
        .I4(idx_a[3]),
        .O(\idx_a_reg[4]_3 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'hCF208000)) 
    \b_b[9]_i_1 
       (.I0(idx_a[4]),
        .I1(idx_a[1]),
        .I2(idx_a[0]),
        .I3(idx_a[2]),
        .I4(idx_a[3]),
        .O(\idx_a_reg[4]_4 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hEA2A06CE)) 
    \w_b[0]_i_1 
       (.I0(idx_a[4]),
        .I1(idx_a[3]),
        .I2(idx_a[1]),
        .I3(idx_a[0]),
        .I4(idx_a[2]),
        .O(d1[4]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT5 #(
    .INIT(32'h000E0000)) 
    \w_b[10]_i_1 
       (.I0(idx_a[2]),
        .I1(idx_a[4]),
        .I2(idx_a[0]),
        .I3(idx_a[1]),
        .I4(idx_a[3]),
        .O(\idx_a_reg[2] ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT4 #(
    .INIT(16'hEC00)) 
    \w_b[11]_i_1 
       (.I0(idx_a[4]),
        .I1(idx_a[2]),
        .I2(idx_a[0]),
        .I3(idx_a[3]),
        .O(\idx_a_reg[4]_13 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT5 #(
    .INIT(32'h3A000000)) 
    \w_b[12]_i_1 
       (.I0(idx_a[4]),
        .I1(idx_a[0]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[3]),
        .O(\idx_a_reg[4]_14 ));
  LUT3 #(
    .INIT(8'h20)) 
    \w_b[13]_i_1 
       (.I0(idx_a[2]),
        .I1(idx_a[0]),
        .I2(idx_a[3]),
        .O(\idx_a_reg[2]_4 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT4 #(
    .INIT(16'hA800)) 
    \w_b[14]_i_1 
       (.I0(idx_a[2]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[3]),
        .O(\idx_a_reg[2]_3 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'h046242A0)) 
    \w_b[1]_i_1 
       (.I0(idx_a[4]),
        .I1(idx_a[3]),
        .I2(idx_a[2]),
        .I3(idx_a[1]),
        .I4(idx_a[0]),
        .O(d1[5]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h8484B04C)) 
    \w_b[2]_i_1 
       (.I0(idx_a[0]),
        .I1(idx_a[4]),
        .I2(idx_a[3]),
        .I3(idx_a[2]),
        .I4(idx_a[1]),
        .O(d1[6]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'h006AAA02)) 
    \w_b[3]_i_1 
       (.I0(idx_a[4]),
        .I1(idx_a[3]),
        .I2(idx_a[2]),
        .I3(idx_a[0]),
        .I4(idx_a[1]),
        .O(d1[7]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'hE0A0A0AA)) 
    \w_b[4]_i_1 
       (.I0(idx_a[4]),
        .I1(idx_a[3]),
        .I2(idx_a[2]),
        .I3(idx_a[0]),
        .I4(idx_a[1]),
        .O(d1[8]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT5 #(
    .INIT(32'hCF008820)) 
    \w_b[5]_i_1 
       (.I0(idx_a[4]),
        .I1(idx_a[1]),
        .I2(idx_a[0]),
        .I3(idx_a[2]),
        .I4(idx_a[3]),
        .O(\idx_a_reg[4]_8 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT5 #(
    .INIT(32'hC3800A20)) 
    \w_b[6]_i_1 
       (.I0(idx_a[4]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[3]),
        .O(\idx_a_reg[4]_9 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT5 #(
    .INIT(32'h03208280)) 
    \w_b[7]_i_1 
       (.I0(idx_a[4]),
        .I1(idx_a[0]),
        .I2(idx_a[1]),
        .I3(idx_a[2]),
        .I4(idx_a[3]),
        .O(\idx_a_reg[4]_10 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT5 #(
    .INIT(32'hC8800080)) 
    \w_b[8]_i_1 
       (.I0(idx_a[4]),
        .I1(idx_a[0]),
        .I2(idx_a[2]),
        .I3(idx_a[3]),
        .I4(idx_a[1]),
        .O(\idx_a_reg[4]_11 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT5 #(
    .INIT(32'h3A80C280)) 
    \w_b[9]_i_1 
       (.I0(idx_a[4]),
        .I1(idx_a[1]),
        .I2(idx_a[2]),
        .I3(idx_a[3]),
        .I4(idx_a[0]),
        .O(\idx_a_reg[4]_12 ));
endmodule

module softmax_recip
   (out,
    iss_run,
    \rd_cnt_reg[4] ,
    rd_is_last_reg,
    \FSM_onehot_state_reg[4] ,
    \mul_b_reg[24]_0 ,
    Q,
    iss_run_reg,
    iss_run_reg_0,
    rd_is_last_reg_0,
    rd_is_last_reg_1,
    \rm0_inferred__0/i__carry__4_0 ,
    sel0,
    acc_reg,
    \s_q_reg[13]_0 ,
    \s_q_reg[14]_0 ,
    \s_q_reg[6]_0 ,
    \s_q_reg[15]_0 ,
    \s_q_reg[0]_0 ,
    \s_q_reg[3]_0 ,
    \s_q_reg[4]_0 ,
    \s_q_reg[5]_0 ,
    \s_q_reg[10]_0 ,
    \s_q_reg[12]_0 ,
    \s_q_reg[9]_0 ,
    \s_q_reg[11]_0 ,
    \s_q_reg[1]_0 ,
    \s_q_reg[2]_0 ,
    \s_q_reg[7]_0 ,
    \s_q_reg[8]_0 ,
    in6,
    p_lo_d,
    rd_is_last_reg_2,
    \FSM_sequential_st_reg[0]_0 ,
    clk,
    \it_cnt_reg[2]_0 );
  output [23:0]out;
  output iss_run;
  output \rd_cnt_reg[4] ;
  output rd_is_last_reg;
  output \FSM_onehot_state_reg[4] ;
  output [24:0]\mul_b_reg[24]_0 ;
  input [4:0]Q;
  input iss_run_reg;
  input [0:0]iss_run_reg_0;
  input [7:0]rd_is_last_reg_0;
  input [7:0]rd_is_last_reg_1;
  input [23:0]\rm0_inferred__0/i__carry__4_0 ;
  input [7:0]sel0;
  input [0:0]acc_reg;
  input \s_q_reg[13]_0 ;
  input \s_q_reg[14]_0 ;
  input \s_q_reg[6]_0 ;
  input \s_q_reg[15]_0 ;
  input \s_q_reg[0]_0 ;
  input \s_q_reg[3]_0 ;
  input \s_q_reg[4]_0 ;
  input \s_q_reg[5]_0 ;
  input \s_q_reg[10]_0 ;
  input \s_q_reg[12]_0 ;
  input \s_q_reg[9]_0 ;
  input \s_q_reg[11]_0 ;
  input \s_q_reg[1]_0 ;
  input \s_q_reg[2]_0 ;
  input \s_q_reg[7]_0 ;
  input \s_q_reg[8]_0 ;
  input [23:0]in6;
  input [0:0]p_lo_d;
  input rd_is_last_reg_2;
  input \FSM_sequential_st_reg[0]_0 ;
  input clk;
  input [2:0]\it_cnt_reg[2]_0 ;

  wire \FSM_onehot_state_reg[4] ;
  wire \FSM_sequential_st[0]_i_1_n_0 ;
  wire \FSM_sequential_st[1]_i_1_n_0 ;
  wire \FSM_sequential_st[2]_i_1_n_0 ;
  wire \FSM_sequential_st[2]_i_2_n_0 ;
  wire \FSM_sequential_st[2]_i_3_n_0 ;
  wire \FSM_sequential_st_reg[0]_0 ;
  wire [4:0]Q;
  wire [16:16]acc_p;
  wire [0:0]acc_reg;
  wire clk;
  wire [3:0]\g_lod_legacy.k ;
  wire [3:0]\g_lod_legacy.k_r ;
  wire \g_lod_legacy.k_r[0]_i_2_n_0 ;
  wire \g_lod_legacy.k_r[0]_i_3_n_0 ;
  wire \g_lod_legacy.k_r[0]_i_4_n_0 ;
  wire \g_lod_legacy.k_r[0]_i_5_n_0 ;
  wire \g_lod_legacy.k_r[0]_i_6_n_0 ;
  wire \g_lod_legacy.k_r[1]_i_2_n_0 ;
  wire \g_lod_legacy.k_r[2]_i_2_n_0 ;
  wire \g_lod_legacy.k_r[2]_i_3_n_0 ;
  wire \g_lod_legacy.k_r[2]_i_4_n_0 ;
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
  wire iss_run_reg;
  wire [0:0]iss_run_reg_0;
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
  wire [24:0]\mul_b_reg[24]_0 ;
  (* RTL_KEEP = "true" *) wire [23:0]out;
  wire [0:0]p_lo_d;
  wire \rd_cnt_reg[4] ;
  wire rd_is_last;
  wire rd_is_last_i_10_n_0;
  wire rd_is_last_i_2_n_0;
  wire rd_is_last_i_3_n_0;
  wire rd_is_last_i_4_n_0;
  wire rd_is_last_i_5_n_0;
  wire rd_is_last_i_7_n_0;
  wire rd_is_last_i_8_n_0;
  wire rd_is_last_i_9_n_0;
  wire rd_is_last_reg;
  wire [7:0]rd_is_last_reg_0;
  wire [7:0]rd_is_last_reg_1;
  wire rd_is_last_reg_2;
  wire \rm0_inferred__0/i__carry__0_n_0 ;
  wire \rm0_inferred__0/i__carry__1_n_0 ;
  wire \rm0_inferred__0/i__carry__2_n_0 ;
  wire \rm0_inferred__0/i__carry__3_n_0 ;
  wire [23:0]\rm0_inferred__0/i__carry__4_0 ;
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
  wire \s_q_reg[0]_0 ;
  wire \s_q_reg[10]_0 ;
  wire \s_q_reg[11]_0 ;
  wire \s_q_reg[12]_0 ;
  wire \s_q_reg[13]_0 ;
  wire \s_q_reg[14]_0 ;
  wire \s_q_reg[15]_0 ;
  wire \s_q_reg[1]_0 ;
  wire \s_q_reg[2]_0 ;
  wire \s_q_reg[3]_0 ;
  wire \s_q_reg[4]_0 ;
  wire \s_q_reg[5]_0 ;
  wire \s_q_reg[6]_0 ;
  wire \s_q_reg[7]_0 ;
  wire \s_q_reg[8]_0 ;
  wire \s_q_reg[9]_0 ;
  wire [7:0]sel0;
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

  LUT5 #(
    .INIT(32'h0303C9CC)) 
    \FSM_sequential_st[0]_i_1 
       (.I0(st[1]),
        .I1(st[0]),
        .I2(st[2]),
        .I3(Q[2]),
        .I4(\mul_b[24]_i_1_n_0 ),
        .O(\FSM_sequential_st[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h5155FFFF44400000)) 
    \FSM_sequential_st[1]_i_1 
       (.I0(st[2]),
        .I1(st[0]),
        .I2(\FSM_sequential_st[2]_i_2_n_0 ),
        .I3(\it_cnt_reg_n_0_[0] ),
        .I4(\FSM_sequential_st[2]_i_3_n_0 ),
        .I5(st[1]),
        .O(\FSM_sequential_st[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000FFFF08020000)) 
    \FSM_sequential_st[2]_i_1 
       (.I0(st[0]),
        .I1(st[1]),
        .I2(\FSM_sequential_st[2]_i_2_n_0 ),
        .I3(\it_cnt_reg_n_0_[0] ),
        .I4(\FSM_sequential_st[2]_i_3_n_0 ),
        .I5(st[2]),
        .O(\FSM_sequential_st[2]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \FSM_sequential_st[2]_i_2 
       (.I0(\it_cnt_reg_n_0_[2] ),
        .I1(\it_cnt_reg_n_0_[1] ),
        .O(\FSM_sequential_st[2]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF1510)) 
    \FSM_sequential_st[2]_i_3 
       (.I0(st[1]),
        .I1(st[0]),
        .I2(st[2]),
        .I3(Q[2]),
        .I4(\mul_b[24]_i_1_n_0 ),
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
    .INIT(64'hFFFFFFFF10111105)) 
    \g_lod_legacy.k_r[0]_i_1 
       (.I0(\g_lod_legacy.k_r[0]_i_2_n_0 ),
        .I1(sel0[4]),
        .I2(sel0[3]),
        .I3(\g_lod_legacy.k_r[2]_i_3_n_0 ),
        .I4(sel0[2]),
        .I5(\g_lod_legacy.k_r[0]_i_3_n_0 ),
        .O(\g_lod_legacy.k [0]));
  LUT6 #(
    .INIT(64'h555555575555DFF7)) 
    \g_lod_legacy.k_r[0]_i_2 
       (.I0(\g_lod_legacy.k_r[2]_i_4_n_0 ),
        .I1(sel0[0]),
        .I2(acc_reg),
        .I3(\g_lod_legacy.k_r[0]_i_4_n_0 ),
        .I4(\g_lod_legacy.k_r[0]_i_5_n_0 ),
        .I5(sel0[1]),
        .O(\g_lod_legacy.k_r[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFE00FE0100)) 
    \g_lod_legacy.k_r[0]_i_3 
       (.I0(\g_lod_legacy.k_r[3]_i_4_n_0 ),
        .I1(\g_lod_legacy.k_r[0]_i_6_n_0 ),
        .I2(\g_lod_legacy.k_r[0]_i_5_n_0 ),
        .I3(sel0[6]),
        .I4(sel0[5]),
        .I5(sel0[7]),
        .O(\g_lod_legacy.k_r[0]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \g_lod_legacy.k_r[0]_i_4 
       (.I0(\g_lod_legacy.k_r[3]_i_8_n_0 ),
        .I1(\g_lod_legacy.k_r[3]_i_7_n_0 ),
        .I2(\g_lod_legacy.k_r[3]_i_6_n_0 ),
        .I3(\g_lod_legacy.k_r[3]_i_5_n_0 ),
        .O(\g_lod_legacy.k_r[0]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hFE)) 
    \g_lod_legacy.k_r[0]_i_5 
       (.I0(sel0[4]),
        .I1(sel0[2]),
        .I2(sel0[3]),
        .O(\g_lod_legacy.k_r[0]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \g_lod_legacy.k_r[0]_i_6 
       (.I0(sel0[1]),
        .I1(sel0[0]),
        .O(\g_lod_legacy.k_r[0]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAAAAB)) 
    \g_lod_legacy.k_r[1]_i_1 
       (.I0(\g_lod_legacy.k_r[2]_i_2_n_0 ),
        .I1(\g_lod_legacy.k_r[1]_i_2_n_0 ),
        .I2(sel0[7]),
        .I3(sel0[6]),
        .I4(sel0[5]),
        .O(\g_lod_legacy.k [1]));
  LUT6 #(
    .INIT(64'h00000001FFFFABAD)) 
    \g_lod_legacy.k_r[1]_i_2 
       (.I0(sel0[2]),
        .I1(sel0[0]),
        .I2(sel0[1]),
        .I3(\g_lod_legacy.k_r[3]_i_4_n_0 ),
        .I4(sel0[3]),
        .I5(sel0[4]),
        .O(\g_lod_legacy.k_r[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFEFAAAAAAAAA)) 
    \g_lod_legacy.k_r[2]_i_1 
       (.I0(\g_lod_legacy.k_r[2]_i_2_n_0 ),
        .I1(\g_lod_legacy.k_r[2]_i_3_n_0 ),
        .I2(sel0[3]),
        .I3(sel0[2]),
        .I4(sel0[4]),
        .I5(\g_lod_legacy.k_r[2]_i_4_n_0 ),
        .O(\g_lod_legacy.k [2]));
  LUT5 #(
    .INIT(32'h00005052)) 
    \g_lod_legacy.k_r[2]_i_2 
       (.I0(sel0[6]),
        .I1(\g_lod_legacy.k_r[3]_i_4_n_0 ),
        .I2(sel0[5]),
        .I3(\g_lod_legacy.k_r[3]_i_3_n_0 ),
        .I4(sel0[7]),
        .O(\g_lod_legacy.k_r[2]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hFE)) 
    \g_lod_legacy.k_r[2]_i_3 
       (.I0(sel0[0]),
        .I1(sel0[1]),
        .I2(\g_lod_legacy.k_r[3]_i_4_n_0 ),
        .O(\g_lod_legacy.k_r[2]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h01)) 
    \g_lod_legacy.k_r[2]_i_4 
       (.I0(sel0[7]),
        .I1(sel0[6]),
        .I2(sel0[5]),
        .O(\g_lod_legacy.k_r[2]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h0004)) 
    \g_lod_legacy.k_r[3]_i_1 
       (.I0(st[2]),
        .I1(Q[2]),
        .I2(st[1]),
        .I3(st[0]),
        .O(s_q_0));
  LUT5 #(
    .INIT(32'hFFFEAAAA)) 
    \g_lod_legacy.k_r[3]_i_2 
       (.I0(sel0[7]),
        .I1(\g_lod_legacy.k_r[3]_i_3_n_0 ),
        .I2(sel0[5]),
        .I3(\g_lod_legacy.k_r[3]_i_4_n_0 ),
        .I4(sel0[6]),
        .O(\g_lod_legacy.k [3]));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \g_lod_legacy.k_r[3]_i_3 
       (.I0(sel0[0]),
        .I1(sel0[1]),
        .I2(sel0[3]),
        .I3(sel0[2]),
        .I4(sel0[4]),
        .O(\g_lod_legacy.k_r[3]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \g_lod_legacy.k_r[3]_i_4 
       (.I0(acc_reg),
        .I1(\g_lod_legacy.k_r[3]_i_5_n_0 ),
        .I2(\g_lod_legacy.k_r[3]_i_6_n_0 ),
        .I3(\g_lod_legacy.k_r[3]_i_7_n_0 ),
        .I4(\g_lod_legacy.k_r[3]_i_8_n_0 ),
        .O(\g_lod_legacy.k_r[3]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \g_lod_legacy.k_r[3]_i_5 
       (.I0(\s_q_reg[0]_0 ),
        .I1(\s_q_reg[3]_0 ),
        .I2(\s_q_reg[4]_0 ),
        .I3(\s_q_reg[5]_0 ),
        .O(\g_lod_legacy.k_r[3]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \g_lod_legacy.k_r[3]_i_6 
       (.I0(\s_q_reg[13]_0 ),
        .I1(\s_q_reg[14]_0 ),
        .I2(\s_q_reg[6]_0 ),
        .I3(\s_q_reg[15]_0 ),
        .O(\g_lod_legacy.k_r[3]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \g_lod_legacy.k_r[3]_i_7 
       (.I0(\s_q_reg[1]_0 ),
        .I1(\s_q_reg[2]_0 ),
        .I2(\s_q_reg[7]_0 ),
        .I3(\s_q_reg[8]_0 ),
        .O(\g_lod_legacy.k_r[3]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \g_lod_legacy.k_r[3]_i_8 
       (.I0(\s_q_reg[10]_0 ),
        .I1(\s_q_reg[12]_0 ),
        .I2(\s_q_reg[9]_0 ),
        .I3(\s_q_reg[11]_0 ),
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
        .I1(\rm0_inferred__0/i__carry__4_0 [7]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry__0_i_1_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry__0_i_2
       (.I0(out[6]),
        .I1(\rm0_inferred__0/i__carry__4_0 [6]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry__0_i_2_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry__0_i_3
       (.I0(out[5]),
        .I1(\rm0_inferred__0/i__carry__4_0 [5]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry__0_i_3_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry__0_i_4
       (.I0(out[4]),
        .I1(\rm0_inferred__0/i__carry__4_0 [4]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry__0_i_4_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry__1_i_1
       (.I0(out[11]),
        .I1(\rm0_inferred__0/i__carry__4_0 [11]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry__1_i_1_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry__1_i_2
       (.I0(out[10]),
        .I1(\rm0_inferred__0/i__carry__4_0 [10]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry__1_i_2_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry__1_i_3
       (.I0(out[9]),
        .I1(\rm0_inferred__0/i__carry__4_0 [9]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry__1_i_3_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry__1_i_4
       (.I0(out[8]),
        .I1(\rm0_inferred__0/i__carry__4_0 [8]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry__1_i_4_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry__2_i_1
       (.I0(out[15]),
        .I1(\rm0_inferred__0/i__carry__4_0 [15]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry__2_i_1_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry__2_i_2
       (.I0(out[14]),
        .I1(\rm0_inferred__0/i__carry__4_0 [14]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry__2_i_2_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry__2_i_3
       (.I0(out[13]),
        .I1(\rm0_inferred__0/i__carry__4_0 [13]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry__2_i_3_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry__2_i_4
       (.I0(out[12]),
        .I1(\rm0_inferred__0/i__carry__4_0 [12]),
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
        .I4(\rm0_inferred__0/i__carry__4_0 [19]),
        .O(i__carry__3_i_1_n_0));
  LUT5 #(
    .INIT(32'hAAA6AAAA)) 
    i__carry__3_i_2
       (.I0(out[18]),
        .I1(\wcnt_reg_n_0_[2] ),
        .I2(\wcnt_reg_n_0_[1] ),
        .I3(\wcnt_reg_n_0_[0] ),
        .I4(\rm0_inferred__0/i__carry__4_0 [18]),
        .O(i__carry__3_i_2_n_0));
  LUT5 #(
    .INIT(32'hAAA6AAAA)) 
    i__carry__3_i_3
       (.I0(out[17]),
        .I1(\wcnt_reg_n_0_[2] ),
        .I2(\wcnt_reg_n_0_[1] ),
        .I3(\wcnt_reg_n_0_[0] ),
        .I4(\rm0_inferred__0/i__carry__4_0 [17]),
        .O(i__carry__3_i_3_n_0));
  LUT5 #(
    .INIT(32'hAAA6AAAA)) 
    i__carry__3_i_4
       (.I0(out[16]),
        .I1(\wcnt_reg_n_0_[2] ),
        .I2(\wcnt_reg_n_0_[1] ),
        .I3(\wcnt_reg_n_0_[0] ),
        .I4(\rm0_inferred__0/i__carry__4_0 [16]),
        .O(i__carry__3_i_4_n_0));
  LUT5 #(
    .INIT(32'hAAA6AAAA)) 
    i__carry__4_i_1
       (.I0(out[23]),
        .I1(\wcnt_reg_n_0_[2] ),
        .I2(\wcnt_reg_n_0_[1] ),
        .I3(\wcnt_reg_n_0_[0] ),
        .I4(\rm0_inferred__0/i__carry__4_0 [23]),
        .O(i__carry__4_i_1_n_0));
  LUT5 #(
    .INIT(32'hAAA6AAAA)) 
    i__carry__4_i_2
       (.I0(out[22]),
        .I1(\wcnt_reg_n_0_[2] ),
        .I2(\wcnt_reg_n_0_[1] ),
        .I3(\wcnt_reg_n_0_[0] ),
        .I4(\rm0_inferred__0/i__carry__4_0 [22]),
        .O(i__carry__4_i_2_n_0));
  LUT5 #(
    .INIT(32'hAAA6AAAA)) 
    i__carry__4_i_3
       (.I0(out[21]),
        .I1(\wcnt_reg_n_0_[2] ),
        .I2(\wcnt_reg_n_0_[1] ),
        .I3(\wcnt_reg_n_0_[0] ),
        .I4(\rm0_inferred__0/i__carry__4_0 [21]),
        .O(i__carry__4_i_3_n_0));
  LUT5 #(
    .INIT(32'hAAA6AAAA)) 
    i__carry__4_i_4
       (.I0(out[20]),
        .I1(\wcnt_reg_n_0_[2] ),
        .I2(\wcnt_reg_n_0_[1] ),
        .I3(\wcnt_reg_n_0_[0] ),
        .I4(\rm0_inferred__0/i__carry__4_0 [20]),
        .O(i__carry__4_i_4_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry_i_1
       (.I0(out[3]),
        .I1(\rm0_inferred__0/i__carry__4_0 [3]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry_i_1_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry_i_2
       (.I0(out[2]),
        .I1(\rm0_inferred__0/i__carry__4_0 [2]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry_i_2_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry_i_3
       (.I0(out[1]),
        .I1(\rm0_inferred__0/i__carry__4_0 [1]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry_i_3_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    i__carry_i_4
       (.I0(out[0]),
        .I1(\rm0_inferred__0/i__carry__4_0 [0]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(i__carry_i_4_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFF4500FF00)) 
    iss_run_i_1
       (.I0(Q[3]),
        .I1(iss_run_reg_0),
        .I2(Q[0]),
        .I3(iss_run_reg),
        .I4(rd_is_last_reg_2),
        .I5(iss_run),
        .O(\FSM_onehot_state_reg[4] ));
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
    .INIT(64'h0202020202020E02)) 
    \mul_b[24]_i_1 
       (.I0(st[0]),
        .I1(st[1]),
        .I2(st[2]),
        .I3(\wcnt_reg_n_0_[2] ),
        .I4(\wcnt_reg_n_0_[1] ),
        .I5(\wcnt_reg_n_0_[0] ),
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
  LUT5 #(
    .INIT(32'hABAAAAAA)) 
    \rd_cnt[7]_i_1 
       (.I0(Q[4]),
        .I1(st[1]),
        .I2(st[0]),
        .I3(st[2]),
        .I4(Q[1]),
        .O(iss_run));
  LUT5 #(
    .INIT(32'h80000000)) 
    \rd_cnt[7]_i_3 
       (.I0(rd_is_last_reg_1[4]),
        .I1(rd_is_last_reg_1[3]),
        .I2(rd_is_last_reg_1[1]),
        .I3(rd_is_last_reg_1[0]),
        .I4(rd_is_last_reg_1[2]),
        .O(\rd_cnt_reg[4] ));
  LUT6 #(
    .INIT(64'hFF04FFFFFF040000)) 
    rd_is_last_i_1
       (.I0(rd_is_last_i_2_n_0),
        .I1(rd_is_last_i_3_n_0),
        .I2(rd_is_last_i_4_n_0),
        .I3(rd_is_last_i_5_n_0),
        .I4(rd_is_last),
        .I5(rd_is_last_reg_2),
        .O(rd_is_last_reg));
  LUT4 #(
    .INIT(16'hFFFE)) 
    rd_is_last_i_10
       (.I0(rd_is_last_reg_0[6]),
        .I1(rd_is_last_reg_0[4]),
        .I2(rd_is_last_reg_0[7]),
        .I3(rd_is_last_reg_0[5]),
        .O(rd_is_last_i_10_n_0));
  LUT6 #(
    .INIT(64'hE7777BBBBDDDDEEE)) 
    rd_is_last_i_2
       (.I0(rd_is_last_reg_0[6]),
        .I1(rd_is_last_reg_1[7]),
        .I2(rd_is_last_reg_1[5]),
        .I3(\rd_cnt_reg[4] ),
        .I4(rd_is_last_reg_1[6]),
        .I5(rd_is_last_reg_0[7]),
        .O(rd_is_last_i_2_n_0));
  LUT6 #(
    .INIT(64'h4001104004100104)) 
    rd_is_last_i_3
       (.I0(rd_is_last_i_7_n_0),
        .I1(rd_is_last_reg_0[2]),
        .I2(rd_is_last_reg_1[3]),
        .I3(rd_is_last_i_8_n_0),
        .I4(rd_is_last_reg_1[2]),
        .I5(rd_is_last_reg_0[3]),
        .O(rd_is_last_i_3_n_0));
  LUT5 #(
    .INIT(32'h7EB7DBED)) 
    rd_is_last_i_4
       (.I0(rd_is_last_reg_0[4]),
        .I1(rd_is_last_reg_1[5]),
        .I2(rd_is_last_i_9_n_0),
        .I3(rd_is_last_reg_1[4]),
        .I4(rd_is_last_reg_0[5]),
        .O(rd_is_last_i_4_n_0));
  LUT6 #(
    .INIT(64'h0000000000000002)) 
    rd_is_last_i_5
       (.I0(iss_run),
        .I1(rd_is_last_i_10_n_0),
        .I2(rd_is_last_reg_0[1]),
        .I3(rd_is_last_reg_0[3]),
        .I4(rd_is_last_reg_0[0]),
        .I5(rd_is_last_reg_0[2]),
        .O(rd_is_last_i_5_n_0));
  LUT5 #(
    .INIT(32'hEEEEAAEA)) 
    rd_is_last_i_6
       (.I0(iss_run),
        .I1(iss_run_reg),
        .I2(Q[0]),
        .I3(iss_run_reg_0),
        .I4(Q[3]),
        .O(rd_is_last));
  LUT5 #(
    .INIT(32'hFDEFEFFD)) 
    rd_is_last_i_7
       (.I0(rd_is_last_reg_0[0]),
        .I1(iss_run),
        .I2(rd_is_last_reg_1[0]),
        .I3(rd_is_last_reg_1[1]),
        .I4(rd_is_last_reg_0[1]),
        .O(rd_is_last_i_7_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    rd_is_last_i_8
       (.I0(rd_is_last_reg_1[0]),
        .I1(rd_is_last_reg_1[1]),
        .O(rd_is_last_i_8_n_0));
  LUT4 #(
    .INIT(16'h7FFF)) 
    rd_is_last_i_9
       (.I0(rd_is_last_reg_1[2]),
        .I1(rd_is_last_reg_1[0]),
        .I2(rd_is_last_reg_1[1]),
        .I3(rd_is_last_reg_1[3]),
        .O(rd_is_last_i_9_n_0));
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
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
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
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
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
       (.I0(acc_reg),
        .I1(guard),
        .O(acc_p));
  LUT5 #(
    .INIT(32'h00000004)) 
    \s_q[16]_i_2 
       (.I0(acc_reg),
        .I1(\g_lod_legacy.k_r[2]_i_4_n_0 ),
        .I2(\g_lod_legacy.k_r[0]_i_5_n_0 ),
        .I3(sel0[1]),
        .I4(sel0[0]),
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
        .D(\s_q_reg[0]_0 ),
        .Q(s_q[0]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[10] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[10]_0 ),
        .Q(s_q[10]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[11] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[11]_0 ),
        .Q(s_q[11]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[12] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[12]_0 ),
        .Q(s_q[12]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[13] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[13]_0 ),
        .Q(s_q[13]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[14] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[14]_0 ),
        .Q(s_q[14]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[15] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[15]_0 ),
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
        .D(sel0[0]),
        .Q(s_q[17]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[18] 
       (.C(clk),
        .CE(s_q_0),
        .D(sel0[1]),
        .Q(s_q[18]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[19] 
       (.C(clk),
        .CE(s_q_0),
        .D(sel0[2]),
        .Q(s_q[19]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[1] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[1]_0 ),
        .Q(s_q[1]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[20] 
       (.C(clk),
        .CE(s_q_0),
        .D(sel0[3]),
        .Q(s_q[20]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[21] 
       (.C(clk),
        .CE(s_q_0),
        .D(sel0[4]),
        .Q(s_q[21]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[22] 
       (.C(clk),
        .CE(s_q_0),
        .D(sel0[5]),
        .Q(s_q[22]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[23] 
       (.C(clk),
        .CE(s_q_0),
        .D(sel0[6]),
        .Q(s_q[23]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[24] 
       (.C(clk),
        .CE(s_q_0),
        .D(sel0[7]),
        .Q(s_q[24]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[2] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[2]_0 ),
        .Q(s_q[2]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[3] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[3]_0 ),
        .Q(s_q[3]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[4] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[4]_0 ),
        .Q(s_q[4]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[5] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[5]_0 ),
        .Q(s_q[5]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[6] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[6]_0 ),
        .Q(s_q[6]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[7] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[7]_0 ),
        .Q(s_q[7]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[8] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[8]_0 ),
        .Q(s_q[8]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[9] 
       (.C(clk),
        .CE(s_q_0),
        .D(\s_q_reg[9]_0 ),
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
    sat_reg_1,
    last_o_reg_0,
    SS,
    clk,
    E,
    ml,
    Q,
    start,
    sat_cnt,
    err_sat_reg,
    err_sat,
    D);
  output [0:0]vld_o_reg_0;
  output [8:0]wr_data;
  output sat_reg_0;
  output sat_reg_1;
  input last_o_reg_0;
  input [0:0]SS;
  input clk;
  input [0:0]E;
  input [0:0]ml;
  input [6:0]Q;
  input start;
  input [15:0]sat_cnt;
  input err_sat_reg;
  input err_sat;
  input [7:0]D;

  wire [7:0]D;
  wire [0:0]E;
  wire [6:0]Q;
  wire [0:0]SS;
  wire clk;
  wire err_sat;
  wire err_sat_i_2_n_0;
  wire err_sat_i_3_n_0;
  wire err_sat_i_4_n_0;
  wire err_sat_reg;
  wire last_o0;
  wire last_o_reg_0;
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
  wire [0:0]vld_o_reg_0;
  wire [8:0]wr_data;

  LUT6 #(
    .INIT(64'hAFBF3333AF8F0000)) 
    err_sat_i_1
       (.I0(err_sat_i_2_n_0),
        .I1(err_sat_reg),
        .I2(err_sat_i_3_n_0),
        .I3(err_sat_i_4_n_0),
        .I4(rq_sat),
        .I5(err_sat),
        .O(sat_reg_1));
  LUT4 #(
    .INIT(16'hFFF4)) 
    err_sat_i_2
       (.I0(start),
        .I1(Q[0]),
        .I2(Q[5]),
        .I3(Q[6]),
        .O(err_sat_i_2_n_0));
  LUT4 #(
    .INIT(16'h0001)) 
    err_sat_i_3
       (.I0(Q[4]),
        .I1(Q[3]),
        .I2(Q[2]),
        .I3(Q[1]),
        .O(err_sat_i_3_n_0));
  LUT3 #(
    .INIT(8'hFE)) 
    err_sat_i_4
       (.I0(Q[5]),
        .I1(Q[0]),
        .I2(Q[6]),
        .O(err_sat_i_4_n_0));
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
        .R(last_o_reg_0));
  FDRE vld_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(E),
        .Q(vld_o_reg_0),
        .R(last_o_reg_0));
endmodule

module softmax_sub_clamp
   (sc_vld,
    sc_zero,
    CO,
    O,
    zero_reg_0,
    \u_reg[12]_0 ,
    last_a0,
    idx_a0,
    last_o_reg_0,
    E,
    clk,
    zero_reg_1,
    Q,
    S,
    \u_reg[11]_0 ,
    \u_reg[11]_1 ,
    l1,
    zero_a,
    D);
  output sc_vld;
  output sc_zero;
  output [0:0]CO;
  output [0:0]O;
  output zero_reg_0;
  output [7:0]\u_reg[12]_0 ;
  output last_a0;
  output idx_a0;
  input last_o_reg_0;
  input [0:0]E;
  input clk;
  input zero_reg_1;
  input [6:0]Q;
  input [3:0]S;
  input [0:0]\u_reg[11]_0 ;
  input [3:0]\u_reg[11]_1 ;
  input l1;
  input zero_a;
  input [0:0]D;

  wire [0:0]CO;
  wire [0:0]D;
  wire [0:0]E;
  wire [0:0]O;
  wire [6:0]Q;
  wire [3:0]S;
  wire clk;
  wire idx_a0;
  wire l1;
  wire last_a0;
  wire last_o0;
  wire last_o_reg_0;
  wire s_carry__0_n_5;
  wire s_carry__0_n_6;
  wire s_carry__0_n_7;
  wire s_carry_n_0;
  wire s_carry_n_4;
  wire s_carry_n_5;
  wire s_carry_n_6;
  wire s_carry_n_7;
  wire sc_last;
  wire sc_vld;
  wire sc_zero;
  wire [0:0]\u_reg[11]_0 ;
  wire [3:0]\u_reg[11]_1 ;
  wire [7:0]\u_reg[12]_0 ;
  wire zero_a;
  wire zero_reg_0;
  wire zero_reg_1;
  wire [2:0]NLW_s_carry_CO_UNCONNECTED;
  wire [2:0]NLW_s_carry__0_CO_UNCONNECTED;

  LUT2 #(
    .INIT(4'h2)) 
    \idx_a[4]_i_2 
       (.I0(sc_vld),
        .I1(sc_zero),
        .O(idx_a0));
  LUT2 #(
    .INIT(4'h8)) 
    \last_d_reg_srl4___g_exp.u_exp_g_pla.u_pla_last_d_reg_r_i_1 
       (.I0(sc_vld),
        .I1(sc_last),
        .O(last_a0));
  LUT2 #(
    .INIT(4'h8)) 
    last_o_i_1__0
       (.I0(E),
        .I1(l1),
        .O(last_o0));
  FDRE last_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(last_o0),
        .Q(sc_last),
        .R(last_o_reg_0));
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
        .DI({\u_reg[11]_0 ,Q[6:4]}),
        .O({O,s_carry__0_n_5,s_carry__0_n_6,s_carry__0_n_7}),
        .S(\u_reg[11]_1 ));
  FDRE \u_reg[10] 
       (.C(clk),
        .CE(E),
        .D(s_carry__0_n_6),
        .Q(\u_reg[12]_0 [5]),
        .R(1'b0));
  FDRE \u_reg[11] 
       (.C(clk),
        .CE(E),
        .D(s_carry__0_n_5),
        .Q(\u_reg[12]_0 [6]),
        .R(1'b0));
  FDRE \u_reg[12] 
       (.C(clk),
        .CE(E),
        .D(D),
        .Q(\u_reg[12]_0 [7]),
        .R(1'b0));
  FDRE \u_reg[5] 
       (.C(clk),
        .CE(E),
        .D(s_carry_n_7),
        .Q(\u_reg[12]_0 [0]),
        .R(1'b0));
  FDRE \u_reg[6] 
       (.C(clk),
        .CE(E),
        .D(s_carry_n_6),
        .Q(\u_reg[12]_0 [1]),
        .R(1'b0));
  FDRE \u_reg[7] 
       (.C(clk),
        .CE(E),
        .D(s_carry_n_5),
        .Q(\u_reg[12]_0 [2]),
        .R(1'b0));
  FDRE \u_reg[8] 
       (.C(clk),
        .CE(E),
        .D(s_carry_n_4),
        .Q(\u_reg[12]_0 [3]),
        .R(1'b0));
  FDRE \u_reg[9] 
       (.C(clk),
        .CE(E),
        .D(s_carry__0_n_7),
        .Q(\u_reg[12]_0 [4]),
        .R(1'b0));
  FDRE vld_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(E),
        .Q(sc_vld),
        .R(last_o_reg_0));
  LUT3 #(
    .INIT(8'hB8)) 
    zero_a_i_1
       (.I0(sc_zero),
        .I1(sc_vld),
        .I2(zero_a),
        .O(zero_reg_0));
  FDRE zero_reg
       (.C(clk),
        .CE(E),
        .D(zero_reg_1),
        .Q(sc_zero),
        .R(1'b0));
endmodule

(* ECO_CHECKSUM = "9d8684e5" *) (* EN_ANY_ON = "1'b0" *) (* EN_DIRECT_LUT = "0" *) 
(* EN_DLUT = "1'b0" *) (* EN_EXP_UNIT = "1'b1" *) (* EN_IEXP = "1'b0" *) 
(* EN_MASK = "0" *) (* EN_ONLINE = "0" *) (* EN_ON_B2 = "1'b0" *) 
(* EN_ON_NAT = "1'b0" *) (* EN_PLA = "1'b1" *) (* EN_TOP1 = "0" *) 
(* FIFO_AW = "5" *) (* FIX_H = "1" *) (* FIX_H_V = "1" *) 
(* FIX_MODE = "0" *) (* FIX_MODE_V = "0" *) (* IB_DW = "8" *) 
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

  wire \FSM_onehot_state_reg_n_0_[4] ;
  wire [0:0]acc;
  wire acc0;
  wire [16:16]acc_reg;
  wire \acc_reg_n_0_[0] ;
  wire \acc_reg_n_0_[10] ;
  wire \acc_reg_n_0_[11] ;
  wire \acc_reg_n_0_[12] ;
  wire \acc_reg_n_0_[13] ;
  wire \acc_reg_n_0_[14] ;
  wire \acc_reg_n_0_[15] ;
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
  wire done;
  wire err_sat;
  wire err_tlast;
  wire err_tlast_i_1_n_0;
  wire \g_exp.u_exp_n_0 ;
  wire \g_exp.u_exp_n_1 ;
  wire \g_exp.u_exp_n_2 ;
  wire \g_exp.u_exp_n_24 ;
  wire \g_exp.u_exp_n_25 ;
  wire \g_exp.u_exp_n_26 ;
  wire \g_exp.u_exp_n_27 ;
  wire \g_exp.u_exp_n_28 ;
  wire \g_exp.u_exp_n_29 ;
  wire \g_exp.u_exp_n_3 ;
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
  wire \g_exp.u_exp_n_50 ;
  wire \g_sub.u_sub/u0 ;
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
  wire [7:0]max_q;
  wire [3:3]ml;
  wire \ml_reg[1]_srl2___g_exp.u_exp_g_pla.u_pla_last_b_reg_r_n_0 ;
  wire \ml_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r_n_0 ;
  wire [16:0]mul_b;
  wire [3:3]mv;
  wire mv0;
  wire \mv_reg[1]_srl2___g_exp.u_exp_g_pla.u_pla_last_b_reg_r_n_0 ;
  wire \mv_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r_n_0 ;
  wire [0:0]n_last;
  wire [7:0]n_last_c;
  wire [7:0]n_last_cfg;
  wire \n_last_cfg[1]_i_1_n_0 ;
  wire \n_last_cfg[2]_i_1_n_0 ;
  wire \n_last_cfg[3]_i_1_n_0 ;
  wire \n_last_cfg[4]_i_1_n_0 ;
  wire \n_last_cfg[5]_i_1_n_0 ;
  wire \n_last_cfg[5]_i_2_n_0 ;
  wire \n_last_cfg[6]_i_2_n_0 ;
  wire \n_last_cfg[6]_i_3_n_0 ;
  wire \n_last_cfg[6]_i_4_n_0 ;
  wire \n_last_cfg[6]_i_5_n_0 ;
  wire \n_last_cfg[7]_i_3_n_0 ;
  wire \n_last_reg_n_0_[0] ;
  wire \n_last_reg_n_0_[1] ;
  wire \n_last_reg_n_0_[2] ;
  wire \n_last_reg_n_0_[3] ;
  wire \n_last_reg_n_0_[4] ;
  wire \n_last_reg_n_0_[5] ;
  wire \n_last_reg_n_0_[6] ;
  wire \n_last_reg_n_0_[7] ;
  wire p_0_in13_in;
  wire p_0_in2_in;
  wire p_0_in3_in;
  wire [0:0]p_2_out;
  wire [16:16]p_lo_d;
  wire [7:0]raddr;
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
  wire u_in_buf_n_14;
  wire u_in_buf_n_15;
  wire u_in_buf_n_16;
  wire u_in_buf_n_17;
  wire u_in_buf_n_3;
  wire u_in_buf_n_4;
  wire u_in_buf_n_5;
  wire u_in_buf_n_6;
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
  wire u_mul_n_25;
  wire u_mul_n_3;
  wire u_mul_n_4;
  wire u_mul_n_5;
  wire u_mul_n_6;
  wire u_mul_n_7;
  wire u_mul_n_8;
  wire u_mul_n_9;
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
  wire u_requant_n_10;
  wire u_requant_n_11;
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
        .CE(\g_exp.u_exp_n_3 ),
        .D(st_out),
        .Q(p_0_in3_in),
        .S(\g_exp.u_exp_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_EXP:0010000,S_SUM:0001000,S_RECIP:0000100,S_OUT:0000010," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[1] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_3 ),
        .D(p_0_in2_in),
        .Q(st_out),
        .R(\g_exp.u_exp_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_EXP:0010000,S_SUM:0001000,S_RECIP:0000100,S_OUT:0000010," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[2] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_3 ),
        .D(recip_start),
        .Q(p_0_in2_in),
        .R(\g_exp.u_exp_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_EXP:0010000,S_SUM:0001000,S_RECIP:0000100,S_OUT:0000010," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[3] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_3 ),
        .D(\FSM_onehot_state_reg_n_0_[4] ),
        .Q(recip_start),
        .R(\g_exp.u_exp_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_EXP:0010000,S_SUM:0001000,S_RECIP:0000100,S_OUT:0000010," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[4] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_3 ),
        .D(acc),
        .Q(\FSM_onehot_state_reg_n_0_[4] ),
        .R(\g_exp.u_exp_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_EXP:0010000,S_SUM:0001000,S_RECIP:0000100,S_OUT:0000010," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[5] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_3 ),
        .D(p_0_in13_in),
        .Q(acc),
        .R(\g_exp.u_exp_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_EXP:0010000,S_SUM:0001000,S_RECIP:0000100,S_OUT:0000010," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[6] 
       (.C(clk),
        .CE(\g_exp.u_exp_n_3 ),
        .D(p_0_in3_in),
        .Q(p_0_in13_in),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \acc_reg[0] 
       (.C(clk),
        .CE(acc0),
        .D(\g_exp.u_exp_n_27 ),
        .Q(\acc_reg_n_0_[0] ),
        .R(acc));
  FDRE \acc_reg[10] 
       (.C(clk),
        .CE(acc0),
        .D(\g_exp.u_exp_n_33 ),
        .Q(\acc_reg_n_0_[10] ),
        .R(acc));
  FDRE \acc_reg[11] 
       (.C(clk),
        .CE(acc0),
        .D(\g_exp.u_exp_n_32 ),
        .Q(\acc_reg_n_0_[11] ),
        .R(acc));
  FDRE \acc_reg[12] 
       (.C(clk),
        .CE(acc0),
        .D(\g_exp.u_exp_n_39 ),
        .Q(\acc_reg_n_0_[12] ),
        .R(acc));
  FDRE \acc_reg[13] 
       (.C(clk),
        .CE(acc0),
        .D(\g_exp.u_exp_n_38 ),
        .Q(\acc_reg_n_0_[13] ),
        .R(acc));
  FDRE \acc_reg[14] 
       (.C(clk),
        .CE(acc0),
        .D(\g_exp.u_exp_n_37 ),
        .Q(\acc_reg_n_0_[14] ),
        .R(acc));
  FDRE \acc_reg[15] 
       (.C(clk),
        .CE(acc0),
        .D(\g_exp.u_exp_n_36 ),
        .Q(\acc_reg_n_0_[15] ),
        .R(acc));
  FDRE \acc_reg[16] 
       (.C(clk),
        .CE(acc0),
        .D(\g_exp.u_exp_n_43 ),
        .Q(acc_reg),
        .R(acc));
  FDRE \acc_reg[17] 
       (.C(clk),
        .CE(acc0),
        .D(\g_exp.u_exp_n_42 ),
        .Q(sel0[1]),
        .R(acc));
  FDRE \acc_reg[18] 
       (.C(clk),
        .CE(acc0),
        .D(\g_exp.u_exp_n_41 ),
        .Q(sel0[2]),
        .R(acc));
  FDRE \acc_reg[19] 
       (.C(clk),
        .CE(acc0),
        .D(\g_exp.u_exp_n_40 ),
        .Q(sel0[3]),
        .R(acc));
  FDRE \acc_reg[1] 
       (.C(clk),
        .CE(acc0),
        .D(\g_exp.u_exp_n_26 ),
        .Q(\acc_reg_n_0_[1] ),
        .R(acc));
  FDRE \acc_reg[20] 
       (.C(clk),
        .CE(acc0),
        .D(\g_exp.u_exp_n_47 ),
        .Q(sel0[4]),
        .R(acc));
  FDRE \acc_reg[21] 
       (.C(clk),
        .CE(acc0),
        .D(\g_exp.u_exp_n_46 ),
        .Q(sel0[5]),
        .R(acc));
  FDRE \acc_reg[22] 
       (.C(clk),
        .CE(acc0),
        .D(\g_exp.u_exp_n_45 ),
        .Q(sel0[6]),
        .R(acc));
  FDRE \acc_reg[23] 
       (.C(clk),
        .CE(acc0),
        .D(\g_exp.u_exp_n_44 ),
        .Q(sel0[7]),
        .R(acc));
  FDRE \acc_reg[24] 
       (.C(clk),
        .CE(acc0),
        .D(\g_exp.u_exp_n_48 ),
        .Q(sel0[8]),
        .R(acc));
  FDRE \acc_reg[2] 
       (.C(clk),
        .CE(acc0),
        .D(\g_exp.u_exp_n_25 ),
        .Q(\acc_reg_n_0_[2] ),
        .R(acc));
  FDRE \acc_reg[3] 
       (.C(clk),
        .CE(acc0),
        .D(\g_exp.u_exp_n_24 ),
        .Q(\acc_reg_n_0_[3] ),
        .R(acc));
  FDRE \acc_reg[4] 
       (.C(clk),
        .CE(acc0),
        .D(\g_exp.u_exp_n_31 ),
        .Q(\acc_reg_n_0_[4] ),
        .R(acc));
  FDRE \acc_reg[5] 
       (.C(clk),
        .CE(acc0),
        .D(\g_exp.u_exp_n_30 ),
        .Q(\acc_reg_n_0_[5] ),
        .R(acc));
  FDRE \acc_reg[6] 
       (.C(clk),
        .CE(acc0),
        .D(\g_exp.u_exp_n_29 ),
        .Q(\acc_reg_n_0_[6] ),
        .R(acc));
  FDRE \acc_reg[7] 
       (.C(clk),
        .CE(acc0),
        .D(\g_exp.u_exp_n_28 ),
        .Q(\acc_reg_n_0_[7] ),
        .R(acc));
  FDRE \acc_reg[8] 
       (.C(clk),
        .CE(acc0),
        .D(\g_exp.u_exp_n_35 ),
        .Q(\acc_reg_n_0_[8] ),
        .R(acc));
  FDRE \acc_reg[9] 
       (.C(clk),
        .CE(acc0),
        .D(\g_exp.u_exp_n_34 ),
        .Q(\acc_reg_n_0_[9] ),
        .R(acc));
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
        .CE(u_fifo_n_7),
        .D(\credit[0]_i_1_n_0 ),
        .Q(\credit_reg_n_0_[0] ),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \credit_reg[1] 
       (.C(clk),
        .CE(u_fifo_n_7),
        .D(u_fifo_n_6),
        .Q(\credit_reg_n_0_[1] ),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \credit_reg[2] 
       (.C(clk),
        .CE(u_fifo_n_7),
        .D(u_fifo_n_5),
        .Q(\credit_reg_n_0_[2] ),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \credit_reg[3] 
       (.C(clk),
        .CE(u_fifo_n_7),
        .D(u_fifo_n_4),
        .Q(\credit_reg_n_0_[3] ),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \credit_reg[4] 
       (.C(clk),
        .CE(u_fifo_n_7),
        .D(u_fifo_n_3),
        .Q(\credit_reg_n_0_[4] ),
        .R(\g_exp.u_exp_n_0 ));
  FDRE \credit_reg[5] 
       (.C(clk),
        .CE(u_fifo_n_7),
        .D(u_fifo_n_2),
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
    .INIT(64'h3D557D553C002800)) 
    err_tlast_i_1
       (.I0(u_fifo_n_1),
        .I1(s_axis_tlast),
        .I2(wr_is_last),
        .I3(p_0_in13_in),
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
       (.CO(\g_exp.u_exp_n_1 ),
        .D(\g_sub.u_sub/u0 ),
        .E(v1),
        .\FSM_onehot_state_reg[0] (u_fifo_n_8),
        .\FSM_onehot_state_reg[0]_0 ({p_0_in13_in,\FSM_onehot_state_reg_n_0_[4] ,recip_start,st_out,p_0_in3_in}),
        .O(\g_exp.u_exp_n_2 ),
        .Q(rdata),
        .S({u_in_buf_n_14,u_in_buf_n_15,u_in_buf_n_16,u_in_buf_n_17}),
        .acc0(acc0),
        .acc_reg(acc_reg),
        .\acc_reg[11] (\acc_reg_n_0_[8] ),
        .\acc_reg[11]_0 (\acc_reg_n_0_[9] ),
        .\acc_reg[11]_1 (\acc_reg_n_0_[10] ),
        .\acc_reg[11]_2 (\acc_reg_n_0_[11] ),
        .\acc_reg[15] (\acc_reg_n_0_[12] ),
        .\acc_reg[15]_0 (\acc_reg_n_0_[13] ),
        .\acc_reg[15]_1 (\acc_reg_n_0_[14] ),
        .\acc_reg[15]_2 (\acc_reg_n_0_[15] ),
        .\acc_reg[23] ({\g_exp.u_exp_n_44 ,\g_exp.u_exp_n_45 ,\g_exp.u_exp_n_46 ,\g_exp.u_exp_n_47 }),
        .\acc_reg[24] (\g_exp.u_exp_n_48 ),
        .\acc_reg[3] (\acc_reg_n_0_[0] ),
        .\acc_reg[3]_0 (\acc_reg_n_0_[1] ),
        .\acc_reg[3]_1 (\acc_reg_n_0_[2] ),
        .\acc_reg[3]_2 (\acc_reg_n_0_[3] ),
        .\acc_reg[7] (\acc_reg_n_0_[4] ),
        .\acc_reg[7]_0 (\acc_reg_n_0_[5] ),
        .\acc_reg[7]_1 (\acc_reg_n_0_[6] ),
        .\acc_reg[7]_2 (\acc_reg_n_0_[7] ),
        .\b1_reg[16] ({u_recip_n_36,u_recip_n_37,u_recip_n_38,u_recip_n_39,u_recip_n_40,u_recip_n_41,u_recip_n_42,u_recip_n_43,u_recip_n_44,u_recip_n_45,u_recip_n_46,u_recip_n_47,u_recip_n_48,u_recip_n_49,u_recip_n_50,u_recip_n_51,u_recip_n_52}),
        .clk(clk),
        .\e_q_reg[11] ({\g_exp.u_exp_n_32 ,\g_exp.u_exp_n_33 ,\g_exp.u_exp_n_34 ,\g_exp.u_exp_n_35 }),
        .\e_q_reg[15] ({\g_exp.u_exp_n_36 ,\g_exp.u_exp_n_37 ,\g_exp.u_exp_n_38 ,\g_exp.u_exp_n_39 }),
        .\e_q_reg[16] ({\g_exp.u_exp_n_40 ,\g_exp.u_exp_n_41 ,\g_exp.u_exp_n_42 ,\g_exp.u_exp_n_43 }),
        .\e_q_reg[3] ({\g_exp.u_exp_n_24 ,\g_exp.u_exp_n_25 ,\g_exp.u_exp_n_26 ,\g_exp.u_exp_n_27 }),
        .\e_q_reg[7] ({\g_exp.u_exp_n_28 ,\g_exp.u_exp_n_29 ,\g_exp.u_exp_n_30 ,\g_exp.u_exp_n_31 }),
        .iss_run(iss_run),
        .l1(l1),
        .last_o_reg(\g_exp.u_exp_n_3 ),
        .\ml_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r (\g_exp.u_exp_n_50 ),
        .\ml_reg[3] (\ml_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r_n_0 ),
        .mul_b(mul_b),
        .mv0(mv0),
        .\mv_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r (\g_exp.u_exp_n_49 ),
        .\mv_reg[3] (\mv_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r_n_0 ),
        .p_2_out(p_2_out),
        .rst_n(rst_n),
        .rst_n_0(\g_exp.u_exp_n_0 ),
        .s_axis_tlast(s_axis_tlast),
        .s_axis_tvalid(s_axis_tvalid),
        .sel0(sel0),
        .start(start),
        .\u_reg[11] (max_q[7]),
        .\u_reg[11]_0 ({u_in_buf_n_3,u_in_buf_n_4,u_in_buf_n_5,u_in_buf_n_6}),
        .wr_is_last(wr_is_last),
        .zero_reg(u_in_buf_n_0));
  FDRE iss_run_reg
       (.C(clk),
        .CE(1'b1),
        .D(u_recip_n_27),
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
  (* srl_name = "\\ml_reg[1]_srl2___g_exp.u_exp_g_pla.u_pla_last_b_reg_r " *) 
  SRL16E \ml_reg[1]_srl2___g_exp.u_exp_g_pla.u_pla_last_b_reg_r 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(clk),
        .D(p_2_out),
        .Q(\ml_reg[1]_srl2___g_exp.u_exp_g_pla.u_pla_last_b_reg_r_n_0 ));
  FDRE \ml_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r 
       (.C(clk),
        .CE(1'b1),
        .D(\ml_reg[1]_srl2___g_exp.u_exp_g_pla.u_pla_last_b_reg_r_n_0 ),
        .Q(\ml_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r_n_0 ),
        .R(1'b0));
  FDRE \ml_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\g_exp.u_exp_n_50 ),
        .Q(ml),
        .R(\g_exp.u_exp_n_0 ));
  (* srl_bus_name = "\\mv_reg " *) 
  (* srl_name = "\\mv_reg[1]_srl2___g_exp.u_exp_g_pla.u_pla_last_b_reg_r " *) 
  SRL16E \mv_reg[1]_srl2___g_exp.u_exp_g_pla.u_pla_last_b_reg_r 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(clk),
        .D(mv0),
        .Q(\mv_reg[1]_srl2___g_exp.u_exp_g_pla.u_pla_last_b_reg_r_n_0 ));
  FDRE \mv_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r 
       (.C(clk),
        .CE(1'b1),
        .D(\mv_reg[1]_srl2___g_exp.u_exp_g_pla.u_pla_last_b_reg_r_n_0 ),
        .Q(\mv_reg[2]_g_exp.u_exp_g_pla.u_pla_last_c_reg_r_n_0 ),
        .R(1'b0));
  FDRE \mv_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\g_exp.u_exp_n_49 ),
        .Q(mv),
        .R(\g_exp.u_exp_n_0 ));
  LUT4 #(
    .INIT(16'h8880)) 
    \n_last[7]_i_1 
       (.I0(s_axis_tvalid),
        .I1(p_0_in13_in),
        .I2(wr_is_last),
        .I3(s_axis_tlast),
        .O(n_last));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT3 #(
    .INIT(8'h57)) 
    \n_last_cfg[0]_i_1 
       (.I0(\n_last_cfg[6]_i_3_n_0 ),
        .I1(\n_last_cfg[6]_i_2_n_0 ),
        .I2(cfg_N[0]),
        .O(n_last_c[0]));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT4 #(
    .INIT(16'h4155)) 
    \n_last_cfg[1]_i_1 
       (.I0(\n_last_cfg[6]_i_2_n_0 ),
        .I1(cfg_N[1]),
        .I2(cfg_N[0]),
        .I3(\n_last_cfg[6]_i_3_n_0 ),
        .O(\n_last_cfg[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT5 #(
    .INIT(32'h44415555)) 
    \n_last_cfg[2]_i_1 
       (.I0(\n_last_cfg[6]_i_2_n_0 ),
        .I1(cfg_N[2]),
        .I2(cfg_N[0]),
        .I3(cfg_N[1]),
        .I4(\n_last_cfg[6]_i_3_n_0 ),
        .O(\n_last_cfg[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h4444444155555555)) 
    \n_last_cfg[3]_i_1 
       (.I0(\n_last_cfg[6]_i_2_n_0 ),
        .I1(cfg_N[3]),
        .I2(cfg_N[2]),
        .I3(cfg_N[1]),
        .I4(cfg_N[0]),
        .I5(\n_last_cfg[6]_i_3_n_0 ),
        .O(\n_last_cfg[3]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h44415555)) 
    \n_last_cfg[4]_i_1 
       (.I0(\n_last_cfg[6]_i_2_n_0 ),
        .I1(cfg_N[4]),
        .I2(\n_last_cfg[5]_i_2_n_0 ),
        .I3(cfg_N[3]),
        .I4(\n_last_cfg[6]_i_3_n_0 ),
        .O(\n_last_cfg[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h4444444155555555)) 
    \n_last_cfg[5]_i_1 
       (.I0(\n_last_cfg[6]_i_2_n_0 ),
        .I1(cfg_N[5]),
        .I2(cfg_N[4]),
        .I3(cfg_N[3]),
        .I4(\n_last_cfg[5]_i_2_n_0 ),
        .I5(\n_last_cfg[6]_i_3_n_0 ),
        .O(\n_last_cfg[5]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hFE)) 
    \n_last_cfg[5]_i_2 
       (.I0(cfg_N[0]),
        .I1(cfg_N[1]),
        .I2(cfg_N[2]),
        .O(\n_last_cfg[5]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT4 #(
    .INIT(16'h1455)) 
    \n_last_cfg[6]_i_1 
       (.I0(\n_last_cfg[6]_i_2_n_0 ),
        .I1(cfg_N[6]),
        .I2(\n_last_cfg[7]_i_3_n_0 ),
        .I3(\n_last_cfg[6]_i_3_n_0 ),
        .O(n_last_c[6]));
  LUT6 #(
    .INIT(64'h0000000000000010)) 
    \n_last_cfg[6]_i_2 
       (.I0(cfg_N[9]),
        .I1(cfg_N[8]),
        .I2(\n_last_cfg[6]_i_4_n_0 ),
        .I3(cfg_N[1]),
        .I4(cfg_N[2]),
        .I5(\n_last_cfg[6]_i_5_n_0 ),
        .O(\n_last_cfg[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0001000055555555)) 
    \n_last_cfg[6]_i_3 
       (.I0(cfg_N[9]),
        .I1(\n_last_cfg[6]_i_5_n_0 ),
        .I2(cfg_N[2]),
        .I3(cfg_N[1]),
        .I4(\n_last_cfg[6]_i_4_n_0 ),
        .I5(cfg_N[8]),
        .O(\n_last_cfg[6]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h0001)) 
    \n_last_cfg[6]_i_4 
       (.I0(cfg_N[6]),
        .I1(cfg_N[7]),
        .I2(cfg_N[5]),
        .I3(cfg_N[0]),
        .O(\n_last_cfg[6]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \n_last_cfg[6]_i_5 
       (.I0(cfg_N[4]),
        .I1(cfg_N[3]),
        .O(\n_last_cfg[6]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hFEFEEEFE)) 
    \n_last_cfg[7]_i_2 
       (.I0(cfg_N[9]),
        .I1(cfg_N[8]),
        .I2(cfg_N[7]),
        .I3(\n_last_cfg[7]_i_3_n_0 ),
        .I4(cfg_N[6]),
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
        .CE(u_fifo_n_1),
        .D(n_last_c[0]),
        .Q(n_last_cfg[0]),
        .R(1'b0));
  FDRE \n_last_cfg_reg[1] 
       (.C(clk),
        .CE(u_fifo_n_1),
        .D(\n_last_cfg[1]_i_1_n_0 ),
        .Q(n_last_cfg[1]),
        .R(1'b0));
  FDRE \n_last_cfg_reg[2] 
       (.C(clk),
        .CE(u_fifo_n_1),
        .D(\n_last_cfg[2]_i_1_n_0 ),
        .Q(n_last_cfg[2]),
        .R(1'b0));
  FDRE \n_last_cfg_reg[3] 
       (.C(clk),
        .CE(u_fifo_n_1),
        .D(\n_last_cfg[3]_i_1_n_0 ),
        .Q(n_last_cfg[3]),
        .R(1'b0));
  FDRE \n_last_cfg_reg[4] 
       (.C(clk),
        .CE(u_fifo_n_1),
        .D(\n_last_cfg[4]_i_1_n_0 ),
        .Q(n_last_cfg[4]),
        .R(1'b0));
  FDRE \n_last_cfg_reg[5] 
       (.C(clk),
        .CE(u_fifo_n_1),
        .D(\n_last_cfg[5]_i_1_n_0 ),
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
        .O(rd_cnt0__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rd_cnt[1]_i_1 
       (.I0(raddr[0]),
        .I1(raddr[1]),
        .O(rd_cnt0__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \rd_cnt[2]_i_1 
       (.I0(raddr[2]),
        .I1(raddr[0]),
        .I2(raddr[1]),
        .O(rd_cnt0__0[2]));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \rd_cnt[3]_i_1 
       (.I0(raddr[3]),
        .I1(raddr[1]),
        .I2(raddr[0]),
        .I3(raddr[2]),
        .O(rd_cnt0__0[3]));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \rd_cnt[4]_i_1 
       (.I0(raddr[2]),
        .I1(raddr[0]),
        .I2(raddr[1]),
        .I3(raddr[3]),
        .I4(raddr[4]),
        .O(rd_cnt0__0[4]));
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
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \rd_cnt[6]_i_1 
       (.I0(raddr[6]),
        .I1(u_recip_n_25),
        .I2(raddr[5]),
        .O(rd_cnt0__0[6]));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \rd_cnt[7]_i_2 
       (.I0(raddr[6]),
        .I1(u_recip_n_25),
        .I2(raddr[5]),
        .I3(raddr[7]),
        .O(rd_cnt0__0[7]));
  FDRE \rd_cnt_reg[0] 
       (.C(clk),
        .CE(issue),
        .D(rd_cnt0__0[0]),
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
        .D(rd_cnt0__0[2]),
        .Q(raddr[2]),
        .R(iss_run));
  FDRE \rd_cnt_reg[3] 
       (.C(clk),
        .CE(issue),
        .D(rd_cnt0__0[3]),
        .Q(raddr[3]),
        .R(iss_run));
  FDRE \rd_cnt_reg[4] 
       (.C(clk),
        .CE(issue),
        .D(rd_cnt0__0[4]),
        .Q(raddr[4]),
        .R(iss_run));
  FDRE \rd_cnt_reg[5] 
       (.C(clk),
        .CE(issue),
        .D(rd_cnt0__0[5]),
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
        .D(u_recip_n_26),
        .Q(rd_is_last_reg_n_0),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hF2F2F202FEFEF202)) 
    s_tready_r_i_1
       (.I0(s_tready_r_reg_rep__0_n_0),
        .I1(p_0_in13_in),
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
       (.D({u_fifo_n_2,u_fifo_n_3,u_fifo_n_4,u_fifo_n_5,u_fifo_n_6}),
        .E(u_fifo_n_7),
        .Q({\FSM_onehot_state_reg_n_0_[4] ,st_out,p_0_in3_in}),
        .busy(busy),
        .clk(clk),
        .\credit_reg[0] (iss_run_reg_n_0),
        .\credit_reg[5] ({credit_reg,\credit_reg_n_0_[4] ,\credit_reg_n_0_[3] ,\credit_reg_n_0_[2] ,\credit_reg_n_0_[1] ,\credit_reg_n_0_[0] }),
        .done(done),
        .dout({m_axis_tlast,m_axis_tdata}),
        .\dout_reg[8]_0 (u_fifo_n_18),
        .\dout_reg[8]_1 (u_fifo_n_19),
        .dout_vld_reg_0(m_axis_tvalid),
        .m_axis_tready(m_axis_tready),
        .m_axis_tready_0(u_fifo_n_8),
        .\rd_ptr_reg[0]_0 (\g_exp.u_exp_n_0 ),
        .start(start),
        .start_0(u_fifo_n_1),
        .wr_data(wr_data),
        .\wr_ptr_reg[5]_0 (vld_o));
  softmax_in_buf u_in_buf
       (.CO(\g_exp.u_exp_n_1 ),
        .D(\g_sub.u_sub/u0 ),
        .E(issue),
        .O(\g_exp.u_exp_n_2 ),
        .Q({p_0_in13_in,\FSM_onehot_state_reg_n_0_[4] ,st_out}),
        .S({u_in_buf_n_14,u_in_buf_n_15,u_in_buf_n_16,u_in_buf_n_17}),
        .clk(clk),
        .\max_q_reg[7] (u_in_buf_n_0),
        .mem_reg_192_255_3_5_0(waddr),
        .\rdata_reg[0]_0 (raddr),
        .\rdata_reg[6]_0 (rdata),
        .\rdata_reg[7]_0 ({u_in_buf_n_3,u_in_buf_n_4,u_in_buf_n_5,u_in_buf_n_6}),
        .\rdata_reg[7]_1 (iss_run_reg_n_0),
        .\rdata_reg[7]_2 (credit_reg),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tvalid(s_axis_tvalid),
        .\u_reg[11] (max_q));
  softmax_max u_max
       (.Q(p_0_in13_in),
        .clk(clk),
        .\max_q_reg[7]_0 (max_q),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tvalid(s_axis_tvalid),
        .wr_first(wr_first));
  softmax_mul25 u_mul
       (.D(rm),
        .E(mv),
        .Q(st_out),
        .SS(sat0),
        .\c1_reg[24]_0 ({u_recip_n_28,u_recip_n_29,u_recip_n_30,u_recip_n_31,u_recip_n_32,u_recip_n_33,u_recip_n_34,u_recip_n_35}),
        .clk(clk),
        .in6(in6),
        .mul_b(mul_b),
        .\p_hi_reg[30]_0 ({u_mul_n_2,u_mul_n_3,u_mul_n_4,u_mul_n_5,u_mul_n_6,u_mul_n_7,u_mul_n_8,u_mul_n_9,u_mul_n_10,u_mul_n_11,u_mul_n_12,u_mul_n_13,u_mul_n_14,u_mul_n_15,u_mul_n_16,u_mul_n_17,u_mul_n_18,u_mul_n_19,u_mul_n_20,u_mul_n_21,u_mul_n_22,u_mul_n_23,u_mul_n_24,u_mul_n_25}),
        .p_lo_d(p_lo_d));
  softmax_recip u_recip
       (.\FSM_onehot_state_reg[4] (u_recip_n_27),
        .\FSM_sequential_st_reg[0]_0 (\g_exp.u_exp_n_0 ),
        .Q({acc,\FSM_onehot_state_reg_n_0_[4] ,recip_start,p_0_in2_in,st_out}),
        .acc_reg(acc_reg),
        .clk(clk),
        .in6(in6),
        .iss_run(iss_run),
        .iss_run_reg(iss_run_reg_n_0),
        .iss_run_reg_0(credit_reg),
        .\it_cnt_reg[2]_0 (iters_q),
        .\mul_b_reg[24]_0 ({u_recip_n_28,u_recip_n_29,u_recip_n_30,u_recip_n_31,u_recip_n_32,u_recip_n_33,u_recip_n_34,u_recip_n_35,u_recip_n_36,u_recip_n_37,u_recip_n_38,u_recip_n_39,u_recip_n_40,u_recip_n_41,u_recip_n_42,u_recip_n_43,u_recip_n_44,u_recip_n_45,u_recip_n_46,u_recip_n_47,u_recip_n_48,u_recip_n_49,u_recip_n_50,u_recip_n_51,u_recip_n_52}),
        .out(rm),
        .p_lo_d(p_lo_d),
        .\rd_cnt_reg[4] (u_recip_n_25),
        .rd_is_last_reg(u_recip_n_26),
        .rd_is_last_reg_0({\n_last_reg_n_0_[7] ,\n_last_reg_n_0_[6] ,\n_last_reg_n_0_[5] ,\n_last_reg_n_0_[4] ,\n_last_reg_n_0_[3] ,\n_last_reg_n_0_[2] ,\n_last_reg_n_0_[1] ,\n_last_reg_n_0_[0] }),
        .rd_is_last_reg_1(raddr),
        .rd_is_last_reg_2(rd_is_last_reg_n_0),
        .\rm0_inferred__0/i__carry__4_0 ({u_mul_n_2,u_mul_n_3,u_mul_n_4,u_mul_n_5,u_mul_n_6,u_mul_n_7,u_mul_n_8,u_mul_n_9,u_mul_n_10,u_mul_n_11,u_mul_n_12,u_mul_n_13,u_mul_n_14,u_mul_n_15,u_mul_n_16,u_mul_n_17,u_mul_n_18,u_mul_n_19,u_mul_n_20,u_mul_n_21,u_mul_n_22,u_mul_n_23,u_mul_n_24,u_mul_n_25}),
        .\s_q_reg[0]_0 (\acc_reg_n_0_[0] ),
        .\s_q_reg[10]_0 (\acc_reg_n_0_[10] ),
        .\s_q_reg[11]_0 (\acc_reg_n_0_[11] ),
        .\s_q_reg[12]_0 (\acc_reg_n_0_[12] ),
        .\s_q_reg[13]_0 (\acc_reg_n_0_[13] ),
        .\s_q_reg[14]_0 (\acc_reg_n_0_[14] ),
        .\s_q_reg[15]_0 (\acc_reg_n_0_[15] ),
        .\s_q_reg[1]_0 (\acc_reg_n_0_[1] ),
        .\s_q_reg[2]_0 (\acc_reg_n_0_[2] ),
        .\s_q_reg[3]_0 (\acc_reg_n_0_[3] ),
        .\s_q_reg[4]_0 (\acc_reg_n_0_[4] ),
        .\s_q_reg[5]_0 (\acc_reg_n_0_[5] ),
        .\s_q_reg[6]_0 (\acc_reg_n_0_[6] ),
        .\s_q_reg[7]_0 (\acc_reg_n_0_[7] ),
        .\s_q_reg[8]_0 (\acc_reg_n_0_[8] ),
        .\s_q_reg[9]_0 (\acc_reg_n_0_[9] ),
        .sel0(sel0));
  softmax_requant u_requant
       (.D({u_mul_n_10,u_mul_n_11,u_mul_n_12,u_mul_n_13,u_mul_n_14,u_mul_n_15,u_mul_n_16,u_mul_n_17}),
        .E(mv),
        .Q({p_0_in13_in,acc,\FSM_onehot_state_reg_n_0_[4] ,recip_start,p_0_in2_in,st_out,p_0_in3_in}),
        .SS(sat0),
        .clk(clk),
        .err_sat(err_sat),
        .err_sat_reg(u_fifo_n_1),
        .last_o_reg_0(\g_exp.u_exp_n_0 ),
        .ml(ml),
        .sat_cnt(sat_cnt),
        .sat_reg_0(u_requant_n_10),
        .sat_reg_1(u_requant_n_11),
        .start(start),
        .vld_o_reg_0(vld_o),
        .wr_data(wr_data));
  FDRE v1_reg
       (.C(clk),
        .CE(1'b1),
        .D(issue),
        .Q(v1),
        .R(\g_exp.u_exp_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \wr_cnt[0]_i_1 
       (.I0(waddr[0]),
        .O(wr_cnt0[0]));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \wr_cnt[1]_i_1 
       (.I0(waddr[0]),
        .I1(waddr[1]),
        .O(wr_cnt0[1]));
  (* \PinAttr:I0:HOLD_DETOUR  = "198" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \wr_cnt[2]_i_1 
       (.I0(waddr[2]),
        .I1(waddr[1]),
        .I2(waddr[0]),
        .O(wr_cnt0[2]));
  (* \PinAttr:I3:HOLD_DETOUR  = "198" *) 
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
       (.I0(p_0_in3_in),
        .I1(start),
        .I2(s_axis_tvalid),
        .I3(p_0_in13_in),
        .O(wr_cnt));
  LUT2 #(
    .INIT(4'h8)) 
    \wr_cnt[7]_i_2 
       (.I0(p_0_in13_in),
        .I1(s_axis_tvalid),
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
    .INIT(32'h00F8F8F8)) 
    wr_first_i_1
       (.I0(start),
        .I1(p_0_in3_in),
        .I2(wr_first),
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
    .INIT(64'hAA0CAAFFAA0CAA00)) 
    wr_is_last_i_1
       (.I0(wr_is_last_i_2_n_0),
        .I1(wr_is_last_i_3_n_0),
        .I2(wr_is_last_i_4_n_0),
        .I3(in_valid),
        .I4(u_fifo_n_1),
        .I5(wr_is_last),
        .O(wr_is_last_i_1_n_0));
  LUT5 #(
    .INIT(32'hAAAAAAA9)) 
    wr_is_last_i_10
       (.I0(cfg_N[4]),
        .I1(cfg_N[0]),
        .I2(cfg_N[1]),
        .I3(cfg_N[2]),
        .I4(cfg_N[3]),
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
    .INIT(64'hF000F000F010F000)) 
    wr_is_last_i_3
       (.I0(cfg_N[2]),
        .I1(cfg_N[3]),
        .I2(\n_last_cfg[6]_i_3_n_0 ),
        .I3(\n_last_cfg[6]_i_2_n_0 ),
        .I4(cfg_N[0]),
        .I5(cfg_N[1]),
        .O(wr_is_last_i_3_n_0));
  LUT6 #(
    .INIT(64'hCFCFCFCFCFCECFCF)) 
    wr_is_last_i_4
       (.I0(wr_is_last_i_8_n_0),
        .I1(n_last_c[7]),
        .I2(\n_last_cfg[6]_i_2_n_0 ),
        .I3(wr_is_last_i_9_n_0),
        .I4(\n_last_cfg[6]_i_3_n_0 ),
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
       (.I0(cfg_N[6]),
        .I1(cfg_N[5]),
        .I2(\n_last_cfg[5]_i_2_n_0 ),
        .I3(cfg_N[3]),
        .I4(cfg_N[4]),
        .O(wr_is_last_i_8_n_0));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAAAA9)) 
    wr_is_last_i_9
       (.I0(cfg_N[5]),
        .I1(cfg_N[4]),
        .I2(cfg_N[3]),
        .I3(cfg_N[0]),
        .I4(cfg_N[1]),
        .I5(cfg_N[2]),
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
