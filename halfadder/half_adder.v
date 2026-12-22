module half_adder(
	input input_1,input_2,
	output sum,carry);

xor x1(sum,input_1,input_2);
and a1(carry,input_1,input_2);


endmodule



