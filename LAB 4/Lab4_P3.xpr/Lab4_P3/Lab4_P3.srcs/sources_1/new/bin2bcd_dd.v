`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/29/2025 07:10:21 PM
// Design Name: 
// Module Name: bin2bcd_dd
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


module bin2bcd_dd(
input wire [9:0] bin,
output reg [3:0] hund,
output reg [3:0] tens,
output reg [3:0] ones
);
integer i;
reg [3:0] h,t,o;
reg [9:0] b;
always @* begin
h=0; t=0; o=0; b=bin;
for (i=9;i>=0;i=i-1) begin
if (h>=5) h=h+4'd3;
if (t>=5) t=t+4'd3;
if (o>=5) o=o+4'd3;
{h,t,o,b} = {h,t,o,b} << 1;
end
hund=h; tens=t; ones=o;
end
endmodule
