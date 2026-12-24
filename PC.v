`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/15/2026 01:17:11 PM
// Design Name: 
// Module Name: PC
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


module PC(
output reg [31:0] pc,
input [31:0] pci,
input clk, en, rst
);

always @(posedge clk) begin
    if(rst) pc <= 32'd0;
    else if(en) pc <= pci;
    
end

endmodule
