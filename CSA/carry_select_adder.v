module csa(
       input  [3:0] ain,
       input  [3:0] bin,
       input        cin,
       output [3:0] sum,
       output       cout
       );

wire [3:0] sum0,sum1;
wire cout0,cout1;

ripple_carry dut1 (
    ain,
    bin,
    1'b0,
    sum0,
    cout0
);

ripple_carry dut2 (
    ain,
    bin,
    1'b1,
    sum1,
    cout1
);

mux2X1 dut3 (
    sum0[0],
    sum1[0],
    cin,
    sum[0]
);

mux2X1 dut4 (
    sum0[1],
    sum1[1],
    cin,
    sum[1]
);

mux2X1 dut5 (
    sum0[2],
    sum1[2],
    cin,
    sum[2]
);

mux2X1 dut6 (
    sum0[3],
    sum1[3],
    cin,
    sum[3]
);

mux2X1 dut7 (
    cout0,
    cout1,
    cin,
    cout
);

endmodule
        
