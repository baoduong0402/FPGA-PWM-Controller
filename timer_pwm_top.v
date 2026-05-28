module timer_pwm_top (
    input  wire clk,            
    input  wire rst_n,          
    input  wire btn_up_raw,     
    input  wire btn_down_raw,   
    input  wire btn_mode_raw,   
    output wire pwm_out0        
);

    wire btn_up_clean;
    wire btn_down_clean;
    wire tick_sig;
    wire done_pulse_sig;
    wire [31:0] pwm_period_sig;
    wire [31:0] pwm0_duty_sig;
    
    button_debounce u_deb_up (
        .clk(clk), .rst_n(rst_n),
        .btn_in(btn_up_raw), .btn_pulse(btn_up_clean)
    );

    button_debounce u_deb_down (
        .clk(clk), .rst_n(rst_n),
        .btn_in(btn_down_raw), .btn_pulse(btn_down_clean)
    );

    prescaler u_prescaler (
        .clk(clk), .rst_n(rst_n),
        .tick(tick_sig)
    );

    timer_core u_timer (
        .clk(clk), .rst_n(rst_n),
        .tick(tick_sig),
        .t_en(1'b1),               
        .t_period(32'd10_000),     
        .done_pulse(done_pulse_sig),
        .t_count_val()             
    );

    register_interface u_reg (
        .clk(clk), .rst_n(rst_n),
        .addr(8'd0), .wdata(32'd0), .we(1'b0), 
        .btn_up_pulse(btn_up_clean),
        .btn_down_pulse(btn_down_clean),
        .btn_mode(btn_mode_raw),
        .done_pulse(done_pulse_sig),
        .pwm_period(pwm_period_sig),
        .pwm0_duty(pwm0_duty_sig)
    );

    pwm_core u_pwm (
        .clk(clk), .rst_n(rst_n),
        .pwm_period(pwm_period_sig),
        .pwm0_duty(pwm0_duty_sig),
        .pwm_out0(pwm_out0)
    );

endmodule