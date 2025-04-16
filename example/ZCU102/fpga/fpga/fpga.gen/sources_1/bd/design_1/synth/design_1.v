//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2024.1 (lin64) Build 5076996 Wed May 22 18:36:09 MDT 2024
//Date        : Tue Apr 15 14:31:18 2025
//Host        : hyperk1.i3m.upv.es running 64-bit Ubuntu 22.04.4 LTS
//Command     : generate_target design_1.bd
//Design      : design_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=13,numReposBlks=13,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,synth_mode=Hierarchical}" *) (* HW_HANDOFF = "design_1.hwdef" *) 
module design_1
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
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_0 TDATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M_AXIS_0, FREQ_HZ 156250000, HAS_TKEEP 1, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA undef, PHASE 0, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 1" *) output [63:0]M_AXIS_0_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_0 TKEEP" *) output [7:0]M_AXIS_0_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_0 TLAST" *) output M_AXIS_0_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_0 TREADY" *) input M_AXIS_0_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_0 TUSER" *) output [0:0]M_AXIS_0_tuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_0 TVALID" *) output M_AXIS_0_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_0 TDATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXIS_0, FREQ_HZ 156250000, HAS_TKEEP 0, HAS_TLAST 0, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA undef, PHASE 0, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) input [63:0]S_AXIS_0_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_0 TKEEP" *) input [7:0]S_AXIS_0_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_0 TLAST" *) input S_AXIS_0_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_0 TREADY" *) output S_AXIS_0_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_0 TVALID" *) input S_AXIS_0_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 gt_ref_clk " *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME gt_ref_clk, CAN_DEBUG false, FREQ_HZ 156250000" *) input gt_ref_clk_clk_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 gt_ref_clk " *) input gt_ref_clk_clk_p;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.GT_REFCLK_OUT CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.GT_REFCLK_OUT, CLK_DOMAIN design_1_xxv_ethernet_0_0_gt_refclk_out, FREQ_HZ 156250000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0" *) output gt_refclk_out;
  output [0:0]gt_rst;
  (* X_INTERFACE_INFO = "xilinx.com:display_xxv_ethernet:gt_ports_int:2.0 gt_rx " *) input gt_rx_gt_port_0_n;
  (* X_INTERFACE_INFO = "xilinx.com:display_xxv_ethernet:gt_ports_int:2.0 gt_rx " *) input gt_rx_gt_port_0_p;
  (* X_INTERFACE_INFO = "xilinx.com:display_xxv_ethernet:gt_ports_int:2.0 gt_tx " *) output gt_tx_gt_port_0_n;
  (* X_INTERFACE_INFO = "xilinx.com:display_xxv_ethernet:gt_ports_int:2.0 gt_tx " *) output gt_tx_gt_port_0_p;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.PL_CLK0_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.PL_CLK0_0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, FREQ_HZ 124998749, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) output pl_clk0_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.PL_CLK1_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.PL_CLK1_0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk1, FREQ_HZ 299997009, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) output pl_clk1_0;
  output [0:0]probe_out0_0;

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
  wire gt_ref_clk_0_1_CLK_N;
  wire gt_ref_clk_0_1_CLK_P;
  wire gt_rx_0_1_gt_port_0_n;
  wire gt_rx_0_1_gt_port_0_p;
  wire [0:0]proc_sys_reset_0_peripheral_aresetn;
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
  wire [0:0]util_vector_logic_0_Res;
  wire [0:0]vio_0_probe_out0;
  wire [2:0]xlconstant_0_dout;
  wire [55:0]xlconstant_1_dout;
  wire [63:0]xxv_ethernet_0_axis_rx_0_TDATA;
  wire [7:0]xxv_ethernet_0_axis_rx_0_TKEEP;
  wire xxv_ethernet_0_axis_rx_0_TLAST;
  wire xxv_ethernet_0_axis_rx_0_TUSER;
  wire xxv_ethernet_0_axis_rx_0_TVALID;
  wire xxv_ethernet_0_gt_refclk_out;
  wire xxv_ethernet_0_gt_tx_gt_port_0_n;
  wire xxv_ethernet_0_gt_tx_gt_port_0_p;
  wire xxv_ethernet_0_rx_clk_out_0;
  wire xxv_ethernet_0_tx_clk_out_0;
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
  assign S_AXIS_0_1_TDATA = S_AXIS_0_tdata[63:0];
  assign S_AXIS_0_1_TKEEP = S_AXIS_0_tkeep[7:0];
  assign S_AXIS_0_1_TLAST = S_AXIS_0_tlast;
  assign S_AXIS_0_1_TVALID = S_AXIS_0_tvalid;
  assign S_AXIS_0_tready = S_AXIS_0_1_TREADY;
  assign axis_data_fifo_rx_M_AXIS_TREADY = M_AXIS_0_tready;
  assign gt_ref_clk_0_1_CLK_N = gt_ref_clk_clk_n;
  assign gt_ref_clk_0_1_CLK_P = gt_ref_clk_clk_p;
  assign gt_refclk_out = xxv_ethernet_0_gt_refclk_out;
  assign gt_rst[0] = util_vector_logic_0_Res;
  assign gt_rx_0_1_gt_port_0_n = gt_rx_gt_port_0_n;
  assign gt_rx_0_1_gt_port_0_p = gt_rx_gt_port_0_p;
  assign gt_tx_gt_port_0_n = xxv_ethernet_0_gt_tx_gt_port_0_n;
  assign gt_tx_gt_port_0_p = xxv_ethernet_0_gt_tx_gt_port_0_p;
  assign pl_clk0_0 = zynq_ultra_ps_e_0_pl_clk0;
  assign pl_clk1_0 = zynq_ultra_ps_e_0_pl_clk1;
  assign probe_out0_0[0] = vio_0_probe_out0;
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
  design_1_proc_sys_reset_0_1 proc_sys_reset_rx_clk
       (.aux_reset_in(1'b1),
        .dcm_locked(1'b1),
        .ext_reset_in(zynq_ultra_ps_e_0_pl_resetn0),
        .mb_debug_sys_rst(1'b0),
        .peripheral_aresetn(proc_sys_reset_0_peripheral_aresetn),
        .slowest_sync_clk(xxv_ethernet_0_rx_clk_out_0));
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
  design_1_vio_0_0 vio_reset
       (.clk(zynq_ultra_ps_e_0_pl_clk1),
        .probe_out0(vio_0_probe_out0));
  design_1_xlconstant_0_0 xlconstant_0
       (.dout(xlconstant_0_dout));
  design_1_xlconstant_0_1 xlconstant_1
       (.dout(xlconstant_1_dout));
  design_1_xxv_ethernet_0_0 xxv_ethernet_0
       (.ctl_tx_send_idle_0(1'b0),
        .ctl_tx_send_lfi_0(1'b0),
        .ctl_tx_send_rfi_0(1'b0),
        .dclk(zynq_ultra_ps_e_0_pl_clk2),
        .gt_refclk_n(gt_ref_clk_0_1_CLK_N),
        .gt_refclk_out(xxv_ethernet_0_gt_refclk_out),
        .gt_refclk_p(gt_ref_clk_0_1_CLK_P),
        .gt_rxn_in_0(gt_rx_0_1_gt_port_0_n),
        .gt_rxp_in_0(gt_rx_0_1_gt_port_0_p),
        .gt_txn_out_0(xxv_ethernet_0_gt_tx_gt_port_0_n),
        .gt_txp_out_0(xxv_ethernet_0_gt_tx_gt_port_0_p),
        .gtwiz_reset_rx_datapath_0(xlconstant_1_dout[0]),
        .gtwiz_reset_tx_datapath_0(xlconstant_1_dout[0]),
        .pm_tick_0(xlconstant_1_dout[0]),
        .qpllreset_in_0(1'b0),
        .rx_axis_tdata_0(xxv_ethernet_0_axis_rx_0_TDATA),
        .rx_axis_tkeep_0(xxv_ethernet_0_axis_rx_0_TKEEP),
        .rx_axis_tlast_0(xxv_ethernet_0_axis_rx_0_TLAST),
        .rx_axis_tuser_0(xxv_ethernet_0_axis_rx_0_TUSER),
        .rx_axis_tvalid_0(xxv_ethernet_0_axis_rx_0_TVALID),
        .rx_clk_out_0(xxv_ethernet_0_rx_clk_out_0),
        .rx_core_clk_0(xxv_ethernet_0_rx_clk_out_0),
        .rx_reset_0(1'b0),
        .rxoutclksel_in_0(xlconstant_0_dout),
        .s_axi_aclk_0(zynq_ultra_ps_e_0_pl_clk1),
        .s_axi_araddr_0(smartconnect_0_M00_AXI_ARADDR),
        .s_axi_aresetn_0(proc_sys_reset_121_peripheral_aresetn),
        .s_axi_arready_0(smartconnect_0_M00_AXI_ARREADY),
        .s_axi_arvalid_0(smartconnect_0_M00_AXI_ARVALID),
        .s_axi_awaddr_0(smartconnect_0_M00_AXI_AWADDR),
        .s_axi_awready_0(smartconnect_0_M00_AXI_AWREADY),
        .s_axi_awvalid_0(smartconnect_0_M00_AXI_AWVALID),
        .s_axi_bready_0(smartconnect_0_M00_AXI_BREADY),
        .s_axi_bresp_0(smartconnect_0_M00_AXI_BRESP),
        .s_axi_bvalid_0(smartconnect_0_M00_AXI_BVALID),
        .s_axi_rdata_0(smartconnect_0_M00_AXI_RDATA),
        .s_axi_rready_0(smartconnect_0_M00_AXI_RREADY),
        .s_axi_rresp_0(smartconnect_0_M00_AXI_RRESP),
        .s_axi_rvalid_0(smartconnect_0_M00_AXI_RVALID),
        .s_axi_wdata_0(smartconnect_0_M00_AXI_WDATA),
        .s_axi_wready_0(smartconnect_0_M00_AXI_WREADY),
        .s_axi_wstrb_0(smartconnect_0_M00_AXI_WSTRB),
        .s_axi_wvalid_0(smartconnect_0_M00_AXI_WVALID),
        .sys_reset(proc_sys_reset_120_peripheral_reset),
        .tx_axis_tdata_0(axis_data_fifo_tx_M_AXIS_TDATA),
        .tx_axis_tkeep_0(axis_data_fifo_tx_M_AXIS_TKEEP),
        .tx_axis_tlast_0(axis_data_fifo_tx_M_AXIS_TLAST),
        .tx_axis_tready_0(axis_data_fifo_tx_M_AXIS_TREADY),
        .tx_axis_tuser_0(1'b0),
        .tx_axis_tvalid_0(axis_data_fifo_tx_M_AXIS_TVALID),
        .tx_clk_out_0(xxv_ethernet_0_tx_clk_out_0),
        .tx_preamblein_0(xlconstant_1_dout),
        .tx_reset_0(1'b0),
        .txoutclksel_in_0(xlconstant_0_dout));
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
