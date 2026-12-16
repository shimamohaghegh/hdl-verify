// ArithBench-100: GF(2^8) multiplier (shift-and-add, behavioral)
// Operation: finite-field multiplication | Bit width: 8
// Source: textbook polynomial-basis multiplier, p(x) = x^8 + x^4 + x^3 + x + 1 (AES)
// Ground truth: c = a * b mod p(x); bit i is the coefficient of x^i.
module gf256_aes_mult (
    input  [7:0] a,
    input  [7:0] b,
    output [7:0] c
);
    reg [7:0] r, t;
    integer i;
    always @* begin
        r = 8'd0;
        t = a;
        for (i = 0; i < 8; i = i + 1) begin
            if (b[i]) r = r ^ t;
            t = {t[6:0], 1'b0} ^ (t[7] ? 8'h1B : 8'h0);
        end
    end
    assign c = r;
endmodule
