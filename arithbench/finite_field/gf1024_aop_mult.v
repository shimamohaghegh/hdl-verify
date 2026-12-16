// ArithBench-100: GF(2^10) multiplier (shift-and-add, behavioral)
// Operation: finite-field multiplication | Bit width: 10
// Source: textbook polynomial-basis multiplier, p(x) = x^10 + x^9 + ... + x + 1 (all-one polynomial)
// Ground truth: c = a * b mod p(x); bit i is the coefficient of x^i.
module gf1024_aop_mult (
    input  [9:0] a,
    input  [9:0] b,
    output [9:0] c
);
    reg [9:0] r, t;
    integer i;
    always @* begin
        r = 10'd0;
        t = a;
        for (i = 0; i < 10; i = i + 1) begin
            if (b[i]) r = r ^ t;
            t = {t[8:0], 1'b0} ^ (t[9] ? 10'h3FF : 10'h0);
        end
    end
    assign c = r;
endmodule
