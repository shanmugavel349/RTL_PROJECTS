module tb_halfadder;
reg input_1,input_2;
wire sum,carry;
 
half_adder dut(
	.input_1(input_1),
	.input_2(input_2),
	.sum(sum),
	.carry(carry)
);

initial begin

$dumpfile("half.vcd");
$dumpvars(0,tb_halfadder);

    $display("Time\tA\tB\tSUM\tCARRY");
    $monitor("%0t\t%b\t%b\t%b\t%b",
             $time, input_1, input_2, sum, carry);

	input_1=1'b0;input_2=1'b0;#10;
	input_1=1'b0;input_2=1'b1;#10;
	input_1=1'b1;input_2=1'b0;#10;
	input_1=1'b1;input_2=1'b1;#10;
	
	$finish;
end
	endmodule
	
	
