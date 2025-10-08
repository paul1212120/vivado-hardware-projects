`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/15/2025 10:54:14 AM
// Design Name: 
// Module Name: sim_simulator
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


module sim_simulator();

reg [3:0] a, b;
reg cin;
wire cout; 
wire [3:0] sum;

sumator s (a, b, cin, sum, cout);

initial begin
a = 5; b = 5; cin = 0;

# 10 a = 10;

#20 cin = 1;

#40 b = 10; cin = 0;

end

endmodule
