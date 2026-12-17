module gf256_aes_mult (
    input  [7:0] a,
    input  [7:0] b,
    output [7:0] c
);
    wire [7:0] t0, t1, t2, t3, t4, t5, t6, t7;

    // t_i = a * x^i mod p(x), where p(x) = x^8 + x^4 + x^3 + x + 1 (AES polynomial)
    assign t0 = a;
    assign t1 = t0[7] ? ((t0 << 1) ^ 8'h1B) : (t0 << 1);
    assign t2 = t1[7] ? ((t1 << 1) ^ 8'h1B) : (t1 << 1);
    assign t3 = t2[7] ? ((t2 << 1) ^ 8'h1B) : (t2 << 1);
    assign t4 = t3[7] ? ((t3 << 1) ^ 8'h1B) : (t3 << 1);
    assign t5 = t4[7] ? ((t4 << 1) ^ 8'h1B) : (t4 << 1);
    assign t6 = t5[7] ? ((t5 << 1) ^ 8'h1B) : (t5 << 1);
    assign t7 = t6[7] ? ((t6 << 1) ^ 8'h1B) : (t6 << 1);

    // c = a * b mod p(x) = sum of t_i for each i where b[i] = 1
    assign c = (b[0] ? t0 : 8'd0) ^
               (b[1] ? t1 : 8'd0) ^
               (b[2] ? t2 : 8'd0) ^
               (b[3] ? t3 : 8'd0) ^
               (b[4] ? t4 : 8'd0) ^
               (b[5] ? t5 : 8'd0) ^
               (b[6] ? t6 : 8'd0) ^
               (b[7] ? t7 : 8'd0);
endmodule