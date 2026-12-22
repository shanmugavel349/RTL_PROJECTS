module _4bit_adder(
	input [3:0] ain,
	input [3:0] bin,
	input cin,
	output [3:0] sum,
	output cout 
);

wire c1,c2,c3;
 
    _1bit_adder dut1(
	    .a(ain[0]),
            .b(bin[0]),
	    .cin(cin),
	    .sum(sum[0]),
	    .cout(c1)
    );

     
    _1bit_adder dut2(
	    .a(ain[1]),
            .b(bin[1]),
	    .cin(c1),
	    .sum(sum[1]),
	    .cout(c2)
    );
 
       
    _1bit_adder dut3(
	    .a(ain[2]),
            .b(bin[2]),
	    .cin(c2),
	    .sum(sum[2]),
	    .cout(c3)
    );

     
    _1bit_adder dut4(
	    .a(ain[3]),
            .b(bin[3]),
	    .cin(c3),
	    .sum(sum[3]),
	    .cout(cout)
    );

    endmodule




    
            
