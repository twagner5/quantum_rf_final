`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/22/2026 01:26:01 PM
// Design Name: 
// Module Name: serrodyne_wrapper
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


module serrodyne_wrapper(
    input wire [47:0] serrodyne_control,
    input wire sig_valid,
    input wire m00_axis_clk,
    input wire sig_rst,
      
    input wire  m00_axis_tready,
    output wire  m00_axis_tvalid,
    output wire [255:0] m00_axis_tdata,
    output wire [3:0] led
    );
    
    serrodyne serrodyne_sig (
    .serrodyne_control(serrodyne_control),
    .sig_valid(sig_valid),
    .sig_clk(m00_axis_clk),
    .sig_rst(sig_rst),
    .m00_axis_tready(m00_axis_tready),
    .m00_axis_tvalid(m00_axis_tvalid),
    .m00_axis_tdata(m00_axis_tdata)
    );
    
    assign led = 54'b0110;
    
endmodule
