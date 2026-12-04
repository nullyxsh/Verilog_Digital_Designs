module full_adder_tb;
    reg [3:0]a,b;
    reg cin;
    wire cout;
    wire [3:0]sum;

full_adder dut(
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum),
    .cout(cout)
);

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0,full_adder_tb);

    $monitor("Time:%0t , A:%b , B:%b , Cin:%b , Cout:%b , Sum:%b", $time , a,b,cin,cout,sum);

    a=4'b1000;b=4'b1000;cin=0;#10;
    a=4'b0110;b=4'b1000;cin=1;#10;
    a=4'b0011;b=4'b1001;cin=0;#10;
    a=4'b0111;b=4'b0101;cin=1;#10;
    a=4'b1111;b=4'b1100;cin=0;#10;
    a=4'b0110;b=4'b0101;cin=1;#10;
    a=4'b1110;b=4'b1001;cin=0;#10;
    a=4'b0111;b=4'b1010;cin=1;#10;
    

    $finish;

end
endmodule