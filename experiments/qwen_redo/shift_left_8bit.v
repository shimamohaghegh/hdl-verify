module shift_left_8bit (
    input  [7:0] a,
    input  [2:0] shift_amount,
    output [7:0] result
);

    assign result = a << shift_amount;

endmodule