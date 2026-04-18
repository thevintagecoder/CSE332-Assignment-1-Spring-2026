module tb_up_down_counter;
    // Inputs
    reg clk;
    reg rst;
    reg en;
    reg up_down;

    // Outputs
    wire [7:0] count;

    // Instantiate Unit Under Test
    up_down_counter uut (
        .clk(clk),
        .rst(rst),
        .en(en),
        .up_down(up_down),
        .count(count)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        // Setup for EPWave
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_up_down_counter);

        // Initialize
        clk = 0; rst = 1; en = 0; up_down = 1;
        #12 rst = 0; // Release reset slightly off-clock
        
        // 1. Test Up-Counting
        en = 1; up_down = 1;
        #50; // Count up for 5 cycles
        
        // 2. Test Enable (Pause)
        en = 0;
        #20; // Stay at current value for 2 cycles
        
        // 3. Test Down-Counting
        en = 1; up_down = 0;
        #50; // Count down for 5 cycles
        
        // 4. Test Reset while counting
        #10 rst = 1;
        #10 rst = 0;

        #20 $finish;
    end

    // Console Monitor
    initial begin
        $monitor("Time=%0t | rst=%b | en=%b | ud=%b | count=%d", $time, rst, en, up_down, count);
    end
endmodule