`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/01/2025 10:25:07 AM
// Design Name: 
// Module Name: ceas
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module ceas(
    input reset_0, pauza_0, clk_in_0,
     output[7:0] An_0,
    output[6:0] Seg_0,
    output DP_0, clk_out_led_0
    );
    
    wire[5:0] valoare_bin0, valoare_bin1;
    wire carry_out0, carry_out1;
    wire clk_out_seg;
    wire[3:0] BCD00, BCD01, BCD10, BCD11;
    
    divizor_ceas div_ceas0(clk_in_0, reset_0, clk_out_led_0, clk_out_seg);
    numarator num59_0(clk_out_led, reset_0, pauza_0, valoare_bin0, carry_out0);
    numarator num59_1(clk_out_led, reset_0, pauza_0, valoare_bin1, carry_out1);
    bin2bcd bin0(valoare_bin1, BCD00, BCD01);
    bin2bcd bin1(valoare_bin0, BCD10, BCD11);
    afisare7_seg afis(clk_out_seg, reset_0, BCD00, BCD01, BCD10, BCD11, An_0, Seg_0, DP_0); 
    
endmodule
