`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/25/2025 12:12:40 PM
// Design Name: 
// Module Name: p1
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module lab2fsm_behavioral(X, CLK, RST, S, V);
  input  X, CLK, RST;
  output reg S, V;

  // State encoding
  reg [2:0] Q;
  localparam S0=3'd0, S1=3'd1, S2=3'd2, S3=3'd3, S4=3'd4, S5=3'd5, S6=3'd6;

  // State register: falling edge, sync active-high RST
  always @(negedge CLK) begin
    if (RST) Q <= S0;
    else case (Q)
      S0: Q <= (X==1'b0) ? S1 : S2;
      S1: Q <= (X==1'b0) ? S3 : S4;
      S2: Q <= (X==1'b0) ? S4 : S4;
      S3: Q <= (X==1'b0) ? S5 : S5;
      S4: Q <= (X==1'b0) ? S5 : S6;
      S5: Q <= (X==1'b0) ? S0 : S0;
      S6: Q <= (X==1'b0) ? S0 : S0;
      default: Q <= S0;
    endcase
  end

  // Mealy outputs from the table
  always @(*) begin
    S = 1'b0; V = 1'b0;
    case (Q)
      S0: begin S = (X==1'b0)?1'b1:1'b0; V = 1'b0; end
      S1: begin S = (X==1'b0)?1'b1:1'b0; V = 1'b0; end
      S2: begin S = (X==1'b0)?1'b0:1'b1; V = 1'b0; end
      S3: begin S = (X==1'b0)?1'b0:1'b1; V = 1'b0; end
      S4: begin S = (X==1'b0)?1'b1:1'b0; V = 1'b0; end
      S5: begin S = (X==1'b0)?1'b0:1'b1; V = 1'b0; end
      S6: begin S = (X==1'b0)?1'b1:1'b0; V = (X==1'b1)?1'b1:1'b0; end
      default: begin S=1'b0; V=1'b0; end
    endcase
  end
endmodule

