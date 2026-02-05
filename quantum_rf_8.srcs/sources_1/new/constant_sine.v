`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/22/2026 03:14:04 PM
// Design Name: 
// Module Name: constant_sine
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


module constant_sine(
    input wire m00_axis_clk,
    input wire m00_axis_reset,
    input wire m00_axis_tready,
    output wire [255:0] m00_axis_tdata,
    output wire m00_axis_tvalid,
    output wire [3:0] led
    );
    
    reg [15:0] sample;
    reg [3:0] led_r;
    
    assign m00_axis_tdata = {16{sample}};
    assign m00_axis_tvalid = 1'b1;
    assign led = led_r;
   

    always @(posedge m00_axis_clk) begin
      sample <= 16'h7fff;
      led_r <= sample[15:12];
    end
    
endmodule

