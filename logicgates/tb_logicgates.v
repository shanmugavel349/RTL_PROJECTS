module tb_gates;
     reg a,b;
     wire and_out,or_out,nand_out,nor_out,xor_out,xnor_out,not_out;
  
     gates dut(
	     .a(a),
	     .b(b),
	     .and_out(and_out),
	     .or_out(or_out),
	     .nand_out(nand_out),
	     .nor_out(nor_out),
	     .xor_out(xor_out),
	     .xnor_out(xnor_out),
	     .not_out(not_out)
     );

     initial begin

	     $dumpfile("gates.vcd");
	     $dumpvars(0,tb_gates);

	     a = 1'b0;b = 1'b0;#10;
	     a = 1'b0;b = 1'b1;#10;
	     a = 1'b1;b = 1'b0;#10;
	     a = 1'b1;b = 1'b1;#10;

	     

	   
	     $finish;
     end
 endmodule




