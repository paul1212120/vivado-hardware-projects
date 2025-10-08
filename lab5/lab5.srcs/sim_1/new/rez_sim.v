`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/13/2025 10:36:55 AM
// Design Name: 
// Module Name: rez_sim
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


module rez_sim();
    
    reg[4:0] v;
    reg clock, load, clear;
    wire rez;
    
    rezultat r (v, clock, load, clear, rez);
    
    always #10 clock =! clock;
    initial begin
    
    clock = 0; clear = 0; load = 1;
    v[0] = 0; v[1] = 0; v[2] = 0; v[3] = 0; v[4] = 0;
    #20 load = 1;
    v[0] = 0; v[1] = 0; v[2] = 0; v[3] = 1; v[4] = 1;
    #20 load = 1;
    v[0] = 1; v[1] = 1; v[2] = 1; v[3] = 1; v[4] = 1;
    #20
    v[0] = 1; v[1] = 0; v[2] = 0; v[3] = 0; v[4] = 1;
    #20
    v[0] = 0; v[1] = 0; v[2] = 1; v[3] = 0; v[4] = 1;
    
    
    end
    
endmodule
