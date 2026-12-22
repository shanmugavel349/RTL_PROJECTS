module tb_alu;
reg [3:0] ain;
reg [3:0] bin;
reg en;
reg [2:0] opcode;
wire [4:0] result;

integer k,i,j;
alu4bit dut(
    .ain(ain),
    .bin(bin),
    .en(en),
    .opcode(opcode),
    .result(result)
    );
 initial begin

  $dumpfile("alu.vcd");
  $dumpvars(0,tb_alu);

  en = 1;
  for(k = 0;k < 8;k = k + 1)begin   
    for(i = 0;i < 16;i = i + 1)begin
      for(j = 0;j < 16;j = j + 1)begin
          opcode = k;
          ain = i;
          bin = j;

#10;

end
end
end
$finish;
end
initial begin
    $monitor("Time=%0t A=%d B=%d OPCODE=%b RESULT=%d",
              $time, ain, bin,opcode,result);
end
endmodule


