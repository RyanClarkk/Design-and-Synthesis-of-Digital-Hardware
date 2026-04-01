`timescale 1ns/1ps
module lab2fsm_tb;
  reg X, CLK, RST;
  wire S, V;

  lab2fsm_behavioral dut(.X(X), .CLK(CLK), .RST(RST), .S(S), .V(V));

  initial begin CLK=1'b0; forever #5 CLK=~CLK; end

  initial begin
    RST=1'b1; X=1'b0; #35;    // greater than or = to 3 cycles
    RST=1'b0; #2.5;

    // X = 1011 1100 1101
    // 1101
    X=1; #10; X=0; #10; X=1; #10; X=1; #10;
    // 1100
    X=0; #10; X=0; #10; X=1; #10; X=1; #10;
    // 1011
    X=1; #10; X=1; #10; X=0; #10; X=1; #10;

    #20; $finish;
  end
endmodule




