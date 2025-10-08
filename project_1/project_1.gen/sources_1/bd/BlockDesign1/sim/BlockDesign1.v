//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
//Date        : Tue Mar 11 11:29:52 2025
//Host        : HP-16 running 64-bit major release  (build 9200)
//Command     : generate_target BlockDesign1.bd
//Design      : BlockDesign1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "BlockDesign1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=BlockDesign1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=3,numReposBlks=3,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "BlockDesign1.hwdef" *) 
module BlockDesign1
   (clk_0,
    in1,
    in2,
    in3,
    out1);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_0, CLK_DOMAIN BlockDesign1_clk_0, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input clk_0;
  input [0:0]in1;
  input [0:0]in2;
  input [0:0]in3;
  output [0:0]out1;

  wire [0:0]Op1_0_1;
  wire [0:0]Op2_0_1;
  wire [0:0]Op2_1_1;
  wire clk_0_1;
  wire [0:0]util_vector_logic_0_Res;
  wire [0:0]util_vector_logic_2_Res;

  assign Op1_0_1 = in1[0];
  assign Op2_0_1 = in2[0];
  assign Op2_1_1 = in3[0];
  assign clk_0_1 = clk_0;
  assign out1[0] = util_vector_logic_2_Res;
  BlockDesign1_ila_0_0 ila_0
       (.clk(clk_0_1),
        .probe0(util_vector_logic_2_Res));
  BlockDesign1_util_vector_logic_0_2 util_vector_logic_0
       (.Op1(Op1_0_1),
        .Op2(Op2_0_1),
        .Res(util_vector_logic_0_Res));
  BlockDesign1_util_vector_logic_2_0 util_vector_logic_2
       (.Op1(util_vector_logic_0_Res),
        .Op2(Op2_1_1),
        .Res(util_vector_logic_2_Res));
endmodule
