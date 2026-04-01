`include "defs.vh"

module top_parking_meter(
  input  wire clk,
  input  wire rst,
  input  wire sw_set15,
  input  wire btnU, btnD, btnR, btnL,
  output wire led_oflow,
  output wire [6:0] seg,
  output wire dp,
  output wire [7:0] an 
);
`ifdef SIM
  wire dbU     = btnU;
  wire dbD     = btnD;
  wire dbR     = btnR;
  wire dbL     = btnL;
  wire dbSet15 = sw_set15;
`else
  wire dbU, dbD, dbR, dbL, dbSet15;
  debouncer db0(.clk(clk), .rst(rst), .noisy(btnU),     .clean(dbU));
  debouncer db1(.clk(clk), .rst(rst), .noisy(btnD),     .clean(dbD));
  debouncer db2(.clk(clk), .rst(rst), .noisy(btnR),     .clean(dbR));
  debouncer db3(.clk(clk), .rst(rst), .noisy(btnL),     .clean(dbL));
  debouncer db4(.clk(clk), .rst(rst), .noisy(sw_set15), .clean(dbSet15));
`endif

  wire pU,pD,pR,pL;
  edge_pulser ep0(.clk(clk), .rst(rst), .level_in(dbU), .pulse_out(pU));
  edge_pulser ep1(.clk(clk), .rst(rst), .level_in(dbD), .pulse_out(pD));
  edge_pulser ep2(.clk(clk), .rst(rst), .level_in(dbR), .pulse_out(pR));
  edge_pulser ep3(.clk(clk), .rst(rst), .level_in(dbL), .pulse_out(pL));

  wire tick_1hz, flash_05s;
  tick_gen TG(
    .clk(clk), .rst(rst),
    .tick_1hz(tick_1hz),
    .flash_05s(flash_05s)
  );

  wire [9:0] inc_val;
  wire       any_pulse;
  wire       flash_gate;
  wire [9:0] time_s;

  controller CTL(
    .clk(clk), .rst(rst),
    .btn0_pulse(pU), .btn1_pulse(pD), .btn2_pulse(pR), .btn3_pulse(pL),
    .time_s(time_s), .flash_05s(flash_05s),
    .inc_val(inc_val), .any_btn_pulse(any_pulse), .flash_gate(flash_gate)
  );

  wire oflow;
  accumulator_rca ACC(
    .clk(clk), .rst(rst),
    .dec_tick_1hz(tick_1hz),
    .inc_val(inc_val),
    .inc_pulse(any_pulse),
    .set15_level(dbSet15),
    .time_s(time_s),
    .oflow(oflow)
  );

  reg [9:0] time_q;
  always @(posedge clk) begin
    if (rst) time_q <= 10'd0;
    else     time_q <= time_s;
  end
  wire start_conv = (time_q != time_s);

  wire busy, done;
  wire [3:0] h,t,o;
  bin2bcd_dd B2B(
    .clk(clk), .rst(rst),
    .start(start_conv & ~busy),
    .bin(time_s),
    .busy(busy), .done(done),
    .bcd_h(h), .bcd_t(t), .bcd_o(o)
  );

  wire [3:0] an4;
  sseg_mux4 MUX(
    .clk(clk), .rst(rst),
    .enable_digits(flash_gate),
    .d3(4'hF), .d2(h), .d1(t), .d0(o),
    .an(an4), .seg(seg), .dp(dp)
  );

  assign an[3:0] = an4;
  assign an[7:4] = 4'b1111;

  assign led_oflow = oflow;
endmodule
