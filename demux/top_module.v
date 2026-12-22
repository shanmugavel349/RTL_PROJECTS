module top(
    input din,
    input [1:0] s,
    output [3:0] y
);

wire w0, w1;

demux_1X2 dut1(
    .din(din),
    .s(s[1]),
    .y({w1, w0})
);

demux_1X2 dut2(
    .din(w0),
    .s(s[0]),
    .y({y[1], y[0]})
);

demux_1X2 dut3(
    .din(w1),
    .s(s[0]),
    .y({y[3], y[2]})
);

endmodule
