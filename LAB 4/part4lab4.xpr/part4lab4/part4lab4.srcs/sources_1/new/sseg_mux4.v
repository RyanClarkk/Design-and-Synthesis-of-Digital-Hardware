`include "defs.vh"

module sseg_mux4(
  input  wire       clk, rst,
  input  wire       enable_digits,
  input  wire [3:0] d3, d2, d1, d0,
  output reg  [3:0] an,
  output reg  [6:0] seg,
  output wire       dp
);
  assign dp = 1'b1;

  reg [$clog2(`REFRESH_DIV):0] rcnt;
  reg [1:0] idx;

  always @(posedge clk) begin
    if (rst) begin rcnt<=0; idx<=0; end
    else begin
      if (rcnt==`REFRESH_DIV-1) begin rcnt<=0; idx<=idx+2'd1; end
      else rcnt <= rcnt+1'b1;
    end
  end

  wire [3:0] cur_bcd = (idx==2'd0)? d0 :
                       (idx==2'd1)? d1 :
                       (idx==2'd2)? d2 : d3;

  wire [3:0] an_mask = (idx==2'd0)? 4'b1110 :
                       (idx==2'd1)? 4'b1101 :
                       (idx==2'd2)? 4'b1011 : 4'b0111;

  wire [6:0] seg_raw;
  sseg_decoder DEC(.bcd(cur_bcd), .seg(seg_raw));

  always @(*) begin
    if (!enable_digits) begin
      an  = 4'b1111;
      seg = 7'b1111111;
    end else begin
      an  = an_mask;
      seg = seg_raw;
    end
  end
endmodule
