module pwm_core (
    input  wire        clk,
    input  wire        rst_n,
    input  wire [31:0] pwm_period,
    input  wire [31:0] pwm0_duty,
    output reg         pwm_out0
);

    reg [31:0] counter;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            counter  <= 32'd0;
            pwm_out0 <= 1'b0;
        end else begin
            if (counter >= pwm_period - 1)
                counter <= 32'd0;
            else
                counter <= counter + 1;
                
            if (counter < pwm0_duty)
                pwm_out0 <= 1'b1;
            else
                pwm_out0 <= 1'b0;
        end
    end
endmodule