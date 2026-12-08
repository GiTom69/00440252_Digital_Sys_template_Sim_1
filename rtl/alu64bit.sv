// 64-bit ALU template
module alu64bit (
    input logic [63:0] a,    // Input bit a
    input logic [63:0] b,    // Input bit b
    input logic cin,         // Carry in
    input logic [1:0] op,    // Operation
    output logic [63:0] s,   // Output S
    output logic cout        // Carry out
);

logic [63:1] carry_inside;

// Put your code here
// ------------------
alu1bit alu_0 (
    .a   (a[0]),
    .b   (b[0]),
    .cin (cin),
    .op  (op),
    .s   (s[0]),
    .cout(carry_inside[1])
);

alu1bit alu_63 (
    .a   (a[63]),
    .b   (b[63]),
    .cin (carry_inside[63]),
    .op  (op),
    .s   (s[63]),
    .cout(cout)
);

genvar i;
generate 
    for (i = 1; i <= 62; i++) begin :gen_alu
        alu1bit alu_1_63 (
            .a   (a[i]),
            .b   (b[i]),
            .cin (carry_inside[i]),
            .op  (op),
            .s   (s[i]),
            .cout(carry_inside[i+1])
        );  
    end 
endgenerate


    

// End of your code

endmodule
