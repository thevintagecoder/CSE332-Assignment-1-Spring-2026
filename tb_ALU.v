module tb_alu_16bit;
    reg [15:0] A, B;
    reg [2:0] sel;
    wire [15:0] result;

    // Instantiating the ALU
    alu_16bit uut (
        .A(A), .B(B), .sel(sel), .result(result)
    );

    initial begin
        // Setup for Waveform (EDA Playground)
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_alu_16bit);

        // Test Data
        A = 16'h000F; // 15 in decimal
        B = 16'h0003; // 3 in decimal

        // Display Header
        $display("sel | Op Name     | Result");
        $display("--------------------------");

        // Looping through all 8 operations
        for (integer i = 0; i < 8; i = i + 1) begin
            sel = i;
            #10;
            case(sel)
                3'b000: $display("%b | NOR         | %h", sel, result);
                3'b001: $display("%b | NOT(A)      | %h", sel, result);
                3'b010: $display("%b | AND         | %h", sel, result);
                3'b011: $display("%b | SUB         | %h", sel, result);
                3'b100: $display("%b | NAND        | %h", sel, result);
                3'b101: $display("%b | Transfer(A) | %h", sel, result);
                3'b110: $display("%b | XNOR        | %h", sel, result);
                3'b111: $display("%b | ADD         | %h", sel, result);
            endcase
        end

        #10 $finish;
    end
endmodule


