`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/15/2025 11:25:13 AM
// Design Name: 
// Module Name: sorter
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


module sorter(
    input  wire        clk,
    input  wire        reset,
    input  wire [11:0] weight,
    output wire [2:0]  currentGrp,
    output reg  [7:0]  Grp1,
    output reg  [7:0]  Grp2,
    output reg  [7:0]  Grp3,
    output reg  [7:0]  Grp4,
    output reg  [7:0]  Grp5,
    output reg  [7:0]  Grp6
);

    function [2:0] grp_of(input [11:0] w);
        begin
            if (w == 0)              grp_of = 3'd0;
            else if (w <= 12'd250)   grp_of = 3'd1;
            else if (w <= 12'd500)   grp_of = 3'd2;
            else if (w <= 12'd750)   grp_of = 3'd3;
            else if (w <= 12'd1500)  grp_of = 3'd4;
            else if (w <= 12'd2000)  grp_of = 3'd5;
            else                     grp_of = 3'd6;
        end
    endfunction

    assign currentGrp = grp_of(weight);

    reg prev_zero;

    always @(negedge clk or posedge reset) begin
        if (reset) begin
            Grp1 <= 0; Grp2 <= 0; Grp3 <= 0; Grp4 <= 0; Grp5 <= 0; Grp6 <= 0;
            prev_zero <= 1'b1;
        end else begin
            if (prev_zero && (weight > 0)) begin
                case (grp_of(weight))
                    3'd1: Grp1 <= Grp1 + 1;
                    3'd2: Grp2 <= Grp2 + 1;
                    3'd3: Grp3 <= Grp3 + 1;
                    3'd4: Grp4 <= Grp4 + 1;
                    3'd5: Grp5 <= Grp5 + 1;
                    3'd6: Grp6 <= Grp6 + 1;
                    default: ;
                endcase
                prev_zero <= 1'b0;
            end else if (weight == 0) begin
                prev_zero <= 1'b1;
            end
        end
    end
endmodule


