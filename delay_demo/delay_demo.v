module delay_demo;

reg a,b,c;

initial begin
    $dumpfile("delay_demo.vcd");
    $dumpvars(0, delay_demo);

    a = 0;
    b = 0;
    c = 0;

    #5 a = 1;

end

initial begin
    #10 b = a;      
end

initial begin

    c = #10 a;      

end

initial begin

    $monitor("Time=%0t a=%b b=%b c=%b",
              $time,a,b,c);

    #20 $finish;

end

endmodule
