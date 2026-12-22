module tb_top;

reg din;
reg [1:0] s;
wire [3:0] y;

top dut(
    .din(din),
    .s(s),
    .y(y)
);

initial begin
    $dumpfile("demux_1x4.vcd");
    $dumpvars(0, tb_top);

    
    din = 1'b1;

    s = 2'b00; #10;
    s = 2'b01; #10;
    s = 2'b10; #10;
    s = 2'b11; #10;

    din = 1'b0;

    s = 2'b00; #10;
    s = 2'b01; #10;
    s = 2'b10; #10;
    s = 2'b11; #10;

    $finish;
end

initial begin
    $monitor("Time=%0t | din=%b | s=%b | y=%b",
             $time, din, s, y);
end

endmodule
