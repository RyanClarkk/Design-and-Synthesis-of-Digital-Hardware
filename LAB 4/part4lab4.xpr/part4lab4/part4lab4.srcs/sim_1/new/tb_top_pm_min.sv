`timescale 1ns / 1ps
`define SIM

module tb_top_pm_min;
  reg clk=0, rst=1;
  reg sw15=0, btnU=0, btnD=0, btnR=0, btnL=0;
  wire led;
  wire [6:0] seg;
  wire dp;
  wire [7:0] an;

  top_parking_meter dut(
    .clk(clk), .rst(rst),
    .sw_set15(sw15),
    .btnU(btnU), .btnD(btnD), .btnR(btnR), .btnL(btnL),
    .led_oflow(led), .seg(seg), .dp(dp), .an(an)
  );

  always #5 clk = ~clk;

  task pressU; begin btnU=1; @(posedge clk); btnU=0; end endtask
  task pressD; begin btnD=1; @(posedge clk); btnD=0; end endtask
  task pressR; begin btnR=1; @(posedge clk); btnR=0; end endtask
  task pressL; begin btnL=1; @(posedge clk); btnL=0; end endtask

  initial begin
    repeat(4) @(posedge clk); rst=0;

    pressL;
    repeat(10) @(posedge clk);
    pressR;
    sw15=1; @(posedge clk); sw15=0;

    #5000 $finish;
  end
endmodule