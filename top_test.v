`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/15/2026 10:55:24 PM
// Design Name: 
// Module Name: top_test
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


module top_test;
reg clk, rst, debug, U;
reg [4:0] DA;
wire [31:0]  DP; 
top DUT(.clk(clk), .rst(rst), .debugout(DP), .DA(DA), .debug(debug), .U(U));

initial begin
clk = 0;
forever #5 clk = ~clk;
end

initial begin
rst = 1;
DA = 5'd1;
U = 0;
debug = 1;
#10 rst = 0;
#1000 $finish;
end

endmodule
