module gf16_mult (
    input  [3:0] a,
    input  [3:0] b,
    output [3:0] c
);

    wire c0, c1, c2, c3, c4, c5, c6;

    // Polynomial multiplication (before reduction)
    assign c0 = a[0] & b[0];
    assign c1 = (a[0] & b[1]) ^ (a[1] & b[0]);
    assign c2 = (a[0] & b[2]) ^ (a[1] & b[1]) ^ (a[2] & b[0]);
    assign c3 = (a[0] & b[3]) ^ (a[1] & b[2]) ^ (a[2] & b[1]) ^ (a[3] & b[0]);
    assign c4 = (a[1] & b[3]) ^ (a[2] & b[2]) ^ (a[3] & b[1]);
    assign c5 = (a[2] & b[3]) ^ (a[3] & b[2]);
    assign c6 = a[3] & b[3];

    // Reduction modulo p(x) = x^4 + x + 1
    // x^4 = x + 1, x^5 = x^2 + x, x^6 = x^3 + x^2
    assign c[0] = c0 ^ c4;
    assign c[1] = c1 ^ c4 ^ c5;
    assign c[2] = c2 ^ c5 ^ c6;
    assign c[3] = c3 ^ c6;

endmodule