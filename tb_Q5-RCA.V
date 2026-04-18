module tb_rca_8bit;
    reg [7:0] A, B;
    reg cin;
    wire [7:0] sum;
    wire cout;

    // Instantiating the 8-bit RCA
    rca_8bit uut (
        .A(A), .B(B), .cin(cin), 
        .sum(sum), .cout(cout)
    );

    initial begin
        // Mandatory for EDA Playground waveforms
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_rca_8bit);

        // Test Case 1: 5 + 3 = 8
        A = 8'd5; B = 8'd3; cin = 0;
        #10;

        // Test Case 2: 10 + 20 + 1 (cin) = 31
        A = 8'd10; B = 8'd20; cin = 1;
        #10;

        // Test Case 3: 255 + 1 = 0 (with cout=1)
        A = 8'd255; B = 8'd1; cin = 0;
        #10;

        // Test Case 4: Random values
        A = 8'd128; B = 8'd64; cin = 0;
        #10;

        $finish;
    end

    initial begin
        $monitor("Time=%0t | A=%d B=%d cin=%b | Sum=%d cout=%b", $time, A, B, cin, sum, cout);
    end
endmodule