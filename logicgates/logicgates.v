module gates(
	input a,b,
        output and_out,or_out,nand_out,nor_out,xor_out,xnor_out,not_out);

   and a1(and_out,a,b);
   or a2(or_out,a,b);
   nand a3(nand_out,a,b);
   nor a4(nor_out,a,b);
   xor a5(xor_out,a,b);
   xnor a6(xnor_out,a,b);
   not a7(not_out,a);
 
endmodule
