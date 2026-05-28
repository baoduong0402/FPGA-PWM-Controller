`timescale 1ns / 1ps

module tb_system_full();

    reg clk;
    reg rst_n;
    reg btn_up_raw;
    reg btn_down_raw;
    reg btn_mode_raw;
    
    wire pwm_out0;

    timer_pwm_top uut (
        .clk(clk),
        .rst_n(rst_n),
        .btn_up_raw(btn_up_raw),
        .btn_down_raw(btn_down_raw),
        .btn_mode_raw(btn_mode_raw),
        .pwm_out0(pwm_out0)
    );

    always #10 clk = ~clk;

    initial begin
        clk = 0; rst_n = 0; 
        btn_up_raw = 1; btn_down_raw = 1; btn_mode_raw = 0; 
        
        #100 rst_n = 1;
        #500;

        // Bấm UP
        btn_up_raw = 0; 
        #2000 btn_up_raw = 1; 

        #5000;

        // Chuyển Mode và bấm DOWN
        btn_mode_raw = 1;
        #100;
        btn_down_raw = 0;
        #2000 btn_down_raw = 1;

        #10000;
        $stop;
    end

endmodule