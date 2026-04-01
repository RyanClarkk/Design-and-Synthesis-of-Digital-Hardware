`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/15/2025 11:51:22 AM
// Design Name: 
// Module Name: traffic_top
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


module traffic_top #(
    parameter integer CLK_FREQ_HZ = 100_000_000
)(
    input  wire        clk,
    input  wire        reset,
    input  wire [0:0]  sw,
    output wire [7:0]  leds
);
    wire Ga, Ya, Ra;
    wire Gb, Yb, Rb;
    wire Gw, Rw;

    traffic_ctrl #(.CLK_FREQ_HZ(CLK_FREQ_HZ)) u_ctrl (
        .clk(clk),
        .reset(reset),
        .maint(sw[0]),
        .Ga(Ga), .Ya(Ya), .Ra(Ra),
        .Gb(Gb), .Yb(Yb), .Rb(Rb),
        .Gw(Gw), .Rw(Rw)
    );

    assign leds[2] = Ga;
    assign leds[1] = Ya;
    assign leds[0] = Ra;
    assign leds[7] = Gb;
    assign leds[6] = Yb;
    assign leds[5] = Rb;
    assign leds[4] = Gw;
    assign leds[3] = Rw;
endmodule

