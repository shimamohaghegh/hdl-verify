module gf16_mult (
    input  [3:0] a,
    input  [3:0] b,
    output [3:0] c
);

    // GF(2^4) multiplication modulo p(x) = x^4 + x + 1
    // Bit i of a, b, c represents the coefficient of x^i.

    // Unreduced polynomial product coefficients t0..t6
    // t0 = a0 b0
    // t1 = a0 b1 ^ a1 b0
    // t2 = a0 b2 ^ a1 b1 ^ a2 b0
    // t3 = a0 b3 ^ a1 b2 ^ a2 b1 ^ a3 b0
    // t4 = a1 b3 ^ a2 b2 ^ a3 b1
    // t5 = a2 b3 ^ a3 b2
    // t6 = a3 b3
    //
    // Reduction uses x^4 = x + 1, x^5 = x^2 + x, x^6 = x^3 + x^2:
    // c0 = t0 ^ t4
    // c1 = t1 ^ t4 ^ t5
    // c2 = t2 ^ t5 ^ t6
    // c3 = t3 ^ t6

    assign c[0] =  (a[0] & b[0])
                 ^ (a[1] & b[3])
                 ^ (a[2] & b[2])
                 ^ (a[3] & b[1]);

    assign c[1] =  (a[0] & b[1])
                 ^ (a[1] & b[0])
                 ^ (a[1] & b[3])
                 ^ (a[2] & b[2])
                 ^ (a[3] & b[1])
                 ^ (a[2] & b[3])
                 ^ (a[3] & b[2]);

    assign c[2] =  (a[0] & b[2])
                 ^ (a[1] & b[1])
                 ^ (a[2] & b[0])
                 ^ (a[2] & b[3])
                 ^ (a[3] & b[2])
                 ^ (a[3] & b[3]);

    assign c[3] =  (a[0] & b[3])
                 ^ (a[1] & b[2])
                 ^ (a[2] & b[1])
                 ^ (a[3] & b[0])
                 ^ (a[3] & b[3]);

endmodule