module tb_dflipflop;

reg d_in,clk;
wire q,q_bar;

d_flipflop dut(d_in,clk,q,q_bar);

initial begin 
   clk = 0;
   forever #5 clk = ~clk;
   end

   initial begin 
       $dumpfile("dflipflop.vcd");
       $dumpvars(0,tb_dflipflop);
       
    d_in  = 1'b0;
#4  d_in = 1'b0;
#8  d_in = 1'b1;
#16 d_in = 1'b0;
#23 d_in = 1'b1;

$finish;
end 
 initial begin 

  $monitor("time = %0t | d_in = %b | q = %b | q_bar = %b",$time,d_in,q,q_bar);
  end
  endmodule


