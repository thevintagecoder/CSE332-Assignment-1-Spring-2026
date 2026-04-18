module usr_4bit (
    input clk,
    input rst,
    input [1:0] select,
    input [3:0] p_in,
    input s_left_in,
    input s_right_in,
    output reg [3:0] q
);

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            q <= 4'b0000;
        end else begin
            case (select)
                2'b00: q <= q;                    // Hold
                2'b01: q <= {s_right_in, q[3:1]}; // Shift Right
                2'b10: q <= {q[2:0], s_left_in};  // Shift Left
                2'b11: q <= p_in;                 // Parallel Load
                default: q <= q;
            endcase
        end
    end

endmodule