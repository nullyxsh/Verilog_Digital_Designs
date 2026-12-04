module mux(
    input wire [7:0]a,
    input wire [7:0]b,
    input reg s,
    output reg [7:0]y
);

    always @(*) begin
        case (s)
            0 : assign y = a;
            1 : assign y = b;
            default: y = 8'b00000000;
        endcase
    end

endmodule
