module password_access_system #(
    parameter [15:0] CORRECT_PASSWORD = 16'h1234,
    parameter [31:0] LOCK_TIME = 32'd50000000
)(
    input clk,
    input reset,
    input submit,
    input [15:0] password_in,

    output unlock,
    output error,
    output locked,
    output [1:0] attempts
);

    wire [15:0] entered_password;
    wire correct;
    wire valid_bcd;

    wire capture_password;
    wire wrong_attempt;
    wire clear_attempts;
    wire start_lockout;

    wire lock_trigger;
    wire lock_done;

    password_register PR1 (
        .clk(clk),
        .reset(reset),
        .submit(capture_password),
        .password_in(password_in),
        .password_out(entered_password)
    );

    password_comparator #(
        .CORRECT_PASSWORD(CORRECT_PASSWORD)
    ) PC1 (
        .entered_password(entered_password),
        .correct(correct),
        .valid_bcd(valid_bcd)
    );

    attempt_counter AC1 (
        .clk(clk),
        .reset(reset),
        .clear(clear_attempts),
        .wrong_attempt(wrong_attempt),
        .attempts(attempts),
        .lock_trigger(lock_trigger)
    );

    lockout_timer #(
        .LOCK_TIME(LOCK_TIME)
    ) LT1 (
        .clk(clk),
        .reset(reset),
        .start(start_lockout),
        .done(lock_done)
    );

    fsm_controller FSM1 (
        .clk(clk),
        .reset(reset),
        .submit(submit),
        .correct(correct && valid_bcd),
        .lock_trigger(lock_trigger),
        .lock_done(lock_done),

        .capture_password(capture_password),
        .wrong_attempt(wrong_attempt),
        .clear_attempts(clear_attempts),
        .start_lockout(start_lockout),

        .unlock(unlock),
        .error(error),
        .locked(locked)
    );

endmodule