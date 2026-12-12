// Full Adder/Subtractor template
module fas (
    input logic a,           // Input bit a
    input logic b,           // Input bit b
    input logic cin,         // Carry in
    input logic a_ns,        // A_nS (add/not subtract) control
    output logic s,          // Output S
    output logic cout        // Carry out
);

// Put your code here
logic g1_out, g2_out, g3_out, g4_out, g5_out, g6_out, g7_out;

XNOR2 #(
        .Tpdhl(9),
        .Tpdlh(9)
    )g1    (.B(b), .A(a), .Z(g1_out));
OR2   #(
        .Tpdhl(5),
        .Tpdlh(5)
    )g2    (.A(b), .B(cin), .Z(g2_out));
NAND2 #(
        .Tpdhl(6),
        .Tpdlh(6)
    )g3    (.A(b), .B(cin), .Z(g3_out));
XNOR2 #(
        .Tpdhl(9),
        .Tpdlh(9)
    )g4    (.A(a), .B(a_ns), .Z(g4_out));
NAND2 #(
        .Tpdhl(6),
        .Tpdlh(6)
    )g5    (.A(g1_out), .B(g1_out), .Z(g5_out));

//final road to s
XNOR2 #(
        .Tpdhl(9),
        .Tpdlh(9)
    )g7    (.A(g5_out), .B(cin), .Z(g7_out));
NAND2 #(
        .Tpdhl(6),
        .Tpdlh(6)
    )g9    (.A(g7_out), .B(g7_out), .Z(s));

//final road to cout
NAND2 #(
        .Tpdhl(6),
        .Tpdlh(6)
    )g6    (.A(g2_out), .B(g4_out), .Z(g6_out));
NAND2 #(
        .Tpdhl(6),
        .Tpdlh(6)
    )g8    (.A(g3_out), .B(g6_out), .Z(cout));

endmodule
