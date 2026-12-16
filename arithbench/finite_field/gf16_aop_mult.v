// ArithBench-100: GF(2^4) multiplier (shift-and-add, behavioral)
// Operation: finite-field multiplication | Bit width: 4
// Source: textbook polynomial-basis multiplier, p(x) = x^4 + x^3 + x^2 + x + 1 (all-one polynomial)
// Ground truth: c = a * b mod p(x); bit i is the coefficient of x^i.
module gf16_aop_mult (
    input  [3:0] a,
    input  [3:0] b,
    output [3:0] c
);
    reg [3:0] r, t;
    integer i;
    always @* begin
        r = 4'd0;
        t = a;
        for (i = 0; i < 4; i = i + 1) begin
            if (b[i]) r = r ^ t;
            t = {t[2:0], 1'b0} ^ (t[3] ? 4'hF : 4'h0);
        end
    end
    assign c = r;
endmodule
