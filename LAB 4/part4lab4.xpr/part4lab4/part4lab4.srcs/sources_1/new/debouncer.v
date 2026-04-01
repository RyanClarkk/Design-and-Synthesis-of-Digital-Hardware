module debouncer(
  input  wire clk,
  input  wire rst,
  input  wire noisy,
  output reg  clean
);
  reg [19:0] count;
  reg        new;

  always @(posedge clk) begin
    if (rst) begin
      count <= 0;
      new   <= 0;
      clean <= 0;
    end else begin
      new <= noisy;

      if (new != noisy)
        count <= 0;
      else if (count < 20'hFFFFF)
        count <= count + 1;

      if (count == 20'hFFFFF)
        clean <= new;
    end
  end
endmodule
