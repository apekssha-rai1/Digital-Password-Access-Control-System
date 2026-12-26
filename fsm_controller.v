module fsm_controller (

    input clk,
    input reset,
    input submit,
    input correct,
    input [1:0] attempts,
    input lock_done,

    output reg capture_password,
    output reg wrong_attempt,
    output reg clear_attempts,
    output reg start_lockout,

    output reg unlock,
    output reg error,
    output reg locked

);

    parameter IDLE     = 3'd0;
    parameter INPUT    = 3'd1;
    parameter CHECK    = 3'd2;
    parameter UNLOCK   = 3'd3;
    parameter ERROR    = 3'd4;
    parameter LOCKOUT  = 3'd5;

    reg [2:0] state;
    reg [2:0] next_state;

    // State register
    always @(posedge clk) begin
        if (reset)
            state <= IDLE;
        else
            state <= next_state;
    end

    // Next-state logic
    always @(*) begin

        next_state = state;

        case (state)

            IDLE: begin
                next_state = INPUT;
            end

            INPUT: begin
                if (submit)
                    next_state = CHECK;
            end

            CHECK: begin
               if (correct)
                    next_state = UNLOCK;

               else if (attempts == 2'd2)
                             next_state = LOCKOUT;

                else
                    next_state = ERROR;
                
            end

            UNLOCK: begin
                next_state = IDLE;
            end

            ERROR: begin
                next_state = INPUT;
            end

            LOCKOUT: begin
                     locked = 1'b1;
                     start_lockout = 1'b1;

                      if (lock_done)
                             clear_attempts = 1'b1;
            end
            
            default: begin
                next_state = IDLE;
            end

        endcase

    end

    // Output logic
    always @(*) begin

        capture_password = 1'b0;
        wrong_attempt = 1'b0;
        clear_attempts = 1'b0;
        start_lockout = 1'b0;

        unlock = 1'b0;
        error = 1'b0;
        locked = 1'b0;

        case (state)

            INPUT: begin
                capture_password = submit;
            end

            CHECK: begin
                if (!correct)
                    wrong_attempt = 1'b1;
            end

            UNLOCK: begin
                unlock = 1'b1;
                clear_attempts = 1'b1;
            end

            ERROR: begin
                error = 1'b1;
            end

            LOCKOUT: begin
                locked = 1'b1;
                start_lockout = 1'b1;
            end

        endcase

    end

endmodule
