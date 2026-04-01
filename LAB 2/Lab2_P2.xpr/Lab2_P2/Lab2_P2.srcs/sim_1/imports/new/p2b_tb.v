`timescale 1ns/1ps
module tb_lab2bcd_2digit;
  reg        CLK, CLR, ENABLE, LOAD, UP;
  reg  [3:0] D1, D2;
  wire [3:0] Q1, Q2;
  wire       CO;

  lab2bcd_2digit dut(.D1(D1), .D2(D2), .ENABLE(ENABLE), .LOAD(LOAD), .UP(UP),
                     .CLK(CLK), .CLR(CLR), .Q1(Q1), .Q2(Q2), .CO(CO));

  initial begin CLK=1'b0; forever #5 CLK=~CLK; end
  task step(input integer n); integer i; begin for(i=0;i<n;i=i+1) #10; end endtask

  initial begin
    CLR=1'b0; ENABLE=0; LOAD=0; UP=1; D1=0; D2=0; step(4);
    CLR=1'b1; #10;

    // Load 97; inc×3; dec×4; idle×2; clear
    ENABLE=1; LOAD=1; D1=4'd7; D2=4'd9; step(1); LOAD=0;
    UP=1; step(3);
    UP=0; step(4);
    step(2);
    CLR=1'b0; #20; CLR=1'b1; #10;

    // Load 02; dec×3; inc×4; idle×2; clear
    LOAD=1; D1=4'd2; D2=4'd0; step(1); LOAD=0;
    UP=0; step(3);
    UP=1; step(4);
    step(2);
    CLR=1'b0; #20; CLR=1'b1; #10;

    // Load 42; dec×3; inc×4; idle×2
    LOAD=1; D1=4'd2; D2=4'd4; step(1); LOAD=0;
    UP=0; step(3);
    UP=1; step(4);
    step(2);

    $finish;
  end
endmodule


