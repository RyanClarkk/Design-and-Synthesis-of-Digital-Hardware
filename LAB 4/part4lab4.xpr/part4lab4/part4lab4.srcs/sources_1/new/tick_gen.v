`include "defs.vh"

module tick_gen(
  input  wire clk,
  input  wire rst,
  output reg  tick_1hz,
  output reg  flash_05s
);
  reg [$clog2(`TICK_1HZ_COUNT):0]   c1;
  reg [$clog2(`FLASH_HALF_COUNT):0] c2;

  always @(posedge clk) begin
    if (rst) begin
      c1 <= 0; c2 <= 0; tick_1hz <= 1'b0; flash_05s <= 1'b0;
    end else begin
      tick_1hz <= 1'b0;
      c1 <= (c1==`TICK_1HZ_COUNT-1) ? 0 : c1+1'b1;
      if (c1==`TICK_1HZ_COUNT-1) tick_1hz <= 1'b1;

      c2 <= (c2==`FLASH_HALF_COUNT-1) ? 0 : c2+1'b1;
      if (c2==`FLASH_HALF_COUNT-1) flash_05s <= ~flash_05s;
    end
  end
endmodule
