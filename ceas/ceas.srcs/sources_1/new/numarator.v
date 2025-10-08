`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/25/2025 10:45:06 AM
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


module numarator(clk_out_ed, reset, pauza, valoare_bin, carry_out);
input clk_out_ed, reset, pauza;
output reg[5:0] valoare_bin;
output reg carry_out;

always @ (posedge clk_out_ed)
   begin
        if (!reset)
        begin
            valoare_bin <= 0;
            carry_out <= 0;
            end
        else if (!pauza)
         begin
            if (valoare_bin == 59)
              begin
                valoare_bin <= 0;
                carry_out <= 1;
              end
            else begin
                valoare_bin <= valoare_bin + 1;
                carry_out = 0;
                end
         end 
  end

endmodule
