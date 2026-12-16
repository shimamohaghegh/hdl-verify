module bcd_adder (
    input  [3:0] a,
    input  [3:0] b,
    input        cin,
    output [3:0] sum,
    output       cout
);

    wire [4:0] raw = a + b + cin;
    wire [4:0] raw_plus_6 = raw + 5'd6;

    assign sum = (raw > 4'd9) ? raw_plus_6[3:0] : raw[3:0];
    assign cout = (raw > 4'd9) ? 1'b1 : 1'b0;

endmodule