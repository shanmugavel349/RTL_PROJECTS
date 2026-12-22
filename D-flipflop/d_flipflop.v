module d_flipflop(
   input d_in,clk,
   output reg q,q_bar);

    always@ (posedge clk)
       begin 

       {q , q_bar} <= {d_in , ~d_in};

       end
       endmodule 
       
