module up_down_counter (
    input clk,
    input rst,
    input en,           // Enable signal
    input up_down,      // 1 for Up, 0 for Down
    output reg [7:0] count
);

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            count <= 8'b00000000;
        end else if (en) begin
            if (up_down)
                count <= count + 1'b1; // Increment
            else
                count <= count - 1'b1; // Decrement
        end
        // Note: If 'en' is 0, the count remains unchanged automatically
    end

endmodule