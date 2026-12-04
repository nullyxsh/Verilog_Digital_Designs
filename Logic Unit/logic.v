module logic_unit(
    input reg [3:0] a,
    input reg [3:0] b,
    input reg [2:0] op_code,
    output reg [3:0] y
);

    always @(*) begin
        case (op_code)
            3'b000: y = a & b;
            3'b001: y = a | b;
            3'b010: y = a ^ b;
            3'b011: y = ~(a & b);
            3'b100: y = ~(a | b);
            3'b101: y = (a & b) | (~a&~b);
            
            default: y = 4'b0000;
        endcase
        
    end
endmodule