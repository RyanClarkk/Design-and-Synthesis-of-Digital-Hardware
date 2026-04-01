`timescale 1ns / 1ps

module mips_tb;
  reg clk, reset;
  wire [31:0] writedata, dataadr;
  wire memwrite;
  wire [31:0] r1_value;   // NEW
  reg  halt;              // NEW

  top dut (
    .clk      (clk),
    .reset    (reset),
    .halt     (halt),
    .writedata(writedata),
    .dataadr  (dataadr),
    .memwrite (memwrite),
    .r1_value (r1_value)
  );

  // 10 ns clock
  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  integer i;

  initial begin
    // MULT16 program in program.hex.txt
    // (see file below in section 6)

    halt  = 0;
    reset = 1;
    #20;
    reset = 0;

    repeat (200) @(posedge clk);
    $finish;
  end
endmodule


