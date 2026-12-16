module bcd_adder (
    input [3:0] a,
    input [3:0] b,
    input cin,
    output [3:0] sum,
    output cout
);

    wire [4:0] binary_sum;
    wire [4:0] corrected_sum;
    wire correction_needed;

    assign binary_sum = a + b + cin;

    // Correction is needed if the binary sum is greater than 9
    assign correction_needed = (binary_sum > 4'd9);

    // If correction is needed, add 6 (0110) to the lower 4 bits
    assign corrected_sum = correction_needed ? (binary_sum + 4'd6) : binary_sum;

    assign sum = corrected_sum[3:0];
    assign cout = correction_needed;

endmodule