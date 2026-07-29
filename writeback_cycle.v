module writeback_cycle(

input clk,

input rst,


input ResultSrcW,


input [31:0] PCPlus4W,

input [31:0] ALU_ResultW,

input [31:0] ReadDataW,


output [31:0] ResultW

);


// Result MUX

mux result_mux(

.a(ALU_ResultW),

.b(ReadDataW),

.s(ResultSrcW),

.c(ResultW)

);



// Debug

always @(*)

begin

$display("WRITEBACK: ALU=%h MEM=%h Result=%h",
ALU_ResultW,
ReadDataW,
ResultW);

end


endmodule