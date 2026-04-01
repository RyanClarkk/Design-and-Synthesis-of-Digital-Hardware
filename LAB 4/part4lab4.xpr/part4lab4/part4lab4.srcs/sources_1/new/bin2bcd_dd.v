module bin2bcd_dd(
  input  wire       clk, rst,
  input  wire       start,
  input  wire [9:0] bin,
  output reg        busy,
  output reg        done,
  output reg  [3:0] bcd_h, bcd_t, bcd_o
);
  reg [19:0] shift;
  reg [3:0]  cnt;
  reg [1:0]  st;
  localparam S_IDLE=0, S_ADJ=1, S_SHIFT=2, S_DONE=3;

  always @(posedge clk) begin
    if (rst) begin
      st<=S_IDLE; busy<=0; done<=0; cnt<=0; shift<=0;
      bcd_h<=0; bcd_t<=0; bcd_o<=0;
    end else begin
      done<=1'b0;
      case (st)
        S_IDLE: begin
          busy<=0;
          if (start) begin
            shift <= {12'd0, bin};
            cnt   <= 4'd10;
            busy  <= 1;
            st    <= S_ADJ;
          end
        end
        S_ADJ: begin
          if (shift[19:16] >= 5) shift[19:16] <= shift[19:16] + 4'd3;
          if (shift[15:12] >= 5) shift[15:12] <= shift[15:12] + 4'd3;
          if (shift[11: 8] >= 5) shift[11: 8] <= shift[11: 8] + 4'd3;
          st <= S_SHIFT;
        end
        S_SHIFT: begin
          shift <= shift << 1;
          cnt   <= cnt - 1'b1;
          st    <= (cnt==0) ? S_DONE : S_ADJ;
        end
        S_DONE: begin
          bcd_h <= shift[19:16];
          bcd_t <= shift[15:12];
          bcd_o <= shift[11: 8];
          busy  <= 0; done <= 1; st <= S_IDLE;
        end
      endcase
    end
  end
endmodule
