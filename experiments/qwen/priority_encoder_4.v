module priority_encoder_4 (
    input [3:0] d,
    output reg [1:0] a,
    output v
);

    assign v = |d;

    always @(*) begin
        if (d[3])
            a = 2'b11;
        else if (d[2])
            a = 2'b10;
        else if (d[1])
            a = 2'b01;
        else
            a = 2'b00;
    end

endmodule