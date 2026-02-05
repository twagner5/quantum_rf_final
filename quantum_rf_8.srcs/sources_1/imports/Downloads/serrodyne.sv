`timescale 1ns / 1ps
`default_nettype none

module serrodyne 
    (
      input wire [47:0] serrodyne_control,
      input wire sig_valid,
      input wire sig_clk,
      input wire sig_rst,
      
      input wire  m00_axis_tready,
      output logic  m00_axis_tvalid,
      output logic [255:0] m00_axis_tdata
    );

  logic [31:0] phase_accumulator [15:0];
  logic [15:0] gain_factor = 16'b0;
  logic [31:0] inc = 32'b0;
  logic [3:0] count = 0;
  logic serrodyne_valid = 1'b0;

  always_ff @(posedge sig_clk) begin
    if (sig_rst) begin
      for (int i=0; i<16; i=i+1) begin
        phase_accumulator[i] <= 32'b0;
      end
      inc <= 32'b0;
      gain_factor <= 16'b0;
      count <= 0;
      serrodyne_valid <= 1'b0;
      m00_axis_tvalid <= 1'b0;
      m00_axis_tdata <= 0; 
    end else if (sig_valid) begin
      for (int i=0; i<16; i=i+1) begin
        phase_accumulator[i] <= serrodyne_control[31:0];
      end
      inc <= serrodyne_control[31:0];
      gain_factor <= serrodyne_control[47:32];
      count <= 4'b0001;
      serrodyne_valid <= 1'b0;
      m00_axis_tvalid <= 1'b0;
    end else if (count == 1) begin
      for (int i=1; i<16; i=i+1) begin
        phase_accumulator[i] <= phase_accumulator[i] + inc;
      end
      count <= 4'b0010;
    end else if (count == 2) begin
      for (int i=2; i<16; i=i+1) begin
        phase_accumulator[i] <= phase_accumulator[i] + inc;
      end
      count <= 4'b0011;
    end else if (count == 3) begin
      for (int i=3; i<16; i=i+1) begin
        phase_accumulator[i] <= phase_accumulator[i] + inc;
      end
      count <= 4'b0100;
    end else if (count == 4) begin
      for (int i=4; i<16; i=i+1) begin
        phase_accumulator[i] <= phase_accumulator[i] + inc;
      end
      count <= 4'b0101;
    end else if (count == 5) begin
      for (int i=5; i<16; i=i+1) begin
        phase_accumulator[i] <= phase_accumulator[i] + inc;
      end
      count <= 4'b0110;
    end else if (count == 6) begin
      for (int i=6; i<16; i=i+1) begin
        phase_accumulator[i] <= phase_accumulator[i] + inc;
      end
      count <= 4'b0111;
    end else if (count == 7) begin
      for (int i=7; i<16; i=i+1) begin
        phase_accumulator[i] <= phase_accumulator[i] + inc;
      end
      count <= 4'b1000;
    end else if (count == 8) begin
      for (int i=8; i<16; i=i+1) begin
        phase_accumulator[i] <= phase_accumulator[i] + inc;
      end
      count <= 4'b1001;
    end else if (count == 9) begin
      for (int i=9; i<16; i=i+1) begin
        phase_accumulator[i] <= phase_accumulator[i] + inc;
      end
      count <= 4'b1010;
    end else if (count == 10) begin
      for (int i=10; i<16; i=i+1) begin
        phase_accumulator[i] <= phase_accumulator[i] + inc;
      end
      count <= 4'b1011;
    end else if (count == 11) begin
      for (int i=11; i<16; i=i+1) begin
        phase_accumulator[i] <= phase_accumulator[i] + inc;
      end
      count <= 4'b1100;
    end else if (count == 12) begin
      for (int i=12; i<16; i=i+1) begin
        phase_accumulator[i] <= phase_accumulator[i] + inc;
      end
      count <= 4'b1101;
    end else if (count == 13) begin
      for (int i=1; i<16; i=i+1) begin
        phase_accumulator[i] <= phase_accumulator[i] + inc;
      end
      count <= 4'b1110;
    end else if (count == 14) begin
      for (int i=1; i<16; i=i+1) begin
        phase_accumulator[i] <= phase_accumulator[i] + inc;
      end
      count <= 4'b1111;
    end else if (count == 15) begin
      phase_accumulator[15] <= phase_accumulator[15] + inc;
      count <= 4'b0000;
      serrodyne_valid <= 1'b1;
    end else if (serrodyne_valid && m00_axis_tready) begin
      for (int i=0; i<16; i=i+1) begin
        phase_accumulator[i] <= phase_accumulator[i] - (inc << 4);
      end
      m00_axis_tdata[15:0] <= phase_accumulator[15][31:16];
      m00_axis_tdata[31:16] <= phase_accumulator[14][31:16];
      m00_axis_tdata[47:32] <= phase_accumulator[13][31:16];
      m00_axis_tdata[63:48] <= phase_accumulator[12][31:16];
      m00_axis_tdata[79:64] <= phase_accumulator[11][31:16];
      m00_axis_tdata[95:80] <= phase_accumulator[10][31:16];
      m00_axis_tdata[111:96] <= phase_accumulator[9][31:16];
      m00_axis_tdata[127:112] <= phase_accumulator[8][31:16];
      m00_axis_tdata[143:128] <= phase_accumulator[7][31:16];
      m00_axis_tdata[159:144] <= phase_accumulator[6][31:16];
      m00_axis_tdata[175:160] <= phase_accumulator[5][31:16];
      m00_axis_tdata[191:176] <= phase_accumulator[4][31:16];
      m00_axis_tdata[207:192] <= phase_accumulator[3][31:16];
      m00_axis_tdata[223:208] <= phase_accumulator[2][31:16];
      m00_axis_tdata[239:224] <= phase_accumulator[1][31:16];
      m00_axis_tdata[255:240] <= phase_accumulator[0][31:16];
      m00_axis_tvalid <= 1'b1;
    end else begin
      m00_axis_tvalid <= 1'b0;
    end
  end

endmodule

`default_nettype wire
