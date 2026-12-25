module attempt_counter (
    input clk,
    input reset,
    input clear,
    input wrong_attempt,         // delte it
    output reg [1:0] attempts,   // 2 bit bcz it can count only from 0-3 means 4th time it will be lockout and it stores how many incorrect attempts have occurred
    output lock_trigger
);

    always @(posedge clk) begin
        if (reset)
            attempts <= 2'd0;

        else if (clear)
            attempts <= 2'd0;

        else if (wrong_attempt && attempts < 2'd3)
            attempts <= attempts + 1'b1;
    end

    assign lock_trigger = (attempts == 2'd3);

endmodule
