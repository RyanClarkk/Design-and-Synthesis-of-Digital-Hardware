`timescale 1ns / 1ps

module mips_led_tb;
  reg clk;
  reg reset_sw;
  reg halt_sw;
  wire [7:0] led;

  fpga_top dut (
      .clk     (clk),
      .reset_sw(reset_sw),
      .halt_sw (halt_sw),
      .led     (led)
  );

  // Fast 10 ns clock; in hardware this is 100 MHz.
  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  initial begin
    // LED rotation program must be in program.hex.txt
    reset_sw = 1;
    halt_sw  = 0;
    #50;
    reset_sw = 0;

    // Let it run a while
    #2000;

    // Toggle halt to show freezing
    halt_sw = 1;
    #500;
    halt_sw = 0;

    #2000;
    $finish;
  end
endmodule

