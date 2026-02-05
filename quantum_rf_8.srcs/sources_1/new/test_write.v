`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/21/2026 12:52:52 PM
// Design Name: 
// Module Name: test_write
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


module test_write(
    input wire clk,
    input wire wr_ack,
    output wire [3:0] led
    );
    
    reg [3:0] led_r = 4'b0001;
    reg [3:0] count = 0;
    
    assign led = led_r;
    
    always @(posedge clk) begin
      if (wr_ack) begin
        led_r <= count + 1;
        count <= count + 1;
      end
    end
    
endmodule
