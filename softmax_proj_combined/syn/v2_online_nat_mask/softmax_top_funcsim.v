// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Mon Dec  7 15:08:04 2026
// Host        : luwenyuan running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               E:/AntigravityOutputs/rtl_projects/softmax_proj_combined/syn/v2_online_nat_mask/softmax_top_funcsim.v
// Design      : softmax_top
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module softmax_in_buf
   (E,
    \rdata_reg[8]_0 ,
    rdata,
    \rdata_reg[8]_1 ,
    Q,
    mem_reg_192_255_6_8_0,
    mem_reg_192_255_6_8_1,
    s_axis_tvalid,
    any_valid,
    v1,
    out_m0,
    clk,
    wdata,
    \rdata_reg[0]_0 );
  output [0:0]E;
  output \rdata_reg[8]_0 ;
  output [7:0]rdata;
  input \rdata_reg[8]_1 ;
  input [0:0]Q;
  input [1:0]mem_reg_192_255_6_8_0;
  input [7:0]mem_reg_192_255_6_8_1;
  input s_axis_tvalid;
  input any_valid;
  input v1;
  input out_m0;
  input clk;
  input [8:0]wdata;
  input [7:0]\rdata_reg[0]_0 ;

  wire [0:0]E;
  wire [0:0]Q;
  wire any_valid;
  wire [8:8]buf_q;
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
  wire [1:0]mem_reg_192_255_6_8_0;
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
  wire [7:0]rdata;
  wire [8:0]rdata0;
  wire [7:0]\rdata_reg[0]_0 ;
  wire \rdata_reg[8]_0 ;
  wire \rdata_reg[8]_1 ;
  wire s_axis_tvalid;
  wire v1;
  wire [8:0]wdata;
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
        .DIA(wdata[0]),
        .DIB(wdata[1]),
        .DIC(wdata[2]),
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
        .I3(mem_reg_192_255_6_8_0[1]),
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
        .DIA(wdata[3]),
        .DIB(wdata[4]),
        .DIC(wdata[5]),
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
        .DIA(wdata[6]),
        .DIB(wdata[7]),
        .DIC(wdata[8]),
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
        .DIA(wdata[0]),
        .DIB(wdata[1]),
        .DIC(wdata[2]),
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
        .I2(mem_reg_192_255_6_8_0[1]),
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
        .DIA(wdata[3]),
        .DIB(wdata[4]),
        .DIC(wdata[5]),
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
        .DIA(wdata[6]),
        .DIB(wdata[7]),
        .DIC(wdata[8]),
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
        .DIA(wdata[0]),
        .DIB(wdata[1]),
        .DIC(wdata[2]),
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
        .I3(mem_reg_192_255_6_8_0[1]),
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
        .DIA(wdata[3]),
        .DIB(wdata[4]),
        .DIC(wdata[5]),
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
        .DIA(wdata[6]),
        .DIB(wdata[7]),
        .DIC(wdata[8]),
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
        .DIA(wdata[0]),
        .DIB(wdata[1]),
        .DIC(wdata[2]),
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
        .I2(mem_reg_192_255_6_8_0[1]),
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
        .DIA(wdata[3]),
        .DIB(wdata[4]),
        .DIC(wdata[5]),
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
        .DIA(wdata[6]),
        .DIB(wdata[7]),
        .DIC(wdata[8]),
        .DID(1'b0),
        .DOA(mem_reg_64_127_6_8_n_0),
        .DOB(mem_reg_64_127_6_8_n_1),
        .DOC(mem_reg_64_127_6_8_n_2),
        .DOD(NLW_mem_reg_64_127_6_8_DOD_UNCONNECTED),
        .WCLK(clk),
        .WE(mem_reg_64_127_0_2_i_1_n_0));
  LUT4 #(
    .INIT(16'h8F80)) 
    out_m0_i_1
       (.I0(buf_q),
        .I1(any_valid),
        .I2(v1),
        .I3(out_m0),
        .O(\rdata_reg[8]_0 ));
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
        .Q(buf_q),
        .R(1'b0));
  LUT3 #(
    .INIT(8'h20)) 
    v1_i_1
       (.I0(\rdata_reg[8]_1 ),
        .I1(Q),
        .I2(mem_reg_192_255_6_8_0[0]),
        .O(E));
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
    mv);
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
endmodule

module softmax_nat_rom
   (D,
    rom_addr,
    \rom_k_q_reg[3] ,
    \rom_k_q_reg[4] ,
    \rom_k_q_reg[3]_0 ,
    \rom_k_q_reg[4]_0 ,
    \rom_k_q_reg[4]_1 );
  output [4:0]D;
  input [7:0]rom_addr;
  input [0:0]\rom_k_q_reg[3] ;
  input \rom_k_q_reg[4] ;
  input \rom_k_q_reg[3]_0 ;
  input \rom_k_q_reg[4]_0 ;
  input \rom_k_q_reg[4]_1 ;

  wire [4:0]D;
  wire [7:0]rom_addr;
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
  wire \rom_k_q_reg[4] ;
  wire \rom_k_q_reg[4]_0 ;
  wire \rom_k_q_reg[4]_1 ;

  LUT6 #(
    .INIT(64'h8AA7551A5AAA6558)) 
    \rom_k_q[0]_i_4 
       (.I0(rom_addr[7]),
        .I1(rom_addr[0]),
        .I2(rom_addr[6]),
        .I3(rom_addr[3]),
        .I4(rom_addr[2]),
        .I5(rom_addr[1]),
        .O(\rom_k_q[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h5695A92B95B5A96A)) 
    \rom_k_q[0]_i_5 
       (.I0(rom_addr[7]),
        .I1(rom_addr[6]),
        .I2(rom_addr[3]),
        .I3(rom_addr[1]),
        .I4(rom_addr[2]),
        .I5(rom_addr[0]),
        .O(\rom_k_q[0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h2B6A6A5256569595)) 
    \rom_k_q[0]_i_6 
       (.I0(\rom_k_q_reg[3] ),
        .I1(\rom_k_q_reg[3]_0 ),
        .I2(\rom_k_q_reg[4]_0 ),
        .I3(rom_addr[0]),
        .I4(\rom_k_q_reg[4]_1 ),
        .I5(\rom_k_q_reg[4] ),
        .O(\rom_k_q[0]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h9955A29BBA5966AA)) 
    \rom_k_q[0]_i_7 
       (.I0(rom_addr[7]),
        .I1(rom_addr[6]),
        .I2(rom_addr[0]),
        .I3(rom_addr[3]),
        .I4(rom_addr[2]),
        .I5(rom_addr[1]),
        .O(\rom_k_q[0]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hFAFFA8AA00801500)) 
    \rom_k_q[1]_i_4 
       (.I0(rom_addr[7]),
        .I1(rom_addr[0]),
        .I2(rom_addr[1]),
        .I3(rom_addr[6]),
        .I4(rom_addr[2]),
        .I5(rom_addr[3]),
        .O(\rom_k_q[1]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hA22000044555DFDF)) 
    \rom_k_q[1]_i_5 
       (.I0(rom_addr[7]),
        .I1(rom_addr[6]),
        .I2(rom_addr[1]),
        .I3(rom_addr[0]),
        .I4(rom_addr[2]),
        .I5(rom_addr[3]),
        .O(\rom_k_q[1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h04FF55BB45FFDDAA)) 
    \rom_k_q[1]_i_6 
       (.I0(\rom_k_q_reg[3] ),
        .I1(\rom_k_q_reg[3]_0 ),
        .I2(rom_addr[0]),
        .I3(\rom_k_q_reg[4]_0 ),
        .I4(\rom_k_q_reg[4] ),
        .I5(\rom_k_q_reg[4]_1 ),
        .O(\rom_k_q[1]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFFFC3FFFC800CC80)) 
    \rom_k_q[1]_i_7 
       (.I0(rom_addr[0]),
        .I1(\rom_k_q_reg[3] ),
        .I2(rom_addr[1]),
        .I3(\rom_k_q_reg[4] ),
        .I4(\rom_k_q_reg[3]_0 ),
        .I5(\rom_k_q_reg[4]_0 ),
        .O(\rom_k_q[1]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFEEE00000000)) 
    \rom_k_q[2]_i_4 
       (.I0(\rom_k_q_reg[3] ),
        .I1(\rom_k_q_reg[4]_0 ),
        .I2(rom_addr[0]),
        .I3(\rom_k_q_reg[4]_1 ),
        .I4(\rom_k_q_reg[4] ),
        .I5(\rom_k_q_reg[3]_0 ),
        .O(\rom_k_q[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h3333333776EC66EC)) 
    \rom_k_q[2]_i_5 
       (.I0(rom_addr[7]),
        .I1(rom_addr[6]),
        .I2(rom_addr[1]),
        .I3(rom_addr[2]),
        .I4(rom_addr[0]),
        .I5(rom_addr[3]),
        .O(\rom_k_q[2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hC989819133333333)) 
    \rom_k_q[2]_i_6 
       (.I0(\rom_k_q_reg[3] ),
        .I1(\rom_k_q_reg[3]_0 ),
        .I2(\rom_k_q_reg[4] ),
        .I3(rom_addr[0]),
        .I4(\rom_k_q_reg[4]_1 ),
        .I5(\rom_k_q_reg[4]_0 ),
        .O(\rom_k_q[2]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF8000)) 
    \rom_k_q[2]_i_7 
       (.I0(\rom_k_q_reg[4]_0 ),
        .I1(\rom_k_q_reg[4] ),
        .I2(\rom_k_q_reg[4]_1 ),
        .I3(\rom_k_q_reg[3] ),
        .I4(\rom_k_q_reg[3]_0 ),
        .O(\rom_k_q[2]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hEE00F0FFFFFF0000)) 
    \rom_k_q[3]_i_2 
       (.I0(rom_addr[3]),
        .I1(rom_addr[2]),
        .I2(\rom_k_q[3]_i_5_n_0 ),
        .I3(rom_addr[4]),
        .I4(rom_addr[7]),
        .I5(rom_addr[6]),
        .O(\rom_k_q[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hCCCC3626)) 
    \rom_k_q[3]_i_3 
       (.I0(rom_addr[4]),
        .I1(\rom_k_q_reg[3] ),
        .I2(\rom_k_q_reg[4]_0 ),
        .I3(\rom_k_q[3]_i_6_n_0 ),
        .I4(\rom_k_q_reg[3]_0 ),
        .O(\rom_k_q[3]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h01FF)) 
    \rom_k_q[3]_i_5 
       (.I0(rom_addr[1]),
        .I1(rom_addr[0]),
        .I2(rom_addr[2]),
        .I3(rom_addr[3]),
        .O(\rom_k_q[3]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hC8)) 
    \rom_k_q[3]_i_6 
       (.I0(\rom_k_q_reg[4]_1 ),
        .I1(\rom_k_q_reg[4] ),
        .I2(rom_addr[0]),
        .O(\rom_k_q[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFCC88FCCC0000)) 
    \rom_k_q[4]_i_1 
       (.I0(rom_addr[3]),
        .I1(rom_addr[5]),
        .I2(\rom_k_q[4]_i_3_n_0 ),
        .I3(rom_addr[4]),
        .I4(rom_addr[6]),
        .I5(rom_addr[7]),
        .O(D[4]));
  LUT4 #(
    .INIT(16'hFE00)) 
    \rom_k_q[4]_i_3 
       (.I0(\rom_k_q_reg[4]_1 ),
        .I1(\rom_k_q_reg[4] ),
        .I2(rom_addr[0]),
        .I3(\rom_k_q_reg[4]_0 ),
        .O(\rom_k_q[4]_i_3_n_0 ));
  MUXF8 \rom_k_q_reg[0]_i_1 
       (.I0(\rom_k_q_reg[0]_i_2_n_0 ),
        .I1(\rom_k_q_reg[0]_i_3_n_0 ),
        .O(D[0]),
        .S(rom_addr[5]));
  MUXF7 \rom_k_q_reg[0]_i_2 
       (.I0(\rom_k_q[0]_i_4_n_0 ),
        .I1(\rom_k_q[0]_i_5_n_0 ),
        .O(\rom_k_q_reg[0]_i_2_n_0 ),
        .S(rom_addr[4]));
  MUXF7 \rom_k_q_reg[0]_i_3 
       (.I0(\rom_k_q[0]_i_6_n_0 ),
        .I1(\rom_k_q[0]_i_7_n_0 ),
        .O(\rom_k_q_reg[0]_i_3_n_0 ),
        .S(rom_addr[4]));
  MUXF8 \rom_k_q_reg[1]_i_1 
       (.I0(\rom_k_q_reg[1]_i_2_n_0 ),
        .I1(\rom_k_q_reg[1]_i_3_n_0 ),
        .O(D[1]),
        .S(rom_addr[5]));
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
  MUXF8 \rom_k_q_reg[2]_i_1 
       (.I0(\rom_k_q_reg[2]_i_2_n_0 ),
        .I1(\rom_k_q_reg[2]_i_3_n_0 ),
        .O(D[2]),
        .S(rom_addr[5]));
  MUXF7 \rom_k_q_reg[2]_i_2 
       (.I0(\rom_k_q[2]_i_4_n_0 ),
        .I1(\rom_k_q[2]_i_5_n_0 ),
        .O(\rom_k_q_reg[2]_i_2_n_0 ),
        .S(rom_addr[4]));
  MUXF7 \rom_k_q_reg[2]_i_3 
       (.I0(\rom_k_q[2]_i_6_n_0 ),
        .I1(\rom_k_q[2]_i_7_n_0 ),
        .O(\rom_k_q_reg[2]_i_3_n_0 ),
        .S(rom_addr[4]));
  MUXF7 \rom_k_q_reg[3]_i_1 
       (.I0(\rom_k_q[3]_i_2_n_0 ),
        .I1(\rom_k_q[3]_i_3_n_0 ),
        .O(D[3]),
        .S(rom_addr[5]));
endmodule

module softmax_online_nat
   (rst_n_0,
    out_m0,
    v_b_reg_0,
    E,
    p_2_out,
    mv0,
    B,
    D,
    clk,
    v1,
    Q,
    out_m0_reg_0,
    \FSM_onehot_state_reg[0] ,
    wr_is_last,
    s_axis_tlast,
    s_axis_tvalid,
    s_axis_tuser,
    l1,
    rst_n,
    \b1_reg[16] ,
    any_valid,
    \rom_k_q_reg[5]_0 ,
    s_axis_tdata);
  output rst_n_0;
  output out_m0;
  output v_b_reg_0;
  output [0:0]E;
  output [0:0]p_2_out;
  output mv0;
  output [16:0]B;
  output [24:0]D;
  input clk;
  input v1;
  input [2:0]Q;
  input out_m0_reg_0;
  input \FSM_onehot_state_reg[0] ;
  input wr_is_last;
  input s_axis_tlast;
  input s_axis_tvalid;
  input s_axis_tuser;
  input l1;
  input rst_n;
  input [16:0]\b1_reg[16] ;
  input any_valid;
  input [7:0]\rom_k_q_reg[5]_0 ;
  input [7:0]s_axis_tdata;

  wire [16:0]B;
  wire [24:0]D;
  wire [0:0]E;
  wire \FSM_onehot_state_reg[0] ;
  wire [2:0]Q;
  wire any_valid;
  wire [16:0]\b1_reg[16] ;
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
  wire [4:0]dn_b;
  wire [0:0]dn_b_2;
  wire dn_zero_b;
  wire dn_zero_b0;
  wire dn_zero_b_i_2_n_0;
  wire dn_zero_b_i_3_n_0;
  wire dn_zero_b_i_4_n_0;
  wire dn_zero_b_i_5_n_0;
  wire [4:0]ds_b;
  wire [4:0]ds_b2;
  wire \ds_b2_reg[0]_rep_n_0 ;
  wire \ds_b2_reg[1]_rep_n_0 ;
  wire \ds_b2_reg[2]_rep_n_0 ;
  wire \ds_b2_reg[3]_rep_n_0 ;
  wire \ds_b2_reg[4]_rep_n_0 ;
  wire [0:0]ds_b_0;
  wire ds_zero_b;
  wire ds_zero_b0;
  (* MAX_FANOUT = "16" *) (* RTL_MAX_FANOUT = "found" *) wire ds_zero_b2;
  (* MAX_FANOUT = "16" *) (* RTL_MAX_FANOUT = "found" *) wire ds_zero_b2_reg_rep_n_0;
  wire ds_zero_b_i_2_n_0;
  wire first_a;
  wire first_a_i_1_n_0;
  wire in_valid;
  wire [5:0]k_max;
  wire \k_max[5]_i_2_n_0 ;
  wire \k_max[5]_i_3_n_0 ;
  wire l1;
  wire [19:0]m_b;
  wire mv0;
  wire nat_e_last;
  wire nat_e_vld;
  wire [16:0]out_e_q;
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
  wire [4:0]out_kdiff1;
  wire out_l0;
  wire out_l00;
  wire out_l1;
  wire out_m0;
  wire out_m0_reg_0;
  wire [15:0]out_m16_1;
  (* MAX_FANOUT = "8" *) (* RTL_MAX_FANOUT = "found" *) wire out_sel_q;
  (* MAX_FANOUT = "8" *) (* RTL_MAX_FANOUT = "found" *) wire out_sel_q_reg_rep__0_n_0;
  (* MAX_FANOUT = "8" *) (* RTL_MAX_FANOUT = "found" *) wire out_sel_q_reg_rep_n_0;
  wire out_v0;
  wire out_v1;
  wire out_zero1;
  wire out_zero10;
  wire out_zero1_i_2_n_0;
  wire [0:0]p_2_out;
  wire [7:0]rom_addr;
  wire rom_k_q0;
  wire \rom_k_q[3]_i_7_n_0 ;
  wire \rom_k_q[4]_i_6_n_0 ;
  wire \rom_k_q[4]_i_7_n_0 ;
  wire \rom_k_q[4]_i_8_n_0 ;
  wire \rom_k_q[5]_i_2_n_0 ;
  wire [5:0]rom_k_q_reg;
  wire [7:0]\rom_k_q_reg[5]_0 ;
  wire [19:0]rom_mf_q_reg__0;
  wire rom_mf_q_reg_i_1_n_0;
  wire rom_mf_q_reg_i_2_n_0;
  wire rom_mf_q_reg_i_5_n_0;
  wire rom_mf_q_reg_i_6_n_0;
  wire rom_mf_q_reg_i_7_n_0;
  wire rst_n;
  wire rst_n_0;
  wire [28:0]s20;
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
  wire [7:0]s_axis_tdata;
  wire s_axis_tlast;
  wire s_axis_tuser;
  wire s_axis_tvalid;
  wire [28:21]s_sh;
  (* RTL_KEEP = "true" *) wire [28:0]s_st1;
  (* RTL_KEEP = "true" *) wire [28:0]s_st2;
  wire [20:0]t_b2;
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
  wire [0:0]t_b2_1;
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
    \FSM_onehot_state[6]_i_2 
       (.I0(v_b),
        .I1(v_b2),
        .I2(v_a),
        .I3(Q[1]),
        .I4(E),
        .I5(\FSM_onehot_state_reg[0] ),
        .O(v_b_reg_0));
  LUT2 #(
    .INIT(4'h8)) 
    \acc[0]_i_1 
       (.I0(s20[4]),
        .I1(any_valid),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[10]_i_1 
       (.I0(s20[14]),
        .I1(any_valid),
        .O(D[10]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[11]_i_1 
       (.I0(s20[15]),
        .I1(any_valid),
        .O(D[11]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[12]_i_1 
       (.I0(s20[16]),
        .I1(any_valid),
        .O(D[12]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[13]_i_1 
       (.I0(s20[17]),
        .I1(any_valid),
        .O(D[13]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[14]_i_1 
       (.I0(s20[18]),
        .I1(any_valid),
        .O(D[14]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[15]_i_1 
       (.I0(s20[19]),
        .I1(any_valid),
        .O(D[15]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[16]_i_1 
       (.I0(s20[20]),
        .I1(any_valid),
        .O(D[16]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[17]_i_1 
       (.I0(s20[21]),
        .I1(any_valid),
        .O(D[17]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[18]_i_1 
       (.I0(s20[22]),
        .I1(any_valid),
        .O(D[18]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[19]_i_1 
       (.I0(s20[23]),
        .I1(any_valid),
        .O(D[19]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[1]_i_1 
       (.I0(s20[5]),
        .I1(any_valid),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[20]_i_1 
       (.I0(s20[24]),
        .I1(any_valid),
        .O(D[20]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[21]_i_1 
       (.I0(s20[25]),
        .I1(any_valid),
        .O(D[21]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[22]_i_1 
       (.I0(s20[26]),
        .I1(any_valid),
        .O(D[22]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[23]_i_1 
       (.I0(s20[27]),
        .I1(any_valid),
        .O(D[23]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[24]_i_1 
       (.I0(s20[28]),
        .I1(any_valid),
        .O(D[24]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[2]_i_1 
       (.I0(s20[6]),
        .I1(any_valid),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[3]_i_1 
       (.I0(s20[7]),
        .I1(any_valid),
        .O(D[3]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[4]_i_1 
       (.I0(s20[8]),
        .I1(any_valid),
        .O(D[4]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[5]_i_1 
       (.I0(s20[9]),
        .I1(any_valid),
        .O(D[5]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[6]_i_1 
       (.I0(s20[10]),
        .I1(any_valid),
        .O(D[6]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[7]_i_1 
       (.I0(s20[11]),
        .I1(any_valid),
        .O(D[7]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[8]_i_1 
       (.I0(s20[12]),
        .I1(any_valid),
        .O(D[8]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[9]_i_1 
       (.I0(s20[13]),
        .I1(any_valid),
        .O(D[9]));
  LUT1 #(
    .INIT(2'h1)) 
    busy_i_1
       (.I0(rst_n),
        .O(rst_n_0));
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
        .Q(dn_b[0]),
        .R(dn_b_2));
  (* direct_reset = "no" *) 
  FDRE \dn_b_reg[1] 
       (.C(clk),
        .CE(v_a),
        .D(dn70_out[1]),
        .Q(dn_b[1]),
        .R(dn_b_2));
  (* direct_reset = "no" *) 
  FDRE \dn_b_reg[2] 
       (.C(clk),
        .CE(v_a),
        .D(dn70_out[2]),
        .Q(dn_b[2]),
        .R(dn_b_2));
  (* direct_reset = "no" *) 
  FDRE \dn_b_reg[3] 
       (.C(clk),
        .CE(v_a),
        .D(dn70_out[3]),
        .Q(dn_b[3]),
        .R(dn_b_2));
  (* direct_reset = "no" *) 
  FDRE \dn_b_reg[4] 
       (.C(clk),
        .CE(v_a),
        .D(dn70_out[4]),
        .Q(dn_b[4]),
        .R(dn_b_2));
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
        .D(ds_b[0]),
        .Q(ds_b2[0]),
        .R(1'b0));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b2_reg[0]" *) 
  FDRE \ds_b2_reg[0]_rep 
       (.C(clk),
        .CE(v_b),
        .D(ds_b[0]),
        .Q(\ds_b2_reg[0]_rep_n_0 ),
        .R(1'b0));
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b2_reg[1]" *) 
  FDRE \ds_b2_reg[1] 
       (.C(clk),
        .CE(v_b),
        .D(ds_b[1]),
        .Q(ds_b2[1]),
        .R(1'b0));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b2_reg[1]" *) 
  FDRE \ds_b2_reg[1]_rep 
       (.C(clk),
        .CE(v_b),
        .D(ds_b[1]),
        .Q(\ds_b2_reg[1]_rep_n_0 ),
        .R(1'b0));
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b2_reg[2]" *) 
  FDRE \ds_b2_reg[2] 
       (.C(clk),
        .CE(v_b),
        .D(ds_b[2]),
        .Q(ds_b2[2]),
        .R(1'b0));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b2_reg[2]" *) 
  FDRE \ds_b2_reg[2]_rep 
       (.C(clk),
        .CE(v_b),
        .D(ds_b[2]),
        .Q(\ds_b2_reg[2]_rep_n_0 ),
        .R(1'b0));
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b2_reg[3]" *) 
  FDRE \ds_b2_reg[3] 
       (.C(clk),
        .CE(v_b),
        .D(ds_b[3]),
        .Q(ds_b2[3]),
        .R(1'b0));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b2_reg[3]" *) 
  FDRE \ds_b2_reg[3]_rep 
       (.C(clk),
        .CE(v_b),
        .D(ds_b[3]),
        .Q(\ds_b2_reg[3]_rep_n_0 ),
        .R(1'b0));
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b2_reg[4]" *) 
  FDRE \ds_b2_reg[4] 
       (.C(clk),
        .CE(v_b),
        .D(ds_b[4]),
        .Q(ds_b2[4]),
        .R(1'b0));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* MAX_FANOUT = "16" *) 
  (* ORIG_CELL_NAME = "ds_b2_reg[4]" *) 
  FDRE \ds_b2_reg[4]_rep 
       (.C(clk),
        .CE(v_b),
        .D(ds_b[4]),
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
        .O(ds_b_0));
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[0] 
       (.C(clk),
        .CE(v_a),
        .D(up71_out[0]),
        .Q(ds_b[0]),
        .R(ds_b_0));
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[1] 
       (.C(clk),
        .CE(v_a),
        .D(up71_out[1]),
        .Q(ds_b[1]),
        .R(ds_b_0));
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[2] 
       (.C(clk),
        .CE(v_a),
        .D(up71_out[2]),
        .Q(ds_b[2]),
        .R(ds_b_0));
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[3] 
       (.C(clk),
        .CE(v_a),
        .D(up71_out[3]),
        .Q(ds_b[3]),
        .R(ds_b_0));
  (* direct_reset = "no" *) 
  FDRE \ds_b_reg[4] 
       (.C(clk),
        .CE(v_a),
        .D(up71_out[4]),
        .Q(ds_b[4]),
        .R(ds_b_0));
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
  LUT5 #(
    .INIT(32'h7FFF4000)) 
    first_a_i_1
       (.I0(any_valid),
        .I1(s_axis_tuser),
        .I2(s_axis_tvalid),
        .I3(Q[2]),
        .I4(first_a),
        .O(first_a_i_1_n_0));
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
        .O(dn_b_2));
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
        .CE(dn_b_2),
        .D(rom_k_q_reg[0]),
        .Q(k_max[0]),
        .R(1'b0));
  FDRE \k_max_reg[1] 
       (.C(clk),
        .CE(dn_b_2),
        .D(rom_k_q_reg[1]),
        .Q(k_max[1]),
        .R(1'b0));
  FDRE \k_max_reg[2] 
       (.C(clk),
        .CE(dn_b_2),
        .D(rom_k_q_reg[2]),
        .Q(k_max[2]),
        .R(1'b0));
  FDRE \k_max_reg[3] 
       (.C(clk),
        .CE(dn_b_2),
        .D(rom_k_q_reg[3]),
        .Q(k_max[3]),
        .R(1'b0));
  FDRE \k_max_reg[4] 
       (.C(clk),
        .CE(dn_b_2),
        .D(rom_k_q_reg[4]),
        .Q(k_max[4]),
        .R(1'b0));
  FDRE \k_max_reg[5] 
       (.C(clk),
        .CE(dn_b_2),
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
  LUT3 #(
    .INIT(8'h80)) 
    \ml_reg[1]_srl2___mv_reg_r_0_i_1 
       (.I0(Q[0]),
        .I1(nat_e_vld),
        .I2(nat_e_last),
        .O(p_2_out));
  LUT2 #(
    .INIT(4'h8)) 
    \mv_reg[1]_srl2___mv_reg_r_0_i_1 
       (.I0(nat_e_vld),
        .I1(Q[0]),
        .O(mv0));
  LUT4 #(
    .INIT(16'hE000)) 
    \n_last[7]_i_1 
       (.I0(wr_is_last),
        .I1(s_axis_tlast),
        .I2(s_axis_tvalid),
        .I3(Q[2]),
        .O(E));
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
  LUT4 #(
    .INIT(16'hFFF8)) 
    \out_e_q[1]_i_2 
       (.I0(\out_e_q[3]_i_2_n_0 ),
        .I1(out_kdiff1[1]),
        .I2(\out_e_q[1]_i_3_n_0 ),
        .I3(\out_e_q[1]_i_4_n_0 ),
        .O(\out_e_q[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000002030200)) 
    \out_e_q[1]_i_3 
       (.I0(out_m16_1[5]),
        .I1(out_kdiff1[3]),
        .I2(out_kdiff1[4]),
        .I3(out_kdiff1[2]),
        .I4(out_m16_1[1]),
        .I5(out_kdiff1[1]),
        .O(\out_e_q[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000020302000)) 
    \out_e_q[1]_i_4 
       (.I0(out_m16_1[13]),
        .I1(out_kdiff1[4]),
        .I2(out_kdiff1[3]),
        .I3(out_kdiff1[2]),
        .I4(out_m16_1[9]),
        .I5(out_kdiff1[1]),
        .O(\out_e_q[1]_i_4_n_0 ));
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
        .Q(out_e_q[0]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[10] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[10]_i_1_n_0 ),
        .Q(out_e_q[10]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[11] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[11]_i_1_n_0 ),
        .Q(out_e_q[11]),
        .R(1'b0));
  FDRE \out_e_q_reg[12] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[12]_i_1_n_0 ),
        .Q(out_e_q[12]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[13] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[13]_i_1_n_0 ),
        .Q(out_e_q[13]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[14] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[14]_i_1_n_0 ),
        .Q(out_e_q[14]),
        .R(1'b0));
  FDRE \out_e_q_reg[15] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[15]_i_2_n_0 ),
        .Q(out_e_q[15]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[16] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[16]_i_1_n_0 ),
        .Q(out_e_q[16]),
        .R(1'b0));
  FDRE \out_e_q_reg[1] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[1]_i_1_n_0 ),
        .Q(out_e_q[1]),
        .R(1'b0));
  FDRE \out_e_q_reg[2] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[2]_i_1_n_0 ),
        .Q(out_e_q[2]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[3] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[3]_i_1_n_0 ),
        .Q(out_e_q[3]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[4] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[4]_i_1_n_0 ),
        .Q(out_e_q[4]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[5] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[5]_i_1_n_0 ),
        .Q(out_e_q[5]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[6] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[6]_i_1_n_0 ),
        .Q(out_e_q[6]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[7] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[7]_i_1_n_0 ),
        .Q(out_e_q[7]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[8] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[8]_i_1_n_0 ),
        .Q(out_e_q[8]),
        .R(\out_e_q[15]_i_1_n_0 ));
  FDRE \out_e_q_reg[9] 
       (.C(clk),
        .CE(out_v1),
        .D(\out_e_q[9]_i_1_n_0 ),
        .Q(out_e_q[9]),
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
  LUT2 #(
    .INIT(4'h8)) 
    out_l0_i_1
       (.I0(l1),
        .I1(v1),
        .O(out_l00));
  FDRE out_l0_reg
       (.C(clk),
        .CE(1'b1),
        .D(out_l00),
        .Q(out_l0),
        .R(rst_n_0));
  FDRE out_l1_reg
       (.C(clk),
        .CE(1'b1),
        .D(out_l0),
        .Q(out_l1),
        .R(rst_n_0));
  FDRE out_last_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(out_l1),
        .Q(nat_e_last),
        .R(rst_n_0));
  FDSE out_m0_reg
       (.C(clk),
        .CE(1'b1),
        .D(out_m0_reg_0),
        .Q(out_m0),
        .S(rst_n_0));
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
        .R(rst_n_0));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* ORIG_CELL_NAME = "out_sel_q_reg" *) 
  (* RTL_MAX_FANOUT = "found" *) 
  FDRE out_sel_q_reg_rep
       (.C(clk),
        .CE(1'b1),
        .D(Q[0]),
        .Q(out_sel_q_reg_rep_n_0),
        .R(rst_n_0));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* ORIG_CELL_NAME = "out_sel_q_reg" *) 
  (* RTL_MAX_FANOUT = "found" *) 
  FDRE out_sel_q_reg_rep__0
       (.C(clk),
        .CE(1'b1),
        .D(Q[0]),
        .Q(out_sel_q_reg_rep__0_n_0),
        .R(rst_n_0));
  FDRE out_v0_reg
       (.C(clk),
        .CE(1'b1),
        .D(v1),
        .Q(out_v0),
        .R(rst_n_0));
  FDRE out_v1_reg
       (.C(clk),
        .CE(1'b1),
        .D(out_v0),
        .Q(out_v1),
        .R(rst_n_0));
  FDRE out_vld_o_reg
       (.C(clk),
        .CE(1'b1),
        .D(out_v1),
        .Q(nat_e_vld),
        .R(rst_n_0));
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
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_1
       (.I0(out_e_q[16]),
        .I1(Q[0]),
        .I2(\b1_reg[16] [16]),
        .O(B[16]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_10
       (.I0(out_e_q[7]),
        .I1(Q[0]),
        .I2(\b1_reg[16] [7]),
        .O(B[7]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_11
       (.I0(out_e_q[6]),
        .I1(Q[0]),
        .I2(\b1_reg[16] [6]),
        .O(B[6]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_12
       (.I0(out_e_q[5]),
        .I1(Q[0]),
        .I2(\b1_reg[16] [5]),
        .O(B[5]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_13
       (.I0(out_e_q[4]),
        .I1(Q[0]),
        .I2(\b1_reg[16] [4]),
        .O(B[4]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_14
       (.I0(out_e_q[3]),
        .I1(Q[0]),
        .I2(\b1_reg[16] [3]),
        .O(B[3]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_15
       (.I0(out_e_q[2]),
        .I1(Q[0]),
        .I2(\b1_reg[16] [2]),
        .O(B[2]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_16
       (.I0(out_e_q[1]),
        .I1(Q[0]),
        .I2(\b1_reg[16] [1]),
        .O(B[1]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_17
       (.I0(out_e_q[0]),
        .I1(Q[0]),
        .I2(\b1_reg[16] [0]),
        .O(B[0]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_2
       (.I0(out_e_q[15]),
        .I1(Q[0]),
        .I2(\b1_reg[16] [15]),
        .O(B[15]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_3
       (.I0(out_e_q[14]),
        .I1(Q[0]),
        .I2(\b1_reg[16] [14]),
        .O(B[14]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_4
       (.I0(out_e_q[13]),
        .I1(Q[0]),
        .I2(\b1_reg[16] [13]),
        .O(B[13]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_5
       (.I0(out_e_q[12]),
        .I1(Q[0]),
        .I2(\b1_reg[16] [12]),
        .O(B[12]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_6
       (.I0(out_e_q[11]),
        .I1(Q[0]),
        .I2(\b1_reg[16] [11]),
        .O(B[11]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_7
       (.I0(out_e_q[10]),
        .I1(Q[0]),
        .I2(\b1_reg[16] [10]),
        .O(B[10]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_8
       (.I0(out_e_q[9]),
        .I1(Q[0]),
        .I2(\b1_reg[16] [9]),
        .O(B[9]));
  LUT3 #(
    .INIT(8'hB8)) 
    p_lo_reg_i_9
       (.I0(out_e_q[8]),
        .I1(Q[0]),
        .I2(\b1_reg[16] [8]),
        .O(B[8]));
  LUT3 #(
    .INIT(8'hAC)) 
    \rom_k_q[3]_i_4 
       (.I0(\rom_k_q_reg[5]_0 [2]),
        .I1(s_axis_tdata[2]),
        .I2(out_sel_q_reg_rep__0_n_0),
        .O(rom_addr[2]));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \rom_k_q[3]_i_7 
       (.I0(\rom_k_q_reg[5]_0 [6]),
        .I1(s_axis_tdata[6]),
        .I2(out_sel_q_reg_rep_n_0),
        .O(\rom_k_q[3]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'hAC)) 
    \rom_k_q[3]_i_8 
       (.I0(\rom_k_q_reg[5]_0 [1]),
        .I1(s_axis_tdata[1]),
        .I2(out_sel_q_reg_rep_n_0),
        .O(rom_addr[1]));
  LUT3 #(
    .INIT(8'hAC)) 
    \rom_k_q[4]_i_2 
       (.I0(\rom_k_q_reg[5]_0 [3]),
        .I1(s_axis_tdata[3]),
        .I2(out_sel_q_reg_rep__0_n_0),
        .O(rom_addr[3]));
  LUT3 #(
    .INIT(8'hAC)) 
    \rom_k_q[4]_i_4 
       (.I0(\rom_k_q_reg[5]_0 [6]),
        .I1(s_axis_tdata[6]),
        .I2(out_sel_q_reg_rep__0_n_0),
        .O(rom_addr[6]));
  LUT3 #(
    .INIT(8'hAC)) 
    \rom_k_q[4]_i_5 
       (.I0(\rom_k_q_reg[5]_0 [7]),
        .I1(s_axis_tdata[7]),
        .I2(out_sel_q_reg_rep__0_n_0),
        .O(rom_addr[7]));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \rom_k_q[4]_i_6 
       (.I0(\rom_k_q_reg[5]_0 [1]),
        .I1(s_axis_tdata[1]),
        .I2(out_sel_q),
        .O(\rom_k_q[4]_i_6_n_0 ));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \rom_k_q[4]_i_7 
       (.I0(\rom_k_q_reg[5]_0 [2]),
        .I1(s_axis_tdata[2]),
        .I2(out_sel_q_reg_rep_n_0),
        .O(\rom_k_q[4]_i_7_n_0 ));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \rom_k_q[4]_i_8 
       (.I0(\rom_k_q_reg[5]_0 [3]),
        .I1(s_axis_tdata[3]),
        .I2(out_sel_q),
        .O(\rom_k_q[4]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'hFF80)) 
    \rom_k_q[5]_i_1 
       (.I0(Q[2]),
        .I1(s_axis_tvalid),
        .I2(s_axis_tuser),
        .I3(v1),
        .O(rom_k_q0));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \rom_k_q[5]_i_2 
       (.I0(\rom_k_q_reg[5]_0 [7]),
        .I1(s_axis_tdata[7]),
        .I2(out_sel_q),
        .O(\rom_k_q[5]_i_2_n_0 ));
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
        .D(\rom_k_q[5]_i_2_n_0 ),
        .Q(rom_k_q_reg[5]),
        .R(1'b0));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p2_d16" *) 
  (* \MEM.PORTB.DATA_BIT_LAYOUT  = "p0_d2" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "5120" *) 
  (* RTL_RAM_NAME = "softmax_top/g_online_nat.u_on_nat/rom_mf_q_reg" *) 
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
       (.ADDRARDADDR({1'b0,1'b0,rom_mf_q_reg_i_1_n_0,rom_mf_q_reg_i_2_n_0,rom_addr[5:4],rom_mf_q_reg_i_5_n_0,rom_mf_q_reg_i_6_n_0,rom_mf_q_reg_i_7_n_0,rom_addr[0],1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b0,rom_mf_q_reg_i_1_n_0,rom_mf_q_reg_i_2_n_0,rom_addr[5:4],rom_mf_q_reg_i_5_n_0,rom_mf_q_reg_i_6_n_0,rom_mf_q_reg_i_7_n_0,rom_addr[0],1'b0,1'b0,1'b0,1'b0}),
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
       (.I0(\rom_k_q_reg[5]_0 [7]),
        .I1(s_axis_tdata[7]),
        .I2(out_sel_q),
        .O(rom_mf_q_reg_i_1_n_0));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    rom_mf_q_reg_i_2
       (.I0(\rom_k_q_reg[5]_0 [6]),
        .I1(s_axis_tdata[6]),
        .I2(out_sel_q_reg_rep_n_0),
        .O(rom_mf_q_reg_i_2_n_0));
  LUT3 #(
    .INIT(8'hAC)) 
    rom_mf_q_reg_i_3
       (.I0(\rom_k_q_reg[5]_0 [5]),
        .I1(s_axis_tdata[5]),
        .I2(out_sel_q_reg_rep__0_n_0),
        .O(rom_addr[5]));
  LUT3 #(
    .INIT(8'hAC)) 
    rom_mf_q_reg_i_4
       (.I0(\rom_k_q_reg[5]_0 [4]),
        .I1(s_axis_tdata[4]),
        .I2(out_sel_q_reg_rep__0_n_0),
        .O(rom_addr[4]));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    rom_mf_q_reg_i_5
       (.I0(\rom_k_q_reg[5]_0 [3]),
        .I1(s_axis_tdata[3]),
        .I2(out_sel_q),
        .O(rom_mf_q_reg_i_5_n_0));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    rom_mf_q_reg_i_6
       (.I0(\rom_k_q_reg[5]_0 [2]),
        .I1(s_axis_tdata[2]),
        .I2(out_sel_q_reg_rep_n_0),
        .O(rom_mf_q_reg_i_6_n_0));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    rom_mf_q_reg_i_7
       (.I0(\rom_k_q_reg[5]_0 [1]),
        .I1(s_axis_tdata[1]),
        .I2(out_sel_q),
        .O(rom_mf_q_reg_i_7_n_0));
  LUT3 #(
    .INIT(8'hAC)) 
    rom_mf_q_reg_i_8
       (.I0(\rom_k_q_reg[5]_0 [0]),
        .I1(s_axis_tdata[0]),
        .I2(out_sel_q_reg_rep_n_0),
        .O(rom_addr[0]));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[11]_i_2 
       (.I0(ds_zero_b2),
        .I1(s_st2[12]),
        .I2(ds_b2[0]),
        .I3(s_st2[11]),
        .I4(t_b2[11]),
        .O(\s20[11]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[11]_i_3 
       (.I0(ds_zero_b2),
        .I1(s_st2[11]),
        .I2(ds_b2[0]),
        .I3(s_st2[10]),
        .I4(t_b2[10]),
        .O(\s20[11]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[11]_i_4 
       (.I0(ds_zero_b2),
        .I1(s_st2[10]),
        .I2(ds_b2[0]),
        .I3(s_st2[9]),
        .I4(t_b2[9]),
        .O(\s20[11]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[11]_i_5 
       (.I0(ds_zero_b2),
        .I1(s_st2[9]),
        .I2(ds_b2[0]),
        .I3(s_st2[8]),
        .I4(t_b2[8]),
        .O(\s20[11]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[15]_i_2 
       (.I0(ds_zero_b2_reg_rep_n_0),
        .I1(s_st2[16]),
        .I2(\ds_b2_reg[0]_rep_n_0 ),
        .I3(s_st2[15]),
        .I4(t_b2[15]),
        .O(\s20[15]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[15]_i_3 
       (.I0(ds_zero_b2),
        .I1(s_st2[15]),
        .I2(ds_b2[0]),
        .I3(s_st2[14]),
        .I4(t_b2[14]),
        .O(\s20[15]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[15]_i_4 
       (.I0(ds_zero_b2),
        .I1(s_st2[14]),
        .I2(ds_b2[0]),
        .I3(s_st2[13]),
        .I4(t_b2[13]),
        .O(\s20[15]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[15]_i_5 
       (.I0(ds_zero_b2),
        .I1(s_st2[13]),
        .I2(ds_b2[0]),
        .I3(s_st2[12]),
        .I4(t_b2[12]),
        .O(\s20[15]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[19]_i_2 
       (.I0(ds_zero_b2_reg_rep_n_0),
        .I1(s_st2[20]),
        .I2(\ds_b2_reg[0]_rep_n_0 ),
        .I3(s_st2[19]),
        .I4(t_b2[19]),
        .O(\s20[19]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[19]_i_3 
       (.I0(ds_zero_b2_reg_rep_n_0),
        .I1(s_st2[19]),
        .I2(\ds_b2_reg[0]_rep_n_0 ),
        .I3(s_st2[18]),
        .I4(t_b2[18]),
        .O(\s20[19]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[19]_i_4 
       (.I0(ds_zero_b2_reg_rep_n_0),
        .I1(s_st2[18]),
        .I2(\ds_b2_reg[0]_rep_n_0 ),
        .I3(s_st2[17]),
        .I4(t_b2[17]),
        .O(\s20[19]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[19]_i_5 
       (.I0(ds_zero_b2_reg_rep_n_0),
        .I1(s_st2[17]),
        .I2(\ds_b2_reg[0]_rep_n_0 ),
        .I3(s_st2[16]),
        .I4(t_b2[16]),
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
        .I4(t_b2[20]),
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
        .I4(t_b2[3]),
        .O(\s20[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[3]_i_3 
       (.I0(ds_zero_b2),
        .I1(s_st2[3]),
        .I2(ds_b2[0]),
        .I3(s_st2[2]),
        .I4(t_b2[2]),
        .O(\s20[3]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[3]_i_4 
       (.I0(ds_zero_b2),
        .I1(s_st2[2]),
        .I2(ds_b2[0]),
        .I3(s_st2[1]),
        .I4(t_b2[1]),
        .O(\s20[3]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[3]_i_5 
       (.I0(ds_zero_b2),
        .I1(s_st2[1]),
        .I2(ds_b2[0]),
        .I3(s_st2[0]),
        .I4(t_b2[0]),
        .O(\s20[3]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[7]_i_2 
       (.I0(ds_zero_b2),
        .I1(s_st2[8]),
        .I2(ds_b2[0]),
        .I3(s_st2[7]),
        .I4(t_b2[7]),
        .O(\s20[7]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[7]_i_3 
       (.I0(ds_zero_b2),
        .I1(s_st2[7]),
        .I2(ds_b2[0]),
        .I3(s_st2[6]),
        .I4(t_b2[6]),
        .O(\s20[7]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[7]_i_4 
       (.I0(ds_zero_b2),
        .I1(s_st2[6]),
        .I2(ds_b2[0]),
        .I3(s_st2[5]),
        .I4(t_b2[5]),
        .O(\s20[7]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hBABF4540)) 
    \s20[7]_i_5 
       (.I0(ds_zero_b2),
        .I1(s_st2[5]),
        .I2(ds_b2[0]),
        .I3(s_st2[4]),
        .I4(t_b2[4]),
        .O(\s20[7]_i_5_n_0 ));
  FDRE \s20_reg[0] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[3]_i_1_n_7 ),
        .Q(s20[0]),
        .R(1'b0));
  FDRE \s20_reg[10] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[11]_i_1_n_5 ),
        .Q(s20[10]),
        .R(1'b0));
  FDRE \s20_reg[11] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[11]_i_1_n_4 ),
        .Q(s20[11]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \s20_reg[11]_i_1 
       (.CI(\s20_reg[7]_i_1_n_0 ),
        .CO({\s20_reg[11]_i_1_n_0 ,\NLW_s20_reg[11]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(t_b2[11:8]),
        .O({\s20_reg[11]_i_1_n_4 ,\s20_reg[11]_i_1_n_5 ,\s20_reg[11]_i_1_n_6 ,\s20_reg[11]_i_1_n_7 }),
        .S({\s20[11]_i_2_n_0 ,\s20[11]_i_3_n_0 ,\s20[11]_i_4_n_0 ,\s20[11]_i_5_n_0 }));
  FDRE \s20_reg[12] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[15]_i_1_n_7 ),
        .Q(s20[12]),
        .R(1'b0));
  FDRE \s20_reg[13] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[15]_i_1_n_6 ),
        .Q(s20[13]),
        .R(1'b0));
  FDRE \s20_reg[14] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[15]_i_1_n_5 ),
        .Q(s20[14]),
        .R(1'b0));
  FDRE \s20_reg[15] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[15]_i_1_n_4 ),
        .Q(s20[15]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \s20_reg[15]_i_1 
       (.CI(\s20_reg[11]_i_1_n_0 ),
        .CO({\s20_reg[15]_i_1_n_0 ,\NLW_s20_reg[15]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(t_b2[15:12]),
        .O({\s20_reg[15]_i_1_n_4 ,\s20_reg[15]_i_1_n_5 ,\s20_reg[15]_i_1_n_6 ,\s20_reg[15]_i_1_n_7 }),
        .S({\s20[15]_i_2_n_0 ,\s20[15]_i_3_n_0 ,\s20[15]_i_4_n_0 ,\s20[15]_i_5_n_0 }));
  FDRE \s20_reg[16] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[19]_i_1_n_7 ),
        .Q(s20[16]),
        .R(1'b0));
  FDRE \s20_reg[17] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[19]_i_1_n_6 ),
        .Q(s20[17]),
        .R(1'b0));
  FDRE \s20_reg[18] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[19]_i_1_n_5 ),
        .Q(s20[18]),
        .R(1'b0));
  FDRE \s20_reg[19] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[19]_i_1_n_4 ),
        .Q(s20[19]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \s20_reg[19]_i_1 
       (.CI(\s20_reg[15]_i_1_n_0 ),
        .CO({\s20_reg[19]_i_1_n_0 ,\NLW_s20_reg[19]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(t_b2[19:16]),
        .O({\s20_reg[19]_i_1_n_4 ,\s20_reg[19]_i_1_n_5 ,\s20_reg[19]_i_1_n_6 ,\s20_reg[19]_i_1_n_7 }),
        .S({\s20[19]_i_2_n_0 ,\s20[19]_i_3_n_0 ,\s20[19]_i_4_n_0 ,\s20[19]_i_5_n_0 }));
  FDRE \s20_reg[1] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[3]_i_1_n_6 ),
        .Q(s20[1]),
        .R(1'b0));
  FDRE \s20_reg[20] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[23]_i_1_n_7 ),
        .Q(s20[20]),
        .R(1'b0));
  FDRE \s20_reg[21] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[23]_i_1_n_6 ),
        .Q(s20[21]),
        .R(1'b0));
  FDRE \s20_reg[22] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[23]_i_1_n_5 ),
        .Q(s20[22]),
        .R(1'b0));
  FDRE \s20_reg[23] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[23]_i_1_n_4 ),
        .Q(s20[23]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \s20_reg[23]_i_1 
       (.CI(\s20_reg[19]_i_1_n_0 ),
        .CO({\s20_reg[23]_i_1_n_0 ,\NLW_s20_reg[23]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,t_b2[20]}),
        .O({\s20_reg[23]_i_1_n_4 ,\s20_reg[23]_i_1_n_5 ,\s20_reg[23]_i_1_n_6 ,\s20_reg[23]_i_1_n_7 }),
        .S({s_sh[23:21],\s20[23]_i_5_n_0 }));
  FDRE \s20_reg[24] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[27]_i_1_n_7 ),
        .Q(s20[24]),
        .R(1'b0));
  FDRE \s20_reg[25] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[27]_i_1_n_6 ),
        .Q(s20[25]),
        .R(1'b0));
  FDRE \s20_reg[26] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[27]_i_1_n_5 ),
        .Q(s20[26]),
        .R(1'b0));
  FDRE \s20_reg[27] 
       (.C(clk),
        .CE(v_b2),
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
        .CE(v_b2),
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
        .S({1'b0,1'b0,1'b0,s_sh[28]}));
  FDRE \s20_reg[2] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[3]_i_1_n_5 ),
        .Q(s20[2]),
        .R(1'b0));
  FDRE \s20_reg[3] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[3]_i_1_n_4 ),
        .Q(s20[3]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \s20_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\s20_reg[3]_i_1_n_0 ,\NLW_s20_reg[3]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(t_b2[3:0]),
        .O({\s20_reg[3]_i_1_n_4 ,\s20_reg[3]_i_1_n_5 ,\s20_reg[3]_i_1_n_6 ,\s20_reg[3]_i_1_n_7 }),
        .S({\s20[3]_i_2_n_0 ,\s20[3]_i_3_n_0 ,\s20[3]_i_4_n_0 ,\s20[3]_i_5_n_0 }));
  FDRE \s20_reg[4] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[7]_i_1_n_7 ),
        .Q(s20[4]),
        .R(1'b0));
  FDRE \s20_reg[5] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[7]_i_1_n_6 ),
        .Q(s20[5]),
        .R(1'b0));
  FDRE \s20_reg[6] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[7]_i_1_n_5 ),
        .Q(s20[6]),
        .R(1'b0));
  FDRE \s20_reg[7] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[7]_i_1_n_4 ),
        .Q(s20[7]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \s20_reg[7]_i_1 
       (.CI(\s20_reg[3]_i_1_n_0 ),
        .CO({\s20_reg[7]_i_1_n_0 ,\NLW_s20_reg[7]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(t_b2[7:4]),
        .O({\s20_reg[7]_i_1_n_4 ,\s20_reg[7]_i_1_n_5 ,\s20_reg[7]_i_1_n_6 ,\s20_reg[7]_i_1_n_7 }),
        .S({\s20[7]_i_2_n_0 ,\s20[7]_i_3_n_0 ,\s20[7]_i_4_n_0 ,\s20[7]_i_5_n_0 }));
  FDRE \s20_reg[8] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[11]_i_1_n_7 ),
        .Q(s20[8]),
        .R(1'b0));
  FDRE \s20_reg[9] 
       (.C(clk),
        .CE(v_b2),
        .D(\s20_reg[11]_i_1_n_6 ),
        .Q(s20[9]),
        .R(1'b0));
  LUT3 #(
    .INIT(8'h10)) 
    s_st1_inferred_i_1
       (.I0(\ds_b2_reg[4]_rep_n_0 ),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(s20[28]),
        .O(s_st1[28]));
  LUT4 #(
    .INIT(16'h00AC)) 
    s_st1_inferred_i_10
       (.I0(s20[27]),
        .I1(s20[19]),
        .I2(\ds_b2_reg[3]_rep_n_0 ),
        .I3(\ds_b2_reg[4]_rep_n_0 ),
        .O(s_st1[19]));
  LUT4 #(
    .INIT(16'h00AC)) 
    s_st1_inferred_i_11
       (.I0(s20[26]),
        .I1(s20[18]),
        .I2(\ds_b2_reg[3]_rep_n_0 ),
        .I3(\ds_b2_reg[4]_rep_n_0 ),
        .O(s_st1[18]));
  LUT4 #(
    .INIT(16'h00AC)) 
    s_st1_inferred_i_12
       (.I0(s20[25]),
        .I1(s20[17]),
        .I2(\ds_b2_reg[3]_rep_n_0 ),
        .I3(\ds_b2_reg[4]_rep_n_0 ),
        .O(s_st1[17]));
  LUT4 #(
    .INIT(16'h00AC)) 
    s_st1_inferred_i_13
       (.I0(s20[24]),
        .I1(s20[16]),
        .I2(\ds_b2_reg[3]_rep_n_0 ),
        .I3(\ds_b2_reg[4]_rep_n_0 ),
        .O(s_st1[16]));
  LUT4 #(
    .INIT(16'h00AC)) 
    s_st1_inferred_i_14
       (.I0(s20[23]),
        .I1(s20[15]),
        .I2(\ds_b2_reg[3]_rep_n_0 ),
        .I3(\ds_b2_reg[4]_rep_n_0 ),
        .O(s_st1[15]));
  LUT4 #(
    .INIT(16'h00AC)) 
    s_st1_inferred_i_15
       (.I0(s20[22]),
        .I1(s20[14]),
        .I2(ds_b2[3]),
        .I3(ds_b2[4]),
        .O(s_st1[14]));
  LUT4 #(
    .INIT(16'h00AC)) 
    s_st1_inferred_i_16
       (.I0(s20[21]),
        .I1(s20[13]),
        .I2(ds_b2[3]),
        .I3(ds_b2[4]),
        .O(s_st1[13]));
  LUT5 #(
    .INIT(32'h00CCF0AA)) 
    s_st1_inferred_i_17
       (.I0(s20[12]),
        .I1(s20[20]),
        .I2(s20[28]),
        .I3(ds_b2[4]),
        .I4(ds_b2[3]),
        .O(s_st1[12]));
  LUT5 #(
    .INIT(32'h00CCF0AA)) 
    s_st1_inferred_i_18
       (.I0(s20[11]),
        .I1(s20[19]),
        .I2(s20[27]),
        .I3(ds_b2[4]),
        .I4(ds_b2[3]),
        .O(s_st1[11]));
  LUT5 #(
    .INIT(32'h00CCF0AA)) 
    s_st1_inferred_i_19
       (.I0(s20[10]),
        .I1(s20[18]),
        .I2(s20[26]),
        .I3(ds_b2[4]),
        .I4(ds_b2[3]),
        .O(s_st1[10]));
  LUT3 #(
    .INIT(8'h10)) 
    s_st1_inferred_i_2
       (.I0(\ds_b2_reg[4]_rep_n_0 ),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(s20[27]),
        .O(s_st1[27]));
  LUT5 #(
    .INIT(32'h00CCF0AA)) 
    s_st1_inferred_i_20
       (.I0(s20[9]),
        .I1(s20[17]),
        .I2(s20[25]),
        .I3(ds_b2[4]),
        .I4(ds_b2[3]),
        .O(s_st1[9]));
  LUT5 #(
    .INIT(32'h00CCF0AA)) 
    s_st1_inferred_i_21
       (.I0(s20[8]),
        .I1(s20[16]),
        .I2(s20[24]),
        .I3(ds_b2[4]),
        .I4(ds_b2[3]),
        .O(s_st1[8]));
  LUT5 #(
    .INIT(32'h00CCF0AA)) 
    s_st1_inferred_i_22
       (.I0(s20[7]),
        .I1(s20[15]),
        .I2(s20[23]),
        .I3(ds_b2[4]),
        .I4(ds_b2[3]),
        .O(s_st1[7]));
  LUT5 #(
    .INIT(32'h00CCF0AA)) 
    s_st1_inferred_i_23
       (.I0(s20[6]),
        .I1(s20[14]),
        .I2(s20[22]),
        .I3(ds_b2[4]),
        .I4(ds_b2[3]),
        .O(s_st1[6]));
  LUT5 #(
    .INIT(32'h00CCF0AA)) 
    s_st1_inferred_i_24
       (.I0(s20[5]),
        .I1(s20[13]),
        .I2(s20[21]),
        .I3(ds_b2[4]),
        .I4(ds_b2[3]),
        .O(s_st1[5]));
  LUT6 #(
    .INIT(64'hBF8FB383BC8CB080)) 
    s_st1_inferred_i_25
       (.I0(s20[28]),
        .I1(ds_b2[3]),
        .I2(ds_b2[4]),
        .I3(s20[20]),
        .I4(s20[12]),
        .I5(s20[4]),
        .O(s_st1[4]));
  LUT6 #(
    .INIT(64'hBF8FB383BC8CB080)) 
    s_st1_inferred_i_26
       (.I0(s20[27]),
        .I1(ds_b2[3]),
        .I2(ds_b2[4]),
        .I3(s20[19]),
        .I4(s20[11]),
        .I5(s20[3]),
        .O(s_st1[3]));
  LUT6 #(
    .INIT(64'hBF8FB383BC8CB080)) 
    s_st1_inferred_i_27
       (.I0(s20[26]),
        .I1(ds_b2[3]),
        .I2(ds_b2[4]),
        .I3(s20[18]),
        .I4(s20[10]),
        .I5(s20[2]),
        .O(s_st1[2]));
  LUT6 #(
    .INIT(64'hBF8FB383BC8CB080)) 
    s_st1_inferred_i_28
       (.I0(s20[25]),
        .I1(ds_b2[3]),
        .I2(ds_b2[4]),
        .I3(s20[17]),
        .I4(s20[9]),
        .I5(s20[1]),
        .O(s_st1[1]));
  LUT6 #(
    .INIT(64'hBF8FB383BC8CB080)) 
    s_st1_inferred_i_29
       (.I0(s20[24]),
        .I1(ds_b2[3]),
        .I2(ds_b2[4]),
        .I3(s20[16]),
        .I4(s20[8]),
        .I5(s20[0]),
        .O(s_st1[0]));
  LUT3 #(
    .INIT(8'h10)) 
    s_st1_inferred_i_3
       (.I0(\ds_b2_reg[4]_rep_n_0 ),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(s20[26]),
        .O(s_st1[26]));
  LUT3 #(
    .INIT(8'h10)) 
    s_st1_inferred_i_4
       (.I0(\ds_b2_reg[4]_rep_n_0 ),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(s20[25]),
        .O(s_st1[25]));
  LUT3 #(
    .INIT(8'h10)) 
    s_st1_inferred_i_5
       (.I0(\ds_b2_reg[4]_rep_n_0 ),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(s20[24]),
        .O(s_st1[24]));
  LUT3 #(
    .INIT(8'h10)) 
    s_st1_inferred_i_6
       (.I0(\ds_b2_reg[4]_rep_n_0 ),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(s20[23]),
        .O(s_st1[23]));
  LUT3 #(
    .INIT(8'h10)) 
    s_st1_inferred_i_7
       (.I0(\ds_b2_reg[4]_rep_n_0 ),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(s20[22]),
        .O(s_st1[22]));
  LUT3 #(
    .INIT(8'h10)) 
    s_st1_inferred_i_8
       (.I0(\ds_b2_reg[4]_rep_n_0 ),
        .I1(\ds_b2_reg[3]_rep_n_0 ),
        .I2(s20[21]),
        .O(s_st1[21]));
  LUT4 #(
    .INIT(16'h00AC)) 
    s_st1_inferred_i_9
       (.I0(s20[28]),
        .I1(s20[20]),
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
        .I2(dn_b[0]),
        .I3(dn_b[1]),
        .I4(\t_b2[2]_i_2_n_0 ),
        .I5(\t_b2[0]_i_3_n_0 ),
        .O(\t_b2[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAA300000AA000000)) 
    \t_b2[0]_i_2 
       (.I0(\t_b2[4]_i_3_n_0 ),
        .I1(dn_b[3]),
        .I2(dn_b[4]),
        .I3(dn_b[2]),
        .I4(\t_b2[0]_i_4_n_0 ),
        .I5(m_b[16]),
        .O(\t_b2[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h000B000000080000)) 
    \t_b2[0]_i_3 
       (.I0(m_b[8]),
        .I1(dn_b[3]),
        .I2(dn_b[4]),
        .I3(dn_b[2]),
        .I4(\t_b2[0]_i_4_n_0 ),
        .I5(m_b[0]),
        .O(\t_b2[0]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \t_b2[0]_i_4 
       (.I0(dn_b[0]),
        .I1(dn_b[1]),
        .O(\t_b2[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \t_b2[10]_i_1 
       (.I0(\t_b2[12]_i_2_n_0 ),
        .I1(\t_b2[13]_i_3_n_0 ),
        .I2(dn_b[1]),
        .I3(dn_b[0]),
        .I4(\t_b2[10]_i_2_n_0 ),
        .I5(\t_b2[11]_i_2_n_0 ),
        .O(\t_b2[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000030300000BB88)) 
    \t_b2[10]_i_2 
       (.I0(m_b[14]),
        .I1(dn_b[2]),
        .I2(m_b[18]),
        .I3(m_b[10]),
        .I4(dn_b[4]),
        .I5(dn_b[3]),
        .O(\t_b2[10]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \t_b2[11]_i_1 
       (.I0(\t_b2[13]_i_3_n_0 ),
        .I1(\t_b2[14]_i_3_n_0 ),
        .I2(dn_b[1]),
        .I3(dn_b[0]),
        .I4(\t_b2[11]_i_2_n_0 ),
        .I5(\t_b2[12]_i_2_n_0 ),
        .O(\t_b2[11]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000030300000BB88)) 
    \t_b2[11]_i_2 
       (.I0(m_b[15]),
        .I1(dn_b[2]),
        .I2(m_b[19]),
        .I3(m_b[11]),
        .I4(dn_b[4]),
        .I5(dn_b[3]),
        .O(\t_b2[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \t_b2[12]_i_1 
       (.I0(\t_b2[14]_i_3_n_0 ),
        .I1(\t_b2[14]_i_4_n_0 ),
        .I2(dn_b[1]),
        .I3(dn_b[0]),
        .I4(\t_b2[12]_i_2_n_0 ),
        .I5(\t_b2[13]_i_3_n_0 ),
        .O(\t_b2[12]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h000C00FA)) 
    \t_b2[12]_i_2 
       (.I0(m_b[12]),
        .I1(m_b[16]),
        .I2(dn_b[3]),
        .I3(dn_b[4]),
        .I4(dn_b[2]),
        .O(\t_b2[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \t_b2[13]_i_1 
       (.I0(\t_b2[14]_i_4_n_0 ),
        .I1(\t_b2[13]_i_2_n_0 ),
        .I2(dn_b[1]),
        .I3(dn_b[0]),
        .I4(\t_b2[13]_i_3_n_0 ),
        .I5(\t_b2[14]_i_3_n_0 ),
        .O(\t_b2[13]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h000E)) 
    \t_b2[13]_i_2 
       (.I0(m_b[16]),
        .I1(dn_b[2]),
        .I2(dn_b[4]),
        .I3(dn_b[3]),
        .O(\t_b2[13]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h000A000C)) 
    \t_b2[13]_i_3 
       (.I0(m_b[17]),
        .I1(m_b[13]),
        .I2(dn_b[3]),
        .I3(dn_b[4]),
        .I4(dn_b[2]),
        .O(\t_b2[13]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h4545454444454444)) 
    \t_b2[14]_i_1 
       (.I0(dn_zero_b),
        .I1(\t_b2[14]_i_2_n_0 ),
        .I2(dn_b[1]),
        .I3(dn_b[0]),
        .I4(\t_b2[14]_i_3_n_0 ),
        .I5(\t_b2[14]_i_4_n_0 ),
        .O(\t_b2[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0A000000FC000000)) 
    \t_b2[14]_i_2 
       (.I0(m_b[17]),
        .I1(m_b[16]),
        .I2(dn_b[2]),
        .I3(\t_b2[16]_i_3_n_0 ),
        .I4(dn_b[1]),
        .I5(dn_b[0]),
        .O(\t_b2[14]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h000A000C)) 
    \t_b2[14]_i_3 
       (.I0(m_b[18]),
        .I1(m_b[14]),
        .I2(dn_b[3]),
        .I3(dn_b[4]),
        .I4(dn_b[2]),
        .O(\t_b2[14]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h000A000C)) 
    \t_b2[14]_i_4 
       (.I0(m_b[19]),
        .I1(m_b[15]),
        .I2(dn_b[3]),
        .I3(dn_b[4]),
        .I4(dn_b[2]),
        .O(\t_b2[14]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFC8000800)) 
    \t_b2[15]_i_1 
       (.I0(m_b[17]),
        .I1(dn_b[1]),
        .I2(dn_b[0]),
        .I3(\t_b2[18]_i_2_n_0 ),
        .I4(m_b[18]),
        .I5(\t_b2[15]_i_2_n_0 ),
        .O(\t_b2[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000000E0E0FF00)) 
    \t_b2[15]_i_2 
       (.I0(m_b[16]),
        .I1(dn_b[2]),
        .I2(\t_b2[16]_i_3_n_0 ),
        .I3(\t_b2[14]_i_4_n_0 ),
        .I4(dn_b[0]),
        .I5(dn_b[1]),
        .O(\t_b2[15]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFC8000800)) 
    \t_b2[16]_i_1 
       (.I0(m_b[18]),
        .I1(dn_b[1]),
        .I2(dn_b[0]),
        .I3(\t_b2[18]_i_2_n_0 ),
        .I4(m_b[19]),
        .I5(\t_b2[16]_i_2_n_0 ),
        .O(\t_b2[16]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000000A00FC00)) 
    \t_b2[16]_i_2 
       (.I0(m_b[17]),
        .I1(m_b[16]),
        .I2(dn_b[2]),
        .I3(\t_b2[16]_i_3_n_0 ),
        .I4(dn_b[0]),
        .I5(dn_b[1]),
        .O(\t_b2[16]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \t_b2[16]_i_3 
       (.I0(dn_b[4]),
        .I1(dn_b[3]),
        .O(\t_b2[16]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFCAF0000FCA00000)) 
    \t_b2[17]_i_1 
       (.I0(m_b[19]),
        .I1(m_b[18]),
        .I2(dn_b[1]),
        .I3(dn_b[0]),
        .I4(\t_b2[18]_i_2_n_0 ),
        .I5(m_b[17]),
        .O(\t_b2[17]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0050504000005040)) 
    \t_b2[18]_i_1 
       (.I0(dn_zero_b),
        .I1(m_b[18]),
        .I2(\t_b2[18]_i_2_n_0 ),
        .I3(dn_b[1]),
        .I4(dn_b[0]),
        .I5(m_b[19]),
        .O(\t_b2[18]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h01)) 
    \t_b2[18]_i_2 
       (.I0(dn_b[3]),
        .I1(dn_b[4]),
        .I2(dn_b[2]),
        .O(\t_b2[18]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \t_b2[19]_i_1 
       (.I0(dn_zero_b),
        .I1(v_b),
        .O(t_b2_1));
  LUT6 #(
    .INIT(64'h0000000000030002)) 
    \t_b2[19]_i_2 
       (.I0(dn_b[0]),
        .I1(dn_b[3]),
        .I2(dn_b[4]),
        .I3(dn_b[2]),
        .I4(m_b[19]),
        .I5(dn_b[1]),
        .O(\t_b2[19]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h5544504400445044)) 
    \t_b2[1]_i_1 
       (.I0(dn_zero_b),
        .I1(\t_b2[1]_i_2_n_0 ),
        .I2(\t_b2[2]_i_2_n_0 ),
        .I3(dn_b[0]),
        .I4(dn_b[1]),
        .I5(\t_b2[4]_i_2_n_0 ),
        .O(\t_b2[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFEFECECEC)) 
    \t_b2[1]_i_2 
       (.I0(\t_b2[3]_i_2_n_0 ),
        .I1(\t_b2[1]_i_3_n_0 ),
        .I2(dn_b[1]),
        .I3(m_b[17]),
        .I4(\t_b2[1]_i_4_n_0 ),
        .I5(\t_b2[1]_i_5_n_0 ),
        .O(\t_b2[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00000000000B0008)) 
    \t_b2[1]_i_3 
       (.I0(m_b[9]),
        .I1(dn_b[3]),
        .I2(dn_b[4]),
        .I3(dn_b[2]),
        .I4(m_b[1]),
        .I5(dn_b[1]),
        .O(\t_b2[1]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h04)) 
    \t_b2[1]_i_4 
       (.I0(dn_b[3]),
        .I1(dn_b[4]),
        .I2(dn_b[2]),
        .O(\t_b2[1]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0044004000040000)) 
    \t_b2[1]_i_5 
       (.I0(dn_b[1]),
        .I1(dn_b[2]),
        .I2(dn_b[3]),
        .I3(dn_b[4]),
        .I4(m_b[5]),
        .I5(m_b[13]),
        .O(\t_b2[1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \t_b2[20]_i_1 
       (.I0(dn_zero_b),
        .I1(dn_b[1]),
        .I2(dn_b[0]),
        .I3(dn_b[2]),
        .I4(dn_b[4]),
        .I5(dn_b[3]),
        .O(\t_b2[20]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hCAFFCAF0CA0FCA00)) 
    \t_b2[2]_i_1 
       (.I0(\t_b2[3]_i_2_n_0 ),
        .I1(\t_b2[5]_i_2_n_0 ),
        .I2(dn_b[1]),
        .I3(dn_b[0]),
        .I4(\t_b2[2]_i_2_n_0 ),
        .I5(\t_b2[4]_i_2_n_0 ),
        .O(\t_b2[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hABABABAAAAABAAAA)) 
    \t_b2[2]_i_2 
       (.I0(\t_b2[2]_i_3_n_0 ),
        .I1(dn_b[2]),
        .I2(dn_b[4]),
        .I3(dn_b[3]),
        .I4(m_b[2]),
        .I5(m_b[10]),
        .O(\t_b2[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000AACC00F00000)) 
    \t_b2[2]_i_3 
       (.I0(m_b[14]),
        .I1(m_b[6]),
        .I2(m_b[18]),
        .I3(dn_b[3]),
        .I4(dn_b[4]),
        .I5(dn_b[2]),
        .O(\t_b2[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFC0CFAFAFC0C0A0A)) 
    \t_b2[3]_i_1 
       (.I0(\t_b2[3]_i_2_n_0 ),
        .I1(\t_b2[5]_i_2_n_0 ),
        .I2(dn_b[0]),
        .I3(\t_b2[6]_i_2_n_0 ),
        .I4(dn_b[1]),
        .I5(\t_b2[4]_i_2_n_0 ),
        .O(\t_b2[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hABABABAAAAABAAAA)) 
    \t_b2[3]_i_2 
       (.I0(\t_b2[3]_i_3_n_0 ),
        .I1(dn_b[2]),
        .I2(dn_b[4]),
        .I3(dn_b[3]),
        .I4(m_b[3]),
        .I5(m_b[11]),
        .O(\t_b2[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000AACC00F00000)) 
    \t_b2[3]_i_3 
       (.I0(m_b[15]),
        .I1(m_b[7]),
        .I2(m_b[19]),
        .I3(dn_b[3]),
        .I4(dn_b[4]),
        .I5(dn_b[2]),
        .O(\t_b2[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \t_b2[4]_i_1 
       (.I0(\t_b2[7]_i_2_n_0 ),
        .I1(\t_b2[5]_i_2_n_0 ),
        .I2(dn_b[0]),
        .I3(\t_b2[6]_i_2_n_0 ),
        .I4(dn_b[1]),
        .I5(\t_b2[4]_i_2_n_0 ),
        .O(\t_b2[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0A0CFFFF0A0C0000)) 
    \t_b2[4]_i_2 
       (.I0(m_b[16]),
        .I1(m_b[8]),
        .I2(dn_b[4]),
        .I3(dn_b[3]),
        .I4(dn_b[2]),
        .I5(\t_b2[4]_i_3_n_0 ),
        .O(\t_b2[4]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h0FCA)) 
    \t_b2[4]_i_3 
       (.I0(m_b[4]),
        .I1(m_b[12]),
        .I2(dn_b[3]),
        .I3(dn_b[4]),
        .O(\t_b2[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFF00CCCCF0F0AAAA)) 
    \t_b2[5]_i_1 
       (.I0(\t_b2[5]_i_2_n_0 ),
        .I1(\t_b2[7]_i_2_n_0 ),
        .I2(\t_b2[6]_i_2_n_0 ),
        .I3(\t_b2[8]_i_2_n_0 ),
        .I4(dn_b[0]),
        .I5(dn_b[1]),
        .O(\t_b2[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0A0CFFFF0A0C0000)) 
    \t_b2[5]_i_2 
       (.I0(m_b[17]),
        .I1(m_b[9]),
        .I2(dn_b[4]),
        .I3(dn_b[3]),
        .I4(dn_b[2]),
        .I5(\t_b2[5]_i_3_n_0 ),
        .O(\t_b2[5]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h0A0C)) 
    \t_b2[5]_i_3 
       (.I0(m_b[13]),
        .I1(m_b[5]),
        .I2(dn_b[4]),
        .I3(dn_b[3]),
        .O(\t_b2[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \t_b2[6]_i_1 
       (.I0(\t_b2[8]_i_2_n_0 ),
        .I1(\t_b2[9]_i_2_n_0 ),
        .I2(\t_b2[6]_i_2_n_0 ),
        .I3(dn_b[1]),
        .I4(dn_b[0]),
        .I5(\t_b2[7]_i_2_n_0 ),
        .O(\t_b2[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0A0CFFFF0A0C0000)) 
    \t_b2[6]_i_2 
       (.I0(m_b[18]),
        .I1(m_b[10]),
        .I2(dn_b[4]),
        .I3(dn_b[3]),
        .I4(dn_b[2]),
        .I5(\t_b2[6]_i_3_n_0 ),
        .O(\t_b2[6]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h0A0C)) 
    \t_b2[6]_i_3 
       (.I0(m_b[14]),
        .I1(m_b[6]),
        .I2(dn_b[4]),
        .I3(dn_b[3]),
        .O(\t_b2[6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCCAAFFF0CCAA00F0)) 
    \t_b2[7]_i_1 
       (.I0(\t_b2[8]_i_2_n_0 ),
        .I1(\t_b2[10]_i_2_n_0 ),
        .I2(\t_b2[7]_i_2_n_0 ),
        .I3(dn_b[1]),
        .I4(dn_b[0]),
        .I5(\t_b2[9]_i_2_n_0 ),
        .O(\t_b2[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0A0CFFFF0A0C0000)) 
    \t_b2[7]_i_2 
       (.I0(m_b[19]),
        .I1(m_b[11]),
        .I2(dn_b[4]),
        .I3(dn_b[3]),
        .I4(dn_b[2]),
        .I5(\t_b2[7]_i_3_n_0 ),
        .O(\t_b2[7]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h0A0C)) 
    \t_b2[7]_i_3 
       (.I0(m_b[15]),
        .I1(m_b[7]),
        .I2(dn_b[4]),
        .I3(dn_b[3]),
        .O(\t_b2[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \t_b2[8]_i_1 
       (.I0(\t_b2[10]_i_2_n_0 ),
        .I1(\t_b2[11]_i_2_n_0 ),
        .I2(dn_b[1]),
        .I3(dn_b[0]),
        .I4(\t_b2[8]_i_2_n_0 ),
        .I5(\t_b2[9]_i_2_n_0 ),
        .O(\t_b2[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FFCCF0AA)) 
    \t_b2[8]_i_2 
       (.I0(m_b[8]),
        .I1(m_b[16]),
        .I2(m_b[12]),
        .I3(dn_b[2]),
        .I4(dn_b[3]),
        .I5(dn_b[4]),
        .O(\t_b2[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \t_b2[9]_i_1 
       (.I0(\t_b2[11]_i_2_n_0 ),
        .I1(\t_b2[12]_i_2_n_0 ),
        .I2(dn_b[1]),
        .I3(dn_b[0]),
        .I4(\t_b2[9]_i_2_n_0 ),
        .I5(\t_b2[10]_i_2_n_0 ),
        .O(\t_b2[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000030300000BB88)) 
    \t_b2[9]_i_2 
       (.I0(m_b[13]),
        .I1(dn_b[2]),
        .I2(m_b[17]),
        .I3(m_b[9]),
        .I4(dn_b[4]),
        .I5(dn_b[3]),
        .O(\t_b2[9]_i_2_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[0] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[0]_i_1_n_0 ),
        .Q(t_b2[0]),
        .R(t_b2_1));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[10] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[10]_i_1_n_0 ),
        .Q(t_b2[10]),
        .R(t_b2_1));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[11] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[11]_i_1_n_0 ),
        .Q(t_b2[11]),
        .R(t_b2_1));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[12] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[12]_i_1_n_0 ),
        .Q(t_b2[12]),
        .R(t_b2_1));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[13] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[13]_i_1_n_0 ),
        .Q(t_b2[13]),
        .R(t_b2_1));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[14] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[14]_i_1_n_0 ),
        .Q(t_b2[14]),
        .R(1'b0));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[15] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[15]_i_1_n_0 ),
        .Q(t_b2[15]),
        .R(t_b2_1));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[16] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[16]_i_1_n_0 ),
        .Q(t_b2[16]),
        .R(t_b2_1));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[17] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[17]_i_1_n_0 ),
        .Q(t_b2[17]),
        .R(t_b2_1));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[18] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[18]_i_1_n_0 ),
        .Q(t_b2[18]),
        .R(1'b0));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[19] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[19]_i_2_n_0 ),
        .Q(t_b2[19]),
        .R(t_b2_1));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[1] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[1]_i_1_n_0 ),
        .Q(t_b2[1]),
        .R(1'b0));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[20] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[20]_i_1_n_0 ),
        .Q(t_b2[20]),
        .R(1'b0));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[2] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[2]_i_1_n_0 ),
        .Q(t_b2[2]),
        .R(t_b2_1));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[3] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[3]_i_1_n_0 ),
        .Q(t_b2[3]),
        .R(t_b2_1));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[4] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[4]_i_1_n_0 ),
        .Q(t_b2[4]),
        .R(t_b2_1));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[5] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[5]_i_1_n_0 ),
        .Q(t_b2[5]),
        .R(t_b2_1));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[6] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[6]_i_1_n_0 ),
        .Q(t_b2[6]),
        .R(t_b2_1));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[7] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[7]_i_1_n_0 ),
        .Q(t_b2[7]),
        .R(t_b2_1));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[8] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[8]_i_1_n_0 ),
        .Q(t_b2[8]),
        .R(t_b2_1));
  (* direct_reset = "no" *) 
  FDRE \t_b2_reg[9] 
       (.C(clk),
        .CE(v_b),
        .D(\t_b2[9]_i_1_n_0 ),
        .Q(t_b2[9]),
        .R(t_b2_1));
  softmax_nat_rom u_nat_rom
       (.D({u_nat_rom_n_0,u_nat_rom_n_1,u_nat_rom_n_2,u_nat_rom_n_3,u_nat_rom_n_4}),
        .rom_addr(rom_addr),
        .\rom_k_q_reg[3] (\rom_k_q[5]_i_2_n_0 ),
        .\rom_k_q_reg[3]_0 (\rom_k_q[3]_i_7_n_0 ),
        .\rom_k_q_reg[4] (\rom_k_q[4]_i_7_n_0 ),
        .\rom_k_q_reg[4]_0 (\rom_k_q[4]_i_8_n_0 ),
        .\rom_k_q_reg[4]_1 (\rom_k_q[4]_i_6_n_0 ));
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
  LUT3 #(
    .INIT(8'h80)) 
    v_a_i_1
       (.I0(s_axis_tuser),
        .I1(s_axis_tvalid),
        .I2(Q[2]),
        .O(in_valid));
  FDRE v_a_reg
       (.C(clk),
        .CE(1'b1),
        .D(in_valid),
        .Q(v_a),
        .R(rst_n_0));
  FDRE v_b2_reg
       (.C(clk),
        .CE(1'b1),
        .D(v_b),
        .Q(v_b2),
        .R(rst_n_0));
  FDRE v_b_reg
       (.C(clk),
        .CE(1'b1),
        .D(v_a),
        .Q(v_b),
        .R(rst_n_0));
endmodule

module softmax_out_fifo
   (dout_vld_reg_0,
    m_axis_tready_0,
    dout,
    start_0,
    D,
    \FSM_onehot_state_reg[1] ,
    m_axis_tready_1,
    m_axis_tready_2,
    E,
    \wr_ptr_reg[0]_0 ,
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
  output [4:0]D;
  output \FSM_onehot_state_reg[1] ;
  output m_axis_tready_1;
  output m_axis_tready_2;
  output [0:0]E;
  input \wr_ptr_reg[0]_0 ;
  input clk;
  input m_axis_tready;
  input [1:0]Q;
  input start;
  input [5:0]\credit_reg[5] ;
  input \credit_reg[5]_0 ;
  input busy;
  input done;
  input [0:0]\wr_ptr_reg[5]_0 ;
  input [8:0]wr_data;

  wire [4:0]D;
  wire [0:0]E;
  wire \FSM_onehot_state_reg[1] ;
  wire [1:0]Q;
  wire busy;
  wire clk;
  wire \credit[4]_i_2_n_0 ;
  wire \credit[5]_i_3_n_0 ;
  wire \credit[5]_i_4_n_0 ;
  wire [5:0]\credit_reg[5] ;
  wire \credit_reg[5]_0 ;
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
  wire [5:0]p_0_in;
  wire [5:0]p_0_in__0;
  wire [4:0]rd_ptr_reg;
  wire \rd_ptr_reg_n_0_[5] ;
  wire start;
  wire start_0;
  wire [8:0]wr_data;
  wire [4:0]wr_ptr_reg;
  wire \wr_ptr_reg[0]_0 ;
  wire [0:0]\wr_ptr_reg[5]_0 ;
  wire \wr_ptr_reg_n_0_[5] ;
  wire [1:0]NLW_mem_reg_0_31_0_5_DOD_UNCONNECTED;
  wire [1:1]NLW_mem_reg_0_31_6_8_DOB_UNCONNECTED;
  wire [1:0]NLW_mem_reg_0_31_6_8_DOC_UNCONNECTED;
  wire [1:0]NLW_mem_reg_0_31_6_8_DOD_UNCONNECTED;

  LUT6 #(
    .INIT(64'hFFFF800080008000)) 
    \FSM_onehot_state[6]_i_3 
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
  LUT5 #(
    .INIT(32'hA9995666)) 
    \credit[1]_i_1 
       (.I0(\credit_reg[5] [0]),
        .I1(\FSM_onehot_state_reg[1] ),
        .I2(dout_vld_reg_0),
        .I3(m_axis_tready),
        .I4(\credit_reg[5] [1]),
        .O(D[0]));
  LUT6 #(
    .INIT(64'hFFD5002AAABF5540)) 
    \credit[2]_i_1 
       (.I0(\credit_reg[5] [0]),
        .I1(m_axis_tready),
        .I2(dout_vld_reg_0),
        .I3(\FSM_onehot_state_reg[1] ),
        .I4(\credit_reg[5] [2]),
        .I5(\credit_reg[5] [1]),
        .O(D[1]));
  LUT3 #(
    .INIT(8'hDF)) 
    \credit[2]_i_2 
       (.I0(Q[1]),
        .I1(\credit_reg[5] [5]),
        .I2(\credit_reg[5]_0 ),
        .O(\FSM_onehot_state_reg[1] ));
  LUT5 #(
    .INIT(32'hDF20FB04)) 
    \credit[3]_i_1 
       (.I0(\credit_reg[5] [0]),
        .I1(\credit[4]_i_2_n_0 ),
        .I2(\credit_reg[5] [1]),
        .I3(\credit_reg[5] [3]),
        .I4(\credit_reg[5] [2]),
        .O(D[2]));
  LUT6 #(
    .INIT(64'hA6AAAAAAAAAAAA9A)) 
    \credit[4]_i_1 
       (.I0(\credit_reg[5] [4]),
        .I1(\credit_reg[5] [1]),
        .I2(\credit[4]_i_2_n_0 ),
        .I3(\credit_reg[5] [0]),
        .I4(\credit_reg[5] [3]),
        .I5(\credit_reg[5] [2]),
        .O(D[3]));
  LUT5 #(
    .INIT(32'hFFDFDFDF)) 
    \credit[4]_i_2 
       (.I0(\credit_reg[5]_0 ),
        .I1(\credit_reg[5] [5]),
        .I2(Q[1]),
        .I3(dout_vld_reg_0),
        .I4(m_axis_tready),
        .O(\credit[4]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hDF202020)) 
    \credit[5]_i_1 
       (.I0(\credit_reg[5]_0 ),
        .I1(\credit_reg[5] [5]),
        .I2(Q[1]),
        .I3(dout_vld_reg_0),
        .I4(m_axis_tready),
        .O(E));
  LUT6 #(
    .INIT(64'hA6AAAAAAA6AAAA99)) 
    \credit[5]_i_2 
       (.I0(\credit_reg[5] [5]),
        .I1(\credit_reg[5] [4]),
        .I2(\credit[5]_i_3_n_0 ),
        .I3(\credit_reg[5] [2]),
        .I4(\credit_reg[5] [3]),
        .I5(\credit[5]_i_4_n_0 ),
        .O(D[4]));
  LUT5 #(
    .INIT(32'hFDDDFFFF)) 
    \credit[5]_i_3 
       (.I0(\credit_reg[5] [0]),
        .I1(\FSM_onehot_state_reg[1] ),
        .I2(dout_vld_reg_0),
        .I3(m_axis_tready),
        .I4(\credit_reg[5] [1]),
        .O(\credit[5]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFF15)) 
    \credit[5]_i_4 
       (.I0(\FSM_onehot_state_reg[1] ),
        .I1(dout_vld_reg_0),
        .I2(m_axis_tready),
        .I3(\credit_reg[5] [0]),
        .I4(\credit_reg[5] [1]),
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
  (* \PinAttr:I2:HOLD_DETOUR  = "192" *) 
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
        .R(\wr_ptr_reg[0]_0 ));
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
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rd_ptr[1]_i_1 
       (.I0(rd_ptr_reg[0]),
        .I1(rd_ptr_reg[1]),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \rd_ptr[2]_i_1 
       (.I0(rd_ptr_reg[2]),
        .I1(rd_ptr_reg[1]),
        .I2(rd_ptr_reg[0]),
        .O(p_0_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \rd_ptr[3]_i_1 
       (.I0(rd_ptr_reg[3]),
        .I1(rd_ptr_reg[2]),
        .I2(rd_ptr_reg[0]),
        .I3(rd_ptr_reg[1]),
        .O(p_0_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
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
        .R(\wr_ptr_reg[0]_0 ));
  FDRE \rd_ptr_reg[1] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in[1]),
        .Q(rd_ptr_reg[1]),
        .R(\wr_ptr_reg[0]_0 ));
  FDRE \rd_ptr_reg[2] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in[2]),
        .Q(rd_ptr_reg[2]),
        .R(\wr_ptr_reg[0]_0 ));
  FDRE \rd_ptr_reg[3] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in[3]),
        .Q(rd_ptr_reg[3]),
        .R(\wr_ptr_reg[0]_0 ));
  FDRE \rd_ptr_reg[4] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in[4]),
        .Q(rd_ptr_reg[4]),
        .R(\wr_ptr_reg[0]_0 ));
  FDRE \rd_ptr_reg[5] 
       (.C(clk),
        .CE(\dout[7]_i_1_n_0 ),
        .D(p_0_in[5]),
        .Q(\rd_ptr_reg_n_0_[5] ),
        .R(\wr_ptr_reg[0]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \wr_ptr[0]_i_1 
       (.I0(wr_ptr_reg[0]),
        .O(p_0_in__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \wr_ptr[1]_i_1 
       (.I0(wr_ptr_reg[0]),
        .I1(wr_ptr_reg[1]),
        .O(p_0_in__0[1]));
  (* \PinAttr:I0:HOLD_DETOUR  = "192" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \wr_ptr[2]_i_1 
       (.I0(wr_ptr_reg[2]),
        .I1(wr_ptr_reg[1]),
        .I2(wr_ptr_reg[0]),
        .O(p_0_in__0[2]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \wr_ptr[3]_i_1 
       (.I0(wr_ptr_reg[3]),
        .I1(wr_ptr_reg[2]),
        .I2(wr_ptr_reg[0]),
        .I3(wr_ptr_reg[1]),
        .O(p_0_in__0[3]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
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
        .R(\wr_ptr_reg[0]_0 ));
  FDRE \wr_ptr_reg[1] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0[1]),
        .Q(wr_ptr_reg[1]),
        .R(\wr_ptr_reg[0]_0 ));
  FDRE \wr_ptr_reg[2] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0[2]),
        .Q(wr_ptr_reg[2]),
        .R(\wr_ptr_reg[0]_0 ));
  FDRE \wr_ptr_reg[3] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0[3]),
        .Q(wr_ptr_reg[3]),
        .R(\wr_ptr_reg[0]_0 ));
  FDRE \wr_ptr_reg[4] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0[4]),
        .Q(wr_ptr_reg[4]),
        .R(\wr_ptr_reg[0]_0 ));
  FDRE \wr_ptr_reg[5] 
       (.C(clk),
        .CE(\wr_ptr_reg[5]_0 ),
        .D(p_0_in__0[5]),
        .Q(\wr_ptr_reg_n_0_[5] ),
        .R(\wr_ptr_reg[0]_0 ));
endmodule

module softmax_recip
   (out,
    E,
    SR,
    D,
    \rd_cnt_reg[2] ,
    rd_is_last_reg,
    \FSM_onehot_state_reg[1] ,
    \mul_b_reg[24]_0 ,
    \mul_b_reg[24]_1 ,
    \FSM_onehot_state_reg[0] ,
    Q,
    rd_is_last_reg_0,
    \rd_cnt_reg[7] ,
    \g_seed_lut.sh_r_reg[3]_0 ,
    in6,
    p_lo_d,
    P,
    rd_is_last_reg_1,
    rd_is_last_reg_2,
    iss_run_reg,
    iss_run_reg_0,
    \FSM_sequential_st_reg[2]_0 ,
    clk,
    \it_cnt_reg[2]_0 );
  output [23:0]out;
  output [0:0]E;
  output [0:0]SR;
  output [1:0]D;
  output \rd_cnt_reg[2] ;
  output rd_is_last_reg;
  output \FSM_onehot_state_reg[1] ;
  output [7:0]\mul_b_reg[24]_0 ;
  output [24:0]\mul_b_reg[24]_1 ;
  input \FSM_onehot_state_reg[0] ;
  input [3:0]Q;
  input [7:0]rd_is_last_reg_0;
  input [7:0]\rd_cnt_reg[7] ;
  input [24:0]\g_seed_lut.sh_r_reg[3]_0 ;
  input [23:0]in6;
  input [0:0]p_lo_d;
  input [23:0]P;
  input rd_is_last_reg_1;
  input rd_is_last_reg_2;
  input [0:0]iss_run_reg;
  input iss_run_reg_0;
  input \FSM_sequential_st_reg[2]_0 ;
  input clk;
  input [2:0]\it_cnt_reg[2]_0 ;

  wire [1:0]D;
  wire [0:0]E;
  wire \FSM_onehot_state_reg[0] ;
  wire \FSM_onehot_state_reg[1] ;
  wire \FSM_sequential_st[0]_i_1_n_0 ;
  wire \FSM_sequential_st[1]_i_1_n_0 ;
  wire \FSM_sequential_st[2]_i_1_n_0 ;
  wire \FSM_sequential_st[2]_i_2_n_0 ;
  wire \FSM_sequential_st_reg[2]_0 ;
  wire [23:0]P;
  wire [3:0]Q;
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
  wire [24:0]\g_seed_lut.sh_r_reg[3]_0 ;
  (* MAX_FANOUT = "12" *) (* RTL_MAX_FANOUT = "found" *) wire guard;
  wire [23:0]in6;
  wire [23:0]in8;
  wire iss_run_i_2_n_0;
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
  wire \rd_cnt_reg[2] ;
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
  wire [24:0]s_q;
  wire \s_q[16]_i_4_n_0 ;
  wire \s_q[16]_i_5_n_0 ;
  wire \s_q[24]_i_1_n_0 ;
  wire [0:0]s_q_0;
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
    .INIT(64'hFFFFFFFFAAAEAAAA)) 
    \FSM_onehot_state[6]_i_1 
       (.I0(\FSM_onehot_state_reg[0] ),
        .I1(st[2]),
        .I2(st[0]),
        .I3(st[1]),
        .I4(Q[1]),
        .I5(Q[2]),
        .O(E));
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
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [17]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .I3(g0_b0_i_7_n_0),
        .I4(g0_b0_i_8_n_0),
        .I5(g0_b0_i_9_n_0),
        .O(\g_seed_lut.idx_c [0]));
  LUT6 #(
    .INIT(64'h0023002000200020)) 
    g0_b0_i_10
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [16]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [21]),
        .I3(\g_seed_lut.sh_r[0]_i_3_n_0 ),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [15]),
        .I5(\g_seed_lut.sh_r_reg[3]_0 [20]),
        .O(g0_b0_i_10_n_0));
  LUT6 #(
    .INIT(64'hFFFFAAAAAAAEAAAA)) 
    g0_b0_i_11
       (.I0(g0_b0_i_32_n_0),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [14]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [22]),
        .I3(g0_b0_i_30_n_0),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [19]),
        .I5(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .O(g0_b0_i_11_n_0));
  LUT3 #(
    .INIT(8'h04)) 
    g0_b0_i_12
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [22]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .O(g0_b0_i_12_n_0));
  LUT6 #(
    .INIT(64'h0000000001000000)) 
    g0_b0_i_13
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [18]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [19]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [12]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [17]),
        .I5(g0_b0_i_30_n_0),
        .O(g0_b0_i_13_n_0));
  LUT6 #(
    .INIT(64'hAAAAAEAA00000000)) 
    g0_b0_i_14
       (.I0(g0_b0_i_33_n_0),
        .I1(\s_q[16]_i_4_n_0 ),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [21]),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [13]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [19]),
        .I5(\g_seed_lut.sh_r_reg[3]_0 [18]),
        .O(g0_b0_i_14_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFAABAAAAA)) 
    g0_b0_i_15
       (.I0(g0_b0_i_34_n_0),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [22]),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [18]),
        .I5(g0_b0_i_35_n_0),
        .O(g0_b0_i_15_n_0));
  LUT3 #(
    .INIT(8'h02)) 
    g0_b0_i_16
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [16]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [21]),
        .O(g0_b0_i_16_n_0));
  LUT6 #(
    .INIT(64'h0A0A03000A0A0000)) 
    g0_b0_i_17
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .I1(g0_b0_i_30_n_0),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [14]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [19]),
        .I5(\g_seed_lut.sh_r_reg[3]_0 [18]),
        .O(g0_b0_i_17_n_0));
  LUT6 #(
    .INIT(64'hA0A1A0A0A0A0A0A0)) 
    g0_b0_i_18
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [22]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [20]),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [21]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [19]),
        .I5(\g_seed_lut.sh_r_reg[3]_0 [15]),
        .O(g0_b0_i_18_n_0));
  LUT6 #(
    .INIT(64'hFFFF88C8888888C8)) 
    g0_b0_i_19
       (.I0(g0_b0_i_36_n_0),
        .I1(g0_b0_i_16_n_0),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [19]),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [20]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .I5(\g_seed_lut.sh_r_reg[3]_0 [21]),
        .O(g0_b0_i_19_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFEEE)) 
    g0_b0_i_2
       (.I0(g0_b0_i_10_n_0),
        .I1(g0_b0_i_11_n_0),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [17]),
        .I3(g0_b0_i_12_n_0),
        .I4(g0_b0_i_13_n_0),
        .I5(g0_b0_i_14_n_0),
        .O(\g_seed_lut.idx_c [1]));
  LUT6 #(
    .INIT(64'hEEEFEEEEEEEEEEEE)) 
    g0_b0_i_20
       (.I0(g0_b0_i_37_n_0),
        .I1(g0_b0_i_38_n_0),
        .I2(\g_seed_lut.sh_r[0]_i_3_n_0 ),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [21]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [20]),
        .I5(\g_seed_lut.sh_r_reg[3]_0 [17]),
        .O(g0_b0_i_20_n_0));
  LUT6 #(
    .INIT(64'h2200220022F02200)) 
    g0_b0_i_21
       (.I0(g0_b0_i_39_n_0),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .I2(g0_b0_i_16_n_0),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [19]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [18]),
        .I5(\g_seed_lut.sh_r[0]_i_3_n_0 ),
        .O(g0_b0_i_21_n_0));
  LUT6 #(
    .INIT(64'h202F202020202020)) 
    g0_b0_i_22
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [20]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [22]),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [19]),
        .I5(\g_seed_lut.sh_r_reg[3]_0 [21]),
        .O(g0_b0_i_22_n_0));
  LUT5 #(
    .INIT(32'h500C5000)) 
    g0_b0_i_23
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [16]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [21]),
        .I4(g0_b0_i_40_n_0),
        .O(g0_b0_i_23_n_0));
  LUT6 #(
    .INIT(64'h0000000044F04400)) 
    g0_b0_i_24
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [20]),
        .I2(g0_b0_i_39_n_0),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [18]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [15]),
        .I5(\s_q[16]_i_5_n_0 ),
        .O(g0_b0_i_24_n_0));
  LUT6 #(
    .INIT(64'h000022220000F000)) 
    g0_b0_i_25
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [20]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .I2(g0_b0_i_39_n_0),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [18]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .I5(\g_seed_lut.sh_r_reg[3]_0 [21]),
        .O(g0_b0_i_25_n_0));
  LUT6 #(
    .INIT(64'h008C008800000000)) 
    g0_b0_i_26
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [17]),
        .I1(g0_b0_i_16_n_0),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [18]),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [19]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [15]),
        .I5(\s_q[16]_i_4_n_0 ),
        .O(g0_b0_i_26_n_0));
  LUT6 #(
    .INIT(64'hFFFF0000000088A8)) 
    g0_b0_i_27
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [19]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [20]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [18]),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [21]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .I5(\g_seed_lut.sh_r[0]_i_3_n_0 ),
        .O(g0_b0_i_27_n_0));
  LUT6 #(
    .INIT(64'hA0A0ACA0A0A0A0A0)) 
    g0_b0_i_28
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [18]),
        .I1(g0_b0_i_16_n_0),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [10]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [20]),
        .I5(g0_b0_i_41_n_0),
        .O(g0_b0_i_28_n_0));
  LUT6 #(
    .INIT(64'h88888888F8888888)) 
    g0_b0_i_29
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [16]),
        .I1(g0_b0_i_12_n_0),
        .I2(\s_q[16]_i_4_n_0 ),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [19]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [13]),
        .I5(\s_q[16]_i_5_n_0 ),
        .O(g0_b0_i_29_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFAAEA)) 
    g0_b0_i_3
       (.I0(g0_b0_i_15_n_0),
        .I1(g0_b0_i_16_n_0),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [20]),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [22]),
        .I4(g0_b0_i_17_n_0),
        .I5(g0_b0_i_18_n_0),
        .O(\g_seed_lut.idx_c [2]));
  LUT3 #(
    .INIT(8'hFE)) 
    g0_b0_i_30
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [21]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [20]),
        .O(g0_b0_i_30_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    g0_b0_i_31
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [18]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [19]),
        .O(g0_b0_i_31_n_0));
  LUT6 #(
    .INIT(64'h0000000000002000)) 
    g0_b0_i_32
       (.I0(\s_q[16]_i_4_n_0 ),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [16]),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [11]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [17]),
        .I5(\g_seed_lut.sh_r[1]_i_2_n_0 ),
        .O(g0_b0_i_32_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    g0_b0_i_33
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .O(g0_b0_i_33_n_0));
  LUT6 #(
    .INIT(64'h0010000000000000)) 
    g0_b0_i_34
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [18]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [19]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [13]),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [17]),
        .I5(\s_q[16]_i_4_n_0 ),
        .O(g0_b0_i_34_n_0));
  LUT6 #(
    .INIT(64'h0A0A00000A0A0C00)) 
    g0_b0_i_35
       (.I0(g0_b0_i_42_n_0),
        .I1(g0_b0_i_16_n_0),
        .I2(\g_seed_lut.sh_r[0]_i_3_n_0 ),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [12]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [17]),
        .I5(\g_seed_lut.sh_r[1]_i_2_n_0 ),
        .O(g0_b0_i_35_n_0));
  LUT6 #(
    .INIT(64'h0000000000000002)) 
    g0_b0_i_36
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [13]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [17]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [18]),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [20]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [22]),
        .I5(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .O(g0_b0_i_36_n_0));
  LUT6 #(
    .INIT(64'hAAAA0000AAAAC000)) 
    g0_b0_i_37
       (.I0(g0_b0_i_12_n_0),
        .I1(g0_b0_i_43_n_0),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [17]),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [14]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [19]),
        .I5(\g_seed_lut.sh_r_reg[3]_0 [18]),
        .O(g0_b0_i_37_n_0));
  LUT6 #(
    .INIT(64'h5001500050005000)) 
    g0_b0_i_38
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [22]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [20]),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [15]),
        .I5(g0_b0_i_31_n_0),
        .O(g0_b0_i_38_n_0));
  LUT4 #(
    .INIT(16'h0100)) 
    g0_b0_i_39
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [20]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [22]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [17]),
        .O(g0_b0_i_39_n_0));
  LUT6 #(
    .INIT(64'hEEEEEEEEEEFEEEEE)) 
    g0_b0_i_4
       (.I0(g0_b0_i_19_n_0),
        .I1(g0_b0_i_20_n_0),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [21]),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [18]),
        .I5(\g_seed_lut.sh_r_reg[3]_0 [22]),
        .O(\g_seed_lut.idx_c [3]));
  LUT6 #(
    .INIT(64'h0000000000000002)) 
    g0_b0_i_40
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [14]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [17]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [19]),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [20]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [22]),
        .I5(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .O(g0_b0_i_40_n_0));
  LUT3 #(
    .INIT(8'h01)) 
    g0_b0_i_41
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [19]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [18]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [17]),
        .O(g0_b0_i_41_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    g0_b0_i_42
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [21]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .O(g0_b0_i_42_n_0));
  LUT4 #(
    .INIT(16'h0001)) 
    g0_b0_i_43
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [21]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [22]),
        .O(g0_b0_i_43_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFEFEFE)) 
    g0_b0_i_5
       (.I0(g0_b0_i_21_n_0),
        .I1(g0_b0_i_22_n_0),
        .I2(g0_b0_i_23_n_0),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [22]),
        .I5(g0_b0_i_24_n_0),
        .O(\g_seed_lut.idx_c [4]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFBAAA)) 
    g0_b0_i_6
       (.I0(g0_b0_i_25_n_0),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [22]),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [21]),
        .I4(g0_b0_i_26_n_0),
        .I5(g0_b0_i_27_n_0),
        .O(\g_seed_lut.idx_c [5]));
  LUT6 #(
    .INIT(64'h0010000000000000)) 
    g0_b0_i_7
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [18]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [19]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [11]),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [21]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [17]),
        .I5(\s_q[16]_i_4_n_0 ),
        .O(g0_b0_i_7_n_0));
  LUT6 #(
    .INIT(64'h0023002000200020)) 
    g0_b0_i_8
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [15]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [21]),
        .I3(\g_seed_lut.sh_r[0]_i_3_n_0 ),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [14]),
        .I5(\g_seed_lut.sh_r_reg[3]_0 [20]),
        .O(g0_b0_i_8_n_0));
  LUT6 #(
    .INIT(64'hEEEFEEEEEEEEEEEE)) 
    g0_b0_i_9
       (.I0(g0_b0_i_28_n_0),
        .I1(g0_b0_i_29_n_0),
        .I2(g0_b0_i_30_n_0),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [22]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [12]),
        .I5(g0_b0_i_31_n_0),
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
        .CE(s_q_0),
        .D(g0_b0_n_0),
        .Q(\g_seed_lut.seed_hi_r [0]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[10] 
       (.C(clk),
        .CE(s_q_0),
        .D(g0_b10_n_0),
        .Q(\g_seed_lut.seed_hi_r [10]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[11] 
       (.C(clk),
        .CE(s_q_0),
        .D(g0_b11_n_0),
        .Q(\g_seed_lut.seed_hi_r [11]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[12] 
       (.C(clk),
        .CE(s_q_0),
        .D(g0_b12_n_0),
        .Q(\g_seed_lut.seed_hi_r [12]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[13] 
       (.C(clk),
        .CE(s_q_0),
        .D(g0_b13_n_0),
        .Q(\g_seed_lut.seed_hi_r [13]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[14] 
       (.C(clk),
        .CE(s_q_0),
        .D(g0_b14_n_0),
        .Q(\g_seed_lut.seed_hi_r [14]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[15] 
       (.C(clk),
        .CE(s_q_0),
        .D(g0_b15_n_0),
        .Q(\g_seed_lut.seed_hi_r [15]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[1] 
       (.C(clk),
        .CE(s_q_0),
        .D(g0_b1_n_0),
        .Q(\g_seed_lut.seed_hi_r [1]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[2] 
       (.C(clk),
        .CE(s_q_0),
        .D(g0_b2_n_0),
        .Q(\g_seed_lut.seed_hi_r [2]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[3] 
       (.C(clk),
        .CE(s_q_0),
        .D(g0_b3_n_0),
        .Q(\g_seed_lut.seed_hi_r [3]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[4] 
       (.C(clk),
        .CE(s_q_0),
        .D(g0_b4_n_0),
        .Q(\g_seed_lut.seed_hi_r [4]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[5] 
       (.C(clk),
        .CE(s_q_0),
        .D(g0_b5_n_0),
        .Q(\g_seed_lut.seed_hi_r [5]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[6] 
       (.C(clk),
        .CE(s_q_0),
        .D(g0_b6_n_0),
        .Q(\g_seed_lut.seed_hi_r [6]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[7] 
       (.C(clk),
        .CE(s_q_0),
        .D(g0_b7_n_0),
        .Q(\g_seed_lut.seed_hi_r [7]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[8] 
       (.C(clk),
        .CE(s_q_0),
        .D(g0_b8_n_0),
        .Q(\g_seed_lut.seed_hi_r [8]),
        .R(1'b0));
  FDRE \g_seed_lut.seed_hi_r_reg[9] 
       (.C(clk),
        .CE(s_q_0),
        .D(g0_b9_n_0),
        .Q(\g_seed_lut.seed_hi_r [9]),
        .R(1'b0));
  LUT3 #(
    .INIT(8'hBA)) 
    \g_seed_lut.sh_r[0]_i_1 
       (.I0(\g_seed_lut.sh_r[0]_i_2_n_0 ),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .O(\g_seed_lut.sh_c [0]));
  LUT6 #(
    .INIT(64'h0000AAEF0000AAEE)) 
    \g_seed_lut.sh_r[0]_i_2 
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [21]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [19]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [18]),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [20]),
        .I4(\g_seed_lut.sh_r[0]_i_3_n_0 ),
        .I5(\g_seed_lut.sh_r_reg[3]_0 [17]),
        .O(\g_seed_lut.sh_r[0]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \g_seed_lut.sh_r[0]_i_3 
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [22]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .O(\g_seed_lut.sh_r[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00EE00EE00EE00FE)) 
    \g_seed_lut.sh_r[1]_i_1 
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [22]),
        .I2(\g_seed_lut.sh_r[1]_i_2_n_0 ),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [21]),
        .I5(\g_seed_lut.sh_r_reg[3]_0 [20]),
        .O(\g_seed_lut.sh_c [1]));
  LUT2 #(
    .INIT(4'hE)) 
    \g_seed_lut.sh_r[1]_i_2 
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [18]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [19]),
        .O(\g_seed_lut.sh_r[1]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00FF00FE)) 
    \g_seed_lut.sh_r[2]_i_1 
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [21]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [20]),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [22]),
        .O(\g_seed_lut.sh_c [2]));
  FDRE \g_seed_lut.sh_r_reg[0] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_seed_lut.sh_c [0]),
        .Q(\g_seed_lut.sh_r [0]),
        .R(1'b0));
  FDRE \g_seed_lut.sh_r_reg[1] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_seed_lut.sh_c [1]),
        .Q(\g_seed_lut.sh_r [1]),
        .R(1'b0));
  FDRE \g_seed_lut.sh_r_reg[2] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_seed_lut.sh_c [2]),
        .Q(\g_seed_lut.sh_r [2]),
        .R(1'b0));
  FDRE \g_seed_lut.sh_r_reg[3] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .Q(\g_seed_lut.sh_r [3]),
        .R(1'b0));
  LUT5 #(
    .INIT(32'hD0F0FFFF)) 
    iss_run_i_1
       (.I0(Q[0]),
        .I1(iss_run_reg),
        .I2(iss_run_reg_0),
        .I3(rd_is_last_reg_2),
        .I4(iss_run_i_2_n_0),
        .O(\FSM_onehot_state_reg[1] ));
  LUT4 #(
    .INIT(16'hFDFF)) 
    iss_run_i_2
       (.I0(st[2]),
        .I1(st[0]),
        .I2(st[1]),
        .I3(Q[1]),
        .O(iss_run_i_2_n_0));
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
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \rd_cnt[4]_i_1 
       (.I0(\rd_cnt_reg[7] [4]),
        .I1(\rd_cnt_reg[7] [3]),
        .I2(\rd_cnt_reg[7] [1]),
        .I3(\rd_cnt_reg[7] [0]),
        .I4(\rd_cnt_reg[7] [2]),
        .O(D[0]));
  LUT5 #(
    .INIT(32'hAAAEAAAA)) 
    \rd_cnt[7]_i_1 
       (.I0(Q[3]),
        .I1(Q[1]),
        .I2(st[1]),
        .I3(st[0]),
        .I4(st[2]),
        .O(SR));
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \rd_cnt[7]_i_2 
       (.I0(\rd_cnt_reg[7] [7]),
        .I1(\rd_cnt_reg[2] ),
        .I2(\rd_cnt_reg[7] [6]),
        .I3(\rd_cnt_reg[7] [5]),
        .I4(\rd_cnt_reg[7] [4]),
        .O(D[1]));
  LUT4 #(
    .INIT(16'h8000)) 
    \rd_cnt[7]_i_3 
       (.I0(\rd_cnt_reg[7] [2]),
        .I1(\rd_cnt_reg[7] [0]),
        .I2(\rd_cnt_reg[7] [1]),
        .I3(\rd_cnt_reg[7] [3]),
        .O(\rd_cnt_reg[2] ));
  LUT6 #(
    .INIT(64'hAAFFAAC0AA00AAC0)) 
    rd_is_last_i_1
       (.I0(rd_is_last_i_2_n_0),
        .I1(rd_is_last_i_3_n_0),
        .I2(rd_is_last_i_4_n_0),
        .I3(SR),
        .I4(rd_is_last_reg_1),
        .I5(rd_is_last_reg_2),
        .O(rd_is_last_reg));
  LUT3 #(
    .INIT(8'h10)) 
    rd_is_last_i_2
       (.I0(rd_is_last_reg_0[1]),
        .I1(rd_is_last_reg_0[0]),
        .I2(rd_is_last_i_5_n_0),
        .O(rd_is_last_i_2_n_0));
  LUT6 #(
    .INIT(64'h9000009000000000)) 
    rd_is_last_i_3
       (.I0(rd_is_last_reg_0[4]),
        .I1(D[0]),
        .I2(rd_is_last_i_6_n_0),
        .I3(rd_is_last_reg_0[7]),
        .I4(D[1]),
        .I5(rd_is_last_i_7_n_0),
        .O(rd_is_last_i_3_n_0));
  LUT6 #(
    .INIT(64'h1488884441222211)) 
    rd_is_last_i_4
       (.I0(rd_is_last_reg_0[1]),
        .I1(\rd_cnt_reg[7] [3]),
        .I2(\rd_cnt_reg[7] [2]),
        .I3(\rd_cnt_reg[7] [0]),
        .I4(\rd_cnt_reg[7] [1]),
        .I5(rd_is_last_reg_0[3]),
        .O(rd_is_last_i_4_n_0));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    rd_is_last_i_5
       (.I0(rd_is_last_reg_0[4]),
        .I1(rd_is_last_reg_0[5]),
        .I2(rd_is_last_reg_0[2]),
        .I3(rd_is_last_reg_0[3]),
        .I4(rd_is_last_reg_0[7]),
        .I5(rd_is_last_reg_0[6]),
        .O(rd_is_last_i_5_n_0));
  LUT6 #(
    .INIT(64'h1888844442222111)) 
    rd_is_last_i_6
       (.I0(rd_is_last_reg_0[5]),
        .I1(\rd_cnt_reg[7] [6]),
        .I2(\rd_cnt_reg[2] ),
        .I3(\rd_cnt_reg[7] [4]),
        .I4(\rd_cnt_reg[7] [5]),
        .I5(rd_is_last_reg_0[6]),
        .O(rd_is_last_i_6_n_0));
  LUT5 #(
    .INIT(32'h0069A500)) 
    rd_is_last_i_7
       (.I0(\rd_cnt_reg[7] [2]),
        .I1(\rd_cnt_reg[7] [1]),
        .I2(rd_is_last_reg_0[2]),
        .I3(rd_is_last_reg_0[0]),
        .I4(\rd_cnt_reg[7] [0]),
        .O(rd_is_last_i_7_n_0));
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
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__3_i_2
       (.I0(out[18]),
        .I1(P[18]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__3_i_2_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__3_i_3
       (.I0(out[17]),
        .I1(P[17]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__3_i_3_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__3_i_4
       (.I0(out[16]),
        .I1(P[16]),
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
        .I1(P[23]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__4_i_1_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__4_i_2
       (.I0(out[22]),
        .I1(P[22]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__4_i_2_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__4_i_3
       (.I0(out[21]),
        .I1(P[21]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__4_i_3_n_0));
  LUT5 #(
    .INIT(32'hAAAAAA6A)) 
    rm0_carry__4_i_4
       (.I0(out[20]),
        .I1(P[20]),
        .I2(\wcnt_reg_n_0_[2] ),
        .I3(\wcnt_reg_n_0_[1] ),
        .I4(\wcnt_reg_n_0_[0] ),
        .O(rm0_carry__4_i_4_n_0));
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
  LUT4 #(
    .INIT(16'h0004)) 
    \s_q[16]_i_1 
       (.I0(st[2]),
        .I1(Q[2]),
        .I2(st[1]),
        .I3(st[0]),
        .O(s_q_0));
  LUT2 #(
    .INIT(4'hE)) 
    \s_q[16]_i_2 
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [16]),
        .I1(guard),
        .O(acc_p));
  LUT6 #(
    .INIT(64'h0000000000000002)) 
    \s_q[16]_i_3 
       (.I0(\s_q[16]_i_4_n_0 ),
        .I1(\s_q[16]_i_5_n_0 ),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [16]),
        .I3(\g_seed_lut.sh_r_reg[3]_0 [17]),
        .I4(\g_seed_lut.sh_r_reg[3]_0 [18]),
        .I5(\g_seed_lut.sh_r_reg[3]_0 [19]),
        .O(guard));
  LUT3 #(
    .INIT(8'h01)) 
    \s_q[16]_i_4 
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [22]),
        .I2(\g_seed_lut.sh_r_reg[3]_0 [20]),
        .O(\s_q[16]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \s_q[16]_i_5 
       (.I0(\g_seed_lut.sh_r_reg[3]_0 [21]),
        .I1(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .O(\s_q[16]_i_5_n_0 ));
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
        .D(\g_seed_lut.sh_r_reg[3]_0 [0]),
        .Q(s_q[0]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[10] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_seed_lut.sh_r_reg[3]_0 [10]),
        .Q(s_q[10]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[11] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_seed_lut.sh_r_reg[3]_0 [11]),
        .Q(s_q[11]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[12] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_seed_lut.sh_r_reg[3]_0 [12]),
        .Q(s_q[12]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[13] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_seed_lut.sh_r_reg[3]_0 [13]),
        .Q(s_q[13]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[14] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_seed_lut.sh_r_reg[3]_0 [14]),
        .Q(s_q[14]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[15] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_seed_lut.sh_r_reg[3]_0 [15]),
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
        .D(\g_seed_lut.sh_r_reg[3]_0 [17]),
        .Q(s_q[17]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[18] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_seed_lut.sh_r_reg[3]_0 [18]),
        .Q(s_q[18]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[19] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_seed_lut.sh_r_reg[3]_0 [19]),
        .Q(s_q[19]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[1] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_seed_lut.sh_r_reg[3]_0 [1]),
        .Q(s_q[1]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[20] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_seed_lut.sh_r_reg[3]_0 [20]),
        .Q(s_q[20]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[21] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_seed_lut.sh_r_reg[3]_0 [21]),
        .Q(s_q[21]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[22] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_seed_lut.sh_r_reg[3]_0 [22]),
        .Q(s_q[22]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[23] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_seed_lut.sh_r_reg[3]_0 [23]),
        .Q(s_q[23]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[24] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_seed_lut.sh_r_reg[3]_0 [24]),
        .Q(s_q[24]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[2] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_seed_lut.sh_r_reg[3]_0 [2]),
        .Q(s_q[2]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[3] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_seed_lut.sh_r_reg[3]_0 [3]),
        .Q(s_q[3]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[4] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_seed_lut.sh_r_reg[3]_0 [4]),
        .Q(s_q[4]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[5] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_seed_lut.sh_r_reg[3]_0 [5]),
        .Q(s_q[5]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[6] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_seed_lut.sh_r_reg[3]_0 [6]),
        .Q(s_q[6]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[7] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_seed_lut.sh_r_reg[3]_0 [7]),
        .Q(s_q[7]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[8] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_seed_lut.sh_r_reg[3]_0 [8]),
        .Q(s_q[8]),
        .R(\s_q[24]_i_1_n_0 ));
  (* direct_reset = "no" *) 
  FDRE \s_q_reg[9] 
       (.C(clk),
        .CE(s_q_0),
        .D(\g_seed_lut.sh_r_reg[3]_0 [9]),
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
  input [5:0]Q;
  input [15:0]sat_cnt;
  input start;
  input err_sat;
  input [7:0]D;

  wire [7:0]D;
  wire [0:0]E;
  wire [5:0]Q;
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
    .INIT(32'hFF77FF40)) 
    err_sat_i_1
       (.I0(start),
        .I1(Q[0]),
        .I2(rq_sat),
        .I3(err_sat_i_2_n_0),
        .I4(err_sat),
        .O(start_0));
  LUT6 #(
    .INIT(64'hFFFFFFFE00000000)) 
    err_sat_i_2
       (.I0(Q[2]),
        .I1(Q[3]),
        .I2(Q[5]),
        .I3(Q[4]),
        .I4(Q[1]),
        .I5(rq_sat),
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

(* ECO_CHECKSUM = "abac6218" *) (* EN_ANY_ON = "1'b1" *) (* EN_DIRECT_LUT = "0" *) 
(* EN_DLUT = "1'b0" *) (* EN_EXP_UNIT = "1'b0" *) (* EN_IEXP = "1'b0" *) 
(* EN_MASK = "1" *) (* EN_ONLINE = "2" *) (* EN_ON_B2 = "1'b0" *) 
(* EN_ON_NAT = "1'b1" *) (* EN_PLA = "1'b0" *) (* EN_TOP1 = "0" *) 
(* FIFO_AW = "5" *) (* FIX_H = "-1" *) (* FIX_H_V = "2'b01" *) 
(* FIX_MODE = "3" *) (* FIX_MODE_V = "3" *) (* IB_DW = "9" *) 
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

  wire \FSM_onehot_state_reg_n_0_[5] ;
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
  wire any_valid;
  wire any_valid_i_1_n_0;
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
  wire \g_online_nat.u_on_nat_n_0 ;
  wire \g_online_nat.u_on_nat_n_2 ;
  wire \g_online_nat.u_on_nat_n_23 ;
  wire \g_online_nat.u_on_nat_n_24 ;
  wire \g_online_nat.u_on_nat_n_25 ;
  wire \g_online_nat.u_on_nat_n_26 ;
  wire \g_online_nat.u_on_nat_n_27 ;
  wire \g_online_nat.u_on_nat_n_28 ;
  wire \g_online_nat.u_on_nat_n_29 ;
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
  wire [24:1]in6;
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
  wire out_m0;
  wire p_0_in13_in;
  wire p_0_in2_in;
  wire p_0_in3_in;
  wire p_14_in;
  wire [0:0]p_2_out;
  wire [16:16]p_lo_d;
  wire [7:0]raddr;
  wire [0:0]rd_cnt;
  wire [7:6]rd_cnt0;
  wire [5:1]rd_cnt0__0;
  wire \rd_cnt[0]_i_1_n_0 ;
  wire rd_is_last_reg_n_0;
  wire recip_start;
  wire [23:0]rm;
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
  wire [8:0]sel0;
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
  wire u_fifo_n_20;
  wire u_in_buf_n_1;
  wire u_in_buf_n_2;
  wire u_in_buf_n_3;
  wire u_in_buf_n_4;
  wire u_in_buf_n_5;
  wire u_in_buf_n_6;
  wire u_in_buf_n_7;
  wire u_in_buf_n_8;
  wire u_in_buf_n_9;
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
  wire u_recip_n_62;
  wire u_recip_n_63;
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
        .CE(u_recip_n_24),
        .D(st_out),
        .Q(p_0_in3_in),
        .S(\g_online_nat.u_on_nat_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_EXP:0010000,S_SUM:0001000,S_RECIP:0000100,S_OUT:0000010," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[1] 
       (.C(clk),
        .CE(u_recip_n_24),
        .D(p_0_in2_in),
        .Q(st_out),
        .R(\g_online_nat.u_on_nat_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_EXP:0010000,S_SUM:0001000,S_RECIP:0000100,S_OUT:0000010," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[2] 
       (.C(clk),
        .CE(u_recip_n_24),
        .D(recip_start),
        .Q(p_0_in2_in),
        .R(\g_online_nat.u_on_nat_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_EXP:0010000,S_SUM:0001000,S_RECIP:0000100,S_OUT:0000010," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[3] 
       (.C(clk),
        .CE(u_recip_n_24),
        .D(\FSM_onehot_state_reg_n_0_[5] ),
        .Q(recip_start),
        .R(\g_online_nat.u_on_nat_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_EXP:0010000,S_SUM:0001000,S_RECIP:0000100,S_OUT:0000010," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[5] 
       (.C(clk),
        .CE(u_recip_n_24),
        .D(p_0_in13_in),
        .Q(\FSM_onehot_state_reg_n_0_[5] ),
        .R(\g_online_nat.u_on_nat_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:0000001,S_LOAD:1000000,S_MAX:0100000,S_EXP:0010000,S_SUM:0001000,S_RECIP:0000100,S_OUT:0000010," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[6] 
       (.C(clk),
        .CE(u_recip_n_24),
        .D(p_0_in3_in),
        .Q(p_0_in13_in),
        .R(\g_online_nat.u_on_nat_n_0 ));
  FDRE \acc_reg[0] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[5] ),
        .D(\g_online_nat.u_on_nat_n_47 ),
        .Q(\acc_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \acc_reg[10] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[5] ),
        .D(\g_online_nat.u_on_nat_n_37 ),
        .Q(data8[0]),
        .R(1'b0));
  FDRE \acc_reg[11] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[5] ),
        .D(\g_online_nat.u_on_nat_n_36 ),
        .Q(data8[1]),
        .R(1'b0));
  FDRE \acc_reg[12] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[5] ),
        .D(\g_online_nat.u_on_nat_n_35 ),
        .Q(data8[2]),
        .R(1'b0));
  FDRE \acc_reg[13] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[5] ),
        .D(\g_online_nat.u_on_nat_n_34 ),
        .Q(data8[3]),
        .R(1'b0));
  FDRE \acc_reg[14] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[5] ),
        .D(\g_online_nat.u_on_nat_n_33 ),
        .Q(data8[4]),
        .R(1'b0));
  FDRE \acc_reg[15] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[5] ),
        .D(\g_online_nat.u_on_nat_n_32 ),
        .Q(data8[5]),
        .R(1'b0));
  FDRE \acc_reg[16] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[5] ),
        .D(\g_online_nat.u_on_nat_n_31 ),
        .Q(sel0[0]),
        .R(1'b0));
  FDRE \acc_reg[17] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[5] ),
        .D(\g_online_nat.u_on_nat_n_30 ),
        .Q(sel0[1]),
        .R(1'b0));
  FDRE \acc_reg[18] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[5] ),
        .D(\g_online_nat.u_on_nat_n_29 ),
        .Q(sel0[2]),
        .R(1'b0));
  FDRE \acc_reg[19] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[5] ),
        .D(\g_online_nat.u_on_nat_n_28 ),
        .Q(sel0[3]),
        .R(1'b0));
  FDRE \acc_reg[1] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[5] ),
        .D(\g_online_nat.u_on_nat_n_46 ),
        .Q(\acc_reg_n_0_[1] ),
        .R(1'b0));
  FDRE \acc_reg[20] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[5] ),
        .D(\g_online_nat.u_on_nat_n_27 ),
        .Q(sel0[4]),
        .R(1'b0));
  FDRE \acc_reg[21] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[5] ),
        .D(\g_online_nat.u_on_nat_n_26 ),
        .Q(sel0[5]),
        .R(1'b0));
  FDRE \acc_reg[22] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[5] ),
        .D(\g_online_nat.u_on_nat_n_25 ),
        .Q(sel0[6]),
        .R(1'b0));
  FDRE \acc_reg[23] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[5] ),
        .D(\g_online_nat.u_on_nat_n_24 ),
        .Q(sel0[7]),
        .R(1'b0));
  FDRE \acc_reg[24] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[5] ),
        .D(\g_online_nat.u_on_nat_n_23 ),
        .Q(sel0[8]),
        .R(1'b0));
  FDRE \acc_reg[2] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[5] ),
        .D(\g_online_nat.u_on_nat_n_45 ),
        .Q(\acc_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \acc_reg[3] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[5] ),
        .D(\g_online_nat.u_on_nat_n_44 ),
        .Q(\acc_reg_n_0_[3] ),
        .R(1'b0));
  FDRE \acc_reg[4] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[5] ),
        .D(\g_online_nat.u_on_nat_n_43 ),
        .Q(\acc_reg_n_0_[4] ),
        .R(1'b0));
  FDRE \acc_reg[5] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[5] ),
        .D(\g_online_nat.u_on_nat_n_42 ),
        .Q(\acc_reg_n_0_[5] ),
        .R(1'b0));
  FDRE \acc_reg[6] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[5] ),
        .D(\g_online_nat.u_on_nat_n_41 ),
        .Q(\acc_reg_n_0_[6] ),
        .R(1'b0));
  FDRE \acc_reg[7] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[5] ),
        .D(\g_online_nat.u_on_nat_n_40 ),
        .Q(\acc_reg_n_0_[7] ),
        .R(1'b0));
  FDRE \acc_reg[8] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[5] ),
        .D(\g_online_nat.u_on_nat_n_39 ),
        .Q(\acc_reg_n_0_[8] ),
        .R(1'b0));
  FDRE \acc_reg[9] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[5] ),
        .D(\g_online_nat.u_on_nat_n_38 ),
        .Q(\acc_reg_n_0_[9] ),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hFF2A2A2A2A2A2A2A)) 
    any_valid_i_1
       (.I0(any_valid),
        .I1(p_0_in3_in),
        .I2(start),
        .I3(p_0_in13_in),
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
        .D(u_fifo_n_18),
        .Q(busy),
        .R(\g_online_nat.u_on_nat_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \credit[0]_i_1 
       (.I0(\credit_reg_n_0_[0] ),
        .O(\credit[0]_i_1_n_0 ));
  FDRE \credit_reg[0] 
       (.C(clk),
        .CE(u_fifo_n_20),
        .D(\credit[0]_i_1_n_0 ),
        .Q(\credit_reg_n_0_[0] ),
        .R(\g_online_nat.u_on_nat_n_0 ));
  FDRE \credit_reg[1] 
       (.C(clk),
        .CE(u_fifo_n_20),
        .D(u_fifo_n_16),
        .Q(\credit_reg_n_0_[1] ),
        .R(\g_online_nat.u_on_nat_n_0 ));
  FDRE \credit_reg[2] 
       (.C(clk),
        .CE(u_fifo_n_20),
        .D(u_fifo_n_15),
        .Q(\credit_reg_n_0_[2] ),
        .R(\g_online_nat.u_on_nat_n_0 ));
  FDRE \credit_reg[3] 
       (.C(clk),
        .CE(u_fifo_n_20),
        .D(u_fifo_n_14),
        .Q(\credit_reg_n_0_[3] ),
        .R(\g_online_nat.u_on_nat_n_0 ));
  FDRE \credit_reg[4] 
       (.C(clk),
        .CE(u_fifo_n_20),
        .D(u_fifo_n_13),
        .Q(\credit_reg_n_0_[4] ),
        .R(\g_online_nat.u_on_nat_n_0 ));
  FDRE \credit_reg[5] 
       (.C(clk),
        .CE(u_fifo_n_20),
        .D(u_fifo_n_12),
        .Q(credit_reg),
        .R(\g_online_nat.u_on_nat_n_0 ));
  FDRE done_reg
       (.C(clk),
        .CE(1'b1),
        .D(u_fifo_n_19),
        .Q(done),
        .R(\g_online_nat.u_on_nat_n_0 ));
  FDRE err_sat_reg
       (.C(clk),
        .CE(1'b1),
        .D(u_requant_n_11),
        .Q(err_sat),
        .R(\g_online_nat.u_on_nat_n_0 ));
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
        .R(\g_online_nat.u_on_nat_n_0 ));
  softmax_online_nat \g_online_nat.u_on_nat 
       (.B(mul_b),
        .D({\g_online_nat.u_on_nat_n_23 ,\g_online_nat.u_on_nat_n_24 ,\g_online_nat.u_on_nat_n_25 ,\g_online_nat.u_on_nat_n_26 ,\g_online_nat.u_on_nat_n_27 ,\g_online_nat.u_on_nat_n_28 ,\g_online_nat.u_on_nat_n_29 ,\g_online_nat.u_on_nat_n_30 ,\g_online_nat.u_on_nat_n_31 ,\g_online_nat.u_on_nat_n_32 ,\g_online_nat.u_on_nat_n_33 ,\g_online_nat.u_on_nat_n_34 ,\g_online_nat.u_on_nat_n_35 ,\g_online_nat.u_on_nat_n_36 ,\g_online_nat.u_on_nat_n_37 ,\g_online_nat.u_on_nat_n_38 ,\g_online_nat.u_on_nat_n_39 ,\g_online_nat.u_on_nat_n_40 ,\g_online_nat.u_on_nat_n_41 ,\g_online_nat.u_on_nat_n_42 ,\g_online_nat.u_on_nat_n_43 ,\g_online_nat.u_on_nat_n_44 ,\g_online_nat.u_on_nat_n_45 ,\g_online_nat.u_on_nat_n_46 ,\g_online_nat.u_on_nat_n_47 }),
        .E(n_last),
        .\FSM_onehot_state_reg[0] (u_fifo_n_1),
        .Q({p_0_in13_in,\FSM_onehot_state_reg_n_0_[5] ,st_out}),
        .any_valid(any_valid),
        .\b1_reg[16] ({u_recip_n_47,u_recip_n_48,u_recip_n_49,u_recip_n_50,u_recip_n_51,u_recip_n_52,u_recip_n_53,u_recip_n_54,u_recip_n_55,u_recip_n_56,u_recip_n_57,u_recip_n_58,u_recip_n_59,u_recip_n_60,u_recip_n_61,u_recip_n_62,u_recip_n_63}),
        .clk(clk),
        .l1(l1),
        .mv0(mv0),
        .out_m0(out_m0),
        .out_m0_reg_0(u_in_buf_n_1),
        .p_2_out(p_2_out),
        .\rom_k_q_reg[5]_0 ({u_in_buf_n_2,u_in_buf_n_3,u_in_buf_n_4,u_in_buf_n_5,u_in_buf_n_6,u_in_buf_n_7,u_in_buf_n_8,u_in_buf_n_9}),
        .rst_n(rst_n),
        .rst_n_0(\g_online_nat.u_on_nat_n_0 ),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tlast(s_axis_tlast),
        .s_axis_tuser(s_axis_tuser),
        .s_axis_tvalid(s_axis_tvalid),
        .v1(v1),
        .v_b_reg_0(\g_online_nat.u_on_nat_n_2 ),
        .wr_is_last(wr_is_last));
  FDRE iss_run_reg
       (.C(clk),
        .CE(1'b1),
        .D(u_recip_n_30),
        .Q(iss_run_reg_n_0),
        .R(\g_online_nat.u_on_nat_n_0 ));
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
  LUT4 #(
    .INIT(16'h0800)) 
    l1_i_1
       (.I0(rd_is_last_reg_n_0),
        .I1(iss_run_reg_n_0),
        .I2(credit_reg),
        .I3(st_out),
        .O(iss_run0));
  FDRE l1_reg
       (.C(clk),
        .CE(1'b1),
        .D(iss_run0),
        .Q(l1),
        .R(\g_online_nat.u_on_nat_n_0 ));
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
        .R(\g_online_nat.u_on_nat_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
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
        .R(\g_online_nat.u_on_nat_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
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
        .R(\g_online_nat.u_on_nat_n_0 ));
  FDRE mv_reg_r_0
       (.C(clk),
        .CE(1'b1),
        .D(mv_reg_r_n_0),
        .Q(mv_reg_r_0_n_0),
        .R(\g_online_nat.u_on_nat_n_0 ));
  FDRE mv_reg_r_1
       (.C(clk),
        .CE(1'b1),
        .D(mv_reg_r_0_n_0),
        .Q(mv_reg_r_1_n_0),
        .R(\g_online_nat.u_on_nat_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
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
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT4 #(
    .INIT(16'hA802)) 
    \n_last_cfg[2]_i_1 
       (.I0(\n_last_cfg[4]_i_2_n_0 ),
        .I1(cfg_N[1]),
        .I2(cfg_N[0]),
        .I3(cfg_N[2]),
        .O(\n_last_cfg[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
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
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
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
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \rd_cnt[0]_i_1 
       (.I0(raddr[0]),
        .O(\rd_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rd_cnt[1]_i_1 
       (.I0(raddr[0]),
        .I1(raddr[1]),
        .O(rd_cnt0__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \rd_cnt[2]_i_1 
       (.I0(raddr[2]),
        .I1(raddr[1]),
        .I2(raddr[0]),
        .O(rd_cnt0__0[2]));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \rd_cnt[3]_i_1 
       (.I0(raddr[3]),
        .I1(raddr[2]),
        .I2(raddr[0]),
        .I3(raddr[1]),
        .O(rd_cnt0__0[3]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \rd_cnt[5]_i_1 
       (.I0(raddr[5]),
        .I1(raddr[4]),
        .I2(raddr[2]),
        .I3(raddr[0]),
        .I4(raddr[1]),
        .I5(raddr[3]),
        .O(rd_cnt0__0[5]));
  LUT4 #(
    .INIT(16'h6AAA)) 
    \rd_cnt[6]_i_1 
       (.I0(raddr[6]),
        .I1(u_recip_n_28),
        .I2(raddr[4]),
        .I3(raddr[5]),
        .O(rd_cnt0[6]));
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
        .D(rd_cnt0[6]),
        .Q(raddr[6]),
        .R(rd_cnt));
  FDRE \rd_cnt_reg[7] 
       (.C(clk),
        .CE(issue),
        .D(rd_cnt0[7]),
        .Q(raddr[7]),
        .R(rd_cnt));
  FDRE rd_is_last_reg
       (.C(clk),
        .CE(1'b1),
        .D(u_recip_n_29),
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
        .R(\g_online_nat.u_on_nat_n_0 ));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* KEEP = "yes" *) 
  (* ORIG_CELL_NAME = "s_tready_r_reg" *) 
  (* RTL_MAX_FANOUT = "found" *) 
  FDRE s_tready_r_reg_rep
       (.C(clk),
        .CE(1'b1),
        .D(s_tready_r_i_1_n_0),
        .Q(s_tready_r_reg_rep_n_0),
        .R(\g_online_nat.u_on_nat_n_0 ));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* KEEP = "yes" *) 
  (* ORIG_CELL_NAME = "s_tready_r_reg" *) 
  (* RTL_MAX_FANOUT = "found" *) 
  FDRE s_tready_r_reg_rep__0
       (.C(clk),
        .CE(1'b1),
        .D(s_tready_r_i_1_n_0),
        .Q(s_tready_r_reg_rep__0_n_0),
        .R(\g_online_nat.u_on_nat_n_0 ));
  (* IS_FANOUT_CONSTRAINED = "1" *) 
  (* KEEP = "yes" *) 
  (* ORIG_CELL_NAME = "s_tready_r_reg" *) 
  (* RTL_MAX_FANOUT = "found" *) 
  FDRE s_tready_r_reg_rep__1
       (.C(clk),
        .CE(1'b1),
        .D(s_tready_r_i_1_n_0),
        .Q(s_tready_r_reg_rep__1_n_0),
        .R(\g_online_nat.u_on_nat_n_0 ));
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
        .R(\g_online_nat.u_on_nat_n_0 ));
  FDRE \sat_cnt_reg[10] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[11]_i_1_n_5 ),
        .Q(sat_cnt[10]),
        .R(\g_online_nat.u_on_nat_n_0 ));
  FDRE \sat_cnt_reg[11] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[11]_i_1_n_4 ),
        .Q(sat_cnt[11]),
        .R(\g_online_nat.u_on_nat_n_0 ));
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
        .R(\g_online_nat.u_on_nat_n_0 ));
  FDRE \sat_cnt_reg[13] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[15]_i_2_n_6 ),
        .Q(sat_cnt[13]),
        .R(\g_online_nat.u_on_nat_n_0 ));
  FDRE \sat_cnt_reg[14] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[15]_i_2_n_5 ),
        .Q(sat_cnt[14]),
        .R(\g_online_nat.u_on_nat_n_0 ));
  FDRE \sat_cnt_reg[15] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[15]_i_2_n_4 ),
        .Q(sat_cnt[15]),
        .R(\g_online_nat.u_on_nat_n_0 ));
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
        .R(\g_online_nat.u_on_nat_n_0 ));
  FDRE \sat_cnt_reg[2] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[3]_i_1_n_5 ),
        .Q(sat_cnt[2]),
        .R(\g_online_nat.u_on_nat_n_0 ));
  FDRE \sat_cnt_reg[3] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[3]_i_1_n_4 ),
        .Q(sat_cnt[3]),
        .R(\g_online_nat.u_on_nat_n_0 ));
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
        .R(\g_online_nat.u_on_nat_n_0 ));
  FDRE \sat_cnt_reg[5] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[7]_i_1_n_6 ),
        .Q(sat_cnt[5]),
        .R(\g_online_nat.u_on_nat_n_0 ));
  FDRE \sat_cnt_reg[6] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[7]_i_1_n_5 ),
        .Q(sat_cnt[6]),
        .R(\g_online_nat.u_on_nat_n_0 ));
  FDRE \sat_cnt_reg[7] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[7]_i_1_n_4 ),
        .Q(sat_cnt[7]),
        .R(\g_online_nat.u_on_nat_n_0 ));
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
        .R(\g_online_nat.u_on_nat_n_0 ));
  FDRE \sat_cnt_reg[9] 
       (.C(clk),
        .CE(u_requant_n_10),
        .D(\sat_cnt_reg[11]_i_1_n_6 ),
        .Q(sat_cnt[9]),
        .R(\g_online_nat.u_on_nat_n_0 ));
  softmax_out_fifo u_fifo
       (.D({u_fifo_n_12,u_fifo_n_13,u_fifo_n_14,u_fifo_n_15,u_fifo_n_16}),
        .E(u_fifo_n_20),
        .\FSM_onehot_state_reg[1] (u_fifo_n_17),
        .Q({st_out,p_0_in3_in}),
        .busy(busy),
        .clk(clk),
        .\credit_reg[5] ({credit_reg,\credit_reg_n_0_[4] ,\credit_reg_n_0_[3] ,\credit_reg_n_0_[2] ,\credit_reg_n_0_[1] ,\credit_reg_n_0_[0] }),
        .\credit_reg[5]_0 (iss_run_reg_n_0),
        .done(done),
        .dout({m_axis_tlast,m_axis_tdata}),
        .dout_vld_reg_0(m_axis_tvalid),
        .m_axis_tready(m_axis_tready),
        .m_axis_tready_0(u_fifo_n_1),
        .m_axis_tready_1(u_fifo_n_18),
        .m_axis_tready_2(u_fifo_n_19),
        .start(start),
        .start_0(u_fifo_n_11),
        .wr_data(wr_data),
        .\wr_ptr_reg[0]_0 (\g_online_nat.u_on_nat_n_0 ),
        .\wr_ptr_reg[5]_0 (vld_o));
  softmax_in_buf u_in_buf
       (.E(issue),
        .Q(credit_reg),
        .any_valid(any_valid),
        .clk(clk),
        .mem_reg_192_255_6_8_0({p_0_in13_in,st_out}),
        .mem_reg_192_255_6_8_1(waddr),
        .out_m0(out_m0),
        .rdata({u_in_buf_n_2,u_in_buf_n_3,u_in_buf_n_4,u_in_buf_n_5,u_in_buf_n_6,u_in_buf_n_7,u_in_buf_n_8,u_in_buf_n_9}),
        .\rdata_reg[0]_0 (raddr),
        .\rdata_reg[8]_0 (u_in_buf_n_1),
        .\rdata_reg[8]_1 (iss_run_reg_n_0),
        .s_axis_tvalid(s_axis_tvalid),
        .v1(v1),
        .wdata({s_axis_tuser,s_axis_tdata}));
  softmax_mul25 u_mul
       (.B(mul_b),
        .P({u_mul_n_1,u_mul_n_2,u_mul_n_3,u_mul_n_4,u_mul_n_5,u_mul_n_6,u_mul_n_7,u_mul_n_8,u_mul_n_9,u_mul_n_10,u_mul_n_11,u_mul_n_12,u_mul_n_13,u_mul_n_14,u_mul_n_15,u_mul_n_16,u_mul_n_17,u_mul_n_18,u_mul_n_19,u_mul_n_20,u_mul_n_21,u_mul_n_22,u_mul_n_23,u_mul_n_24}),
        .Q(st_out),
        .SS(sat0),
        .\c1_reg[24]_0 ({u_recip_n_39,u_recip_n_40,u_recip_n_41,u_recip_n_42,u_recip_n_43,u_recip_n_44,u_recip_n_45,u_recip_n_46}),
        .clk(clk),
        .in6(in6),
        .mv(mv),
        .out(rm),
        .p_hi_reg_0({u_recip_n_31,u_recip_n_32,u_recip_n_33,u_recip_n_34,u_recip_n_35,u_recip_n_36,u_recip_n_37,u_recip_n_38}),
        .p_lo_d(p_lo_d));
  softmax_recip u_recip
       (.D({rd_cnt0[7],rd_cnt0__0[4]}),
        .E(u_recip_n_24),
        .\FSM_onehot_state_reg[0] (\g_online_nat.u_on_nat_n_2 ),
        .\FSM_onehot_state_reg[1] (u_recip_n_30),
        .\FSM_sequential_st_reg[2]_0 (\g_online_nat.u_on_nat_n_0 ),
        .P({u_mul_n_1,u_mul_n_2,u_mul_n_3,u_mul_n_4,u_mul_n_5,u_mul_n_6,u_mul_n_7,u_mul_n_8,u_mul_n_9,u_mul_n_10,u_mul_n_11,u_mul_n_12,u_mul_n_13,u_mul_n_14,u_mul_n_15,u_mul_n_16,u_mul_n_17,u_mul_n_18,u_mul_n_19,u_mul_n_20,u_mul_n_21,u_mul_n_22,u_mul_n_23,u_mul_n_24}),
        .Q({\FSM_onehot_state_reg_n_0_[5] ,recip_start,p_0_in2_in,st_out}),
        .SR(rd_cnt),
        .clk(clk),
        .\g_seed_lut.sh_r_reg[3]_0 ({sel0,data8,\acc_reg_n_0_[9] ,\acc_reg_n_0_[8] ,\acc_reg_n_0_[7] ,\acc_reg_n_0_[6] ,\acc_reg_n_0_[5] ,\acc_reg_n_0_[4] ,\acc_reg_n_0_[3] ,\acc_reg_n_0_[2] ,\acc_reg_n_0_[1] ,\acc_reg_n_0_[0] }),
        .in6(in6),
        .iss_run_reg(credit_reg),
        .iss_run_reg_0(iss_run_reg_n_0),
        .\it_cnt_reg[2]_0 (iters_q),
        .\mul_b_reg[24]_0 ({u_recip_n_31,u_recip_n_32,u_recip_n_33,u_recip_n_34,u_recip_n_35,u_recip_n_36,u_recip_n_37,u_recip_n_38}),
        .\mul_b_reg[24]_1 ({u_recip_n_39,u_recip_n_40,u_recip_n_41,u_recip_n_42,u_recip_n_43,u_recip_n_44,u_recip_n_45,u_recip_n_46,u_recip_n_47,u_recip_n_48,u_recip_n_49,u_recip_n_50,u_recip_n_51,u_recip_n_52,u_recip_n_53,u_recip_n_54,u_recip_n_55,u_recip_n_56,u_recip_n_57,u_recip_n_58,u_recip_n_59,u_recip_n_60,u_recip_n_61,u_recip_n_62,u_recip_n_63}),
        .out(rm),
        .p_lo_d(p_lo_d),
        .\rd_cnt_reg[2] (u_recip_n_28),
        .\rd_cnt_reg[7] (raddr),
        .rd_is_last_reg(u_recip_n_29),
        .rd_is_last_reg_0({\n_last_reg_n_0_[7] ,\n_last_reg_n_0_[6] ,\n_last_reg_n_0_[5] ,\n_last_reg_n_0_[4] ,\n_last_reg_n_0_[3] ,\n_last_reg_n_0_[2] ,\n_last_reg_n_0_[1] ,\n_last_reg_n_0_[0] }),
        .rd_is_last_reg_1(u_fifo_n_17),
        .rd_is_last_reg_2(rd_is_last_reg_n_0));
  softmax_requant u_requant
       (.D({u_mul_n_9,u_mul_n_10,u_mul_n_11,u_mul_n_12,u_mul_n_13,u_mul_n_14,u_mul_n_15,u_mul_n_16}),
        .E(mv),
        .Q({p_0_in13_in,\FSM_onehot_state_reg_n_0_[5] ,recip_start,p_0_in2_in,st_out,p_0_in3_in}),
        .SS(sat0),
        .clk(clk),
        .err_sat(err_sat),
        .ml(ml),
        .sat_cnt(sat_cnt),
        .sat_reg_0(u_requant_n_10),
        .sat_reg_1(\g_online_nat.u_on_nat_n_0 ),
        .start(start),
        .start_0(u_requant_n_11),
        .vld_o_reg_0(vld_o),
        .wr_data(wr_data));
  FDRE v1_reg
       (.C(clk),
        .CE(1'b1),
        .D(issue),
        .Q(v1),
        .R(\g_online_nat.u_on_nat_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \wr_cnt[0]_i_1 
       (.I0(waddr[0]),
        .O(\wr_cnt[0]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \wr_cnt[1]_i_1 
       (.I0(waddr[0]),
        .I1(waddr[1]),
        .O(wr_cnt0[1]));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \wr_cnt[2]_i_1 
       (.I0(waddr[2]),
        .I1(waddr[1]),
        .I2(waddr[0]),
        .O(\wr_cnt[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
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
  (* SOFT_HLUTNM = "soft_lutpair70" *) 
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
  (* SOFT_HLUTNM = "soft_lutpair70" *) 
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
    .INIT(32'h09906009)) 
    wr_is_last_i_10
       (.I0(waddr[2]),
        .I1(n_last_cfg[2]),
        .I2(waddr[0]),
        .I3(waddr[1]),
        .I4(n_last_cfg[1]),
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
  LUT5 #(
    .INIT(32'h60060000)) 
    wr_is_last_i_4
       (.I0(waddr[0]),
        .I1(n_last_cfg[0]),
        .I2(n_last_cfg[4]),
        .I3(\wr_cnt[4]_i_1_n_0 ),
        .I4(wr_is_last_i_10_n_0),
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
  LUT6 #(
    .INIT(64'h8814448822411122)) 
    wr_is_last_i_6
       (.I0(n_last_cfg[3]),
        .I1(waddr[5]),
        .I2(waddr[4]),
        .I3(wr_is_last_i_11_n_0),
        .I4(waddr[3]),
        .I5(n_last_cfg[5]),
        .O(wr_is_last_i_6_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    wr_is_last_i_7
       (.I0(p_0_in13_in),
        .I1(s_axis_tvalid),
        .O(wr_is_last_i_7_n_0));
  LUT6 #(
    .INIT(64'h0000005600560056)) 
    wr_is_last_i_8
       (.I0(cfg_N[2]),
        .I1(cfg_N[0]),
        .I2(cfg_N[1]),
        .I3(cfg_N[3]),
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
