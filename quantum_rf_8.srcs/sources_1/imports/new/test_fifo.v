`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/15/2026 01:56:44 PM
// Design Name: 
// Module Name: test_fifo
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


module test_fifo(
    input wire [47:0] serrodyne_control,
    input wire fifo_read_clk,
    input wire valid,
    output wire [3:0] leds
    );
    
    reg [3:0] leds_r = 0;
    
    assign leds = leds_r;
    
    always @(posedge fifo_read_clk) begin
        if (serrodyne_control != 0 && valid) begin
            leds_r <= serrodyne_control[3:0];
        end else begin
            leds_r <= 4'b1001;
        end
    end
endmodule
