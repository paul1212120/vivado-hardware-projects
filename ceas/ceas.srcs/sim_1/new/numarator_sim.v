`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/25/2025 11:02:36 AM
// Design Name: 
// Module Name: numarator_sim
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


module numarator_sim();
reg clk_out_ed, reset, pauza;
wire[5:0] valoare_bin;
wire carry_out;

numarator num1(clk_out_ed, reset, pauza, valoare_bin, carry_out);

always #10 clk_out_ed =! clk_out_ed;
initial begin 
clk_out_ed = 0; reset = 1; pauza = 0;

#40 reset = 0;
#100 pauza = 1;
#50 pauza = 0;
#200 reset = 1;
# 50 reset = 0;

end
endmodule
