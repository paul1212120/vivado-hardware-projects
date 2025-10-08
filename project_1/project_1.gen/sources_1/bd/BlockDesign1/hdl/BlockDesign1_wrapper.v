//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
//Date        : Tue Mar 11 11:29:52 2025
//Host        : HP-16 running 64-bit major release  (build 9200)
//Command     : generate_target BlockDesign1_wrapper.bd
//Design      : BlockDesign1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module BlockDesign1_wrapper
   (clk_0,
    in1,
    in2,
    in3,
    out1);
  input clk_0;
  input [0:0]in1;
  input [0:0]in2;
  input [0:0]in3;
  output [0:0]out1;

  wire clk_0;
  wire [0:0]in1;
  wire [0:0]in2;
  wire [0:0]in3;
  wire [0:0]out1;

  BlockDesign1 BlockDesign1_i
       (.clk_0(clk_0),
        .in1(in1),
        .in2(in2),
        .in3(in3),
        .out1(out1));
endmodule
