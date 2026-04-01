`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/29/2025 07:03:27 PM
// Design Name: 
// Module Name: tb_output_display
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


module tb_output_display;
reg clk100Mhz=0; always #5 clk100Mhz=~clk100Mhz;
reg rst=0;
reg [9:0] time_bin=0;
reg expired=0;
reg flash_half=0;
wire [7:0] an;
wire [6:0] seg;
wire dp;

output_display dut(
.clk100Mhz(clk100Mhz), .rst(rst),
.time_bin(time_bin), .expired(expired), .flash_half(flash_half),
.an(an), .seg(seg), .dp(dp)
);

integer i;
initial begin
rst=1; repeat(8) @(posedge clk100Mhz); rst=0;

time_bin=10'd37; repeat(200000) @(posedge clk100Mhz);
time_bin=10'd245; repeat(200000) @(posedge clk100Mhz);
time_bin=10'd999; repeat(200000) @(posedge clk100Mhz);

expired=1; for (i=0;i<6;i=i+1) begin
flash_half=1; repeat(50_000_000/10) @(posedge clk100Mhz);
flash_half=0; repeat(50_000_000/10) @(posedge clk100Mhz);
end
expired=0; time_bin=10'd12; repeat(200000) @(posedge clk100Mhz);

$finish;
end
endmodule

