//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2025.1 (lin64) Build 6140274 Wed May 21 22:58:25 MDT 2025
//Date        : Fri Jan 30 16:44:28 2026
//Host        : eecs-digital-40 running 64-bit Ubuntu 24.04.3 LTS
//Command     : generate_target design_1_wrapper.bd
//Design      : design_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_1_wrapper
   (dac0_clk_0_clk_n,
    dac0_clk_0_clk_p,
    dac2_clk_0_clk_n,
    dac2_clk_0_clk_p,
    led,
    sw,
    sysref_in_0_diff_n,
    sysref_in_0_diff_p);
  input dac0_clk_0_clk_n;
  input dac0_clk_0_clk_p;
  input dac2_clk_0_clk_n;
  input dac2_clk_0_clk_p;
  output [3:0]led;
  input [3:0]sw;
  input sysref_in_0_diff_n;
  input sysref_in_0_diff_p;

  wire dac0_clk_0_clk_n;
  wire dac0_clk_0_clk_p;
  wire dac2_clk_0_clk_n;
  wire dac2_clk_0_clk_p;
  wire [3:0]led;
  wire [3:0]sw;
  wire sysref_in_0_diff_n;
  wire sysref_in_0_diff_p;

  design_1 design_1_i
       (.dac0_clk_0_clk_n(dac0_clk_0_clk_n),
        .dac0_clk_0_clk_p(dac0_clk_0_clk_p),
        .dac2_clk_0_clk_n(dac2_clk_0_clk_n),
        .dac2_clk_0_clk_p(dac2_clk_0_clk_p),
        .led(led),
        .sw(sw),
        .sysref_in_0_diff_n(sysref_in_0_diff_n),
        .sysref_in_0_diff_p(sysref_in_0_diff_p));
endmodule
