`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/15/2026 01:18:29 PM
// Design Name: 
// Module Name: mux_2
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


module mux(
    input wire [3:0] sel,
    input wire [3:0] a,
    input wire [3:0] b,
    input wire [3:0] c,
    input wire [3:0] d,
    input wire [3:0] e,
    output wire [3:0] leds
    );
    
    assign leds = (sel == 4'b0000) ? a :
                  (sel == 4'b0001) ? b :
                  (sel == 4'b0010) ? c :
                  (sel == 4'b0011) ? d : 
                  (sel == 4'b0100) ? e : 
                  (sel == 4'b0101) ? 4'b1010 : sel;
                  
endmodule