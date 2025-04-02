//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2024.1 (lin64) Build 5076996 Wed May 22 18:36:09 MDT 2024
//Date        : Tue Apr  1 09:51:27 2025
//Host        : hyperk1.i3m.upv.es running 64-bit Ubuntu 22.04.4 LTS
//Command     : generate_target design_1_wrapper.bd
//Design      : design_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_1_wrapper
   (pl_clk0_0,
    pl_clk1_0,
    probe_out0_0);
  output pl_clk0_0;
  output pl_clk1_0;
  output [0:0]probe_out0_0;

  wire pl_clk0_0;
  wire pl_clk1_0;
  wire [0:0]probe_out0_0;

  design_1 design_1_i
       (.pl_clk0_0(pl_clk0_0),
        .pl_clk1_0(pl_clk1_0),
        .probe_out0_0(probe_out0_0));
endmodule
