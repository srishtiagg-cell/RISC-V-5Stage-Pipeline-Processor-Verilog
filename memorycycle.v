module memorycycle(

input clk,
input rst,

input RegWriteM,
input MemWriteM,
input ResultSrcM,

input [4:0] RD_M,

input [31:0] PCPlus4M,
input [31:0] WriteDataM,
input [31:0] ALU_ResultM,


output RegWriteW,
output ResultSrcW,

output [4:0] RD_W,

output [31:0] PCPlus4W,
output [31:0] ALU_ResultW,
output [31:0] ReadDataW

);


// Data Memory output

wire [31:0] ReadDataM;



// Data Memory

data DM(

.clk(clk),

.rst(rst),

.WE(MemWriteM),

.A(ALU_ResultM),

.WD(WriteDataM),

.RD(ReadDataM)

);



// MEM/WB Pipeline Registers

reg RegWriteM_r;
reg ResultSrcM_r;

reg [4:0] RD_M_r;

reg [31:0] PCPlus4M_r;
reg [31:0] ALU_ResultM_r;
reg [31:0] ReadDataM_r;



always @(posedge clk or negedge rst)

begin

    if(!rst)

    begin

        RegWriteM_r <= 1'b0;
        ResultSrcM_r <= 1'b0;

        RD_M_r <= 5'd0;

        PCPlus4M_r <= 32'd0;

        ALU_ResultM_r <= 32'd0;

        ReadDataM_r <= 32'd0;

    end


    else

    begin

        RegWriteM_r <= RegWriteM;

        ResultSrcM_r <= ResultSrcM;


        RD_M_r <= RD_M;


        PCPlus4M_r <= PCPlus4M;

        ALU_ResultM_r <= ALU_ResultM;

        ReadDataM_r <= ReadDataM;

    end

end



// Outputs to Writeback stage

assign RegWriteW = RegWriteM_r;

assign ResultSrcW = ResultSrcM_r;


assign RD_W = RD_M_r;


assign PCPlus4W = PCPlus4M_r;


assign ALU_ResultW = ALU_ResultM_r;


assign ReadDataW = ReadDataM_r;



// Debug

always @(*)
begin

$display("MEMORY: ALU_Result=%h ReadData=%h",
ALU_ResultM,
ReadDataM);

end


endmodule