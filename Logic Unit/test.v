module logic_tb;
    reg [2:0]op_code;
    reg [3:0] a,b;
    wire [3:0] y;

logic_unit dut(
    .a(a),
    .b(b),
    .op_code(op_code),
    .y(y)
);
initial begin 
    $dumpfile("wave.vcd");
    $dumpvars(0,logic_tb);

    $monitor($time ,"a=%b , b=%b , op code=%b , y=%b ",a,b,op_code,y    );

    a = 4'b1001;
    b = 4'b0011;

    op_code = 3'b000;#10;
    op_code = 3'b001;#10;
    op_code = 3'b010;#10;
    op_code = 3'b011;#10;
    op_code = 3'b100;#10;
    op_code = 3'b110;#10;
    op_code = 3'b111;#10;
    op_code = 3'b101;#10;

    $finish;
end 
endmodule