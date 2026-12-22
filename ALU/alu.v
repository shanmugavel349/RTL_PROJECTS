module alu4bit(
    input [3:0] ain,
    input [3:0] bin,
    input [2:0] opcode,
    input en,
    output reg [4:0] result);

always@(*)
      begin
   if(en == 1) begin
       case(opcode)
          3'b000: result = ain + bin;
          3'b001: result = ain - bin;
          3'b010: result = ain ^ bin;
          3'b011: result = ain | bin;
          3'b100: result = ain & bin;
          3'b101: result = ain + 1;
          3'b110: result = ain - 1;
          3'b111: result = ~ain;
          default:
                result = 5'bxxxxx;
          endcase      
   end
   else begin
       result = 5'bzzzzz;

    end
end
      endmodule
      
