// Alternative flat XOR/AND implementation of gf16_aop_mult (cross-check only).
// p(x) = x^4 + x^3 + x^2 + x + 1 (all-one polynomial)
module gf16_aop_mult (
    input  [3:0] a,
    input  [3:0] b,
    output [3:0] c
);
    wire [6:0] d;
    assign d[0] = (a[0] & b[0]);
    assign d[1] = (a[0] & b[1]) ^ (a[1] & b[0]);
    assign d[2] = (a[0] & b[2]) ^ (a[1] & b[1]) ^ (a[2] & b[0]);
    assign d[3] = (a[0] & b[3]) ^ (a[1] & b[2]) ^ (a[2] & b[1]) ^ (a[3] & b[0]);
    assign d[4] = (a[1] & b[3]) ^ (a[2] & b[2]) ^ (a[3] & b[1]);
    assign d[5] = (a[2] & b[3]) ^ (a[3] & b[2]);
    assign d[6] = (a[3] & b[3]);
    assign c[0] = d[0] ^ d[4] ^ d[5];
    assign c[1] = d[1] ^ d[4] ^ d[6];
    assign c[2] = d[2] ^ d[4];
    assign c[3] = d[3] ^ d[4];
endmodule
