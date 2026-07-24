`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/24/2026 04:08:48 PM
// Design Name: 
// Module Name: rainbow_phase
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module rainbow_phase(
    input clk,
    output red_led,
    output green_led,
    output blue_led
    );
    
    pulse #(.starting_stage(4'd0), .starting_brightness(16'd16383)) red_pulse(clk, red_led);
    pulse #(.starting_stage(4'd8), .starting_brightness(16'd0)) green_pulse(clk, green_led);
    pulse #(.starting_stage(4'd4), .starting_brightness(16'd0)) blue_pulse(clk, blue_led);
    
endmodule