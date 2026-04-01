module accumulator_rca(
  input  wire       clk,
  input  wire       rst,
  input  wire       dec_tick_1hz,
  input  wire [9:0] inc_val,
  input  wire       inc_pulse,
  input  wire       set15_level,
  output reg  [9:0] time_s,
  output reg        oflow
);
  localparam MAX = 10'd999;

  wire [10:0] sum_wide = time_s + inc_val;
  wire        sum_over = (sum_wide > MAX);

  always @(posedge clk) begin
    if (rst) begin
      time_s <= 10'd0;
      oflow  <= 1'b0;
    end else begin
      if (set15_level) begin
        time_s <= 10'd15;
        oflow  <= 1'b0;
      end
      else if (inc_pulse) begin
        if (sum_over) begin
          time_s <= MAX;
          oflow  <= 1'b1;
        end else begin
          time_s <= sum_wide[9:0];
          oflow  <= 1'b0;
        end
      end
      else if (dec_tick_1hz && (time_s != 0)) begin
        time_s <= time_s - 10'd1;
        oflow  <= 1'b0;
      end
    end
  end
endmodule
