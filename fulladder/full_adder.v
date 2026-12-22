module full_adder(
	input input_1,input_2,input_3,
	output sum,carry);
 
assign sum = input_1 ^ input_2 ^ input_3;
assign carry = ((input_1 & input_2) | (input_3 & (input_1 ^ input_2)));


endmodule
