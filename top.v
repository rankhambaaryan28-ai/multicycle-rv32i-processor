`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/15/2026 01:44:06 PM
// Design Name: tianqi
// Module Name: top
// Project Name: long march 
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


module top(
input clk, rst,
input [4:0] DA,
input debug, U,
output [15:0] debugout
);
wire [15:0] w, u, l;
wire bne, beq, rst_sync;
wire [31:0] instruction, pc, DP;
assign u = debug? DP[31:16] : pc[31:16],
       l = debug? DP[15:0] : pc[15:0];
assign debugout = U? u : l ;       
datapath M0(.clk(clk), .rst(rst_sync),  .WEM(w[0]), .WER(w[1]), .PCEN(w[2]), .IREN(w[3]), .MDREN(w[4]), .ALUEN(w[5]),
 .ALUOUTEN(w[6]), .selm(w[7]), .selr(w[8]), .sel1(w[9]), .sel2(w[12:10]), .code(w[15:13]), .pc(pc), .instruction(instruction), .bne(bne), .beq(beq), .DA(DA), .DP(DP));
 
control M1(.clk(clk), .rst(rst_sync), .bne(bne), .beq(beq), .instruction(instruction), .WEM(w[0]), .WER(w[1]), .PCEN(w[2]), 
.IREN(w[3]), .MDREN(w[4]), .ALUEN(w[5]), .ALUOUTEN(w[6]), .selm(w[7]), .selr(w[8]), .sel1(w[9]), .sel2(w[12:10]), .code(w[15:13]));

rst_sync_2ff sync(clk, rst, rst_sync);

endmodule


module rst_sync_2ff (
    input  wire clk,
    input  wire rst_raw,   // Slide switch K1 (active-high)
    output wire rst_sync   // Synchronous reset for core / FSM / PC
);
    reg rst_meta = 1'b1;
    reg rst_ff2  = 1'b1;

    always @(posedge clk) begin
        rst_meta <= rst_raw;
        rst_ff2  <= rst_meta;
    end

    assign rst_sync = rst_ff2;
endmodule
