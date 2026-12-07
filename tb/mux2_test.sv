// 2->1 multiplexer test bench
module mux2_test;

// Signal declarations
logic d0;
logic d1;
logic sel;
logic z;

// Loop counter: covers all 8 input combinations of {sel, d1, d0}
int i;

// Number of failed checks
int errors;

// Device under test
mux2 dut (
    .d0(d0),
    .d1(d1),
    .sel(sel),
    .z(z)
);

// Reference (expected) output of a 2->1 mux
function automatic logic expected_z(input logic d0_v, input logic d1_v, input logic sel_v);
    return sel_v ? d1_v : d0_v;
endfunction

// Apply every input combination, wait for the gates to settle, and compare
initial begin
    errors = 0;

    for (i = 0; i < 8; i++) begin
        {sel, d1, d0} = i[2:0];

        // Wait for the NAND2 chain to settle before sampling z
        // (the longest path sel -> not_sel -> m_0 -> m_3 -> z is 3 delays)
        #10;

        if (z !== expected_z(d0, d1, sel)) begin
            errors++;
            $display("ERROR  t=%0t  sel=%b d1=%b d0=%b  z=%b  expected=%b",
                     $time, sel, d1, d0, z, expected_z(d0, d1, sel));
        end
        else begin
            $display("PASS   t=%0t  sel=%b d1=%b d0=%b  z=%b",
                     $time, sel, d1, d0, z);
        end
    end

    if (errors == 0)
        $display("ALL TESTS PASSED");
    else
        $display("TESTS FAILED: %0d error(s)", errors);

    $finish;
end

endmodule
