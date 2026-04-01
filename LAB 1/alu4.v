`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/10/2025 02:24:48 PM
// Design Name: 
// Module Name: alu4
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


module alu(
    input  wire [3:0] A,
    input  wire [3:0] B,
    input  wire       Cin,
    input  wire [2:0] Control,
    output reg  [3:0] Out,
    output reg        Cout
);
    // Arithmetic
    wire [4:0] add5    = {1'b0, A} + {1'b0, B} + Cin;
    wire [3:0] addOut  = add5[3:0];
    wire       addCout = add5[4];

    // Subtraction via your ripple subtractor from Problem 1
    wire [3:0] subOut;
    wire       subBorrow;
    sub_4 SUBU (.A(A), .B(B), .Bin(Cin), .Diff(subOut), .Bout(subBorrow));

    // Logic / Shifts / Rotates
    wire [3:0] bitwiseORWire  = A | B;
    wire [3:0] bitwiseANDWire = A & B;

    wire [3:0] shlWire = {A[2:0], 1'b0};
    wire [3:0] shrWire = {1'b0, A[3:1]};
    wire [3:0] rolWire = {A[2:0], A[3]};
    wire [3:0] rorWire = {A[0],   A[3:1]};

    // Select operation
    always @(*) begin
        Out  = 4'b0000;
        Cout = 1'b0;
        case (Control)
            3'b000: begin Out = addOut;  Cout = addCout;    end // Add
            3'b001: begin Out = subOut;  Cout = subBorrow;  end // Sub
            3'b010: begin Out = bitwiseORWire;              end // Or
            3'b011: begin Out = bitwiseANDWire;             end // And
            3'b100: begin Out = shlWire;                    end // Shl
            3'b101: begin Out = shrWire;                    end // Shr
            3'b110: begin Out = rolWire;                    end // Rol
            3'b111: begin Out = rorWire;                    end // Ror
            default: begin Out = 4'h0;   Cout = 1'b0;       end
        endcase
    end
endmodule

