`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/29/2025 11:36:29 AM
// Design Name: 
// Module Name: rezultat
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


module rezultat(
    input [4:0] v,
    input clock, load, clear,
    output f
    );
  
  /*  
    wire[3:0] rin;
    wire[4:0] rout;
    wire[4:0] data_in;
    
    assign data_in = v;
    
    reg1 instr0(clock, load, clear, v, rout);
    inmultire inst1 (rout[0], rout[1], rin[0]);
    inmultire inst2 (rout[3], rout[4], rin[1]);
    
    assign data_in[0] = rin[0];
    assign data_in[1] = rin[1];
    assign data_in[2] = rin[2];
    
    reg1 instr3 (clock, load, clear, v, rout);
    adunare instr4 (rout[0], rout[1], rin[0]);
    assign data_in[0] = rin[0];
    assign data_in[1] = rout[2];
    
    reg1 instr5 (clock, load, clear, v, rout);
    scadere instr6 (rout[0], rout[1], rin[0]);
    assign f = rout[0];
    */
    
    wire[4:0] rin, rout, rin1, rin2, rout1, rout2, rin3, rout3;
    
    assign rin = v;
    reg1 r1 (clock, load, clear, rin, rout);
    inmultire inmul1 (rout[0], rout[1], rin1[0]);
    inmultire inmul2 (rout[3], rout[4], rin1[2]);
    
    assign rin1[1] = rout[2];
    reg1 r2 (clock, load, clear, rin1, rout1);
    adunare ad1 (rout1[0], rout1[1], rin2[0]);
    
    assign rin2[1] = rout1[2];
    reg1 r3 (clock, load, clear, rin2, rout2);
    scadere sc1 (rout2[0], rout2[1], rin3[0]);
    reg1 r4 (clock, load, clear, rin3, rout3);
    assign f = rout3[0];
    
endmodule
