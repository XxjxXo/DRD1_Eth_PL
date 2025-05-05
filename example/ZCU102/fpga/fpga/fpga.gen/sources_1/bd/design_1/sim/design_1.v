//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2024.1 (lin64) Build 5076996 Wed May 22 18:36:09 MDT 2024
//Date        : Mon May  5 09:16:49 2025
//Host        : hyperk1.i3m.upv.es running 64-bit Ubuntu 22.04.4 LTS
//Command     : generate_target design_1.bd
//Design      : design_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=26,numReposBlks=22,numNonXlnxBlks=0,numHierBlks=4,maxHierDepth=1,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,synth_mode=Hierarchical}" *) (* HW_HANDOFF = "design_1.hwdef" *) 
module design_1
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
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_0 TDATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M_AXIS_0, FREQ_HZ 156250000, HAS_TKEEP 1, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA undef, PHASE 0, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 1" *) output [63:0]M_AXIS_0_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_0 TKEEP" *) output [7:0]M_AXIS_0_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_0 TLAST" *) output M_AXIS_0_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_0 TREADY" *) input M_AXIS_0_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_0 TUSER" *) output [0:0]M_AXIS_0_tuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_0 TVALID" *) output M_AXIS_0_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_1 TDATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M_AXIS_1, FREQ_HZ 156250000, HAS_TKEEP 1, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA undef, PHASE 0, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 1" *) output [63:0]M_AXIS_1_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_1 TKEEP" *) output [7:0]M_AXIS_1_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_1 TLAST" *) output M_AXIS_1_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_1 TREADY" *) input M_AXIS_1_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_1 TUSER" *) output [0:0]M_AXIS_1_tuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_1 TVALID" *) output M_AXIS_1_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_2 TDATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M_AXIS_2, FREQ_HZ 156250000, HAS_TKEEP 1, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA undef, PHASE 0, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 1" *) output [63:0]M_AXIS_2_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_2 TKEEP" *) output [7:0]M_AXIS_2_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_2 TLAST" *) output M_AXIS_2_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_2 TREADY" *) input M_AXIS_2_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_2 TUSER" *) output [0:0]M_AXIS_2_tuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_2 TVALID" *) output M_AXIS_2_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_3 TDATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M_AXIS_3, FREQ_HZ 156250000, HAS_TKEEP 1, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA undef, PHASE 0, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 1" *) output [63:0]M_AXIS_3_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_3 TKEEP" *) output [7:0]M_AXIS_3_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_3 TLAST" *) output M_AXIS_3_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_3 TREADY" *) input M_AXIS_3_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_3 TUSER" *) output [0:0]M_AXIS_3_tuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_3 TVALID" *) output M_AXIS_3_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_0 TDATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXIS_0, FREQ_HZ 156250000, HAS_TKEEP 0, HAS_TLAST 0, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA undef, PHASE 0, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) input [63:0]S_AXIS_0_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_0 TKEEP" *) input [7:0]S_AXIS_0_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_0 TLAST" *) input S_AXIS_0_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_0 TREADY" *) output S_AXIS_0_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_0 TVALID" *) input S_AXIS_0_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_1 TDATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXIS_1, FREQ_HZ 156250000, HAS_TKEEP 1, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA undef, PHASE 0, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) input [63:0]S_AXIS_1_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_1 TKEEP" *) input [7:0]S_AXIS_1_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_1 TLAST" *) input S_AXIS_1_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_1 TREADY" *) output S_AXIS_1_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_1 TVALID" *) input S_AXIS_1_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_2 TDATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXIS_2, FREQ_HZ 156250000, HAS_TKEEP 1, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA undef, PHASE 0, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) input [63:0]S_AXIS_2_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_2 TKEEP" *) input [7:0]S_AXIS_2_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_2 TLAST" *) input S_AXIS_2_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_2 TREADY" *) output S_AXIS_2_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_2 TVALID" *) input S_AXIS_2_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_3 TDATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXIS_3, FREQ_HZ 156250000, HAS_TKEEP 1, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA undef, PHASE 0, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) input [63:0]S_AXIS_3_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_3 TKEEP" *) input [7:0]S_AXIS_3_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_3 TLAST" *) input S_AXIS_3_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_3 TREADY" *) output S_AXIS_3_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_3 TVALID" *) input S_AXIS_3_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 gt_ref_clk CLK_N" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME gt_ref_clk, CAN_DEBUG false, FREQ_HZ 156250000" *) input gt_ref_clk_clk_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 gt_ref_clk CLK_P" *) input gt_ref_clk_clk_p;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.GT_REFCLK_OUT CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.GT_REFCLK_OUT, CLK_DOMAIN design_1_xxv_ethernet_0_0_gt_refclk_out, FREQ_HZ 156250000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0" *) output gt_refclk_out;
  output [0:0]gt_rst;
  (* X_INTERFACE_INFO = "xilinx.com:display_xxv_ethernet:gt_ports_int:2.0 gt_rx gt_port_0_n" *) input gt_rx_gt_port_0_n;
  (* X_INTERFACE_INFO = "xilinx.com:display_xxv_ethernet:gt_ports_int:2.0 gt_rx gt_port_0_p" *) input gt_rx_gt_port_0_p;
  (* X_INTERFACE_INFO = "xilinx.com:display_xxv_ethernet:gt_ports_int:2.0 gt_rx gt_port_1_n" *) input gt_rx_gt_port_1_n;
  (* X_INTERFACE_INFO = "xilinx.com:display_xxv_ethernet:gt_ports_int:2.0 gt_rx gt_port_1_p" *) input gt_rx_gt_port_1_p;
  (* X_INTERFACE_INFO = "xilinx.com:display_xxv_ethernet:gt_ports_int:2.0 gt_rx gt_port_2_n" *) input gt_rx_gt_port_2_n;
  (* X_INTERFACE_INFO = "xilinx.com:display_xxv_ethernet:gt_ports_int:2.0 gt_rx gt_port_2_p" *) input gt_rx_gt_port_2_p;
  (* X_INTERFACE_INFO = "xilinx.com:display_xxv_ethernet:gt_ports_int:2.0 gt_rx gt_port_3_n" *) input gt_rx_gt_port_3_n;
  (* X_INTERFACE_INFO = "xilinx.com:display_xxv_ethernet:gt_ports_int:2.0 gt_rx gt_port_3_p" *) input gt_rx_gt_port_3_p;
  (* X_INTERFACE_INFO = "xilinx.com:display_xxv_ethernet:gt_ports_int:2.0 gt_tx gt_port_0_n" *) output gt_tx_gt_port_0_n;
  (* X_INTERFACE_INFO = "xilinx.com:display_xxv_ethernet:gt_ports_int:2.0 gt_tx gt_port_0_p" *) output gt_tx_gt_port_0_p;
  (* X_INTERFACE_INFO = "xilinx.com:display_xxv_ethernet:gt_ports_int:2.0 gt_tx gt_port_1_n" *) output gt_tx_gt_port_1_n;
  (* X_INTERFACE_INFO = "xilinx.com:display_xxv_ethernet:gt_ports_int:2.0 gt_tx gt_port_1_p" *) output gt_tx_gt_port_1_p;
  (* X_INTERFACE_INFO = "xilinx.com:display_xxv_ethernet:gt_ports_int:2.0 gt_tx gt_port_2_n" *) output gt_tx_gt_port_2_n;
  (* X_INTERFACE_INFO = "xilinx.com:display_xxv_ethernet:gt_ports_int:2.0 gt_tx gt_port_2_p" *) output gt_tx_gt_port_2_p;
  (* X_INTERFACE_INFO = "xilinx.com:display_xxv_ethernet:gt_ports_int:2.0 gt_tx gt_port_3_n" *) output gt_tx_gt_port_3_n;
  (* X_INTERFACE_INFO = "xilinx.com:display_xxv_ethernet:gt_ports_int:2.0 gt_tx gt_port_3_p" *) output gt_tx_gt_port_3_p;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.PL_CLK0_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.PL_CLK0_0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, FREQ_HZ 124998749, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) output pl_clk0_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.PL_CLK1_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.PL_CLK1_0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk1, FREQ_HZ 299997009, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) output pl_clk1_0;
  output [0:0]probe_out0_0;
  output [9:0]probe_out0_1;

  wire [63:0]S_AXIS_0_0_1_TDATA;
  wire [7:0]S_AXIS_0_0_1_TKEEP;
  wire S_AXIS_0_0_1_TLAST;
  wire S_AXIS_0_0_1_TREADY;
  wire S_AXIS_0_0_1_TVALID;
  wire [63:0]S_AXIS_0_1_1_TDATA;
  wire [7:0]S_AXIS_0_1_1_TKEEP;
  wire S_AXIS_0_1_1_TLAST;
  wire S_AXIS_0_1_1_TREADY;
  wire S_AXIS_0_1_1_TVALID;
  wire [63:0]S_AXIS_0_1_TDATA;
  wire [7:0]S_AXIS_0_1_TKEEP;
  wire S_AXIS_0_1_TLAST;
  wire S_AXIS_0_1_TREADY;
  wire S_AXIS_0_1_TVALID;
  wire [63:0]S_AXIS_0_2_1_TDATA;
  wire [7:0]S_AXIS_0_2_1_TKEEP;
  wire S_AXIS_0_2_1_TLAST;
  wire S_AXIS_0_2_1_TREADY;
  wire S_AXIS_0_2_1_TVALID;
  wire [63:0]S_AXIS_1_TDATA;
  wire [7:0]S_AXIS_1_TKEEP;
  wire S_AXIS_1_TLAST;
  wire S_AXIS_1_TUSER;
  wire S_AXIS_1_TVALID;
  wire [63:0]axis_data_fifo_rx_M_AXIS_TDATA;
  wire [7:0]axis_data_fifo_rx_M_AXIS_TKEEP;
  wire axis_data_fifo_rx_M_AXIS_TLAST;
  wire axis_data_fifo_rx_M_AXIS_TREADY;
  wire [0:0]axis_data_fifo_rx_M_AXIS_TUSER;
  wire axis_data_fifo_rx_M_AXIS_TVALID;
  wire [63:0]axis_data_fifo_tx_M_AXIS_TDATA;
  wire [7:0]axis_data_fifo_tx_M_AXIS_TKEEP;
  wire axis_data_fifo_tx_M_AXIS_TLAST;
  wire axis_data_fifo_tx_M_AXIS_TREADY;
  wire axis_data_fifo_tx_M_AXIS_TVALID;
  wire gt_ref_clk_0_1_CLK_N;
  wire gt_ref_clk_0_1_CLK_P;
  wire gt_rx_0_1_gt_port_0_n;
  wire gt_rx_0_1_gt_port_0_p;
  wire gt_rx_0_1_gt_port_1_n;
  wire gt_rx_0_1_gt_port_1_p;
  wire gt_rx_0_1_gt_port_2_n;
  wire gt_rx_0_1_gt_port_2_p;
  wire gt_rx_0_1_gt_port_3_n;
  wire gt_rx_0_1_gt_port_3_p;
  wire [63:0]hier_1_M_AXIS_0_TDATA;
  wire [7:0]hier_1_M_AXIS_0_TKEEP;
  wire hier_1_M_AXIS_0_TLAST;
  wire hier_1_M_AXIS_0_TREADY;
  wire [0:0]hier_1_M_AXIS_0_TUSER;
  wire hier_1_M_AXIS_0_TVALID;
  wire [63:0]hier_1_M_AXIS_TDATA;
  wire [7:0]hier_1_M_AXIS_TKEEP;
  wire hier_1_M_AXIS_TLAST;
  wire hier_1_M_AXIS_TREADY;
  wire hier_1_M_AXIS_TVALID;
  wire [63:0]hier_2_M_AXIS_0_TDATA;
  wire [7:0]hier_2_M_AXIS_0_TKEEP;
  wire hier_2_M_AXIS_0_TLAST;
  wire hier_2_M_AXIS_0_TREADY;
  wire [0:0]hier_2_M_AXIS_0_TUSER;
  wire hier_2_M_AXIS_0_TVALID;
  wire [63:0]hier_2_M_AXIS_TDATA;
  wire [7:0]hier_2_M_AXIS_TKEEP;
  wire hier_2_M_AXIS_TLAST;
  wire hier_2_M_AXIS_TREADY;
  wire hier_2_M_AXIS_TVALID;
  wire [63:0]hier_3_M_AXIS_0_TDATA;
  wire [7:0]hier_3_M_AXIS_0_TKEEP;
  wire hier_3_M_AXIS_0_TLAST;
  wire hier_3_M_AXIS_0_TREADY;
  wire [0:0]hier_3_M_AXIS_0_TUSER;
  wire hier_3_M_AXIS_0_TVALID;
  wire [63:0]hier_3_M_AXIS_TDATA;
  wire [7:0]hier_3_M_AXIS_TKEEP;
  wire hier_3_M_AXIS_TLAST;
  wire hier_3_M_AXIS_TREADY;
  wire hier_3_M_AXIS_TVALID;
  wire m_axis_aclk_1;
  wire m_axis_aclk_2;
  wire m_axis_aclk_3;
  wire [0:0]proc_sys_reset_120_peripheral_reset;
  wire [0:0]proc_sys_reset_121_interconnect_aresetn;
  wire [0:0]proc_sys_reset_121_peripheral_aresetn;
  wire [0:0]proc_sys_reset_rx_clk1_peripheral_aresetn;
  wire [31:0]smartconnect_0_M00_AXI_ARADDR;
  wire smartconnect_0_M00_AXI_ARREADY;
  wire smartconnect_0_M00_AXI_ARVALID;
  wire [31:0]smartconnect_0_M00_AXI_AWADDR;
  wire smartconnect_0_M00_AXI_AWREADY;
  wire smartconnect_0_M00_AXI_AWVALID;
  wire smartconnect_0_M00_AXI_BREADY;
  wire [1:0]smartconnect_0_M00_AXI_BRESP;
  wire smartconnect_0_M00_AXI_BVALID;
  wire [31:0]smartconnect_0_M00_AXI_RDATA;
  wire smartconnect_0_M00_AXI_RREADY;
  wire [1:0]smartconnect_0_M00_AXI_RRESP;
  wire smartconnect_0_M00_AXI_RVALID;
  wire [31:0]smartconnect_0_M00_AXI_WDATA;
  wire smartconnect_0_M00_AXI_WREADY;
  wire [3:0]smartconnect_0_M00_AXI_WSTRB;
  wire smartconnect_0_M00_AXI_WVALID;
  wire [31:0]smartconnect_0_M01_AXI_ARADDR;
  wire smartconnect_0_M01_AXI_ARREADY;
  wire smartconnect_0_M01_AXI_ARVALID;
  wire [31:0]smartconnect_0_M01_AXI_AWADDR;
  wire smartconnect_0_M01_AXI_AWREADY;
  wire smartconnect_0_M01_AXI_AWVALID;
  wire smartconnect_0_M01_AXI_BREADY;
  wire [1:0]smartconnect_0_M01_AXI_BRESP;
  wire smartconnect_0_M01_AXI_BVALID;
  wire [31:0]smartconnect_0_M01_AXI_RDATA;
  wire smartconnect_0_M01_AXI_RREADY;
  wire [1:0]smartconnect_0_M01_AXI_RRESP;
  wire smartconnect_0_M01_AXI_RVALID;
  wire [31:0]smartconnect_0_M01_AXI_WDATA;
  wire smartconnect_0_M01_AXI_WREADY;
  wire [3:0]smartconnect_0_M01_AXI_WSTRB;
  wire smartconnect_0_M01_AXI_WVALID;
  wire [31:0]smartconnect_0_M02_AXI_ARADDR;
  wire smartconnect_0_M02_AXI_ARREADY;
  wire smartconnect_0_M02_AXI_ARVALID;
  wire [31:0]smartconnect_0_M02_AXI_AWADDR;
  wire smartconnect_0_M02_AXI_AWREADY;
  wire smartconnect_0_M02_AXI_AWVALID;
  wire smartconnect_0_M02_AXI_BREADY;
  wire [1:0]smartconnect_0_M02_AXI_BRESP;
  wire smartconnect_0_M02_AXI_BVALID;
  wire [31:0]smartconnect_0_M02_AXI_RDATA;
  wire smartconnect_0_M02_AXI_RREADY;
  wire [1:0]smartconnect_0_M02_AXI_RRESP;
  wire smartconnect_0_M02_AXI_RVALID;
  wire [31:0]smartconnect_0_M02_AXI_WDATA;
  wire smartconnect_0_M02_AXI_WREADY;
  wire [3:0]smartconnect_0_M02_AXI_WSTRB;
  wire smartconnect_0_M02_AXI_WVALID;
  wire [31:0]smartconnect_0_M03_AXI_ARADDR;
  wire smartconnect_0_M03_AXI_ARREADY;
  wire smartconnect_0_M03_AXI_ARVALID;
  wire [31:0]smartconnect_0_M03_AXI_AWADDR;
  wire smartconnect_0_M03_AXI_AWREADY;
  wire smartconnect_0_M03_AXI_AWVALID;
  wire smartconnect_0_M03_AXI_BREADY;
  wire [1:0]smartconnect_0_M03_AXI_BRESP;
  wire smartconnect_0_M03_AXI_BVALID;
  wire [31:0]smartconnect_0_M03_AXI_RDATA;
  wire smartconnect_0_M03_AXI_RREADY;
  wire [1:0]smartconnect_0_M03_AXI_RRESP;
  wire smartconnect_0_M03_AXI_RVALID;
  wire [31:0]smartconnect_0_M03_AXI_WDATA;
  wire smartconnect_0_M03_AXI_WREADY;
  wire [3:0]smartconnect_0_M03_AXI_WSTRB;
  wire smartconnect_0_M03_AXI_WVALID;
  wire [0:0]util_vector_logic_0_Res;
  wire [9:0]vio_length_probe_out0;
  wire [2:0]xlconstant_0_dout;
  wire [55:0]xlconstant_1_dout;
  wire [63:0]xxv_ethernet_0_axis_rx_0_TDATA;
  wire [7:0]xxv_ethernet_0_axis_rx_0_TKEEP;
  wire xxv_ethernet_0_axis_rx_0_TLAST;
  wire xxv_ethernet_0_axis_rx_0_TUSER;
  wire xxv_ethernet_0_axis_rx_0_TVALID;
  wire [63:0]xxv_ethernet_0_axis_rx_2_TDATA;
  wire [7:0]xxv_ethernet_0_axis_rx_2_TKEEP;
  wire xxv_ethernet_0_axis_rx_2_TLAST;
  wire xxv_ethernet_0_axis_rx_2_TUSER;
  wire xxv_ethernet_0_axis_rx_2_TVALID;
  wire [63:0]xxv_ethernet_0_axis_rx_3_TDATA;
  wire [7:0]xxv_ethernet_0_axis_rx_3_TKEEP;
  wire xxv_ethernet_0_axis_rx_3_TLAST;
  wire xxv_ethernet_0_axis_rx_3_TUSER;
  wire xxv_ethernet_0_axis_rx_3_TVALID;
  wire xxv_ethernet_0_gt_refclk_out;
  wire xxv_ethernet_0_gt_tx_gt_port_0_n;
  wire xxv_ethernet_0_gt_tx_gt_port_0_p;
  wire xxv_ethernet_0_gt_tx_gt_port_1_n;
  wire xxv_ethernet_0_gt_tx_gt_port_1_p;
  wire xxv_ethernet_0_gt_tx_gt_port_2_n;
  wire xxv_ethernet_0_gt_tx_gt_port_2_p;
  wire xxv_ethernet_0_gt_tx_gt_port_3_n;
  wire xxv_ethernet_0_gt_tx_gt_port_3_p;
  wire xxv_ethernet_0_rx_clk_out_0;
  wire xxv_ethernet_0_rx_clk_out_1;
  wire xxv_ethernet_0_rx_clk_out_2;
  wire xxv_ethernet_0_rx_clk_out_3;
  wire xxv_ethernet_0_tx_clk_out_0;
  wire xxv_ethernet_0_user_tx_reset_0;
  wire [39:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARADDR;
  wire [1:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARBURST;
  wire [3:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARCACHE;
  wire [15:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARID;
  wire [7:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARLEN;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARLOCK;
  wire [2:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARPROT;
  wire [3:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARQOS;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARREADY;
  wire [2:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARSIZE;
  wire [15:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARUSER;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARVALID;
  wire [39:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWADDR;
  wire [1:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWBURST;
  wire [3:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWCACHE;
  wire [15:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWID;
  wire [7:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWLEN;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWLOCK;
  wire [2:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWPROT;
  wire [3:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWQOS;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWREADY;
  wire [2:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWSIZE;
  wire [15:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWUSER;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWVALID;
  wire [15:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BID;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BREADY;
  wire [1:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BRESP;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BVALID;
  wire [31:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RDATA;
  wire [15:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RID;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RLAST;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RREADY;
  wire [1:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RRESP;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RVALID;
  wire [31:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WDATA;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WLAST;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WREADY;
  wire [3:0]zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WSTRB;
  wire zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WVALID;
  wire zynq_ultra_ps_e_0_pl_clk0;
  wire zynq_ultra_ps_e_0_pl_clk1;
  wire zynq_ultra_ps_e_0_pl_clk2;
  wire zynq_ultra_ps_e_0_pl_resetn0;

  assign M_AXIS_0_tdata[63:0] = axis_data_fifo_rx_M_AXIS_TDATA;
  assign M_AXIS_0_tkeep[7:0] = axis_data_fifo_rx_M_AXIS_TKEEP;
  assign M_AXIS_0_tlast = axis_data_fifo_rx_M_AXIS_TLAST;
  assign M_AXIS_0_tuser[0] = axis_data_fifo_rx_M_AXIS_TUSER;
  assign M_AXIS_0_tvalid = axis_data_fifo_rx_M_AXIS_TVALID;
  assign M_AXIS_1_tdata[63:0] = hier_1_M_AXIS_0_TDATA;
  assign M_AXIS_1_tkeep[7:0] = hier_1_M_AXIS_0_TKEEP;
  assign M_AXIS_1_tlast = hier_1_M_AXIS_0_TLAST;
  assign M_AXIS_1_tuser[0] = hier_1_M_AXIS_0_TUSER;
  assign M_AXIS_1_tvalid = hier_1_M_AXIS_0_TVALID;
  assign M_AXIS_2_tdata[63:0] = hier_2_M_AXIS_0_TDATA;
  assign M_AXIS_2_tkeep[7:0] = hier_2_M_AXIS_0_TKEEP;
  assign M_AXIS_2_tlast = hier_2_M_AXIS_0_TLAST;
  assign M_AXIS_2_tuser[0] = hier_2_M_AXIS_0_TUSER;
  assign M_AXIS_2_tvalid = hier_2_M_AXIS_0_TVALID;
  assign M_AXIS_3_tdata[63:0] = hier_3_M_AXIS_0_TDATA;
  assign M_AXIS_3_tkeep[7:0] = hier_3_M_AXIS_0_TKEEP;
  assign M_AXIS_3_tlast = hier_3_M_AXIS_0_TLAST;
  assign M_AXIS_3_tuser[0] = hier_3_M_AXIS_0_TUSER;
  assign M_AXIS_3_tvalid = hier_3_M_AXIS_0_TVALID;
  assign S_AXIS_0_0_1_TDATA = S_AXIS_1_tdata[63:0];
  assign S_AXIS_0_0_1_TKEEP = S_AXIS_1_tkeep[7:0];
  assign S_AXIS_0_0_1_TLAST = S_AXIS_1_tlast;
  assign S_AXIS_0_0_1_TVALID = S_AXIS_1_tvalid;
  assign S_AXIS_0_1_1_TDATA = S_AXIS_2_tdata[63:0];
  assign S_AXIS_0_1_1_TKEEP = S_AXIS_2_tkeep[7:0];
  assign S_AXIS_0_1_1_TLAST = S_AXIS_2_tlast;
  assign S_AXIS_0_1_1_TVALID = S_AXIS_2_tvalid;
  assign S_AXIS_0_1_TDATA = S_AXIS_0_tdata[63:0];
  assign S_AXIS_0_1_TKEEP = S_AXIS_0_tkeep[7:0];
  assign S_AXIS_0_1_TLAST = S_AXIS_0_tlast;
  assign S_AXIS_0_1_TVALID = S_AXIS_0_tvalid;
  assign S_AXIS_0_2_1_TDATA = S_AXIS_3_tdata[63:0];
  assign S_AXIS_0_2_1_TKEEP = S_AXIS_3_tkeep[7:0];
  assign S_AXIS_0_2_1_TLAST = S_AXIS_3_tlast;
  assign S_AXIS_0_2_1_TVALID = S_AXIS_3_tvalid;
  assign S_AXIS_0_tready = S_AXIS_0_1_TREADY;
  assign S_AXIS_1_tready = S_AXIS_0_0_1_TREADY;
  assign S_AXIS_2_tready = S_AXIS_0_1_1_TREADY;
  assign S_AXIS_3_tready = S_AXIS_0_2_1_TREADY;
  assign axis_data_fifo_rx_M_AXIS_TREADY = M_AXIS_0_tready;
  assign gt_ref_clk_0_1_CLK_N = gt_ref_clk_clk_n;
  assign gt_ref_clk_0_1_CLK_P = gt_ref_clk_clk_p;
  assign gt_refclk_out = xxv_ethernet_0_gt_refclk_out;
  assign gt_rst[0] = util_vector_logic_0_Res;
  assign gt_rx_0_1_gt_port_0_n = gt_rx_gt_port_0_n;
  assign gt_rx_0_1_gt_port_0_p = gt_rx_gt_port_0_p;
  assign gt_rx_0_1_gt_port_1_n = gt_rx_gt_port_1_n;
  assign gt_rx_0_1_gt_port_1_p = gt_rx_gt_port_1_p;
  assign gt_rx_0_1_gt_port_2_n = gt_rx_gt_port_2_n;
  assign gt_rx_0_1_gt_port_2_p = gt_rx_gt_port_2_p;
  assign gt_rx_0_1_gt_port_3_n = gt_rx_gt_port_3_n;
  assign gt_rx_0_1_gt_port_3_p = gt_rx_gt_port_3_p;
  assign gt_tx_gt_port_0_n = xxv_ethernet_0_gt_tx_gt_port_0_n;
  assign gt_tx_gt_port_0_p = xxv_ethernet_0_gt_tx_gt_port_0_p;
  assign gt_tx_gt_port_1_n = xxv_ethernet_0_gt_tx_gt_port_1_n;
  assign gt_tx_gt_port_1_p = xxv_ethernet_0_gt_tx_gt_port_1_p;
  assign gt_tx_gt_port_2_n = xxv_ethernet_0_gt_tx_gt_port_2_n;
  assign gt_tx_gt_port_2_p = xxv_ethernet_0_gt_tx_gt_port_2_p;
  assign gt_tx_gt_port_3_n = xxv_ethernet_0_gt_tx_gt_port_3_n;
  assign gt_tx_gt_port_3_p = xxv_ethernet_0_gt_tx_gt_port_3_p;
  assign hier_1_M_AXIS_0_TREADY = M_AXIS_1_tready;
  assign hier_2_M_AXIS_0_TREADY = M_AXIS_2_tready;
  assign hier_3_M_AXIS_0_TREADY = M_AXIS_3_tready;
  assign pl_clk0_0 = zynq_ultra_ps_e_0_pl_clk0;
  assign pl_clk1_0 = zynq_ultra_ps_e_0_pl_clk1;
  assign probe_out0_0[0] = xxv_ethernet_0_user_tx_reset_0;
  assign probe_out0_1[9:0] = vio_length_probe_out0;
  hier_0_imp_MHUNTD hier_0
       (.M_AXIS_0_tdata(axis_data_fifo_rx_M_AXIS_TDATA),
        .M_AXIS_0_tkeep(axis_data_fifo_rx_M_AXIS_TKEEP),
        .M_AXIS_0_tlast(axis_data_fifo_rx_M_AXIS_TLAST),
        .M_AXIS_0_tready(axis_data_fifo_rx_M_AXIS_TREADY),
        .M_AXIS_0_tuser(axis_data_fifo_rx_M_AXIS_TUSER),
        .M_AXIS_0_tvalid(axis_data_fifo_rx_M_AXIS_TVALID),
        .M_AXIS_tdata(axis_data_fifo_tx_M_AXIS_TDATA),
        .M_AXIS_tkeep(axis_data_fifo_tx_M_AXIS_TKEEP),
        .M_AXIS_tlast(axis_data_fifo_tx_M_AXIS_TLAST),
        .M_AXIS_tready(axis_data_fifo_tx_M_AXIS_TREADY),
        .M_AXIS_tvalid(axis_data_fifo_tx_M_AXIS_TVALID),
        .S_AXIS_0_tdata(S_AXIS_0_1_TDATA),
        .S_AXIS_0_tkeep(S_AXIS_0_1_TKEEP),
        .S_AXIS_0_tlast(S_AXIS_0_1_TLAST),
        .S_AXIS_0_tready(S_AXIS_0_1_TREADY),
        .S_AXIS_0_tvalid(S_AXIS_0_1_TVALID),
        .S_AXIS_tdata(xxv_ethernet_0_axis_rx_0_TDATA),
        .S_AXIS_tkeep(xxv_ethernet_0_axis_rx_0_TKEEP),
        .S_AXIS_tlast(xxv_ethernet_0_axis_rx_0_TLAST),
        .S_AXIS_tuser(xxv_ethernet_0_axis_rx_0_TUSER),
        .S_AXIS_tvalid(xxv_ethernet_0_axis_rx_0_TVALID),
        .ext_reset_in(zynq_ultra_ps_e_0_pl_resetn0),
        .gt_refclk_out(xxv_ethernet_0_gt_refclk_out),
        .m_axis_aclk(xxv_ethernet_0_tx_clk_out_0),
        .s_axis_aclk(xxv_ethernet_0_rx_clk_out_0),
        .s_axis_aresetn(proc_sys_reset_rx_clk1_peripheral_aresetn));
  hier_1_imp_JJAEZ6 hier_1
       (.M_AXIS_0_tdata(hier_1_M_AXIS_0_TDATA),
        .M_AXIS_0_tkeep(hier_1_M_AXIS_0_TKEEP),
        .M_AXIS_0_tlast(hier_1_M_AXIS_0_TLAST),
        .M_AXIS_0_tready(hier_1_M_AXIS_0_TREADY),
        .M_AXIS_0_tuser(hier_1_M_AXIS_0_TUSER),
        .M_AXIS_0_tvalid(hier_1_M_AXIS_0_TVALID),
        .M_AXIS_tdata(hier_1_M_AXIS_TDATA),
        .M_AXIS_tkeep(hier_1_M_AXIS_TKEEP),
        .M_AXIS_tlast(hier_1_M_AXIS_TLAST),
        .M_AXIS_tready(hier_1_M_AXIS_TREADY),
        .M_AXIS_tvalid(hier_1_M_AXIS_TVALID),
        .S_AXIS_0_tdata(S_AXIS_0_0_1_TDATA),
        .S_AXIS_0_tkeep(S_AXIS_0_0_1_TKEEP),
        .S_AXIS_0_tlast(S_AXIS_0_0_1_TLAST),
        .S_AXIS_0_tready(S_AXIS_0_0_1_TREADY),
        .S_AXIS_0_tvalid(S_AXIS_0_0_1_TVALID),
        .S_AXIS_tdata(S_AXIS_1_TDATA),
        .S_AXIS_tkeep(S_AXIS_1_TKEEP),
        .S_AXIS_tlast(S_AXIS_1_TLAST),
        .S_AXIS_tuser(S_AXIS_1_TUSER),
        .S_AXIS_tvalid(S_AXIS_1_TVALID),
        .ext_reset_in(zynq_ultra_ps_e_0_pl_resetn0),
        .gt_refclk_out(xxv_ethernet_0_gt_refclk_out),
        .m_axis_aclk(m_axis_aclk_1),
        .s_axis_aclk(xxv_ethernet_0_rx_clk_out_1),
        .s_axis_aresetn(proc_sys_reset_rx_clk1_peripheral_aresetn));
  hier_2_imp_ZHJ3IV hier_2
       (.M_AXIS_0_tdata(hier_2_M_AXIS_0_TDATA),
        .M_AXIS_0_tkeep(hier_2_M_AXIS_0_TKEEP),
        .M_AXIS_0_tlast(hier_2_M_AXIS_0_TLAST),
        .M_AXIS_0_tready(hier_2_M_AXIS_0_TREADY),
        .M_AXIS_0_tuser(hier_2_M_AXIS_0_TUSER),
        .M_AXIS_0_tvalid(hier_2_M_AXIS_0_TVALID),
        .M_AXIS_tdata(hier_2_M_AXIS_TDATA),
        .M_AXIS_tkeep(hier_2_M_AXIS_TKEEP),
        .M_AXIS_tlast(hier_2_M_AXIS_TLAST),
        .M_AXIS_tready(hier_2_M_AXIS_TREADY),
        .M_AXIS_tvalid(hier_2_M_AXIS_TVALID),
        .S_AXIS_0_tdata(S_AXIS_0_1_1_TDATA),
        .S_AXIS_0_tkeep(S_AXIS_0_1_1_TKEEP),
        .S_AXIS_0_tlast(S_AXIS_0_1_1_TLAST),
        .S_AXIS_0_tready(S_AXIS_0_1_1_TREADY),
        .S_AXIS_0_tvalid(S_AXIS_0_1_1_TVALID),
        .S_AXIS_tdata(xxv_ethernet_0_axis_rx_2_TDATA),
        .S_AXIS_tkeep(xxv_ethernet_0_axis_rx_2_TKEEP),
        .S_AXIS_tlast(xxv_ethernet_0_axis_rx_2_TLAST),
        .S_AXIS_tuser(xxv_ethernet_0_axis_rx_2_TUSER),
        .S_AXIS_tvalid(xxv_ethernet_0_axis_rx_2_TVALID),
        .ext_reset_in(zynq_ultra_ps_e_0_pl_resetn0),
        .gt_refclk_out(xxv_ethernet_0_gt_refclk_out),
        .m_axis_aclk(m_axis_aclk_2),
        .s_axis_aclk(xxv_ethernet_0_rx_clk_out_2),
        .s_axis_aresetn(proc_sys_reset_rx_clk1_peripheral_aresetn));
  hier_3_imp_T10LHW hier_3
       (.M_AXIS_0_tdata(hier_3_M_AXIS_0_TDATA),
        .M_AXIS_0_tkeep(hier_3_M_AXIS_0_TKEEP),
        .M_AXIS_0_tlast(hier_3_M_AXIS_0_TLAST),
        .M_AXIS_0_tready(hier_3_M_AXIS_0_TREADY),
        .M_AXIS_0_tuser(hier_3_M_AXIS_0_TUSER),
        .M_AXIS_0_tvalid(hier_3_M_AXIS_0_TVALID),
        .M_AXIS_tdata(hier_3_M_AXIS_TDATA),
        .M_AXIS_tkeep(hier_3_M_AXIS_TKEEP),
        .M_AXIS_tlast(hier_3_M_AXIS_TLAST),
        .M_AXIS_tready(hier_3_M_AXIS_TREADY),
        .M_AXIS_tvalid(hier_3_M_AXIS_TVALID),
        .S_AXIS_0_tdata(S_AXIS_0_2_1_TDATA),
        .S_AXIS_0_tkeep(S_AXIS_0_2_1_TKEEP),
        .S_AXIS_0_tlast(S_AXIS_0_2_1_TLAST),
        .S_AXIS_0_tready(S_AXIS_0_2_1_TREADY),
        .S_AXIS_0_tvalid(S_AXIS_0_2_1_TVALID),
        .S_AXIS_tdata(xxv_ethernet_0_axis_rx_3_TDATA),
        .S_AXIS_tkeep(xxv_ethernet_0_axis_rx_3_TKEEP),
        .S_AXIS_tlast(xxv_ethernet_0_axis_rx_3_TLAST),
        .S_AXIS_tuser(xxv_ethernet_0_axis_rx_3_TUSER),
        .S_AXIS_tvalid(xxv_ethernet_0_axis_rx_3_TVALID),
        .ext_reset_in(zynq_ultra_ps_e_0_pl_resetn0),
        .gt_refclk_out(xxv_ethernet_0_gt_refclk_out),
        .m_axis_aclk(m_axis_aclk_3),
        .s_axis_aclk(xxv_ethernet_0_rx_clk_out_3),
        .s_axis_aresetn(proc_sys_reset_rx_clk1_peripheral_aresetn));
  design_1_proc_sys_reset_0_0 proc_sys_reset_120
       (.aux_reset_in(1'b1),
        .dcm_locked(1'b1),
        .ext_reset_in(zynq_ultra_ps_e_0_pl_resetn0),
        .mb_debug_sys_rst(1'b0),
        .peripheral_reset(proc_sys_reset_120_peripheral_reset),
        .slowest_sync_clk(zynq_ultra_ps_e_0_pl_clk2));
  design_1_proc_sys_reset_120_0 proc_sys_reset_121
       (.aux_reset_in(1'b1),
        .dcm_locked(1'b1),
        .ext_reset_in(zynq_ultra_ps_e_0_pl_resetn0),
        .interconnect_aresetn(proc_sys_reset_121_interconnect_aresetn),
        .mb_debug_sys_rst(1'b0),
        .peripheral_aresetn(proc_sys_reset_121_peripheral_aresetn),
        .slowest_sync_clk(zynq_ultra_ps_e_0_pl_clk1));
  design_1_proc_sys_reset_rx_clk_0 proc_sys_reset_rx_clk1
       (.aux_reset_in(1'b1),
        .dcm_locked(1'b1),
        .ext_reset_in(zynq_ultra_ps_e_0_pl_resetn0),
        .mb_debug_sys_rst(1'b0),
        .peripheral_aresetn(proc_sys_reset_rx_clk1_peripheral_aresetn),
        .slowest_sync_clk(xxv_ethernet_0_gt_refclk_out));
  design_1_smartconnect_0_0 smartconnect_0
       (.M00_AXI_araddr(smartconnect_0_M00_AXI_ARADDR),
        .M00_AXI_arready(smartconnect_0_M00_AXI_ARREADY),
        .M00_AXI_arvalid(smartconnect_0_M00_AXI_ARVALID),
        .M00_AXI_awaddr(smartconnect_0_M00_AXI_AWADDR),
        .M00_AXI_awready(smartconnect_0_M00_AXI_AWREADY),
        .M00_AXI_awvalid(smartconnect_0_M00_AXI_AWVALID),
        .M00_AXI_bready(smartconnect_0_M00_AXI_BREADY),
        .M00_AXI_bresp(smartconnect_0_M00_AXI_BRESP),
        .M00_AXI_bvalid(smartconnect_0_M00_AXI_BVALID),
        .M00_AXI_rdata(smartconnect_0_M00_AXI_RDATA),
        .M00_AXI_rready(smartconnect_0_M00_AXI_RREADY),
        .M00_AXI_rresp(smartconnect_0_M00_AXI_RRESP),
        .M00_AXI_rvalid(smartconnect_0_M00_AXI_RVALID),
        .M00_AXI_wdata(smartconnect_0_M00_AXI_WDATA),
        .M00_AXI_wready(smartconnect_0_M00_AXI_WREADY),
        .M00_AXI_wstrb(smartconnect_0_M00_AXI_WSTRB),
        .M00_AXI_wvalid(smartconnect_0_M00_AXI_WVALID),
        .M01_AXI_araddr(smartconnect_0_M01_AXI_ARADDR),
        .M01_AXI_arready(smartconnect_0_M01_AXI_ARREADY),
        .M01_AXI_arvalid(smartconnect_0_M01_AXI_ARVALID),
        .M01_AXI_awaddr(smartconnect_0_M01_AXI_AWADDR),
        .M01_AXI_awready(smartconnect_0_M01_AXI_AWREADY),
        .M01_AXI_awvalid(smartconnect_0_M01_AXI_AWVALID),
        .M01_AXI_bready(smartconnect_0_M01_AXI_BREADY),
        .M01_AXI_bresp(smartconnect_0_M01_AXI_BRESP),
        .M01_AXI_bvalid(smartconnect_0_M01_AXI_BVALID),
        .M01_AXI_rdata(smartconnect_0_M01_AXI_RDATA),
        .M01_AXI_rready(smartconnect_0_M01_AXI_RREADY),
        .M01_AXI_rresp(smartconnect_0_M01_AXI_RRESP),
        .M01_AXI_rvalid(smartconnect_0_M01_AXI_RVALID),
        .M01_AXI_wdata(smartconnect_0_M01_AXI_WDATA),
        .M01_AXI_wready(smartconnect_0_M01_AXI_WREADY),
        .M01_AXI_wstrb(smartconnect_0_M01_AXI_WSTRB),
        .M01_AXI_wvalid(smartconnect_0_M01_AXI_WVALID),
        .M02_AXI_araddr(smartconnect_0_M02_AXI_ARADDR),
        .M02_AXI_arready(smartconnect_0_M02_AXI_ARREADY),
        .M02_AXI_arvalid(smartconnect_0_M02_AXI_ARVALID),
        .M02_AXI_awaddr(smartconnect_0_M02_AXI_AWADDR),
        .M02_AXI_awready(smartconnect_0_M02_AXI_AWREADY),
        .M02_AXI_awvalid(smartconnect_0_M02_AXI_AWVALID),
        .M02_AXI_bready(smartconnect_0_M02_AXI_BREADY),
        .M02_AXI_bresp(smartconnect_0_M02_AXI_BRESP),
        .M02_AXI_bvalid(smartconnect_0_M02_AXI_BVALID),
        .M02_AXI_rdata(smartconnect_0_M02_AXI_RDATA),
        .M02_AXI_rready(smartconnect_0_M02_AXI_RREADY),
        .M02_AXI_rresp(smartconnect_0_M02_AXI_RRESP),
        .M02_AXI_rvalid(smartconnect_0_M02_AXI_RVALID),
        .M02_AXI_wdata(smartconnect_0_M02_AXI_WDATA),
        .M02_AXI_wready(smartconnect_0_M02_AXI_WREADY),
        .M02_AXI_wstrb(smartconnect_0_M02_AXI_WSTRB),
        .M02_AXI_wvalid(smartconnect_0_M02_AXI_WVALID),
        .M03_AXI_araddr(smartconnect_0_M03_AXI_ARADDR),
        .M03_AXI_arready(smartconnect_0_M03_AXI_ARREADY),
        .M03_AXI_arvalid(smartconnect_0_M03_AXI_ARVALID),
        .M03_AXI_awaddr(smartconnect_0_M03_AXI_AWADDR),
        .M03_AXI_awready(smartconnect_0_M03_AXI_AWREADY),
        .M03_AXI_awvalid(smartconnect_0_M03_AXI_AWVALID),
        .M03_AXI_bready(smartconnect_0_M03_AXI_BREADY),
        .M03_AXI_bresp(smartconnect_0_M03_AXI_BRESP),
        .M03_AXI_bvalid(smartconnect_0_M03_AXI_BVALID),
        .M03_AXI_rdata(smartconnect_0_M03_AXI_RDATA),
        .M03_AXI_rready(smartconnect_0_M03_AXI_RREADY),
        .M03_AXI_rresp(smartconnect_0_M03_AXI_RRESP),
        .M03_AXI_rvalid(smartconnect_0_M03_AXI_RVALID),
        .M03_AXI_wdata(smartconnect_0_M03_AXI_WDATA),
        .M03_AXI_wready(smartconnect_0_M03_AXI_WREADY),
        .M03_AXI_wstrb(smartconnect_0_M03_AXI_WSTRB),
        .M03_AXI_wvalid(smartconnect_0_M03_AXI_WVALID),
        .S00_AXI_araddr(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARADDR),
        .S00_AXI_arburst(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARBURST),
        .S00_AXI_arcache(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARCACHE),
        .S00_AXI_arid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARID),
        .S00_AXI_arlen(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARLEN),
        .S00_AXI_arlock(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARLOCK),
        .S00_AXI_arprot(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARPROT),
        .S00_AXI_arqos(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARQOS),
        .S00_AXI_arready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARREADY),
        .S00_AXI_arsize(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARSIZE),
        .S00_AXI_aruser(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARUSER),
        .S00_AXI_arvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARVALID),
        .S00_AXI_awaddr(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWADDR),
        .S00_AXI_awburst(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWBURST),
        .S00_AXI_awcache(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWCACHE),
        .S00_AXI_awid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWID),
        .S00_AXI_awlen(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWLEN),
        .S00_AXI_awlock(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWLOCK),
        .S00_AXI_awprot(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWPROT),
        .S00_AXI_awqos(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWQOS),
        .S00_AXI_awready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWREADY),
        .S00_AXI_awsize(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWSIZE),
        .S00_AXI_awuser(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWUSER),
        .S00_AXI_awvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWVALID),
        .S00_AXI_bid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BID),
        .S00_AXI_bready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BREADY),
        .S00_AXI_bresp(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BRESP),
        .S00_AXI_bvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BVALID),
        .S00_AXI_rdata(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RDATA),
        .S00_AXI_rid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RID),
        .S00_AXI_rlast(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RLAST),
        .S00_AXI_rready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RREADY),
        .S00_AXI_rresp(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RRESP),
        .S00_AXI_rvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RVALID),
        .S00_AXI_wdata(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WDATA),
        .S00_AXI_wlast(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WLAST),
        .S00_AXI_wready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WREADY),
        .S00_AXI_wstrb(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WSTRB),
        .S00_AXI_wvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WVALID),
        .aclk(zynq_ultra_ps_e_0_pl_clk1),
        .aresetn(proc_sys_reset_121_interconnect_aresetn));
  design_1_util_vector_logic_0_0 util_vector_logic_0
       (.Op1(proc_sys_reset_rx_clk1_peripheral_aresetn),
        .Res(util_vector_logic_0_Res));
  design_1_vio_reset_0 vio_length
       (.clk(zynq_ultra_ps_e_0_pl_clk1),
        .probe_out0(vio_length_probe_out0));
  design_1_xlconstant_0_0 xlconstant_0
       (.dout(xlconstant_0_dout));
  design_1_xlconstant_0_1 xlconstant_1
       (.dout(xlconstant_1_dout));
  design_1_xxv_ethernet_0_0 xxv_ethernet_0
       (.ctl_tx_send_idle_0(1'b0),
        .ctl_tx_send_idle_1(1'b0),
        .ctl_tx_send_idle_2(1'b0),
        .ctl_tx_send_idle_3(1'b0),
        .ctl_tx_send_lfi_0(1'b0),
        .ctl_tx_send_lfi_1(1'b0),
        .ctl_tx_send_lfi_2(1'b0),
        .ctl_tx_send_lfi_3(1'b0),
        .ctl_tx_send_rfi_0(1'b0),
        .ctl_tx_send_rfi_1(1'b0),
        .ctl_tx_send_rfi_2(1'b0),
        .ctl_tx_send_rfi_3(1'b0),
        .dclk(zynq_ultra_ps_e_0_pl_clk2),
        .gt_refclk_n(gt_ref_clk_0_1_CLK_N),
        .gt_refclk_out(xxv_ethernet_0_gt_refclk_out),
        .gt_refclk_p(gt_ref_clk_0_1_CLK_P),
        .gt_rxn_in_0(gt_rx_0_1_gt_port_0_n),
        .gt_rxn_in_1(gt_rx_0_1_gt_port_1_n),
        .gt_rxn_in_2(gt_rx_0_1_gt_port_2_n),
        .gt_rxn_in_3(gt_rx_0_1_gt_port_3_n),
        .gt_rxp_in_0(gt_rx_0_1_gt_port_0_p),
        .gt_rxp_in_1(gt_rx_0_1_gt_port_1_p),
        .gt_rxp_in_2(gt_rx_0_1_gt_port_2_p),
        .gt_rxp_in_3(gt_rx_0_1_gt_port_3_p),
        .gt_txn_out_0(xxv_ethernet_0_gt_tx_gt_port_0_n),
        .gt_txn_out_1(xxv_ethernet_0_gt_tx_gt_port_1_n),
        .gt_txn_out_2(xxv_ethernet_0_gt_tx_gt_port_2_n),
        .gt_txn_out_3(xxv_ethernet_0_gt_tx_gt_port_3_n),
        .gt_txp_out_0(xxv_ethernet_0_gt_tx_gt_port_0_p),
        .gt_txp_out_1(xxv_ethernet_0_gt_tx_gt_port_1_p),
        .gt_txp_out_2(xxv_ethernet_0_gt_tx_gt_port_2_p),
        .gt_txp_out_3(xxv_ethernet_0_gt_tx_gt_port_3_p),
        .gtwiz_reset_rx_datapath_0(xlconstant_1_dout[0]),
        .gtwiz_reset_rx_datapath_1(xlconstant_1_dout[0]),
        .gtwiz_reset_rx_datapath_2(xlconstant_1_dout[0]),
        .gtwiz_reset_rx_datapath_3(xlconstant_1_dout[0]),
        .gtwiz_reset_tx_datapath_0(xlconstant_1_dout[0]),
        .gtwiz_reset_tx_datapath_1(xlconstant_1_dout[0]),
        .gtwiz_reset_tx_datapath_2(xlconstant_1_dout[0]),
        .gtwiz_reset_tx_datapath_3(xlconstant_1_dout[0]),
        .pm_tick_0(xlconstant_1_dout[0]),
        .pm_tick_1(xlconstant_1_dout[0]),
        .pm_tick_2(xlconstant_1_dout[0]),
        .pm_tick_3(xlconstant_1_dout[0]),
        .qpllreset_in_0(1'b0),
        .rx_axis_tdata_0(xxv_ethernet_0_axis_rx_0_TDATA),
        .rx_axis_tdata_1(S_AXIS_1_TDATA),
        .rx_axis_tdata_2(xxv_ethernet_0_axis_rx_2_TDATA),
        .rx_axis_tdata_3(xxv_ethernet_0_axis_rx_3_TDATA),
        .rx_axis_tkeep_0(xxv_ethernet_0_axis_rx_0_TKEEP),
        .rx_axis_tkeep_1(S_AXIS_1_TKEEP),
        .rx_axis_tkeep_2(xxv_ethernet_0_axis_rx_2_TKEEP),
        .rx_axis_tkeep_3(xxv_ethernet_0_axis_rx_3_TKEEP),
        .rx_axis_tlast_0(xxv_ethernet_0_axis_rx_0_TLAST),
        .rx_axis_tlast_1(S_AXIS_1_TLAST),
        .rx_axis_tlast_2(xxv_ethernet_0_axis_rx_2_TLAST),
        .rx_axis_tlast_3(xxv_ethernet_0_axis_rx_3_TLAST),
        .rx_axis_tuser_0(xxv_ethernet_0_axis_rx_0_TUSER),
        .rx_axis_tuser_1(S_AXIS_1_TUSER),
        .rx_axis_tuser_2(xxv_ethernet_0_axis_rx_2_TUSER),
        .rx_axis_tuser_3(xxv_ethernet_0_axis_rx_3_TUSER),
        .rx_axis_tvalid_0(xxv_ethernet_0_axis_rx_0_TVALID),
        .rx_axis_tvalid_1(S_AXIS_1_TVALID),
        .rx_axis_tvalid_2(xxv_ethernet_0_axis_rx_2_TVALID),
        .rx_axis_tvalid_3(xxv_ethernet_0_axis_rx_3_TVALID),
        .rx_clk_out_0(xxv_ethernet_0_rx_clk_out_0),
        .rx_clk_out_1(xxv_ethernet_0_rx_clk_out_1),
        .rx_clk_out_2(xxv_ethernet_0_rx_clk_out_2),
        .rx_clk_out_3(xxv_ethernet_0_rx_clk_out_3),
        .rx_core_clk_0(xxv_ethernet_0_rx_clk_out_0),
        .rx_core_clk_1(xxv_ethernet_0_rx_clk_out_1),
        .rx_core_clk_2(xxv_ethernet_0_rx_clk_out_2),
        .rx_core_clk_3(xxv_ethernet_0_rx_clk_out_3),
        .rx_reset_0(xlconstant_1_dout[0]),
        .rx_reset_1(xlconstant_1_dout[0]),
        .rx_reset_2(xlconstant_1_dout[0]),
        .rx_reset_3(xlconstant_1_dout[0]),
        .rxoutclksel_in_0(xlconstant_0_dout),
        .rxoutclksel_in_1(xlconstant_0_dout),
        .rxoutclksel_in_2(xlconstant_0_dout),
        .rxoutclksel_in_3(xlconstant_0_dout),
        .s_axi_aclk_0(zynq_ultra_ps_e_0_pl_clk1),
        .s_axi_aclk_1(zynq_ultra_ps_e_0_pl_clk1),
        .s_axi_aclk_2(zynq_ultra_ps_e_0_pl_clk1),
        .s_axi_aclk_3(zynq_ultra_ps_e_0_pl_clk1),
        .s_axi_araddr_0(smartconnect_0_M00_AXI_ARADDR),
        .s_axi_araddr_1(smartconnect_0_M01_AXI_ARADDR),
        .s_axi_araddr_2(smartconnect_0_M02_AXI_ARADDR),
        .s_axi_araddr_3(smartconnect_0_M03_AXI_ARADDR),
        .s_axi_aresetn_0(proc_sys_reset_121_peripheral_aresetn),
        .s_axi_aresetn_1(proc_sys_reset_121_peripheral_aresetn),
        .s_axi_aresetn_2(proc_sys_reset_121_peripheral_aresetn),
        .s_axi_aresetn_3(proc_sys_reset_121_peripheral_aresetn),
        .s_axi_arready_0(smartconnect_0_M00_AXI_ARREADY),
        .s_axi_arready_1(smartconnect_0_M01_AXI_ARREADY),
        .s_axi_arready_2(smartconnect_0_M02_AXI_ARREADY),
        .s_axi_arready_3(smartconnect_0_M03_AXI_ARREADY),
        .s_axi_arvalid_0(smartconnect_0_M00_AXI_ARVALID),
        .s_axi_arvalid_1(smartconnect_0_M01_AXI_ARVALID),
        .s_axi_arvalid_2(smartconnect_0_M02_AXI_ARVALID),
        .s_axi_arvalid_3(smartconnect_0_M03_AXI_ARVALID),
        .s_axi_awaddr_0(smartconnect_0_M00_AXI_AWADDR),
        .s_axi_awaddr_1(smartconnect_0_M01_AXI_AWADDR),
        .s_axi_awaddr_2(smartconnect_0_M02_AXI_AWADDR),
        .s_axi_awaddr_3(smartconnect_0_M03_AXI_AWADDR),
        .s_axi_awready_0(smartconnect_0_M00_AXI_AWREADY),
        .s_axi_awready_1(smartconnect_0_M01_AXI_AWREADY),
        .s_axi_awready_2(smartconnect_0_M02_AXI_AWREADY),
        .s_axi_awready_3(smartconnect_0_M03_AXI_AWREADY),
        .s_axi_awvalid_0(smartconnect_0_M00_AXI_AWVALID),
        .s_axi_awvalid_1(smartconnect_0_M01_AXI_AWVALID),
        .s_axi_awvalid_2(smartconnect_0_M02_AXI_AWVALID),
        .s_axi_awvalid_3(smartconnect_0_M03_AXI_AWVALID),
        .s_axi_bready_0(smartconnect_0_M00_AXI_BREADY),
        .s_axi_bready_1(smartconnect_0_M01_AXI_BREADY),
        .s_axi_bready_2(smartconnect_0_M02_AXI_BREADY),
        .s_axi_bready_3(smartconnect_0_M03_AXI_BREADY),
        .s_axi_bresp_0(smartconnect_0_M00_AXI_BRESP),
        .s_axi_bresp_1(smartconnect_0_M01_AXI_BRESP),
        .s_axi_bresp_2(smartconnect_0_M02_AXI_BRESP),
        .s_axi_bresp_3(smartconnect_0_M03_AXI_BRESP),
        .s_axi_bvalid_0(smartconnect_0_M00_AXI_BVALID),
        .s_axi_bvalid_1(smartconnect_0_M01_AXI_BVALID),
        .s_axi_bvalid_2(smartconnect_0_M02_AXI_BVALID),
        .s_axi_bvalid_3(smartconnect_0_M03_AXI_BVALID),
        .s_axi_rdata_0(smartconnect_0_M00_AXI_RDATA),
        .s_axi_rdata_1(smartconnect_0_M01_AXI_RDATA),
        .s_axi_rdata_2(smartconnect_0_M02_AXI_RDATA),
        .s_axi_rdata_3(smartconnect_0_M03_AXI_RDATA),
        .s_axi_rready_0(smartconnect_0_M00_AXI_RREADY),
        .s_axi_rready_1(smartconnect_0_M01_AXI_RREADY),
        .s_axi_rready_2(smartconnect_0_M02_AXI_RREADY),
        .s_axi_rready_3(smartconnect_0_M03_AXI_RREADY),
        .s_axi_rresp_0(smartconnect_0_M00_AXI_RRESP),
        .s_axi_rresp_1(smartconnect_0_M01_AXI_RRESP),
        .s_axi_rresp_2(smartconnect_0_M02_AXI_RRESP),
        .s_axi_rresp_3(smartconnect_0_M03_AXI_RRESP),
        .s_axi_rvalid_0(smartconnect_0_M00_AXI_RVALID),
        .s_axi_rvalid_1(smartconnect_0_M01_AXI_RVALID),
        .s_axi_rvalid_2(smartconnect_0_M02_AXI_RVALID),
        .s_axi_rvalid_3(smartconnect_0_M03_AXI_RVALID),
        .s_axi_wdata_0(smartconnect_0_M00_AXI_WDATA),
        .s_axi_wdata_1(smartconnect_0_M01_AXI_WDATA),
        .s_axi_wdata_2(smartconnect_0_M02_AXI_WDATA),
        .s_axi_wdata_3(smartconnect_0_M03_AXI_WDATA),
        .s_axi_wready_0(smartconnect_0_M00_AXI_WREADY),
        .s_axi_wready_1(smartconnect_0_M01_AXI_WREADY),
        .s_axi_wready_2(smartconnect_0_M02_AXI_WREADY),
        .s_axi_wready_3(smartconnect_0_M03_AXI_WREADY),
        .s_axi_wstrb_0(smartconnect_0_M00_AXI_WSTRB),
        .s_axi_wstrb_1(smartconnect_0_M01_AXI_WSTRB),
        .s_axi_wstrb_2(smartconnect_0_M02_AXI_WSTRB),
        .s_axi_wstrb_3(smartconnect_0_M03_AXI_WSTRB),
        .s_axi_wvalid_0(smartconnect_0_M00_AXI_WVALID),
        .s_axi_wvalid_1(smartconnect_0_M01_AXI_WVALID),
        .s_axi_wvalid_2(smartconnect_0_M02_AXI_WVALID),
        .s_axi_wvalid_3(smartconnect_0_M03_AXI_WVALID),
        .sys_reset(proc_sys_reset_120_peripheral_reset),
        .tx_axis_tdata_0(axis_data_fifo_tx_M_AXIS_TDATA),
        .tx_axis_tdata_1(hier_1_M_AXIS_TDATA),
        .tx_axis_tdata_2(hier_2_M_AXIS_TDATA),
        .tx_axis_tdata_3(hier_3_M_AXIS_TDATA),
        .tx_axis_tkeep_0(axis_data_fifo_tx_M_AXIS_TKEEP),
        .tx_axis_tkeep_1(hier_1_M_AXIS_TKEEP),
        .tx_axis_tkeep_2(hier_2_M_AXIS_TKEEP),
        .tx_axis_tkeep_3(hier_3_M_AXIS_TKEEP),
        .tx_axis_tlast_0(axis_data_fifo_tx_M_AXIS_TLAST),
        .tx_axis_tlast_1(hier_1_M_AXIS_TLAST),
        .tx_axis_tlast_2(hier_2_M_AXIS_TLAST),
        .tx_axis_tlast_3(hier_3_M_AXIS_TLAST),
        .tx_axis_tready_0(axis_data_fifo_tx_M_AXIS_TREADY),
        .tx_axis_tready_1(hier_1_M_AXIS_TREADY),
        .tx_axis_tready_2(hier_2_M_AXIS_TREADY),
        .tx_axis_tready_3(hier_3_M_AXIS_TREADY),
        .tx_axis_tuser_0(1'b0),
        .tx_axis_tuser_1(1'b0),
        .tx_axis_tuser_2(1'b0),
        .tx_axis_tuser_3(1'b0),
        .tx_axis_tvalid_0(axis_data_fifo_tx_M_AXIS_TVALID),
        .tx_axis_tvalid_1(hier_1_M_AXIS_TVALID),
        .tx_axis_tvalid_2(hier_2_M_AXIS_TVALID),
        .tx_axis_tvalid_3(hier_3_M_AXIS_TVALID),
        .tx_clk_out_0(xxv_ethernet_0_tx_clk_out_0),
        .tx_clk_out_1(m_axis_aclk_1),
        .tx_clk_out_2(m_axis_aclk_2),
        .tx_clk_out_3(m_axis_aclk_3),
        .tx_preamblein_0(xlconstant_1_dout),
        .tx_preamblein_1(xlconstant_1_dout),
        .tx_preamblein_2(xlconstant_1_dout),
        .tx_preamblein_3(xlconstant_1_dout),
        .tx_reset_0(xlconstant_1_dout[0]),
        .tx_reset_1(xlconstant_1_dout[0]),
        .tx_reset_2(xlconstant_1_dout[0]),
        .tx_reset_3(xlconstant_1_dout[0]),
        .txoutclksel_in_0(xlconstant_0_dout),
        .txoutclksel_in_1(xlconstant_0_dout),
        .txoutclksel_in_2(xlconstant_0_dout),
        .txoutclksel_in_3(xlconstant_0_dout),
        .user_tx_reset_0(xxv_ethernet_0_user_tx_reset_0));
  design_1_zynq_ultra_ps_e_0_0 zynq_ultra_ps_e_0
       (.maxigp0_araddr(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARADDR),
        .maxigp0_arburst(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARBURST),
        .maxigp0_arcache(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARCACHE),
        .maxigp0_arid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARID),
        .maxigp0_arlen(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARLEN),
        .maxigp0_arlock(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARLOCK),
        .maxigp0_arprot(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARPROT),
        .maxigp0_arqos(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARQOS),
        .maxigp0_arready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARREADY),
        .maxigp0_arsize(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARSIZE),
        .maxigp0_aruser(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARUSER),
        .maxigp0_arvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_ARVALID),
        .maxigp0_awaddr(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWADDR),
        .maxigp0_awburst(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWBURST),
        .maxigp0_awcache(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWCACHE),
        .maxigp0_awid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWID),
        .maxigp0_awlen(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWLEN),
        .maxigp0_awlock(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWLOCK),
        .maxigp0_awprot(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWPROT),
        .maxigp0_awqos(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWQOS),
        .maxigp0_awready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWREADY),
        .maxigp0_awsize(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWSIZE),
        .maxigp0_awuser(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWUSER),
        .maxigp0_awvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_AWVALID),
        .maxigp0_bid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BID),
        .maxigp0_bready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BREADY),
        .maxigp0_bresp(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BRESP),
        .maxigp0_bvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_BVALID),
        .maxigp0_rdata(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RDATA),
        .maxigp0_rid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RID),
        .maxigp0_rlast(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RLAST),
        .maxigp0_rready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RREADY),
        .maxigp0_rresp(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RRESP),
        .maxigp0_rvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_RVALID),
        .maxigp0_wdata(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WDATA),
        .maxigp0_wlast(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WLAST),
        .maxigp0_wready(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WREADY),
        .maxigp0_wstrb(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WSTRB),
        .maxigp0_wvalid(zynq_ultra_ps_e_0_M_AXI_HPM0_FPD_WVALID),
        .maxihpm0_fpd_aclk(zynq_ultra_ps_e_0_pl_clk1),
        .pl_clk0(zynq_ultra_ps_e_0_pl_clk0),
        .pl_clk1(zynq_ultra_ps_e_0_pl_clk1),
        .pl_clk2(zynq_ultra_ps_e_0_pl_clk2),
        .pl_ps_irq0(1'b0),
        .pl_resetn0(zynq_ultra_ps_e_0_pl_resetn0));
endmodule

module hier_0_imp_MHUNTD
   (M_AXIS_0_tdata,
    M_AXIS_0_tkeep,
    M_AXIS_0_tlast,
    M_AXIS_0_tready,
    M_AXIS_0_tuser,
    M_AXIS_0_tvalid,
    M_AXIS_tdata,
    M_AXIS_tkeep,
    M_AXIS_tlast,
    M_AXIS_tready,
    M_AXIS_tvalid,
    S_AXIS_0_tdata,
    S_AXIS_0_tkeep,
    S_AXIS_0_tlast,
    S_AXIS_0_tready,
    S_AXIS_0_tvalid,
    S_AXIS_tdata,
    S_AXIS_tkeep,
    S_AXIS_tlast,
    S_AXIS_tuser,
    S_AXIS_tvalid,
    ext_reset_in,
    gt_refclk_out,
    m_axis_aclk,
    s_axis_aclk,
    s_axis_aresetn);
  output [63:0]M_AXIS_0_tdata;
  output [7:0]M_AXIS_0_tkeep;
  output M_AXIS_0_tlast;
  input M_AXIS_0_tready;
  output [0:0]M_AXIS_0_tuser;
  output M_AXIS_0_tvalid;
  output [63:0]M_AXIS_tdata;
  output [7:0]M_AXIS_tkeep;
  output M_AXIS_tlast;
  input M_AXIS_tready;
  output M_AXIS_tvalid;
  input [63:0]S_AXIS_0_tdata;
  input [7:0]S_AXIS_0_tkeep;
  input S_AXIS_0_tlast;
  output S_AXIS_0_tready;
  input S_AXIS_0_tvalid;
  input [63:0]S_AXIS_tdata;
  input [7:0]S_AXIS_tkeep;
  input S_AXIS_tlast;
  input [0:0]S_AXIS_tuser;
  input S_AXIS_tvalid;
  input ext_reset_in;
  input gt_refclk_out;
  input m_axis_aclk;
  input s_axis_aclk;
  input s_axis_aresetn;

  wire [63:0]S_AXIS_0_1_TDATA;
  wire [7:0]S_AXIS_0_1_TKEEP;
  wire S_AXIS_0_1_TLAST;
  wire S_AXIS_0_1_TREADY;
  wire S_AXIS_0_1_TVALID;
  wire [63:0]axis_data_fifo_rx_M_AXIS_TDATA;
  wire [7:0]axis_data_fifo_rx_M_AXIS_TKEEP;
  wire axis_data_fifo_rx_M_AXIS_TLAST;
  wire axis_data_fifo_rx_M_AXIS_TREADY;
  wire [0:0]axis_data_fifo_rx_M_AXIS_TUSER;
  wire axis_data_fifo_rx_M_AXIS_TVALID;
  wire [63:0]axis_data_fifo_tx_M_AXIS_TDATA;
  wire [7:0]axis_data_fifo_tx_M_AXIS_TKEEP;
  wire axis_data_fifo_tx_M_AXIS_TLAST;
  wire axis_data_fifo_tx_M_AXIS_TREADY;
  wire axis_data_fifo_tx_M_AXIS_TVALID;
  wire [0:0]proc_sys_reset_0_peripheral_aresetn;
  wire proc_sys_reset_rx_clk1_peripheral_aresetn;
  wire [63:0]xxv_ethernet_0_axis_rx_0_TDATA;
  wire [7:0]xxv_ethernet_0_axis_rx_0_TKEEP;
  wire xxv_ethernet_0_axis_rx_0_TLAST;
  wire [0:0]xxv_ethernet_0_axis_rx_0_TUSER;
  wire xxv_ethernet_0_axis_rx_0_TVALID;
  wire xxv_ethernet_0_gt_refclk_out;
  wire xxv_ethernet_0_rx_clk_out_0;
  wire xxv_ethernet_0_tx_clk_out_0;
  wire zynq_ultra_ps_e_0_pl_resetn0;

  assign M_AXIS_0_tdata[63:0] = axis_data_fifo_rx_M_AXIS_TDATA;
  assign M_AXIS_0_tkeep[7:0] = axis_data_fifo_rx_M_AXIS_TKEEP;
  assign M_AXIS_0_tlast = axis_data_fifo_rx_M_AXIS_TLAST;
  assign M_AXIS_0_tuser[0] = axis_data_fifo_rx_M_AXIS_TUSER;
  assign M_AXIS_0_tvalid = axis_data_fifo_rx_M_AXIS_TVALID;
  assign M_AXIS_tdata[63:0] = axis_data_fifo_tx_M_AXIS_TDATA;
  assign M_AXIS_tkeep[7:0] = axis_data_fifo_tx_M_AXIS_TKEEP;
  assign M_AXIS_tlast = axis_data_fifo_tx_M_AXIS_TLAST;
  assign M_AXIS_tvalid = axis_data_fifo_tx_M_AXIS_TVALID;
  assign S_AXIS_0_1_TDATA = S_AXIS_0_tdata[63:0];
  assign S_AXIS_0_1_TKEEP = S_AXIS_0_tkeep[7:0];
  assign S_AXIS_0_1_TLAST = S_AXIS_0_tlast;
  assign S_AXIS_0_1_TVALID = S_AXIS_0_tvalid;
  assign S_AXIS_0_tready = S_AXIS_0_1_TREADY;
  assign axis_data_fifo_rx_M_AXIS_TREADY = M_AXIS_0_tready;
  assign axis_data_fifo_tx_M_AXIS_TREADY = M_AXIS_tready;
  assign proc_sys_reset_rx_clk1_peripheral_aresetn = s_axis_aresetn;
  assign xxv_ethernet_0_axis_rx_0_TDATA = S_AXIS_tdata[63:0];
  assign xxv_ethernet_0_axis_rx_0_TKEEP = S_AXIS_tkeep[7:0];
  assign xxv_ethernet_0_axis_rx_0_TLAST = S_AXIS_tlast;
  assign xxv_ethernet_0_axis_rx_0_TUSER = S_AXIS_tuser[0];
  assign xxv_ethernet_0_axis_rx_0_TVALID = S_AXIS_tvalid;
  assign xxv_ethernet_0_gt_refclk_out = gt_refclk_out;
  assign xxv_ethernet_0_rx_clk_out_0 = s_axis_aclk;
  assign xxv_ethernet_0_tx_clk_out_0 = m_axis_aclk;
  assign zynq_ultra_ps_e_0_pl_resetn0 = ext_reset_in;
  design_1_axis_data_fifo_0_1 axis_data_fifo_rx
       (.m_axis_aclk(xxv_ethernet_0_gt_refclk_out),
        .m_axis_tdata(axis_data_fifo_rx_M_AXIS_TDATA),
        .m_axis_tkeep(axis_data_fifo_rx_M_AXIS_TKEEP),
        .m_axis_tlast(axis_data_fifo_rx_M_AXIS_TLAST),
        .m_axis_tready(axis_data_fifo_rx_M_AXIS_TREADY),
        .m_axis_tuser(axis_data_fifo_rx_M_AXIS_TUSER),
        .m_axis_tvalid(axis_data_fifo_rx_M_AXIS_TVALID),
        .s_axis_aclk(xxv_ethernet_0_rx_clk_out_0),
        .s_axis_aresetn(proc_sys_reset_0_peripheral_aresetn),
        .s_axis_tdata(xxv_ethernet_0_axis_rx_0_TDATA),
        .s_axis_tkeep(xxv_ethernet_0_axis_rx_0_TKEEP),
        .s_axis_tlast(xxv_ethernet_0_axis_rx_0_TLAST),
        .s_axis_tuser(xxv_ethernet_0_axis_rx_0_TUSER),
        .s_axis_tvalid(xxv_ethernet_0_axis_rx_0_TVALID));
  design_1_axis_data_fifo_0_0 axis_data_fifo_tx
       (.m_axis_aclk(xxv_ethernet_0_tx_clk_out_0),
        .m_axis_tdata(axis_data_fifo_tx_M_AXIS_TDATA),
        .m_axis_tkeep(axis_data_fifo_tx_M_AXIS_TKEEP),
        .m_axis_tlast(axis_data_fifo_tx_M_AXIS_TLAST),
        .m_axis_tready(axis_data_fifo_tx_M_AXIS_TREADY),
        .m_axis_tvalid(axis_data_fifo_tx_M_AXIS_TVALID),
        .s_axis_aclk(xxv_ethernet_0_gt_refclk_out),
        .s_axis_aresetn(proc_sys_reset_rx_clk1_peripheral_aresetn),
        .s_axis_tdata(S_AXIS_0_1_TDATA),
        .s_axis_tkeep(S_AXIS_0_1_TKEEP),
        .s_axis_tlast(S_AXIS_0_1_TLAST),
        .s_axis_tready(S_AXIS_0_1_TREADY),
        .s_axis_tvalid(S_AXIS_0_1_TVALID));
  design_1_proc_sys_reset_0_1 proc_sys_reset_rx_clk
       (.aux_reset_in(1'b1),
        .dcm_locked(1'b1),
        .ext_reset_in(zynq_ultra_ps_e_0_pl_resetn0),
        .mb_debug_sys_rst(1'b0),
        .peripheral_aresetn(proc_sys_reset_0_peripheral_aresetn),
        .slowest_sync_clk(xxv_ethernet_0_rx_clk_out_0));
endmodule

module hier_1_imp_JJAEZ6
   (M_AXIS_0_tdata,
    M_AXIS_0_tkeep,
    M_AXIS_0_tlast,
    M_AXIS_0_tready,
    M_AXIS_0_tuser,
    M_AXIS_0_tvalid,
    M_AXIS_tdata,
    M_AXIS_tkeep,
    M_AXIS_tlast,
    M_AXIS_tready,
    M_AXIS_tvalid,
    S_AXIS_0_tdata,
    S_AXIS_0_tkeep,
    S_AXIS_0_tlast,
    S_AXIS_0_tready,
    S_AXIS_0_tvalid,
    S_AXIS_tdata,
    S_AXIS_tkeep,
    S_AXIS_tlast,
    S_AXIS_tuser,
    S_AXIS_tvalid,
    ext_reset_in,
    gt_refclk_out,
    m_axis_aclk,
    s_axis_aclk,
    s_axis_aresetn);
  output [63:0]M_AXIS_0_tdata;
  output [7:0]M_AXIS_0_tkeep;
  output M_AXIS_0_tlast;
  input M_AXIS_0_tready;
  output [0:0]M_AXIS_0_tuser;
  output M_AXIS_0_tvalid;
  output [63:0]M_AXIS_tdata;
  output [7:0]M_AXIS_tkeep;
  output M_AXIS_tlast;
  input M_AXIS_tready;
  output M_AXIS_tvalid;
  input [63:0]S_AXIS_0_tdata;
  input [7:0]S_AXIS_0_tkeep;
  input S_AXIS_0_tlast;
  output S_AXIS_0_tready;
  input S_AXIS_0_tvalid;
  input [63:0]S_AXIS_tdata;
  input [7:0]S_AXIS_tkeep;
  input S_AXIS_tlast;
  input [0:0]S_AXIS_tuser;
  input S_AXIS_tvalid;
  input ext_reset_in;
  input gt_refclk_out;
  input m_axis_aclk;
  input s_axis_aclk;
  input s_axis_aresetn;

  wire [63:0]S_AXIS_0_1_TDATA;
  wire [7:0]S_AXIS_0_1_TKEEP;
  wire S_AXIS_0_1_TLAST;
  wire S_AXIS_0_1_TREADY;
  wire S_AXIS_0_1_TVALID;
  wire [63:0]axis_data_fifo_rx_M_AXIS_TDATA;
  wire [7:0]axis_data_fifo_rx_M_AXIS_TKEEP;
  wire axis_data_fifo_rx_M_AXIS_TLAST;
  wire axis_data_fifo_rx_M_AXIS_TREADY;
  wire [0:0]axis_data_fifo_rx_M_AXIS_TUSER;
  wire axis_data_fifo_rx_M_AXIS_TVALID;
  wire [63:0]axis_data_fifo_tx_M_AXIS_TDATA;
  wire [7:0]axis_data_fifo_tx_M_AXIS_TKEEP;
  wire axis_data_fifo_tx_M_AXIS_TLAST;
  wire axis_data_fifo_tx_M_AXIS_TREADY;
  wire axis_data_fifo_tx_M_AXIS_TVALID;
  wire [0:0]proc_sys_reset_0_peripheral_aresetn;
  wire proc_sys_reset_rx_clk1_peripheral_aresetn;
  wire [63:0]xxv_ethernet_0_axis_rx_0_TDATA;
  wire [7:0]xxv_ethernet_0_axis_rx_0_TKEEP;
  wire xxv_ethernet_0_axis_rx_0_TLAST;
  wire [0:0]xxv_ethernet_0_axis_rx_0_TUSER;
  wire xxv_ethernet_0_axis_rx_0_TVALID;
  wire xxv_ethernet_0_gt_refclk_out;
  wire xxv_ethernet_0_rx_clk_out_0;
  wire xxv_ethernet_0_tx_clk_out_0;
  wire zynq_ultra_ps_e_0_pl_resetn0;

  assign M_AXIS_0_tdata[63:0] = axis_data_fifo_rx_M_AXIS_TDATA;
  assign M_AXIS_0_tkeep[7:0] = axis_data_fifo_rx_M_AXIS_TKEEP;
  assign M_AXIS_0_tlast = axis_data_fifo_rx_M_AXIS_TLAST;
  assign M_AXIS_0_tuser[0] = axis_data_fifo_rx_M_AXIS_TUSER;
  assign M_AXIS_0_tvalid = axis_data_fifo_rx_M_AXIS_TVALID;
  assign M_AXIS_tdata[63:0] = axis_data_fifo_tx_M_AXIS_TDATA;
  assign M_AXIS_tkeep[7:0] = axis_data_fifo_tx_M_AXIS_TKEEP;
  assign M_AXIS_tlast = axis_data_fifo_tx_M_AXIS_TLAST;
  assign M_AXIS_tvalid = axis_data_fifo_tx_M_AXIS_TVALID;
  assign S_AXIS_0_1_TDATA = S_AXIS_0_tdata[63:0];
  assign S_AXIS_0_1_TKEEP = S_AXIS_0_tkeep[7:0];
  assign S_AXIS_0_1_TLAST = S_AXIS_0_tlast;
  assign S_AXIS_0_1_TVALID = S_AXIS_0_tvalid;
  assign S_AXIS_0_tready = S_AXIS_0_1_TREADY;
  assign axis_data_fifo_rx_M_AXIS_TREADY = M_AXIS_0_tready;
  assign axis_data_fifo_tx_M_AXIS_TREADY = M_AXIS_tready;
  assign proc_sys_reset_rx_clk1_peripheral_aresetn = s_axis_aresetn;
  assign xxv_ethernet_0_axis_rx_0_TDATA = S_AXIS_tdata[63:0];
  assign xxv_ethernet_0_axis_rx_0_TKEEP = S_AXIS_tkeep[7:0];
  assign xxv_ethernet_0_axis_rx_0_TLAST = S_AXIS_tlast;
  assign xxv_ethernet_0_axis_rx_0_TUSER = S_AXIS_tuser[0];
  assign xxv_ethernet_0_axis_rx_0_TVALID = S_AXIS_tvalid;
  assign xxv_ethernet_0_gt_refclk_out = gt_refclk_out;
  assign xxv_ethernet_0_rx_clk_out_0 = s_axis_aclk;
  assign xxv_ethernet_0_tx_clk_out_0 = m_axis_aclk;
  assign zynq_ultra_ps_e_0_pl_resetn0 = ext_reset_in;
  design_1_axis_data_fifo_rx_0 axis_data_fifo_rx
       (.m_axis_aclk(xxv_ethernet_0_gt_refclk_out),
        .m_axis_tdata(axis_data_fifo_rx_M_AXIS_TDATA),
        .m_axis_tkeep(axis_data_fifo_rx_M_AXIS_TKEEP),
        .m_axis_tlast(axis_data_fifo_rx_M_AXIS_TLAST),
        .m_axis_tready(axis_data_fifo_rx_M_AXIS_TREADY),
        .m_axis_tuser(axis_data_fifo_rx_M_AXIS_TUSER),
        .m_axis_tvalid(axis_data_fifo_rx_M_AXIS_TVALID),
        .s_axis_aclk(xxv_ethernet_0_rx_clk_out_0),
        .s_axis_aresetn(proc_sys_reset_0_peripheral_aresetn),
        .s_axis_tdata(xxv_ethernet_0_axis_rx_0_TDATA),
        .s_axis_tkeep(xxv_ethernet_0_axis_rx_0_TKEEP),
        .s_axis_tlast(xxv_ethernet_0_axis_rx_0_TLAST),
        .s_axis_tuser(xxv_ethernet_0_axis_rx_0_TUSER),
        .s_axis_tvalid(xxv_ethernet_0_axis_rx_0_TVALID));
  design_1_axis_data_fifo_tx_0 axis_data_fifo_tx
       (.m_axis_aclk(xxv_ethernet_0_tx_clk_out_0),
        .m_axis_tdata(axis_data_fifo_tx_M_AXIS_TDATA),
        .m_axis_tkeep(axis_data_fifo_tx_M_AXIS_TKEEP),
        .m_axis_tlast(axis_data_fifo_tx_M_AXIS_TLAST),
        .m_axis_tready(axis_data_fifo_tx_M_AXIS_TREADY),
        .m_axis_tvalid(axis_data_fifo_tx_M_AXIS_TVALID),
        .s_axis_aclk(xxv_ethernet_0_gt_refclk_out),
        .s_axis_aresetn(proc_sys_reset_rx_clk1_peripheral_aresetn),
        .s_axis_tdata(S_AXIS_0_1_TDATA),
        .s_axis_tkeep(S_AXIS_0_1_TKEEP),
        .s_axis_tlast(S_AXIS_0_1_TLAST),
        .s_axis_tready(S_AXIS_0_1_TREADY),
        .s_axis_tvalid(S_AXIS_0_1_TVALID));
  design_1_proc_sys_reset_rx_clk_1 proc_sys_reset_rx_clk
       (.aux_reset_in(1'b1),
        .dcm_locked(1'b1),
        .ext_reset_in(zynq_ultra_ps_e_0_pl_resetn0),
        .mb_debug_sys_rst(1'b0),
        .peripheral_aresetn(proc_sys_reset_0_peripheral_aresetn),
        .slowest_sync_clk(xxv_ethernet_0_rx_clk_out_0));
endmodule

module hier_2_imp_ZHJ3IV
   (M_AXIS_0_tdata,
    M_AXIS_0_tkeep,
    M_AXIS_0_tlast,
    M_AXIS_0_tready,
    M_AXIS_0_tuser,
    M_AXIS_0_tvalid,
    M_AXIS_tdata,
    M_AXIS_tkeep,
    M_AXIS_tlast,
    M_AXIS_tready,
    M_AXIS_tvalid,
    S_AXIS_0_tdata,
    S_AXIS_0_tkeep,
    S_AXIS_0_tlast,
    S_AXIS_0_tready,
    S_AXIS_0_tvalid,
    S_AXIS_tdata,
    S_AXIS_tkeep,
    S_AXIS_tlast,
    S_AXIS_tuser,
    S_AXIS_tvalid,
    ext_reset_in,
    gt_refclk_out,
    m_axis_aclk,
    s_axis_aclk,
    s_axis_aresetn);
  output [63:0]M_AXIS_0_tdata;
  output [7:0]M_AXIS_0_tkeep;
  output M_AXIS_0_tlast;
  input M_AXIS_0_tready;
  output [0:0]M_AXIS_0_tuser;
  output M_AXIS_0_tvalid;
  output [63:0]M_AXIS_tdata;
  output [7:0]M_AXIS_tkeep;
  output M_AXIS_tlast;
  input M_AXIS_tready;
  output M_AXIS_tvalid;
  input [63:0]S_AXIS_0_tdata;
  input [7:0]S_AXIS_0_tkeep;
  input S_AXIS_0_tlast;
  output S_AXIS_0_tready;
  input S_AXIS_0_tvalid;
  input [63:0]S_AXIS_tdata;
  input [7:0]S_AXIS_tkeep;
  input S_AXIS_tlast;
  input [0:0]S_AXIS_tuser;
  input S_AXIS_tvalid;
  input ext_reset_in;
  input gt_refclk_out;
  input m_axis_aclk;
  input s_axis_aclk;
  input s_axis_aresetn;

  wire [63:0]S_AXIS_0_1_TDATA;
  wire [7:0]S_AXIS_0_1_TKEEP;
  wire S_AXIS_0_1_TLAST;
  wire S_AXIS_0_1_TREADY;
  wire S_AXIS_0_1_TVALID;
  wire [63:0]axis_data_fifo_rx_M_AXIS_TDATA;
  wire [7:0]axis_data_fifo_rx_M_AXIS_TKEEP;
  wire axis_data_fifo_rx_M_AXIS_TLAST;
  wire axis_data_fifo_rx_M_AXIS_TREADY;
  wire [0:0]axis_data_fifo_rx_M_AXIS_TUSER;
  wire axis_data_fifo_rx_M_AXIS_TVALID;
  wire [63:0]axis_data_fifo_tx_M_AXIS_TDATA;
  wire [7:0]axis_data_fifo_tx_M_AXIS_TKEEP;
  wire axis_data_fifo_tx_M_AXIS_TLAST;
  wire axis_data_fifo_tx_M_AXIS_TREADY;
  wire axis_data_fifo_tx_M_AXIS_TVALID;
  wire [0:0]proc_sys_reset_0_peripheral_aresetn;
  wire proc_sys_reset_rx_clk1_peripheral_aresetn;
  wire [63:0]xxv_ethernet_0_axis_rx_0_TDATA;
  wire [7:0]xxv_ethernet_0_axis_rx_0_TKEEP;
  wire xxv_ethernet_0_axis_rx_0_TLAST;
  wire [0:0]xxv_ethernet_0_axis_rx_0_TUSER;
  wire xxv_ethernet_0_axis_rx_0_TVALID;
  wire xxv_ethernet_0_gt_refclk_out;
  wire xxv_ethernet_0_rx_clk_out_0;
  wire xxv_ethernet_0_tx_clk_out_0;
  wire zynq_ultra_ps_e_0_pl_resetn0;

  assign M_AXIS_0_tdata[63:0] = axis_data_fifo_rx_M_AXIS_TDATA;
  assign M_AXIS_0_tkeep[7:0] = axis_data_fifo_rx_M_AXIS_TKEEP;
  assign M_AXIS_0_tlast = axis_data_fifo_rx_M_AXIS_TLAST;
  assign M_AXIS_0_tuser[0] = axis_data_fifo_rx_M_AXIS_TUSER;
  assign M_AXIS_0_tvalid = axis_data_fifo_rx_M_AXIS_TVALID;
  assign M_AXIS_tdata[63:0] = axis_data_fifo_tx_M_AXIS_TDATA;
  assign M_AXIS_tkeep[7:0] = axis_data_fifo_tx_M_AXIS_TKEEP;
  assign M_AXIS_tlast = axis_data_fifo_tx_M_AXIS_TLAST;
  assign M_AXIS_tvalid = axis_data_fifo_tx_M_AXIS_TVALID;
  assign S_AXIS_0_1_TDATA = S_AXIS_0_tdata[63:0];
  assign S_AXIS_0_1_TKEEP = S_AXIS_0_tkeep[7:0];
  assign S_AXIS_0_1_TLAST = S_AXIS_0_tlast;
  assign S_AXIS_0_1_TVALID = S_AXIS_0_tvalid;
  assign S_AXIS_0_tready = S_AXIS_0_1_TREADY;
  assign axis_data_fifo_rx_M_AXIS_TREADY = M_AXIS_0_tready;
  assign axis_data_fifo_tx_M_AXIS_TREADY = M_AXIS_tready;
  assign proc_sys_reset_rx_clk1_peripheral_aresetn = s_axis_aresetn;
  assign xxv_ethernet_0_axis_rx_0_TDATA = S_AXIS_tdata[63:0];
  assign xxv_ethernet_0_axis_rx_0_TKEEP = S_AXIS_tkeep[7:0];
  assign xxv_ethernet_0_axis_rx_0_TLAST = S_AXIS_tlast;
  assign xxv_ethernet_0_axis_rx_0_TUSER = S_AXIS_tuser[0];
  assign xxv_ethernet_0_axis_rx_0_TVALID = S_AXIS_tvalid;
  assign xxv_ethernet_0_gt_refclk_out = gt_refclk_out;
  assign xxv_ethernet_0_rx_clk_out_0 = s_axis_aclk;
  assign xxv_ethernet_0_tx_clk_out_0 = m_axis_aclk;
  assign zynq_ultra_ps_e_0_pl_resetn0 = ext_reset_in;
  design_1_axis_data_fifo_rx_1 axis_data_fifo_rx
       (.m_axis_aclk(xxv_ethernet_0_gt_refclk_out),
        .m_axis_tdata(axis_data_fifo_rx_M_AXIS_TDATA),
        .m_axis_tkeep(axis_data_fifo_rx_M_AXIS_TKEEP),
        .m_axis_tlast(axis_data_fifo_rx_M_AXIS_TLAST),
        .m_axis_tready(axis_data_fifo_rx_M_AXIS_TREADY),
        .m_axis_tuser(axis_data_fifo_rx_M_AXIS_TUSER),
        .m_axis_tvalid(axis_data_fifo_rx_M_AXIS_TVALID),
        .s_axis_aclk(xxv_ethernet_0_rx_clk_out_0),
        .s_axis_aresetn(proc_sys_reset_0_peripheral_aresetn),
        .s_axis_tdata(xxv_ethernet_0_axis_rx_0_TDATA),
        .s_axis_tkeep(xxv_ethernet_0_axis_rx_0_TKEEP),
        .s_axis_tlast(xxv_ethernet_0_axis_rx_0_TLAST),
        .s_axis_tuser(xxv_ethernet_0_axis_rx_0_TUSER),
        .s_axis_tvalid(xxv_ethernet_0_axis_rx_0_TVALID));
  design_1_axis_data_fifo_tx_1 axis_data_fifo_tx
       (.m_axis_aclk(xxv_ethernet_0_tx_clk_out_0),
        .m_axis_tdata(axis_data_fifo_tx_M_AXIS_TDATA),
        .m_axis_tkeep(axis_data_fifo_tx_M_AXIS_TKEEP),
        .m_axis_tlast(axis_data_fifo_tx_M_AXIS_TLAST),
        .m_axis_tready(axis_data_fifo_tx_M_AXIS_TREADY),
        .m_axis_tvalid(axis_data_fifo_tx_M_AXIS_TVALID),
        .s_axis_aclk(xxv_ethernet_0_gt_refclk_out),
        .s_axis_aresetn(proc_sys_reset_rx_clk1_peripheral_aresetn),
        .s_axis_tdata(S_AXIS_0_1_TDATA),
        .s_axis_tkeep(S_AXIS_0_1_TKEEP),
        .s_axis_tlast(S_AXIS_0_1_TLAST),
        .s_axis_tready(S_AXIS_0_1_TREADY),
        .s_axis_tvalid(S_AXIS_0_1_TVALID));
  design_1_proc_sys_reset_rx_clk_2 proc_sys_reset_rx_clk
       (.aux_reset_in(1'b1),
        .dcm_locked(1'b1),
        .ext_reset_in(zynq_ultra_ps_e_0_pl_resetn0),
        .mb_debug_sys_rst(1'b0),
        .peripheral_aresetn(proc_sys_reset_0_peripheral_aresetn),
        .slowest_sync_clk(xxv_ethernet_0_rx_clk_out_0));
endmodule

module hier_3_imp_T10LHW
   (M_AXIS_0_tdata,
    M_AXIS_0_tkeep,
    M_AXIS_0_tlast,
    M_AXIS_0_tready,
    M_AXIS_0_tuser,
    M_AXIS_0_tvalid,
    M_AXIS_tdata,
    M_AXIS_tkeep,
    M_AXIS_tlast,
    M_AXIS_tready,
    M_AXIS_tvalid,
    S_AXIS_0_tdata,
    S_AXIS_0_tkeep,
    S_AXIS_0_tlast,
    S_AXIS_0_tready,
    S_AXIS_0_tvalid,
    S_AXIS_tdata,
    S_AXIS_tkeep,
    S_AXIS_tlast,
    S_AXIS_tuser,
    S_AXIS_tvalid,
    ext_reset_in,
    gt_refclk_out,
    m_axis_aclk,
    s_axis_aclk,
    s_axis_aresetn);
  output [63:0]M_AXIS_0_tdata;
  output [7:0]M_AXIS_0_tkeep;
  output M_AXIS_0_tlast;
  input M_AXIS_0_tready;
  output [0:0]M_AXIS_0_tuser;
  output M_AXIS_0_tvalid;
  output [63:0]M_AXIS_tdata;
  output [7:0]M_AXIS_tkeep;
  output M_AXIS_tlast;
  input M_AXIS_tready;
  output M_AXIS_tvalid;
  input [63:0]S_AXIS_0_tdata;
  input [7:0]S_AXIS_0_tkeep;
  input S_AXIS_0_tlast;
  output S_AXIS_0_tready;
  input S_AXIS_0_tvalid;
  input [63:0]S_AXIS_tdata;
  input [7:0]S_AXIS_tkeep;
  input S_AXIS_tlast;
  input [0:0]S_AXIS_tuser;
  input S_AXIS_tvalid;
  input ext_reset_in;
  input gt_refclk_out;
  input m_axis_aclk;
  input s_axis_aclk;
  input s_axis_aresetn;

  wire [63:0]S_AXIS_0_1_TDATA;
  wire [7:0]S_AXIS_0_1_TKEEP;
  wire S_AXIS_0_1_TLAST;
  wire S_AXIS_0_1_TREADY;
  wire S_AXIS_0_1_TVALID;
  wire [63:0]axis_data_fifo_rx_M_AXIS_TDATA;
  wire [7:0]axis_data_fifo_rx_M_AXIS_TKEEP;
  wire axis_data_fifo_rx_M_AXIS_TLAST;
  wire axis_data_fifo_rx_M_AXIS_TREADY;
  wire [0:0]axis_data_fifo_rx_M_AXIS_TUSER;
  wire axis_data_fifo_rx_M_AXIS_TVALID;
  wire [63:0]axis_data_fifo_tx_M_AXIS_TDATA;
  wire [7:0]axis_data_fifo_tx_M_AXIS_TKEEP;
  wire axis_data_fifo_tx_M_AXIS_TLAST;
  wire axis_data_fifo_tx_M_AXIS_TREADY;
  wire axis_data_fifo_tx_M_AXIS_TVALID;
  wire [0:0]proc_sys_reset_0_peripheral_aresetn;
  wire proc_sys_reset_rx_clk1_peripheral_aresetn;
  wire [63:0]xxv_ethernet_0_axis_rx_0_TDATA;
  wire [7:0]xxv_ethernet_0_axis_rx_0_TKEEP;
  wire xxv_ethernet_0_axis_rx_0_TLAST;
  wire [0:0]xxv_ethernet_0_axis_rx_0_TUSER;
  wire xxv_ethernet_0_axis_rx_0_TVALID;
  wire xxv_ethernet_0_gt_refclk_out;
  wire xxv_ethernet_0_rx_clk_out_0;
  wire xxv_ethernet_0_tx_clk_out_0;
  wire zynq_ultra_ps_e_0_pl_resetn0;

  assign M_AXIS_0_tdata[63:0] = axis_data_fifo_rx_M_AXIS_TDATA;
  assign M_AXIS_0_tkeep[7:0] = axis_data_fifo_rx_M_AXIS_TKEEP;
  assign M_AXIS_0_tlast = axis_data_fifo_rx_M_AXIS_TLAST;
  assign M_AXIS_0_tuser[0] = axis_data_fifo_rx_M_AXIS_TUSER;
  assign M_AXIS_0_tvalid = axis_data_fifo_rx_M_AXIS_TVALID;
  assign M_AXIS_tdata[63:0] = axis_data_fifo_tx_M_AXIS_TDATA;
  assign M_AXIS_tkeep[7:0] = axis_data_fifo_tx_M_AXIS_TKEEP;
  assign M_AXIS_tlast = axis_data_fifo_tx_M_AXIS_TLAST;
  assign M_AXIS_tvalid = axis_data_fifo_tx_M_AXIS_TVALID;
  assign S_AXIS_0_1_TDATA = S_AXIS_0_tdata[63:0];
  assign S_AXIS_0_1_TKEEP = S_AXIS_0_tkeep[7:0];
  assign S_AXIS_0_1_TLAST = S_AXIS_0_tlast;
  assign S_AXIS_0_1_TVALID = S_AXIS_0_tvalid;
  assign S_AXIS_0_tready = S_AXIS_0_1_TREADY;
  assign axis_data_fifo_rx_M_AXIS_TREADY = M_AXIS_0_tready;
  assign axis_data_fifo_tx_M_AXIS_TREADY = M_AXIS_tready;
  assign proc_sys_reset_rx_clk1_peripheral_aresetn = s_axis_aresetn;
  assign xxv_ethernet_0_axis_rx_0_TDATA = S_AXIS_tdata[63:0];
  assign xxv_ethernet_0_axis_rx_0_TKEEP = S_AXIS_tkeep[7:0];
  assign xxv_ethernet_0_axis_rx_0_TLAST = S_AXIS_tlast;
  assign xxv_ethernet_0_axis_rx_0_TUSER = S_AXIS_tuser[0];
  assign xxv_ethernet_0_axis_rx_0_TVALID = S_AXIS_tvalid;
  assign xxv_ethernet_0_gt_refclk_out = gt_refclk_out;
  assign xxv_ethernet_0_rx_clk_out_0 = s_axis_aclk;
  assign xxv_ethernet_0_tx_clk_out_0 = m_axis_aclk;
  assign zynq_ultra_ps_e_0_pl_resetn0 = ext_reset_in;
  design_1_axis_data_fifo_rx_2 axis_data_fifo_rx
       (.m_axis_aclk(xxv_ethernet_0_gt_refclk_out),
        .m_axis_tdata(axis_data_fifo_rx_M_AXIS_TDATA),
        .m_axis_tkeep(axis_data_fifo_rx_M_AXIS_TKEEP),
        .m_axis_tlast(axis_data_fifo_rx_M_AXIS_TLAST),
        .m_axis_tready(axis_data_fifo_rx_M_AXIS_TREADY),
        .m_axis_tuser(axis_data_fifo_rx_M_AXIS_TUSER),
        .m_axis_tvalid(axis_data_fifo_rx_M_AXIS_TVALID),
        .s_axis_aclk(xxv_ethernet_0_rx_clk_out_0),
        .s_axis_aresetn(proc_sys_reset_0_peripheral_aresetn),
        .s_axis_tdata(xxv_ethernet_0_axis_rx_0_TDATA),
        .s_axis_tkeep(xxv_ethernet_0_axis_rx_0_TKEEP),
        .s_axis_tlast(xxv_ethernet_0_axis_rx_0_TLAST),
        .s_axis_tuser(xxv_ethernet_0_axis_rx_0_TUSER),
        .s_axis_tvalid(xxv_ethernet_0_axis_rx_0_TVALID));
  design_1_axis_data_fifo_tx_2 axis_data_fifo_tx
       (.m_axis_aclk(xxv_ethernet_0_tx_clk_out_0),
        .m_axis_tdata(axis_data_fifo_tx_M_AXIS_TDATA),
        .m_axis_tkeep(axis_data_fifo_tx_M_AXIS_TKEEP),
        .m_axis_tlast(axis_data_fifo_tx_M_AXIS_TLAST),
        .m_axis_tready(axis_data_fifo_tx_M_AXIS_TREADY),
        .m_axis_tvalid(axis_data_fifo_tx_M_AXIS_TVALID),
        .s_axis_aclk(xxv_ethernet_0_gt_refclk_out),
        .s_axis_aresetn(proc_sys_reset_rx_clk1_peripheral_aresetn),
        .s_axis_tdata(S_AXIS_0_1_TDATA),
        .s_axis_tkeep(S_AXIS_0_1_TKEEP),
        .s_axis_tlast(S_AXIS_0_1_TLAST),
        .s_axis_tready(S_AXIS_0_1_TREADY),
        .s_axis_tvalid(S_AXIS_0_1_TVALID));
  design_1_proc_sys_reset_rx_clk_3 proc_sys_reset_rx_clk
       (.aux_reset_in(1'b1),
        .dcm_locked(1'b1),
        .ext_reset_in(zynq_ultra_ps_e_0_pl_resetn0),
        .mb_debug_sys_rst(1'b0),
        .peripheral_aresetn(proc_sys_reset_0_peripheral_aresetn),
        .slowest_sync_clk(xxv_ethernet_0_rx_clk_out_0));
endmodule
