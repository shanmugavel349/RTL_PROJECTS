module multiplier(
        input [1:0] ain,
        input [1:0] bin,
        output [3:0] out
        );


wire p1,p2,p3,p4,c1,c2;

assign p1 = ain[0] & bin[0];
assign p2 = ain[0] & bin[1];
assign p3 = ain[1] & bin[0];
assign p4 = ain[1] & bin[1];

assign out[0] = p1;
assign out[1] = p2 ^ p3;
assign c1 = p2 & p3;
assign out[2] = p4 ^ c1;;
assign c2 = p4 & c1;
assign out[3] = c2;

endmodule
