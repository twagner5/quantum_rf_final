`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/21/2026 04:11:20 PM
// Design Name: 
// Module Name: serrodyne_multiplier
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


module serrodyne_multiplier(
    input wire clk,
    input wire rst,
    input wire [47:0] serrodyne_control,
    input wire serrodyne_valid,
    output wire sig_valid,
    output wire [527:0] fifo_serrodyne_write
    );
    
    reg [527:0] fifo_r;
    reg sig_valid_r;
    
    assign fifo_serrodyne_write = fifo_r;
    assign sig_valid = sig_valid_r;
    
    always @(posedge clk) begin
      if (rst) begin
        fifo_r <= 0;
        sig_valid_r <= 0;
      end else if (serrodyne_valid) begin
        fifo_r <= {serrodyne_control[47:32],
                   serrodyne_control[31:0],
                   serrodyne_control[31:0] << 1,
                   serrodyne_control[31:0] * 3,
                   serrodyne_control[31:0] << 2,
                   serrodyne_control[31:0] * 5,
                   serrodyne_control[31:0] * 6,
                   serrodyne_control[31:0] * 7,
                   serrodyne_control[31:0] << 3,
                   serrodyne_control[31:0] * 9,
                   serrodyne_control[31:0] * 10,
                   serrodyne_control[31:0] * 11,
                   serrodyne_control[31:0] * 12,
                   serrodyne_control[31:0] * 13,
                   serrodyne_control[31:0] * 14,
                   serrodyne_control[31:0] * 15,
                   serrodyne_control[31:0] << 4};
        sig_valid_r <= 1'b1;
      end else begin
        sig_valid_r <= 0;
      end
    end
    
endmodule
