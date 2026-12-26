module lockout_timer #(                             

//When the user enters an incorrect password three times, the system enters lockout. 
    //The timer counts clock cycles during this period. Once the lockout time finishes, it sends a done signal to the FSM so the user can try again.
    
    parameter [31:0] LOCK_TIME = 32'd50000000
)(
    input clk,
    input reset,
    input start,
    output reg done
);

    reg [31:0] count;  //- Stores how many clock cycles have passed during lockout.
                       //It is 32 bits wide because we need to count up to 50 million.
   
    reg active;         //This tells us whether the timer is currently running.

    always @(posedge clk) begin

        if (reset) begin
            count <= 32'd0;
            active <= 1'b0;
            done <= 1'b0;
        end

        else begin
            done <= 1'b0;

            if (start && !active) begin  //if a start signal arrives while the timer is inactive, reset the count and start the timer.
                count <= 32'd0;     // lock time =5 means counter should count from 0-4 
                active <= 1'b1;
            end

            else if (active) begin

                if (count == LOCK_TIME - 1'b1) begin   // this is when the timer finishes 
                    count <= 32'd0;
                    active <= 1'b0;
                    done <= 1'b1;
                end

                else begin
                    count <= count + 1'b1;
                end

            end

        end

    end

endmodule
