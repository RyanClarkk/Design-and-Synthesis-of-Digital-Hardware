`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/29/2025 06:31:11 PM
// Design Name: 
// Module Name: tb_input_iface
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


module tb_input_iface;
reg clk100Mhz = 0; always #5 clk100Mhz = ~clk100Mhz;
reg rst = 0;
reg btnU=0, btnD=0, btnR=0, btnL=0;
reg sw_set15=0;

wire add30_p, add120_p, add180_p, add300_p;
wire set15_sync;

input_iface dut(
.clk100Mhz(clk100Mhz), .rst(rst),
.btnU(btnU), .btnD(btnD), .btnR(btnR), .btnL(btnL),
.sw_set15(sw_set15),
.add30_p(add30_p), .add120_p(add120_p),
.add180_p(add180_p), .add300_p(add300_p),
.set15_sync(set15_sync)
);

integer got30, got120, got180, got300;

always @(posedge clk100Mhz) begin
if (add30_p) got30 = got30 + 1;
if (add120_p) got120 = got120 + 1;
if (add180_p) got180 = got180 + 1;
if (add300_p) got300 = got300 + 1;
end

initial begin
got30=0; got120=0; got180=0; got300=0;

rst = 1; repeat(8) @(posedge clk100Mhz); rst = 0; repeat(10) @(posedge clk100Mhz);

// BTN U: bouncy-ish press -> should yield ONE pulse
btnU=1; #20; btnU=0; #20; btnU=1; #20; btnU=0; #20; btnU=1; #200; btnU=0; #50;

// BTN L: clean press
btnL=1; #300; btnL=0; #50;

// SET15: level high
sw_set15=1; #1000; sw_set15=0; #50;

// BTN R: double tap (two pulses)
btnR=1; #120; btnR=0; #30; btnR=1; #120; btnR=0; #60;

// Overlap U then D
btnU=1; #120; btnU=0; #35; btnD=1; #150; btnD=0; #100;

// Long press L (still one pulse)
btnL=1; #2000; btnL=0; #100;

// Reset mid-run, then press D
rst=1; #40; rst=0; #50;
btnD=1; #200; btnD=0; #100;

$display("RESULT: got30=%0d got120=%0d got180=%0d got300=%0d", got30,got120,got180,got300);
$finish;
end
endmodule
