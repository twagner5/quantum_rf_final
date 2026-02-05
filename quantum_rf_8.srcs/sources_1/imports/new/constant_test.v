`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/19/2026 12:20:04 PM
// Design Name: 
// Module Name: constant_test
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


module constant_test(
    input wire m00_axis_clk,
    input wire m00_axis_reset,
    input wire m00_axis_tready,
    output wire [255:0] m00_axis_tdata,
    output wire m00_axis_tvalid,
    output wire [3:0] led
    );
    
    reg [15:0] sample;
    reg [3:0] led_r;
    reg [4:0] count;
    reg [4:0] count_ctrl = 5'b01111;
    
    assign m00_axis_tdata = {16{sample}};
    assign m00_axis_tvalid = 1'b1;
    assign led = led_r;
    
//    always @(posedge m00_axis_clk) begin
//      if (m00_axis_reset) begin
//        count <= 0;
//        sample <= 16'h0000;
//        led_r <= 4'b0010;
//      end else if (sig_valid) begin
//        count_ctrl <= cnt_control;
//        led_r <= 4'b1101;
//      end else begin
//        if (count == 0) begin
//          sample <= 16'h7fff;
//          count <= count + 1;
//        end else if (count == count_ctrl) begin
//          sample <= 16'h8000;
//          led_r <= sample[15:12];
//          count <= count + 1;
//        end else if (count == (count_ctrl << 1)) begin
//          count <= 0;
//        end else begin
//          count <= count + 1;
//        end
//      end
//    end

      always @(posedge m00_axis_clk) begin
        sample <= 16'h7fff;
        led_r <= sample[15:12];
      end
    
endmodule
