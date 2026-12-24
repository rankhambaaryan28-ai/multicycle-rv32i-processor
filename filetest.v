`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/15/2026 11:31:34 AM
// Design Name: 
// Module Name: filetest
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


module filetest(

    );
reg clk, WE;
reg [4:0] R1, R2, WA;
reg [31:0] Wd;
wire [31:0] D1, D2;
regfile DUT(R1, R2, WA, Wd, clk, WE, D1, D2);

initial begin
clk = 0;
forever #5 clk = ~clk;
end    

initial begin
WE = 1;
WA = 5'd11;
R1 = 5'd11;
R2 = 5'd10;
Wd = 32'd120;
#10 WA = 5'd10;
Wd = 32'd11;
#10 WA = 5'd0;
Wd = 32'd9;
R1 = 5'd0;
#10 $finish;
end
endmodule
