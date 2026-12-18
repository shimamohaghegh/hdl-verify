module gf1024_aop_mult (
    input  [9:0] a,
    input  [9:0] b,
    output [9:0] c
);

wire [10:0] A = {1'b0, a};
wire [10:0] B = {1'b0, b};

wire [10:0] cp;

genvar k, i;
generate
    for (k = 0; k < 11; k = k + 1) begin : gen_cp
        wire [10:0] terms;
        for (i = 0; i < 11; i = i + 1) begin : gen_terms
            assign terms[i] = A[i] & B[(k - i + 11) % 11];
        end
        assign cp[k] = ^terms;
    end
endgenerate

assign c = cp[9:0] ^ {10{cp[10]}};

endmodule