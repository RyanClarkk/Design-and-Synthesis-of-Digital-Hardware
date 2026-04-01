`ifndef DEFS_VH
`define DEFS_VH

`define CLK_FREQ_HZ      100_000_000

`ifdef SIM
  `define TICK_1HZ_COUNT   100
  `define FLASH_HALF_COUNT 50
  `define REFRESH_DIV      200
`else
  `define TICK_1HZ_COUNT   `CLK_FREQ_HZ
  `define FLASH_HALF_COUNT (`CLK_FREQ_HZ/2)
  `define REFRESH_DIV      100_000
`endif

`endif