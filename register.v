module register(

input clk,
input rst,

input RegWrite,

input [4:0] A1,
input [4:0] A2,

input [4:0] A3,

input [31:0] WD3,

output [31:0] RD1,
output [31:0] RD2

);


reg [31:0] Register [0:31];

integer i;


always @(posedge clk or negedge rst)
begin

    if(!rst)
    begin

        for(i=0;i<32;i=i+1)
        begin
            Register[i] <= 32'd0;
        end

    end


    else
    begin

        if(RegWrite && (A3 != 0))
        begin
            Register[A3] <= WD3;
        end

    end

end



assign RD1 = (A1==0)?32'd0:Register[A1];

assign RD2 = (A2==0)?32'd0:Register[A2];


endmodule