`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/15/2025 10:42:46 AM
// Design Name: 
// Module Name: sumator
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


module sumator(
    input [3:0] a, [3:0]b,
    input cin,
    output[3:0]sum,
    output P, G
    );
    
    wire[3:0]q, p, c;
    
    assign q[0] = a[0] & b[0];
    assign q[1] = a[1] & b[1];
    assign q[2] = a[2] & b[2];
    assign q[3] = a[3] & b[3];
    
    assign p[0] = a[0] | b[0];
    assign p[1] = a[1] | b[1];
    assign p[2] = a[2] | b[2];
    assign p[3] = a[3] | b[3];
    
    assign c[0] = cin;
    assign c[1] = q[0] | (p[0] & c[0]);
    assign c[2] = q[1] | (p[1] & q[0]) | (p[1] & p[0] & c[0]);
    assign c[3] = q[2] | (p[2] & q[1]) | (p[2] & p[1] & q[0]) | (p[2] & p[1] & p[0] & c[0]);
    
    assign P = p[3] & p[2] & p[1] & p[0] & c[0];
    assign G = q[3] | (p[3] & q[2]) | (p[3] & p[2] & q[1]) | (p[3] & p[2] & p[1] & q[0]);
    
    assign sum[0] = a[0] ^ b[0] ^ cin;
    assign sum[1] = a[1] ^ b[1] ^ c[1];
    assign sum[2] = a[2] ^ b[2] ^ c[2];
    assign sum[3] = a[3] ^ b[3] ^ c[3];
    
endmodule
