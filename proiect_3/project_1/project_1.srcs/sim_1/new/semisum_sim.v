`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/18/2025 10:23:28 AM
// Design Name: 
// Module Name: semisum_sim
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


module semisum_sim ();
    reg a, b; 
    wire sum, cout; 
    
    // apel
    sumator_semisum h1(a, b, sum, cout);
    
    initial begin
    a = 0; b = 0;
    #20 a = 1; b = 1;
    #20 a = 0; // ramane b = 1
    #20 a = 1; b = 0;
    
    end
endmodule
