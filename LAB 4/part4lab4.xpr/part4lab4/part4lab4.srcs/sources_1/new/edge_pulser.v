module edge_pulser(
  input  wire clk,
  input  wire rst,
  input  wire level_in,
  output reg  pulse_out
);
  reg d;
  always @(posedge clk) begin
    if (rst) begin d<=0; pulse_out<=0; end
    else begin d<=level_in; pulse_out <= level_in & ~d; end
  end
endmodule
