module tb_4bitcomparator;

reg [3:0] a;
reg [3:0] b;
wire A_greaterthan_B,A_lessthan_B,A_equal_B;

  comparator dut(
          .a(a),
          .b(b),
          .A_equal_B(A_equal_B),
          .A_lessthan_B(A_lessthan_B),
          .A_greaterthan_B(A_greaterthan_B)
            );

initial begin
     $dumpfile("comp.vcd");
     $dumpvars(0,tb_4bitcomparator);

   a = 4'b0000 ; b = 4'b0000 ; #10;
   a = 4'b0001 ; b = 4'b0001 ; #10;
   a = 4'b0010 ; b = 4'b0010 ; #10;
   a = 4'b0100 ; b = 4'b0100 ; #10;
   a = 4'b1000 ; b = 4'b1010 ; #10;
   a = 4'b1001 ; b = 4'b1010 ; #10;
   a = 4'b1101 ; b = 4'b1001 ; #10;
   a = 4'b1110 ; b = 4'b1010 ; #10;
  
   $finish;

   end
    
     always @(A_greaterthan_B or A_lessthan_B or A_equal_B) begin
         
    if (A_greaterthan_B)
        $display("A is Greater than B");

    else if (A_lessthan_B)
        $display("A is Less than B");

    else
        $display("A is Equal to B");

end

endmodule

     
