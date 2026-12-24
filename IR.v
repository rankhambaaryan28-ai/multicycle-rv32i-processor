`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/15/2026 01:23:49 PM
// Design Name: 
// Module Name: IR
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


module IR(
output reg [31:0] ir,
input clk, en, rst,
input [31:0] irin 
);

always @(posedge clk)begin
    if(rst) ir <= 32'd0;
    else if(en) ir <= irin;
end

endmodule
