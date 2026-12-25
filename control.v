`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/24/2026 03:22:52 PM
// Design Name: 
// Module Name: control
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


module control(
input clk, rst, bne, beq, 
input [31:0] instruction,
output reg WEM, WER, PCEN, IREN, MDREN, ALUEN, ALUOUTEN,
output reg selm, selr, sel1,
output reg [2:0] sel2, code
);

reg [4:0] PS, NS;
localparam S0 = 5'd0,
           S1 = 5'd1,
           S2 = 5'd2,
           S3 = 5'd3,
           S4 = 5'd4,
           S5 = 5'd5,
           S6 = 5'd6,
           S7 = 5'd7,
           S8 = 5'd8,
           S9 = 5'd9,
           S10 = 5'd10,
           S11 = 5'd11,
           S12 = 5'd12,
           S13 = 5'd13,
           S14 = 5'd14,
           S15 = 5'd15,
           S16 = 5'd16,
           S17 = 5'd17,
           S18 = 5'd18;
           
           
localparam ADD = 3'b000, SUB = 3'b001, AND = 3'b010, OR = 3'b011, XOR = 3'b100, SLT = 3'b101, SLTU = 3'b110;
localparam R = 7'b0110011, I = 7'b0010011, SW = 7'b0100011, B = 7'b1100011, JAL = 7'b1101111;
wire [6:0] opcode;
wire [6:0] funct7;
wire [2:0] funct3;
assign opcode = instruction[6:0],
       funct7 =  instruction[31:25],
       funct3 =  instruction[14:12];
wire valid_r, valid_i, valid_lw, valid_sw, valid_b, valid_jal;
       wire instr_valid;
       
       assign valid_r = (opcode == R) &&
           ((funct3 == 3'b000 && (funct7 == 7'b0000000 || funct7 == 7'b0100000)) ||
            (funct3 == 3'b111 && funct7 == 7'b0000000) ||
            (funct3 == 3'b110 && funct7 == 7'b0000000) ||
            (funct3 == 3'b100 && funct7 == 7'b0000000) ||
            (funct3 == 3'b010 && funct7 == 7'b0000000) ||
            (funct3 == 3'b011 && funct7 == 7'b0000000));
       
       assign valid_i = (opcode == I) &&
           (funct3 == 3'b000 ||
            funct3 == 3'b010 ||
            funct3 == 3'b100 ||
            funct3 == 3'b110 ||
            funct3 == 3'b111);
       
       assign valid_lw  = (opcode == 7'b0000011) && (funct3 == 3'b010);
       assign valid_sw  = (opcode == SW) && (funct3 == 3'b010);
       assign valid_b   = (opcode == B) && (funct3 == 3'b000 || funct3 == 3'b001);
       assign valid_jal = (opcode == JAL);
       
       assign instr_valid = valid_r || valid_i || valid_lw ||
                            valid_sw || valid_b || valid_jal;       

always @(posedge clk)begin
    if(rst) PS <= S0;
    else PS <= NS;
end

//op & NS
always @(*)begin
WEM = 0;
WER = 0;
PCEN = 0;
IREN = 0;
MDREN = 0;
ALUEN = 0;
ALUOUTEN = 0;
selm = 0;
selr = 0;
sel1 = 0;
sel2 = 3'd0;
code = 3'd0;
NS = S0;

case(PS)
    S0 : begin
            NS = S1;
         end
    S1 : begin
            NS = S2;
            IREN = 1;
         end
    S2 : begin
             ALUEN = 1;
         
             if (!instr_valid) begin
                 NS = S18;
             end
             else if (valid_r) begin
                 NS = S3;
             end
             else if (valid_i) begin
                 NS = S5;
             end
             else if (valid_lw) begin
                 NS = S6;
             end
             else if (valid_sw) begin
                 NS = S10;
             end
             else if (opcode == B && funct3 == 3'b001) begin
                 NS = S12;
             end
             else if (opcode == B && funct3 == 3'b000) begin
                 NS = S15;
             end
             else if (valid_jal) begin
                 NS = S16;
             end
         end  
     S3 : begin
            
             if(funct3 == 3'd0 && funct7 == 6'd0)begin//ADD
             NS = S4;
                code = ADD;
                sel2 = 3'd0;
                ALUOUTEN = 1;
             end
             else if(funct3 == 3'd0 && funct7 == 7'd32)begin//sub
             NS = S4;
                code = SUB;
                sel2 = 3'd0;
                ALUOUTEN = 1;
             end
              else if(funct3 == 3'd7 && funct7 == 7'd0)begin//and
              NS = S4;
                 code = AND;
                 sel2 = 3'd0;
                 ALUOUTEN = 1;
              end
              else if(funct3 == 3'd6 && funct7 == 7'd0)begin//OR
              NS = S4;
                 code = OR;
                 sel2 = 3'd0;
                 ALUOUTEN = 1;
               end
               else if(funct3 == 3'd4 && funct7 == 7'd0)begin//XOR
               NS = S4;
                 code = XOR;
                 sel2 = 3'd0;
                 ALUOUTEN = 1;
                end
               else if(funct3 == 3'd2 && funct7 == 7'd0)begin//SLT
               NS = S4;
                  code = SLT;
                  sel2 = 3'd0;
                  ALUOUTEN = 1;
               end
               else if(funct3 == 3'd3 && funct7 == 7'd0)begin//SLTU
                   code = SLTU;
                   NS = S4;
                   sel2 = 3'd0;
                   ALUOUTEN = 1;
               end
               else NS = S18;
          end       
       S4 : begin
                NS = S0;
                WER = 1;
                sel1 = 1;
                sel2 = 3'd2;
                code = ADD;
                PCEN = 1;
            end
        S5 : begin
                
                if(funct3 == 3'd0)begin//addi
                NS = S4;
                    code = ADD;
                    sel2 = 3'd3;
                    ALUOUTEN = 1;
                end
               else if(funct3 == 3'd7)begin//andi
               NS = S4;
                    code = AND;
                    sel2 = 3'd3;
                    ALUOUTEN = 1;
                 end
               else if(funct3 == 3'd6)begin//ori
               NS = S4;
                    code = OR;
                    sel2 = 3'd3;
                    ALUOUTEN = 1;
                 end
               else if(funct3 == 3'd4)begin//xori
               NS = S4;
                    code = XOR;
                    sel2 = 3'd3;
                    ALUOUTEN = 1;
                 end          
               else if(funct3 == 3'd2)begin//SLTI
               NS = S4;
                    code = SLT;
                    sel2 = 3'd3;
                    ALUOUTEN = 1;
                 end  
              else NS = S18;
             end
         S6 : begin
                NS = S7;
                sel2 = 3'd3;
                code = ADD;
                ALUOUTEN = 1; 
              end
         S7 : begin
                NS = S8;
                selm = 1;
              end
          S8 : begin
                NS = S9;
                MDREN = 1;
               end
          S9 : begin
                NS = S0;
                selr = 1;
                WER = 1;
                sel1 = 1;
                sel2 = 3'd2;
                code = ADD;
                PCEN = 1;
               end
          S10 : begin
                    NS = S11;
                    code = ADD;
                    sel2 = 3'd1;
                    ALUOUTEN = 1;
                end
          S11 : begin
                    NS = S0;
                    WEM = 1;
                    selm = 1;
                    code = ADD;
                    sel2 = 3'd2;
                    PCEN = 1;
                    sel1 = 1;
                end          
          S12 : begin
                    if(bne) NS = S13;
                    else NS = S14;
                end      
          S13 : begin
                    NS = S0;
                    PCEN = 1;
                    sel1 = 1;
                    code = ADD;
                    sel2 = 3'd5;
                end
           S14 : begin
                    NS = S0;
                    sel1 = 1;
                    code = ADD;
                    sel2 = 3'd2;
                    PCEN = 1;
                 end
           S15 : begin
                    if(beq) NS = S13;
                    else NS = S14;
                 end
           S16 : begin
                    NS = S17;
                    sel1 = 1;
                    sel2 = 3'd2;
                    code = ADD;
                    ALUOUTEN = 1;
                 end
            S17 : begin
                    NS = S0;
                    sel1 = 1;
                    sel2 = 3'd4;
                    code = ADD;
                    PCEN = 1;
                    WER = 1;
                  end
                  
             S18 : begin NS = S18; end
             
             default : begin
                           WEM = 0;
                           NS = S0;
             WER = 0;
             PCEN = 0;
             IREN = 0;
             MDREN = 0;
             ALUEN = 0;
             ALUOUTEN = 0;
             selm = 0;
             selr = 0;
             sel1 = 0;
             sel2 = 3'd0;
             code = 3'd0; 
                       end
                       
             
endcase


end

endmodule


