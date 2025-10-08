`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/18/2025 11:21:39 AM
// Design Name: 
// Module Name: registru_simulare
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


module registru_simulare ();
reg[7:0] rin;
reg clk, load, clear;
wire[7:0] rout;

registru r1(rin, clk, load, clear, rout);
initial begin
clk = 0; load = 0; clear = 0; rin = 10;
#20 load = 1;
#10 rin = 24;
#30 rin = 12;
#20 clear = 1;
#20 load = 1; rin = 45;
end
 always #20 clk = !clk; // la fiecare 20 unitati se schimba
endmodule
