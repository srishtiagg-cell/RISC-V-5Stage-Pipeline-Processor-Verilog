module Pipeline_top(

    input clk,
    input rst

);
wire PCSrcE;

wire RegWriteE;
wire ALUSrcE;
wire MemWriteE;
wire ResultSrcE;
wire BranchE;


wire RegWriteM;
wire MemWriteM;
wire ResultSrcM;


wire RegWriteW;
wire ResultSrcW;

wire [2:0] ALUControlE;


wire [4:0] RD_E;
wire [4:0] RD_M;
wire [4:0] RD_W;


wire [31:0] InstrD;
wire [31:0] PCD;
wire [31:0] PCPlus4D;


wire [31:0] RD1_E;
wire [31:0] RD2_E;
wire [31:0] Imm_Ext_E;


wire [31:0] PCE;
wire [31:0] PCPlus4E;

wire [31:0] PCTargetE;


wire [31:0] PCPlus4M;
wire [31:0] WriteDataM;
wire [31:0] ALU_ResultM;



wire [31:0] PCPlus4W;
wire [31:0] ALU_ResultW;
wire [31:0] ReadDataW;

wire [31:0] ResultW;


wire [4:0] RS1_E;
wire [4:0] RS2_E;

wire [4:0] RS1_D;
wire [4:0] RS2_D;


wire [1:0] ForwardAE;
wire [1:0] ForwardBE;


wire StallF;
wire StallD;
wire FlushD;
wire FlushE;
fetchcycle Fetch(

    .clk(clk),
    .rst(rst),

    .PCSrcE(PCSrcE),
    .PCTargetE(PCTargetE),

    .StallF(StallF),
    .StallD(StallD),
    .FlushD(FlushD),

    .InstrD(InstrD),
    .PCD(PCD),
    .PCPlus4D(PCPlus4D)

);
decodecycle Decode(

    .clk(clk),
    .rst(rst),

    .StallD(StallD),
    .FlushE(FlushE),

    .InstrD(InstrD),
    .PCD(PCD),
    .PCPlus4D(PCPlus4D),


    .RegWriteW(RegWriteW),
    .RDW(RD_W),
    .ResultW(ResultW),


    .RegWriteE(RegWriteE),
    .ALUSrcE(ALUSrcE),
    .MemWriteE(MemWriteE),
    .ResultSrcE(ResultSrcE),
    .BranchE(BranchE),


    .ALUControlE(ALUControlE),


    .RD1_E(RD1_E),
    .RD2_E(RD2_E),
    .Imm_Ext_E(Imm_Ext_E),


    .RS1_E(RS1_E),
    .RS2_E(RS2_E),
    .RD_E(RD_E),


    .PCE(PCE),
    .PCPlus4E(PCPlus4E),


    .RS1_D(RS1_D),
    .RS2_D(RS2_D)

);
executecycle Execute(

    .clk(clk),
    .rst(rst),


    .RegWriteE(RegWriteE),
    .ALUSrcE(ALUSrcE),
    .MemWriteE(MemWriteE),
    .ResultSrcE(ResultSrcE),
    .BranchE(BranchE),


    .ALUControlE(ALUControlE),


    .RD1_E(RD1_E),
    .RD2_E(RD2_E),
    .Imm_Ext_E(Imm_Ext_E),


    .RD_E(RD_E),


    .PCE(PCE),
    .PCPlus4E(PCPlus4E),


    .PCSrcE(PCSrcE),
    .PCTargetE(PCTargetE),


    // EX/MEM outputs

    .RegWriteM(RegWriteM),
    .MemWriteM(MemWriteM),
    .ResultSrcM(ResultSrcM),

    .RD_M(RD_M),

    .PCPlus4M(PCPlus4M),

    .WriteDataM(WriteDataM),

    .ALU_ResultM(ALU_ResultM),


    // Forwarding

    .ResultW(ResultW),

    .ForwardA_E(ForwardAE),
    .ForwardB_E(ForwardBE)

);
memorycycle Memory(

    .clk(clk),
    .rst(rst),


    .RegWriteM(RegWriteM),
    .MemWriteM(MemWriteM),
    .ResultSrcM(ResultSrcM),


    .RD_M(RD_M),


    .PCPlus4M(PCPlus4M),

    .WriteDataM(WriteDataM),

    .ALU_ResultM(ALU_ResultM),



    // MEM/WB outputs

    .RegWriteW(RegWriteW),

    .ResultSrcW(ResultSrcW),


    .RD_W(RD_W),


    .PCPlus4W(PCPlus4W),


    .ALU_ResultW(ALU_ResultW),

    .ReadDataW(ReadDataW)

);
writeback_cycle WriteBack(

    .clk(clk),
    .rst(rst),


    .ResultSrcW(ResultSrcW),


    .PCPlus4W(PCPlus4W),

    .ALU_ResultW(ALU_ResultW),

    .ReadDataW(ReadDataW),


    .ResultW(ResultW)

);
hazard Hazard(

    .rst(rst),


    .RegWriteM(RegWriteM),

    .RegWriteW(RegWriteW),


    .ResultSrcE(ResultSrcE),


    .RD_E(RD_E),

    .RD_M(RD_M),

    .RD_W(RD_W),


    .RS1_D(RS1_D),

    .RS2_D(RS2_D),


    .RS1_E(RS1_E),

    .RS2_E(RS2_E),


    .ForwardAE(ForwardAE),

    .ForwardBE(ForwardBE),


    .StallF(StallF),

    .StallD(StallD),

    .FlushE(FlushE)

);


endmodule