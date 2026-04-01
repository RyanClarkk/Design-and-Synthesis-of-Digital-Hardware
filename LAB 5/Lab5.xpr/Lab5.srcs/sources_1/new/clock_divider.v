`timescale 1ns / 1ps

// Generic clock divider.
// Picks one bit of an incrementing counter as the slow clock.
// DIVIDE_BIT selects which bit to use; higher = slower.

module clock_divider #(
    parameter DIVIDE_BIT = 25  // bit 25 of 100MHz ~ 1.5 Hz
)(
    input  clk_in,
    input  reset,       // synchronous, active high
    output clk_out
);
  reg [DIVIDE_BIT:0] counter = 0;

  always @(posedge clk_in) begin
    if (reset)
      counter <= 0;
    else
      counter <= counter + 1;
  end

  assign clk_out = counter[DIVIDE_BIT];
endmodule


