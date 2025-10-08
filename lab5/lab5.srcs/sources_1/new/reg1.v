`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/29/2025 11:34:02 AM
// Design Name: 
// Module Name: reg1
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


module reg1(
    input clock, load, clear,
    input [4:0] rin,
    output reg [4:0]rout
    );
    
    always @ (posedge clock)
        if (clear)
            rout <= 0;
        else
            if (load)
                rout <= rin;
endmodule
