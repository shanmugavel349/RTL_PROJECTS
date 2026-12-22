module paritygen(
input [3:0] a,
output reg parity
);

always@ (*) begin

parity = 0;
  
  parity = a[0] ^ a[1] ^ a[2] ^ a[3];

  end 
  endmodule 

      

