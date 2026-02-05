`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/29/2026 04:09:21 PM
// Design Name: 
// Module Name: bram_chirp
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


module bram_chirp(
    input wire [15:0] bram_1,
    input wire [15:0] bram_2,
    input wire [15:0] bram_3,
    input wire [15:0] bram_4,
    input wire [15:0] bram_5,
    input wire [15:0] bram_6,
    input wire [15:0] bram_7,
    input wire [15:0] bram_8,
    input wire [15:0] bram_9,
    input wire [15:0] bram_10,
    input wire [15:0] bram_11,
    input wire [15:0] bram_12,
    input wire [15:0] bram_13,
    input wire [15:0] bram_14,
    input wire [15:0] bram_15,
    input wire [15:0] bram_16,
    input wire m00_axis_tready,
    input wire m00_axis_clk,
    output wire [255:0] m00_axis_tdata,
    output wire m00_axis_tvalid
    );
    
    reg [255:0] m00_axis_tdata_r;
    
    assign m00_axis_tvalid = 1'b1;
    assign m00_axis_tdata = m00_axis_tdata_r;
    
    always @(posedge m00_axis_clk) begin
      m00_axis_tdata_r <= {bram_16, bram_15, bram_14, bram_13, bram_12, bram_11, bram_10, bram_9, bram_8, bram_7, bram_6, bram_5, bram_4, bram_3, bram_2, bram_1};
    end
endmodule
