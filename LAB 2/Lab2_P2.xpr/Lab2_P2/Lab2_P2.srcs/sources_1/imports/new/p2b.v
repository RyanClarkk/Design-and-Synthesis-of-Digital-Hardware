`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/25/2025 12:12:40 PM
// Design Name: 
// Module Name: p2b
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


module lab2bcd_2digit(D1, D2, ENABLE, LOAD, UP, CLK, CLR, Q1, Q2, CO);
  input  [3:0] D1, D2;
  input        ENABLE, LOAD, UP, CLK, CLR;   // CLR active-low
  output [3:0] Q1, Q2;
  output reg   CO;

  reg ENABLE_1, ENABLE_2, ENABLE_OVERRIDE, UP_2;
  wire [3:0] q1_int, q2_int;
  wire       co1_int, co2_int;

  assign Q1 = q1_int;
  assign Q2 = q2_int;

  // ones
  lab2bcd_1digit u_ones(
    .D(D1), .ENABLE(ENABLE_1), .LOAD(LOAD), .UP(UP), .CLK(CLK), .CLR(CLR), .Q(q1_int), .CO(co1_int)
  );
  // tens
  lab2bcd_1digit u_tens(
    .D(D2), .ENABLE(ENABLE_2), .LOAD(LOAD), .UP(UP_2), .CLK(CLK), .CLR(CLR), .Q(q2_int), .CO(co2_int)
  );

  always @(*) begin
    // stop at 00 when counting down, or at 99 when counting up
    if ( ((q2_int==4'd0)&&(q1_int==4'd0)&& (UP==1'b0)) ||
         ((q2_int==4'd9)&&(q1_int==4'd9)&& (UP==1'b1)) ) begin
      ENABLE_OVERRIDE = 1'b0; CO = 1'b1;
    end else begin
      ENABLE_OVERRIDE = 1'b1; CO = 1'b0;
    end

    // ones enabled when allowed, or during LOAD
    ENABLE_1 = (ENABLE & ENABLE_OVERRIDE) | (ENABLE & LOAD);

    // tens enabled when ones wraps (up at 9->0, down at 0->9), or during LOAD
    ENABLE_2 = ( ((UP && (q1_int==4'd9)) || (!UP && (q1_int==4'd0))) & ENABLE & ENABLE_OVERRIDE )
               | (ENABLE & LOAD);

    // tens counts same direction as request
    UP_2 = UP;
  end
endmodule

