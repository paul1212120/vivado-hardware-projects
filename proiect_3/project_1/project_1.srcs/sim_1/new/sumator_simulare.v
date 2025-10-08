`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/18/2025 10:45:36 AM
// Design Name: 
// Module Name: sumator_simulare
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


module sumator_simulare();
    reg a, b, cin;
    wire coutf, sumf;
    
    semisumator_total H(a , b, cin, sumf, coutf);
    
    initial begin
    a = 0; b = 0; cin = 0;
    #30 a = 1; b = 0; cin = 0;
    #30 a = 1; b = 0; cin = 1;
    #30 a = 1; b = 1; cin = 1;
    #30 a = 1; b = 0; cin = 0;
    #30 a = 0; b = 1; cin = 1;
    #30 a = 0; b = 0; cin = 1;
    #30 a = 0; b = 0; cin = 0;
    #30 a = 0; b = 1; cin = 0;
    end
    
endmodule
