`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/15/2026 11:05:51 AM
// Design Name: 
// Module Name: regfile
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


module regfile(
input [4:0] RA1, RA2, WA, DA,
input [31:0] WD,
input clk, WE,
output [31:0] D1, D2, DP
);

reg [31:0] file [0:31];

assign D1 = (RA1 != 5'd0) ? file[RA1] : 32'd0,
       D2 = (RA2 != 5'd0) ? file[RA2] : 32'd0,
       DP = (DA != 5'd0) ? file[DA] : 32'd0;
always @(posedge clk) begin
           if(WE && (WA != 5'd0))
               file[WA] <= WD;
       end       
endmodule

