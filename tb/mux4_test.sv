// 4->1 multiplexer test bench template
module mux4_test;

// Put your code here

// Signal declarations
// Mux output wires
logic z;

//Mux inputs
logic d0;
logic d1;
logic d2;
logic d3;
logic [1:0] sel;


initial begin
    {d0, d1, d2, d3} = {4'b0000};
    sel = 1'b0;

    #24;
    d0 = 1'b1;

    #24;
    d0 = 1'b0;

    #24; // all signals finish propagating
    #10; // show setteld signals longer
    $stop;
end

// End of your code
mux4 dut (
    .d0 (d0),
    .d1 (d1),
    .d2 (d2),
    .d3 (d3),
    .sel(sel),
    .z  (z)
);

endmodule
