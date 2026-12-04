module comparator_tb;

reg [3:0] a,b;
wire greatA,greatB,equal;

comparator dut(
    .a(a),
    .b(b),
    .greatA(greatA),
    .greatB(greatB),
    .equal(equal)

);
initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, comparator_tb);

    

    a=4'b0011 ;b=4'b011 ; #10;
    a=4'b0010 ;b=4'b1000 ; #10;
    a=4'b1000 ;b=4'b1100 ; #10;
    a=4'b1100 ;b=4'b0110 ; #10;
    a=4'b0101 ;b=4'b1000 ; #10;
    a=4'b1100 ;b=4'b1100 ; #10;
    a=4'b0110 ;b=4'b0110 ; #10;
    a=4'b0100 ;b=4'b1110 ; #10;

    $finish;
end

initial
        $monitor("a=%b b=%b Output : greatA=%b  greatB=%b equal=%b", a, b, greatA, greatB, equal);

endmodule

