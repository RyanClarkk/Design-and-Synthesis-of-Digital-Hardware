`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/29/2025 06:18:53 PM
// Design Name: 
// Module Name: edge_detect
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


module edge_detect(
input wire clk100Mhz,
input wire rst,
input wire din,
output wire rise
);
reg d0;
always @(posedge clk100Mhz) begin
if (rst) d0 <= 1'b0;
else d0 <= din;
end
assign rise = din & ~d0;
endmodule
