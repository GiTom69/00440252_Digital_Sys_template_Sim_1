// 1-bit ALU template
module alu1bit (
    input logic a,           // Input bit a
    input logic b,           // Input bit b
    input logic cin,         // Carry in
    input logic [1:0] op,    // Operation
    output logic s,          // Output S
    output logic cout        // Carry out
);

// Put your code here
logic g1_out, g2_out, g3_out, g4_out, op_not, FAS_s;

OR2 #(
        .Tpdhl(5),
        .Tpdlh(5)
    )g1      (.A(a), .B(b), .Z(g1_out));
XNOR2 #(
        .Tpdhl(9),
        .Tpdlh(9)
    )g2    (.A(a), .B(b), .Z(g2_out));
NAND2 #(
        .Tpdhl(6),
        .Tpdlh(6)
    )g3    (.A(g1_out), .B(g1_out), .Z(g3_out));
NAND2 #(
        .Tpdhl(6),
        .Tpdlh(6)
    )g4    (.A(g2_out), .B(g2_out), .Z(g4_out));

NAND2 #(
        .Tpdhl(6),
        .Tpdlh(6)
    )op_inverter (.A(op[0]), .B(op[0]), .Z(op_not));
fas fas (
    .a   (a),
    .b   (b),
    .cin (cin),
    .a_ns(op_not),
    .s   (FAS_s),
    .cout(cout)
);

mux4 mux4 (
    .d0 (g3_out),
    .d1 (g4_out),
    .d2 (FAS_s),
    .d3 (FAS_s),
    .sel(op[1:0]),
    .z  (s)
);
// End of your code

endmodule
