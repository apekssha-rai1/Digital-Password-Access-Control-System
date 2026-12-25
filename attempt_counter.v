module attempt_counter (
    input clk,
    input reset,
    input clear,
    input wrong_attempt,
    output reg [1:0] attempts,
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