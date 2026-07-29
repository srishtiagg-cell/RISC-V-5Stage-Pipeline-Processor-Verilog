module fetchcycle(

    input clk,
    input rst,

    input PCSrcE,
    input [31:0] PCTargetE,

    // Hazard Unit Signals
    input StallF,
    input StallD,
    input FlushD,

    output [31:0] InstrD,
    output [31:0] PCD,
    output [31:0] PCPlus4D

);

//=====================
// Internal Wires
//=====================

wire [31:0] PCF;
wire [31:0] PCNextF;
wire [31:0] PCPlus4F;
wire [31:0] InstrF;

//=====================
// Pipeline Registers


reg [31:0] InstrF_reg;
reg [31:0] PCF_reg;
reg [31:0] PCPlus4F_reg;


//=====================
// Next PC MUX
//=====================

mux PC_MUX(

.a(PCPlus4F),
.b(PCTargetE),
.s(PCSrcE),
.c(PCNextF)

);


//=====================
// Program Counter
//=====================

PC_Module PC(

.clk(clk),
.rst(rst),
.PC_Next(PCNextF),
.PC(PCF)

);


//=====================
// Instruction Memory
//=====================

instruction IM(

.rst(rst),
.A(PCF),
.RD(InstrF)

);


//=====================
// PC + 4
//=====================

PC_Adder PC_Add(

.a(PCF),
.b(32'd4),
.c(PCPlus4F)

);


//=====================
// IF/ID Pipeline Register
//=====================

always @(posedge clk or negedge rst)
begin

    if(!rst)
    begin
        InstrF_reg   <= 32'b0;
        PCF_reg      <= 32'b0;
        PCPlus4F_reg <= 32'b0;
    end

    else if(FlushD)
    begin
        InstrF_reg   <= 32'b0;
        PCF_reg      <= 32'b0;
        PCPlus4F_reg <= 32'b0;
    end

    else if(!StallD)
    begin
        InstrF_reg   <= InstrF;
        PCF_reg      <= PCF;
        PCPlus4F_reg <= PCPlus4F;
    end

    // StallD = 1 hone par koi assignment nahi hogi,
    // isliye register apni purani value hold karega.

end
//=====================
// Outputs
//=====================

assign InstrD=InstrF_reg;
assign PCD=PCF_reg;
assign PCPlus4D=PCPlus4F_reg;

endmodule