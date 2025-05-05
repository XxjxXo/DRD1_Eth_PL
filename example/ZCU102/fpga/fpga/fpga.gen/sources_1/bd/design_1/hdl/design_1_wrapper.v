//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2024.1 (lin64) Build 5076996 Wed May 22 18:36:09 MDT 2024
//Date        : Mon May  5 09:16:49 2025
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
    M_AXIS_1_tdata,
    M_AXIS_1_tkeep,
    M_AXIS_1_tlast,
    M_AXIS_1_tready,
    M_AXIS_1_tuser,
    M_AXIS_1_tvalid,
    M_AXIS_2_tdata,
    M_AXIS_2_tkeep,
    M_AXIS_2_tlast,
    M_AXIS_2_tready,
    M_AXIS_2_tuser,
    M_AXIS_2_tvalid,
    M_AXIS_3_tdata,
    M_AXIS_3_tkeep,
    M_AXIS_3_tlast,
    M_AXIS_3_tready,
    M_AXIS_3_tuser,
    M_AXIS_3_tvalid,
    S_AXIS_0_tdata,
    S_AXIS_0_tkeep,
    S_AXIS_0_tlast,
    S_AXIS_0_tready,
    S_AXIS_0_tvalid,
    S_AXIS_1_tdata,
    S_AXIS_1_tkeep,
    S_AXIS_1_tlast,
    S_AXIS_1_tready,
    S_AXIS_1_tvalid,
    S_AXIS_2_tdata,
    S_AXIS_2_tkeep,
    S_AXIS_2_tlast,
    S_AXIS_2_tready,
    S_AXIS_2_tvalid,
    S_AXIS_3_tdata,
    S_AXIS_3_tkeep,
    S_AXIS_3_tlast,
    S_AXIS_3_tready,
    S_AXIS_3_tvalid,
    gt_ref_clk_clk_n,
    gt_ref_clk_clk_p,
    gt_refclk_out,
    gt_rst,
    gt_rx_gt_port_0_n,
    gt_rx_gt_port_0_p,
    gt_rx_gt_port_1_n,
    gt_rx_gt_port_1_p,
    gt_rx_gt_port_2_n,
    gt_rx_gt_port_2_p,
    gt_rx_gt_port_3_n,
    gt_rx_gt_port_3_p,
    gt_tx_gt_port_0_n,
    gt_tx_gt_port_0_p,
    gt_tx_gt_port_1_n,
    gt_tx_gt_port_1_p,
    gt_tx_gt_port_2_n,
    gt_tx_gt_port_2_p,
    gt_tx_gt_port_3_n,
    gt_tx_gt_port_3_p,
    pl_clk0_0,
    pl_clk1_0,
    probe_out0_0,
    probe_out0_1);
  output [63:0]M_AXIS_0_tdata;
  output [7:0]M_AXIS_0_tkeep;
  output M_AXIS_0_tlast;
  input M_AXIS_0_tready;
  output [0:0]M_AXIS_0_tuser;
  output M_AXIS_0_tvalid;
  output [63:0]M_AXIS_1_tdata;
  output [7:0]M_AXIS_1_tkeep;
  output M_AXIS_1_tlast;
  input M_AXIS_1_tready;
  output [0:0]M_AXIS_1_tuser;
  output M_AXIS_1_tvalid;
  output [63:0]M_AXIS_2_tdata;
  output [7:0]M_AXIS_2_tkeep;
  output M_AXIS_2_tlast;
  input M_AXIS_2_tready;
  output [0:0]M_AXIS_2_tuser;
  output M_AXIS_2_tvalid;
  output [63:0]M_AXIS_3_tdata;
  output [7:0]M_AXIS_3_tkeep;
  output M_AXIS_3_tlast;
  input M_AXIS_3_tready;
  output [0:0]M_AXIS_3_tuser;
  output M_AXIS_3_tvalid;
  input [63:0]S_AXIS_0_tdata;
  input [7:0]S_AXIS_0_tkeep;
  input S_AXIS_0_tlast;
  output S_AXIS_0_tready;
  input S_AXIS_0_tvalid;
  input [63:0]S_AXIS_1_tdata;
  input [7:0]S_AXIS_1_tkeep;
  input S_AXIS_1_tlast;
  output S_AXIS_1_tready;
  input S_AXIS_1_tvalid;
  input [63:0]S_AXIS_2_tdata;
  input [7:0]S_AXIS_2_tkeep;
  input S_AXIS_2_tlast;
  output S_AXIS_2_tready;
  input S_AXIS_2_tvalid;
  input [63:0]S_AXIS_3_tdata;
  input [7:0]S_AXIS_3_tkeep;
  input S_AXIS_3_tlast;
  output S_AXIS_3_tready;
  input S_AXIS_3_tvalid;
  input gt_ref_clk_clk_n;
  input gt_ref_clk_clk_p;
  output gt_refclk_out;
  output [0:0]gt_rst;
  input gt_rx_gt_port_0_n;
  input gt_rx_gt_port_0_p;
  input gt_rx_gt_port_1_n;
  input gt_rx_gt_port_1_p;
  input gt_rx_gt_port_2_n;
  input gt_rx_gt_port_2_p;
  input gt_rx_gt_port_3_n;
  input gt_rx_gt_port_3_p;
  output gt_tx_gt_port_0_n;
  output gt_tx_gt_port_0_p;
  output gt_tx_gt_port_1_n;
  output gt_tx_gt_port_1_p;
  output gt_tx_gt_port_2_n;
  output gt_tx_gt_port_2_p;
  output gt_tx_gt_port_3_n;
  output gt_tx_gt_port_3_p;
  output pl_clk0_0;
  output pl_clk1_0;
  output [0:0]probe_out0_0;
  output [9:0]probe_out0_1;

  wire [63:0]M_AXIS_0_tdata;
  wire [7:0]M_AXIS_0_tkeep;
  wire M_AXIS_0_tlast;
  wire M_AXIS_0_tready;
  wire [0:0]M_AXIS_0_tuser;
  wire M_AXIS_0_tvalid;
  wire [63:0]M_AXIS_1_tdata;
  wire [7:0]M_AXIS_1_tkeep;
  wire M_AXIS_1_tlast;
  wire M_AXIS_1_tready;
  wire [0:0]M_AXIS_1_tuser;
  wire M_AXIS_1_tvalid;
  wire [63:0]M_AXIS_2_tdata;
  wire [7:0]M_AXIS_2_tkeep;
  wire M_AXIS_2_tlast;
  wire M_AXIS_2_tready;
  wire [0:0]M_AXIS_2_tuser;
  wire M_AXIS_2_tvalid;
  wire [63:0]M_AXIS_3_tdata;
  wire [7:0]M_AXIS_3_tkeep;
  wire M_AXIS_3_tlast;
  wire M_AXIS_3_tready;
  wire [0:0]M_AXIS_3_tuser;
  wire M_AXIS_3_tvalid;
  wire [63:0]S_AXIS_0_tdata;
  wire [7:0]S_AXIS_0_tkeep;
  wire S_AXIS_0_tlast;
  wire S_AXIS_0_tready;
  wire S_AXIS_0_tvalid;
  wire [63:0]S_AXIS_1_tdata;
  wire [7:0]S_AXIS_1_tkeep;
  wire S_AXIS_1_tlast;
  wire S_AXIS_1_tready;
  wire S_AXIS_1_tvalid;
  wire [63:0]S_AXIS_2_tdata;
  wire [7:0]S_AXIS_2_tkeep;
  wire S_AXIS_2_tlast;
  wire S_AXIS_2_tready;
  wire S_AXIS_2_tvalid;
  wire [63:0]S_AXIS_3_tdata;
  wire [7:0]S_AXIS_3_tkeep;
  wire S_AXIS_3_tlast;
  wire S_AXIS_3_tready;
  wire S_AXIS_3_tvalid;
  wire gt_ref_clk_clk_n;
  wire gt_ref_clk_clk_p;
  wire gt_refclk_out;
  wire [0:0]gt_rst;
  wire gt_rx_gt_port_0_n;
  wire gt_rx_gt_port_0_p;
  wire gt_rx_gt_port_1_n;
  wire gt_rx_gt_port_1_p;
  wire gt_rx_gt_port_2_n;
  wire gt_rx_gt_port_2_p;
  wire gt_rx_gt_port_3_n;
  wire gt_rx_gt_port_3_p;
  wire gt_tx_gt_port_0_n;
  wire gt_tx_gt_port_0_p;
  wire gt_tx_gt_port_1_n;
  wire gt_tx_gt_port_1_p;
  wire gt_tx_gt_port_2_n;
  wire gt_tx_gt_port_2_p;
  wire gt_tx_gt_port_3_n;
  wire gt_tx_gt_port_3_p;
  wire pl_clk0_0;
  wire pl_clk1_0;
  wire [0:0]probe_out0_0;
  wire [9:0]probe_out0_1;

  design_1 design_1_i
       (.M_AXIS_0_tdata(M_AXIS_0_tdata),
        .M_AXIS_0_tkeep(M_AXIS_0_tkeep),
        .M_AXIS_0_tlast(M_AXIS_0_tlast),
        .M_AXIS_0_tready(M_AXIS_0_tready),
        .M_AXIS_0_tuser(M_AXIS_0_tuser),
        .M_AXIS_0_tvalid(M_AXIS_0_tvalid),
        .M_AXIS_1_tdata(M_AXIS_1_tdata),
        .M_AXIS_1_tkeep(M_AXIS_1_tkeep),
        .M_AXIS_1_tlast(M_AXIS_1_tlast),
        .M_AXIS_1_tready(M_AXIS_1_tready),
        .M_AXIS_1_tuser(M_AXIS_1_tuser),
        .M_AXIS_1_tvalid(M_AXIS_1_tvalid),
        .M_AXIS_2_tdata(M_AXIS_2_tdata),
        .M_AXIS_2_tkeep(M_AXIS_2_tkeep),
        .M_AXIS_2_tlast(M_AXIS_2_tlast),
        .M_AXIS_2_tready(M_AXIS_2_tready),
        .M_AXIS_2_tuser(M_AXIS_2_tuser),
        .M_AXIS_2_tvalid(M_AXIS_2_tvalid),
        .M_AXIS_3_tdata(M_AXIS_3_tdata),
        .M_AXIS_3_tkeep(M_AXIS_3_tkeep),
        .M_AXIS_3_tlast(M_AXIS_3_tlast),
        .M_AXIS_3_tready(M_AXIS_3_tready),
        .M_AXIS_3_tuser(M_AXIS_3_tuser),
        .M_AXIS_3_tvalid(M_AXIS_3_tvalid),
        .S_AXIS_0_tdata(S_AXIS_0_tdata),
        .S_AXIS_0_tkeep(S_AXIS_0_tkeep),
        .S_AXIS_0_tlast(S_AXIS_0_tlast),
        .S_AXIS_0_tready(S_AXIS_0_tready),
        .S_AXIS_0_tvalid(S_AXIS_0_tvalid),
        .S_AXIS_1_tdata(S_AXIS_1_tdata),
        .S_AXIS_1_tkeep(S_AXIS_1_tkeep),
        .S_AXIS_1_tlast(S_AXIS_1_tlast),
        .S_AXIS_1_tready(S_AXIS_1_tready),
        .S_AXIS_1_tvalid(S_AXIS_1_tvalid),
        .S_AXIS_2_tdata(S_AXIS_2_tdata),
        .S_AXIS_2_tkeep(S_AXIS_2_tkeep),
        .S_AXIS_2_tlast(S_AXIS_2_tlast),
        .S_AXIS_2_tready(S_AXIS_2_tready),
        .S_AXIS_2_tvalid(S_AXIS_2_tvalid),
        .S_AXIS_3_tdata(S_AXIS_3_tdata),
        .S_AXIS_3_tkeep(S_AXIS_3_tkeep),
        .S_AXIS_3_tlast(S_AXIS_3_tlast),
        .S_AXIS_3_tready(S_AXIS_3_tready),
        .S_AXIS_3_tvalid(S_AXIS_3_tvalid),
        .gt_ref_clk_clk_n(gt_ref_clk_clk_n),
        .gt_ref_clk_clk_p(gt_ref_clk_clk_p),
        .gt_refclk_out(gt_refclk_out),
        .gt_rst(gt_rst),
        .gt_rx_gt_port_0_n(gt_rx_gt_port_0_n),
        .gt_rx_gt_port_0_p(gt_rx_gt_port_0_p),
        .gt_rx_gt_port_1_n(gt_rx_gt_port_1_n),
        .gt_rx_gt_port_1_p(gt_rx_gt_port_1_p),
        .gt_rx_gt_port_2_n(gt_rx_gt_port_2_n),
        .gt_rx_gt_port_2_p(gt_rx_gt_port_2_p),
        .gt_rx_gt_port_3_n(gt_rx_gt_port_3_n),
        .gt_rx_gt_port_3_p(gt_rx_gt_port_3_p),
        .gt_tx_gt_port_0_n(gt_tx_gt_port_0_n),
        .gt_tx_gt_port_0_p(gt_tx_gt_port_0_p),
        .gt_tx_gt_port_1_n(gt_tx_gt_port_1_n),
        .gt_tx_gt_port_1_p(gt_tx_gt_port_1_p),
        .gt_tx_gt_port_2_n(gt_tx_gt_port_2_n),
        .gt_tx_gt_port_2_p(gt_tx_gt_port_2_p),
        .gt_tx_gt_port_3_n(gt_tx_gt_port_3_n),
        .gt_tx_gt_port_3_p(gt_tx_gt_port_3_p),
        .pl_clk0_0(pl_clk0_0),
        .pl_clk1_0(pl_clk1_0),
        .probe_out0_0(probe_out0_0),
        .probe_out0_1(probe_out0_1));
endmodule
