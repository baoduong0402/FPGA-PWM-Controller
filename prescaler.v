module prescaler #(
    parameter DIV_FACTOR = 32'd50 
)(
    input  wire clk,
    input  wire rst_n,
    output reg  tick
);

    reg [31:0] counter;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            counter <= 32'd0;
            tick    <= 1'b0;
        end else begin
            if (counter >= DIV_FACTOR - 1) begin
                counter <= 32'd0;
                tick    <= 1'b1; 
            end else begin
                counter <= counter + 1;
                tick    <= 1'b0;
            end
        end
    end
endmodule