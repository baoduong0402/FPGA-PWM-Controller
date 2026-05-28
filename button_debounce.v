module button_debounce #(
    parameter WAIT_TIME = 32'd500_000 
)(
    input  wire clk,
    input  wire rst_n,
    input  wire btn_in,     
    output reg  btn_pulse   
);
    reg [1:0] sync;
    reg [31:0] counter;
    reg state;
    reg state_prev;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sync       <= 2'b11; 
            counter    <= 32'd0;
            state      <= 1'b1;
            state_prev <= 1'b1;
            btn_pulse  <= 1'b0;
        end else begin
            sync <= {sync[0], btn_in};
            if (sync[1] == state) begin
                counter <= 32'd0;
            end else begin
                counter <= counter + 1;
                if (counter >= WAIT_TIME) begin
                    state   <= sync[1];
                    counter <= 32'd0;
                end
            end
            state_prev <= state;
            if (state_prev == 1'b1 && state == 1'b0)
                btn_pulse <= 1'b1;
            else
                btn_pulse <= 1'b0;
        end
    end
endmodule