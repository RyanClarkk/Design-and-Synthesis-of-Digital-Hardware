`timescale 1ns/1ps

module p3_tb;
    // Inputs
    reg CLK100MHZ;
    reg [7:0] SW; 

    // Outputs
    wire [15:0] LED;  // LED[3:0]=Q, LED4=CO


    top_bcd1_a7 dut (
        .CLK100MHZ(CLK100MHZ),
        .SW(SW),
        .LED(LED)
    );

    initial begin
        CLK100MHZ = 0;
        forever #5 CLK100MHZ = ~CLK100MHZ;
    end

    initial begin
        // Reset
        SW = 8'b0;
        SW[6] = 0;   // CLR=0
        #100;
        SW[6] = 1;   // release CLR

        // Load 6
        SW[4] = 1;         // ENABLE
        SW[7] = 1;         // LOAD
        SW[3:0] = 4'b0110; // D=6
        #20;
        SW[7] = 0;         // finish LOAD

        // Count up
        SW[5] = 1;         // UP
        #500;

        // Count down
        SW[5] = 0;
        #500;

        $stop;
    end
endmodule
