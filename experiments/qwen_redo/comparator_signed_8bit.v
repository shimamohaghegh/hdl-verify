module adder_4bit (
    input  [3:0] a,
    input  [3:0] b,
    input        carry_in,
    output [3:0] sum,
    output       carry_out
);
    assign {carry_out, sum} = a + b + carry_in;
endmodule

module comparator_signed_8bit (
    input  signed [7:0] a,
    input  signed [7:0] b,
    output              eq,
    output              gt,
    output              lt
);
    assign eq = (a == b);
    assign gt = (a > b);
    assign lt = (a < b);
endmodule