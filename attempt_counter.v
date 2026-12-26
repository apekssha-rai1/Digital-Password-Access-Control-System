module attempt_counter (             // attempt counter has 2 jobs that is to store number of incorrect passwords and to increment the counter 
    input clk,
    input reset,
    input clear,
    input wrong_attempt,         // we get its logic from fsm that tells how many wrong attempts were made based on that it will run the lockout 
    output reg [1:0] attempts,   // 2 bit bcz it can count only from 0-3 means 4th time it will be lockout and it stores how many incorrect attempts have occurred
   
);

    always @(posedge clk) begin
        if (reset)
            attempts <= 2'd0;

        else if (clear)
            attempts <= 2'd0;

        else if (wrong_attempt && attempts < 2'd3)
            attempts <= attempts + 1'b1;
    end
endmodule
