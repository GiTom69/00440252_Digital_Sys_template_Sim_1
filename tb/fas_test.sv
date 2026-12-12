// Full Adder/Subtractor test bench template
module fas_test;

// Put your code here
//output signals
logic s;
logic cout;

//input signals
logic a;
logic b;
logic cin;
logic a_ns;

//actual testbench
initial begin
//b-->s
//evrything is 0 at first (addition), and then b changes to 1
{a, b, cin, a_ns} = {4'b0000};

#30;
b = 1'b1;

#30;
b = 1'b0;

#30
$stop;
end

fas dut (
    .a   (a),
    .b   (b),
    .cin (cin),
    .a_ns(a_ns),
    .s   (s),
    .cout(cout)
);

// End of your code

endmodule
