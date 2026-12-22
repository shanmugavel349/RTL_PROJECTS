module _8bit_adder(
	input [7:0] ain,
	input [7:0] bin,
	input cin,
	output [7:0] sum,
	output cout);

wire c1;

_4bit_adder dut1(
	.ain(ain[3:0]),
	.bin(bin[3:0]),
	.cin(cin),
	.sum(sum[3:0]),
	.cout(c1)
);

_4bit_adder dut2(
	.ain(ain[7:4]),
	.bin(bin[7:4]),
	.cin(c1),
	.sum(sum[7:4]),
	.cout(cout)
);
endmodule

         

