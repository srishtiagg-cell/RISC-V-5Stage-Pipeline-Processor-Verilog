module decodecycle(

    input clk,
    input rst,

    input StallD,
    input FlushE,

    input [31:0] InstrD,
    input [31:0] PCD,
    input [31:0] PCPlus4D,


    // Write Back Stage
    input RegWriteW,
    input [4:0] RDW,
    input [31:0] ResultW,


    // Execute Stage Outputs

    output RegWriteE,
    output ALUSrcE,
    output MemWriteE,
    output ResultSrcE,
    output BranchE,

    output [2:0] ALUControlE,

    output [31:0] RD1_E,
    output [31:0] RD2_E,
    output [31:0] Imm_Ext_E,

    output [4:0] RS1_E,
    output [4:0] RS2_E,
    output [4:0] RD_E,

    output [31:0] PCE,
    output [31:0] PCPlus4E,

    output [4:0] RS1_D,
    output [4:0] RS2_D

);



wire RegWriteD;
wire ALUSrcD;
wire MemWriteD;
wire ResultSrcD;
wire BranchD;

wire [1:0] ImmSrcD;
wire [2:0] ALUControlD;


wire [31:0] RD1_D;
wire [31:0] RD2_D;
wire [31:0] Imm_Ext_D;



// Register File Connections

wire [4:0] A1;
wire [4:0] A2;

wire [31:0] RD1;
wire [31:0] RD2;



assign A1 = InstrD[19:15];
assign A2 = InstrD[24:20];



// Pipeline Registers


reg RegWriteD_r;
reg ALUSrcD_r;
reg MemWriteD_r;
reg ResultSrcD_r;
reg BranchD_r;


reg [2:0] ALUControlD_r;


reg [31:0] RD1_D_r;
reg [31:0] RD2_D_r;
reg [31:0] Imm_Ext_D_r;


reg [4:0] RD_D_r;
reg [4:0] RS1_D_r;
reg [4:0] RS2_D_r;


reg [31:0] PCD_r;
reg [31:0] PCPlus4D_r;




// Control Unit


Control_Unit_Top CU(

    .Op(InstrD[6:0]),
    .funct3(InstrD[14:12]),
    .funct7(InstrD[31:25]),

    .RegWrite(RegWriteD),
    .ImmSrc(ImmSrcD),
    .ALUSrc(ALUSrcD),
    .MemWrite(MemWriteD),
    .ResultSrc(ResultSrcD),
    .Branch(BranchD),

    .ALUControl(ALUControlD)

);




// Register File


register RF(

    .clk(clk),
    .rst(rst),

    .RegWrite(RegWriteW),

    .A1(A1),
    .A2(A2),

    .A3(RDW),

    .WD3(ResultW),

    .RD1(RD1),
    .RD2(RD2)

);



// Immediate Generator


Sign_Extend SE(

    .In(InstrD),

    .ImmSrc(ImmSrcD),

    .Imm_Ext(Imm_Ext_D)

);



// Decode Pipeline Register


always @(posedge clk or negedge rst)

begin

    if(!rst)

    begin

        RegWriteD_r <= 0;
        ALUSrcD_r <= 0;
        MemWriteD_r <= 0;
        ResultSrcD_r <= 0;
        BranchD_r <= 0;

        ALUControlD_r <= 3'b000;


        RD1_D_r <= 32'd0;
        RD2_D_r <= 32'd0;

        Imm_Ext_D_r <= 32'd0;


        RD_D_r <= 5'd0;
        RS1_D_r <= 5'd0;
        RS2_D_r <= 5'd0;


        PCD_r <= 32'd0;
        PCPlus4D_r <= 32'd0;


    end


    else if(FlushE)

    begin

        RegWriteD_r <= 0;
        ALUSrcD_r <= 0;
        MemWriteD_r <= 0;
        ResultSrcD_r <= 0;
        BranchD_r <= 0;

        ALUControlD_r <= 3'b000;


        RD1_D_r <= 32'd0;
        RD2_D_r <= 32'd0;

        Imm_Ext_D_r <= 32'd0;


        RD_D_r <= 5'd0;
        RS1_D_r <= 5'd0;
        RS2_D_r <= 5'd0;


        PCD_r <= 32'd0;
        PCPlus4D_r <= 32'd0;


    end


    else if(!StallD)

    begin


        RegWriteD_r <= RegWriteD;
        ALUSrcD_r <= ALUSrcD;
        MemWriteD_r <= MemWriteD;
        ResultSrcD_r <= ResultSrcD;
        BranchD_r <= BranchD;


        ALUControlD_r <= ALUControlD;


        RD1_D_r <= RD1;
        RD2_D_r <= RD2;


        Imm_Ext_D_r <= Imm_Ext_D;



        RD_D_r <= InstrD[11:7];

        RS1_D_r <= InstrD[19:15];

        RS2_D_r <= InstrD[24:20];



        PCD_r <= PCD;

        PCPlus4D_r <= PCPlus4D;


    end

end




// Outputs


assign RegWriteE = RegWriteD_r;

assign ALUSrcE = ALUSrcD_r;

assign MemWriteE = MemWriteD_r;

assign ResultSrcE = ResultSrcD_r;

assign BranchE = BranchD_r;



assign ALUControlE = ALUControlD_r;



assign RD1_E = RD1_D_r;

assign RD2_E = RD2_D_r;

assign Imm_Ext_E = Imm_Ext_D_r;



assign RD_E = RD_D_r;

assign RS1_E = RS1_D_r;

assign RS2_E = RS2_D_r;



assign PCE = PCD_r;

assign PCPlus4E = PCPlus4D_r;



assign RS1_D = InstrD[19:15];

assign RS2_D = InstrD[24:20];





// Debug

always @(posedge clk)
begin

$display("WB INPUT: RegWrite=%b RD=%d DATA=%h",
RegWriteW,
RDW,
ResultW);

end


endmodule
