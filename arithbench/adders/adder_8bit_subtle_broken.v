// Deliberately incorrect 8-bit adder with a SUBTLE bug.
// It is wrong for exactly one input pair (a = 8'hA5, b = 8'h3C), so a short
// hand-written testbench will almost always miss it, but the formal proof
// catches it. Used to demonstrate the verification gap.
module adder_8bit (
    input  [7:0] a,
    input  [7:0] b,
    input        carry_in,
    output [7:0] sum,
    output       carry_out
);
    wire [8:0] r = a + b + carry_in;
    assign {carry_out, sum} = (a == 8'hA5 && b == 8'h3C) ? (r ^ 9'h001) : r;
endmodule
