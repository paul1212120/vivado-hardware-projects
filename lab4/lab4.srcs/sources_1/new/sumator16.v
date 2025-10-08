`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/15/2025 11:36:29 AM
// Design Name: 
// Module Name: sumator16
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


module sumator16(
    input [15:0] a, b,
    input cin,
    output [15:0] sum,
    output cout
    );
    
    wire [3:0]P, G;
    wire[3:0]c;
    
    sumator s1 (a[3:0], b[3:0], cin, sum[3:0], P[0], G[0]);
    
    assign c[1] = G[0] | (P[0] & cin);
    
    sumator s2 (a[7:4], b[7:4], c[1], sum[7:4], P[1], G[1]);
    assign c[2] = G[1] | (P[1] & G[0]) | (P[1] & P[0] & cin);
    
    sumator s3 (a[11:8], b[11:8], c[2], sum[11:8], P[2], G[2]);
    assign c[3] = G[2] | (P[2] & G[1]) | (P[2] & P[1] & G[0]) | (P[2] & P[1] & P[0] & cin);
    
   sumator s4 (a[15:12], b[15:12], c[3], sum[15:12], P[3], G[3]);
   assign cout = G[3] | (P[3] & G[2]) | (P[3] & P[2] & G[1]) | (P[3] & P[2] & P[1] & G[0]) | (P[3] & P[2] & P[1] & P[0] & cin);
    
endmodule
