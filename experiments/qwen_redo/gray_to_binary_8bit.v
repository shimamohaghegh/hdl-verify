module gray_to_binary_8bit (
    input  [7:0] gray,
    output [7:0] binary
);

    assign binary[7] = gray[7];

    genvar i;
    generate
        for (i = 6; i >= 0; i = i - 1) begin : gen_conv
            assign binary[i] = binary[i+1] ^ gray[i];
        end
    endgenerate

endmodule