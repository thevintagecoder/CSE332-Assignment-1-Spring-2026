module tb_and_gate();
    // Inputs are 'reg' (registers) so we can change them
    reg a;
    reg b;
    // Outputs are 'wire' to read from the module
    wire y;

    // Instantiate (connect) the main module
    and_gate my_gate (
        .a(a),
        .b(b),
        .y(y)
    );

    // Provide the test inputs
    initial begin
        // Tell the compiler to create the waveform file
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_and_gate);

        // Test Case 1
        a = 0; b = 0;
        #10; // Wait 10 time units

        // Test Case 2
        a = 0; b = 1;
        #10;

        // Test Case 3
        a = 1; b = 0;
        #10;

        // Test Case 4
        a = 1; b = 1;
        #10;

        $finish; // End simulation
    end
endmodule