// 4->1 multiplexer template
module mux4 (
    input logic d0,          // Data input 0
    input logic d1,          // Data input 1
    input logic d2,          // Data input 2
    input logic d3,          // Data input 3
    input logic [1:0] sel,   // Select input
    output logic z           // Output
);

// Put your code here
// ------------------
logic mux0_out, mux1_out; 
mux2 m0(d0,         d1,        sel[0],mux0_out);
mux2 m1(d2,         d3,        sel[0],mux1_out);
mux2 m2(mux0_out,   mux1_out,  sel[1],z       );
// End of your code

endmodule
