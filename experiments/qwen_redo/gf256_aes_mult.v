module gf256_aes_mult (
    input  [7:0] a,
    input  [7:0] b,
    output [7:0] c
);

    // Full 15-bit polynomial product p = a * b over GF(2)
    wire [14:0] p;

    assign p[0]  =  a[0] & b[0];
    assign p[1]  = (a[0] & b[1]) ^ (a[1] & b[0]);
    assign p[2]  = (a[0] & b[2]) ^ (a[1] & b[1]) ^ (a[2] & b[0]);
    assign p[3]  = (a[0] & b[3]) ^ (a[1] & b[2]) ^ (a[2] & b[1]) ^ (a[3] & b[0]);
    assign p[4]  = (a[0] & b[4]) ^ (a[1] & b[3]) ^ (a[2] & b[2]) ^ (a[3] & b[1]) ^ (a[4] & b[0]);
    assign p[5]  = (a[0] & b[5]) ^ (a[1] & b[4]) ^ (a[2] & b[3]) ^ (a[3] & b[2]) ^ (a[4] & b[1]) ^ (a[5] & b[0]);
    assign p[6]  = (a[0] & b[6]) ^ (a[1] & b[5]) ^ (a[2] & b[4]) ^ (a[3] & b[3]) ^ (a[4] & b[2]) ^ (a[5] & b[1]) ^ (a[6] & b[0]);
    assign p[7]  = (a[0] & b[7]) ^ (a[1] & b[6]) ^ (a[2] & b[5]) ^ (a[3] & b[4]) ^ (a[4] & b[3]) ^ (a[5] & b[2]) ^ (a[6] & b[1]) ^ (a[7] & b[0]);
    assign p[8]  = (a[1] & b[7]) ^ (a[2] & b[6]) ^ (a[3] & b[5]) ^ (a[4] & b[4]) ^ (a[5] & b[3]) ^ (a[6] & b[2]) ^ (a[7] & b[1]);
    assign p[9]  = (a[2] & b[7]) ^ (a[3] & b[6]) ^ (a[4] & b[5]) ^ (a[5] & b[4]) ^ (a[6] & b[3]) ^ (a[7] & b[2]);
    assign p[10] = (a[3] & b[7]) ^ (a[4] & b[6]) ^ (a[5] & b[5]) ^ (a[6] & b[4]) ^ (a[7] & b[3]);
    assign p[11] = (a[4] & b[7]) ^ (a[5] & b[6]) ^ (a[6] & b[5]) ^ (a[7] & b[4]);
    assign p[12] = (a[5] & b[7]) ^ (a[6] & b[6]) ^ (a[7] & b[5]);
    assign p[13] = (a[6] & b[7]) ^ (a[7] & b[6]);
    assign p[14] =  a[7] & b[7];

    // Reduction modulo p(x) = x^8 + x^4 + x^3 + x + 1
    // x^8  = x^4 + x^3 + x + 1
    // x^9  = x^5 + x^4 + x^2 + x
    // x^10 = x^6 + x^5 + x^3 + x^2
    // x^11 = x^7 + x^6 + x^4 + x^3
    // x^12 = x^7 + x^5 + x^3 + x + 1
    // x^13 = x^6 + x^3 + x^2 + 1
    // x^14 = x^7 + x^4 + x^3 + x^2 + x
    assign c[0] = p[0] ^ p[8] ^ p[12] ^ p[13];
    assign c[1] = p[1] ^ p[8] ^ p[9] ^ p[12] ^ p[14];
    assign c[2] = p[2] ^ p[9] ^ p[10] ^ p[13] ^ p[14];
    assign c[3] = p[3] ^ p[8] ^ p[10] ^ p[11] ^ p[12] ^ p[13] ^ p[14];
    assign c[4] = p[4] ^ p[8] ^ p[9] ^ p[11] ^ p[14];
    assign c[5] = p[5] ^ p[9] ^ p[10] ^ p[12];
    assign c[6] = p[6] ^ p[10] ^ p[11] ^ p[13];
    assign c[7] = p[7] ^ p[11] ^ p[12] ^ p[14];

endmodule