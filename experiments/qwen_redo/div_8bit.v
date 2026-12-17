module div_8bit (
    input  [7:0] a,
    input  [7:0] b,
    output [7:0] quotient,
    output [7:0] remainder
);
    always @(*) begin
        if (b == 8'd0) begin
            quotient  = 8'hFF;
            remainder = a;
        end else begin
            quotient  = a / b;
            remainder = a % b;
        end
    end
endmodule