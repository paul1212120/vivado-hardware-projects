`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/11/2025 10:55:09 AM
// Design Name: 
// Module Name: simulare_lab2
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


module simulare_lab2(  );
    reg in1, in2, in3;
    wire out1;
    
    BlockDesign1_wrapper(in1, in2, in3, out);
    
    initial begin
    in1 = 0; 
    in2 = 0; 
    in3 = 0;
    
    #20
    in1 = 1; 
    in2 = 1; 
    in3 = 1;
    
    #20
    in1 = 1; 
    in2 = 0; 
    in3 = 0;
    
    #20
    in1 = 0; 
    in2 = 1; 
    in3 = 0;
    
    $stop;    
    end
endmodule
