module timer_core (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        tick,       
    input  wire        t_en,       
    input  wire [31:0] t_period,   
    output reg         done_pulse,
    output wire [31:0] t_count_val 
);

    reg [31:0] counter;

    assign t_count_val = counter;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            counter    <= 32'd0;
            done_pulse <= 1'b0;
        end else if (t_en && tick) begin
            if (counter >= t_period - 1) begin
                counter    <= 32'd0;
                done_pulse <= 1'b1;
            end else begin
                counter    <= counter + 1;
                done_pulse <= 1'b0;
            end
        end else begin
            done_pulse <= 1'b0; 
        end
    end
endmodule