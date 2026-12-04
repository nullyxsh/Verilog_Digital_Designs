module testbench;

reg [7:0]a, b;
reg s;
wire [7:0]y;

mux dut(
    .a(a),
    .b(b),
    .s(s),
    .y(y)
);

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, testbench);

    assign a=8'b01011100;
    assign b=8'b00110010;

    s=0;#20;
    s=1;#20;

    $finish;
end

initial
    $monitor("a=%b b=%b  s=%b Y=%b", a, b, s, y);

endmodule