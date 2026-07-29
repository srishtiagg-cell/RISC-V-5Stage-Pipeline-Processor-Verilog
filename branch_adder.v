module branch_adder(
    input [31:0] PC,
    input [31:0] Imm_Ext,
    output [31:0] Branch_Address
);

assign Branch_Address = PC + Imm_Ext;

endmodule