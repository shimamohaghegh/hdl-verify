module cla_4bit (
    input  [3:0] a,
    input  [3:0] b,
    input        carry_in,
    output [3:0] sum,
    output       carry_out
);

    wire [3:0] g = a & b;
    wire [3:0] p = a ^ b;

    wire c1 = g[0] | (p[0] & carry_in);
    wire c2 = g[1] | (p[1] & g[0]) | (p[1] & p[0] & carry_in);
    wire c3 = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) | (p[2] & p[1] & p[0] & carry_in);

    assign carry_out = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | 
                       (p[3] & p[2] & p[1] & g[0]) | (p[3] & p[2] & p[1] & p[0] & carry_in);

    assign sum = p ^ {c3, c2, c1, carry_in};

endmodule