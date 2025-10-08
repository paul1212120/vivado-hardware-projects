`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/08/2025 11:22:02 AM
// Design Name: 
// Module Name: automat_sim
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


module automat_sim();
     reg b1, b2, b3, clk, reset;
     wire EB, EB1, EB2;
    
    always #10 clk = !clk;
    automat a(b1, b2, b3, clk, reset, EB, EB1, EB2);
    
    initial begin
        clk = 0; reset = 1; b1 = 0; b2 = 0; b3 = 0;
    
        #20 reset = 0;
        #20 b1 = 1;
        #60 b1 = 0;
        #40 b2 = 1;
        #20 b2 = 0;
        #60 b3 = 1;
        #20 b3 = 0;
    end
    
    
endmodule
