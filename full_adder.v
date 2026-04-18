module full_adder_nand (
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    // Internal wires for gate connections
    wire w1, w2, w3, w4, w5, w6, w7;

    // First Half Adder logic using NAND gates
    nand g1(w1, a, b);
    nand g2(w2, a, w1);
    nand g3(w3, b, w1);
    nand g4(w4, w2, w3); // w4 is (a ^ b)

    // Second Half Adder logic
    nand g5(w5, w4, cin);
    nand g6(w6, w4, w5);
    nand g7(w7, cin, w5);
    
    // Final Outputs
    nand g8(sum, w6, w7);  // Sum = (a ^ b ^ cin)
    nand g9(cout, w1, w5); // Cout = (a.b + cin(a^b))

endmodule