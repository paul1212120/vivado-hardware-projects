`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/08/2025 11:04:29 AM
// Design Name: 
// Module Name: automat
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


module automat(
    input b1, b2, b3, clk, reset,
    output reg EB, EB1, EB2
    );
    
    reg[2:0] state, next_state;
    
    always @(posedge clk)
        if (reset)
            state <= 0;
        else
            state <= next_state;
            
     always @(state, b1, b2, b3)
        case({state, b1, b2, b3})
            6'b000100:
                begin
                    next_state = 3'b001;
                    EB = 0;
                    EB1 = 0;
                    EB2 = 0;
                 end
                 
            6'b001100:
                begin
                    next_state = 3'b011;
                    EB = 0;
                    EB1 = 0;
                    EB2 = 0;
                 end
                 
            6'b011000:
                begin
                    next_state = 3'b001;
                    EB = 0;
                    EB1 = 1;
                    EB2 = 0;
                 end
            
            6'b011100:
                begin
                    next_state = 3'b000;
                    EB = 1;
                    EB1 = 0;
                    EB2 = 0;
                 end
                 
            6'b000010:
                begin
                    next_state = 3'b100;
                    EB = 0;
                    EB1 = 0;
                    EB2 = 0;
                 end
                 
            6'b001000:
                begin
                    next_state = 3'b000;
                    EB = 0;
                    EB1 = 1;
                    EB2 = 0;
                 end
                 
             6'b000001:
                begin
                    next_state = 3'b101;
                    EB = 0;
                    EB1 = 0;
                    EB2 = 0;
                 end
                 
              6'b101000:
                begin
                    next_state = 3'b100;
                    EB = 0;
                    EB1 = 0;
                    EB2 = 1;
                 end
                 
                 
                6'b100000:
                begin
                    next_state = 3'b011;
                    EB = 1;
                    EB1 = 0;
                    EB2 = 0;
                 end
                 
            default:
                begin
                    next_state = 3'b000;
                    EB = 0;
                    EB1 = 0;
                    EB2 = 0;
               end
         endcase 
endmodule
