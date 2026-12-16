module comparator_signed_8bit (
    input [7:0] a,
    input [7:0] b,
    output eq,
    output gt,
    output lt
);

    assign eq = (a == b);
    assign gt = ($signed(a) > $signed(b));
    assign lt = ($signed(a) < $signed(b));

endmodule