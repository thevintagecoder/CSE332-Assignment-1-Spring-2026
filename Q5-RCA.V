// Question 4: 1-Bit Full Adder using NAND gates (As mentioned)
module full_adder_nand (
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    wire w1, w2, w3, w4, w5, w6, w7;

    nand g1(w1, a, b);
    nand g2(w2, a, w1);
    nand g3(w3, b, w1);
    nand g4(w4, w2, w3); // a ^ b

    nand g5(w5, w4, cin);
    nand g6(w6, w4, w5);
    nand g7(w7, cin, w5);
    
    nand g8(sum, w6, w7);  // Sum
    nand g9(cout, w1, w5); // Cout
endmodule

// Question 5: 8-Bit Ripple Carry Adder
module rca_8bit (
    input [7:0] A,
    input [7:0] B,
    input cin,
    output [7:0] sum,
    output cout
);
    // Internal carry wires to connect the bits
    wire c1, c2, c3, c4, c5, c6, c7;

    // Instantiating the 1-bit full adder module from Question 4 exactly 8 times
    full_adder_nand fa0 (.a(A[0]), .b(B[0]), .cin(cin), .sum(sum[0]), .cout(c1));
    full_adder_nand fa1 (.a(A[1]), .b(B[1]), .cin(c1),  .sum(sum[1]), .cout(c2));
    full_adder_nand fa2 (.a(A[2]), .b(B[2]), .cin(c2),  .sum(sum[2]), .cout(c3));
    full_adder_nand fa3 (.a(A[3]), .b(B[3]), .cin(c3),  .sum(sum[3]), .cout(c4));
    full_adder_nand fa4 (.a(A[4]), .b(B[4]), .cin(c4),  .sum(sum[4]), .cout(c5));
    full_adder_nand fa5 (.a(A[5]), .b(B[5]), .cin(c5),  .sum(sum[5]), .cout(c6));
    full_adder_nand fa6 (.a(A[6]), .b(B[6]), .cin(c6),  .sum(sum[6]), .cout(c7));
    full_adder_nand fa7 (.a(A[7]), .b(B[7]), .cin(c7),  .sum(sum[7]), .cout(cout));

endmodule