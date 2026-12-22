module tb_csa;

reg [3:0] ain;
reg [3:0] bin;
reg cin;

wire [3:0] sum;
wire cout;

csa dut (
    .ain(ain),
    .bin(bin),
    .cin(cin),
    .sum(sum),
    .cout(cout)
);
initial begin

    $dumpfile("csa.vcd");
    $dumpvars(0, tb_csa);

    ain = 4'd0;  bin = 4'd0;  cin = 1'b0; #10;
    ain = 4'd0;  bin = 4'd0;  cin = 1'b1; #10;
    ain = 4'd3;  bin = 4'd5;  cin = 1'b0; #10;
    ain = 4'd3;  bin = 4'd5;  cin = 1'b1; #10;
    ain = 4'd7;  bin = 4'd8;  cin = 1'b0; #10;
    ain = 4'd7;  bin = 4'd8;  cin = 1'b1; #10;
    ain = 4'd15; bin = 4'd15; cin = 1'b0; #10;
    ain = 4'd15; bin = 4'd15; cin = 1'b1; #10;

    $finish;

end

initial begin
    $monitor("Time=%0t | A=%d | B=%d | Cin=%b | Sum=%d | Cout=%b",
             $time, ain, bin, cin, sum, cout);
end

endmodule

