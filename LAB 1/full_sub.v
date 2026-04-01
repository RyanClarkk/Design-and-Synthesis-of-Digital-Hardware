`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/10/2025 12:10:11 PM
// Design Name: 
// Module Name: full_sub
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


module full_sub(
    input wire A,
    input wire B,
    input wire Bin,
    output wire Diff,
    output wire Bout
);
    assign Diff = (A ^ B) ^ Bin;
    assign Bout = (Bin & ~(A ^ B)) | ((~A) & B);
endmodule

