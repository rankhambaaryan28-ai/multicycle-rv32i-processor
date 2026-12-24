`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/15/2026 10:51:18 AM
// Design Name: 
// Module Name: test_mem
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


module test_mem;
reg [7:0] A;
reg clk, WE;
reg [31:0] WD;
wire [31:0] D;
Unified_mem DUT(A, clk, WE, WD, D);

initial begin
clk = 0;
forever #5 clk = ~clk;
end

initial begin
WE =1;
WD = 31'd45;
A = 8'd10;
#10 WE = 0;
#30 $finish;
end    
endmodule
