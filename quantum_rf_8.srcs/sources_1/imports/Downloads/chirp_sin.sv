`timescale 1ns / 1ps
`default_nettype none

module chirp_sin 
    (
      input wire [95:0] chirp_control,
      input wire sig_valid,
      input wire sig_clk,
      input wire sig_rst,
      
      input wire  m00_axis_tready,
      output logic  m00_axis_tvalid,
      output logic [255:0] m00_axis_tdata,
      
      input wire  m01_axis_tready,
      output logic  m01_axis_tvalid,
      output logic [255:0] m01_axis_tdata,
      output logic [3:0] led
    );

  logic signed [31:0] f_0 = 32'sb0;
  logic signed [31:0] f_1 = 32'sb0;
  logic signed [31:0] f_step = 32'sb0;
  
  logic signed [31:0] freq_accumulator_0;
  logic [31:0] phase_accumulator_0;
  logic signed [31:0] freq_pipe_0 [16:0];
  logic [31:0] phase_pipe_0 [16:0];
  
  logic signed [31:0] freq_accumulator_1;
  logic [31:0] phase_accumulator_1;
  logic signed [31:0] freq_pipe_1 [16:0];
  logic [31:0] phase_pipe_1 [16:0];
  
  logic chirp_valid = 1'b0;

  logic signed [15:0] sin_lut [16383:0];
  logic signed [15:0] cos_lut [16383:0];
  
  initial begin
    $readmemh("sin_lut.mem", sin_lut);
    $readmemh("cos_lut.mem", cos_lut);
  end

  always_comb begin
    freq_pipe_0[0] = freq_accumulator_0;
    phase_pipe_0[0] = phase_accumulator_0;
    for (int i=0; i<16; i=i+1) begin
      if (freq_pipe_0[i] >= f_1) begin
        freq_pipe_0[i+1] = f_0;
        freq_pipe_1[i+1] = f_0;
      end else begin
        freq_pipe_0[i+1] = freq_pipe_0[i] + f_step;
        freq_pipe_1[i+1] = freq_pipe_1[i] + f_step;
      end
      phase_pipe_0[i+1] = phase_pipe_0[i] + freq_pipe_0[i];
      phase_pipe_1[i+1] = phase_pipe_1[i] + freq_pipe_1[i];
    end
  end
  
//  always_comb begin
//    phase_pipe_0[0] = phase_accumulator_0;
//    phase_pipe_1[0] = phase_accumulator_1;
//    for (int i=0; i<16; i=i+1) begin
//      phase_pipe_0[i+1] = phase_pipe_0[i] + f_step;
//      phase_pipe_1[i+1] = phase_pipe_1[i] + f_step;
//    end
//  end
  
//  assign m00_axis_tdata = {16{16'h7fff}};
//  assign m00_axis_tvalid = 1'b1;
//  assign m01_axis_tdata = {16{16'h7fff}};
//  assign m01_axis_tvalid = 1'b1;

  always_ff @(posedge sig_clk) begin
    if (sig_rst) begin
      f_0 <= 32'sb0;
      f_1 <= 32'sb0;
      f_step <= 32'sb0;
      freq_accumulator_0 <= 32'sb0;
      phase_accumulator_0 <= 32'b0;
      freq_accumulator_1 <= 32'sb0;
      phase_accumulator_1 <= 32'b0;
      chirp_valid <= 1'b0;
      m00_axis_tvalid <= 1'b0;
      m00_axis_tdata <= 0; 
      m01_axis_tvalid <= 1'b0;
      m01_axis_tdata <= 0;
//      led <= 4'b0001;
    end else if (sig_valid) begin
      freq_accumulator_0 <= chirp_control[31:0];
      phase_accumulator_0 <= 32'b0;
      freq_accumulator_1 <= chirp_control[31:0];
      phase_accumulator_1 <= 32'b0;
      f_0 <= chirp_control[95:64];
      f_1 <= chirp_control[63:32];
      f_step <= chirp_control[31:0];
      chirp_valid <= 1'b1;
      m00_axis_tvalid <= 1'b0;
      m00_axis_tdata <= 256'b0;
      m01_axis_tvalid <= 1'b0;
      m01_axis_tdata <= 256'b0;
//      led <= 4'b1000;
    end else if (chirp_valid && m00_axis_tready && m01_axis_tready) begin
      freq_accumulator_0 <= freq_pipe_0[16];
      phase_accumulator_0 <= phase_pipe_0[16];
      freq_accumulator_1 <= freq_pipe_1[16];
      phase_accumulator_1 <= phase_pipe_1[16];
      m00_axis_tdata[15:0] <= cos_lut[phase_pipe_0[0][31:18]];
      m00_axis_tdata[31:16] <= cos_lut[phase_pipe_0[1][31:18]];
      m00_axis_tdata[47:32] <= cos_lut[phase_pipe_0[2][31:18]];
      m00_axis_tdata[63:48] <= cos_lut[phase_pipe_0[3][31:18]];
      m00_axis_tdata[79:64] <= cos_lut[phase_pipe_0[4][31:18]];
      m00_axis_tdata[95:80] <= cos_lut[phase_pipe_0[5][31:18]];
      m00_axis_tdata[111:96] <= cos_lut[phase_pipe_0[6][31:18]];
      m00_axis_tdata[127:112] <= cos_lut[phase_pipe_0[7][31:18]];
      m00_axis_tdata[143:128] <= cos_lut[phase_pipe_0[8][31:18]];
      m00_axis_tdata[159:144] <= cos_lut[phase_pipe_0[9][31:18]];
      m00_axis_tdata[175:160] <= cos_lut[phase_pipe_0[10][31:18]];
      m00_axis_tdata[191:176] <= cos_lut[phase_pipe_0[11][31:18]];
      m00_axis_tdata[207:192] <= cos_lut[phase_pipe_0[12][31:18]];
      m00_axis_tdata[223:208] <= cos_lut[phase_pipe_0[13][31:18]];
      m00_axis_tdata[239:224] <= cos_lut[phase_pipe_0[14][31:18]];
      m00_axis_tdata[255:240] <= cos_lut[phase_pipe_0[15][31:18]];
      m01_axis_tdata[15:0] <= sin_lut[phase_pipe_1[0][31:18]];
      m01_axis_tdata[31:16] <= sin_lut[phase_pipe_1[1][31:18]];
      m01_axis_tdata[47:32] <= sin_lut[phase_pipe_1[2][31:18]];
      m01_axis_tdata[63:48] <= sin_lut[phase_pipe_1[3][31:18]];
      m01_axis_tdata[79:64] <= sin_lut[phase_pipe_1[4][31:18]];
      m01_axis_tdata[95:80] <= sin_lut[phase_pipe_1[5][31:18]];
      m01_axis_tdata[111:96] <= sin_lut[phase_pipe_1[6][31:18]];
      m01_axis_tdata[127:112] <= sin_lut[phase_pipe_1[7][31:18]];
      m01_axis_tdata[143:128] <= sin_lut[phase_pipe_1[8][31:18]];
      m01_axis_tdata[159:144] <= sin_lut[phase_pipe_1[9][31:18]];
      m01_axis_tdata[175:160] <= sin_lut[phase_pipe_1[10][31:18]];
      m01_axis_tdata[191:176] <= sin_lut[phase_pipe_1[11][31:18]];
      m01_axis_tdata[207:192] <= sin_lut[phase_pipe_1[12][31:18]];
      m01_axis_tdata[223:208] <= sin_lut[phase_pipe_1[13][31:18]];
      m01_axis_tdata[239:224] <= sin_lut[phase_pipe_1[14][31:18]];
      m01_axis_tdata[255:240] <= sin_lut[phase_pipe_1[15][31:18]];
      m00_axis_tvalid <= 1'b1;
      m01_axis_tvalid <= 1'b1;
//      led <= cos_lut[18][3:0];
    end else begin
      m00_axis_tdata <= {16{16'h7fff}};
      m01_axis_tdata <= {16{16'h7fff}};
      m00_axis_tvalid <= 1'b0;
      m01_axis_tvalid <= 1'b0;
//      led <= cos_lut[0][3:0];
    end
  end
  
  logic [15:0] led_r;
  
  assign led = led_r[3:0];
  
  xilinx_single_port_ram_read_first #(
    .RAM_WIDTH(16),                       // Specify RAM data width
    .RAM_DEPTH(16384),                     // Specify RAM depth (number of entries)
    .RAM_PERFORMANCE("HIGH_PERFORMANCE"), // Select "HIGH_PERFORMANCE" or "LOW_LATENCY" 
    .INIT_FILE("cos_lut.mem")          // Specify name/location of RAM initialization file if using one (leave blank if not)
  ) led_brom (
    .addra(0),     // Address bus, width determined from RAM_DEPTH
    .dina(0),       // RAM input data, width determined from RAM_WIDTH
    .clka(sig_clk),       // Clock
    .wea(0),         // Write enable
    .ena(1),         // RAM Enable, for additional power savings, disable port when not in use
    .rsta(sig_rst),       // Output reset (does not affect memory contents)
    .regcea(1),   // Output register enable
    .douta(led_r)      // RAM output data, width determined from RAM_WIDTH
  );
  
//  genvar i;
//  generate
//    for (i=0; i<16; i=i+1) begin: cos_gen_var
//      xilinx_single_port_ram_read_first #(
//        .RAM_WIDTH(16),                       // Specify RAM data width
//        .RAM_DEPTH(16384),                     // Specify RAM depth (number of entries)
//        .RAM_PERFORMANCE("HIGH_PERFORMANCE"), // Select "HIGH_PERFORMANCE" or "LOW_LATENCY" 
//        .INIT_FILE("cos_lut.mem")          // Specify name/location of RAM initialization file if using one (leave blank if not)
//      ) whatever_cos (
//        .addra(phase_pipe_1[i][31:18]),     // Address bus, width determined from RAM_DEPTH
//        .dina(0),       // RAM input data, width determined from RAM_WIDTH
//        .clka(sig_clk),       // Clock
//        .wea(0),         // Write enable
//        .ena(1),         // RAM Enable, for additional power savings, disable port when not in use
//        .rsta(sig_rst),       // Output reset (does not affect memory contents)
//        .regcea(1),   // Output register enable
//        .douta(m00_axis_tdata[(i*16)+15:i*16])      // RAM output data, width determined from RAM_WIDTH
//      );
//    end
//  endgenerate
  
//  genvar j;
//  generate
//    for (j=0; j<16; j=j+1) begin: sin_gen_var
//      xilinx_single_port_ram_read_first #(
//        .RAM_WIDTH(16),                       // Specify RAM data width
//        .RAM_DEPTH(16384),                     // Specify RAM depth (number of entries)
//        .RAM_PERFORMANCE("HIGH_PERFORMANCE"), // Select "HIGH_PERFORMANCE" or "LOW_LATENCY" 
//        .INIT_FILE("sin_lut.mem")          // Specify name/location of RAM initialization file if using one (leave blank if not)
//      ) whatever_sin (
//        .addra(phase_pipe_1[j][31:18]),     // Address bus, width determined from RAM_DEPTH
//        .dina(0),       // RAM input data, width determined from RAM_WIDTH
//        .clka(sig_clk),       // Clock
//        .wea(0),         // Write enable
//        .ena(1),         // RAM Enable, for additional power savings, disable port when not in use
//        .rsta(sig_rst),       // Output reset (does not affect memory contents)
//        .regcea(1),   // Output register enable
//        .douta(m01_axis_tdata[(j*16)+15:j*16])      // RAM output data, width determined from RAM_WIDTH
//      );
//    end
//  endgenerate

endmodule

`default_nettype wire
