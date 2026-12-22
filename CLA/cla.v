module cla(
      input [3:0] ain,
      input [3:0] bin,
      input cin,
      output reg [3:0] sum,
      output reg  cout);

reg [3:0] p;
reg [3:0] g;
reg c0,c1,c2,c3,c4;

always@ (*)  begin 
          
       p = ain ^ bin;
       g = ain & bin;
       c0 = cin;
       c1 = g[0] | (p[0] &c0);
       c2 = g[1] | (p[1] & g[0]) | (p[1] & p[0] & c0);
       c3 = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) | (p[1] & p[2] & p[0] & c0);
       c4 = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) |(p[3] & p[2] & p[1] & g[0]) | (p[3] & p[2] & p[1] & p[0] & c0);
       sum[0] = p[0] ^ c0;
       sum[1] = p[1] ^ c1;
       sum[2] = p[2] ^ c2;
       sum[3] = p[3] ^ c3;
       cout = c4;
       

end
endmodule
