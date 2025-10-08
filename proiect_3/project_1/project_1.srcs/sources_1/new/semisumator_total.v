`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/18/2025 10:42:25 AM
// Design Name: 
// Module Name: semisumator_total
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


module semisumator_total(a, b, cin, sumf, coutf);
    input a, b, cin;
    output coutf, sumf;
    wire s, c1, c2;
    
    sumator_semisum h1 (a, b, s, c1);
    sumator_semisum h2 (s, cin, sumf, c2);
    
    assign coutf = c1 | c2;

endmodule
