module blocking_nonblocking;

reg a, b, c;
reg x, y, z;

initial begin

    a = 1;
    b = 0;
    c = 0;

    x = 1;
    y = 0;
    z = 0;

    $display("before execution");
    $display("Blocking     : a=%b b=%b c=%b", a, b, c);
    $display("Non-Blocking : x=%b y=%b z=%b", x, y, z);
    b = a;
    c = b;

    y <= x;
    z <= y;

    $display("\nAfter Execution");
    $display("Blocking     : a=%b b=%b c=%b", a, b, c);
    $display("Non-Blocking : x=%b y=%b z=%b", x, y, z);

end

endmodul
