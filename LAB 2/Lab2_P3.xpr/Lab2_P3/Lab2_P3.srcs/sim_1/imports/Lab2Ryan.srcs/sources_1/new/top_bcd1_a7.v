`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/25/2025 01:30:55 PM
// Design Name: 
// Module Name: top_bcd1_a7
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

module top_bcd1_a7 (
    input        CLK100MHZ,   // E3 in the XDC
    input  [7:0] SW,          // SW[3:0]=D, SW4=ENABLE, SW5=UP, SW6=CLR(active-low), SW7=LOAD
    output [15:0] LED         // LED[3:0]=Q, LED4=CO
);
    wire [3:0] Q;
    wire       CO;

    // Hook the board switches to the Problem 3 top
    lab2bcd_1digit_top u_top (
        .D        (SW[3:0]),
        .ENABLE   (SW[4]),
        .LOAD     (SW[7]),
        .UP       (SW[5]),
        .CLK100MHZ(CLK100MHZ),
        .CLR      (SW[6]),     // active-low clear
        .Q        (Q),
        .CO       (CO)
    );

    // Drive LEDs
    assign LED[3:0]  = Q;      // count value
    assign LED[4]    = CO;     // carry pulse
    assign LED[15:5] = 11'b0;  // unused
endmodule

