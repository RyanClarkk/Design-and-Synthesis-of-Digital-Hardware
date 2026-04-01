`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/10/2025 12:10:11 PM
// Design Name: 
// Module Name: sub_4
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


module sub_4(A, B, Bin, Diff, Bout);

input [3:0] A, B;
input Bin;
output [3:0] Diff;
output Bout;


wire [3:1] b;

    full_sub FS0 (.A(A[0]), .B(B[0]), .Bin(Bin), .Diff(Diff[0]), .Bout(b[1]));
    full_sub FS1 (.A(A[1]), .B(B[1]), .Bin(b[1]), .Diff(Diff[1]), .Bout(b[2]));
    full_sub FS2 (.A(A[2]), .B(B[2]), .Bin(b[2]), .Diff(Diff[2]), .Bout(b[3]));
    full_sub FS3 (.A(A[3]), .B(B[3]), .Bin(b[3]), .Diff(Diff[3]), .Bout(Bout));
endmodule
