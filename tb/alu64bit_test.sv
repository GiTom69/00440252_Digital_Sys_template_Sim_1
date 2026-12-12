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

alu1bit dut (
    .a   (a),
    .b   (b),
    .cin (cin),
    .op  (op),
    .s   (s),
    .cout(cout)
);

initial begin
    {a,b} = {{64{1'b0}}, {64{1'b1}}};
end


// End of your code

endmodule
