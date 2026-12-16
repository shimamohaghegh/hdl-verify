module adder_4bit (
    input [3:0] a,
    input [3:0] b,
    input carry_in,
    output [3:0] sum,
    output carry_out
);

    wire [4:0] full_sum;

    assign full_sum = a + b + carry_in;
    assign sum = full_sum[3:0];
    assign carry_out = full_sum[4];

endmodule