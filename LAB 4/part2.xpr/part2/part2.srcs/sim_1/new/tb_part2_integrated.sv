`timescale 1ns / 1ps
module tb_part2_integrated;
  reg clk=0, rst=1;
  reg btn0=0, btn1=0, btn2=0, btn3=0;
  reg set15=0;
  reg dec_tick=0;
  wire [9:0] inc_val;
  wire       any_pulse;
  wire [9:0] time_s;
  wire       oflow;

  controller ctl(
    .clk(clk), .rst(rst),
    .btn0_pulse(btn0), .btn1_pulse(btn1),
    .btn2_pulse(btn2), .btn3_pulse(btn3),
    .time_s(time_s), .flash_05s(1'b0),
    .inc_val(inc_val), .any_btn_pulse(any_pulse), .flash_gate()
  );

  accumulator_rca acc(
    .clk(clk), .rst(rst),
    .dec_tick_1hz(dec_tick),
    .inc_val(inc_val),
    .inc_pulse(any_pulse),
    .set15_level(set15),
    .time_s(time_s),
    .oflow(oflow)
  );

  always #5 clk = ~clk;

  task press(input integer which);
    begin
      case(which)
        0: begin btn0=1; @(posedge clk); btn0=0; end
        1: begin btn1=1; @(posedge clk); btn1=0; end
        2: begin btn2=1; @(posedge clk); btn2=0; end
        3: begin btn3=1; @(posedge clk); btn3=0; end
      endcase
    end
  endtask

  task tick1s; begin dec_tick=1; @(posedge clk); dec_tick=0; end endtask

  initial begin
    repeat(4) @(posedge clk); rst=0;

    press(3);
    repeat(5) tick1s();
    press(2);
    set15=1; @(posedge clk); set15=0;
    repeat(16) tick1s();

    repeat(5) press(3);
    #400 $finish;
  end
endmodule
