module tb_cla;

reg [3:0] ain,bin;
reg cin;
wire [3:0] sum;
wire cout;

cla dut(
    .ain(ain),
    .bin(bin),
    .cin(cin),
    .sum(sum),
    .cout(cout)
    );

initial begin
    $dumpfile("cla.vcd");
    $dumpvars(0,tb_cla);

   ain = 4'd1; bin = 4'd1; cin = 1'd0;#10;
   ain = 4'd2; bin = 4'd2; cin = 1'd0;#10;
   ain = 4'd3; bin = 4'd3; cin = 1'd0;#10;
   ain = 4'd4; bin = 4'd4; cin = 1'd0;#10;
   ain = 4'd5; bin = 4'd5; cin = 1'd0;#10;
   ain = 4'd6; bin = 4'd6; cin = 1'd0;#10;
   ain = 4'd7; bin = 4'd7; cin = 1'd0;#10;
   ain = 4'd8; bin = 4'd8; cin = 1'd0;#10;
   ain = 4'd9; bin = 4'd9; cin = 1'd0;#10;
   ain = 4'd11; bin = 4'd11; cin = 1'd0;#10;

   $finish;
   
end
initial begin
  $monitor("Time=%0t A=%d B=%d Cin=%b Sum=%d Cout=%b",
          $time, ain, bin, cin, sum, cout);
  end 
  endmodule






