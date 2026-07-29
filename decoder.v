module ALU_Decoder(
input [1:0] ALUOp,
input [2:0] funct3,
input [6:0] funct7,
input [6:0] op,
output [2:0] ALUControl
);


assign ALUControl =
(ALUOp==2'b00) ? 3'b000 :      // ADD lw/sw

(ALUOp==2'b01) ? 3'b001 :      // SUB branch

(ALUOp==2'b10 && funct3==3'b000 && funct7[5]==0)
? 3'b000 :                     // ADD

(ALUOp==2'b10 && funct3==3'b000 && funct7[5]==1)
? 3'b001 :                     // SUB

(ALUOp==2'b10 && funct3==3'b111)
? 3'b010 :                     // AND

(ALUOp==2'b10 && funct3==3'b110)
? 3'b011 :                     // OR

(ALUOp==2'b10 && funct3==3'b010)
? 3'b101 :                     // SLT

3'b000;


endmodule