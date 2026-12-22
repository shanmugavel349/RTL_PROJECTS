module tb_dlatch;

reg d,en;
wire q,q_bar;

d_latch dut1(
    .d(d),
    .en(en),
    .q(q),
    .q_bar(q_bar));

initial begin 
      $dumpfile("dlatch.vcd");
      $dumpvars(0,tb_dlatch);
     
      en = 1'b1;d = 1'b0;
      #10;
      en = 1'b0;d = 1'b1;
      #10;
      en = 1'b1;d = 1'b0;
      #10;
      en = 1'b0;d = 1'b0;
       
       $finish;

    end
initial begin

$monitor("time = %0t | d = %b | en = %b | q = %b | q_bar = %b",$time,d,en,q,q_bar);

end

endmodule 
