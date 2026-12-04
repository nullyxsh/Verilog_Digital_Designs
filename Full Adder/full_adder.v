module full_adder(
    input a,b,cin,
    output wire sum,cout
);

    wire s1;
    wire c1;
    wire c2;

    half_adder HA_1(
        .a(a),
        .b(b),
        .sum(s1),
        .cout(c1)
    );

    half_adder HA_2(
        .a(cin),
        .b(s1),
        .sum(sum),
        .cout(c2)
    );

    assign cout = c2 | c1 ;

    endmodule
    