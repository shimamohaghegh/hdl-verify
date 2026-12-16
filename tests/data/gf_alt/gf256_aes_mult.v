// Alternative flat XOR/AND implementation of gf256_aes_mult (cross-check only).
// p(x) = x^8 + x^4 + x^3 + x + 1 (AES)
module gf256_aes_mult (
    input  [7:0] a,
    input  [7:0] b,
    output [7:0] c
);
    wire [14:0] d;
    assign d[0] = (a[0] & b[0]);
    assign d[1] = (a[0] & b[1]) ^ (a[1] & b[0]);
    assign d[2] = (a[0] & b[2]) ^ (a[1] & b[1]) ^ (a[2] & b[0]);
    assign d[3] = (a[0] & b[3]) ^ (a[1] & b[2]) ^ (a[2] & b[1]) ^ (a[3] & b[0]);
    assign d[4] = (a[0] & b[4]) ^ (a[1] & b[3]) ^ (a[2] & b[2]) ^ (a[3] & b[1]) ^ (a[4] & b[0]);
    assign d[5] = (a[0] & b[5]) ^ (a[1] & b[4]) ^ (a[2] & b[3]) ^ (a[3] & b[2]) ^ (a[4] & b[1]) ^ (a[5] & b[0]);
    assign d[6] = (a[0] & b[6]) ^ (a[1] & b[5]) ^ (a[2] & b[4]) ^ (a[3] & b[3]) ^ (a[4] & b[2]) ^ (a[5] & b[1]) ^ (a[6] & b[0]);
    assign d[7] = (a[0] & b[7]) ^ (a[1] & b[6]) ^ (a[2] & b[5]) ^ (a[3] & b[4]) ^ (a[4] & b[3]) ^ (a[5] & b[2]) ^ (a[6] & b[1]) ^ (a[7] & b[0]);
    assign d[8] = (a[1] & b[7]) ^ (a[2] & b[6]) ^ (a[3] & b[5]) ^ (a[4] & b[4]) ^ (a[5] & b[3]) ^ (a[6] & b[2]) ^ (a[7] & b[1]);
    assign d[9] = (a[2] & b[7]) ^ (a[3] & b[6]) ^ (a[4] & b[5]) ^ (a[5] & b[4]) ^ (a[6] & b[3]) ^ (a[7] & b[2]);
    assign d[10] = (a[3] & b[7]) ^ (a[4] & b[6]) ^ (a[5] & b[5]) ^ (a[6] & b[4]) ^ (a[7] & b[3]);
    assign d[11] = (a[4] & b[7]) ^ (a[5] & b[6]) ^ (a[6] & b[5]) ^ (a[7] & b[4]);
    assign d[12] = (a[5] & b[7]) ^ (a[6] & b[6]) ^ (a[7] & b[5]);
    assign d[13] = (a[6] & b[7]) ^ (a[7] & b[6]);
    assign d[14] = (a[7] & b[7]);
    assign c[0] = d[0] ^ d[8] ^ d[12] ^ d[13];
    assign c[1] = d[1] ^ d[8] ^ d[9] ^ d[12] ^ d[14];
    assign c[2] = d[2] ^ d[9] ^ d[10] ^ d[13];
    assign c[3] = d[3] ^ d[8] ^ d[10] ^ d[11] ^ d[12] ^ d[13] ^ d[14];
    assign c[4] = d[4] ^ d[8] ^ d[9] ^ d[11] ^ d[14];
    assign c[5] = d[5] ^ d[9] ^ d[10] ^ d[12];
    assign c[6] = d[6] ^ d[10] ^ d[11] ^ d[13];
    assign c[7] = d[7] ^ d[11] ^ d[12] ^ d[14];
endmodule
