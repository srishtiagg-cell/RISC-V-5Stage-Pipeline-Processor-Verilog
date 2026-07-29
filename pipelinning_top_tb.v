`timescale 1ns/1ps

module Pipeline_top_tb;

reg clk;
reg rst;


Pipeline_top DUT(
    .clk(clk),
    .rst(rst)
);


always #5 clk = ~clk;


initial
begin

    $dumpfile("pipeline.vcd");
    $dumpvars(0, Pipeline_top_tb);

    clk = 0;
    rst = 0;


    #20;

    rst = 1;


    #200;


    $finish;

end


endmodule