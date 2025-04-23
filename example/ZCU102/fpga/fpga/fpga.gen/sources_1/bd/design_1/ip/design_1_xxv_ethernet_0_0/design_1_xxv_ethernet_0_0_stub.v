// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.1 (lin64) Build 5076996 Wed May 22 18:36:09 MDT 2024
// Date        : Tue Apr 22 14:24:44 2025
// Host        : hyperk1.i3m.upv.es running 64-bit Ubuntu 22.04.4 LTS
// Command     : write_verilog -force -mode synth_stub
//               /home/juanatco/github/Mercury_XU1_PE3_Reference_Design-master/reference_design/ZCU102/verilog-ethernet/example/ZCU102/fpga/fpga/fpga.gen/sources_1/bd/design_1/ip/design_1_xxv_ethernet_0_0/design_1_xxv_ethernet_0_0_stub.v
// Design      : design_1_xxv_ethernet_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xczu9eg-ffvc900-1-e
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "xxv_ethernet_v4_1_10,Vivado 2024.1" *)
module design_1_xxv_ethernet_0_0(gt_rxp_in_0, gt_rxn_in_0, gt_txp_out_0, 
  gt_txn_out_0, gt_rxp_in_1, gt_rxn_in_1, gt_txp_out_1, gt_txn_out_1, gt_rxp_in_2, gt_rxn_in_2, 
  gt_txp_out_2, gt_txn_out_2, gt_rxp_in_3, gt_rxn_in_3, gt_txp_out_3, gt_txn_out_3, 
  tx_clk_out_0, rx_core_clk_0, rx_clk_out_0, s_axi_aclk_0, s_axi_aresetn_0, s_axi_awaddr_0, 
  s_axi_awvalid_0, s_axi_awready_0, s_axi_wdata_0, s_axi_wstrb_0, s_axi_wvalid_0, 
  s_axi_wready_0, s_axi_bresp_0, s_axi_bvalid_0, s_axi_bready_0, s_axi_araddr_0, 
  s_axi_arvalid_0, s_axi_arready_0, s_axi_rdata_0, s_axi_rresp_0, s_axi_rvalid_0, 
  s_axi_rready_0, pm_tick_0, rx_reset_0, user_rx_reset_0, rxrecclkout_0, rx_axis_tvalid_0, 
  rx_axis_tdata_0, rx_axis_tlast_0, rx_axis_tkeep_0, rx_axis_tuser_0, rx_preambleout_0, 
  stat_rx_block_lock_0, stat_rx_framing_err_valid_0, stat_rx_framing_err_0, 
  stat_rx_hi_ber_0, stat_rx_valid_ctrl_code_0, stat_rx_bad_code_0, 
  stat_rx_total_packets_0, stat_rx_total_good_packets_0, stat_rx_total_bytes_0, 
  stat_rx_total_good_bytes_0, stat_rx_packet_small_0, stat_rx_jabber_0, 
  stat_rx_packet_large_0, stat_rx_oversize_0, stat_rx_undersize_0, stat_rx_toolong_0, 
  stat_rx_fragment_0, stat_rx_packet_64_bytes_0, stat_rx_packet_65_127_bytes_0, 
  stat_rx_packet_128_255_bytes_0, stat_rx_packet_256_511_bytes_0, 
  stat_rx_packet_512_1023_bytes_0, stat_rx_packet_1024_1518_bytes_0, 
  stat_rx_packet_1519_1522_bytes_0, stat_rx_packet_1523_1548_bytes_0, 
  stat_rx_bad_fcs_0, stat_rx_packet_bad_fcs_0, stat_rx_stomped_fcs_0, 
  stat_rx_packet_1549_2047_bytes_0, stat_rx_packet_2048_4095_bytes_0, 
  stat_rx_packet_4096_8191_bytes_0, stat_rx_packet_8192_9215_bytes_0, 
  stat_rx_unicast_0, stat_rx_multicast_0, stat_rx_broadcast_0, stat_rx_vlan_0, 
  stat_rx_inrangeerr_0, stat_rx_bad_preamble_0, stat_rx_bad_sfd_0, 
  stat_rx_got_signal_os_0, stat_rx_test_pattern_mismatch_0, stat_rx_truncated_0, 
  stat_rx_local_fault_0, stat_rx_remote_fault_0, stat_rx_internal_local_fault_0, 
  stat_rx_received_local_fault_0, stat_rx_status_0, tx_reset_0, user_tx_reset_0, 
  tx_axis_tready_0, tx_axis_tvalid_0, tx_axis_tdata_0, tx_axis_tlast_0, tx_axis_tkeep_0, 
  tx_axis_tuser_0, tx_unfout_0, tx_preamblein_0, ctl_tx_send_lfi_0, ctl_tx_send_rfi_0, 
  ctl_tx_send_idle_0, stat_tx_total_packets_0, stat_tx_total_bytes_0, 
  stat_tx_total_good_packets_0, stat_tx_total_good_bytes_0, stat_tx_packet_64_bytes_0, 
  stat_tx_packet_65_127_bytes_0, stat_tx_packet_128_255_bytes_0, 
  stat_tx_packet_256_511_bytes_0, stat_tx_packet_512_1023_bytes_0, 
  stat_tx_packet_1024_1518_bytes_0, stat_tx_packet_1519_1522_bytes_0, 
  stat_tx_packet_1523_1548_bytes_0, stat_tx_packet_small_0, stat_tx_packet_large_0, 
  stat_tx_packet_1549_2047_bytes_0, stat_tx_packet_2048_4095_bytes_0, 
  stat_tx_packet_4096_8191_bytes_0, stat_tx_packet_8192_9215_bytes_0, 
  stat_tx_unicast_0, stat_tx_multicast_0, stat_tx_broadcast_0, stat_tx_vlan_0, 
  stat_tx_bad_fcs_0, stat_tx_frame_error_0, stat_tx_local_fault_0, user_reg0_0, 
  gtwiz_reset_tx_datapath_0, gtwiz_reset_rx_datapath_0, gtpowergood_out_0, 
  txoutclksel_in_0, rxoutclksel_in_0, tx_clk_out_1, rx_core_clk_1, rx_clk_out_1, 
  s_axi_aclk_1, s_axi_aresetn_1, s_axi_awaddr_1, s_axi_awvalid_1, s_axi_awready_1, 
  s_axi_wdata_1, s_axi_wstrb_1, s_axi_wvalid_1, s_axi_wready_1, s_axi_bresp_1, 
  s_axi_bvalid_1, s_axi_bready_1, s_axi_araddr_1, s_axi_arvalid_1, s_axi_arready_1, 
  s_axi_rdata_1, s_axi_rresp_1, s_axi_rvalid_1, s_axi_rready_1, pm_tick_1, rx_reset_1, 
  user_rx_reset_1, rxrecclkout_1, rx_axis_tvalid_1, rx_axis_tdata_1, rx_axis_tlast_1, 
  rx_axis_tkeep_1, rx_axis_tuser_1, rx_preambleout_1, stat_rx_block_lock_1, 
  stat_rx_framing_err_valid_1, stat_rx_framing_err_1, stat_rx_hi_ber_1, 
  stat_rx_valid_ctrl_code_1, stat_rx_bad_code_1, stat_rx_total_packets_1, 
  stat_rx_total_good_packets_1, stat_rx_total_bytes_1, stat_rx_total_good_bytes_1, 
  stat_rx_packet_small_1, stat_rx_jabber_1, stat_rx_packet_large_1, stat_rx_oversize_1, 
  stat_rx_undersize_1, stat_rx_toolong_1, stat_rx_fragment_1, stat_rx_packet_64_bytes_1, 
  stat_rx_packet_65_127_bytes_1, stat_rx_packet_128_255_bytes_1, 
  stat_rx_packet_256_511_bytes_1, stat_rx_packet_512_1023_bytes_1, 
  stat_rx_packet_1024_1518_bytes_1, stat_rx_packet_1519_1522_bytes_1, 
  stat_rx_packet_1523_1548_bytes_1, stat_rx_bad_fcs_1, stat_rx_packet_bad_fcs_1, 
  stat_rx_stomped_fcs_1, stat_rx_packet_1549_2047_bytes_1, 
  stat_rx_packet_2048_4095_bytes_1, stat_rx_packet_4096_8191_bytes_1, 
  stat_rx_packet_8192_9215_bytes_1, stat_rx_unicast_1, stat_rx_multicast_1, 
  stat_rx_broadcast_1, stat_rx_vlan_1, stat_rx_inrangeerr_1, stat_rx_bad_preamble_1, 
  stat_rx_bad_sfd_1, stat_rx_got_signal_os_1, stat_rx_test_pattern_mismatch_1, 
  stat_rx_truncated_1, stat_rx_local_fault_1, stat_rx_remote_fault_1, 
  stat_rx_internal_local_fault_1, stat_rx_received_local_fault_1, stat_rx_status_1, 
  tx_reset_1, user_tx_reset_1, tx_axis_tready_1, tx_axis_tvalid_1, tx_axis_tdata_1, 
  tx_axis_tlast_1, tx_axis_tkeep_1, tx_axis_tuser_1, tx_unfout_1, tx_preamblein_1, 
  ctl_tx_send_lfi_1, ctl_tx_send_rfi_1, ctl_tx_send_idle_1, stat_tx_total_packets_1, 
  stat_tx_total_bytes_1, stat_tx_total_good_packets_1, stat_tx_total_good_bytes_1, 
  stat_tx_packet_64_bytes_1, stat_tx_packet_65_127_bytes_1, 
  stat_tx_packet_128_255_bytes_1, stat_tx_packet_256_511_bytes_1, 
  stat_tx_packet_512_1023_bytes_1, stat_tx_packet_1024_1518_bytes_1, 
  stat_tx_packet_1519_1522_bytes_1, stat_tx_packet_1523_1548_bytes_1, 
  stat_tx_packet_small_1, stat_tx_packet_large_1, stat_tx_packet_1549_2047_bytes_1, 
  stat_tx_packet_2048_4095_bytes_1, stat_tx_packet_4096_8191_bytes_1, 
  stat_tx_packet_8192_9215_bytes_1, stat_tx_unicast_1, stat_tx_multicast_1, 
  stat_tx_broadcast_1, stat_tx_vlan_1, stat_tx_bad_fcs_1, stat_tx_frame_error_1, 
  stat_tx_local_fault_1, user_reg0_1, gtwiz_reset_tx_datapath_1, 
  gtwiz_reset_rx_datapath_1, gtpowergood_out_1, txoutclksel_in_1, rxoutclksel_in_1, 
  tx_clk_out_2, rx_core_clk_2, rx_clk_out_2, s_axi_aclk_2, s_axi_aresetn_2, s_axi_awaddr_2, 
  s_axi_awvalid_2, s_axi_awready_2, s_axi_wdata_2, s_axi_wstrb_2, s_axi_wvalid_2, 
  s_axi_wready_2, s_axi_bresp_2, s_axi_bvalid_2, s_axi_bready_2, s_axi_araddr_2, 
  s_axi_arvalid_2, s_axi_arready_2, s_axi_rdata_2, s_axi_rresp_2, s_axi_rvalid_2, 
  s_axi_rready_2, pm_tick_2, rx_reset_2, user_rx_reset_2, rxrecclkout_2, rx_axis_tvalid_2, 
  rx_axis_tdata_2, rx_axis_tlast_2, rx_axis_tkeep_2, rx_axis_tuser_2, rx_preambleout_2, 
  stat_rx_block_lock_2, stat_rx_framing_err_valid_2, stat_rx_framing_err_2, 
  stat_rx_hi_ber_2, stat_rx_valid_ctrl_code_2, stat_rx_bad_code_2, 
  stat_rx_total_packets_2, stat_rx_total_good_packets_2, stat_rx_total_bytes_2, 
  stat_rx_total_good_bytes_2, stat_rx_packet_small_2, stat_rx_jabber_2, 
  stat_rx_packet_large_2, stat_rx_oversize_2, stat_rx_undersize_2, stat_rx_toolong_2, 
  stat_rx_fragment_2, stat_rx_packet_64_bytes_2, stat_rx_packet_65_127_bytes_2, 
  stat_rx_packet_128_255_bytes_2, stat_rx_packet_256_511_bytes_2, 
  stat_rx_packet_512_1023_bytes_2, stat_rx_packet_1024_1518_bytes_2, 
  stat_rx_packet_1519_1522_bytes_2, stat_rx_packet_1523_1548_bytes_2, 
  stat_rx_bad_fcs_2, stat_rx_packet_bad_fcs_2, stat_rx_stomped_fcs_2, 
  stat_rx_packet_1549_2047_bytes_2, stat_rx_packet_2048_4095_bytes_2, 
  stat_rx_packet_4096_8191_bytes_2, stat_rx_packet_8192_9215_bytes_2, 
  stat_rx_unicast_2, stat_rx_multicast_2, stat_rx_broadcast_2, stat_rx_vlan_2, 
  stat_rx_inrangeerr_2, stat_rx_bad_preamble_2, stat_rx_bad_sfd_2, 
  stat_rx_got_signal_os_2, stat_rx_test_pattern_mismatch_2, stat_rx_truncated_2, 
  stat_rx_local_fault_2, stat_rx_remote_fault_2, stat_rx_internal_local_fault_2, 
  stat_rx_received_local_fault_2, stat_rx_status_2, tx_reset_2, user_tx_reset_2, 
  tx_axis_tready_2, tx_axis_tvalid_2, tx_axis_tdata_2, tx_axis_tlast_2, tx_axis_tkeep_2, 
  tx_axis_tuser_2, tx_unfout_2, tx_preamblein_2, ctl_tx_send_lfi_2, ctl_tx_send_rfi_2, 
  ctl_tx_send_idle_2, stat_tx_total_packets_2, stat_tx_total_bytes_2, 
  stat_tx_total_good_packets_2, stat_tx_total_good_bytes_2, stat_tx_packet_64_bytes_2, 
  stat_tx_packet_65_127_bytes_2, stat_tx_packet_128_255_bytes_2, 
  stat_tx_packet_256_511_bytes_2, stat_tx_packet_512_1023_bytes_2, 
  stat_tx_packet_1024_1518_bytes_2, stat_tx_packet_1519_1522_bytes_2, 
  stat_tx_packet_1523_1548_bytes_2, stat_tx_packet_small_2, stat_tx_packet_large_2, 
  stat_tx_packet_1549_2047_bytes_2, stat_tx_packet_2048_4095_bytes_2, 
  stat_tx_packet_4096_8191_bytes_2, stat_tx_packet_8192_9215_bytes_2, 
  stat_tx_unicast_2, stat_tx_multicast_2, stat_tx_broadcast_2, stat_tx_vlan_2, 
  stat_tx_bad_fcs_2, stat_tx_frame_error_2, stat_tx_local_fault_2, user_reg0_2, 
  gtwiz_reset_tx_datapath_2, gtwiz_reset_rx_datapath_2, gtpowergood_out_2, 
  txoutclksel_in_2, rxoutclksel_in_2, tx_clk_out_3, rx_core_clk_3, rx_clk_out_3, 
  s_axi_aclk_3, s_axi_aresetn_3, s_axi_awaddr_3, s_axi_awvalid_3, s_axi_awready_3, 
  s_axi_wdata_3, s_axi_wstrb_3, s_axi_wvalid_3, s_axi_wready_3, s_axi_bresp_3, 
  s_axi_bvalid_3, s_axi_bready_3, s_axi_araddr_3, s_axi_arvalid_3, s_axi_arready_3, 
  s_axi_rdata_3, s_axi_rresp_3, s_axi_rvalid_3, s_axi_rready_3, pm_tick_3, rx_reset_3, 
  user_rx_reset_3, rxrecclkout_3, rx_axis_tvalid_3, rx_axis_tdata_3, rx_axis_tlast_3, 
  rx_axis_tkeep_3, rx_axis_tuser_3, rx_preambleout_3, stat_rx_block_lock_3, 
  stat_rx_framing_err_valid_3, stat_rx_framing_err_3, stat_rx_hi_ber_3, 
  stat_rx_valid_ctrl_code_3, stat_rx_bad_code_3, stat_rx_total_packets_3, 
  stat_rx_total_good_packets_3, stat_rx_total_bytes_3, stat_rx_total_good_bytes_3, 
  stat_rx_packet_small_3, stat_rx_jabber_3, stat_rx_packet_large_3, stat_rx_oversize_3, 
  stat_rx_undersize_3, stat_rx_toolong_3, stat_rx_fragment_3, stat_rx_packet_64_bytes_3, 
  stat_rx_packet_65_127_bytes_3, stat_rx_packet_128_255_bytes_3, 
  stat_rx_packet_256_511_bytes_3, stat_rx_packet_512_1023_bytes_3, 
  stat_rx_packet_1024_1518_bytes_3, stat_rx_packet_1519_1522_bytes_3, 
  stat_rx_packet_1523_1548_bytes_3, stat_rx_bad_fcs_3, stat_rx_packet_bad_fcs_3, 
  stat_rx_stomped_fcs_3, stat_rx_packet_1549_2047_bytes_3, 
  stat_rx_packet_2048_4095_bytes_3, stat_rx_packet_4096_8191_bytes_3, 
  stat_rx_packet_8192_9215_bytes_3, stat_rx_unicast_3, stat_rx_multicast_3, 
  stat_rx_broadcast_3, stat_rx_vlan_3, stat_rx_inrangeerr_3, stat_rx_bad_preamble_3, 
  stat_rx_bad_sfd_3, stat_rx_got_signal_os_3, stat_rx_test_pattern_mismatch_3, 
  stat_rx_truncated_3, stat_rx_local_fault_3, stat_rx_remote_fault_3, 
  stat_rx_internal_local_fault_3, stat_rx_received_local_fault_3, stat_rx_status_3, 
  tx_reset_3, user_tx_reset_3, tx_axis_tready_3, tx_axis_tvalid_3, tx_axis_tdata_3, 
  tx_axis_tlast_3, tx_axis_tkeep_3, tx_axis_tuser_3, tx_unfout_3, tx_preamblein_3, 
  ctl_tx_send_lfi_3, ctl_tx_send_rfi_3, ctl_tx_send_idle_3, stat_tx_total_packets_3, 
  stat_tx_total_bytes_3, stat_tx_total_good_packets_3, stat_tx_total_good_bytes_3, 
  stat_tx_packet_64_bytes_3, stat_tx_packet_65_127_bytes_3, 
  stat_tx_packet_128_255_bytes_3, stat_tx_packet_256_511_bytes_3, 
  stat_tx_packet_512_1023_bytes_3, stat_tx_packet_1024_1518_bytes_3, 
  stat_tx_packet_1519_1522_bytes_3, stat_tx_packet_1523_1548_bytes_3, 
  stat_tx_packet_small_3, stat_tx_packet_large_3, stat_tx_packet_1549_2047_bytes_3, 
  stat_tx_packet_2048_4095_bytes_3, stat_tx_packet_4096_8191_bytes_3, 
  stat_tx_packet_8192_9215_bytes_3, stat_tx_unicast_3, stat_tx_multicast_3, 
  stat_tx_broadcast_3, stat_tx_vlan_3, stat_tx_bad_fcs_3, stat_tx_frame_error_3, 
  stat_tx_local_fault_3, user_reg0_3, gtwiz_reset_tx_datapath_3, 
  gtwiz_reset_rx_datapath_3, gtpowergood_out_3, txoutclksel_in_3, rxoutclksel_in_3, 
  gt_refclk_p, gt_refclk_n, gt_refclk_out, qpllreset_in_0, sys_reset, dclk)
/* synthesis syn_black_box black_box_pad_pin="gt_rxp_in_0,gt_rxn_in_0,gt_txp_out_0,gt_txn_out_0,gt_rxp_in_1,gt_rxn_in_1,gt_txp_out_1,gt_txn_out_1,gt_rxp_in_2,gt_rxn_in_2,gt_txp_out_2,gt_txn_out_2,gt_rxp_in_3,gt_rxn_in_3,gt_txp_out_3,gt_txn_out_3,s_axi_aresetn_0,s_axi_awaddr_0[31:0],s_axi_awvalid_0,s_axi_awready_0,s_axi_wdata_0[31:0],s_axi_wstrb_0[3:0],s_axi_wvalid_0,s_axi_wready_0,s_axi_bresp_0[1:0],s_axi_bvalid_0,s_axi_bready_0,s_axi_araddr_0[31:0],s_axi_arvalid_0,s_axi_arready_0,s_axi_rdata_0[31:0],s_axi_rresp_0[1:0],s_axi_rvalid_0,s_axi_rready_0,pm_tick_0,rx_reset_0,user_rx_reset_0,rxrecclkout_0,rx_axis_tvalid_0,rx_axis_tdata_0[63:0],rx_axis_tlast_0,rx_axis_tkeep_0[7:0],rx_axis_tuser_0,rx_preambleout_0[55:0],stat_rx_block_lock_0,stat_rx_framing_err_valid_0,stat_rx_framing_err_0,stat_rx_hi_ber_0,stat_rx_valid_ctrl_code_0,stat_rx_bad_code_0,stat_rx_total_packets_0[1:0],stat_rx_total_good_packets_0,stat_rx_total_bytes_0[3:0],stat_rx_total_good_bytes_0[13:0],stat_rx_packet_small_0,stat_rx_jabber_0,stat_rx_packet_large_0,stat_rx_oversize_0,stat_rx_undersize_0,stat_rx_toolong_0,stat_rx_fragment_0,stat_rx_packet_64_bytes_0,stat_rx_packet_65_127_bytes_0,stat_rx_packet_128_255_bytes_0,stat_rx_packet_256_511_bytes_0,stat_rx_packet_512_1023_bytes_0,stat_rx_packet_1024_1518_bytes_0,stat_rx_packet_1519_1522_bytes_0,stat_rx_packet_1523_1548_bytes_0,stat_rx_bad_fcs_0[1:0],stat_rx_packet_bad_fcs_0,stat_rx_stomped_fcs_0[1:0],stat_rx_packet_1549_2047_bytes_0,stat_rx_packet_2048_4095_bytes_0,stat_rx_packet_4096_8191_bytes_0,stat_rx_packet_8192_9215_bytes_0,stat_rx_unicast_0,stat_rx_multicast_0,stat_rx_broadcast_0,stat_rx_vlan_0,stat_rx_inrangeerr_0,stat_rx_bad_preamble_0,stat_rx_bad_sfd_0,stat_rx_got_signal_os_0,stat_rx_test_pattern_mismatch_0,stat_rx_truncated_0,stat_rx_local_fault_0,stat_rx_remote_fault_0,stat_rx_internal_local_fault_0,stat_rx_received_local_fault_0,stat_rx_status_0,tx_reset_0,user_tx_reset_0,tx_axis_tready_0,tx_axis_tvalid_0,tx_axis_tdata_0[63:0],tx_axis_tlast_0,tx_axis_tkeep_0[7:0],tx_axis_tuser_0,tx_unfout_0,tx_preamblein_0[55:0],ctl_tx_send_lfi_0,ctl_tx_send_rfi_0,ctl_tx_send_idle_0,stat_tx_total_packets_0,stat_tx_total_bytes_0[3:0],stat_tx_total_good_packets_0,stat_tx_total_good_bytes_0[13:0],stat_tx_packet_64_bytes_0,stat_tx_packet_65_127_bytes_0,stat_tx_packet_128_255_bytes_0,stat_tx_packet_256_511_bytes_0,stat_tx_packet_512_1023_bytes_0,stat_tx_packet_1024_1518_bytes_0,stat_tx_packet_1519_1522_bytes_0,stat_tx_packet_1523_1548_bytes_0,stat_tx_packet_small_0,stat_tx_packet_large_0,stat_tx_packet_1549_2047_bytes_0,stat_tx_packet_2048_4095_bytes_0,stat_tx_packet_4096_8191_bytes_0,stat_tx_packet_8192_9215_bytes_0,stat_tx_unicast_0,stat_tx_multicast_0,stat_tx_broadcast_0,stat_tx_vlan_0,stat_tx_bad_fcs_0,stat_tx_frame_error_0,stat_tx_local_fault_0,user_reg0_0[31:0],gtwiz_reset_tx_datapath_0,gtwiz_reset_rx_datapath_0,gtpowergood_out_0,txoutclksel_in_0[2:0],rxoutclksel_in_0[2:0],s_axi_aresetn_1,s_axi_awaddr_1[31:0],s_axi_awvalid_1,s_axi_awready_1,s_axi_wdata_1[31:0],s_axi_wstrb_1[3:0],s_axi_wvalid_1,s_axi_wready_1,s_axi_bresp_1[1:0],s_axi_bvalid_1,s_axi_bready_1,s_axi_araddr_1[31:0],s_axi_arvalid_1,s_axi_arready_1,s_axi_rdata_1[31:0],s_axi_rresp_1[1:0],s_axi_rvalid_1,s_axi_rready_1,pm_tick_1,rx_reset_1,user_rx_reset_1,rxrecclkout_1,rx_axis_tvalid_1,rx_axis_tdata_1[63:0],rx_axis_tlast_1,rx_axis_tkeep_1[7:0],rx_axis_tuser_1,rx_preambleout_1[55:0],stat_rx_block_lock_1,stat_rx_framing_err_valid_1,stat_rx_framing_err_1,stat_rx_hi_ber_1,stat_rx_valid_ctrl_code_1,stat_rx_bad_code_1,stat_rx_total_packets_1[1:0],stat_rx_total_good_packets_1,stat_rx_total_bytes_1[3:0],stat_rx_total_good_bytes_1[13:0],stat_rx_packet_small_1,stat_rx_jabber_1,stat_rx_packet_large_1,stat_rx_oversize_1,stat_rx_undersize_1,stat_rx_toolong_1,stat_rx_fragment_1,stat_rx_packet_64_bytes_1,stat_rx_packet_65_127_bytes_1,stat_rx_packet_128_255_bytes_1,stat_rx_packet_256_511_bytes_1,stat_rx_packet_512_1023_bytes_1,stat_rx_packet_1024_1518_bytes_1,stat_rx_packet_1519_1522_bytes_1,stat_rx_packet_1523_1548_bytes_1,stat_rx_bad_fcs_1[1:0],stat_rx_packet_bad_fcs_1,stat_rx_stomped_fcs_1[1:0],stat_rx_packet_1549_2047_bytes_1,stat_rx_packet_2048_4095_bytes_1,stat_rx_packet_4096_8191_bytes_1,stat_rx_packet_8192_9215_bytes_1,stat_rx_unicast_1,stat_rx_multicast_1,stat_rx_broadcast_1,stat_rx_vlan_1,stat_rx_inrangeerr_1,stat_rx_bad_preamble_1,stat_rx_bad_sfd_1,stat_rx_got_signal_os_1,stat_rx_test_pattern_mismatch_1,stat_rx_truncated_1,stat_rx_local_fault_1,stat_rx_remote_fault_1,stat_rx_internal_local_fault_1,stat_rx_received_local_fault_1,stat_rx_status_1,tx_reset_1,user_tx_reset_1,tx_axis_tready_1,tx_axis_tvalid_1,tx_axis_tdata_1[63:0],tx_axis_tlast_1,tx_axis_tkeep_1[7:0],tx_axis_tuser_1,tx_unfout_1,tx_preamblein_1[55:0],ctl_tx_send_lfi_1,ctl_tx_send_rfi_1,ctl_tx_send_idle_1,stat_tx_total_packets_1,stat_tx_total_bytes_1[3:0],stat_tx_total_good_packets_1,stat_tx_total_good_bytes_1[13:0],stat_tx_packet_64_bytes_1,stat_tx_packet_65_127_bytes_1,stat_tx_packet_128_255_bytes_1,stat_tx_packet_256_511_bytes_1,stat_tx_packet_512_1023_bytes_1,stat_tx_packet_1024_1518_bytes_1,stat_tx_packet_1519_1522_bytes_1,stat_tx_packet_1523_1548_bytes_1,stat_tx_packet_small_1,stat_tx_packet_large_1,stat_tx_packet_1549_2047_bytes_1,stat_tx_packet_2048_4095_bytes_1,stat_tx_packet_4096_8191_bytes_1,stat_tx_packet_8192_9215_bytes_1,stat_tx_unicast_1,stat_tx_multicast_1,stat_tx_broadcast_1,stat_tx_vlan_1,stat_tx_bad_fcs_1,stat_tx_frame_error_1,stat_tx_local_fault_1,user_reg0_1[31:0],gtwiz_reset_tx_datapath_1,gtwiz_reset_rx_datapath_1,gtpowergood_out_1,txoutclksel_in_1[2:0],rxoutclksel_in_1[2:0],s_axi_aresetn_2,s_axi_awaddr_2[31:0],s_axi_awvalid_2,s_axi_awready_2,s_axi_wdata_2[31:0],s_axi_wstrb_2[3:0],s_axi_wvalid_2,s_axi_wready_2,s_axi_bresp_2[1:0],s_axi_bvalid_2,s_axi_bready_2,s_axi_araddr_2[31:0],s_axi_arvalid_2,s_axi_arready_2,s_axi_rdata_2[31:0],s_axi_rresp_2[1:0],s_axi_rvalid_2,s_axi_rready_2,pm_tick_2,rx_reset_2,user_rx_reset_2,rxrecclkout_2,rx_axis_tvalid_2,rx_axis_tdata_2[63:0],rx_axis_tlast_2,rx_axis_tkeep_2[7:0],rx_axis_tuser_2,rx_preambleout_2[55:0],stat_rx_block_lock_2,stat_rx_framing_err_valid_2,stat_rx_framing_err_2,stat_rx_hi_ber_2,stat_rx_valid_ctrl_code_2,stat_rx_bad_code_2,stat_rx_total_packets_2[1:0],stat_rx_total_good_packets_2,stat_rx_total_bytes_2[3:0],stat_rx_total_good_bytes_2[13:0],stat_rx_packet_small_2,stat_rx_jabber_2,stat_rx_packet_large_2,stat_rx_oversize_2,stat_rx_undersize_2,stat_rx_toolong_2,stat_rx_fragment_2,stat_rx_packet_64_bytes_2,stat_rx_packet_65_127_bytes_2,stat_rx_packet_128_255_bytes_2,stat_rx_packet_256_511_bytes_2,stat_rx_packet_512_1023_bytes_2,stat_rx_packet_1024_1518_bytes_2,stat_rx_packet_1519_1522_bytes_2,stat_rx_packet_1523_1548_bytes_2,stat_rx_bad_fcs_2[1:0],stat_rx_packet_bad_fcs_2,stat_rx_stomped_fcs_2[1:0],stat_rx_packet_1549_2047_bytes_2,stat_rx_packet_2048_4095_bytes_2,stat_rx_packet_4096_8191_bytes_2,stat_rx_packet_8192_9215_bytes_2,stat_rx_unicast_2,stat_rx_multicast_2,stat_rx_broadcast_2,stat_rx_vlan_2,stat_rx_inrangeerr_2,stat_rx_bad_preamble_2,stat_rx_bad_sfd_2,stat_rx_got_signal_os_2,stat_rx_test_pattern_mismatch_2,stat_rx_truncated_2,stat_rx_local_fault_2,stat_rx_remote_fault_2,stat_rx_internal_local_fault_2,stat_rx_received_local_fault_2,stat_rx_status_2,tx_reset_2,user_tx_reset_2,tx_axis_tready_2,tx_axis_tvalid_2,tx_axis_tdata_2[63:0],tx_axis_tlast_2,tx_axis_tkeep_2[7:0],tx_axis_tuser_2,tx_unfout_2,tx_preamblein_2[55:0],ctl_tx_send_lfi_2,ctl_tx_send_rfi_2,ctl_tx_send_idle_2,stat_tx_total_packets_2,stat_tx_total_bytes_2[3:0],stat_tx_total_good_packets_2,stat_tx_total_good_bytes_2[13:0],stat_tx_packet_64_bytes_2,stat_tx_packet_65_127_bytes_2,stat_tx_packet_128_255_bytes_2,stat_tx_packet_256_511_bytes_2,stat_tx_packet_512_1023_bytes_2,stat_tx_packet_1024_1518_bytes_2,stat_tx_packet_1519_1522_bytes_2,stat_tx_packet_1523_1548_bytes_2,stat_tx_packet_small_2,stat_tx_packet_large_2,stat_tx_packet_1549_2047_bytes_2,stat_tx_packet_2048_4095_bytes_2,stat_tx_packet_4096_8191_bytes_2,stat_tx_packet_8192_9215_bytes_2,stat_tx_unicast_2,stat_tx_multicast_2,stat_tx_broadcast_2,stat_tx_vlan_2,stat_tx_bad_fcs_2,stat_tx_frame_error_2,stat_tx_local_fault_2,user_reg0_2[31:0],gtwiz_reset_tx_datapath_2,gtwiz_reset_rx_datapath_2,gtpowergood_out_2,txoutclksel_in_2[2:0],rxoutclksel_in_2[2:0],s_axi_aresetn_3,s_axi_awaddr_3[31:0],s_axi_awvalid_3,s_axi_awready_3,s_axi_wdata_3[31:0],s_axi_wstrb_3[3:0],s_axi_wvalid_3,s_axi_wready_3,s_axi_bresp_3[1:0],s_axi_bvalid_3,s_axi_bready_3,s_axi_araddr_3[31:0],s_axi_arvalid_3,s_axi_arready_3,s_axi_rdata_3[31:0],s_axi_rresp_3[1:0],s_axi_rvalid_3,s_axi_rready_3,pm_tick_3,rx_reset_3,user_rx_reset_3,rxrecclkout_3,rx_axis_tvalid_3,rx_axis_tdata_3[63:0],rx_axis_tlast_3,rx_axis_tkeep_3[7:0],rx_axis_tuser_3,rx_preambleout_3[55:0],stat_rx_block_lock_3,stat_rx_framing_err_valid_3,stat_rx_framing_err_3,stat_rx_hi_ber_3,stat_rx_valid_ctrl_code_3,stat_rx_bad_code_3,stat_rx_total_packets_3[1:0],stat_rx_total_good_packets_3,stat_rx_total_bytes_3[3:0],stat_rx_total_good_bytes_3[13:0],stat_rx_packet_small_3,stat_rx_jabber_3,stat_rx_packet_large_3,stat_rx_oversize_3,stat_rx_undersize_3,stat_rx_toolong_3,stat_rx_fragment_3,stat_rx_packet_64_bytes_3,stat_rx_packet_65_127_bytes_3,stat_rx_packet_128_255_bytes_3,stat_rx_packet_256_511_bytes_3,stat_rx_packet_512_1023_bytes_3,stat_rx_packet_1024_1518_bytes_3,stat_rx_packet_1519_1522_bytes_3,stat_rx_packet_1523_1548_bytes_3,stat_rx_bad_fcs_3[1:0],stat_rx_packet_bad_fcs_3,stat_rx_stomped_fcs_3[1:0],stat_rx_packet_1549_2047_bytes_3,stat_rx_packet_2048_4095_bytes_3,stat_rx_packet_4096_8191_bytes_3,stat_rx_packet_8192_9215_bytes_3,stat_rx_unicast_3,stat_rx_multicast_3,stat_rx_broadcast_3,stat_rx_vlan_3,stat_rx_inrangeerr_3,stat_rx_bad_preamble_3,stat_rx_bad_sfd_3,stat_rx_got_signal_os_3,stat_rx_test_pattern_mismatch_3,stat_rx_truncated_3,stat_rx_local_fault_3,stat_rx_remote_fault_3,stat_rx_internal_local_fault_3,stat_rx_received_local_fault_3,stat_rx_status_3,tx_reset_3,user_tx_reset_3,tx_axis_tready_3,tx_axis_tvalid_3,tx_axis_tdata_3[63:0],tx_axis_tlast_3,tx_axis_tkeep_3[7:0],tx_axis_tuser_3,tx_unfout_3,tx_preamblein_3[55:0],ctl_tx_send_lfi_3,ctl_tx_send_rfi_3,ctl_tx_send_idle_3,stat_tx_total_packets_3,stat_tx_total_bytes_3[3:0],stat_tx_total_good_packets_3,stat_tx_total_good_bytes_3[13:0],stat_tx_packet_64_bytes_3,stat_tx_packet_65_127_bytes_3,stat_tx_packet_128_255_bytes_3,stat_tx_packet_256_511_bytes_3,stat_tx_packet_512_1023_bytes_3,stat_tx_packet_1024_1518_bytes_3,stat_tx_packet_1519_1522_bytes_3,stat_tx_packet_1523_1548_bytes_3,stat_tx_packet_small_3,stat_tx_packet_large_3,stat_tx_packet_1549_2047_bytes_3,stat_tx_packet_2048_4095_bytes_3,stat_tx_packet_4096_8191_bytes_3,stat_tx_packet_8192_9215_bytes_3,stat_tx_unicast_3,stat_tx_multicast_3,stat_tx_broadcast_3,stat_tx_vlan_3,stat_tx_bad_fcs_3,stat_tx_frame_error_3,stat_tx_local_fault_3,user_reg0_3[31:0],gtwiz_reset_tx_datapath_3,gtwiz_reset_rx_datapath_3,gtpowergood_out_3,txoutclksel_in_3[2:0],rxoutclksel_in_3[2:0],gt_refclk_p[0:0],gt_refclk_n[0:0],gt_refclk_out[0:0],qpllreset_in_0,sys_reset" */
/* synthesis syn_force_seq_prim="tx_clk_out_0" */
/* synthesis syn_force_seq_prim="rx_core_clk_0" */
/* synthesis syn_force_seq_prim="rx_clk_out_0" */
/* synthesis syn_force_seq_prim="s_axi_aclk_0" */
/* synthesis syn_force_seq_prim="tx_clk_out_1" */
/* synthesis syn_force_seq_prim="rx_core_clk_1" */
/* synthesis syn_force_seq_prim="rx_clk_out_1" */
/* synthesis syn_force_seq_prim="s_axi_aclk_1" */
/* synthesis syn_force_seq_prim="tx_clk_out_2" */
/* synthesis syn_force_seq_prim="rx_core_clk_2" */
/* synthesis syn_force_seq_prim="rx_clk_out_2" */
/* synthesis syn_force_seq_prim="s_axi_aclk_2" */
/* synthesis syn_force_seq_prim="tx_clk_out_3" */
/* synthesis syn_force_seq_prim="rx_core_clk_3" */
/* synthesis syn_force_seq_prim="rx_clk_out_3" */
/* synthesis syn_force_seq_prim="s_axi_aclk_3" */
/* synthesis syn_force_seq_prim="dclk" */;
  input gt_rxp_in_0;
  input gt_rxn_in_0;
  output gt_txp_out_0;
  output gt_txn_out_0;
  input gt_rxp_in_1;
  input gt_rxn_in_1;
  output gt_txp_out_1;
  output gt_txn_out_1;
  input gt_rxp_in_2;
  input gt_rxn_in_2;
  output gt_txp_out_2;
  output gt_txn_out_2;
  input gt_rxp_in_3;
  input gt_rxn_in_3;
  output gt_txp_out_3;
  output gt_txn_out_3;
  output tx_clk_out_0 /* synthesis syn_isclock = 1 */;
  input rx_core_clk_0 /* synthesis syn_isclock = 1 */;
  output rx_clk_out_0 /* synthesis syn_isclock = 1 */;
  input s_axi_aclk_0 /* synthesis syn_isclock = 1 */;
  input s_axi_aresetn_0;
  input [31:0]s_axi_awaddr_0;
  input s_axi_awvalid_0;
  output s_axi_awready_0;
  input [31:0]s_axi_wdata_0;
  input [3:0]s_axi_wstrb_0;
  input s_axi_wvalid_0;
  output s_axi_wready_0;
  output [1:0]s_axi_bresp_0;
  output s_axi_bvalid_0;
  input s_axi_bready_0;
  input [31:0]s_axi_araddr_0;
  input s_axi_arvalid_0;
  output s_axi_arready_0;
  output [31:0]s_axi_rdata_0;
  output [1:0]s_axi_rresp_0;
  output s_axi_rvalid_0;
  input s_axi_rready_0;
  input pm_tick_0;
  input rx_reset_0;
  output user_rx_reset_0;
  output rxrecclkout_0;
  output rx_axis_tvalid_0;
  output [63:0]rx_axis_tdata_0;
  output rx_axis_tlast_0;
  output [7:0]rx_axis_tkeep_0;
  output rx_axis_tuser_0;
  output [55:0]rx_preambleout_0;
  output stat_rx_block_lock_0;
  output stat_rx_framing_err_valid_0;
  output stat_rx_framing_err_0;
  output stat_rx_hi_ber_0;
  output stat_rx_valid_ctrl_code_0;
  output stat_rx_bad_code_0;
  output [1:0]stat_rx_total_packets_0;
  output stat_rx_total_good_packets_0;
  output [3:0]stat_rx_total_bytes_0;
  output [13:0]stat_rx_total_good_bytes_0;
  output stat_rx_packet_small_0;
  output stat_rx_jabber_0;
  output stat_rx_packet_large_0;
  output stat_rx_oversize_0;
  output stat_rx_undersize_0;
  output stat_rx_toolong_0;
  output stat_rx_fragment_0;
  output stat_rx_packet_64_bytes_0;
  output stat_rx_packet_65_127_bytes_0;
  output stat_rx_packet_128_255_bytes_0;
  output stat_rx_packet_256_511_bytes_0;
  output stat_rx_packet_512_1023_bytes_0;
  output stat_rx_packet_1024_1518_bytes_0;
  output stat_rx_packet_1519_1522_bytes_0;
  output stat_rx_packet_1523_1548_bytes_0;
  output [1:0]stat_rx_bad_fcs_0;
  output stat_rx_packet_bad_fcs_0;
  output [1:0]stat_rx_stomped_fcs_0;
  output stat_rx_packet_1549_2047_bytes_0;
  output stat_rx_packet_2048_4095_bytes_0;
  output stat_rx_packet_4096_8191_bytes_0;
  output stat_rx_packet_8192_9215_bytes_0;
  output stat_rx_unicast_0;
  output stat_rx_multicast_0;
  output stat_rx_broadcast_0;
  output stat_rx_vlan_0;
  output stat_rx_inrangeerr_0;
  output stat_rx_bad_preamble_0;
  output stat_rx_bad_sfd_0;
  output stat_rx_got_signal_os_0;
  output stat_rx_test_pattern_mismatch_0;
  output stat_rx_truncated_0;
  output stat_rx_local_fault_0;
  output stat_rx_remote_fault_0;
  output stat_rx_internal_local_fault_0;
  output stat_rx_received_local_fault_0;
  output stat_rx_status_0;
  input tx_reset_0;
  output user_tx_reset_0;
  output tx_axis_tready_0;
  input tx_axis_tvalid_0;
  input [63:0]tx_axis_tdata_0;
  input tx_axis_tlast_0;
  input [7:0]tx_axis_tkeep_0;
  input tx_axis_tuser_0;
  output tx_unfout_0;
  input [55:0]tx_preamblein_0;
  input ctl_tx_send_lfi_0;
  input ctl_tx_send_rfi_0;
  input ctl_tx_send_idle_0;
  output stat_tx_total_packets_0;
  output [3:0]stat_tx_total_bytes_0;
  output stat_tx_total_good_packets_0;
  output [13:0]stat_tx_total_good_bytes_0;
  output stat_tx_packet_64_bytes_0;
  output stat_tx_packet_65_127_bytes_0;
  output stat_tx_packet_128_255_bytes_0;
  output stat_tx_packet_256_511_bytes_0;
  output stat_tx_packet_512_1023_bytes_0;
  output stat_tx_packet_1024_1518_bytes_0;
  output stat_tx_packet_1519_1522_bytes_0;
  output stat_tx_packet_1523_1548_bytes_0;
  output stat_tx_packet_small_0;
  output stat_tx_packet_large_0;
  output stat_tx_packet_1549_2047_bytes_0;
  output stat_tx_packet_2048_4095_bytes_0;
  output stat_tx_packet_4096_8191_bytes_0;
  output stat_tx_packet_8192_9215_bytes_0;
  output stat_tx_unicast_0;
  output stat_tx_multicast_0;
  output stat_tx_broadcast_0;
  output stat_tx_vlan_0;
  output stat_tx_bad_fcs_0;
  output stat_tx_frame_error_0;
  output stat_tx_local_fault_0;
  output [31:0]user_reg0_0;
  input gtwiz_reset_tx_datapath_0;
  input gtwiz_reset_rx_datapath_0;
  output gtpowergood_out_0;
  input [2:0]txoutclksel_in_0;
  input [2:0]rxoutclksel_in_0;
  output tx_clk_out_1 /* synthesis syn_isclock = 1 */;
  input rx_core_clk_1 /* synthesis syn_isclock = 1 */;
  output rx_clk_out_1 /* synthesis syn_isclock = 1 */;
  input s_axi_aclk_1 /* synthesis syn_isclock = 1 */;
  input s_axi_aresetn_1;
  input [31:0]s_axi_awaddr_1;
  input s_axi_awvalid_1;
  output s_axi_awready_1;
  input [31:0]s_axi_wdata_1;
  input [3:0]s_axi_wstrb_1;
  input s_axi_wvalid_1;
  output s_axi_wready_1;
  output [1:0]s_axi_bresp_1;
  output s_axi_bvalid_1;
  input s_axi_bready_1;
  input [31:0]s_axi_araddr_1;
  input s_axi_arvalid_1;
  output s_axi_arready_1;
  output [31:0]s_axi_rdata_1;
  output [1:0]s_axi_rresp_1;
  output s_axi_rvalid_1;
  input s_axi_rready_1;
  input pm_tick_1;
  input rx_reset_1;
  output user_rx_reset_1;
  output rxrecclkout_1;
  output rx_axis_tvalid_1;
  output [63:0]rx_axis_tdata_1;
  output rx_axis_tlast_1;
  output [7:0]rx_axis_tkeep_1;
  output rx_axis_tuser_1;
  output [55:0]rx_preambleout_1;
  output stat_rx_block_lock_1;
  output stat_rx_framing_err_valid_1;
  output stat_rx_framing_err_1;
  output stat_rx_hi_ber_1;
  output stat_rx_valid_ctrl_code_1;
  output stat_rx_bad_code_1;
  output [1:0]stat_rx_total_packets_1;
  output stat_rx_total_good_packets_1;
  output [3:0]stat_rx_total_bytes_1;
  output [13:0]stat_rx_total_good_bytes_1;
  output stat_rx_packet_small_1;
  output stat_rx_jabber_1;
  output stat_rx_packet_large_1;
  output stat_rx_oversize_1;
  output stat_rx_undersize_1;
  output stat_rx_toolong_1;
  output stat_rx_fragment_1;
  output stat_rx_packet_64_bytes_1;
  output stat_rx_packet_65_127_bytes_1;
  output stat_rx_packet_128_255_bytes_1;
  output stat_rx_packet_256_511_bytes_1;
  output stat_rx_packet_512_1023_bytes_1;
  output stat_rx_packet_1024_1518_bytes_1;
  output stat_rx_packet_1519_1522_bytes_1;
  output stat_rx_packet_1523_1548_bytes_1;
  output [1:0]stat_rx_bad_fcs_1;
  output stat_rx_packet_bad_fcs_1;
  output [1:0]stat_rx_stomped_fcs_1;
  output stat_rx_packet_1549_2047_bytes_1;
  output stat_rx_packet_2048_4095_bytes_1;
  output stat_rx_packet_4096_8191_bytes_1;
  output stat_rx_packet_8192_9215_bytes_1;
  output stat_rx_unicast_1;
  output stat_rx_multicast_1;
  output stat_rx_broadcast_1;
  output stat_rx_vlan_1;
  output stat_rx_inrangeerr_1;
  output stat_rx_bad_preamble_1;
  output stat_rx_bad_sfd_1;
  output stat_rx_got_signal_os_1;
  output stat_rx_test_pattern_mismatch_1;
  output stat_rx_truncated_1;
  output stat_rx_local_fault_1;
  output stat_rx_remote_fault_1;
  output stat_rx_internal_local_fault_1;
  output stat_rx_received_local_fault_1;
  output stat_rx_status_1;
  input tx_reset_1;
  output user_tx_reset_1;
  output tx_axis_tready_1;
  input tx_axis_tvalid_1;
  input [63:0]tx_axis_tdata_1;
  input tx_axis_tlast_1;
  input [7:0]tx_axis_tkeep_1;
  input tx_axis_tuser_1;
  output tx_unfout_1;
  input [55:0]tx_preamblein_1;
  input ctl_tx_send_lfi_1;
  input ctl_tx_send_rfi_1;
  input ctl_tx_send_idle_1;
  output stat_tx_total_packets_1;
  output [3:0]stat_tx_total_bytes_1;
  output stat_tx_total_good_packets_1;
  output [13:0]stat_tx_total_good_bytes_1;
  output stat_tx_packet_64_bytes_1;
  output stat_tx_packet_65_127_bytes_1;
  output stat_tx_packet_128_255_bytes_1;
  output stat_tx_packet_256_511_bytes_1;
  output stat_tx_packet_512_1023_bytes_1;
  output stat_tx_packet_1024_1518_bytes_1;
  output stat_tx_packet_1519_1522_bytes_1;
  output stat_tx_packet_1523_1548_bytes_1;
  output stat_tx_packet_small_1;
  output stat_tx_packet_large_1;
  output stat_tx_packet_1549_2047_bytes_1;
  output stat_tx_packet_2048_4095_bytes_1;
  output stat_tx_packet_4096_8191_bytes_1;
  output stat_tx_packet_8192_9215_bytes_1;
  output stat_tx_unicast_1;
  output stat_tx_multicast_1;
  output stat_tx_broadcast_1;
  output stat_tx_vlan_1;
  output stat_tx_bad_fcs_1;
  output stat_tx_frame_error_1;
  output stat_tx_local_fault_1;
  output [31:0]user_reg0_1;
  input gtwiz_reset_tx_datapath_1;
  input gtwiz_reset_rx_datapath_1;
  output gtpowergood_out_1;
  input [2:0]txoutclksel_in_1;
  input [2:0]rxoutclksel_in_1;
  output tx_clk_out_2 /* synthesis syn_isclock = 1 */;
  input rx_core_clk_2 /* synthesis syn_isclock = 1 */;
  output rx_clk_out_2 /* synthesis syn_isclock = 1 */;
  input s_axi_aclk_2 /* synthesis syn_isclock = 1 */;
  input s_axi_aresetn_2;
  input [31:0]s_axi_awaddr_2;
  input s_axi_awvalid_2;
  output s_axi_awready_2;
  input [31:0]s_axi_wdata_2;
  input [3:0]s_axi_wstrb_2;
  input s_axi_wvalid_2;
  output s_axi_wready_2;
  output [1:0]s_axi_bresp_2;
  output s_axi_bvalid_2;
  input s_axi_bready_2;
  input [31:0]s_axi_araddr_2;
  input s_axi_arvalid_2;
  output s_axi_arready_2;
  output [31:0]s_axi_rdata_2;
  output [1:0]s_axi_rresp_2;
  output s_axi_rvalid_2;
  input s_axi_rready_2;
  input pm_tick_2;
  input rx_reset_2;
  output user_rx_reset_2;
  output rxrecclkout_2;
  output rx_axis_tvalid_2;
  output [63:0]rx_axis_tdata_2;
  output rx_axis_tlast_2;
  output [7:0]rx_axis_tkeep_2;
  output rx_axis_tuser_2;
  output [55:0]rx_preambleout_2;
  output stat_rx_block_lock_2;
  output stat_rx_framing_err_valid_2;
  output stat_rx_framing_err_2;
  output stat_rx_hi_ber_2;
  output stat_rx_valid_ctrl_code_2;
  output stat_rx_bad_code_2;
  output [1:0]stat_rx_total_packets_2;
  output stat_rx_total_good_packets_2;
  output [3:0]stat_rx_total_bytes_2;
  output [13:0]stat_rx_total_good_bytes_2;
  output stat_rx_packet_small_2;
  output stat_rx_jabber_2;
  output stat_rx_packet_large_2;
  output stat_rx_oversize_2;
  output stat_rx_undersize_2;
  output stat_rx_toolong_2;
  output stat_rx_fragment_2;
  output stat_rx_packet_64_bytes_2;
  output stat_rx_packet_65_127_bytes_2;
  output stat_rx_packet_128_255_bytes_2;
  output stat_rx_packet_256_511_bytes_2;
  output stat_rx_packet_512_1023_bytes_2;
  output stat_rx_packet_1024_1518_bytes_2;
  output stat_rx_packet_1519_1522_bytes_2;
  output stat_rx_packet_1523_1548_bytes_2;
  output [1:0]stat_rx_bad_fcs_2;
  output stat_rx_packet_bad_fcs_2;
  output [1:0]stat_rx_stomped_fcs_2;
  output stat_rx_packet_1549_2047_bytes_2;
  output stat_rx_packet_2048_4095_bytes_2;
  output stat_rx_packet_4096_8191_bytes_2;
  output stat_rx_packet_8192_9215_bytes_2;
  output stat_rx_unicast_2;
  output stat_rx_multicast_2;
  output stat_rx_broadcast_2;
  output stat_rx_vlan_2;
  output stat_rx_inrangeerr_2;
  output stat_rx_bad_preamble_2;
  output stat_rx_bad_sfd_2;
  output stat_rx_got_signal_os_2;
  output stat_rx_test_pattern_mismatch_2;
  output stat_rx_truncated_2;
  output stat_rx_local_fault_2;
  output stat_rx_remote_fault_2;
  output stat_rx_internal_local_fault_2;
  output stat_rx_received_local_fault_2;
  output stat_rx_status_2;
  input tx_reset_2;
  output user_tx_reset_2;
  output tx_axis_tready_2;
  input tx_axis_tvalid_2;
  input [63:0]tx_axis_tdata_2;
  input tx_axis_tlast_2;
  input [7:0]tx_axis_tkeep_2;
  input tx_axis_tuser_2;
  output tx_unfout_2;
  input [55:0]tx_preamblein_2;
  input ctl_tx_send_lfi_2;
  input ctl_tx_send_rfi_2;
  input ctl_tx_send_idle_2;
  output stat_tx_total_packets_2;
  output [3:0]stat_tx_total_bytes_2;
  output stat_tx_total_good_packets_2;
  output [13:0]stat_tx_total_good_bytes_2;
  output stat_tx_packet_64_bytes_2;
  output stat_tx_packet_65_127_bytes_2;
  output stat_tx_packet_128_255_bytes_2;
  output stat_tx_packet_256_511_bytes_2;
  output stat_tx_packet_512_1023_bytes_2;
  output stat_tx_packet_1024_1518_bytes_2;
  output stat_tx_packet_1519_1522_bytes_2;
  output stat_tx_packet_1523_1548_bytes_2;
  output stat_tx_packet_small_2;
  output stat_tx_packet_large_2;
  output stat_tx_packet_1549_2047_bytes_2;
  output stat_tx_packet_2048_4095_bytes_2;
  output stat_tx_packet_4096_8191_bytes_2;
  output stat_tx_packet_8192_9215_bytes_2;
  output stat_tx_unicast_2;
  output stat_tx_multicast_2;
  output stat_tx_broadcast_2;
  output stat_tx_vlan_2;
  output stat_tx_bad_fcs_2;
  output stat_tx_frame_error_2;
  output stat_tx_local_fault_2;
  output [31:0]user_reg0_2;
  input gtwiz_reset_tx_datapath_2;
  input gtwiz_reset_rx_datapath_2;
  output gtpowergood_out_2;
  input [2:0]txoutclksel_in_2;
  input [2:0]rxoutclksel_in_2;
  output tx_clk_out_3 /* synthesis syn_isclock = 1 */;
  input rx_core_clk_3 /* synthesis syn_isclock = 1 */;
  output rx_clk_out_3 /* synthesis syn_isclock = 1 */;
  input s_axi_aclk_3 /* synthesis syn_isclock = 1 */;
  input s_axi_aresetn_3;
  input [31:0]s_axi_awaddr_3;
  input s_axi_awvalid_3;
  output s_axi_awready_3;
  input [31:0]s_axi_wdata_3;
  input [3:0]s_axi_wstrb_3;
  input s_axi_wvalid_3;
  output s_axi_wready_3;
  output [1:0]s_axi_bresp_3;
  output s_axi_bvalid_3;
  input s_axi_bready_3;
  input [31:0]s_axi_araddr_3;
  input s_axi_arvalid_3;
  output s_axi_arready_3;
  output [31:0]s_axi_rdata_3;
  output [1:0]s_axi_rresp_3;
  output s_axi_rvalid_3;
  input s_axi_rready_3;
  input pm_tick_3;
  input rx_reset_3;
  output user_rx_reset_3;
  output rxrecclkout_3;
  output rx_axis_tvalid_3;
  output [63:0]rx_axis_tdata_3;
  output rx_axis_tlast_3;
  output [7:0]rx_axis_tkeep_3;
  output rx_axis_tuser_3;
  output [55:0]rx_preambleout_3;
  output stat_rx_block_lock_3;
  output stat_rx_framing_err_valid_3;
  output stat_rx_framing_err_3;
  output stat_rx_hi_ber_3;
  output stat_rx_valid_ctrl_code_3;
  output stat_rx_bad_code_3;
  output [1:0]stat_rx_total_packets_3;
  output stat_rx_total_good_packets_3;
  output [3:0]stat_rx_total_bytes_3;
  output [13:0]stat_rx_total_good_bytes_3;
  output stat_rx_packet_small_3;
  output stat_rx_jabber_3;
  output stat_rx_packet_large_3;
  output stat_rx_oversize_3;
  output stat_rx_undersize_3;
  output stat_rx_toolong_3;
  output stat_rx_fragment_3;
  output stat_rx_packet_64_bytes_3;
  output stat_rx_packet_65_127_bytes_3;
  output stat_rx_packet_128_255_bytes_3;
  output stat_rx_packet_256_511_bytes_3;
  output stat_rx_packet_512_1023_bytes_3;
  output stat_rx_packet_1024_1518_bytes_3;
  output stat_rx_packet_1519_1522_bytes_3;
  output stat_rx_packet_1523_1548_bytes_3;
  output [1:0]stat_rx_bad_fcs_3;
  output stat_rx_packet_bad_fcs_3;
  output [1:0]stat_rx_stomped_fcs_3;
  output stat_rx_packet_1549_2047_bytes_3;
  output stat_rx_packet_2048_4095_bytes_3;
  output stat_rx_packet_4096_8191_bytes_3;
  output stat_rx_packet_8192_9215_bytes_3;
  output stat_rx_unicast_3;
  output stat_rx_multicast_3;
  output stat_rx_broadcast_3;
  output stat_rx_vlan_3;
  output stat_rx_inrangeerr_3;
  output stat_rx_bad_preamble_3;
  output stat_rx_bad_sfd_3;
  output stat_rx_got_signal_os_3;
  output stat_rx_test_pattern_mismatch_3;
  output stat_rx_truncated_3;
  output stat_rx_local_fault_3;
  output stat_rx_remote_fault_3;
  output stat_rx_internal_local_fault_3;
  output stat_rx_received_local_fault_3;
  output stat_rx_status_3;
  input tx_reset_3;
  output user_tx_reset_3;
  output tx_axis_tready_3;
  input tx_axis_tvalid_3;
  input [63:0]tx_axis_tdata_3;
  input tx_axis_tlast_3;
  input [7:0]tx_axis_tkeep_3;
  input tx_axis_tuser_3;
  output tx_unfout_3;
  input [55:0]tx_preamblein_3;
  input ctl_tx_send_lfi_3;
  input ctl_tx_send_rfi_3;
  input ctl_tx_send_idle_3;
  output stat_tx_total_packets_3;
  output [3:0]stat_tx_total_bytes_3;
  output stat_tx_total_good_packets_3;
  output [13:0]stat_tx_total_good_bytes_3;
  output stat_tx_packet_64_bytes_3;
  output stat_tx_packet_65_127_bytes_3;
  output stat_tx_packet_128_255_bytes_3;
  output stat_tx_packet_256_511_bytes_3;
  output stat_tx_packet_512_1023_bytes_3;
  output stat_tx_packet_1024_1518_bytes_3;
  output stat_tx_packet_1519_1522_bytes_3;
  output stat_tx_packet_1523_1548_bytes_3;
  output stat_tx_packet_small_3;
  output stat_tx_packet_large_3;
  output stat_tx_packet_1549_2047_bytes_3;
  output stat_tx_packet_2048_4095_bytes_3;
  output stat_tx_packet_4096_8191_bytes_3;
  output stat_tx_packet_8192_9215_bytes_3;
  output stat_tx_unicast_3;
  output stat_tx_multicast_3;
  output stat_tx_broadcast_3;
  output stat_tx_vlan_3;
  output stat_tx_bad_fcs_3;
  output stat_tx_frame_error_3;
  output stat_tx_local_fault_3;
  output [31:0]user_reg0_3;
  input gtwiz_reset_tx_datapath_3;
  input gtwiz_reset_rx_datapath_3;
  output gtpowergood_out_3;
  input [2:0]txoutclksel_in_3;
  input [2:0]rxoutclksel_in_3;
  input [0:0]gt_refclk_p;
  input [0:0]gt_refclk_n;
  output [0:0]gt_refclk_out;
  input qpllreset_in_0;
  input sys_reset;
  input dclk /* synthesis syn_isclock = 1 */;
endmodule
