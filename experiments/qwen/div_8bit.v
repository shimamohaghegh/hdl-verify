module div_8bit (
    input [7:0] a,
    input [7:0] b,
    output [7:0] quotient,
    output [7:0] remainder
);

    assign quotient  = (b == 8'd0) ? 8'hFF : (a / b);
    assign remainder = (b == 8'd0) ? a      : (a % b);

endmodule