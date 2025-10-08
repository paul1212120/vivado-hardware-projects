`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/15/2025 11:46:21 AM
// Design Name: 
// Module Name: sim_sum16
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


module sim_sum16();


reg [15:0] a, b;
reg cin;
wire cout;
wire [15:0] sum;

sumator16 s (a, b, cin, sum, cout);

initial begin
a = 34; b = 50; cin = 0;

#10 a = 50;

#20 cin = 1;

#40 b = 34; cin = 0;

end

endmodule
