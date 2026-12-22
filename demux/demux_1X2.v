module demux_1X2(
    input din,
    input s,
    output reg [1:0] y
);
always @(*) begin
    case(s)
        1'b0: y = {1'b0, din};   
        1'b1: y = {din, 1'b0};   
        default: y = 2'b00;
    endcase
end

endmodule

