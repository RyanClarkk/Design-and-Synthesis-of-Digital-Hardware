`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/25/2025 12:12:40 PM
// Design Name: 
// Module Name: p3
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


module lab2bcd_1digit_top (D, ENABLE, LOAD, UP, CLK100MHZ, CLR, Q, CO);
  input  [3:0] D;
  input        ENABLE, LOAD, UP, CLK100MHZ, CLR; // CLR active-low
  output [3:0] Q;
  output       CO;

  wire CLK; // slow clock from divider

  simpleDivider clkdiv(.clk100Mhz(CLK100MHZ), .slowClk(CLK), .CLR(CLR));

  lab2bcd_1digit BCD1(
    .D(D), .ENABLE(ENABLE), .LOAD(LOAD), .UP(UP),
    .CLK(CLK), .CLR(CLR), .Q(Q), .CO(CO)
  );
endmodule

