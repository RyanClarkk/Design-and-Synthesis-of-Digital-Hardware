`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/15/2025 12:17:19 PM
// Design Name: 
// Module Name: traffic_tb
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

module traffic_tb;
  reg clk;
  reg reset;
  reg maint;
  wire Ga, Ya, Ra;
  wire Gb, Yb;
  wire Gw, Rw;

  traffic_ctrl dut (
    .clk(clk),
    .reset(reset),
    .maint(maint),
    .Ga(Ga), .Ya(Ya), .Ra(Ra),
    .Gb(Gb), .Yb(Yb),
    .Gw(Gw), .Rw(Rw)
  );

  initial clk = 0;
  always #5 clk = ~clk;

  initial begin
    $display("===== Traffic Controller Testbench Starting =====");
    $display("Time\tReset\tMaint\tGa Ya Ra Gb Yb Gw Rw");
    reset = 1;
    maint = 0;
    #20 reset = 0;
    #400;
    maint = 1;
    #200;
    maint = 0;
    #400;
    $display("===== Simulation Complete =====");
    $finish;
  end

  initial begin
    $monitor("%0dns\t%b\t%b\t%b  %b  %b  %b  %b  %b",
             $time, reset, maint, Ga, Ya, Ra, Gb, Yb, Gw, Rw);
  end
endmodule

