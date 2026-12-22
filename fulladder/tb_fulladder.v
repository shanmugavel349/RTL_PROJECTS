module tb_fulladder;
reg input_1,input_2,input_3;
wire sum,carry;

full_adder dut(
	.input_1(input_1),
        .input_2(input_2),
	.input_3(input_3),
	.sum(sum),
	.carry(carry)
);

initial begin
	$dumpfile("fulladder.vcd");
	$dumpvars(0,tb_fulladder);
	    $display("Time\tA\tB\tC\tSUM\tCARRY");
            $monitor("%0t\t%b\t%b\t%b\t%b\t%b",
             $time, input_1, input_2,input_3,sum, carry);

	input_1 = 1'b0;input_2 = 1'b0;input_3 = 1'b0;#10;
	input_1 = 1'b0;input_2 = 1'b0;input_3 = 1'b1;#10;
	input_1 = 1'b0;input_2 = 1'b1;input_3 = 1'b0;#10;
	input_1 = 1'b0;input_2 = 1'b1;input_3 = 1'b1;#10;
	input_1 = 1'b1;input_2 = 1'b0;input_3 = 1'b0;#10;
	input_1 = 1'b1;input_2 = 1'b0;input_3 = 1'b1;#10;
	input_1 = 1'b1;input_2 = 1'b1;input_3 = 1'b0;#10;
	input_1 = 1'b1;input_2 = 1'b1;input_3 = 1'b1;#10;



end
	endmodule
