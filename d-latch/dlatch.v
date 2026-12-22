module d_latch(
    input d,
    input en,
    output reg q,
    output reg q_bar);

always@ (*)  begin 
 
    if(en==1'b0)  begin
        q = q;
        q_bar = q_bar;
    end
    else if(en==1'b1 && d==1'b0)  begin
        q = 1'b0;
        q_bar = 1'b1;
    end    
    else if(en==1'b1 && d==1'b1)  begin
        q = 1'b1;
        q_bar = 1'b0;
    end  
    else begin
        q = 1'bx;
        q_bar = 1'bx;
    end
end

endmodule

