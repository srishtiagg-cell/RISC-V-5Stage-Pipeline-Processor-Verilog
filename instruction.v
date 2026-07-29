module instruction(rst,A,RD);

  input rst;
  input [31:0] A;
  output [31:0] RD;

  reg [31:0] mem [1023:0];

  assign RD = (!rst) ? 32'h00000000 : mem[A[31:2]];

  integer i;

  initial begin
      for(i=0; i<1024; i=i+1)
          mem[i] = 32'h00000013;

      $readmemh("memfile.hex", mem);

      $display("==================================");
      $display("First instruction = %h", mem[0]);
      $display("Second instruction = %h", mem[1]);
      $display("Third instruction = %h", mem[2]);
      $display("==================================");
  end

  // ✅ Module level par hona chahiye
  always @(*) begin
      $display("IM: rst=%b A=%h Index=%0d RD=%h",
               rst,
               A,
               A[31:2],
               RD);
  end

endmodule