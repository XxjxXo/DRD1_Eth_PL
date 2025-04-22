// ------------------------------------------------------------------------------
//   (c) Copyright 2020-2021 Advanced Micro Devices, Inc. All rights reserved.
// 
//   This file contains confidential and proprietary information
//   of Advanced Micro Devices, Inc. and is protected under U.S. and
//   international copyright and other intellectual property
//   laws.
// 
//   DISCLAIMER
//   This disclaimer is not a license and does not grant any
//   rights to the materials distributed herewith. Except as
//   otherwise provided in a valid license issued to you by
//   AMD, and to the maximum extent permitted by applicable
//   law: (1) THESE MATERIALS ARE MADE AVAILABLE \"AS IS\" AND
//   WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
//   AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
//   BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
//   INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
//   (2) AMD shall not be liable (whether in contract or tort,
//   including negligence, or under any other theory of
//   liability) for any loss or damage of any kind or nature
//   related to, arising under or in connection with these
//   materials, including for any direct, or any indirect,
//   special, incidental, or consequential loss or damage
//   (including loss of data, profits, goodwill, or any type of
//   loss or damage suffered as a result of any action brought
//   by a third party) even if such damage or loss was
//   reasonably foreseeable or AMD had been advised of the
//   possibility of the same.
// 
//   CRITICAL APPLICATIONS
//   AMD products are not designed or intended to be fail-
//   safe, or for use in any application requiring fail-safe
//   performance, such as life-support or safety devices or
//   systems, Class III medical devices, nuclear facilities,
//   applications related to the deployment of airbags, or any
//   other applications that could lead to death, personal
//   injury, or severe property or environmental damage
//   (individually and collectively, \"Critical
//   Applications\"). Customer assumes the sole risk and
//   liability of any use of AMD products in Critical
//   Applications, subject only to applicable laws and
//   regulations governing limitations on product liability.
// 
//   THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
//   PART OF THIS FILE AT ALL TIMES.
//
// 
//
//       Owner:          
//       Revision:       $Id: $
//                       $Author: $
//                       $DateTime: $
//                       $Change: $
//       Description:
//
// 
////------------------------------------------------------------------------------


`timescale 1fs/1fs

(* DowngradeIPIdentifiedWarnings="yes" *)
module design_1_xxv_ethernet_0_0_wrapper

#(
    ////PHYSICAL LAYER OPTIONS
    parameter   C_LINE_RATE                      =   25,
    parameter   C_NUM_OF_CORES                   =   4,
    parameter   C_CLOCKING                       =   "Synchronous",
    parameter   C_DATA_PATH_INTERFACE            =   "AXI Stream",
    parameter   C_BASE_R_KR                      =   "BASE-KR",
    parameter   C_INCLUDE_FEC_LOGIC              =   0,
    parameter   C_INCLUDE_RSFEC_LOGIC            =   0,
    parameter   C_INCLUDE_HYBRID_CMAC_RSFEC_LOGIC=   0,
    parameter   C_INCLUDE_AUTO_NEG_LT_LOGIC      =   "None",
    parameter   C_INCLUDE_USER_FIFO              =   0,
    parameter   C_ENABLE_TX_FLOW_CONTROL_LOGIC   =   0,
    parameter   C_ENABLE_RX_FLOW_CONTROL_LOGIC   =   0,
    parameter   C_ENABLE_TIME_STAMPING           =   0,
    parameter   C_PTP_OPERATION_MODE             =   2,
    parameter   C_PTP_CLOCKING_MODE              =   0,
    parameter   C_TX_LATENCY_ADJUST              =   0,
    parameter   C_ENABLE_VLANE_ADJUST_MODE       =   0,
    parameter   C_GT_REF_CLK_FREQ                =   322.265625,
    parameter   C_GT_DRP_CLK                     =   100,
    parameter   C_GT_TYPE                        =   "GTY",
    parameter   C_LANE1_GT_LOC                   =   "X0Y0",
    parameter   C_LANE2_GT_LOC                   =   "X0Y1",
    parameter   C_LANE3_GT_LOC                   =   "X0Y2",
    parameter   C_LANE4_GT_LOC                   =   "X0Y3",
    parameter   C_ENABLE_PIPELINE_REG            =   0,
    parameter   C_ADD_GT_CNTRL_STS_PORTS         =   0,
    parameter   C_RUNTIME_SWITCH                 =   0,
    parameter   C_INCLUDE_SHARED_LOGIC           =   1
)
(
    input  wire gt_rxp_in_0,
    input  wire gt_rxn_in_0,
    output wire gt_txp_out_0,
    output wire gt_txn_out_0,
    input  wire gt_rxp_in_1,
    input  wire gt_rxn_in_1,
    output wire gt_txp_out_1,
    output wire gt_txn_out_1,
    input  wire gt_rxp_in_2,
    input  wire gt_rxn_in_2,
    output wire gt_txp_out_2,
    output wire gt_txn_out_2,
    input  wire gt_rxp_in_3,
    input  wire gt_rxn_in_3,
    output wire gt_txp_out_3,
    output wire gt_txn_out_3,
    output wire tx_clk_out_0,
    input  wire rx_core_clk_0,
    output wire rx_clk_out_0,
//// AXI_0 interface ports
    input  wire s_axi_aclk_0,
    input  wire s_axi_aresetn_0,
    input  wire [31:0] s_axi_awaddr_0,
    input  wire s_axi_awvalid_0,
    output wire s_axi_awready_0,
    input  wire [31:0] s_axi_wdata_0,
    input  wire [3:0] s_axi_wstrb_0,
    input  wire s_axi_wvalid_0,
    output wire s_axi_wready_0,
    output wire [1:0] s_axi_bresp_0,
    output wire s_axi_bvalid_0,
    input  wire s_axi_bready_0,
    input  wire [31:0] s_axi_araddr_0,
    input  wire s_axi_arvalid_0,
    output wire s_axi_arready_0,
    output wire [31:0] s_axi_rdata_0,
    output wire [1:0] s_axi_rresp_0,
    output wire s_axi_rvalid_0,
    input  wire s_axi_rready_0,
    input  wire pm_tick_0,
//// RX_0 Signals
    input  wire rx_reset_0,
    output wire user_rx_reset_0,
    output wire rxrecclkout_0,
//// RX_0 User Interface Signals
    output wire rx_axis_tvalid_0,
    output wire [63:0] rx_axis_tdata_0,
    output wire rx_axis_tlast_0,
    output wire [7:0] rx_axis_tkeep_0,
    output wire rx_axis_tuser_0,
    output wire [55:0] rx_preambleout_0,
//// RX_0 Control Signals


//// RX_0 Stats Signals
    output wire stat_rx_block_lock_0,
    output wire stat_rx_framing_err_valid_0,
    output wire stat_rx_framing_err_0,
    output wire stat_rx_hi_ber_0,
    output wire stat_rx_valid_ctrl_code_0,
    output wire stat_rx_bad_code_0,
    output wire [1:0] stat_rx_total_packets_0,
    output wire stat_rx_total_good_packets_0,
    output wire [3:0] stat_rx_total_bytes_0,
    output wire [13:0] stat_rx_total_good_bytes_0,
    output wire stat_rx_packet_small_0,
    output wire stat_rx_jabber_0,
    output wire stat_rx_packet_large_0,
    output wire stat_rx_oversize_0,
    output wire stat_rx_undersize_0,
    output wire stat_rx_toolong_0,
    output wire stat_rx_fragment_0,
    output wire stat_rx_packet_64_bytes_0,
    output wire stat_rx_packet_65_127_bytes_0,
    output wire stat_rx_packet_128_255_bytes_0,
    output wire stat_rx_packet_256_511_bytes_0,
    output wire stat_rx_packet_512_1023_bytes_0,
    output wire stat_rx_packet_1024_1518_bytes_0,
    output wire stat_rx_packet_1519_1522_bytes_0,
    output wire stat_rx_packet_1523_1548_bytes_0,
    output wire [1:0] stat_rx_bad_fcs_0,
    output wire stat_rx_packet_bad_fcs_0,
    output wire [1:0] stat_rx_stomped_fcs_0,
    output wire stat_rx_packet_1549_2047_bytes_0,
    output wire stat_rx_packet_2048_4095_bytes_0,
    output wire stat_rx_packet_4096_8191_bytes_0,
    output wire stat_rx_packet_8192_9215_bytes_0,
    output wire stat_rx_unicast_0,
    output wire stat_rx_multicast_0,
    output wire stat_rx_broadcast_0,
    output wire stat_rx_vlan_0,
    output wire stat_rx_inrangeerr_0,
    output wire stat_rx_bad_preamble_0,
    output wire stat_rx_bad_sfd_0,
    output wire stat_rx_got_signal_os_0,
    output wire stat_rx_test_pattern_mismatch_0,
    output wire stat_rx_truncated_0,
    output wire stat_rx_local_fault_0,
    output wire stat_rx_remote_fault_0,
    output wire stat_rx_internal_local_fault_0,
    output wire stat_rx_received_local_fault_0,
    output wire  stat_rx_status_0,


//// TX_0 Signals
    input  wire tx_reset_0,
    output wire user_tx_reset_0,

//// TX_0 User Interface Signals
    output wire tx_axis_tready_0,
    input  wire tx_axis_tvalid_0,
    input  wire [63:0] tx_axis_tdata_0,
    input  wire tx_axis_tlast_0,
    input  wire [7:0] tx_axis_tkeep_0,
    input  wire tx_axis_tuser_0,
    output wire tx_unfout_0,
    input  wire [55:0] tx_preamblein_0,


//// TX_0 Control Signals
    input  wire ctl_tx_send_lfi_0,
    input  wire ctl_tx_send_rfi_0,
    input  wire ctl_tx_send_idle_0,


//// TX_0 Stats Signals
    output wire stat_tx_total_packets_0,
    output wire [3:0] stat_tx_total_bytes_0,
    output wire stat_tx_total_good_packets_0,
    output wire [13:0] stat_tx_total_good_bytes_0,
    output wire stat_tx_packet_64_bytes_0,
    output wire stat_tx_packet_65_127_bytes_0,
    output wire stat_tx_packet_128_255_bytes_0,
    output wire stat_tx_packet_256_511_bytes_0,
    output wire stat_tx_packet_512_1023_bytes_0,
    output wire stat_tx_packet_1024_1518_bytes_0,
    output wire stat_tx_packet_1519_1522_bytes_0,
    output wire stat_tx_packet_1523_1548_bytes_0,
    output wire stat_tx_packet_small_0,
    output wire stat_tx_packet_large_0,
    output wire stat_tx_packet_1549_2047_bytes_0,
    output wire stat_tx_packet_2048_4095_bytes_0,
    output wire stat_tx_packet_4096_8191_bytes_0,
    output wire stat_tx_packet_8192_9215_bytes_0,
    output wire stat_tx_unicast_0,
    output wire stat_tx_multicast_0,
    output wire stat_tx_broadcast_0,
    output wire stat_tx_vlan_0,
    output wire stat_tx_bad_fcs_0,
    output wire stat_tx_frame_error_0,
    output wire stat_tx_local_fault_0,


    output wire [31:0] user_reg0_0,





////GT Transceiver debug interface ports
//// GT Debug interface ports
////GT DRP ports 
    input wire gtwiz_reset_tx_datapath_0,
    input wire gtwiz_reset_rx_datapath_0,
    output wire gtpowergood_out_0,
    input wire [2:0] txoutclksel_in_0,
    input wire [2:0] rxoutclksel_in_0,
    output wire tx_clk_out_1,
    input  wire rx_core_clk_1,
    output wire rx_clk_out_1,
//// AXI_1 interface ports
    input  wire s_axi_aclk_1,
    input  wire s_axi_aresetn_1,
    input  wire [31:0] s_axi_awaddr_1,
    input  wire s_axi_awvalid_1,
    output wire s_axi_awready_1,
    input  wire [31:0] s_axi_wdata_1,
    input  wire [3:0] s_axi_wstrb_1,
    input  wire s_axi_wvalid_1,
    output wire s_axi_wready_1,
    output wire [1:0] s_axi_bresp_1,
    output wire s_axi_bvalid_1,
    input  wire s_axi_bready_1,
    input  wire [31:0] s_axi_araddr_1,
    input  wire s_axi_arvalid_1,
    output wire s_axi_arready_1,
    output wire [31:0] s_axi_rdata_1,
    output wire [1:0] s_axi_rresp_1,
    output wire s_axi_rvalid_1,
    input  wire s_axi_rready_1,
    input  wire pm_tick_1,
//// RX_1 Signals
    input  wire rx_reset_1,
    output wire user_rx_reset_1,
    output wire rxrecclkout_1,
//// RX_1 User Interface Signals
    output wire rx_axis_tvalid_1,
    output wire [63:0] rx_axis_tdata_1,
    output wire rx_axis_tlast_1,
    output wire [7:0] rx_axis_tkeep_1,
    output wire rx_axis_tuser_1,
    output wire [55:0] rx_preambleout_1,
//// RX_1 Control Signals


//// RX_1 Stats Signals
    output wire stat_rx_block_lock_1,
    output wire stat_rx_framing_err_valid_1,
    output wire stat_rx_framing_err_1,
    output wire stat_rx_hi_ber_1,
    output wire stat_rx_valid_ctrl_code_1,
    output wire stat_rx_bad_code_1,
    output wire [1:0] stat_rx_total_packets_1,
    output wire stat_rx_total_good_packets_1,
    output wire [3:0] stat_rx_total_bytes_1,
    output wire [13:0] stat_rx_total_good_bytes_1,
    output wire stat_rx_packet_small_1,
    output wire stat_rx_jabber_1,
    output wire stat_rx_packet_large_1,
    output wire stat_rx_oversize_1,
    output wire stat_rx_undersize_1,
    output wire stat_rx_toolong_1,
    output wire stat_rx_fragment_1,
    output wire stat_rx_packet_64_bytes_1,
    output wire stat_rx_packet_65_127_bytes_1,
    output wire stat_rx_packet_128_255_bytes_1,
    output wire stat_rx_packet_256_511_bytes_1,
    output wire stat_rx_packet_512_1023_bytes_1,
    output wire stat_rx_packet_1024_1518_bytes_1,
    output wire stat_rx_packet_1519_1522_bytes_1,
    output wire stat_rx_packet_1523_1548_bytes_1,
    output wire [1:0] stat_rx_bad_fcs_1,
    output wire stat_rx_packet_bad_fcs_1,
    output wire [1:0] stat_rx_stomped_fcs_1,
    output wire stat_rx_packet_1549_2047_bytes_1,
    output wire stat_rx_packet_2048_4095_bytes_1,
    output wire stat_rx_packet_4096_8191_bytes_1,
    output wire stat_rx_packet_8192_9215_bytes_1,
    output wire stat_rx_unicast_1,
    output wire stat_rx_multicast_1,
    output wire stat_rx_broadcast_1,
    output wire stat_rx_vlan_1,
    output wire stat_rx_inrangeerr_1,
    output wire stat_rx_bad_preamble_1,
    output wire stat_rx_bad_sfd_1,
    output wire stat_rx_got_signal_os_1,
    output wire stat_rx_test_pattern_mismatch_1,
    output wire stat_rx_truncated_1,
    output wire stat_rx_local_fault_1,
    output wire stat_rx_remote_fault_1,
    output wire stat_rx_internal_local_fault_1,
    output wire stat_rx_received_local_fault_1,
    output wire  stat_rx_status_1,


//// TX_1 Signals
    input  wire tx_reset_1,
    output wire user_tx_reset_1,

//// TX_1 User Interface Signals
    output wire tx_axis_tready_1,
    input  wire tx_axis_tvalid_1,
    input  wire [63:0] tx_axis_tdata_1,
    input  wire tx_axis_tlast_1,
    input  wire [7:0] tx_axis_tkeep_1,
    input  wire tx_axis_tuser_1,
    output wire tx_unfout_1,
    input  wire [55:0] tx_preamblein_1,


//// TX_1 Control Signals
    input  wire ctl_tx_send_lfi_1,
    input  wire ctl_tx_send_rfi_1,
    input  wire ctl_tx_send_idle_1,


//// TX_1 Stats Signals
    output wire stat_tx_total_packets_1,
    output wire [3:0] stat_tx_total_bytes_1,
    output wire stat_tx_total_good_packets_1,
    output wire [13:0] stat_tx_total_good_bytes_1,
    output wire stat_tx_packet_64_bytes_1,
    output wire stat_tx_packet_65_127_bytes_1,
    output wire stat_tx_packet_128_255_bytes_1,
    output wire stat_tx_packet_256_511_bytes_1,
    output wire stat_tx_packet_512_1023_bytes_1,
    output wire stat_tx_packet_1024_1518_bytes_1,
    output wire stat_tx_packet_1519_1522_bytes_1,
    output wire stat_tx_packet_1523_1548_bytes_1,
    output wire stat_tx_packet_small_1,
    output wire stat_tx_packet_large_1,
    output wire stat_tx_packet_1549_2047_bytes_1,
    output wire stat_tx_packet_2048_4095_bytes_1,
    output wire stat_tx_packet_4096_8191_bytes_1,
    output wire stat_tx_packet_8192_9215_bytes_1,
    output wire stat_tx_unicast_1,
    output wire stat_tx_multicast_1,
    output wire stat_tx_broadcast_1,
    output wire stat_tx_vlan_1,
    output wire stat_tx_bad_fcs_1,
    output wire stat_tx_frame_error_1,
    output wire stat_tx_local_fault_1,


    output wire [31:0] user_reg0_1,





////GT Transceiver debug interface ports
//// GT Debug interface ports
////GT DRP ports 
    input wire gtwiz_reset_tx_datapath_1,
    input wire gtwiz_reset_rx_datapath_1,
    output wire gtpowergood_out_1,
    input wire [2:0] txoutclksel_in_1,
    input wire [2:0] rxoutclksel_in_1,
    output wire tx_clk_out_2,
    input  wire rx_core_clk_2,
    output wire rx_clk_out_2,
//// AXI_2 interface ports
    input  wire s_axi_aclk_2,
    input  wire s_axi_aresetn_2,
    input  wire [31:0] s_axi_awaddr_2,
    input  wire s_axi_awvalid_2,
    output wire s_axi_awready_2,
    input  wire [31:0] s_axi_wdata_2,
    input  wire [3:0] s_axi_wstrb_2,
    input  wire s_axi_wvalid_2,
    output wire s_axi_wready_2,
    output wire [1:0] s_axi_bresp_2,
    output wire s_axi_bvalid_2,
    input  wire s_axi_bready_2,
    input  wire [31:0] s_axi_araddr_2,
    input  wire s_axi_arvalid_2,
    output wire s_axi_arready_2,
    output wire [31:0] s_axi_rdata_2,
    output wire [1:0] s_axi_rresp_2,
    output wire s_axi_rvalid_2,
    input  wire s_axi_rready_2,
    input  wire pm_tick_2,
//// RX_2 Signals
    input  wire rx_reset_2,
    output wire user_rx_reset_2,
    output wire rxrecclkout_2,
//// RX_2 User Interface Signals
    output wire rx_axis_tvalid_2,
    output wire [63:0] rx_axis_tdata_2,
    output wire rx_axis_tlast_2,
    output wire [7:0] rx_axis_tkeep_2,
    output wire rx_axis_tuser_2,
    output wire [55:0] rx_preambleout_2,
//// RX_2 Control Signals


//// RX_2 Stats Signals
    output wire stat_rx_block_lock_2,
    output wire stat_rx_framing_err_valid_2,
    output wire stat_rx_framing_err_2,
    output wire stat_rx_hi_ber_2,
    output wire stat_rx_valid_ctrl_code_2,
    output wire stat_rx_bad_code_2,
    output wire [1:0] stat_rx_total_packets_2,
    output wire stat_rx_total_good_packets_2,
    output wire [3:0] stat_rx_total_bytes_2,
    output wire [13:0] stat_rx_total_good_bytes_2,
    output wire stat_rx_packet_small_2,
    output wire stat_rx_jabber_2,
    output wire stat_rx_packet_large_2,
    output wire stat_rx_oversize_2,
    output wire stat_rx_undersize_2,
    output wire stat_rx_toolong_2,
    output wire stat_rx_fragment_2,
    output wire stat_rx_packet_64_bytes_2,
    output wire stat_rx_packet_65_127_bytes_2,
    output wire stat_rx_packet_128_255_bytes_2,
    output wire stat_rx_packet_256_511_bytes_2,
    output wire stat_rx_packet_512_1023_bytes_2,
    output wire stat_rx_packet_1024_1518_bytes_2,
    output wire stat_rx_packet_1519_1522_bytes_2,
    output wire stat_rx_packet_1523_1548_bytes_2,
    output wire [1:0] stat_rx_bad_fcs_2,
    output wire stat_rx_packet_bad_fcs_2,
    output wire [1:0] stat_rx_stomped_fcs_2,
    output wire stat_rx_packet_1549_2047_bytes_2,
    output wire stat_rx_packet_2048_4095_bytes_2,
    output wire stat_rx_packet_4096_8191_bytes_2,
    output wire stat_rx_packet_8192_9215_bytes_2,
    output wire stat_rx_unicast_2,
    output wire stat_rx_multicast_2,
    output wire stat_rx_broadcast_2,
    output wire stat_rx_vlan_2,
    output wire stat_rx_inrangeerr_2,
    output wire stat_rx_bad_preamble_2,
    output wire stat_rx_bad_sfd_2,
    output wire stat_rx_got_signal_os_2,
    output wire stat_rx_test_pattern_mismatch_2,
    output wire stat_rx_truncated_2,
    output wire stat_rx_local_fault_2,
    output wire stat_rx_remote_fault_2,
    output wire stat_rx_internal_local_fault_2,
    output wire stat_rx_received_local_fault_2,
    output wire  stat_rx_status_2,


//// TX_2 Signals
    input  wire tx_reset_2,
    output wire user_tx_reset_2,

//// TX_2 User Interface Signals
    output wire tx_axis_tready_2,
    input  wire tx_axis_tvalid_2,
    input  wire [63:0] tx_axis_tdata_2,
    input  wire tx_axis_tlast_2,
    input  wire [7:0] tx_axis_tkeep_2,
    input  wire tx_axis_tuser_2,
    output wire tx_unfout_2,
    input  wire [55:0] tx_preamblein_2,


//// TX_2 Control Signals
    input  wire ctl_tx_send_lfi_2,
    input  wire ctl_tx_send_rfi_2,
    input  wire ctl_tx_send_idle_2,


//// TX_2 Stats Signals
    output wire stat_tx_total_packets_2,
    output wire [3:0] stat_tx_total_bytes_2,
    output wire stat_tx_total_good_packets_2,
    output wire [13:0] stat_tx_total_good_bytes_2,
    output wire stat_tx_packet_64_bytes_2,
    output wire stat_tx_packet_65_127_bytes_2,
    output wire stat_tx_packet_128_255_bytes_2,
    output wire stat_tx_packet_256_511_bytes_2,
    output wire stat_tx_packet_512_1023_bytes_2,
    output wire stat_tx_packet_1024_1518_bytes_2,
    output wire stat_tx_packet_1519_1522_bytes_2,
    output wire stat_tx_packet_1523_1548_bytes_2,
    output wire stat_tx_packet_small_2,
    output wire stat_tx_packet_large_2,
    output wire stat_tx_packet_1549_2047_bytes_2,
    output wire stat_tx_packet_2048_4095_bytes_2,
    output wire stat_tx_packet_4096_8191_bytes_2,
    output wire stat_tx_packet_8192_9215_bytes_2,
    output wire stat_tx_unicast_2,
    output wire stat_tx_multicast_2,
    output wire stat_tx_broadcast_2,
    output wire stat_tx_vlan_2,
    output wire stat_tx_bad_fcs_2,
    output wire stat_tx_frame_error_2,
    output wire stat_tx_local_fault_2,


    output wire [31:0] user_reg0_2,





////GT Transceiver debug interface ports
//// GT Debug interface ports
////GT DRP ports 
    input wire gtwiz_reset_tx_datapath_2,
    input wire gtwiz_reset_rx_datapath_2,
    output wire gtpowergood_out_2,
    input wire [2:0] txoutclksel_in_2,
    input wire [2:0] rxoutclksel_in_2,
    output wire tx_clk_out_3,
    input  wire rx_core_clk_3,
    output wire rx_clk_out_3,
//// AXI_3 interface ports
    input  wire s_axi_aclk_3,
    input  wire s_axi_aresetn_3,
    input  wire [31:0] s_axi_awaddr_3,
    input  wire s_axi_awvalid_3,
    output wire s_axi_awready_3,
    input  wire [31:0] s_axi_wdata_3,
    input  wire [3:0] s_axi_wstrb_3,
    input  wire s_axi_wvalid_3,
    output wire s_axi_wready_3,
    output wire [1:0] s_axi_bresp_3,
    output wire s_axi_bvalid_3,
    input  wire s_axi_bready_3,
    input  wire [31:0] s_axi_araddr_3,
    input  wire s_axi_arvalid_3,
    output wire s_axi_arready_3,
    output wire [31:0] s_axi_rdata_3,
    output wire [1:0] s_axi_rresp_3,
    output wire s_axi_rvalid_3,
    input  wire s_axi_rready_3,
    input  wire pm_tick_3,
//// RX_3 Signals
    input  wire rx_reset_3,
    output wire user_rx_reset_3,
    output wire rxrecclkout_3,
//// RX_3 User Interface Signals
    output wire rx_axis_tvalid_3,
    output wire [63:0] rx_axis_tdata_3,
    output wire rx_axis_tlast_3,
    output wire [7:0] rx_axis_tkeep_3,
    output wire rx_axis_tuser_3,
    output wire [55:0] rx_preambleout_3,
//// RX_3 Control Signals


//// RX_3 Stats Signals
    output wire stat_rx_block_lock_3,
    output wire stat_rx_framing_err_valid_3,
    output wire stat_rx_framing_err_3,
    output wire stat_rx_hi_ber_3,
    output wire stat_rx_valid_ctrl_code_3,
    output wire stat_rx_bad_code_3,
    output wire [1:0] stat_rx_total_packets_3,
    output wire stat_rx_total_good_packets_3,
    output wire [3:0] stat_rx_total_bytes_3,
    output wire [13:0] stat_rx_total_good_bytes_3,
    output wire stat_rx_packet_small_3,
    output wire stat_rx_jabber_3,
    output wire stat_rx_packet_large_3,
    output wire stat_rx_oversize_3,
    output wire stat_rx_undersize_3,
    output wire stat_rx_toolong_3,
    output wire stat_rx_fragment_3,
    output wire stat_rx_packet_64_bytes_3,
    output wire stat_rx_packet_65_127_bytes_3,
    output wire stat_rx_packet_128_255_bytes_3,
    output wire stat_rx_packet_256_511_bytes_3,
    output wire stat_rx_packet_512_1023_bytes_3,
    output wire stat_rx_packet_1024_1518_bytes_3,
    output wire stat_rx_packet_1519_1522_bytes_3,
    output wire stat_rx_packet_1523_1548_bytes_3,
    output wire [1:0] stat_rx_bad_fcs_3,
    output wire stat_rx_packet_bad_fcs_3,
    output wire [1:0] stat_rx_stomped_fcs_3,
    output wire stat_rx_packet_1549_2047_bytes_3,
    output wire stat_rx_packet_2048_4095_bytes_3,
    output wire stat_rx_packet_4096_8191_bytes_3,
    output wire stat_rx_packet_8192_9215_bytes_3,
    output wire stat_rx_unicast_3,
    output wire stat_rx_multicast_3,
    output wire stat_rx_broadcast_3,
    output wire stat_rx_vlan_3,
    output wire stat_rx_inrangeerr_3,
    output wire stat_rx_bad_preamble_3,
    output wire stat_rx_bad_sfd_3,
    output wire stat_rx_got_signal_os_3,
    output wire stat_rx_test_pattern_mismatch_3,
    output wire stat_rx_truncated_3,
    output wire stat_rx_local_fault_3,
    output wire stat_rx_remote_fault_3,
    output wire stat_rx_internal_local_fault_3,
    output wire stat_rx_received_local_fault_3,
    output wire  stat_rx_status_3,


//// TX_3 Signals
    input  wire tx_reset_3,
    output wire user_tx_reset_3,

//// TX_3 User Interface Signals
    output wire tx_axis_tready_3,
    input  wire tx_axis_tvalid_3,
    input  wire [63:0] tx_axis_tdata_3,
    input  wire tx_axis_tlast_3,
    input  wire [7:0] tx_axis_tkeep_3,
    input  wire tx_axis_tuser_3,
    output wire tx_unfout_3,
    input  wire [55:0] tx_preamblein_3,


//// TX_3 Control Signals
    input  wire ctl_tx_send_lfi_3,
    input  wire ctl_tx_send_rfi_3,
    input  wire ctl_tx_send_idle_3,


//// TX_3 Stats Signals
    output wire stat_tx_total_packets_3,
    output wire [3:0] stat_tx_total_bytes_3,
    output wire stat_tx_total_good_packets_3,
    output wire [13:0] stat_tx_total_good_bytes_3,
    output wire stat_tx_packet_64_bytes_3,
    output wire stat_tx_packet_65_127_bytes_3,
    output wire stat_tx_packet_128_255_bytes_3,
    output wire stat_tx_packet_256_511_bytes_3,
    output wire stat_tx_packet_512_1023_bytes_3,
    output wire stat_tx_packet_1024_1518_bytes_3,
    output wire stat_tx_packet_1519_1522_bytes_3,
    output wire stat_tx_packet_1523_1548_bytes_3,
    output wire stat_tx_packet_small_3,
    output wire stat_tx_packet_large_3,
    output wire stat_tx_packet_1549_2047_bytes_3,
    output wire stat_tx_packet_2048_4095_bytes_3,
    output wire stat_tx_packet_4096_8191_bytes_3,
    output wire stat_tx_packet_8192_9215_bytes_3,
    output wire stat_tx_unicast_3,
    output wire stat_tx_multicast_3,
    output wire stat_tx_broadcast_3,
    output wire stat_tx_vlan_3,
    output wire stat_tx_bad_fcs_3,
    output wire stat_tx_frame_error_3,
    output wire stat_tx_local_fault_3,


    output wire [31:0] user_reg0_3,





////GT Transceiver debug interface ports
//// GT Debug interface ports
////GT DRP ports 
    input wire gtwiz_reset_tx_datapath_3,
    input wire gtwiz_reset_rx_datapath_3,
    output wire gtpowergood_out_3,
    input wire [2:0] txoutclksel_in_3,
    input wire [2:0] rxoutclksel_in_3,
    input  wire gt_refclk_p,
    input  wire gt_refclk_n,
    output wire gt_refclk_out,
    input qpllreset_in_0,
    input  wire sys_reset,
    input  wire dclk

);

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////


  wire [0:0]      gtrefclk00_in_0;
  wire [0:0]      gtrefclk00_int_0;
  wire [0:0]      gt_refclk;
  wire gt_refclkcopy;
 IBUFDS_GTE4 IBUFDS_GTE4_GTREFCLK0_INST (
    .I             (gt_refclk_p),
    .IB            (gt_refclk_n),
    .CEB           (1'b0),
    .O             (gt_refclk),
    .ODIV2         (gt_refclkcopy)
  );


  wire [9:0]     drpaddr_in_0;
  wire           drprst_in_0;
  wire [15:0]    drpdi_in_0;
  wire [0:0]     drpen_in_0;
  wire [0:0]     drpwe_in_0;
  wire [0:0]     drpclk_in_0;
  wire [15:0]    drpdo_out_0;
  wire [0:0]     drprdy_out_0;
  wire [9:0]     drpaddr_in_1;
  wire           drprst_in_1;
  wire [15:0]    drpdi_in_1;
  wire [0:0]     drpen_in_1;
  wire [0:0]     drpwe_in_1;
  wire [0:0]     drpclk_in_1;
  wire [15:0]    drpdo_out_1;
  wire [0:0]     drprdy_out_1;
  wire [9:0]     drpaddr_in_2;
  wire           drprst_in_2;
  wire [15:0]    drpdi_in_2;
  wire [0:0]     drpen_in_2;
  wire [0:0]     drpwe_in_2;
  wire [0:0]     drpclk_in_2;
  wire [15:0]    drpdo_out_2;
  wire [0:0]     drprdy_out_2;
  wire [9:0]     drpaddr_in_3;
  wire           drprst_in_3;
  wire [15:0]    drpdi_in_3;
  wire [0:0]     drpen_in_3;
  wire [0:0]     drpwe_in_3;
  wire [0:0]     drpclk_in_3;
  wire [15:0]    drpdo_out_3;
  wire [0:0]     drprdy_out_3;
  wire powergood_out;
  assign powergood_out = gtpowergood_out_0 & gtpowergood_out_1 & gtpowergood_out_2 & gtpowergood_out_3;

  assign gtwiz_reset_qpll0reset_out = powergood_out ? 1'b0 : 1'b1 ;
  assign gtwiz_reset_qpll1reset_out = powergood_out ? 1'b0 : 1'b1 ;


design_1_xxv_ethernet_0_0_common_wrapper i_design_1_xxv_ethernet_0_0_common_wrapper
(   .refclk(gt_refclk),
    .qpll0reset(gtwiz_reset_qpll0reset_out || qpllreset_in_0),
    .qpll0lock(gtwiz_reset_qpll0lock_in),
    .qpll0outclk(qpll0clk_in),
    .qpll0outrefclk(qpll0refclk_in),
    .qpll1reset(gtwiz_reset_qpll1reset_out),
    .qpll1lock(gtwiz_reset_qpll1lock_in),
    .qpll1outclk(qpll1clk_in),
    .qpll1outrefclk(qpll1refclk_in)
);

     BUFG_GT refclk_bufg_gt_i
  (
      .I       (gt_refclkcopy),
      .CE      (powergood_out),
      .CEMASK  (1'b1),
      .CLR     (1'b0),
      .CLRMASK (1'b1),
      .DIV     (3'b000),
      .O       (gt_refclk_out)
  ); 



  localparam [28:0] MASTER_WATCHDOG_TIMER_RESET = (750000000 / (1000 / 100.00));
  reg [28:0] master_watchdog_0 = MASTER_WATCHDOG_TIMER_RESET;
  reg master_watchdog_barking_0 = 1'b0;
  wire master_watchdog_barking_sync_0;
  reg [28:0] master_watchdog_1 = MASTER_WATCHDOG_TIMER_RESET;
  reg master_watchdog_barking_1 = 1'b0;
  wire master_watchdog_barking_sync_1;
  reg [28:0] master_watchdog_2 = MASTER_WATCHDOG_TIMER_RESET;
  reg master_watchdog_barking_2 = 1'b0;
  wire master_watchdog_barking_sync_2;
  reg [28:0] master_watchdog_3 = MASTER_WATCHDOG_TIMER_RESET;
  reg master_watchdog_barking_3 = 1'b0;
  wire master_watchdog_barking_sync_3;



//// Insert GT interface here
  wire [0:0]      gt_rxn_int_0;
  wire [0:0]      gt_rxp_int_0;
  wire [0:0]      gt_txn_int_0;
  wire [0:0]      gt_txp_int_0;

  assign gt_rxn_int_0 = gt_rxn_in_0;
  assign gt_rxp_int_0 = gt_rxp_in_0;
  assign gt_txn_out_0 = gt_txn_int_0;
  assign gt_txp_out_0 = gt_txp_int_0;
  wire [0:0]      gt_rxn_int_1;
  wire [0:0]      gt_rxp_int_1;
  wire [0:0]      gt_txn_int_1;
  wire [0:0]      gt_txp_int_1;

  assign gt_rxn_int_1 = gt_rxn_in_1;
  assign gt_rxp_int_1 = gt_rxp_in_1;
  assign gt_txn_out_1 = gt_txn_int_1;
  assign gt_txp_out_1 = gt_txp_int_1;
  wire [0:0]      gt_rxn_int_2;
  wire [0:0]      gt_rxp_int_2;
  wire [0:0]      gt_txn_int_2;
  wire [0:0]      gt_txp_int_2;

  assign gt_rxn_int_2 = gt_rxn_in_2;
  assign gt_rxp_int_2 = gt_rxp_in_2;
  assign gt_txn_out_2 = gt_txn_int_2;
  assign gt_txp_out_2 = gt_txp_int_2;
  wire [0:0]      gt_rxn_int_3;
  wire [0:0]      gt_rxp_int_3;
  wire [0:0]      gt_txn_int_3;
  wire [0:0]      gt_txp_int_3;

  assign gt_rxn_int_3 = gt_rxn_in_3;
  assign gt_rxp_int_3 = gt_rxp_in_3;
  assign gt_txn_out_3 = gt_txn_int_3;
  assign gt_txp_out_3 = gt_txp_int_3;
 
  assign    qpll0clk_in_0                = qpll0clk_in;
  assign    qpll0refclk_in_0             = qpll0refclk_in;
  assign    qpll1clk_in_0                = qpll1clk_in;
  assign    qpll1refclk_in_0             = qpll1refclk_in;
  assign    gtwiz_reset_qpll0lock_in_0   = gtwiz_reset_qpll0lock_in;
  assign    gtwiz_reset_qpll1lock_in_0   = gtwiz_reset_qpll1lock_in;

  wire [0:0]      gthrxn_in_0;
  wire [0:0]      gthrxp_in_0;
  wire [0:0]      gthtxn_out_0;
  wire [0:0]      gthtxp_out_0;
  wire [0:0]      rxpmaresetdone_out_0;
  wire [0:0]      txprgdivresetdone_out_0;
  wire [0:0]      txpmaresetdone_out_0;

  wire [0:0]      rxprgdivresetdone_out_0;

  wire [0:0]      gtwiz_userclk_rx_usrclk_out_0;
  wire [0:0]      gtwiz_userclk_rx_srcclk_out_0;
  wire [0:0]      gtwiz_userclk_rx_usrclk2_out_0;
  wire [0:0]      txusrclk_in_0;
  wire [0:0]      txusrclk2_in_0;
  wire [0:0]      rxusrclk_in_0;
  wire [0:0]      rxusrclk2_in_0;

  wire [127:0]    txdata_in_0;
  wire [127:0]    rxdata_out_0;

  wire [0:0]      gtwiz_reset_rx_done_int_0;
  wire [0:0]      gtwiz_reset_rx_data_good_in_0;
  wire [0:0]      gtwiz_reset_clk_freerun_in_0;
  wire [0:0]      gtwiz_reset_all_in_0;
  wire [0:0]      gtwiz_reset_tx_pll_and_datapath_in_0;
  wire [0:0]      gtwiz_reset_tx_datapath_in_0;
  wire [0:0]      gtwiz_reset_tx_done_out_0;
  wire [0:0]      gtwiz_reset_rx_pll_and_datapath_in_0;
  wire [0:0]      gtwiz_reset_rx_datapath_in_0;
  wire [0:0]      gtwiz_reset_rx_cdr_stable_out_0;
  wire [0:0]      gtwiz_reset_rx_done_out_0;

  wire [0:0]      gtwiz_reset_tx_done_int_0;
  wire [0:0]      gtwiz_userclk_tx_active_in_0;
  wire [0:0]      core_gtwiz_userclk_tx_reset_in_0;
  wire [0:0]      gtwiz_userclk_tx_srcclk_out_0;
  wire [0:0]      gtwiz_userclk_tx_usrclk_out_0;
  wire [0:0]      gtwiz_userclk_tx_usrclk2_out_0;
  wire [0:0]      core_gtwiz_userclk_tx_active_out_0;

  wire [0:0]      gtwiz_userclk_rx_active_in_0;

  wire [0:0]      core_gtwiz_userclk_rx_reset_in_0;
  wire [0:0]      core_gtwiz_userclk_rx_active_out_0;

  wire [0:0]      rxgearboxslip_in_0;
  wire [1:0]      rxdatavalid_out_0;
  wire [5:0]      rxheader_out_0;
  wire [1:0]      rxheadervalid_out_0;

  wire [5:0]      txheader_in_0;
  wire [6:0]      txsequence_in_0 = 7'b0;

  wire [0:0]      rxlatclk_in_0;
  wire [0:0]      txlatclk_in_0;
  assign rxlatclk_in_0 = dclk;
  assign txlatclk_in_0 = dclk;
  wire [1:0]      rxstartofseq_out_0;

  wire [0:0]      rxlpmen_in_0;
  wire [0:0]      rxcdrhold_in_0;
  wire [0:0]      rxdfelfhold_in_0;
  wire [0:0]      rxlpmlfhold_in_0;
  wire [0:0]      rxdfelpmreset_in_0;     
  wire [0:0]      rxpmareset_in_0;
  assign rxdfelfhold_in_0 = 1'b0;
  assign rxlpmlfhold_in_0 = 1'b0;
  assign rxcdrhold_in_0 = 1'b0;
  assign rxdfelpmreset_in_0 = 1'b0;
  assign rxpmareset_in_0 = 1'b0;
  assign rxlpmen_in_0 = 1'b0;

  wire   rxrecclkout_out_0;
  assign rxrecclkout_0 = rxrecclkout_out_0;
  assign drpaddr_in_0 = 10'b0000000000;
  assign drprst_in_0 = 1'b0;
  assign drpdi_in_0 = 16'h0000;
  assign drpen_in_0 = 1'b0;
  assign drpwe_in_0 = 1'b0;
  assign drpclk_in_0 = dclk;

  wire ctl_gt_rx_reset_sync_0; 
  wire ctl_gt_tx_reset_sync_0; 
  assign gtwiz_reset_tx_datapath_in_0 = ctl_gt_tx_reset_sync_0 | gtwiz_reset_tx_datapath_0;
  assign gtwiz_reset_rx_datapath_in_0 = ctl_gt_rx_reset_sync_0 | gtwiz_reset_rx_datapath_0 | master_watchdog_barking_sync_0;

  wire ctl_gt_reset_all_0; 
  wire ctl_gt_tx_reset_0; 
  wire ctl_gt_rx_reset_0; 

  reg  ctl_gt_reset_all_r_0;
  wire ctl_gt_reset_all_sync_0; 

  always @( posedge s_axi_aclk_0)
  begin
       ctl_gt_reset_all_r_0  <= ctl_gt_reset_all_0;
  end
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_axi_gt_resetall_0
  (
   .clk              (dclk),
   .signal_in        (ctl_gt_reset_all_r_0), 
   .signal_out       (ctl_gt_reset_all_sync_0)
  );

  reg  ctl_gt_tx_reset_r_0;

  always @( posedge s_axi_aclk_0)
  begin
       ctl_gt_tx_reset_r_0  <= ctl_gt_tx_reset_0;
  end
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_axi_ctl_gt_tx_reset_0
  (
   .clk              (dclk),
   .signal_in        (ctl_gt_tx_reset_r_0), 
   .signal_out       (ctl_gt_tx_reset_sync_0)
  );

  reg  ctl_gt_rx_reset_r_0;

  always @( posedge s_axi_aclk_0)
  begin
       ctl_gt_rx_reset_r_0  <= ctl_gt_rx_reset_0;
  end
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_axi_ctl_gt_rx_reset_0
  (
   .clk              (dclk),
   .signal_in        (ctl_gt_rx_reset_r_0), 
   .signal_out       (ctl_gt_rx_reset_sync_0)
  );

  assign gtwiz_reset_all_in_0 = sys_reset | ctl_gt_reset_all_sync_0 ;

  wire gt_loopback_in_0; 
  wire [2:0] loopback_in_0;
  assign loopback_in_0 = {1'b0,gt_loopback_in_0,1'b0};

  ////assign inputs to GT
  assign gtwiz_reset_clk_freerun_in_0         = dclk;

  assign gtwiz_reset_tx_pll_and_datapath_in_0 = 1'b0;
  assign gtwiz_reset_rx_pll_and_datapath_in_0 = 1'b0;
  assign gtwiz_reset_rx_data_good_in_0        = 1'b1;
  assign gthrxn_in_0                          = gt_rxn_int_0;
  assign gthrxp_in_0                          = gt_rxp_int_0;

  ////outputs from GT
  assign gt_txn_int_0                         = gthtxn_out_0;
  assign gt_txp_int_0                         = gthtxp_out_0;
  assign gtwiz_reset_tx_done_int_0            = gtwiz_reset_tx_done_out_0;
  assign gtwiz_reset_rx_done_int_0            = gtwiz_reset_rx_done_out_0;

  //// ===================================================================================================================
  //// TX/RX USER CLOCKING Helper block integration
  //// ===================================================================================================================

  wire [0:0]      txoutclk_out_0;
  wire [0:0]      rxoutclk_out_0;

  //// ===================================================================================================================
  //// USER CLOCKING RESETS
  //// ===================================================================================================================

  //// The TX user clocking helper block should be held in reset until the clock source of that block is known to be
  //// stable. The following assignment is an example of how that stability can be determined, based on the selected TX
  //// user clock source. Replace the assignment with the appropriate signal or logic to achieve that behavior as needed.


  //// The RX user clocking helper block should be held in reset until the clock source of that block is known to be
  //// stable. The following assignment is an example of how that stability can be determined, based on the selected RX
  //// user clock source. Replace the assignment with the appropriate signal or logic to achieve that behavior as needed.
  //// Note that, if the clock source is derived from the received data, this is indicated by a combination of the
  //// appropriate reset done signal and the reset helper block's RX CDR stable indicator.

  //// ===================================================================================================================
  //// USER CLOCKING Source clocks
  //// ===================================================================================================================

  assign gtwiz_userclk_tx_srcclk_out_0             = txoutclk_out_0;
  assign gtwiz_userclk_rx_srcclk_out_0             = rxoutclk_out_0;

  //// Instantiate a single instance of the transmitter user clocking network helper block
  assign core_gtwiz_userclk_tx_reset_in_0 = ~((txprgdivresetdone_out_0) & (txpmaresetdone_out_0));
  assign core_gtwiz_userclk_rx_reset_in_0 = ~rxpmaresetdone_out_0;
  //// Generate a single module instance which is driven by a clock source associated with the master transmitter channel,
  //// and which drives TXUSRCLK and TXUSRCLK2 for all channels
  //// The source clock is TXOUTCLK from the master transmitter channel
  design_1_xxv_ethernet_0_0_ultrascale_tx_userclk
  #(
    .P_CONTENTS                     (0),
    .P_FREQ_RATIO_SOURCE_TO_USRCLK  (1),


    .P_FREQ_RATIO_USRCLK_TO_USRCLK2 (2)
  ) i_core_gtwiz_userclk_tx_inst_0 (
    .gtwiz_userclk_tx_srcclk_in   (gtwiz_userclk_tx_srcclk_out_0),
    .gtwiz_userclk_tx_reset_in    (core_gtwiz_userclk_tx_reset_in_0),
    .gtwiz_userclk_tx_usrclk_out  (gtwiz_userclk_tx_usrclk_out_0),
    .gtwiz_userclk_tx_usrclk2_out (gtwiz_userclk_tx_usrclk2_out_0),
    .gtwiz_userclk_tx_active_out  (core_gtwiz_userclk_tx_active_out_0)
  );

  //// Generate a single module instance which is driven by a clock source associated with the master receiver channel,
  //// and which drives RXUSRCLK and RXUSRCLK2 for all channels
  //// The source clock is RXOUTCLK from the master receiver channel
  design_1_xxv_ethernet_0_0_ultrascale_rx_userclk
  #(
    .P_CONTENTS                     (0),
    .P_FREQ_RATIO_SOURCE_TO_USRCLK  (1),
    .P_FREQ_RATIO_USRCLK_TO_USRCLK2 (2)
  ) i_core_gtwiz_userclk_rx_inst_0 (
      .gtwiz_userclk_rx_srcclk_in   (gtwiz_userclk_rx_srcclk_out_0),
      .gtwiz_userclk_rx_reset_in    (core_gtwiz_userclk_rx_reset_in_0),
      .gtwiz_userclk_rx_usrclk_out  (gtwiz_userclk_rx_usrclk_out_0),
      .gtwiz_userclk_rx_usrclk2_out (gtwiz_userclk_rx_usrclk2_out_0),
      .gtwiz_userclk_rx_active_out  (core_gtwiz_userclk_rx_active_out_0)
    );

  //// Drive TXUSRCLK and TXUSRCLK2 for all channels with the respective helper block outputs
  assign txusrclk_in_0                     = gtwiz_userclk_tx_usrclk_out_0;
  assign txusrclk2_in_0                    = gtwiz_userclk_tx_usrclk2_out_0;
  assign gtwiz_userclk_tx_active_in_0      = core_gtwiz_userclk_tx_active_out_0;

  //// Drive RXUSRCLK and RXUSRCLK2 for each channel with the respective outputs of the associated helper block
  assign rxusrclk_in_0                     = gtwiz_userclk_rx_usrclk_out_0;
  assign rxusrclk2_in_0                    = gtwiz_userclk_rx_usrclk2_out_0;
  assign gtwiz_userclk_rx_active_in_0      = core_gtwiz_userclk_rx_active_out_0;

  //// GT Subcore Instatiataion 
  design_1_xxv_ethernet_0_0_gt i_design_1_xxv_ethernet_0_0_gt
  (
   .drpaddr_in(drpaddr_in_0),
   .drpclk_in(drpclk_in_0),
   .drpdi_in(drpdi_in_0),
   .drpdo_out(drpdo_out_0),
   .drpen_in(drpen_in_0),
   .drprdy_out(drprdy_out_0),
   .drprst_in(drprst_in_0),
   .drpwe_in(drpwe_in_0),
   .gthrxn_in(gthrxn_in_0),
   .gthrxp_in(gthrxp_in_0),
   .gthtxn_out(gthtxn_out_0),
   .gthtxp_out(gthtxp_out_0),
   .gtpowergood_out(gtpowergood_out_0),
   .gtwiz_reset_all_in(gtwiz_reset_all_in_0),
   .gtwiz_reset_clk_freerun_in(gtwiz_reset_clk_freerun_in_0),
   .gtwiz_reset_qpll0lock_in(gtwiz_reset_qpll0lock_in_0),
   .gtwiz_reset_qpll0reset_out(gtwiz_reset_qpll0reset_out_0),
   .gtwiz_reset_rx_cdr_stable_out(gtwiz_reset_rx_cdr_stable_out_0),
   .gtwiz_reset_rx_datapath_in(gtwiz_reset_rx_datapath_in_0),
   .gtwiz_reset_rx_done_out(gtwiz_reset_rx_done_out_0),
   .gtwiz_reset_rx_pll_and_datapath_in(gtwiz_reset_rx_pll_and_datapath_in_0),
   .gtwiz_reset_tx_datapath_in(gtwiz_reset_tx_datapath_in_0),
   .gtwiz_reset_tx_done_out(gtwiz_reset_tx_done_out_0),
   .gtwiz_reset_tx_pll_and_datapath_in(gtwiz_reset_tx_pll_and_datapath_in_0),
   .gtwiz_userclk_rx_active_in(gtwiz_userclk_rx_active_in_0),
   .gtwiz_userclk_tx_active_in(gtwiz_userclk_tx_active_in_0),
   .loopback_in(loopback_in_0),
   .qpll0clk_in(qpll0clk_in_0),
   .qpll0refclk_in(qpll0refclk_in_0),
   .qpll1clk_in(qpll1clk_in_0),
   .qpll1refclk_in(qpll1refclk_in_0),
   .rxcdrhold_in(rxcdrhold_in_0),
   .rxdata_out(rxdata_out_0),
   .rxdatavalid_out(rxdatavalid_out_0),
   .rxdfelfhold_in(rxdfelfhold_in_0),
   .rxdfelpmreset_in(rxdfelpmreset_in_0),
   .rxgearboxslip_in(rxgearboxslip_in_0),
   .rxheader_out(rxheader_out_0),
   .rxheadervalid_out(rxheadervalid_out_0),
   .rxlatclk_in(rxlatclk_in_0),
   .rxlpmen_in(rxlpmen_in_0),
   .rxlpmlfhold_in(rxlpmlfhold_in_0),
   .rxoutclk_out(rxoutclk_out_0),
   .rxoutclksel_in(rxoutclksel_in_0),
   .rxpmareset_in(rxpmareset_in_0),
   .rxpmaresetdone_out(rxpmaresetdone_out_0),
   .rxprgdivresetdone_out(rxprgdivresetdone_out_0),
   .rxrecclkout_out(rxrecclkout_out_0),
   .rxstartofseq_out(rxstartofseq_out_0),
   .rxusrclk2_in(rxusrclk2_in_0),
   .rxusrclk_in(rxusrclk_in_0),
   .txdata_in(txdata_in_0),
   .txheader_in(txheader_in_0),
   .txlatclk_in(txlatclk_in_0),
   .txoutclk_out(txoutclk_out_0),
   .txoutclksel_in(txoutclksel_in_0),
   .txpmaresetdone_out(txpmaresetdone_out_0),
   .txprgdivresetdone_out(txprgdivresetdone_out_0),
   .txsequence_in(txsequence_in_0),
   .txusrclk2_in(txusrclk2_in_0),
   .txusrclk_in(txusrclk_in_0)
  );


  wire [0:0]      gtwiz_reset_tx_done_int_sync_0;
  wire [0:0]      gtwiz_reset_tx_done_int_sync_inv_0;
  wire [0:0]      gtwiz_reset_rx_done_int_sync_0;
  wire [0:0]      gtwiz_reset_rx_done_int_sync_inv_0;
  wire [0:0]      rx_reset_done_async_0;
  wire [0:0]      tx_reset_done_async_0;
  wire [0:0]      rx_serdes_clk_0;
  wire [0:0]      rx_serdes_reset_done_0;
  wire [0:0]      rx_reset_done_0;
  
  wire tx_reset_done_sync_0;
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_tx_resetdone_0
  (
   .clk              (rx_core_clk_0),
   .signal_in        (tx_reset_done_async_0), 
   .signal_out       (tx_reset_done_sync_0)
  );

  wire tx_reset_done_sync_dclk_0;
  wire rx_reset_done_sync_dclk_0;
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_tx_resetdone_dclk_0
  (
   .clk              (dclk),
   .signal_in        (tx_reset_done_async_0), 
   .signal_out       (tx_reset_done_sync_dclk_0)
  );

  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_rx_resetdone_dclk_0
  (
   .clk              (dclk),
   .signal_in        (rx_reset_done_async_0), 
   .signal_out       (rx_reset_done_sync_dclk_0)
  );


  wire stat_rx_block_lock_dclk_0;
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_stat_rx_block_lock_dclk_0
  (
   .clk              (dclk),
   .signal_in        (stat_rx_block_lock_0), 
   .signal_out       (stat_rx_block_lock_dclk_0)
  );

  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_watchdog_barking_sync_0
  (
   .clk              (dclk),
   .signal_in        (master_watchdog_barking_0), 
   .signal_out       (master_watchdog_barking_sync_0)
  );
  always @(posedge dclk)
  begin
    if ((tx_reset_done_sync_dclk_0 == 1'b0 && rx_reset_done_sync_dclk_0 == 1'b0 && stat_rx_block_lock_dclk_0 == 1'b1) || master_watchdog_0 == 0)
      master_watchdog_0 <= MASTER_WATCHDOG_TIMER_RESET;
    else
      master_watchdog_0 <= master_watchdog_0 - 1;
    end
  always @(posedge dclk)
  begin
    if (master_watchdog_0 == 0)
      master_watchdog_barking_0 <= 1'b1;
    else
      master_watchdog_barking_0 <= 1'b0;
  end

  assign tx_clk_out_0     =  gtwiz_userclk_tx_usrclk2_out_0;
  assign rx_clk_out_0     =  gtwiz_userclk_rx_usrclk2_out_0;
  assign gt_txusrclk2_0   =  gtwiz_userclk_tx_usrclk2_out_0;
  assign gt_rxusrclk2_0   =  gtwiz_userclk_rx_usrclk2_out_0;
  wire [63:0]     tx_serdes_data0_0;
  wire [63:0]     tx_serdes_data0_int_0;
  wire [1:0]      tx_serdes_header0_0;
  wire [1:0]      tx_serdes_header0_int_0;
  wire [1:0]      tx_serdes_headervalid0_0;

  wire [63:0]     rx_serdes_data0_0;
  wire [1:0]      rx_serdes_header0_0;
  wire [63:0]     rx_serdes_data0_int_0;
  wire [1:0]      rx_serdes_header0_int_0;
  wire [0:0]      rx_serdes_bitslip_0 ;
  wire [0:0]      rx_serdes_headervalid_0 ;
  wire [0:0]      rx_serdes_datavalid_0 ;
  wire [0:0]      rx_serdes_headervalid_int_0;
  wire [0:0]      rx_serdes_datavalid_int_0;
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_gt_tx_resetdone_0
  (
   .clk              (gt_txusrclk2_0),
   .signal_in        (gtwiz_reset_tx_done_int_0), 
   .signal_out       (gtwiz_reset_tx_done_int_sync_0)
  );

  assign gtwiz_reset_tx_done_int_sync_inv_0   =  ~(gtwiz_reset_tx_done_int_sync_0);
  assign tx_reset_done_async_0                =  gtwiz_reset_tx_done_int_sync_inv_0 | tx_reset_0;
  assign user_tx_reset_0                      =  tx_reset_done_async_0;

  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_gt_rx_resetdone_0
  (
   .clk              (gt_txusrclk2_0),
   .signal_in        (gtwiz_reset_rx_done_int_0), 
   .signal_out       (gtwiz_reset_rx_done_int_sync_0)
  );

  assign gtwiz_reset_rx_done_int_sync_inv_0   =  ~(gtwiz_reset_rx_done_int_sync_0);
  assign rx_reset_done_async_0                =  gtwiz_reset_rx_done_int_sync_inv_0 | rx_reset_0;
 

 
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_gt_rx_serdes_resetdone_0
  (
   .clk              (rx_serdes_clk_0),
   .signal_in        (rx_reset_done_async_0), 
   .signal_out       (rx_serdes_reset_done_0)
  );
  
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_gt_rxreset_0
  (
   .clk              (rx_core_clk_0),
   .signal_in        (rx_reset_done_async_0), 
   .signal_out       (rx_reset_done_0)
  );


  assign user_rx_reset_0                      =  rx_reset_done_0;


  assign rx_serdes_clk_0                      =  gtwiz_userclk_rx_usrclk2_out_0;
 

 
  assign txdata_in_0                          =  {64'b0,tx_serdes_data0_int_0};
  assign txheader_in_0                        =  {4'b0,tx_serdes_header0_int_0};

 design_1_xxv_ethernet_0_0_gt_pipeline 
  #(
    .WIDTH        (64)
  ) i_design_1_xxv_ethernet_0_0_tx_64bit_gt_pipeline_serdes_data0_0 (
    .clk          (gt_txusrclk2_0),
    .data_in      (tx_serdes_data0_0),
    .data_out     (tx_serdes_data0_int_0)
  );

  design_1_xxv_ethernet_0_0_gt_pipeline 
  #(
    .WIDTH        (2)
  ) i_design_1_xxv_ethernet_0_0_tx_2bit_gt_pipeline_serdes_data0_0 (
    .clk          (gt_txusrclk2_0),
    .data_in      (tx_serdes_header0_0),
    .data_out     (tx_serdes_header0_int_0)
  );

   assign rx_serdes_data0_int_0             =  rxdata_out_0[63:0];
   assign rx_serdes_header0_int_0           =  rxheader_out_0[1:0];
   assign rxgearboxslip_in_0                =  rx_serdes_bitslip_0;
   assign rx_serdes_datavalid_int_0         =  rxdatavalid_out_0[0];
   assign rx_serdes_headervalid_int_0       =  rxheadervalid_out_0;


  design_1_xxv_ethernet_0_0_gt_pipeline 
  #(
    .WIDTH        (64)
  ) i_design_1_xxv_ethernet_0_0_rx_64bit_gt_pipeline_serdes_data0_0 (
    .clk          (rx_serdes_clk_0),
    .data_in      (rx_serdes_data0_int_0),
    .data_out     (rx_serdes_data0_0)
  );

  design_1_xxv_ethernet_0_0_gt_pipeline 
  #(
    .WIDTH        (2)
  ) i_design_1_xxv_ethernet_0_0_rx_2bit_gt_pipeline_serdes_header0_0 (
    .clk          (rx_serdes_clk_0),
    .data_in      (rx_serdes_header0_int_0),
    .data_out     (rx_serdes_header0_0)
  );

  design_1_xxv_ethernet_0_0_gt_pipeline 
  #(
    .WIDTH        (1)
  ) i_design_1_xxv_ethernet_0_0_rx_2bit_gt_pipeline_serdes_data_valid0_0 (
    .clk          (rx_serdes_clk_0),
    .data_in      (rx_serdes_datavalid_int_0),
    .data_out     (rx_serdes_datavalid_0)
  );
  design_1_xxv_ethernet_0_0_gt_pipeline 
  #(
    .WIDTH        (1)
  ) i_design_1_xxv_ethernet_0_0_rx_2bit_gt_pipeline_serdes_header_valid0_0 (
    .clk          (rx_serdes_clk_0),
    .data_in      (rx_serdes_headervalid_int_0),
    .data_out     (rx_serdes_headervalid_0)
  );

design_1_xxv_ethernet_0_0_top #(
  .SERDES_WIDTH ( 64 )
) i_design_1_xxv_ethernet_0_0_top_0 (
  .tx_clk (gt_txusrclk2_0),
  .rx_clk (rx_core_clk_0),
  .tx_reset (tx_reset_done_async_0),
  .rx_reset (rx_reset_done_0),
  .rx_serdes_clk (rx_serdes_clk_0),
  .rx_serdes_reset (rx_serdes_reset_done_0),
  .gtwiz_reset_tx_done (gtwiz_reset_tx_done_int_0),
  .gtwiz_reset_rx_done (gtwiz_reset_rx_done_int_0),
  .user_reg0 (user_reg0_0),
  .s_axi_aclk (s_axi_aclk_0),
  .s_axi_aresetn (s_axi_aresetn_0),
  .s_axi_awaddr (s_axi_awaddr_0),
  .s_axi_awvalid (s_axi_awvalid_0),
  .s_axi_awready (s_axi_awready_0),
  .s_axi_wdata (s_axi_wdata_0),
  .s_axi_wstrb (s_axi_wstrb_0),
  .s_axi_wvalid (s_axi_wvalid_0),
  .s_axi_wready (s_axi_wready_0),
  .s_axi_bresp (s_axi_bresp_0),
  .s_axi_bvalid (s_axi_bvalid_0),
  .s_axi_bready (s_axi_bready_0),
  .s_axi_araddr (s_axi_araddr_0),
  .s_axi_arvalid (s_axi_arvalid_0),
  .s_axi_arready (s_axi_arready_0),
  .s_axi_rdata (s_axi_rdata_0),
  .s_axi_rresp (s_axi_rresp_0),
  .s_axi_rvalid (s_axi_rvalid_0),
  .s_axi_rready (s_axi_rready_0),
  .pm_tick (pm_tick_0),
  .ctl_gt_reset_all (ctl_gt_reset_all_0),
  .ctl_gt_tx_reset (ctl_gt_tx_reset_0),
  .ctl_gt_rx_reset (ctl_gt_rx_reset_0),
  .ctl_local_loopback (gt_loopback_in_0),
//// RX AXIS Signals
  .rx_axis_tvalid (rx_axis_tvalid_0),
  .rx_axis_tdata (rx_axis_tdata_0),
  .rx_axis_tlast (rx_axis_tlast_0),
  .rx_axis_tkeep (rx_axis_tkeep_0),
  .rx_axis_tuser (rx_axis_tuser_0),
  .rx_preambleout (rx_preambleout_0),

//// RX Control Signals


//// RX Stats Signals
  .stat_rx_status  (stat_rx_status_0),
  .stat_rx_block_lock (stat_rx_block_lock_0),
  .stat_rx_framing_err_valid (stat_rx_framing_err_valid_0),
  .stat_rx_framing_err (stat_rx_framing_err_0),
  .stat_rx_hi_ber (stat_rx_hi_ber_0),
  .stat_rx_valid_ctrl_code (stat_rx_valid_ctrl_code_0),
  .stat_rx_bad_code (stat_rx_bad_code_0),
  .stat_rx_total_packets (stat_rx_total_packets_0),
  .stat_rx_total_good_packets (stat_rx_total_good_packets_0),
  .stat_rx_total_bytes (stat_rx_total_bytes_0),
  .stat_rx_total_good_bytes (stat_rx_total_good_bytes_0),
  .stat_rx_packet_small (stat_rx_packet_small_0),
  .stat_rx_jabber (stat_rx_jabber_0),
  .stat_rx_packet_large (stat_rx_packet_large_0),
  .stat_rx_oversize (stat_rx_oversize_0),
  .stat_rx_undersize (stat_rx_undersize_0),
  .stat_rx_toolong (stat_rx_toolong_0),
  .stat_rx_fragment (stat_rx_fragment_0),
  .stat_rx_packet_64_bytes (stat_rx_packet_64_bytes_0),
  .stat_rx_packet_65_127_bytes (stat_rx_packet_65_127_bytes_0),
  .stat_rx_packet_128_255_bytes (stat_rx_packet_128_255_bytes_0),
  .stat_rx_packet_256_511_bytes (stat_rx_packet_256_511_bytes_0),
  .stat_rx_packet_512_1023_bytes (stat_rx_packet_512_1023_bytes_0),
  .stat_rx_packet_1024_1518_bytes (stat_rx_packet_1024_1518_bytes_0),
  .stat_rx_packet_1519_1522_bytes (stat_rx_packet_1519_1522_bytes_0),
  .stat_rx_packet_1523_1548_bytes (stat_rx_packet_1523_1548_bytes_0),
  .stat_rx_bad_fcs (stat_rx_bad_fcs_0),
  .stat_rx_packet_bad_fcs (stat_rx_packet_bad_fcs_0),
  .stat_rx_stomped_fcs (stat_rx_stomped_fcs_0),
  .stat_rx_packet_1549_2047_bytes (stat_rx_packet_1549_2047_bytes_0),
  .stat_rx_packet_2048_4095_bytes (stat_rx_packet_2048_4095_bytes_0),
  .stat_rx_packet_4096_8191_bytes (stat_rx_packet_4096_8191_bytes_0),
  .stat_rx_packet_8192_9215_bytes (stat_rx_packet_8192_9215_bytes_0),
  .stat_rx_unicast (stat_rx_unicast_0),
  .stat_rx_multicast (stat_rx_multicast_0),
  .stat_rx_broadcast (stat_rx_broadcast_0),
  .stat_rx_vlan (stat_rx_vlan_0),
  .stat_rx_inrangeerr (stat_rx_inrangeerr_0),
  .stat_rx_bad_preamble (stat_rx_bad_preamble_0),
  .stat_rx_bad_sfd (stat_rx_bad_sfd_0),
  .stat_rx_got_signal_os (stat_rx_got_signal_os_0),
  .stat_rx_test_pattern_mismatch (stat_rx_test_pattern_mismatch_0),
  .stat_rx_truncated (stat_rx_truncated_0),
  .stat_rx_local_fault (stat_rx_local_fault_0),
  .stat_rx_remote_fault (stat_rx_remote_fault_0),
  .stat_rx_internal_local_fault (stat_rx_internal_local_fault_0),
  .stat_rx_received_local_fault (stat_rx_received_local_fault_0),


//// TX AXIS Signals
  .tx_axis_tready (tx_axis_tready_0),
  .tx_axis_tvalid (tx_axis_tvalid_0),
  .tx_axis_tdata (tx_axis_tdata_0),
  .tx_axis_tlast (tx_axis_tlast_0),
  .tx_axis_tkeep (tx_axis_tkeep_0),
  .tx_axis_tuser (tx_axis_tuser_0),
  .tx_unfout (tx_unfout_0),
  .tx_preamblein (tx_preamblein_0),

//// TX Control Signals
  .ctl_tx_send_lfi (ctl_tx_send_lfi_0),
  .ctl_tx_send_rfi (ctl_tx_send_rfi_0),
  .ctl_tx_send_idle (ctl_tx_send_idle_0),


//// TX Stats Signals
  .stat_tx_total_packets (stat_tx_total_packets_0),
  .stat_tx_total_bytes (stat_tx_total_bytes_0),
  .stat_tx_total_good_packets (stat_tx_total_good_packets_0),
  .stat_tx_total_good_bytes (stat_tx_total_good_bytes_0),
  .stat_tx_packet_64_bytes (stat_tx_packet_64_bytes_0),
  .stat_tx_packet_65_127_bytes (stat_tx_packet_65_127_bytes_0),
  .stat_tx_packet_128_255_bytes (stat_tx_packet_128_255_bytes_0),
  .stat_tx_packet_256_511_bytes (stat_tx_packet_256_511_bytes_0),
  .stat_tx_packet_512_1023_bytes (stat_tx_packet_512_1023_bytes_0),
  .stat_tx_packet_1024_1518_bytes (stat_tx_packet_1024_1518_bytes_0),
  .stat_tx_packet_1519_1522_bytes (stat_tx_packet_1519_1522_bytes_0),
  .stat_tx_packet_1523_1548_bytes (stat_tx_packet_1523_1548_bytes_0),
  .stat_tx_packet_small (stat_tx_packet_small_0),
  .stat_tx_packet_large (stat_tx_packet_large_0),
  .stat_tx_packet_1549_2047_bytes (stat_tx_packet_1549_2047_bytes_0),
  .stat_tx_packet_2048_4095_bytes (stat_tx_packet_2048_4095_bytes_0),
  .stat_tx_packet_4096_8191_bytes (stat_tx_packet_4096_8191_bytes_0),
  .stat_tx_packet_8192_9215_bytes (stat_tx_packet_8192_9215_bytes_0),
  .stat_tx_unicast (stat_tx_unicast_0),
  .stat_tx_multicast (stat_tx_multicast_0),
  .stat_tx_broadcast (stat_tx_broadcast_0),
  .stat_tx_vlan (stat_tx_vlan_0),
  .stat_tx_bad_fcs (stat_tx_bad_fcs_0),
  .stat_tx_frame_error (stat_tx_frame_error_0),
  .stat_tx_local_fault (stat_tx_local_fault_0),



  .rx_serdes_datavalid0              (rx_serdes_datavalid_0),
  .rx_serdes_headervalid0            (rx_serdes_headervalid_0),
  .rx_serdes_bitslip0                (rx_serdes_bitslip_0),

  .rx_serdes_data0                   (rx_serdes_data0_0),
  .rx_serdes_header0                 (rx_serdes_header0_0),
  .tx_serdes_data0                   (tx_serdes_data0_0),
  .tx_serdes_header0                 (tx_serdes_header0_0)


);
  assign    qpll0clk_in_1                = qpll0clk_in;
  assign    qpll0refclk_in_1             = qpll0refclk_in;
  assign    qpll1clk_in_1                = qpll1clk_in;
  assign    qpll1refclk_in_1             = qpll1refclk_in;
  assign    gtwiz_reset_qpll0lock_in_1   = gtwiz_reset_qpll0lock_in;
  assign    gtwiz_reset_qpll1lock_in_1   = gtwiz_reset_qpll1lock_in;

  wire [0:0]      gthrxn_in_1;
  wire [0:0]      gthrxp_in_1;
  wire [0:0]      gthtxn_out_1;
  wire [0:0]      gthtxp_out_1;
  wire [0:0]      rxpmaresetdone_out_1;
  wire [0:0]      txprgdivresetdone_out_1;
  wire [0:0]      txpmaresetdone_out_1;

  wire [0:0]      rxprgdivresetdone_out_1;

  wire [0:0]      gtwiz_userclk_rx_usrclk_out_1;
  wire [0:0]      gtwiz_userclk_rx_srcclk_out_1;
  wire [0:0]      gtwiz_userclk_rx_usrclk2_out_1;
  wire [0:0]      txusrclk_in_1;
  wire [0:0]      txusrclk2_in_1;
  wire [0:0]      rxusrclk_in_1;
  wire [0:0]      rxusrclk2_in_1;

  wire [127:0]    txdata_in_1;
  wire [127:0]    rxdata_out_1;

  wire [0:0]      gtwiz_reset_rx_done_int_1;
  wire [0:0]      gtwiz_reset_rx_data_good_in_1;
  wire [0:0]      gtwiz_reset_clk_freerun_in_1;
  wire [0:0]      gtwiz_reset_all_in_1;
  wire [0:0]      gtwiz_reset_tx_pll_and_datapath_in_1;
  wire [0:0]      gtwiz_reset_tx_datapath_in_1;
  wire [0:0]      gtwiz_reset_tx_done_out_1;
  wire [0:0]      gtwiz_reset_rx_pll_and_datapath_in_1;
  wire [0:0]      gtwiz_reset_rx_datapath_in_1;
  wire [0:0]      gtwiz_reset_rx_cdr_stable_out_1;
  wire [0:0]      gtwiz_reset_rx_done_out_1;

  wire [0:0]      gtwiz_reset_tx_done_int_1;
  wire [0:0]      gtwiz_userclk_tx_active_in_1;
  wire [0:0]      core_gtwiz_userclk_tx_reset_in_1;
  wire [0:0]      gtwiz_userclk_tx_srcclk_out_1;
  wire [0:0]      gtwiz_userclk_tx_usrclk_out_1;
  wire [0:0]      gtwiz_userclk_tx_usrclk2_out_1;
  wire [0:0]      core_gtwiz_userclk_tx_active_out_1;

  wire [0:0]      gtwiz_userclk_rx_active_in_1;

  wire [0:0]      core_gtwiz_userclk_rx_reset_in_1;
  wire [0:0]      core_gtwiz_userclk_rx_active_out_1;

  wire [0:0]      rxgearboxslip_in_1;
  wire [1:0]      rxdatavalid_out_1;
  wire [5:0]      rxheader_out_1;
  wire [1:0]      rxheadervalid_out_1;

  wire [5:0]      txheader_in_1;
  wire [6:0]      txsequence_in_1 = 7'b0;

  wire [0:0]      rxlatclk_in_1;
  wire [0:0]      txlatclk_in_1;
  assign rxlatclk_in_1 = dclk;
  assign txlatclk_in_1 = dclk;
  wire [1:0]      rxstartofseq_out_1;

  wire [0:0]      rxlpmen_in_1;
  wire [0:0]      rxcdrhold_in_1;
  wire [0:0]      rxdfelfhold_in_1;
  wire [0:0]      rxlpmlfhold_in_1;
  wire [0:0]      rxdfelpmreset_in_1;     
  wire [0:0]      rxpmareset_in_1;
  assign rxdfelfhold_in_1 = 1'b0;
  assign rxlpmlfhold_in_1 = 1'b0;
  assign rxcdrhold_in_1 = 1'b0;
  assign rxdfelpmreset_in_1 = 1'b0;
  assign rxpmareset_in_1 = 1'b0;
  assign rxlpmen_in_1 = 1'b0;

  wire   rxrecclkout_out_1;
  assign rxrecclkout_1 = rxrecclkout_out_1;
  assign drpaddr_in_1 = 10'b0000000000;
  assign drprst_in_1 = 1'b0;
  assign drpdi_in_1 = 16'h0000;
  assign drpen_in_1 = 1'b0;
  assign drpwe_in_1 = 1'b0;
  assign drpclk_in_1 = dclk;

  wire ctl_gt_rx_reset_sync_1; 
  wire ctl_gt_tx_reset_sync_1; 
  assign gtwiz_reset_tx_datapath_in_1 = ctl_gt_tx_reset_sync_1 | gtwiz_reset_tx_datapath_1;
  assign gtwiz_reset_rx_datapath_in_1 = ctl_gt_rx_reset_sync_1 | gtwiz_reset_rx_datapath_1 | master_watchdog_barking_sync_1;

  wire ctl_gt_reset_all_1; 
  wire ctl_gt_tx_reset_1; 
  wire ctl_gt_rx_reset_1; 

  reg  ctl_gt_reset_all_r_1;
  wire ctl_gt_reset_all_sync_1; 

  always @( posedge s_axi_aclk_1)
  begin
       ctl_gt_reset_all_r_1  <= ctl_gt_reset_all_1;
  end
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_axi_gt_resetall_1
  (
   .clk              (dclk),
   .signal_in        (ctl_gt_reset_all_r_1), 
   .signal_out       (ctl_gt_reset_all_sync_1)
  );

  reg  ctl_gt_tx_reset_r_1;

  always @( posedge s_axi_aclk_1)
  begin
       ctl_gt_tx_reset_r_1  <= ctl_gt_tx_reset_1;
  end
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_axi_ctl_gt_tx_reset_1
  (
   .clk              (dclk),
   .signal_in        (ctl_gt_tx_reset_r_1), 
   .signal_out       (ctl_gt_tx_reset_sync_1)
  );

  reg  ctl_gt_rx_reset_r_1;

  always @( posedge s_axi_aclk_1)
  begin
       ctl_gt_rx_reset_r_1  <= ctl_gt_rx_reset_1;
  end
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_axi_ctl_gt_rx_reset_1
  (
   .clk              (dclk),
   .signal_in        (ctl_gt_rx_reset_r_1), 
   .signal_out       (ctl_gt_rx_reset_sync_1)
  );

  assign gtwiz_reset_all_in_1 = sys_reset | ctl_gt_reset_all_sync_1 ;

  wire gt_loopback_in_1; 
  wire [2:0] loopback_in_1;
  assign loopback_in_1 = {1'b0,gt_loopback_in_1,1'b0};

  ////assign inputs to GT
  assign gtwiz_reset_clk_freerun_in_1         = dclk;

  assign gtwiz_reset_tx_pll_and_datapath_in_1 = 1'b0;
  assign gtwiz_reset_rx_pll_and_datapath_in_1 = 1'b0;
  assign gtwiz_reset_rx_data_good_in_1        = 1'b1;
  assign gthrxn_in_1                          = gt_rxn_int_1;
  assign gthrxp_in_1                          = gt_rxp_int_1;

  ////outputs from GT
  assign gt_txn_int_1                         = gthtxn_out_1;
  assign gt_txp_int_1                         = gthtxp_out_1;
  assign gtwiz_reset_tx_done_int_1            = gtwiz_reset_tx_done_out_1;
  assign gtwiz_reset_rx_done_int_1            = gtwiz_reset_rx_done_out_1;

  //// ===================================================================================================================
  //// TX/RX USER CLOCKING Helper block integration
  //// ===================================================================================================================

  wire [0:0]      txoutclk_out_1;
  wire [0:0]      rxoutclk_out_1;

  //// ===================================================================================================================
  //// USER CLOCKING RESETS
  //// ===================================================================================================================

  //// The TX user clocking helper block should be held in reset until the clock source of that block is known to be
  //// stable. The following assignment is an example of how that stability can be determined, based on the selected TX
  //// user clock source. Replace the assignment with the appropriate signal or logic to achieve that behavior as needed.


  //// The RX user clocking helper block should be held in reset until the clock source of that block is known to be
  //// stable. The following assignment is an example of how that stability can be determined, based on the selected RX
  //// user clock source. Replace the assignment with the appropriate signal or logic to achieve that behavior as needed.
  //// Note that, if the clock source is derived from the received data, this is indicated by a combination of the
  //// appropriate reset done signal and the reset helper block's RX CDR stable indicator.

  //// ===================================================================================================================
  //// USER CLOCKING Source clocks
  //// ===================================================================================================================

  assign gtwiz_userclk_tx_srcclk_out_1             = txoutclk_out_1;
  assign gtwiz_userclk_rx_srcclk_out_1             = rxoutclk_out_1;

  //// Instantiate a single instance of the transmitter user clocking network helper block
  assign core_gtwiz_userclk_tx_reset_in_1 = ~((txprgdivresetdone_out_1) & (txpmaresetdone_out_1));
  assign core_gtwiz_userclk_rx_reset_in_1 = ~rxpmaresetdone_out_1;
  //// Generate a single module instance which is driven by a clock source associated with the master transmitter channel,
  //// and which drives TXUSRCLK and TXUSRCLK2 for all channels
  //// The source clock is TXOUTCLK from the master transmitter channel
  design_1_xxv_ethernet_0_0_ultrascale_tx_userclk
  #(
    .P_CONTENTS                     (0),
    .P_FREQ_RATIO_SOURCE_TO_USRCLK  (1),


    .P_FREQ_RATIO_USRCLK_TO_USRCLK2 (2)
  ) i_core_gtwiz_userclk_tx_inst_1 (
    .gtwiz_userclk_tx_srcclk_in   (gtwiz_userclk_tx_srcclk_out_1),
    .gtwiz_userclk_tx_reset_in    (core_gtwiz_userclk_tx_reset_in_1),
    .gtwiz_userclk_tx_usrclk_out  (gtwiz_userclk_tx_usrclk_out_1),
    .gtwiz_userclk_tx_usrclk2_out (gtwiz_userclk_tx_usrclk2_out_1),
    .gtwiz_userclk_tx_active_out  (core_gtwiz_userclk_tx_active_out_1)
  );

  //// Generate a single module instance which is driven by a clock source associated with the master receiver channel,
  //// and which drives RXUSRCLK and RXUSRCLK2 for all channels
  //// The source clock is RXOUTCLK from the master receiver channel
  design_1_xxv_ethernet_0_0_ultrascale_rx_userclk
  #(
    .P_CONTENTS                     (0),
    .P_FREQ_RATIO_SOURCE_TO_USRCLK  (1),
    .P_FREQ_RATIO_USRCLK_TO_USRCLK2 (2)
  ) i_core_gtwiz_userclk_rx_inst_1 (
      .gtwiz_userclk_rx_srcclk_in   (gtwiz_userclk_rx_srcclk_out_1),
      .gtwiz_userclk_rx_reset_in    (core_gtwiz_userclk_rx_reset_in_1),
      .gtwiz_userclk_rx_usrclk_out  (gtwiz_userclk_rx_usrclk_out_1),
      .gtwiz_userclk_rx_usrclk2_out (gtwiz_userclk_rx_usrclk2_out_1),
      .gtwiz_userclk_rx_active_out  (core_gtwiz_userclk_rx_active_out_1)
    );

  //// Drive TXUSRCLK and TXUSRCLK2 for all channels with the respective helper block outputs
  assign txusrclk_in_1                     = gtwiz_userclk_tx_usrclk_out_1;
  assign txusrclk2_in_1                    = gtwiz_userclk_tx_usrclk2_out_1;
  assign gtwiz_userclk_tx_active_in_1      = core_gtwiz_userclk_tx_active_out_1;

  //// Drive RXUSRCLK and RXUSRCLK2 for each channel with the respective outputs of the associated helper block
  assign rxusrclk_in_1                     = gtwiz_userclk_rx_usrclk_out_1;
  assign rxusrclk2_in_1                    = gtwiz_userclk_rx_usrclk2_out_1;
  assign gtwiz_userclk_rx_active_in_1      = core_gtwiz_userclk_rx_active_out_1;

  //// GT Subcore Instatiataion 
  design_1_xxv_ethernet_0_0_gt_1 i_design_1_xxv_ethernet_0_0_gt_1
  (
   .drpaddr_in(drpaddr_in_1),
   .drpclk_in(drpclk_in_1),
   .drpdi_in(drpdi_in_1),
   .drpdo_out(drpdo_out_1),
   .drpen_in(drpen_in_1),
   .drprdy_out(drprdy_out_1),
   .drprst_in(drprst_in_1),
   .drpwe_in(drpwe_in_1),
   .gthrxn_in(gthrxn_in_1),
   .gthrxp_in(gthrxp_in_1),
   .gthtxn_out(gthtxn_out_1),
   .gthtxp_out(gthtxp_out_1),
   .gtpowergood_out(gtpowergood_out_1),
   .gtwiz_reset_all_in(gtwiz_reset_all_in_1),
   .gtwiz_reset_clk_freerun_in(gtwiz_reset_clk_freerun_in_1),
   .gtwiz_reset_qpll0lock_in(gtwiz_reset_qpll0lock_in_1),
   .gtwiz_reset_qpll0reset_out(gtwiz_reset_qpll0reset_out_1),
   .gtwiz_reset_rx_cdr_stable_out(gtwiz_reset_rx_cdr_stable_out_1),
   .gtwiz_reset_rx_datapath_in(gtwiz_reset_rx_datapath_in_1),
   .gtwiz_reset_rx_done_out(gtwiz_reset_rx_done_out_1),
   .gtwiz_reset_rx_pll_and_datapath_in(gtwiz_reset_rx_pll_and_datapath_in_1),
   .gtwiz_reset_tx_datapath_in(gtwiz_reset_tx_datapath_in_1),
   .gtwiz_reset_tx_done_out(gtwiz_reset_tx_done_out_1),
   .gtwiz_reset_tx_pll_and_datapath_in(gtwiz_reset_tx_pll_and_datapath_in_1),
   .gtwiz_userclk_rx_active_in(gtwiz_userclk_rx_active_in_1),
   .gtwiz_userclk_tx_active_in(gtwiz_userclk_tx_active_in_1),
   .loopback_in(loopback_in_1),
   .qpll0clk_in(qpll0clk_in_1),
   .qpll0refclk_in(qpll0refclk_in_1),
   .qpll1clk_in(qpll1clk_in_1),
   .qpll1refclk_in(qpll1refclk_in_1),
   .rxcdrhold_in(rxcdrhold_in_1),
   .rxdata_out(rxdata_out_1),
   .rxdatavalid_out(rxdatavalid_out_1),
   .rxdfelfhold_in(rxdfelfhold_in_1),
   .rxdfelpmreset_in(rxdfelpmreset_in_1),
   .rxgearboxslip_in(rxgearboxslip_in_1),
   .rxheader_out(rxheader_out_1),
   .rxheadervalid_out(rxheadervalid_out_1),
   .rxlatclk_in(rxlatclk_in_1),
   .rxlpmen_in(rxlpmen_in_1),
   .rxlpmlfhold_in(rxlpmlfhold_in_1),
   .rxoutclk_out(rxoutclk_out_1),
   .rxoutclksel_in(rxoutclksel_in_1),
   .rxpmareset_in(rxpmareset_in_1),
   .rxpmaresetdone_out(rxpmaresetdone_out_1),
   .rxprgdivresetdone_out(rxprgdivresetdone_out_1),
   .rxrecclkout_out(rxrecclkout_out_1),
   .rxstartofseq_out(rxstartofseq_out_1),
   .rxusrclk2_in(rxusrclk2_in_1),
   .rxusrclk_in(rxusrclk_in_1),
   .txdata_in(txdata_in_1),
   .txheader_in(txheader_in_1),
   .txlatclk_in(txlatclk_in_1),
   .txoutclk_out(txoutclk_out_1),
   .txoutclksel_in(txoutclksel_in_1),
   .txpmaresetdone_out(txpmaresetdone_out_1),
   .txprgdivresetdone_out(txprgdivresetdone_out_1),
   .txsequence_in(txsequence_in_1),
   .txusrclk2_in(txusrclk2_in_1),
   .txusrclk_in(txusrclk_in_1)
  );


  wire [0:0]      gtwiz_reset_tx_done_int_sync_1;
  wire [0:0]      gtwiz_reset_tx_done_int_sync_inv_1;
  wire [0:0]      gtwiz_reset_rx_done_int_sync_1;
  wire [0:0]      gtwiz_reset_rx_done_int_sync_inv_1;
  wire [0:0]      rx_reset_done_async_1;
  wire [0:0]      tx_reset_done_async_1;
  wire [0:0]      rx_serdes_clk_1;
  wire [0:0]      rx_serdes_reset_done_1;
  wire [0:0]      rx_reset_done_1;
  
  wire tx_reset_done_sync_1;
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_tx_resetdone_1
  (
   .clk              (rx_core_clk_1),
   .signal_in        (tx_reset_done_async_1), 
   .signal_out       (tx_reset_done_sync_1)
  );

  wire tx_reset_done_sync_dclk_1;
  wire rx_reset_done_sync_dclk_1;
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_tx_resetdone_dclk_1
  (
   .clk              (dclk),
   .signal_in        (tx_reset_done_async_1), 
   .signal_out       (tx_reset_done_sync_dclk_1)
  );

  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_rx_resetdone_dclk_1
  (
   .clk              (dclk),
   .signal_in        (rx_reset_done_async_1), 
   .signal_out       (rx_reset_done_sync_dclk_1)
  );


  wire stat_rx_block_lock_dclk_1;
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_stat_rx_block_lock_dclk_1
  (
   .clk              (dclk),
   .signal_in        (stat_rx_block_lock_1), 
   .signal_out       (stat_rx_block_lock_dclk_1)
  );

  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_watchdog_barking_sync_1
  (
   .clk              (dclk),
   .signal_in        (master_watchdog_barking_1), 
   .signal_out       (master_watchdog_barking_sync_1)
  );
  always @(posedge dclk)
  begin
    if ((tx_reset_done_sync_dclk_1 == 1'b0 && rx_reset_done_sync_dclk_1 == 1'b0 && stat_rx_block_lock_dclk_1 == 1'b1) || master_watchdog_1 == 0)
      master_watchdog_1 <= MASTER_WATCHDOG_TIMER_RESET;
    else
      master_watchdog_1 <= master_watchdog_1 - 1;
    end
  always @(posedge dclk)
  begin
    if (master_watchdog_1 == 0)
      master_watchdog_barking_1 <= 1'b1;
    else
      master_watchdog_barking_1 <= 1'b0;
  end

  assign tx_clk_out_1     =  gtwiz_userclk_tx_usrclk2_out_1;
  assign rx_clk_out_1     =  gtwiz_userclk_rx_usrclk2_out_1;
  assign gt_txusrclk2_1   =  gtwiz_userclk_tx_usrclk2_out_1;
  assign gt_rxusrclk2_1   =  gtwiz_userclk_rx_usrclk2_out_1;
  wire [63:0]     tx_serdes_data0_1;
  wire [63:0]     tx_serdes_data0_int_1;
  wire [1:0]      tx_serdes_header0_1;
  wire [1:0]      tx_serdes_header0_int_1;
  wire [1:0]      tx_serdes_headervalid0_1;

  wire [63:0]     rx_serdes_data0_1;
  wire [1:0]      rx_serdes_header0_1;
  wire [63:0]     rx_serdes_data0_int_1;
  wire [1:0]      rx_serdes_header0_int_1;
  wire [0:0]      rx_serdes_bitslip_1 ;
  wire [0:0]      rx_serdes_headervalid_1 ;
  wire [0:0]      rx_serdes_datavalid_1 ;
  wire [0:0]      rx_serdes_headervalid_int_1;
  wire [0:0]      rx_serdes_datavalid_int_1;
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_gt_tx_resetdone_1
  (
   .clk              (gt_txusrclk2_1),
   .signal_in        (gtwiz_reset_tx_done_int_1), 
   .signal_out       (gtwiz_reset_tx_done_int_sync_1)
  );

  assign gtwiz_reset_tx_done_int_sync_inv_1   =  ~(gtwiz_reset_tx_done_int_sync_1);
  assign tx_reset_done_async_1                =  gtwiz_reset_tx_done_int_sync_inv_1 | tx_reset_1;
  assign user_tx_reset_1                      =  tx_reset_done_async_1;

  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_gt_rx_resetdone_1
  (
   .clk              (gt_txusrclk2_1),
   .signal_in        (gtwiz_reset_rx_done_int_1), 
   .signal_out       (gtwiz_reset_rx_done_int_sync_1)
  );

  assign gtwiz_reset_rx_done_int_sync_inv_1   =  ~(gtwiz_reset_rx_done_int_sync_1);
  assign rx_reset_done_async_1                =  gtwiz_reset_rx_done_int_sync_inv_1 | rx_reset_1;
 

 
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_gt_rx_serdes_resetdone_1
  (
   .clk              (rx_serdes_clk_1),
   .signal_in        (rx_reset_done_async_1), 
   .signal_out       (rx_serdes_reset_done_1)
  );
  
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_gt_rxreset_1
  (
   .clk              (rx_core_clk_1),
   .signal_in        (rx_reset_done_async_1), 
   .signal_out       (rx_reset_done_1)
  );


  assign user_rx_reset_1                      =  rx_reset_done_1;


  assign rx_serdes_clk_1                      =  gtwiz_userclk_rx_usrclk2_out_1;
 

 
  assign txdata_in_1                          =  {64'b0,tx_serdes_data0_int_1};
  assign txheader_in_1                        =  {4'b0,tx_serdes_header0_int_1};

 design_1_xxv_ethernet_0_0_gt_pipeline 
  #(
    .WIDTH        (64)
  ) i_design_1_xxv_ethernet_0_0_tx_64bit_gt_pipeline_serdes_data0_1 (
    .clk          (gt_txusrclk2_1),
    .data_in      (tx_serdes_data0_1),
    .data_out     (tx_serdes_data0_int_1)
  );

  design_1_xxv_ethernet_0_0_gt_pipeline 
  #(
    .WIDTH        (2)
  ) i_design_1_xxv_ethernet_0_0_tx_2bit_gt_pipeline_serdes_data0_1 (
    .clk          (gt_txusrclk2_1),
    .data_in      (tx_serdes_header0_1),
    .data_out     (tx_serdes_header0_int_1)
  );

   assign rx_serdes_data0_int_1             =  rxdata_out_1[63:0];
   assign rx_serdes_header0_int_1           =  rxheader_out_1[1:0];
   assign rxgearboxslip_in_1                =  rx_serdes_bitslip_1;
   assign rx_serdes_datavalid_int_1         =  rxdatavalid_out_1[0];
   assign rx_serdes_headervalid_int_1       =  rxheadervalid_out_1;


  design_1_xxv_ethernet_0_0_gt_pipeline 
  #(
    .WIDTH        (64)
  ) i_design_1_xxv_ethernet_0_0_rx_64bit_gt_pipeline_serdes_data0_1 (
    .clk          (rx_serdes_clk_1),
    .data_in      (rx_serdes_data0_int_1),
    .data_out     (rx_serdes_data0_1)
  );

  design_1_xxv_ethernet_0_0_gt_pipeline 
  #(
    .WIDTH        (2)
  ) i_design_1_xxv_ethernet_0_0_rx_2bit_gt_pipeline_serdes_header0_1 (
    .clk          (rx_serdes_clk_1),
    .data_in      (rx_serdes_header0_int_1),
    .data_out     (rx_serdes_header0_1)
  );

  design_1_xxv_ethernet_0_0_gt_pipeline 
  #(
    .WIDTH        (1)
  ) i_design_1_xxv_ethernet_0_0_rx_2bit_gt_pipeline_serdes_data_valid0_1 (
    .clk          (rx_serdes_clk_1),
    .data_in      (rx_serdes_datavalid_int_1),
    .data_out     (rx_serdes_datavalid_1)
  );
  design_1_xxv_ethernet_0_0_gt_pipeline 
  #(
    .WIDTH        (1)
  ) i_design_1_xxv_ethernet_0_0_rx_2bit_gt_pipeline_serdes_header_valid0_1 (
    .clk          (rx_serdes_clk_1),
    .data_in      (rx_serdes_headervalid_int_1),
    .data_out     (rx_serdes_headervalid_1)
  );

design_1_xxv_ethernet_0_0_top #(
  .SERDES_WIDTH ( 64 )
) i_design_1_xxv_ethernet_0_0_top_1 (
  .tx_clk (gt_txusrclk2_1),
  .rx_clk (rx_core_clk_1),
  .tx_reset (tx_reset_done_async_1),
  .rx_reset (rx_reset_done_1),
  .rx_serdes_clk (rx_serdes_clk_1),
  .rx_serdes_reset (rx_serdes_reset_done_1),
  .gtwiz_reset_tx_done (gtwiz_reset_tx_done_int_1),
  .gtwiz_reset_rx_done (gtwiz_reset_rx_done_int_1),
  .user_reg0 (user_reg0_1),
  .s_axi_aclk (s_axi_aclk_1),
  .s_axi_aresetn (s_axi_aresetn_1),
  .s_axi_awaddr (s_axi_awaddr_1),
  .s_axi_awvalid (s_axi_awvalid_1),
  .s_axi_awready (s_axi_awready_1),
  .s_axi_wdata (s_axi_wdata_1),
  .s_axi_wstrb (s_axi_wstrb_1),
  .s_axi_wvalid (s_axi_wvalid_1),
  .s_axi_wready (s_axi_wready_1),
  .s_axi_bresp (s_axi_bresp_1),
  .s_axi_bvalid (s_axi_bvalid_1),
  .s_axi_bready (s_axi_bready_1),
  .s_axi_araddr (s_axi_araddr_1),
  .s_axi_arvalid (s_axi_arvalid_1),
  .s_axi_arready (s_axi_arready_1),
  .s_axi_rdata (s_axi_rdata_1),
  .s_axi_rresp (s_axi_rresp_1),
  .s_axi_rvalid (s_axi_rvalid_1),
  .s_axi_rready (s_axi_rready_1),
  .pm_tick (pm_tick_1),
  .ctl_gt_reset_all (ctl_gt_reset_all_1),
  .ctl_gt_tx_reset (ctl_gt_tx_reset_1),
  .ctl_gt_rx_reset (ctl_gt_rx_reset_1),
  .ctl_local_loopback (gt_loopback_in_1),
//// RX AXIS Signals
  .rx_axis_tvalid (rx_axis_tvalid_1),
  .rx_axis_tdata (rx_axis_tdata_1),
  .rx_axis_tlast (rx_axis_tlast_1),
  .rx_axis_tkeep (rx_axis_tkeep_1),
  .rx_axis_tuser (rx_axis_tuser_1),
  .rx_preambleout (rx_preambleout_1),

//// RX Control Signals


//// RX Stats Signals
  .stat_rx_status  (stat_rx_status_1),
  .stat_rx_block_lock (stat_rx_block_lock_1),
  .stat_rx_framing_err_valid (stat_rx_framing_err_valid_1),
  .stat_rx_framing_err (stat_rx_framing_err_1),
  .stat_rx_hi_ber (stat_rx_hi_ber_1),
  .stat_rx_valid_ctrl_code (stat_rx_valid_ctrl_code_1),
  .stat_rx_bad_code (stat_rx_bad_code_1),
  .stat_rx_total_packets (stat_rx_total_packets_1),
  .stat_rx_total_good_packets (stat_rx_total_good_packets_1),
  .stat_rx_total_bytes (stat_rx_total_bytes_1),
  .stat_rx_total_good_bytes (stat_rx_total_good_bytes_1),
  .stat_rx_packet_small (stat_rx_packet_small_1),
  .stat_rx_jabber (stat_rx_jabber_1),
  .stat_rx_packet_large (stat_rx_packet_large_1),
  .stat_rx_oversize (stat_rx_oversize_1),
  .stat_rx_undersize (stat_rx_undersize_1),
  .stat_rx_toolong (stat_rx_toolong_1),
  .stat_rx_fragment (stat_rx_fragment_1),
  .stat_rx_packet_64_bytes (stat_rx_packet_64_bytes_1),
  .stat_rx_packet_65_127_bytes (stat_rx_packet_65_127_bytes_1),
  .stat_rx_packet_128_255_bytes (stat_rx_packet_128_255_bytes_1),
  .stat_rx_packet_256_511_bytes (stat_rx_packet_256_511_bytes_1),
  .stat_rx_packet_512_1023_bytes (stat_rx_packet_512_1023_bytes_1),
  .stat_rx_packet_1024_1518_bytes (stat_rx_packet_1024_1518_bytes_1),
  .stat_rx_packet_1519_1522_bytes (stat_rx_packet_1519_1522_bytes_1),
  .stat_rx_packet_1523_1548_bytes (stat_rx_packet_1523_1548_bytes_1),
  .stat_rx_bad_fcs (stat_rx_bad_fcs_1),
  .stat_rx_packet_bad_fcs (stat_rx_packet_bad_fcs_1),
  .stat_rx_stomped_fcs (stat_rx_stomped_fcs_1),
  .stat_rx_packet_1549_2047_bytes (stat_rx_packet_1549_2047_bytes_1),
  .stat_rx_packet_2048_4095_bytes (stat_rx_packet_2048_4095_bytes_1),
  .stat_rx_packet_4096_8191_bytes (stat_rx_packet_4096_8191_bytes_1),
  .stat_rx_packet_8192_9215_bytes (stat_rx_packet_8192_9215_bytes_1),
  .stat_rx_unicast (stat_rx_unicast_1),
  .stat_rx_multicast (stat_rx_multicast_1),
  .stat_rx_broadcast (stat_rx_broadcast_1),
  .stat_rx_vlan (stat_rx_vlan_1),
  .stat_rx_inrangeerr (stat_rx_inrangeerr_1),
  .stat_rx_bad_preamble (stat_rx_bad_preamble_1),
  .stat_rx_bad_sfd (stat_rx_bad_sfd_1),
  .stat_rx_got_signal_os (stat_rx_got_signal_os_1),
  .stat_rx_test_pattern_mismatch (stat_rx_test_pattern_mismatch_1),
  .stat_rx_truncated (stat_rx_truncated_1),
  .stat_rx_local_fault (stat_rx_local_fault_1),
  .stat_rx_remote_fault (stat_rx_remote_fault_1),
  .stat_rx_internal_local_fault (stat_rx_internal_local_fault_1),
  .stat_rx_received_local_fault (stat_rx_received_local_fault_1),


//// TX AXIS Signals
  .tx_axis_tready (tx_axis_tready_1),
  .tx_axis_tvalid (tx_axis_tvalid_1),
  .tx_axis_tdata (tx_axis_tdata_1),
  .tx_axis_tlast (tx_axis_tlast_1),
  .tx_axis_tkeep (tx_axis_tkeep_1),
  .tx_axis_tuser (tx_axis_tuser_1),
  .tx_unfout (tx_unfout_1),
  .tx_preamblein (tx_preamblein_1),

//// TX Control Signals
  .ctl_tx_send_lfi (ctl_tx_send_lfi_1),
  .ctl_tx_send_rfi (ctl_tx_send_rfi_1),
  .ctl_tx_send_idle (ctl_tx_send_idle_1),


//// TX Stats Signals
  .stat_tx_total_packets (stat_tx_total_packets_1),
  .stat_tx_total_bytes (stat_tx_total_bytes_1),
  .stat_tx_total_good_packets (stat_tx_total_good_packets_1),
  .stat_tx_total_good_bytes (stat_tx_total_good_bytes_1),
  .stat_tx_packet_64_bytes (stat_tx_packet_64_bytes_1),
  .stat_tx_packet_65_127_bytes (stat_tx_packet_65_127_bytes_1),
  .stat_tx_packet_128_255_bytes (stat_tx_packet_128_255_bytes_1),
  .stat_tx_packet_256_511_bytes (stat_tx_packet_256_511_bytes_1),
  .stat_tx_packet_512_1023_bytes (stat_tx_packet_512_1023_bytes_1),
  .stat_tx_packet_1024_1518_bytes (stat_tx_packet_1024_1518_bytes_1),
  .stat_tx_packet_1519_1522_bytes (stat_tx_packet_1519_1522_bytes_1),
  .stat_tx_packet_1523_1548_bytes (stat_tx_packet_1523_1548_bytes_1),
  .stat_tx_packet_small (stat_tx_packet_small_1),
  .stat_tx_packet_large (stat_tx_packet_large_1),
  .stat_tx_packet_1549_2047_bytes (stat_tx_packet_1549_2047_bytes_1),
  .stat_tx_packet_2048_4095_bytes (stat_tx_packet_2048_4095_bytes_1),
  .stat_tx_packet_4096_8191_bytes (stat_tx_packet_4096_8191_bytes_1),
  .stat_tx_packet_8192_9215_bytes (stat_tx_packet_8192_9215_bytes_1),
  .stat_tx_unicast (stat_tx_unicast_1),
  .stat_tx_multicast (stat_tx_multicast_1),
  .stat_tx_broadcast (stat_tx_broadcast_1),
  .stat_tx_vlan (stat_tx_vlan_1),
  .stat_tx_bad_fcs (stat_tx_bad_fcs_1),
  .stat_tx_frame_error (stat_tx_frame_error_1),
  .stat_tx_local_fault (stat_tx_local_fault_1),



  .rx_serdes_datavalid0              (rx_serdes_datavalid_1),
  .rx_serdes_headervalid0            (rx_serdes_headervalid_1),
  .rx_serdes_bitslip0                (rx_serdes_bitslip_1),

  .rx_serdes_data0                   (rx_serdes_data0_1),
  .rx_serdes_header0                 (rx_serdes_header0_1),
  .tx_serdes_data0                   (tx_serdes_data0_1),
  .tx_serdes_header0                 (tx_serdes_header0_1)


);
  assign    qpll0clk_in_2                = qpll0clk_in;
  assign    qpll0refclk_in_2             = qpll0refclk_in;
  assign    qpll1clk_in_2                = qpll1clk_in;
  assign    qpll1refclk_in_2             = qpll1refclk_in;
  assign    gtwiz_reset_qpll0lock_in_2   = gtwiz_reset_qpll0lock_in;
  assign    gtwiz_reset_qpll1lock_in_2   = gtwiz_reset_qpll1lock_in;

  wire [0:0]      gthrxn_in_2;
  wire [0:0]      gthrxp_in_2;
  wire [0:0]      gthtxn_out_2;
  wire [0:0]      gthtxp_out_2;
  wire [0:0]      rxpmaresetdone_out_2;
  wire [0:0]      txprgdivresetdone_out_2;
  wire [0:0]      txpmaresetdone_out_2;

  wire [0:0]      rxprgdivresetdone_out_2;

  wire [0:0]      gtwiz_userclk_rx_usrclk_out_2;
  wire [0:0]      gtwiz_userclk_rx_srcclk_out_2;
  wire [0:0]      gtwiz_userclk_rx_usrclk2_out_2;
  wire [0:0]      txusrclk_in_2;
  wire [0:0]      txusrclk2_in_2;
  wire [0:0]      rxusrclk_in_2;
  wire [0:0]      rxusrclk2_in_2;

  wire [127:0]    txdata_in_2;
  wire [127:0]    rxdata_out_2;

  wire [0:0]      gtwiz_reset_rx_done_int_2;
  wire [0:0]      gtwiz_reset_rx_data_good_in_2;
  wire [0:0]      gtwiz_reset_clk_freerun_in_2;
  wire [0:0]      gtwiz_reset_all_in_2;
  wire [0:0]      gtwiz_reset_tx_pll_and_datapath_in_2;
  wire [0:0]      gtwiz_reset_tx_datapath_in_2;
  wire [0:0]      gtwiz_reset_tx_done_out_2;
  wire [0:0]      gtwiz_reset_rx_pll_and_datapath_in_2;
  wire [0:0]      gtwiz_reset_rx_datapath_in_2;
  wire [0:0]      gtwiz_reset_rx_cdr_stable_out_2;
  wire [0:0]      gtwiz_reset_rx_done_out_2;

  wire [0:0]      gtwiz_reset_tx_done_int_2;
  wire [0:0]      gtwiz_userclk_tx_active_in_2;
  wire [0:0]      core_gtwiz_userclk_tx_reset_in_2;
  wire [0:0]      gtwiz_userclk_tx_srcclk_out_2;
  wire [0:0]      gtwiz_userclk_tx_usrclk_out_2;
  wire [0:0]      gtwiz_userclk_tx_usrclk2_out_2;
  wire [0:0]      core_gtwiz_userclk_tx_active_out_2;

  wire [0:0]      gtwiz_userclk_rx_active_in_2;

  wire [0:0]      core_gtwiz_userclk_rx_reset_in_2;
  wire [0:0]      core_gtwiz_userclk_rx_active_out_2;

  wire [0:0]      rxgearboxslip_in_2;
  wire [1:0]      rxdatavalid_out_2;
  wire [5:0]      rxheader_out_2;
  wire [1:0]      rxheadervalid_out_2;

  wire [5:0]      txheader_in_2;
  wire [6:0]      txsequence_in_2 = 7'b0;

  wire [0:0]      rxlatclk_in_2;
  wire [0:0]      txlatclk_in_2;
  assign rxlatclk_in_2 = dclk;
  assign txlatclk_in_2 = dclk;
  wire [1:0]      rxstartofseq_out_2;

  wire [0:0]      rxlpmen_in_2;
  wire [0:0]      rxcdrhold_in_2;
  wire [0:0]      rxdfelfhold_in_2;
  wire [0:0]      rxlpmlfhold_in_2;
  wire [0:0]      rxdfelpmreset_in_2;     
  wire [0:0]      rxpmareset_in_2;
  assign rxdfelfhold_in_2 = 1'b0;
  assign rxlpmlfhold_in_2 = 1'b0;
  assign rxcdrhold_in_2 = 1'b0;
  assign rxdfelpmreset_in_2 = 1'b0;
  assign rxpmareset_in_2 = 1'b0;
  assign rxlpmen_in_2 = 1'b0;

  wire   rxrecclkout_out_2;
  assign rxrecclkout_2 = rxrecclkout_out_2;
  assign drpaddr_in_2 = 10'b0000000000;
  assign drprst_in_2 = 1'b0;
  assign drpdi_in_2 = 16'h0000;
  assign drpen_in_2 = 1'b0;
  assign drpwe_in_2 = 1'b0;
  assign drpclk_in_2 = dclk;

  wire ctl_gt_rx_reset_sync_2; 
  wire ctl_gt_tx_reset_sync_2; 
  assign gtwiz_reset_tx_datapath_in_2 = ctl_gt_tx_reset_sync_2 | gtwiz_reset_tx_datapath_2;
  assign gtwiz_reset_rx_datapath_in_2 = ctl_gt_rx_reset_sync_2 | gtwiz_reset_rx_datapath_2 | master_watchdog_barking_sync_2;

  wire ctl_gt_reset_all_2; 
  wire ctl_gt_tx_reset_2; 
  wire ctl_gt_rx_reset_2; 

  reg  ctl_gt_reset_all_r_2;
  wire ctl_gt_reset_all_sync_2; 

  always @( posedge s_axi_aclk_2)
  begin
       ctl_gt_reset_all_r_2  <= ctl_gt_reset_all_2;
  end
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_axi_gt_resetall_2
  (
   .clk              (dclk),
   .signal_in        (ctl_gt_reset_all_r_2), 
   .signal_out       (ctl_gt_reset_all_sync_2)
  );

  reg  ctl_gt_tx_reset_r_2;

  always @( posedge s_axi_aclk_2)
  begin
       ctl_gt_tx_reset_r_2  <= ctl_gt_tx_reset_2;
  end
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_axi_ctl_gt_tx_reset_2
  (
   .clk              (dclk),
   .signal_in        (ctl_gt_tx_reset_r_2), 
   .signal_out       (ctl_gt_tx_reset_sync_2)
  );

  reg  ctl_gt_rx_reset_r_2;

  always @( posedge s_axi_aclk_2)
  begin
       ctl_gt_rx_reset_r_2  <= ctl_gt_rx_reset_2;
  end
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_axi_ctl_gt_rx_reset_2
  (
   .clk              (dclk),
   .signal_in        (ctl_gt_rx_reset_r_2), 
   .signal_out       (ctl_gt_rx_reset_sync_2)
  );

  assign gtwiz_reset_all_in_2 = sys_reset | ctl_gt_reset_all_sync_2 ;

  wire gt_loopback_in_2; 
  wire [2:0] loopback_in_2;
  assign loopback_in_2 = {1'b0,gt_loopback_in_2,1'b0};

  ////assign inputs to GT
  assign gtwiz_reset_clk_freerun_in_2         = dclk;

  assign gtwiz_reset_tx_pll_and_datapath_in_2 = 1'b0;
  assign gtwiz_reset_rx_pll_and_datapath_in_2 = 1'b0;
  assign gtwiz_reset_rx_data_good_in_2        = 1'b1;
  assign gthrxn_in_2                          = gt_rxn_int_2;
  assign gthrxp_in_2                          = gt_rxp_int_2;

  ////outputs from GT
  assign gt_txn_int_2                         = gthtxn_out_2;
  assign gt_txp_int_2                         = gthtxp_out_2;
  assign gtwiz_reset_tx_done_int_2            = gtwiz_reset_tx_done_out_2;
  assign gtwiz_reset_rx_done_int_2            = gtwiz_reset_rx_done_out_2;

  //// ===================================================================================================================
  //// TX/RX USER CLOCKING Helper block integration
  //// ===================================================================================================================

  wire [0:0]      txoutclk_out_2;
  wire [0:0]      rxoutclk_out_2;

  //// ===================================================================================================================
  //// USER CLOCKING RESETS
  //// ===================================================================================================================

  //// The TX user clocking helper block should be held in reset until the clock source of that block is known to be
  //// stable. The following assignment is an example of how that stability can be determined, based on the selected TX
  //// user clock source. Replace the assignment with the appropriate signal or logic to achieve that behavior as needed.


  //// The RX user clocking helper block should be held in reset until the clock source of that block is known to be
  //// stable. The following assignment is an example of how that stability can be determined, based on the selected RX
  //// user clock source. Replace the assignment with the appropriate signal or logic to achieve that behavior as needed.
  //// Note that, if the clock source is derived from the received data, this is indicated by a combination of the
  //// appropriate reset done signal and the reset helper block's RX CDR stable indicator.

  //// ===================================================================================================================
  //// USER CLOCKING Source clocks
  //// ===================================================================================================================

  assign gtwiz_userclk_tx_srcclk_out_2             = txoutclk_out_2;
  assign gtwiz_userclk_rx_srcclk_out_2             = rxoutclk_out_2;

  //// Instantiate a single instance of the transmitter user clocking network helper block
  assign core_gtwiz_userclk_tx_reset_in_2 = ~((txprgdivresetdone_out_2) & (txpmaresetdone_out_2));
  assign core_gtwiz_userclk_rx_reset_in_2 = ~rxpmaresetdone_out_2;
  //// Generate a single module instance which is driven by a clock source associated with the master transmitter channel,
  //// and which drives TXUSRCLK and TXUSRCLK2 for all channels
  //// The source clock is TXOUTCLK from the master transmitter channel
  design_1_xxv_ethernet_0_0_ultrascale_tx_userclk
  #(
    .P_CONTENTS                     (0),
    .P_FREQ_RATIO_SOURCE_TO_USRCLK  (1),


    .P_FREQ_RATIO_USRCLK_TO_USRCLK2 (2)
  ) i_core_gtwiz_userclk_tx_inst_2 (
    .gtwiz_userclk_tx_srcclk_in   (gtwiz_userclk_tx_srcclk_out_2),
    .gtwiz_userclk_tx_reset_in    (core_gtwiz_userclk_tx_reset_in_2),
    .gtwiz_userclk_tx_usrclk_out  (gtwiz_userclk_tx_usrclk_out_2),
    .gtwiz_userclk_tx_usrclk2_out (gtwiz_userclk_tx_usrclk2_out_2),
    .gtwiz_userclk_tx_active_out  (core_gtwiz_userclk_tx_active_out_2)
  );

  //// Generate a single module instance which is driven by a clock source associated with the master receiver channel,
  //// and which drives RXUSRCLK and RXUSRCLK2 for all channels
  //// The source clock is RXOUTCLK from the master receiver channel
  design_1_xxv_ethernet_0_0_ultrascale_rx_userclk
  #(
    .P_CONTENTS                     (0),
    .P_FREQ_RATIO_SOURCE_TO_USRCLK  (1),
    .P_FREQ_RATIO_USRCLK_TO_USRCLK2 (2)
  ) i_core_gtwiz_userclk_rx_inst_2 (
      .gtwiz_userclk_rx_srcclk_in   (gtwiz_userclk_rx_srcclk_out_2),
      .gtwiz_userclk_rx_reset_in    (core_gtwiz_userclk_rx_reset_in_2),
      .gtwiz_userclk_rx_usrclk_out  (gtwiz_userclk_rx_usrclk_out_2),
      .gtwiz_userclk_rx_usrclk2_out (gtwiz_userclk_rx_usrclk2_out_2),
      .gtwiz_userclk_rx_active_out  (core_gtwiz_userclk_rx_active_out_2)
    );

  //// Drive TXUSRCLK and TXUSRCLK2 for all channels with the respective helper block outputs
  assign txusrclk_in_2                     = gtwiz_userclk_tx_usrclk_out_2;
  assign txusrclk2_in_2                    = gtwiz_userclk_tx_usrclk2_out_2;
  assign gtwiz_userclk_tx_active_in_2      = core_gtwiz_userclk_tx_active_out_2;

  //// Drive RXUSRCLK and RXUSRCLK2 for each channel with the respective outputs of the associated helper block
  assign rxusrclk_in_2                     = gtwiz_userclk_rx_usrclk_out_2;
  assign rxusrclk2_in_2                    = gtwiz_userclk_rx_usrclk2_out_2;
  assign gtwiz_userclk_rx_active_in_2      = core_gtwiz_userclk_rx_active_out_2;

  //// GT Subcore Instatiataion 
  design_1_xxv_ethernet_0_0_gt_2 i_design_1_xxv_ethernet_0_0_gt_2
  (
   .drpaddr_in(drpaddr_in_2),
   .drpclk_in(drpclk_in_2),
   .drpdi_in(drpdi_in_2),
   .drpdo_out(drpdo_out_2),
   .drpen_in(drpen_in_2),
   .drprdy_out(drprdy_out_2),
   .drprst_in(drprst_in_2),
   .drpwe_in(drpwe_in_2),
   .gthrxn_in(gthrxn_in_2),
   .gthrxp_in(gthrxp_in_2),
   .gthtxn_out(gthtxn_out_2),
   .gthtxp_out(gthtxp_out_2),
   .gtpowergood_out(gtpowergood_out_2),
   .gtwiz_reset_all_in(gtwiz_reset_all_in_2),
   .gtwiz_reset_clk_freerun_in(gtwiz_reset_clk_freerun_in_2),
   .gtwiz_reset_qpll0lock_in(gtwiz_reset_qpll0lock_in_2),
   .gtwiz_reset_qpll0reset_out(gtwiz_reset_qpll0reset_out_2),
   .gtwiz_reset_rx_cdr_stable_out(gtwiz_reset_rx_cdr_stable_out_2),
   .gtwiz_reset_rx_datapath_in(gtwiz_reset_rx_datapath_in_2),
   .gtwiz_reset_rx_done_out(gtwiz_reset_rx_done_out_2),
   .gtwiz_reset_rx_pll_and_datapath_in(gtwiz_reset_rx_pll_and_datapath_in_2),
   .gtwiz_reset_tx_datapath_in(gtwiz_reset_tx_datapath_in_2),
   .gtwiz_reset_tx_done_out(gtwiz_reset_tx_done_out_2),
   .gtwiz_reset_tx_pll_and_datapath_in(gtwiz_reset_tx_pll_and_datapath_in_2),
   .gtwiz_userclk_rx_active_in(gtwiz_userclk_rx_active_in_2),
   .gtwiz_userclk_tx_active_in(gtwiz_userclk_tx_active_in_2),
   .loopback_in(loopback_in_2),
   .qpll0clk_in(qpll0clk_in_2),
   .qpll0refclk_in(qpll0refclk_in_2),
   .qpll1clk_in(qpll1clk_in_2),
   .qpll1refclk_in(qpll1refclk_in_2),
   .rxcdrhold_in(rxcdrhold_in_2),
   .rxdata_out(rxdata_out_2),
   .rxdatavalid_out(rxdatavalid_out_2),
   .rxdfelfhold_in(rxdfelfhold_in_2),
   .rxdfelpmreset_in(rxdfelpmreset_in_2),
   .rxgearboxslip_in(rxgearboxslip_in_2),
   .rxheader_out(rxheader_out_2),
   .rxheadervalid_out(rxheadervalid_out_2),
   .rxlatclk_in(rxlatclk_in_2),
   .rxlpmen_in(rxlpmen_in_2),
   .rxlpmlfhold_in(rxlpmlfhold_in_2),
   .rxoutclk_out(rxoutclk_out_2),
   .rxoutclksel_in(rxoutclksel_in_2),
   .rxpmareset_in(rxpmareset_in_2),
   .rxpmaresetdone_out(rxpmaresetdone_out_2),
   .rxprgdivresetdone_out(rxprgdivresetdone_out_2),
   .rxrecclkout_out(rxrecclkout_out_2),
   .rxstartofseq_out(rxstartofseq_out_2),
   .rxusrclk2_in(rxusrclk2_in_2),
   .rxusrclk_in(rxusrclk_in_2),
   .txdata_in(txdata_in_2),
   .txheader_in(txheader_in_2),
   .txlatclk_in(txlatclk_in_2),
   .txoutclk_out(txoutclk_out_2),
   .txoutclksel_in(txoutclksel_in_2),
   .txpmaresetdone_out(txpmaresetdone_out_2),
   .txprgdivresetdone_out(txprgdivresetdone_out_2),
   .txsequence_in(txsequence_in_2),
   .txusrclk2_in(txusrclk2_in_2),
   .txusrclk_in(txusrclk_in_2)
  );


  wire [0:0]      gtwiz_reset_tx_done_int_sync_2;
  wire [0:0]      gtwiz_reset_tx_done_int_sync_inv_2;
  wire [0:0]      gtwiz_reset_rx_done_int_sync_2;
  wire [0:0]      gtwiz_reset_rx_done_int_sync_inv_2;
  wire [0:0]      rx_reset_done_async_2;
  wire [0:0]      tx_reset_done_async_2;
  wire [0:0]      rx_serdes_clk_2;
  wire [0:0]      rx_serdes_reset_done_2;
  wire [0:0]      rx_reset_done_2;
  
  wire tx_reset_done_sync_2;
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_tx_resetdone_2
  (
   .clk              (rx_core_clk_2),
   .signal_in        (tx_reset_done_async_2), 
   .signal_out       (tx_reset_done_sync_2)
  );

  wire tx_reset_done_sync_dclk_2;
  wire rx_reset_done_sync_dclk_2;
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_tx_resetdone_dclk_2
  (
   .clk              (dclk),
   .signal_in        (tx_reset_done_async_2), 
   .signal_out       (tx_reset_done_sync_dclk_2)
  );

  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_rx_resetdone_dclk_2
  (
   .clk              (dclk),
   .signal_in        (rx_reset_done_async_2), 
   .signal_out       (rx_reset_done_sync_dclk_2)
  );


  wire stat_rx_block_lock_dclk_2;
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_stat_rx_block_lock_dclk_2
  (
   .clk              (dclk),
   .signal_in        (stat_rx_block_lock_2), 
   .signal_out       (stat_rx_block_lock_dclk_2)
  );

  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_watchdog_barking_sync_2
  (
   .clk              (dclk),
   .signal_in        (master_watchdog_barking_2), 
   .signal_out       (master_watchdog_barking_sync_2)
  );
  always @(posedge dclk)
  begin
    if ((tx_reset_done_sync_dclk_2 == 1'b0 && rx_reset_done_sync_dclk_2 == 1'b0 && stat_rx_block_lock_dclk_2 == 1'b1) || master_watchdog_2 == 0)
      master_watchdog_2 <= MASTER_WATCHDOG_TIMER_RESET;
    else
      master_watchdog_2 <= master_watchdog_2 - 1;
    end
  always @(posedge dclk)
  begin
    if (master_watchdog_2 == 0)
      master_watchdog_barking_2 <= 1'b1;
    else
      master_watchdog_barking_2 <= 1'b0;
  end

  assign tx_clk_out_2     =  gtwiz_userclk_tx_usrclk2_out_2;
  assign rx_clk_out_2     =  gtwiz_userclk_rx_usrclk2_out_2;
  assign gt_txusrclk2_2   =  gtwiz_userclk_tx_usrclk2_out_2;
  assign gt_rxusrclk2_2   =  gtwiz_userclk_rx_usrclk2_out_2;
  wire [63:0]     tx_serdes_data0_2;
  wire [63:0]     tx_serdes_data0_int_2;
  wire [1:0]      tx_serdes_header0_2;
  wire [1:0]      tx_serdes_header0_int_2;
  wire [1:0]      tx_serdes_headervalid0_2;

  wire [63:0]     rx_serdes_data0_2;
  wire [1:0]      rx_serdes_header0_2;
  wire [63:0]     rx_serdes_data0_int_2;
  wire [1:0]      rx_serdes_header0_int_2;
  wire [0:0]      rx_serdes_bitslip_2 ;
  wire [0:0]      rx_serdes_headervalid_2 ;
  wire [0:0]      rx_serdes_datavalid_2 ;
  wire [0:0]      rx_serdes_headervalid_int_2;
  wire [0:0]      rx_serdes_datavalid_int_2;
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_gt_tx_resetdone_2
  (
   .clk              (gt_txusrclk2_2),
   .signal_in        (gtwiz_reset_tx_done_int_2), 
   .signal_out       (gtwiz_reset_tx_done_int_sync_2)
  );

  assign gtwiz_reset_tx_done_int_sync_inv_2   =  ~(gtwiz_reset_tx_done_int_sync_2);
  assign tx_reset_done_async_2                =  gtwiz_reset_tx_done_int_sync_inv_2 | tx_reset_2;
  assign user_tx_reset_2                      =  tx_reset_done_async_2;

  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_gt_rx_resetdone_2
  (
   .clk              (gt_txusrclk2_2),
   .signal_in        (gtwiz_reset_rx_done_int_2), 
   .signal_out       (gtwiz_reset_rx_done_int_sync_2)
  );

  assign gtwiz_reset_rx_done_int_sync_inv_2   =  ~(gtwiz_reset_rx_done_int_sync_2);
  assign rx_reset_done_async_2                =  gtwiz_reset_rx_done_int_sync_inv_2 | rx_reset_2;
 

 
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_gt_rx_serdes_resetdone_2
  (
   .clk              (rx_serdes_clk_2),
   .signal_in        (rx_reset_done_async_2), 
   .signal_out       (rx_serdes_reset_done_2)
  );
  
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_gt_rxreset_2
  (
   .clk              (rx_core_clk_2),
   .signal_in        (rx_reset_done_async_2), 
   .signal_out       (rx_reset_done_2)
  );


  assign user_rx_reset_2                      =  rx_reset_done_2;


  assign rx_serdes_clk_2                      =  gtwiz_userclk_rx_usrclk2_out_2;
 

 
  assign txdata_in_2                          =  {64'b0,tx_serdes_data0_int_2};
  assign txheader_in_2                        =  {4'b0,tx_serdes_header0_int_2};

 design_1_xxv_ethernet_0_0_gt_pipeline 
  #(
    .WIDTH        (64)
  ) i_design_1_xxv_ethernet_0_0_tx_64bit_gt_pipeline_serdes_data0_2 (
    .clk          (gt_txusrclk2_2),
    .data_in      (tx_serdes_data0_2),
    .data_out     (tx_serdes_data0_int_2)
  );

  design_1_xxv_ethernet_0_0_gt_pipeline 
  #(
    .WIDTH        (2)
  ) i_design_1_xxv_ethernet_0_0_tx_2bit_gt_pipeline_serdes_data0_2 (
    .clk          (gt_txusrclk2_2),
    .data_in      (tx_serdes_header0_2),
    .data_out     (tx_serdes_header0_int_2)
  );

   assign rx_serdes_data0_int_2             =  rxdata_out_2[63:0];
   assign rx_serdes_header0_int_2           =  rxheader_out_2[1:0];
   assign rxgearboxslip_in_2                =  rx_serdes_bitslip_2;
   assign rx_serdes_datavalid_int_2         =  rxdatavalid_out_2[0];
   assign rx_serdes_headervalid_int_2       =  rxheadervalid_out_2;


  design_1_xxv_ethernet_0_0_gt_pipeline 
  #(
    .WIDTH        (64)
  ) i_design_1_xxv_ethernet_0_0_rx_64bit_gt_pipeline_serdes_data0_2 (
    .clk          (rx_serdes_clk_2),
    .data_in      (rx_serdes_data0_int_2),
    .data_out     (rx_serdes_data0_2)
  );

  design_1_xxv_ethernet_0_0_gt_pipeline 
  #(
    .WIDTH        (2)
  ) i_design_1_xxv_ethernet_0_0_rx_2bit_gt_pipeline_serdes_header0_2 (
    .clk          (rx_serdes_clk_2),
    .data_in      (rx_serdes_header0_int_2),
    .data_out     (rx_serdes_header0_2)
  );

  design_1_xxv_ethernet_0_0_gt_pipeline 
  #(
    .WIDTH        (1)
  ) i_design_1_xxv_ethernet_0_0_rx_2bit_gt_pipeline_serdes_data_valid0_2 (
    .clk          (rx_serdes_clk_2),
    .data_in      (rx_serdes_datavalid_int_2),
    .data_out     (rx_serdes_datavalid_2)
  );
  design_1_xxv_ethernet_0_0_gt_pipeline 
  #(
    .WIDTH        (1)
  ) i_design_1_xxv_ethernet_0_0_rx_2bit_gt_pipeline_serdes_header_valid0_2 (
    .clk          (rx_serdes_clk_2),
    .data_in      (rx_serdes_headervalid_int_2),
    .data_out     (rx_serdes_headervalid_2)
  );

design_1_xxv_ethernet_0_0_top #(
  .SERDES_WIDTH ( 64 )
) i_design_1_xxv_ethernet_0_0_top_2 (
  .tx_clk (gt_txusrclk2_2),
  .rx_clk (rx_core_clk_2),
  .tx_reset (tx_reset_done_async_2),
  .rx_reset (rx_reset_done_2),
  .rx_serdes_clk (rx_serdes_clk_2),
  .rx_serdes_reset (rx_serdes_reset_done_2),
  .gtwiz_reset_tx_done (gtwiz_reset_tx_done_int_2),
  .gtwiz_reset_rx_done (gtwiz_reset_rx_done_int_2),
  .user_reg0 (user_reg0_2),
  .s_axi_aclk (s_axi_aclk_2),
  .s_axi_aresetn (s_axi_aresetn_2),
  .s_axi_awaddr (s_axi_awaddr_2),
  .s_axi_awvalid (s_axi_awvalid_2),
  .s_axi_awready (s_axi_awready_2),
  .s_axi_wdata (s_axi_wdata_2),
  .s_axi_wstrb (s_axi_wstrb_2),
  .s_axi_wvalid (s_axi_wvalid_2),
  .s_axi_wready (s_axi_wready_2),
  .s_axi_bresp (s_axi_bresp_2),
  .s_axi_bvalid (s_axi_bvalid_2),
  .s_axi_bready (s_axi_bready_2),
  .s_axi_araddr (s_axi_araddr_2),
  .s_axi_arvalid (s_axi_arvalid_2),
  .s_axi_arready (s_axi_arready_2),
  .s_axi_rdata (s_axi_rdata_2),
  .s_axi_rresp (s_axi_rresp_2),
  .s_axi_rvalid (s_axi_rvalid_2),
  .s_axi_rready (s_axi_rready_2),
  .pm_tick (pm_tick_2),
  .ctl_gt_reset_all (ctl_gt_reset_all_2),
  .ctl_gt_tx_reset (ctl_gt_tx_reset_2),
  .ctl_gt_rx_reset (ctl_gt_rx_reset_2),
  .ctl_local_loopback (gt_loopback_in_2),
//// RX AXIS Signals
  .rx_axis_tvalid (rx_axis_tvalid_2),
  .rx_axis_tdata (rx_axis_tdata_2),
  .rx_axis_tlast (rx_axis_tlast_2),
  .rx_axis_tkeep (rx_axis_tkeep_2),
  .rx_axis_tuser (rx_axis_tuser_2),
  .rx_preambleout (rx_preambleout_2),

//// RX Control Signals


//// RX Stats Signals
  .stat_rx_status  (stat_rx_status_2),
  .stat_rx_block_lock (stat_rx_block_lock_2),
  .stat_rx_framing_err_valid (stat_rx_framing_err_valid_2),
  .stat_rx_framing_err (stat_rx_framing_err_2),
  .stat_rx_hi_ber (stat_rx_hi_ber_2),
  .stat_rx_valid_ctrl_code (stat_rx_valid_ctrl_code_2),
  .stat_rx_bad_code (stat_rx_bad_code_2),
  .stat_rx_total_packets (stat_rx_total_packets_2),
  .stat_rx_total_good_packets (stat_rx_total_good_packets_2),
  .stat_rx_total_bytes (stat_rx_total_bytes_2),
  .stat_rx_total_good_bytes (stat_rx_total_good_bytes_2),
  .stat_rx_packet_small (stat_rx_packet_small_2),
  .stat_rx_jabber (stat_rx_jabber_2),
  .stat_rx_packet_large (stat_rx_packet_large_2),
  .stat_rx_oversize (stat_rx_oversize_2),
  .stat_rx_undersize (stat_rx_undersize_2),
  .stat_rx_toolong (stat_rx_toolong_2),
  .stat_rx_fragment (stat_rx_fragment_2),
  .stat_rx_packet_64_bytes (stat_rx_packet_64_bytes_2),
  .stat_rx_packet_65_127_bytes (stat_rx_packet_65_127_bytes_2),
  .stat_rx_packet_128_255_bytes (stat_rx_packet_128_255_bytes_2),
  .stat_rx_packet_256_511_bytes (stat_rx_packet_256_511_bytes_2),
  .stat_rx_packet_512_1023_bytes (stat_rx_packet_512_1023_bytes_2),
  .stat_rx_packet_1024_1518_bytes (stat_rx_packet_1024_1518_bytes_2),
  .stat_rx_packet_1519_1522_bytes (stat_rx_packet_1519_1522_bytes_2),
  .stat_rx_packet_1523_1548_bytes (stat_rx_packet_1523_1548_bytes_2),
  .stat_rx_bad_fcs (stat_rx_bad_fcs_2),
  .stat_rx_packet_bad_fcs (stat_rx_packet_bad_fcs_2),
  .stat_rx_stomped_fcs (stat_rx_stomped_fcs_2),
  .stat_rx_packet_1549_2047_bytes (stat_rx_packet_1549_2047_bytes_2),
  .stat_rx_packet_2048_4095_bytes (stat_rx_packet_2048_4095_bytes_2),
  .stat_rx_packet_4096_8191_bytes (stat_rx_packet_4096_8191_bytes_2),
  .stat_rx_packet_8192_9215_bytes (stat_rx_packet_8192_9215_bytes_2),
  .stat_rx_unicast (stat_rx_unicast_2),
  .stat_rx_multicast (stat_rx_multicast_2),
  .stat_rx_broadcast (stat_rx_broadcast_2),
  .stat_rx_vlan (stat_rx_vlan_2),
  .stat_rx_inrangeerr (stat_rx_inrangeerr_2),
  .stat_rx_bad_preamble (stat_rx_bad_preamble_2),
  .stat_rx_bad_sfd (stat_rx_bad_sfd_2),
  .stat_rx_got_signal_os (stat_rx_got_signal_os_2),
  .stat_rx_test_pattern_mismatch (stat_rx_test_pattern_mismatch_2),
  .stat_rx_truncated (stat_rx_truncated_2),
  .stat_rx_local_fault (stat_rx_local_fault_2),
  .stat_rx_remote_fault (stat_rx_remote_fault_2),
  .stat_rx_internal_local_fault (stat_rx_internal_local_fault_2),
  .stat_rx_received_local_fault (stat_rx_received_local_fault_2),


//// TX AXIS Signals
  .tx_axis_tready (tx_axis_tready_2),
  .tx_axis_tvalid (tx_axis_tvalid_2),
  .tx_axis_tdata (tx_axis_tdata_2),
  .tx_axis_tlast (tx_axis_tlast_2),
  .tx_axis_tkeep (tx_axis_tkeep_2),
  .tx_axis_tuser (tx_axis_tuser_2),
  .tx_unfout (tx_unfout_2),
  .tx_preamblein (tx_preamblein_2),

//// TX Control Signals
  .ctl_tx_send_lfi (ctl_tx_send_lfi_2),
  .ctl_tx_send_rfi (ctl_tx_send_rfi_2),
  .ctl_tx_send_idle (ctl_tx_send_idle_2),


//// TX Stats Signals
  .stat_tx_total_packets (stat_tx_total_packets_2),
  .stat_tx_total_bytes (stat_tx_total_bytes_2),
  .stat_tx_total_good_packets (stat_tx_total_good_packets_2),
  .stat_tx_total_good_bytes (stat_tx_total_good_bytes_2),
  .stat_tx_packet_64_bytes (stat_tx_packet_64_bytes_2),
  .stat_tx_packet_65_127_bytes (stat_tx_packet_65_127_bytes_2),
  .stat_tx_packet_128_255_bytes (stat_tx_packet_128_255_bytes_2),
  .stat_tx_packet_256_511_bytes (stat_tx_packet_256_511_bytes_2),
  .stat_tx_packet_512_1023_bytes (stat_tx_packet_512_1023_bytes_2),
  .stat_tx_packet_1024_1518_bytes (stat_tx_packet_1024_1518_bytes_2),
  .stat_tx_packet_1519_1522_bytes (stat_tx_packet_1519_1522_bytes_2),
  .stat_tx_packet_1523_1548_bytes (stat_tx_packet_1523_1548_bytes_2),
  .stat_tx_packet_small (stat_tx_packet_small_2),
  .stat_tx_packet_large (stat_tx_packet_large_2),
  .stat_tx_packet_1549_2047_bytes (stat_tx_packet_1549_2047_bytes_2),
  .stat_tx_packet_2048_4095_bytes (stat_tx_packet_2048_4095_bytes_2),
  .stat_tx_packet_4096_8191_bytes (stat_tx_packet_4096_8191_bytes_2),
  .stat_tx_packet_8192_9215_bytes (stat_tx_packet_8192_9215_bytes_2),
  .stat_tx_unicast (stat_tx_unicast_2),
  .stat_tx_multicast (stat_tx_multicast_2),
  .stat_tx_broadcast (stat_tx_broadcast_2),
  .stat_tx_vlan (stat_tx_vlan_2),
  .stat_tx_bad_fcs (stat_tx_bad_fcs_2),
  .stat_tx_frame_error (stat_tx_frame_error_2),
  .stat_tx_local_fault (stat_tx_local_fault_2),



  .rx_serdes_datavalid0              (rx_serdes_datavalid_2),
  .rx_serdes_headervalid0            (rx_serdes_headervalid_2),
  .rx_serdes_bitslip0                (rx_serdes_bitslip_2),

  .rx_serdes_data0                   (rx_serdes_data0_2),
  .rx_serdes_header0                 (rx_serdes_header0_2),
  .tx_serdes_data0                   (tx_serdes_data0_2),
  .tx_serdes_header0                 (tx_serdes_header0_2)


);
  assign    qpll0clk_in_3                = qpll0clk_in;
  assign    qpll0refclk_in_3             = qpll0refclk_in;
  assign    qpll1clk_in_3                = qpll1clk_in;
  assign    qpll1refclk_in_3             = qpll1refclk_in;
  assign    gtwiz_reset_qpll0lock_in_3   = gtwiz_reset_qpll0lock_in;
  assign    gtwiz_reset_qpll1lock_in_3   = gtwiz_reset_qpll1lock_in;

  wire [0:0]      gthrxn_in_3;
  wire [0:0]      gthrxp_in_3;
  wire [0:0]      gthtxn_out_3;
  wire [0:0]      gthtxp_out_3;
  wire [0:0]      rxpmaresetdone_out_3;
  wire [0:0]      txprgdivresetdone_out_3;
  wire [0:0]      txpmaresetdone_out_3;

  wire [0:0]      rxprgdivresetdone_out_3;

  wire [0:0]      gtwiz_userclk_rx_usrclk_out_3;
  wire [0:0]      gtwiz_userclk_rx_srcclk_out_3;
  wire [0:0]      gtwiz_userclk_rx_usrclk2_out_3;
  wire [0:0]      txusrclk_in_3;
  wire [0:0]      txusrclk2_in_3;
  wire [0:0]      rxusrclk_in_3;
  wire [0:0]      rxusrclk2_in_3;

  wire [127:0]    txdata_in_3;
  wire [127:0]    rxdata_out_3;

  wire [0:0]      gtwiz_reset_rx_done_int_3;
  wire [0:0]      gtwiz_reset_rx_data_good_in_3;
  wire [0:0]      gtwiz_reset_clk_freerun_in_3;
  wire [0:0]      gtwiz_reset_all_in_3;
  wire [0:0]      gtwiz_reset_tx_pll_and_datapath_in_3;
  wire [0:0]      gtwiz_reset_tx_datapath_in_3;
  wire [0:0]      gtwiz_reset_tx_done_out_3;
  wire [0:0]      gtwiz_reset_rx_pll_and_datapath_in_3;
  wire [0:0]      gtwiz_reset_rx_datapath_in_3;
  wire [0:0]      gtwiz_reset_rx_cdr_stable_out_3;
  wire [0:0]      gtwiz_reset_rx_done_out_3;

  wire [0:0]      gtwiz_reset_tx_done_int_3;
  wire [0:0]      gtwiz_userclk_tx_active_in_3;
  wire [0:0]      core_gtwiz_userclk_tx_reset_in_3;
  wire [0:0]      gtwiz_userclk_tx_srcclk_out_3;
  wire [0:0]      gtwiz_userclk_tx_usrclk_out_3;
  wire [0:0]      gtwiz_userclk_tx_usrclk2_out_3;
  wire [0:0]      core_gtwiz_userclk_tx_active_out_3;

  wire [0:0]      gtwiz_userclk_rx_active_in_3;

  wire [0:0]      core_gtwiz_userclk_rx_reset_in_3;
  wire [0:0]      core_gtwiz_userclk_rx_active_out_3;

  wire [0:0]      rxgearboxslip_in_3;
  wire [1:0]      rxdatavalid_out_3;
  wire [5:0]      rxheader_out_3;
  wire [1:0]      rxheadervalid_out_3;

  wire [5:0]      txheader_in_3;
  wire [6:0]      txsequence_in_3 = 7'b0;

  wire [0:0]      rxlatclk_in_3;
  wire [0:0]      txlatclk_in_3;
  assign rxlatclk_in_3 = dclk;
  assign txlatclk_in_3 = dclk;
  wire [1:0]      rxstartofseq_out_3;

  wire [0:0]      rxlpmen_in_3;
  wire [0:0]      rxcdrhold_in_3;
  wire [0:0]      rxdfelfhold_in_3;
  wire [0:0]      rxlpmlfhold_in_3;
  wire [0:0]      rxdfelpmreset_in_3;     
  wire [0:0]      rxpmareset_in_3;
  assign rxdfelfhold_in_3 = 1'b0;
  assign rxlpmlfhold_in_3 = 1'b0;
  assign rxcdrhold_in_3 = 1'b0;
  assign rxdfelpmreset_in_3 = 1'b0;
  assign rxpmareset_in_3 = 1'b0;
  assign rxlpmen_in_3 = 1'b0;

  wire   rxrecclkout_out_3;
  assign rxrecclkout_3 = rxrecclkout_out_3;
  assign drpaddr_in_3 = 10'b0000000000;
  assign drprst_in_3 = 1'b0;
  assign drpdi_in_3 = 16'h0000;
  assign drpen_in_3 = 1'b0;
  assign drpwe_in_3 = 1'b0;
  assign drpclk_in_3 = dclk;

  wire ctl_gt_rx_reset_sync_3; 
  wire ctl_gt_tx_reset_sync_3; 
  assign gtwiz_reset_tx_datapath_in_3 = ctl_gt_tx_reset_sync_3 | gtwiz_reset_tx_datapath_3;
  assign gtwiz_reset_rx_datapath_in_3 = ctl_gt_rx_reset_sync_3 | gtwiz_reset_rx_datapath_3 | master_watchdog_barking_sync_3;

  wire ctl_gt_reset_all_3; 
  wire ctl_gt_tx_reset_3; 
  wire ctl_gt_rx_reset_3; 

  reg  ctl_gt_reset_all_r_3;
  wire ctl_gt_reset_all_sync_3; 

  always @( posedge s_axi_aclk_3)
  begin
       ctl_gt_reset_all_r_3  <= ctl_gt_reset_all_3;
  end
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_axi_gt_resetall_3
  (
   .clk              (dclk),
   .signal_in        (ctl_gt_reset_all_r_3), 
   .signal_out       (ctl_gt_reset_all_sync_3)
  );

  reg  ctl_gt_tx_reset_r_3;

  always @( posedge s_axi_aclk_3)
  begin
       ctl_gt_tx_reset_r_3  <= ctl_gt_tx_reset_3;
  end
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_axi_ctl_gt_tx_reset_3
  (
   .clk              (dclk),
   .signal_in        (ctl_gt_tx_reset_r_3), 
   .signal_out       (ctl_gt_tx_reset_sync_3)
  );

  reg  ctl_gt_rx_reset_r_3;

  always @( posedge s_axi_aclk_3)
  begin
       ctl_gt_rx_reset_r_3  <= ctl_gt_rx_reset_3;
  end
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_axi_ctl_gt_rx_reset_3
  (
   .clk              (dclk),
   .signal_in        (ctl_gt_rx_reset_r_3), 
   .signal_out       (ctl_gt_rx_reset_sync_3)
  );

  assign gtwiz_reset_all_in_3 = sys_reset | ctl_gt_reset_all_sync_3 ;

  wire gt_loopback_in_3; 
  wire [2:0] loopback_in_3;
  assign loopback_in_3 = {1'b0,gt_loopback_in_3,1'b0};

  ////assign inputs to GT
  assign gtwiz_reset_clk_freerun_in_3         = dclk;

  assign gtwiz_reset_tx_pll_and_datapath_in_3 = 1'b0;
  assign gtwiz_reset_rx_pll_and_datapath_in_3 = 1'b0;
  assign gtwiz_reset_rx_data_good_in_3        = 1'b1;
  assign gthrxn_in_3                          = gt_rxn_int_3;
  assign gthrxp_in_3                          = gt_rxp_int_3;

  ////outputs from GT
  assign gt_txn_int_3                         = gthtxn_out_3;
  assign gt_txp_int_3                         = gthtxp_out_3;
  assign gtwiz_reset_tx_done_int_3            = gtwiz_reset_tx_done_out_3;
  assign gtwiz_reset_rx_done_int_3            = gtwiz_reset_rx_done_out_3;

  //// ===================================================================================================================
  //// TX/RX USER CLOCKING Helper block integration
  //// ===================================================================================================================

  wire [0:0]      txoutclk_out_3;
  wire [0:0]      rxoutclk_out_3;

  //// ===================================================================================================================
  //// USER CLOCKING RESETS
  //// ===================================================================================================================

  //// The TX user clocking helper block should be held in reset until the clock source of that block is known to be
  //// stable. The following assignment is an example of how that stability can be determined, based on the selected TX
  //// user clock source. Replace the assignment with the appropriate signal or logic to achieve that behavior as needed.


  //// The RX user clocking helper block should be held in reset until the clock source of that block is known to be
  //// stable. The following assignment is an example of how that stability can be determined, based on the selected RX
  //// user clock source. Replace the assignment with the appropriate signal or logic to achieve that behavior as needed.
  //// Note that, if the clock source is derived from the received data, this is indicated by a combination of the
  //// appropriate reset done signal and the reset helper block's RX CDR stable indicator.

  //// ===================================================================================================================
  //// USER CLOCKING Source clocks
  //// ===================================================================================================================

  assign gtwiz_userclk_tx_srcclk_out_3             = txoutclk_out_3;
  assign gtwiz_userclk_rx_srcclk_out_3             = rxoutclk_out_3;

  //// Instantiate a single instance of the transmitter user clocking network helper block
  assign core_gtwiz_userclk_tx_reset_in_3 = ~((txprgdivresetdone_out_3) & (txpmaresetdone_out_3));
  assign core_gtwiz_userclk_rx_reset_in_3 = ~rxpmaresetdone_out_3;
  //// Generate a single module instance which is driven by a clock source associated with the master transmitter channel,
  //// and which drives TXUSRCLK and TXUSRCLK2 for all channels
  //// The source clock is TXOUTCLK from the master transmitter channel
  design_1_xxv_ethernet_0_0_ultrascale_tx_userclk
  #(
    .P_CONTENTS                     (0),
    .P_FREQ_RATIO_SOURCE_TO_USRCLK  (1),


    .P_FREQ_RATIO_USRCLK_TO_USRCLK2 (2)
  ) i_core_gtwiz_userclk_tx_inst_3 (
    .gtwiz_userclk_tx_srcclk_in   (gtwiz_userclk_tx_srcclk_out_3),
    .gtwiz_userclk_tx_reset_in    (core_gtwiz_userclk_tx_reset_in_3),
    .gtwiz_userclk_tx_usrclk_out  (gtwiz_userclk_tx_usrclk_out_3),
    .gtwiz_userclk_tx_usrclk2_out (gtwiz_userclk_tx_usrclk2_out_3),
    .gtwiz_userclk_tx_active_out  (core_gtwiz_userclk_tx_active_out_3)
  );

  //// Generate a single module instance which is driven by a clock source associated with the master receiver channel,
  //// and which drives RXUSRCLK and RXUSRCLK2 for all channels
  //// The source clock is RXOUTCLK from the master receiver channel
  design_1_xxv_ethernet_0_0_ultrascale_rx_userclk
  #(
    .P_CONTENTS                     (0),
    .P_FREQ_RATIO_SOURCE_TO_USRCLK  (1),
    .P_FREQ_RATIO_USRCLK_TO_USRCLK2 (2)
  ) i_core_gtwiz_userclk_rx_inst_3 (
      .gtwiz_userclk_rx_srcclk_in   (gtwiz_userclk_rx_srcclk_out_3),
      .gtwiz_userclk_rx_reset_in    (core_gtwiz_userclk_rx_reset_in_3),
      .gtwiz_userclk_rx_usrclk_out  (gtwiz_userclk_rx_usrclk_out_3),
      .gtwiz_userclk_rx_usrclk2_out (gtwiz_userclk_rx_usrclk2_out_3),
      .gtwiz_userclk_rx_active_out  (core_gtwiz_userclk_rx_active_out_3)
    );

  //// Drive TXUSRCLK and TXUSRCLK2 for all channels with the respective helper block outputs
  assign txusrclk_in_3                     = gtwiz_userclk_tx_usrclk_out_3;
  assign txusrclk2_in_3                    = gtwiz_userclk_tx_usrclk2_out_3;
  assign gtwiz_userclk_tx_active_in_3      = core_gtwiz_userclk_tx_active_out_3;

  //// Drive RXUSRCLK and RXUSRCLK2 for each channel with the respective outputs of the associated helper block
  assign rxusrclk_in_3                     = gtwiz_userclk_rx_usrclk_out_3;
  assign rxusrclk2_in_3                    = gtwiz_userclk_rx_usrclk2_out_3;
  assign gtwiz_userclk_rx_active_in_3      = core_gtwiz_userclk_rx_active_out_3;

  //// GT Subcore Instatiataion 
  design_1_xxv_ethernet_0_0_gt_3 i_design_1_xxv_ethernet_0_0_gt_3
  (
   .drpaddr_in(drpaddr_in_3),
   .drpclk_in(drpclk_in_3),
   .drpdi_in(drpdi_in_3),
   .drpdo_out(drpdo_out_3),
   .drpen_in(drpen_in_3),
   .drprdy_out(drprdy_out_3),
   .drprst_in(drprst_in_3),
   .drpwe_in(drpwe_in_3),
   .gthrxn_in(gthrxn_in_3),
   .gthrxp_in(gthrxp_in_3),
   .gthtxn_out(gthtxn_out_3),
   .gthtxp_out(gthtxp_out_3),
   .gtpowergood_out(gtpowergood_out_3),
   .gtwiz_reset_all_in(gtwiz_reset_all_in_3),
   .gtwiz_reset_clk_freerun_in(gtwiz_reset_clk_freerun_in_3),
   .gtwiz_reset_qpll0lock_in(gtwiz_reset_qpll0lock_in_3),
   .gtwiz_reset_qpll0reset_out(gtwiz_reset_qpll0reset_out_3),
   .gtwiz_reset_rx_cdr_stable_out(gtwiz_reset_rx_cdr_stable_out_3),
   .gtwiz_reset_rx_datapath_in(gtwiz_reset_rx_datapath_in_3),
   .gtwiz_reset_rx_done_out(gtwiz_reset_rx_done_out_3),
   .gtwiz_reset_rx_pll_and_datapath_in(gtwiz_reset_rx_pll_and_datapath_in_3),
   .gtwiz_reset_tx_datapath_in(gtwiz_reset_tx_datapath_in_3),
   .gtwiz_reset_tx_done_out(gtwiz_reset_tx_done_out_3),
   .gtwiz_reset_tx_pll_and_datapath_in(gtwiz_reset_tx_pll_and_datapath_in_3),
   .gtwiz_userclk_rx_active_in(gtwiz_userclk_rx_active_in_3),
   .gtwiz_userclk_tx_active_in(gtwiz_userclk_tx_active_in_3),
   .loopback_in(loopback_in_3),
   .qpll0clk_in(qpll0clk_in_3),
   .qpll0refclk_in(qpll0refclk_in_3),
   .qpll1clk_in(qpll1clk_in_3),
   .qpll1refclk_in(qpll1refclk_in_3),
   .rxcdrhold_in(rxcdrhold_in_3),
   .rxdata_out(rxdata_out_3),
   .rxdatavalid_out(rxdatavalid_out_3),
   .rxdfelfhold_in(rxdfelfhold_in_3),
   .rxdfelpmreset_in(rxdfelpmreset_in_3),
   .rxgearboxslip_in(rxgearboxslip_in_3),
   .rxheader_out(rxheader_out_3),
   .rxheadervalid_out(rxheadervalid_out_3),
   .rxlatclk_in(rxlatclk_in_3),
   .rxlpmen_in(rxlpmen_in_3),
   .rxlpmlfhold_in(rxlpmlfhold_in_3),
   .rxoutclk_out(rxoutclk_out_3),
   .rxoutclksel_in(rxoutclksel_in_3),
   .rxpmareset_in(rxpmareset_in_3),
   .rxpmaresetdone_out(rxpmaresetdone_out_3),
   .rxprgdivresetdone_out(rxprgdivresetdone_out_3),
   .rxrecclkout_out(rxrecclkout_out_3),
   .rxstartofseq_out(rxstartofseq_out_3),
   .rxusrclk2_in(rxusrclk2_in_3),
   .rxusrclk_in(rxusrclk_in_3),
   .txdata_in(txdata_in_3),
   .txheader_in(txheader_in_3),
   .txlatclk_in(txlatclk_in_3),
   .txoutclk_out(txoutclk_out_3),
   .txoutclksel_in(txoutclksel_in_3),
   .txpmaresetdone_out(txpmaresetdone_out_3),
   .txprgdivresetdone_out(txprgdivresetdone_out_3),
   .txsequence_in(txsequence_in_3),
   .txusrclk2_in(txusrclk2_in_3),
   .txusrclk_in(txusrclk_in_3)
  );


  wire [0:0]      gtwiz_reset_tx_done_int_sync_3;
  wire [0:0]      gtwiz_reset_tx_done_int_sync_inv_3;
  wire [0:0]      gtwiz_reset_rx_done_int_sync_3;
  wire [0:0]      gtwiz_reset_rx_done_int_sync_inv_3;
  wire [0:0]      rx_reset_done_async_3;
  wire [0:0]      tx_reset_done_async_3;
  wire [0:0]      rx_serdes_clk_3;
  wire [0:0]      rx_serdes_reset_done_3;
  wire [0:0]      rx_reset_done_3;
  
  wire tx_reset_done_sync_3;
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_tx_resetdone_3
  (
   .clk              (rx_core_clk_3),
   .signal_in        (tx_reset_done_async_3), 
   .signal_out       (tx_reset_done_sync_3)
  );

  wire tx_reset_done_sync_dclk_3;
  wire rx_reset_done_sync_dclk_3;
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_tx_resetdone_dclk_3
  (
   .clk              (dclk),
   .signal_in        (tx_reset_done_async_3), 
   .signal_out       (tx_reset_done_sync_dclk_3)
  );

  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_rx_resetdone_dclk_3
  (
   .clk              (dclk),
   .signal_in        (rx_reset_done_async_3), 
   .signal_out       (rx_reset_done_sync_dclk_3)
  );


  wire stat_rx_block_lock_dclk_3;
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_stat_rx_block_lock_dclk_3
  (
   .clk              (dclk),
   .signal_in        (stat_rx_block_lock_3), 
   .signal_out       (stat_rx_block_lock_dclk_3)
  );

  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_watchdog_barking_sync_3
  (
   .clk              (dclk),
   .signal_in        (master_watchdog_barking_3), 
   .signal_out       (master_watchdog_barking_sync_3)
  );
  always @(posedge dclk)
  begin
    if ((tx_reset_done_sync_dclk_3 == 1'b0 && rx_reset_done_sync_dclk_3 == 1'b0 && stat_rx_block_lock_dclk_3 == 1'b1) || master_watchdog_3 == 0)
      master_watchdog_3 <= MASTER_WATCHDOG_TIMER_RESET;
    else
      master_watchdog_3 <= master_watchdog_3 - 1;
    end
  always @(posedge dclk)
  begin
    if (master_watchdog_3 == 0)
      master_watchdog_barking_3 <= 1'b1;
    else
      master_watchdog_barking_3 <= 1'b0;
  end

  assign tx_clk_out_3     =  gtwiz_userclk_tx_usrclk2_out_3;
  assign rx_clk_out_3     =  gtwiz_userclk_rx_usrclk2_out_3;
  assign gt_txusrclk2_3   =  gtwiz_userclk_tx_usrclk2_out_3;
  assign gt_rxusrclk2_3   =  gtwiz_userclk_rx_usrclk2_out_3;
  wire [63:0]     tx_serdes_data0_3;
  wire [63:0]     tx_serdes_data0_int_3;
  wire [1:0]      tx_serdes_header0_3;
  wire [1:0]      tx_serdes_header0_int_3;
  wire [1:0]      tx_serdes_headervalid0_3;

  wire [63:0]     rx_serdes_data0_3;
  wire [1:0]      rx_serdes_header0_3;
  wire [63:0]     rx_serdes_data0_int_3;
  wire [1:0]      rx_serdes_header0_int_3;
  wire [0:0]      rx_serdes_bitslip_3 ;
  wire [0:0]      rx_serdes_headervalid_3 ;
  wire [0:0]      rx_serdes_datavalid_3 ;
  wire [0:0]      rx_serdes_headervalid_int_3;
  wire [0:0]      rx_serdes_datavalid_int_3;
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_gt_tx_resetdone_3
  (
   .clk              (gt_txusrclk2_3),
   .signal_in        (gtwiz_reset_tx_done_int_3), 
   .signal_out       (gtwiz_reset_tx_done_int_sync_3)
  );

  assign gtwiz_reset_tx_done_int_sync_inv_3   =  ~(gtwiz_reset_tx_done_int_sync_3);
  assign tx_reset_done_async_3                =  gtwiz_reset_tx_done_int_sync_inv_3 | tx_reset_3;
  assign user_tx_reset_3                      =  tx_reset_done_async_3;

  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_gt_rx_resetdone_3
  (
   .clk              (gt_txusrclk2_3),
   .signal_in        (gtwiz_reset_rx_done_int_3), 
   .signal_out       (gtwiz_reset_rx_done_int_sync_3)
  );

  assign gtwiz_reset_rx_done_int_sync_inv_3   =  ~(gtwiz_reset_rx_done_int_sync_3);
  assign rx_reset_done_async_3                =  gtwiz_reset_rx_done_int_sync_inv_3 | rx_reset_3;
 

 
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_gt_rx_serdes_resetdone_3
  (
   .clk              (rx_serdes_clk_3),
   .signal_in        (rx_reset_done_async_3), 
   .signal_out       (rx_serdes_reset_done_3)
  );
  
  design_1_xxv_ethernet_0_0_cdc_sync i_design_1_xxv_ethernet_0_0_core_cdc_sync_gt_rxreset_3
  (
   .clk              (rx_core_clk_3),
   .signal_in        (rx_reset_done_async_3), 
   .signal_out       (rx_reset_done_3)
  );


  assign user_rx_reset_3                      =  rx_reset_done_3;


  assign rx_serdes_clk_3                      =  gtwiz_userclk_rx_usrclk2_out_3;
 

 
  assign txdata_in_3                          =  {64'b0,tx_serdes_data0_int_3};
  assign txheader_in_3                        =  {4'b0,tx_serdes_header0_int_3};

 design_1_xxv_ethernet_0_0_gt_pipeline 
  #(
    .WIDTH        (64)
  ) i_design_1_xxv_ethernet_0_0_tx_64bit_gt_pipeline_serdes_data0_3 (
    .clk          (gt_txusrclk2_3),
    .data_in      (tx_serdes_data0_3),
    .data_out     (tx_serdes_data0_int_3)
  );

  design_1_xxv_ethernet_0_0_gt_pipeline 
  #(
    .WIDTH        (2)
  ) i_design_1_xxv_ethernet_0_0_tx_2bit_gt_pipeline_serdes_data0_3 (
    .clk          (gt_txusrclk2_3),
    .data_in      (tx_serdes_header0_3),
    .data_out     (tx_serdes_header0_int_3)
  );

   assign rx_serdes_data0_int_3             =  rxdata_out_3[63:0];
   assign rx_serdes_header0_int_3           =  rxheader_out_3[1:0];
   assign rxgearboxslip_in_3                =  rx_serdes_bitslip_3;
   assign rx_serdes_datavalid_int_3         =  rxdatavalid_out_3[0];
   assign rx_serdes_headervalid_int_3       =  rxheadervalid_out_3;


  design_1_xxv_ethernet_0_0_gt_pipeline 
  #(
    .WIDTH        (64)
  ) i_design_1_xxv_ethernet_0_0_rx_64bit_gt_pipeline_serdes_data0_3 (
    .clk          (rx_serdes_clk_3),
    .data_in      (rx_serdes_data0_int_3),
    .data_out     (rx_serdes_data0_3)
  );

  design_1_xxv_ethernet_0_0_gt_pipeline 
  #(
    .WIDTH        (2)
  ) i_design_1_xxv_ethernet_0_0_rx_2bit_gt_pipeline_serdes_header0_3 (
    .clk          (rx_serdes_clk_3),
    .data_in      (rx_serdes_header0_int_3),
    .data_out     (rx_serdes_header0_3)
  );

  design_1_xxv_ethernet_0_0_gt_pipeline 
  #(
    .WIDTH        (1)
  ) i_design_1_xxv_ethernet_0_0_rx_2bit_gt_pipeline_serdes_data_valid0_3 (
    .clk          (rx_serdes_clk_3),
    .data_in      (rx_serdes_datavalid_int_3),
    .data_out     (rx_serdes_datavalid_3)
  );
  design_1_xxv_ethernet_0_0_gt_pipeline 
  #(
    .WIDTH        (1)
  ) i_design_1_xxv_ethernet_0_0_rx_2bit_gt_pipeline_serdes_header_valid0_3 (
    .clk          (rx_serdes_clk_3),
    .data_in      (rx_serdes_headervalid_int_3),
    .data_out     (rx_serdes_headervalid_3)
  );

design_1_xxv_ethernet_0_0_top #(
  .SERDES_WIDTH ( 64 )
) i_design_1_xxv_ethernet_0_0_top_3 (
  .tx_clk (gt_txusrclk2_3),
  .rx_clk (rx_core_clk_3),
  .tx_reset (tx_reset_done_async_3),
  .rx_reset (rx_reset_done_3),
  .rx_serdes_clk (rx_serdes_clk_3),
  .rx_serdes_reset (rx_serdes_reset_done_3),
  .gtwiz_reset_tx_done (gtwiz_reset_tx_done_int_3),
  .gtwiz_reset_rx_done (gtwiz_reset_rx_done_int_3),
  .user_reg0 (user_reg0_3),
  .s_axi_aclk (s_axi_aclk_3),
  .s_axi_aresetn (s_axi_aresetn_3),
  .s_axi_awaddr (s_axi_awaddr_3),
  .s_axi_awvalid (s_axi_awvalid_3),
  .s_axi_awready (s_axi_awready_3),
  .s_axi_wdata (s_axi_wdata_3),
  .s_axi_wstrb (s_axi_wstrb_3),
  .s_axi_wvalid (s_axi_wvalid_3),
  .s_axi_wready (s_axi_wready_3),
  .s_axi_bresp (s_axi_bresp_3),
  .s_axi_bvalid (s_axi_bvalid_3),
  .s_axi_bready (s_axi_bready_3),
  .s_axi_araddr (s_axi_araddr_3),
  .s_axi_arvalid (s_axi_arvalid_3),
  .s_axi_arready (s_axi_arready_3),
  .s_axi_rdata (s_axi_rdata_3),
  .s_axi_rresp (s_axi_rresp_3),
  .s_axi_rvalid (s_axi_rvalid_3),
  .s_axi_rready (s_axi_rready_3),
  .pm_tick (pm_tick_3),
  .ctl_gt_reset_all (ctl_gt_reset_all_3),
  .ctl_gt_tx_reset (ctl_gt_tx_reset_3),
  .ctl_gt_rx_reset (ctl_gt_rx_reset_3),
  .ctl_local_loopback (gt_loopback_in_3),
//// RX AXIS Signals
  .rx_axis_tvalid (rx_axis_tvalid_3),
  .rx_axis_tdata (rx_axis_tdata_3),
  .rx_axis_tlast (rx_axis_tlast_3),
  .rx_axis_tkeep (rx_axis_tkeep_3),
  .rx_axis_tuser (rx_axis_tuser_3),
  .rx_preambleout (rx_preambleout_3),

//// RX Control Signals


//// RX Stats Signals
  .stat_rx_status  (stat_rx_status_3),
  .stat_rx_block_lock (stat_rx_block_lock_3),
  .stat_rx_framing_err_valid (stat_rx_framing_err_valid_3),
  .stat_rx_framing_err (stat_rx_framing_err_3),
  .stat_rx_hi_ber (stat_rx_hi_ber_3),
  .stat_rx_valid_ctrl_code (stat_rx_valid_ctrl_code_3),
  .stat_rx_bad_code (stat_rx_bad_code_3),
  .stat_rx_total_packets (stat_rx_total_packets_3),
  .stat_rx_total_good_packets (stat_rx_total_good_packets_3),
  .stat_rx_total_bytes (stat_rx_total_bytes_3),
  .stat_rx_total_good_bytes (stat_rx_total_good_bytes_3),
  .stat_rx_packet_small (stat_rx_packet_small_3),
  .stat_rx_jabber (stat_rx_jabber_3),
  .stat_rx_packet_large (stat_rx_packet_large_3),
  .stat_rx_oversize (stat_rx_oversize_3),
  .stat_rx_undersize (stat_rx_undersize_3),
  .stat_rx_toolong (stat_rx_toolong_3),
  .stat_rx_fragment (stat_rx_fragment_3),
  .stat_rx_packet_64_bytes (stat_rx_packet_64_bytes_3),
  .stat_rx_packet_65_127_bytes (stat_rx_packet_65_127_bytes_3),
  .stat_rx_packet_128_255_bytes (stat_rx_packet_128_255_bytes_3),
  .stat_rx_packet_256_511_bytes (stat_rx_packet_256_511_bytes_3),
  .stat_rx_packet_512_1023_bytes (stat_rx_packet_512_1023_bytes_3),
  .stat_rx_packet_1024_1518_bytes (stat_rx_packet_1024_1518_bytes_3),
  .stat_rx_packet_1519_1522_bytes (stat_rx_packet_1519_1522_bytes_3),
  .stat_rx_packet_1523_1548_bytes (stat_rx_packet_1523_1548_bytes_3),
  .stat_rx_bad_fcs (stat_rx_bad_fcs_3),
  .stat_rx_packet_bad_fcs (stat_rx_packet_bad_fcs_3),
  .stat_rx_stomped_fcs (stat_rx_stomped_fcs_3),
  .stat_rx_packet_1549_2047_bytes (stat_rx_packet_1549_2047_bytes_3),
  .stat_rx_packet_2048_4095_bytes (stat_rx_packet_2048_4095_bytes_3),
  .stat_rx_packet_4096_8191_bytes (stat_rx_packet_4096_8191_bytes_3),
  .stat_rx_packet_8192_9215_bytes (stat_rx_packet_8192_9215_bytes_3),
  .stat_rx_unicast (stat_rx_unicast_3),
  .stat_rx_multicast (stat_rx_multicast_3),
  .stat_rx_broadcast (stat_rx_broadcast_3),
  .stat_rx_vlan (stat_rx_vlan_3),
  .stat_rx_inrangeerr (stat_rx_inrangeerr_3),
  .stat_rx_bad_preamble (stat_rx_bad_preamble_3),
  .stat_rx_bad_sfd (stat_rx_bad_sfd_3),
  .stat_rx_got_signal_os (stat_rx_got_signal_os_3),
  .stat_rx_test_pattern_mismatch (stat_rx_test_pattern_mismatch_3),
  .stat_rx_truncated (stat_rx_truncated_3),
  .stat_rx_local_fault (stat_rx_local_fault_3),
  .stat_rx_remote_fault (stat_rx_remote_fault_3),
  .stat_rx_internal_local_fault (stat_rx_internal_local_fault_3),
  .stat_rx_received_local_fault (stat_rx_received_local_fault_3),


//// TX AXIS Signals
  .tx_axis_tready (tx_axis_tready_3),
  .tx_axis_tvalid (tx_axis_tvalid_3),
  .tx_axis_tdata (tx_axis_tdata_3),
  .tx_axis_tlast (tx_axis_tlast_3),
  .tx_axis_tkeep (tx_axis_tkeep_3),
  .tx_axis_tuser (tx_axis_tuser_3),
  .tx_unfout (tx_unfout_3),
  .tx_preamblein (tx_preamblein_3),

//// TX Control Signals
  .ctl_tx_send_lfi (ctl_tx_send_lfi_3),
  .ctl_tx_send_rfi (ctl_tx_send_rfi_3),
  .ctl_tx_send_idle (ctl_tx_send_idle_3),


//// TX Stats Signals
  .stat_tx_total_packets (stat_tx_total_packets_3),
  .stat_tx_total_bytes (stat_tx_total_bytes_3),
  .stat_tx_total_good_packets (stat_tx_total_good_packets_3),
  .stat_tx_total_good_bytes (stat_tx_total_good_bytes_3),
  .stat_tx_packet_64_bytes (stat_tx_packet_64_bytes_3),
  .stat_tx_packet_65_127_bytes (stat_tx_packet_65_127_bytes_3),
  .stat_tx_packet_128_255_bytes (stat_tx_packet_128_255_bytes_3),
  .stat_tx_packet_256_511_bytes (stat_tx_packet_256_511_bytes_3),
  .stat_tx_packet_512_1023_bytes (stat_tx_packet_512_1023_bytes_3),
  .stat_tx_packet_1024_1518_bytes (stat_tx_packet_1024_1518_bytes_3),
  .stat_tx_packet_1519_1522_bytes (stat_tx_packet_1519_1522_bytes_3),
  .stat_tx_packet_1523_1548_bytes (stat_tx_packet_1523_1548_bytes_3),
  .stat_tx_packet_small (stat_tx_packet_small_3),
  .stat_tx_packet_large (stat_tx_packet_large_3),
  .stat_tx_packet_1549_2047_bytes (stat_tx_packet_1549_2047_bytes_3),
  .stat_tx_packet_2048_4095_bytes (stat_tx_packet_2048_4095_bytes_3),
  .stat_tx_packet_4096_8191_bytes (stat_tx_packet_4096_8191_bytes_3),
  .stat_tx_packet_8192_9215_bytes (stat_tx_packet_8192_9215_bytes_3),
  .stat_tx_unicast (stat_tx_unicast_3),
  .stat_tx_multicast (stat_tx_multicast_3),
  .stat_tx_broadcast (stat_tx_broadcast_3),
  .stat_tx_vlan (stat_tx_vlan_3),
  .stat_tx_bad_fcs (stat_tx_bad_fcs_3),
  .stat_tx_frame_error (stat_tx_frame_error_3),
  .stat_tx_local_fault (stat_tx_local_fault_3),



  .rx_serdes_datavalid0              (rx_serdes_datavalid_3),
  .rx_serdes_headervalid0            (rx_serdes_headervalid_3),
  .rx_serdes_bitslip0                (rx_serdes_bitslip_3),

  .rx_serdes_data0                   (rx_serdes_data0_3),
  .rx_serdes_header0                 (rx_serdes_header0_3),
  .tx_serdes_data0                   (tx_serdes_data0_3),
  .tx_serdes_header0                 (tx_serdes_header0_3)


);


endmodule




(* DowngradeIPIdentifiedWarnings="yes" *)
  module design_1_xxv_ethernet_0_0_cdc_sync (
   input clk,
   input signal_in,
   output wire signal_out
  );
                               wire sig_in_cdc_from ;
      (* ASYNC_REG = "TRUE" *) reg  s_out_d2_cdc_to;
      (* ASYNC_REG = "TRUE" *) reg  s_out_d3;
      (* max_fanout = 500 *)   reg  s_out_d4;
      
// synthesis translate_off
      
      initial s_out_d2_cdc_to = 1'b0;
      initial s_out_d3        = 1'b0;
      initial s_out_d4        = 1'b0;
      
// synthesis translate_on   
   
      assign sig_in_cdc_from = signal_in;
      assign signal_out      = s_out_d4;
      
      always @(posedge clk) 
      begin
        s_out_d4         <= s_out_d3;
        s_out_d3         <= s_out_d2_cdc_to;
        s_out_d2_cdc_to  <= sig_in_cdc_from;
      end
  
  endmodule



  (* DowngradeIPIdentifiedWarnings="yes" *)
  module design_1_xxv_ethernet_0_0_multibit_cdc_sync (
   input clk,
   input [3:0] signal_in,
   output wire [3:0] signal_out
  );
                               wire [3:0] sig_in_cdc_from ;
      (* ASYNC_REG = "TRUE" *) reg [3:0] s_out_d2_cdc_to;
      (* ASYNC_REG = "TRUE" *) reg [3:0] s_out_d3;
                               reg [3:0] s_out_d4;
      
// synthesis translate_off
      
      initial s_out_d2_cdc_to = 4'b0;
      initial s_out_d3        = 4'b0;
      initial s_out_d4        = 4'b0;
      
// synthesis translate_on   
   
      assign sig_in_cdc_from = signal_in;
      assign signal_out      = s_out_d4;
      
      always @(posedge clk) 
      begin
        s_out_d4         <= s_out_d3;
        s_out_d3         <= s_out_d2_cdc_to;
        s_out_d2_cdc_to  <= sig_in_cdc_from;
      end
  
  endmodule



(* DowngradeIPIdentifiedWarnings="yes" *)
module design_1_xxv_ethernet_0_0_gt_pipeline
#(
 parameter WIDTH  = 1
)
(
 input  clk,
 input  [WIDTH-1:0] data_in,
 output wire [WIDTH-1:0]  data_out
);
    
    reg  [WIDTH-1:0] data_out_1d;
    reg  [WIDTH-1:0] data_out_2d;
    
    assign data_out      = data_out_2d;
    
    always @(posedge clk) 
    begin
        data_out_2d      <= data_out_1d;
        data_out_1d      <= data_in;
    end

endmodule


