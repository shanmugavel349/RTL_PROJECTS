module tb_top;

reg [7:0] ain;
reg [7:0] bin;
reg cin;
wire [7:0] sum;
wire cout;

  _8bit_adder dut(
	  .ain(ain),
	  .bin(bin),
	  .cin(cin),
	  .sum(sum),
	  .cout(cout)
  );

  initial begin
	  $dumpfile("8bitadder.vcd");
	  $dumpvars(0,tb_top);
   
	   
         ain = 8'b00000000; bin = 8'b00000000; cin = 0;#10;
	 ain = 8'b00000001; bin = 8'b00000001; cin = 0;#10;
	 ain = 8'b00000010; bin = 8'b00000010; cin = 0;#10;
	 ain = 8'b00000100; bin = 8'b00000100; cin = 0;#10;
	 ain = 8'b00001000; bin = 8'b00001000; cin = 0;#10;
	 ain = 8'b00001000; bin = 8'b10001000; cin = 1;#10;
	 ain = 8'b00101000; bin = 8'b11001000; cin = 1;#10;
	 ain = 8'b00101000; bin = 8'b01001000; cin = 1;#10;
	 ain = 8'b01001000; bin = 8'b00101000; cin = 1;#10;
	 ain = 8'b10001000; bin = 8'b00101000; cin = 1;#10;
	 $finish;

 end 

 initial begin 

	 $monitor("A=%d B=%d Cin=%b | Sum=%d Cout=%b", ain, bin, cin, sum, cout);

 end

 endmodule



