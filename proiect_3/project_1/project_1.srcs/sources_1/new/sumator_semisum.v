`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/18/2025 10:18:32 AM
// Design Name: 
// Module Name: sumator_semisum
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


module sumator_semisum(a, b, sum, cout);
    input a, b;
    output sum, cout; 
    
    assign sum = a ^ b; 
    assign cout = a & b;
    
endmodule
