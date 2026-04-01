`timescale 1ns / 1ps

// Board-level top: connects Nexys A7 pins to the MIPS core.
// - clk: 100 MHz board clock
// - reset_sw: SW0
// - halt_sw:  SW1
// - led[7:0]: lower 8 bits of register $1

module fpga_top(
    input        clk,        // 100 MHz board clock
    input        reset_sw,   // SW0
    input        halt_sw,    // SW1
    output [7:0] led
);
  wire        slow_clk;
  wire [31:0] writedata, dataadr;
  wire        memwrite;
  wire [31:0] r1_value;

  // Slow clock so LED changes are visible
  clock_divider #(.DIVIDE_BIT(25)) clk_div_inst (
      .clk_in(clk),
      .reset(reset_sw),
      .clk_out(slow_clk)
  );

  // MIPS system (from MIPS.v)
  top mips_system (
      .clk(slow_clk),
      .reset(reset_sw),
      .halt(halt_sw),
      .writedata(writedata),
      .dataadr(dataadr),
      .memwrite(memwrite),
      .r1_value(r1_value)
  );

  // Map low 8 bits of $1 to LEDs
  assign led = r1_value[7:0];
endmodule


