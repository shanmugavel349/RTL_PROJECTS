module ripple_carry(
       input [3:0] ain,
       input [3:0] bin,
       input cin,
       output [3:0] sum,
       output cout);
wire c1,c2,c3;

    adder1bit dut1(ain[0],bin[0],cin,sum[0],c1);
    adder1bit dut2(ain[1],bin[1],c1,sum[1],c2);
    adder1bit dut3(ain[2],bin[2],c2,sum[2],c3);
    adder1bit dut4(ain[3],bin[3],c3,sum[3],cout);

    endmodule
    
