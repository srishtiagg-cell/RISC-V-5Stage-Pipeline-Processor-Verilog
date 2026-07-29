module hazard(

    input rst,

    input RegWriteM,
    input RegWriteW,

    input ResultSrcE,

    input [4:0] RD_E,
    input [4:0] RD_M,
    input [4:0] RD_W,

    input [4:0] RS1_D,
    input [4:0] RS2_D,

    input [4:0] RS1_E,
    input [4:0] RS2_E,

    output [1:0] ForwardAE,
    output [1:0] ForwardBE,

    output StallF,
    output StallD,
    output FlushE

);

wire lwStall;

assign ForwardAE =
(!rst) ? 2'b00 :
(RegWriteM && (RD_M != 0) && (RD_M == RS1_E)) ? 2'b10 :
(RegWriteW && (RD_W != 0) && (RD_W == RS1_E)) ? 2'b01 :
2'b00;

assign ForwardBE =
(!rst) ? 2'b00 :
(RegWriteM && (RD_M != 0) && (RD_M == RS2_E)) ? 2'b10 :
(RegWriteW && (RD_W != 0) && (RD_W == RS2_E)) ? 2'b01 :
2'b00;

assign lwStall =
ResultSrcE &&
((RD_E == RS1_D) || (RD_E == RS2_D));

assign StallF = lwStall;
assign StallD = lwStall;
assign FlushE = lwStall;

endmodule