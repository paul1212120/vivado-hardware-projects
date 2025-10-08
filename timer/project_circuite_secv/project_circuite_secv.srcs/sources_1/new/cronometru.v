`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/01/2025 10:50:03 AM
// Design Name: 
// Module Name: cronometru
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


module cronometru(reset_0, pauza_0, clk_in_0, An, Seg, DP, clk_out_led);
input reset_0, pauza_0, clk_in_0;
output [7:0] An;
output [6:0] Seg;
output DP;
output clk_out_led;

wire [5:0] v_bin1, v_bin2;
wire [3:0] BCD0_1, BCD1_1;
wire [3:0] BCD0_2, BCD1_2;
wire carry_out, clk_out_seg, carry_out2;

divizor_ceas d1(clk_in_0, reset_0, clk_out_led, clk_out_seg);

numarator n1(clk_out_led, reset_0, pauza_0, v_bin1, carry_out);
numarator n2(carry_out, reset_0, pauza_0, v_bin2, carry_out2);

bin2bcd b1(v_bin1, BCD0_1, BCD1_1);
bin2bcd b2(v_bin2, BCD0_2, BCD1_2);

afisare_7seg af(clk_out_seg, reset_0, BCD0_2, BCD1_2, BCD0_1, BCD1_1, An, Seg, DP);

endmodule
