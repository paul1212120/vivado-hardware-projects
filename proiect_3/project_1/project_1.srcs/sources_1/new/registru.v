`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/18/2025 11:12:24 AM
// Design Name: 
// Module Name: registru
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


module registru(rin, clk, load, clear, rout);
    input[7:0] rin;
    input clk, load, clear;
    output reg [7:0] rout;
    
    always @(posedge clk)
    begin
        if (clear)
            rout <= 0;
            else if (load)
            rout <= rin;
     end
endmodule
