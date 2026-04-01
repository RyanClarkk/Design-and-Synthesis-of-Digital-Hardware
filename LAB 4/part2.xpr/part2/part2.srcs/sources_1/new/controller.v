`timescale 1ns / 1ps
module controller(
  input  wire clk,
  input  wire rst,
  input  wire btn0_pulse, btn1_pulse, btn2_pulse, btn3_pulse,
  input  wire [9:0] time_s,
  input  wire       flash_05s,
  output reg  [9:0] inc_val,
  output wire       any_btn_pulse,
  output wire       flash_gate
);
  assign any_btn_pulse = btn0_pulse | btn1_pulse | btn2_pulse | btn3_pulse;

  always @(*) begin
    inc_val = 10'd0;
    if (btn0_pulse)      inc_val = 10'd30;
    else if (btn1_pulse) inc_val = 10'd120;
    else if (btn2_pulse) inc_val = 10'd180;
    else if (btn3_pulse) inc_val = 10'd300;
  end

  assign flash_gate = 1'b1;
endmodule

