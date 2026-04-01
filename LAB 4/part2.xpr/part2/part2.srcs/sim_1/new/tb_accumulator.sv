`timescale 1ns/1ps
module tb_accumulator;
  reg clk=0, rst=1;
  reg dec=0, set15=0, inc_p=0;
  reg [9:0] inc_v=0;
  wire [9:0] time_s;
  wire oflow;

  accumulator_rca dut(
    .clk(clk), .rst(rst),
    .dec_tick_1hz(dec),
    .inc_val(inc_v),
    .inc_pulse(inc_p),
    .set15_level(set15),
    .time_s(time_s),
    .oflow(oflow)
  );

  always #5 clk = ~clk;

  task add(input integer v);
    begin inc_v=v; inc_p=1; @(posedge clk); inc_p=0; end
  endtask

  task tick1s; begin dec=1; @(posedge clk); dec=0; end endtask

  initial begin

    repeat(4) @(posedge clk); rst=0;

    add(300);
    repeat(5) tick1s();

    add(180);

    set15=1; @(posedge clk); set15=0;

    repeat(16) tick1s();

    add(999);
    add(300);

    #200 $finish;
  end
endmodule
