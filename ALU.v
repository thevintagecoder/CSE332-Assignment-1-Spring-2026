module alu_16bit (
    input [15:0] A,          // 16-bit Input A
    input [15:0] B,          // 16-bit Input B
    input [2:0] sel,         // 3-bit Operation Select
    output [15:0] result     // 16-bit Output
);

    // Using nested ternary operators for dataflow modeling
    assign result = (sel == 3'b000) ? ~(A | B) :       // a. NOR
                    (sel == 3'b001) ? ~A :             // b. NOT (A)
                    (sel == 3'b010) ? (A & B) :        // c. AND
                    (sel == 3'b011) ? (A - B) :        // d. SUB
                    (sel == 3'b100) ? ~(A & B) :       // e. NAND
                    (sel == 3'b101) ? A :              // f. Transfer (A)
                    (sel == 3'b110) ? ~(A ^ B) :       // g. XNOR
                    (sel == 3'b111) ? (A + B) :        // h. ADD
                    16'b0;                             // Default case

endmodule


// module alu_16bit (
//     input [15:0] A,
//     input [15:0] B,
//     input [2:0] sel,
//     output reg [15:0] result // 'reg' is required for procedural blocks
// );

//     always @(*) begin
//         case (sel)
//             3'b000: result = ~(A | B);   // a. NOR
//             3'b001: result = ~A;         // b. NOT (A)
//             3'b010: result = (A & B);    // c. AND
//             3'b011: result = (A - B);    // d. SUB
//             3'b100: result = ~(A & B);   // e. NAND
//             3'b101: result = A;          // f. Transfer (A)
//             3'b110: result = ~(A ^ B);   // g. XNOR
//             3'b111: result = (A + B);    // h. ADD
//             default: result = 16'b0;     // Default/Safe state
//         endcase
//     end

// endmodule **//