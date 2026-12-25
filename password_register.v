module password_register (
    input clk,
    input reset,
    input submit,
    input [15:0] password_in,
    output reg [15:0] password_out
);

    always @(posedge clk) begin
        if (reset)
            password_out <= 16'd0;

        else if (submit)
            password_out <= password_in;    // here password_out is internally stored 
    end

endmodule
