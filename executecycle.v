module executecycle(

input clk,
input rst,

input FlushE,

input RegWriteE,
input ALUSrcE,
input MemWriteE,
input ResultSrcE,
input BranchE,

input [2:0] ALUControlE,

input [31:0] RD1_E,
input [31:0] RD2_E,
input [31:0] Imm_Ext_E,

input [4:0] RD_E,

input [31:0] PCE,
input [31:0] PCPlus4E,

input [31:0] ResultW,
input [31:0] ALU_ResultM,

input [1:0] ForwardA_E,
input [1:0] ForwardB_E,


output PCSrcE,
output [31:0] PCTargetE,

output RegWriteM,
output MemWriteM,
output ResultSrcM,

output [4:0] RD_M,

output [31:0] PCPlus4M,
output [31:0] WriteDataM,
output [31:0] ALU_ResultM_Out

);


// ALU input signals

wire [31:0] Src_A;
wire [31:0] Src_B_Forward;
wire [31:0] Src_B;

wire [31:0] ALU_ResultE;
wire ZeroE;


// Pipeline registers

reg RegWriteE_r;
reg MemWriteE_r;
reg ResultSrcE_r;

reg [4:0] RD_E_r;

reg [31:0] PCPlus4E_r;
reg [31:0] RD2_E_r;
reg [31:0] ALU_ResultE_r;



// Forwarding MUX A

Mux_3_by_1 ForwardA_MUX(

.a(RD1_E),
.b(ResultW),
.c(ALU_ResultM),

.s(ForwardA_E),

.d(Src_A)

);



// Forwarding MUX B

Mux_3_by_1 ForwardB_MUX(

.a(RD2_E),
.b(ResultW),
.c(ALU_ResultM),

.s(ForwardB_E),

.d(Src_B_Forward)

);



// ALU source mux

mux ALU_Source_MUX(

.a(Src_B_Forward),
.b(Imm_Ext_E),

.s(ALUSrcE),

.c(Src_B)

);



// ALU

ALU ALU1(

.A(Src_A),

.B(Src_B),

.Result(ALU_ResultE),

.ALUControl(ALUControlE),

.OverFlow(),

.Carry(),

.Zero(ZeroE),

.Negative()

);



// Branch Target Address

branch_adder BA(

.PC(PCE),

.Imm_Ext(Imm_Ext_E),

.Branch_Address(PCTargetE)

);



// EX/MEM Pipeline Register

always @(posedge clk or negedge rst)

begin

    if(!rst)

    begin

        RegWriteE_r <= 1'b0;
        MemWriteE_r <= 1'b0;
        ResultSrcE_r <= 1'b0;

        RD_E_r <= 5'd0;

        PCPlus4E_r <= 32'd0;
        RD2_E_r <= 32'd0;
        ALU_ResultE_r <= 32'd0;

    end


    else if(FlushE)

    begin

        RegWriteE_r <= 1'b0;
        MemWriteE_r <= 1'b0;
        ResultSrcE_r <= 1'b0;

        RD_E_r <= 5'd0;

        PCPlus4E_r <= 32'd0;
        RD2_E_r <= 32'd0;
        ALU_ResultE_r <= 32'd0;

    end


    else

    begin

        RegWriteE_r <= RegWriteE;
        MemWriteE_r <= MemWriteE;
        ResultSrcE_r <= ResultSrcE;

        RD_E_r <= RD_E;

        PCPlus4E_r <= PCPlus4E;

        // store forwarded data
        RD2_E_r <= Src_B_Forward;

        ALU_ResultE_r <= ALU_ResultE;

    end

end



// Outputs to Memory stage

assign RegWriteM = RegWriteE_r;

assign MemWriteM = MemWriteE_r;

assign ResultSrcM = ResultSrcE_r;


assign RD_M = RD_E_r;


assign PCPlus4M = PCPlus4E_r;


assign WriteDataM = RD2_E_r;


assign ALU_ResultM = ALU_ResultE_r;



// Branch decision

assign PCSrcE = ZeroE & BranchE;



// Debug

always @(*)
begin

$display("EXECUTE: A=%h B=%h ALU_Result=%h ForwardA=%b ForwardB=%b",
Src_A,
Src_B,
ALU_ResultE,
ForwardA_E,
ForwardB_E);

end


endmodule