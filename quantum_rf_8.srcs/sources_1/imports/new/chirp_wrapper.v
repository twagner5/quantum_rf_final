`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/23/2026 02:02:47 PM
// Design Name: 
// Module Name: chirp_wrapper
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


module chirp_wrapper(
    input wire [95:0] chirp_control,
      input wire sig_valid,
      input wire m00_axis_clk,
      input wire m01_axis_clk,
      input wire sig_rst,
      
      input wire  m00_axis_tready,
      output wire  m00_axis_tvalid,
      output wire [255:0] m00_axis_tdata,
      
      input wire  m01_axis_tready,
      output wire  m01_axis_tvalid,
      output wire [255:0] m01_axis_tdata,
      output wire [3:0] led
    );
    
    assign led = 4'b1100;

    chirp_sin chirp_sig (
    .chirp_control(chirp_control),
    .sig_valid(sig_valid),
    .sig_clk(m00_axis_clk),
    .sig_rst(sig_rst),
    .m00_axis_tready(m00_axis_tready),
    .m00_axis_tvalid(m00_axis_tvalid),
    .m00_axis_tdata(m00_axis_tdata),
    .m01_axis_tready(m01_axis_tready),
    .m01_axis_tvalid(m01_axis_tvalid),
    .m01_axis_tdata(m01_axis_tdata)
    );
endmodule
