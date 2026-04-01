`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/25/2025 12:12:40 PM
// Design Name: 
// Module Name: p2a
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


module lab2bcd_1digit(D, ENABLE, LOAD, UP, CLK, CLR, Q, CO);
  input  [3:0] D;
  input        ENABLE, LOAD, UP, CLK, CLR; // CLR active-low (async)
  output reg [3:0] Q;
  output reg       CO;

  // Q: sync on posedge, async clear low
  always @(posedge CLK or negedge CLR) begin
    if (~CLR) Q <= 4'd0;
    else if (ENABLE) begin
      if (LOAD)             Q <= D;
      else if (UP)          Q <= (Q==4'd9) ? 4'd0 : (Q+4'd1);
      else                  Q <= (Q==4'd0) ? 4'd9 : (Q-4'd1);
    end
  end

  // CO: combinational (asynchronous to clock)
  always @(*) begin
    if (~CLR) CO = 1'b0;
    else if (ENABLE) begin
      if ( UP  && (Q==4'd9)) CO = 1'b1;
      else if (!UP && (Q==4'd0)) CO = 1'b1;
      else CO = 1'b0;
    end else CO = 1'b0;
  end
endmodule


