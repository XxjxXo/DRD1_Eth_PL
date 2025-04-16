//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2024.1 (lin64) Build 5076996 Wed May 22 18:36:09 MDT 2024
//Date        : Tue Apr 15 14:31:18 2025
//Host        : hyperk1.i3m.upv.es running 64-bit Ubuntu 22.04.4 LTS
//Command     : generate_target design_1_wrapper.bd
//Design      : design_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_1_wrapper
   (M_AXIS_0_tdata,
    M_AXIS_0_tkeep,
    M_AXIS_0_tlast,
    M_AXIS_0_tready,
    M_AXIS_0_tuser,
    M_AXIS_0_tvalid,
    S_AXIS_0_tdata,
    S_AXIS_0_tkeep,
    S_AXIS_0_tlast,
    S_AXIS_0_tready,
    S_AXIS_0_tvalid,
    gt_ref_clk_clk_n,
    gt_ref_clk_clk_p,
    gt_refclk_out,
    gt_rst,
    gt_rx_gt_port_0_n,
    gt_rx_gt_port_0_p,
    gt_tx_gt_port_0_n,
    gt_tx_gt_port_0_p,
    pl_clk0_0,
    pl_clk1_0,
    probe_out0_0);
  output [63:0]M_AXIS_0_tdata;
  output [7:0]M_AXIS_0_tkeep;
  output M_AXIS_0_tlast;
  input M_AXIS_0_tready;
  output [0:0]M_AXIS_0_tuser;
  output M_AXIS_0_tvalid;
  input [63:0]S_AXIS_0_tdata;
  input [7:0]S_AXIS_0_tkeep;
  input S_AXIS_0_tlast;
  output S_AXIS_0_tready;
  input S_AXIS_0_tvalid;
  input gt_ref_clk_clk_n;
  input gt_ref_clk_clk_p;
  output gt_refclk_out;
  output [0:0]gt_rst;
  input gt_rx_gt_port_0_n;
  input gt_rx_gt_port_0_p;
  output gt_tx_gt_port_0_n;
  output gt_tx_gt_port_0_p;
  output pl_clk0_0;
  output pl_clk1_0;
  output [0:0]probe_out0_0;

  wire [63:0]M_AXIS_0_tdata;
  wire [7:0]M_AXIS_0_tkeep;
  wire M_AXIS_0_tlast;
  wire M_AXIS_0_tready;
  wire [0:0]M_AXIS_0_tuser;
  wire M_AXIS_0_tvalid;
  wire [63:0]S_AXIS_0_tdata;
  wire [7:0]S_AXIS_0_tkeep;
  wire S_AXIS_0_tlast;
  wire S_AXIS_0_tready;
  wire S_AXIS_0_tvalid;
  wire gt_ref_clk_clk_n;
  wire gt_ref_clk_clk_p;
  wire gt_refclk_out;
  wire [0:0]gt_rst;
  wire gt_rx_gt_port_0_n;
  wire gt_rx_gt_port_0_p;
  wire gt_tx_gt_port_0_n;
  wire gt_tx_gt_port_0_p;
  wire pl_clk0_0;
  wire pl_clk1_0;
  wire [0:0]probe_out0_0;

  design_1 design_1_i
       (.M_AXIS_0_tdata(M_AXIS_0_tdata),
        .M_AXIS_0_tkeep(M_AXIS_0_tkeep),
        .M_AXIS_0_tlast(M_AXIS_0_tlast),
        .M_AXIS_0_tready(M_AXIS_0_tready),
        .M_AXIS_0_tuser(M_AXIS_0_tuser),
        .M_AXIS_0_tvalid(M_AXIS_0_tvalid),
        .S_AXIS_0_tdata(S_AXIS_0_tdata),
        .S_AXIS_0_tkeep(S_AXIS_0_tkeep),
        .S_AXIS_0_tlast(S_AXIS_0_tlast),
        .S_AXIS_0_tready(S_AXIS_0_tready),
        .S_AXIS_0_tvalid(S_AXIS_0_tvalid),
        .gt_ref_clk_clk_n(gt_ref_clk_clk_n),
        .gt_ref_clk_clk_p(gt_ref_clk_clk_p),
        .gt_refclk_out(gt_refclk_out),
        .gt_rst(gt_rst),
        .gt_rx_gt_port_0_n(gt_rx_gt_port_0_n),
        .gt_rx_gt_port_0_p(gt_rx_gt_port_0_p),
        .gt_tx_gt_port_0_n(gt_tx_gt_port_0_n),
        .gt_tx_gt_port_0_p(gt_tx_gt_port_0_p),
        .pl_clk0_0(pl_clk0_0),
        .pl_clk1_0(pl_clk1_0),
        .probe_out0_0(probe_out0_0));
endmodule
