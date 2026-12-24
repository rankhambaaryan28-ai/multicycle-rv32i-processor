`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/24/2026 03:25:57 PM
// Design Name: 
// Module Name: datapath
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


module datapath(
input clk, rst, WEM, WER, PCEN, IREN, MDREN, ALUEN, ALUOUTEN,
input selm, selr, sel1,
input [2:0] sel2, code,
input [4:0] DA,
output [31:0] DP,
output [31:0]  pc, instruction, 
output bne, beq
);
wire [31:0] wpc, DM, Datam, ALUreg, wmdr, wd, d1, d2, wa, src1, src2, temp, i, b, j, sw;
wire [7:0] addr;

//PC
registers PC(.clk(clk), .rst(rst), .en(PCEN), .in(wpc), .out(pc));
assign addr = selm ? ALUreg[9:2] : pc[9:2]; 
Unified_mem mem0(.A(addr), .clk(clk), .WE(WEM), .WD(DM), .D(Datam));

registers IR(.in(Datam), .clk(clk), .rst(rst), .en(IREN), .out(instruction)),
          MDR(.in(Datam), .clk(clk), .rst(rst), .en(MDREN), .out(wmdr)),
          A(.in(d1), .clk(clk), .rst(rst), .en(ALUEN), .out(wa)),
          B(.in(d2), .clk(clk), .rst(rst), .en(ALUEN), .out(DM)),
          ALUOUT(.in(wpc), .clk(clk), .rst(rst), .en(ALUOUTEN), .out(ALUreg));
regfile file(.RA1(instruction[19:15]), .RA2(instruction[24:20]), .WA(instruction[11:7]), .WD(wd), .clk(clk), .WE(WER), .D1(d1), .D2(d2), .DA(DA), .DP(DP));
assign wd = selr ? wmdr: ALUreg;


assign src1 = sel1 ? pc : wa;
mux6 mux(.I0(DM), .I1(sw), .I2(32'd4), .I3(i), .I4(j), .I5(b), .Y(src2), .sel(sel2));
assign i = {{20{instruction[31]}}, instruction[31:20]},
       sw = {{20{instruction[31]}}, instruction[31:25], instruction[11:7]},
       b = {{19{instruction[31]}}, instruction[31], instruction[7], instruction[30:25], instruction[11:8], 1'b0},
       j = {{11{instruction[31]}}, instruction[31], instruction[19:12], instruction[20], instruction[30:21], 1'b0};

ALU alu(.A(src1), .B(src2), .code(code), .bne(bne), .beq(beq), .Y(wpc));


endmodule
