module comparator(
    input reg [3:0]a,
    input reg [3:0]b,
    output reg greatA,
    output reg greatB,
    output reg equal
);

    always@(*) begin
        if(a>b) begin
            greatA = 1;
            greatB = 0;
            equal = 0;
        end
        else if (a<b) begin
            greatA = 0;
            greatB = 1;
            equal = 0;
        end
        else begin
            greatA = 0;
            greatB = 0;
            equal = 1;
        end
    end
    
endmodule
