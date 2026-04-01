`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/25/2025 12:12:40 PM
// Design Name: 
// Module Name: p3_divider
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


module simpleDivider(clk100Mhz, slowClk, CLR);
  input  clk100Mhz;    // 100 MHz board clock
  output slowClk;      // divided clock
  input  CLR;          // async active-low clear

  reg [27:0] counter;

  // For fast sim, you can compile with -d SIM and switch the bit below:
`ifdef SIM
  assign slowClk = counter[5];   // ~3.2 MHz / 64 -> very fast in sim
`else
  assign slowClk = counter[27];  // ~1.34 s toggle in hardware
`endif

  always @(posedge clk100Mhz or negedge CLR) begin
    if (~CLR) counter <= 28'd0;
    else      counter <= counter + 28'd1;
  end
endmodule



