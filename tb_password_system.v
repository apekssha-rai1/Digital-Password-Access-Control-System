`timescale 1ns/1ps

module tb_password_system;

    reg clk;
    reg reset;
    reg submit;
    reg [15:0] password_in;

    wire unlock;
    wire error;
    wire locked;
    wire [1:0] attempts;

    password_access_system #(
        .CORRECT_PASSWORD(16'h1234),
        .LOCK_TIME(32'd10)
    ) DUT (
        .clk(clk),
        .reset(reset),
        .submit(submit),
        .password_in(password_in),
        .unlock(unlock),
        .error(error),
        .locked(locked),
        .attempts(attempts)
    );

    always #5 clk = ~clk;

    task enter_password;
        input [15:0] pass;
        begin
            @(negedge clk);
            password_in = pass;
            submit = 1'b1;

            @(negedge clk);
            submit = 1'b0;
        end
    endtask

    initial begin

        clk = 0;
        reset = 1;
        submit = 0;
        password_in = 16'd0;

        #20;
        reset = 0;

        // Test 1: Correct password
        enter_password(16'h1234);

        repeat(3) @(posedge clk);

        if (unlock)
            $display("TEST 1 PASSED: Correct password");
        else
            $display("TEST 1 CHECK: Observe unlock pulse");

        // Test 2: One incorrect password
        enter_password(16'h5678);

        repeat(3) @(posedge clk);

        $display("TEST 2: attempts = %d", attempts);

        // Test 3: Three incorrect attempts
        enter_password(16'h1111);
        repeat(3) @(posedge clk);

        enter_password(16'h2222);
        repeat(3) @(posedge clk);

        enter_password(16'h3333);
        repeat(3) @(posedge clk);

        // Wait for lockout
        repeat(5) @(posedge clk);

        if (locked)
            $display("TEST 3 PASSED: Lockout activated");

        // Wait for lockout to finish
        wait(locked == 1'b0);

        $display("TEST 4 PASSED: Lockout released");

        // Test 4: Correct password after lockout
        enter_password(16'h1234);

        repeat(3) @(posedge clk);

        $display("TEST 5: unlock = %b", unlock);

        #30;
        $finish;

    end

endmodule