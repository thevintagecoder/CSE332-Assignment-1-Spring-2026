module tb_usr_4bit;
    reg clk;
    reg rst;
    reg [1:0] select;
    reg [3:0] p_in;
    reg s_left_in;
    reg s_right_in;
    wire [3:0] q;

    usr_4bit uut (
        .clk(clk), .rst(rst), .select(select), 
        .p_in(p_in), .s_left_in(s_left_in), 
        .s_right_in(s_right_in), .q(q)
    );

    always #5 clk = ~clk;

    initial begin
        // These lines enable the waveform viewer
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_usr_4bit);

        clk = 0; rst = 1; select = 0; p_in = 0;
        s_left_in = 0; s_right_in = 0;

        #10 rst = 0;
        select = 2'b11; p_in = 4'b1010; // Load 1010
        #10 select = 2'b01; s_right_in = 1; // Shift Right
        #20 select = 2'b10; s_left_in = 1;  // Shift Left
        #20 $finish;
    end
endmodule