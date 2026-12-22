module adder1bit(
         input ain,
         input bin,
         input cin,
         output sum,
         output cout);

assign sum = ain ^ bin ^ cin;
assign cout = (ain & bin) | (cin &(ain ^ bin));

endmodule
