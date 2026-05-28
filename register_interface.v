module register_interface (
    input  wire        clk,
    input  wire        rst_n,
    // Bus Interface (Dự phòng SoC)
    input  wire [7:0]  addr,
    input  wire [31:0] wdata,
    input  wire        we,
    output reg  [31:0] rdata,
    // Hardware Inputs
    input  wire        btn_up_pulse,   
    input  wire        btn_down_pulse, 
    input  wire        btn_mode,       
    input  wire        done_pulse,     
    // Outputs to Cores
    output wire [31:0] pwm_period,
    output wire [31:0] pwm0_duty
);

    reg [31:0] pwm_period_reg;
    reg [31:0] pwm0_duty_reg;
    
    localparam DUTY_STEP   = 32'd50;
    localparam PERIOD_STEP = 32'd100;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            pwm_period_reg <= 32'd1000; 
            pwm0_duty_reg  <= 32'd500;  
        end else begin
            if (we) begin
                if (addr == 8'h18) pwm_period_reg <= wdata;
                if (addr == 8'h1C) pwm0_duty_reg  <= wdata;
            end else if (btn_up_pulse) begin
                if (btn_mode == 1'b0) begin 
                    if (pwm0_duty_reg + DUTY_STEP <= pwm_period_reg)
                        pwm0_duty_reg <= pwm0_duty_reg + DUTY_STEP;
                end else begin              
                    pwm_period_reg <= pwm_period_reg + PERIOD_STEP;
                end
            end else if (btn_down_pulse) begin
                if (btn_mode == 1'b0) begin 
                    if (pwm0_duty_reg >= DUTY_STEP)
                        pwm0_duty_reg <= pwm0_duty_reg - DUTY_STEP;
                end else begin              
                    if (pwm_period_reg > PERIOD_STEP)
                        pwm_period_reg <= pwm_period_reg - PERIOD_STEP;
                end
            end else if (done_pulse) begin
                // Tự động thay đổi Duty để tạo hiệu ứng
                if (pwm0_duty_reg < pwm_period_reg)
                    pwm0_duty_reg <= pwm0_duty_reg + 1;
            end
        end
    end

    assign pwm_period = pwm_period_reg;
    assign pwm0_duty  = pwm0_duty_reg;

endmodule