`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/29/2025 07:02:46 PM
// Design Name: 
// Module Name: mux_7seg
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


module mux_7seg(
input wire clk100Mhz,
input wire rst,
input wire [6:0] seg3,
input wire [6:0] seg2,
input wire [6:0] seg1,
input wire [6:0] seg0,
output reg [7:0] an,
output reg [6:0] seg,
output wire dp
);
reg [16:0] cnt;
reg [1:0] sel;
assign dp = 1'b1;
always @(posedge clk100Mhz) begin
if (rst) begin cnt<=0; sel<=0; end
else begin
if (cnt==17'd100_000) begin cnt<=0; sel<=sel+2'd1; end
else cnt<=cnt+1;
end
end
always @* begin
an = 8'b1111_1111;
seg = 7'b1111111;
case (sel)
2'd0: begin an = 8'b1111_1110; seg = seg0; end
2'd1: begin an = 8'b1111_1101; seg = seg1; end
2'd2: begin an = 8'b1111_1011; seg = seg2; end
2'd3: begin an = 8'b1111_0111; seg = seg3; end
endcase
end
endmodule
