// 64-bit ALU test bench template
module alu64bit_test;

// Put your code here
//inputs
logic [63:0]    a;      // Input bits a
logic [63:0]    b;      // Input bits b
logic           cin;    // Carry in
logic [1:0]     op;     // operation
logic [63:0]    s;      // result
logic           cout;   // carry out

alu64bit dut (
    .a   (a),
    .b   (b),
    .cin (cin),
    .op  (op),
    .s   (s),
    .cout(cout)
);

initial begin
    a       = {64{1'b0}};
    b       = {{63{1'b0}},{1'b1}};
    cin     = 1'b0;
    op      = 2'b10;    // addition

    //setttle time:
    #1120;      //ps

    op = 2'b11; // subtraction

    #1120;      // Tpdhl
    #100;       // show settled signals longer
    $stop;
end

// End of your code

endmodule
