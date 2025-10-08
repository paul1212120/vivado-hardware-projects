`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/25/2025 10:45:03 AM
// Design Name: 
// Module Name: numarator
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


module numarator(clk, reset, pauza, v_bin, cout);
input clk, reset, pauza;
output reg [5:0] v_bin;
output reg cout;

always @(posedge clk)
begin
    if(!reset)
        begin
            v_bin <= 0;
             cout <= 0;
        end     
    else
        if(!pauza)
            if(v_bin == 59)
                begin 
                    v_bin <= 0;
                    cout <= 1;
                end
            else
                begin
                    v_bin <= v_bin + 1;
                    cout <= 0;
                end                
end
endmodule
