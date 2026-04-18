module and_gate (
    input wire a,
    input wire b,
    output wire y
);
    // Dataflow modeling for an AND gate
    assign y = a & b;
endmodule