module lockout_timer #(
    parameter [31:0] LOCK_TIME = 32'd50000000
)(
    input clk,
    input reset,
    input start,
    output reg done
);

    reg [31:0] count;
    reg active;

    always @(posedge clk) begin

        if (reset) begin
            count <= 32'd0;
            active <= 1'b0;
            done <= 1'b0;
        end

        else begin
            done <= 1'b0;

            if (start && !active) begin
                count <= 32'd0;
                active <= 1'b1;
            end

            else if (active) begin

                if (count == LOCK_TIME - 1'b1) begin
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