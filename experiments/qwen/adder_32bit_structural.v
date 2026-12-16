module fulladder (
    input a,
    input b,
    input cin,
    output s,
    output cout
);

    assign s = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);

endmodule

module adder_32bit_structural (
    input [31:0] a,
    input [31:0] b,
    input carry_in,
    output [31:0] sum,
    output carry_out
);

    wire [32:0] c;
    
    assign c[0] = carry_in;
    assign carry_out = c[32];

    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin : gen_fa
            fulladder fa_inst (
                .a(a[i]),
                .b(b[i]),
                .cin(c[i]),
                .s(sum[i]),
                .cout(c[i+1])
            );
        end
    endgenerate

endmodule