`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/25/2025 11:02:05 AM
// Design Name: 
// Module Name: simulare_numarator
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


module simulare_numarator();
// reg intrare
// wire iesire
reg clk, reset, pauza;
wire [5:0] v_bin;
wire cout;

numarator n1 (clk, reset, pauza, v_bin, cout);

always #10 clk= !clk;

initial begin
clk = 0; reset = 1; pauza = 0;
#40 reset = 0;
#100 pauza = 1;
#50 pauza = 0;

end

endmodule
