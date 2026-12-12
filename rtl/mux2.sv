// 2->1 multiplexer template
module mux2 (
    input logic d0,          // Data input 0
    input logic d1,          // Data input 1
    input logic sel,         // Select input
    output logic z           // Output
);  

// Put your code here
// ------------------
// normal code:
// assign z = sel ? d1 : d0;

// implemented with NAND_2 
// OR (AND(A, ~sel), AND(B, sel)) == NAND(NAND(A, ~sel), NAND(B, sel))
    logic m0_out, m1_out, not_sel; 
    // NAND2   m0 (d0, ~sel,   m0_out  );
    NAND2   #(
        .Tpdhl(6),
        .Tpdlh(6)
    )g1  (sel,    sel,       not_sel );
    NAND2   #(
        .Tpdhl(6),
        .Tpdlh(6)
    )g2  (d0,     not_sel,   m0_out  );
    NAND2   #(
        .Tpdhl(6),
        .Tpdlh(6)
    )g3  (d1,     sel,       m1_out  );
    NAND2   #(
        .Tpdhl(6),
        .Tpdlh(6)
    )g4  (m0_out, m1_out,    z       );
// End of your code

endmodule
