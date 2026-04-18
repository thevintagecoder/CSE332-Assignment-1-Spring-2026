module tb_full_adder;
    reg a, b, cin;
    wire sum, cout;

    // Instantiating the Unit Under Test (UUT)
    full_adder_nand uut (
        .a(a), .b(b), .cin(cin), 
        .sum(sum), .cout(cout)
    );

    initial begin
        // Setup for Waveform
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_full_adder);

        // Header for Console
        $display("A B Cin | Sum Cout");
        $display("--------|---------");

        // Applying all 8 combinations
        {a, b, cin} = 3'b000; #10; $display("%b %b  %b  |  %b    %b", a, b, cin, sum, cout);
        {a, b, cin} = 3'b001; #10; $display("%b %b  %b  |  %b    %b", a, b, cin, sum, cout);
        {a, b, cin} = 3'b010; #10; $display("%b %b  %b  |  %b    %b", a, b, cin, sum, cout);
        {a, b, cin} = 3'b011; #10; $display("%b %b  %b  |  %b    %b", a, b, cin, sum, cout);
        {a, b, cin} = 3'b100; #10; $display("%b %b  %b  |  %b    %b", a, b, cin, sum, cout);
        {a, b, cin} = 3'b101; #10; $display("%b %b  %b  |  %b    %b", a, b, cin, sum, cout);
        {a, b, cin} = 3'b110; #10; $display("%b %b  %b  |  %b    %b", a, b, cin, sum, cout);
        {a, b, cin} = 3'b111; #10; $display("%b %b  %b  |  %b    %b", a, b, cin, sum, cout);

        #10 $finish;
    end
endmodule