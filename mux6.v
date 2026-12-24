`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/15/2026 03:08:29 PM
// Design Name: 
// Module Name: mux6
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


module mux6(
input [31:0] I0, I1, I2, I3, I4, I5,
input [2:0] sel,
output reg [31:0] Y
);
always @(*) begin
    Y = 32'd0;
    case(sel)
        3'd0 : Y = I0;
        3'd1 : Y = I1;
        3'd2 : Y = I2;
        3'd3 : Y = I3;
        3'd4 : Y = I4;
        3'd5 : Y = I5;
        default : Y = 32'd0;
    endcase
end
endmodule
