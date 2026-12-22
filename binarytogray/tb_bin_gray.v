module tb_binary_to_gray;
reg  [3:0] bin;
wire [3:0] gray;

binary_to_gray dut (
    .bin(bin),
    .gray(gray)
);

initial begin
    $dumpfile("binary_to_gray.vcd");
    $dumpvars(0, tb_binary_to_gray);

    bin = 4'b0000; #10;
    bin = 4'b0001; #10;
    bin = 4'b0010; #10;
    bin = 4'b0011; #10;
    bin = 4'b0100; #10;
    bin = 4'b0101; #10;
    bin = 4'b0110; #10;
    bin = 4'b0111; #10;
    bin = 4'b1000; #10;
    bin = 4'b1001; #10;
    bin = 4'b1010; #10;
    bin = 4'b1011; #10;
    bin = 4'b1100; #10;
    bin = 4'b1101; #10;
    bin = 4'b1110; #10;
    bin = 4'b1111; #10;

    $finish;
end

initial begin
    $monitor("Time=%0t | Binary=%b | Gray=%b",
              $time, bin, gray);
end
endmodule
