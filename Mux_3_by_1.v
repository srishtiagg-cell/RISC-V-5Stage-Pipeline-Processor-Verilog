module Mux_3_by_1(
input [31:0] a,
input [31:0] b,
input [31:0] c,
input [1:0] s,
output reg [31:0] d
);

always @(*)
begin

case(s)

2'b00: d = a;

2'b01: d = b;

2'b10: d = c;

default: d = 32'b0;

endcase

end

endmodule