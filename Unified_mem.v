`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/14/2026 03:57:25 PM
// Design Name: 
// Module Name: Unified_mem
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
// synchronous read and write, (not the reg file dumbo)
//////////////////////////////////////////////////////////////////////////////////


module Unified_mem(
input [7:0] A,
input clk, WE,
input [31:0] WD,
output reg [31:0] D
);
reg [31:0] mem [0:255];

initial begin
//$readmemh("program_loop_behavior.mem", mem);
$readmemh("illegal_test.mem", mem);
//$readmemh("program.mem", mem);
end


always @(posedge clk)begin
    if(WE) mem[A] <= WD;
    D <= mem[A];
    
end
endmodule
