module tb_paritygen;
reg [3:0] a;
wire parity;

paritygen dut(
.a(a),
.parity(parity));
initial begin

$dumpfile("parity.vcd");
$dumpvars(0,tb_paritygen);

  a = 4'd0; #10;
  a = 4'd1; #10;
  a = 4'd2; #10;
  a = 4'd3; #10;
  a = 4'd4; #10;
  a = 4'd5; #10;
  a = 4'd6; #10;
  a = 4'd7; #10;
  a = 4'd8; #10;
  a = 4'd9; #10;
  a = 4'd10; #10;
  a = 4'd11; #10;
  a = 4'd12; #10;
  a = 4'd13; #10;
  a = 4'd14; #10;
  a = 4'd15; #10;

  $finish;

  end

  always@ (parity) begin 

 if(parity == 1)
     $display("error detected!!");
     else 
         $display("no error detected");
         end 

         endmodule
 

 
