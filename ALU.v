`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/15/2026 01:49:59 PM
// Design Name: 
// Module Name: ALU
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


module ALU(
input [31:0] A, B,
input [2:0] code,
output bne, beq,
output reg [31:0] Y
);

localparam ADD = 3'b000, SUB = 3'b001, AND = 3'b010, OR = 3'b011, XOR = 3'b100, SLT = 3'b101, SLTU = 3'b110;


always @(*)begin
Y = 32'd0;
case(code)
    ADD : Y = A + B;
    SUB : Y = A - B;
    AND : Y = A & B;
    OR : Y = A | B;
    XOR : Y = A ^ B;
    SLT : Y = ($signed(A) < $signed(B));
    SLTU : Y = (A < B);
    default : Y = 32'd0;
endcase
end

assign bne = (A != B),
       beq = (A == B);
endmodule
