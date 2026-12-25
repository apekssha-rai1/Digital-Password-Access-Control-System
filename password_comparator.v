module password_comparator #(
    parameter [15:0] CORRECT_PASSWORD = 16'h1234
)(
    input [15:0] entered_password,
    output correct,
    output valid_bcd
);

    wire [3:0] d0, d1, d2, d3;

    assign d0 = entered_password[3:0];
    assign d1 = entered_password[7:4];
    assign d2 = entered_password[11:8];
    assign d3 = entered_password[15:12];

    assign valid_bcd = (d0 <= 4'd9) &&
                       (d1 <= 4'd9) &&
                       (d2 <= 4'd9) &&
                       (d3 <= 4'd9);

    assign correct = (entered_password == CORRECT_PASSWORD) &&
                     valid_bcd;

endmodule