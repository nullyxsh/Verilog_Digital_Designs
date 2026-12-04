module half_adder_tb;
    reg a,b;
    wire cout,sum;

half_adder dut(
    .a(a),
    .b(b),
    .cout(cout),
    .sum(sum)
);

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0,half_adder_tb);

    $monitor("Time:%0t , A:%b , B:%b , Cout:%b , Sum:%b", $time , a,b,cout,sum);

    a=0;b=0;#10;
    a=0;b=1;#10;
    a=1;b=0;#10;
    a=1;b=1;#10;

    $finish;

end
endmodule