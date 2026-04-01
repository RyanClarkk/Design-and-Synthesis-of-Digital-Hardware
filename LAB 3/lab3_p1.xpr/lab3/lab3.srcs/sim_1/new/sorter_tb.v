`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/15/2025 11:30:19 AM
// Design Name: 
// Module Name: sorter_tb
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



module sorter_tb;
    reg         clk    = 0;
    reg         reset  = 0;
    reg  [11:0] weight = 0;
    wire [2:0]  currentGrp;
    wire [7:0]  Grp1, Grp2, Grp3, Grp4, Grp5, Grp6;

    sorter dut (
        .clk(clk),
        .reset(reset),
        .weight(weight),
        .currentGrp(currentGrp),
        .Grp1(Grp1), .Grp2(Grp2), .Grp3(Grp3),
        .Grp4(Grp4), .Grp5(Grp5), .Grp6(Grp6)
    );

    always #5 clk = ~clk;

    task apply_weight(input [11:0] w, input integer cycles);
        integer i;
        begin
            weight = w;
            for (i = 0; i < cycles; i = i + 1) @(posedge clk);
        end
    endtask

    initial begin
        reset = 1; repeat(2) @(negedge clk); reset = 0;

        apply_weight(12'd270, 3);
        apply_weight(12'd0,   1);
        apply_weight(12'd300, 4);
        apply_weight(12'd0,   1);
        apply_weight(12'd501, 3);
        apply_weight(12'd1013,4); 

        @(negedge clk);
        if (Grp1|Grp4|Grp5|Grp6)
            $display("FAIL: unexpected counts (G1=%0d G4=%0d G5=%0d G6=%0d)", Grp1,Grp4,Grp5,Grp6);
        if (Grp2!=8'd2 || Grp3!=8'd1)
            $display("FAIL: Grp2=%0d Grp3=%0d (expected 2,1)", Grp2,Grp3);
        if (currentGrp!=3'd4)
            $display("FAIL: currentGrp=%0d (expected 4)", currentGrp);

        apply_weight(12'd0,    2);
        apply_weight(12'd2001, 3);
        apply_weight(12'd2001, 3); 
        apply_weight(12'd0,    2);
        apply_weight(12'd2001, 3);

        @(negedge clk);
        $display("FINAL COUNTS: G1=%0d G2=%0d G3=%0d G4=%0d G5=%0d G6=%0d",
                 Grp1,Grp2,Grp3,Grp4,Grp5,Grp6);
        $finish;
    end
endmodule


