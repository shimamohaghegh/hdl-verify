module gf16_aop_mult (
    input  [3:0] a,
    input  [3:0] b,
    output [3:0] c
);

    // GF(2^4) multiplication modulo p(x) = x^4 + x + 1
    assign c[0] = (a[0] & b[0]) ^ (a[1] & b[3]) ^ (a[2] & b[2]) ^ (a[3] & b[1]);
    
    assign c[1] = (a[0] & b[1]) ^ (a[1] & b[0]) ^ (a[1] & b[3]) ^ (a[2] & b[2]) ^ 
                  (a[3] & b[1]) ^ (a[2] & b[3]) ^ (a[3] & b[2]);
                  
    assign c[2] = (a[0] & b[2]) ^ (a[1] & b[1]) ^ (a[2] & b[0]) ^ (a[2] & b[3]) ^ 
                  (a[3] & b[2]) ^ (a[3] & b[3]);
                  
    assign c[3] = (a[0] & b[3]) ^ (a[1] & b[2]) ^ (a[2] & b[1]) ^ (a[3] & b[0]) ^ 
                  (a[3] & b[3]);

endmodule
