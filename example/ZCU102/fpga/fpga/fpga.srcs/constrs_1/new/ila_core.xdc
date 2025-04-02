




connect_debug_port u_ila_0/clk [get_nets [list nolabel_line108/design_1_i/zynq_ultra_ps_e_0/inst/pl_clk0]]

connect_debug_port dbg_hub/clk [get_nets pl_clk1_0]

create_debug_core u_ila_0 ila
set_property ALL_PROBE_SAME_MU true [get_debug_cores u_ila_0]
set_property ALL_PROBE_SAME_MU_CNT 2 [get_debug_cores u_ila_0]
set_property C_ADV_TRIGGER false [get_debug_cores u_ila_0]
set_property C_DATA_DEPTH 1024 [get_debug_cores u_ila_0]
set_property C_EN_STRG_QUAL true [get_debug_cores u_ila_0]
set_property C_INPUT_PIPE_STAGES 0 [get_debug_cores u_ila_0]
set_property C_TRIGIN_EN false [get_debug_cores u_ila_0]
set_property C_TRIGOUT_EN false [get_debug_cores u_ila_0]
set_property port_width 1 [get_debug_ports u_ila_0/clk]
connect_debug_port u_ila_0/clk [get_nets [list {sfp_phy_inst/phy1.eth_xcvr_phy_1/xcvr.eth_xcvr_gt_full_inst/inst/gen_gtwizard_gthe4_top.eth_xcvr_gt_full_gtwizard_gthe4_inst/gen_gtwizard_gthe4.gen_tx_user_clocking_internal.gen_single_instance.gtwiz_userclk_tx_inst/gtwiz_userclk_tx_usrclk2_out[0]}]]
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe0]
set_property port_width 64 [get_debug_ports u_ila_0/probe0]
connect_debug_port u_ila_0/probe0 [get_nets [list {core_inst/data_generator_inst/db_data_generator_tdata_o[0]} {core_inst/data_generator_inst/db_data_generator_tdata_o[1]} {core_inst/data_generator_inst/db_data_generator_tdata_o[2]} {core_inst/data_generator_inst/db_data_generator_tdata_o[3]} {core_inst/data_generator_inst/db_data_generator_tdata_o[4]} {core_inst/data_generator_inst/db_data_generator_tdata_o[5]} {core_inst/data_generator_inst/db_data_generator_tdata_o[6]} {core_inst/data_generator_inst/db_data_generator_tdata_o[7]} {core_inst/data_generator_inst/db_data_generator_tdata_o[8]} {core_inst/data_generator_inst/db_data_generator_tdata_o[9]} {core_inst/data_generator_inst/db_data_generator_tdata_o[10]} {core_inst/data_generator_inst/db_data_generator_tdata_o[11]} {core_inst/data_generator_inst/db_data_generator_tdata_o[12]} {core_inst/data_generator_inst/db_data_generator_tdata_o[13]} {core_inst/data_generator_inst/db_data_generator_tdata_o[14]} {core_inst/data_generator_inst/db_data_generator_tdata_o[15]} {core_inst/data_generator_inst/db_data_generator_tdata_o[16]} {core_inst/data_generator_inst/db_data_generator_tdata_o[17]} {core_inst/data_generator_inst/db_data_generator_tdata_o[18]} {core_inst/data_generator_inst/db_data_generator_tdata_o[19]} {core_inst/data_generator_inst/db_data_generator_tdata_o[20]} {core_inst/data_generator_inst/db_data_generator_tdata_o[21]} {core_inst/data_generator_inst/db_data_generator_tdata_o[22]} {core_inst/data_generator_inst/db_data_generator_tdata_o[23]} {core_inst/data_generator_inst/db_data_generator_tdata_o[24]} {core_inst/data_generator_inst/db_data_generator_tdata_o[25]} {core_inst/data_generator_inst/db_data_generator_tdata_o[26]} {core_inst/data_generator_inst/db_data_generator_tdata_o[27]} {core_inst/data_generator_inst/db_data_generator_tdata_o[28]} {core_inst/data_generator_inst/db_data_generator_tdata_o[29]} {core_inst/data_generator_inst/db_data_generator_tdata_o[30]} {core_inst/data_generator_inst/db_data_generator_tdata_o[31]} {core_inst/data_generator_inst/db_data_generator_tdata_o[32]} {core_inst/data_generator_inst/db_data_generator_tdata_o[33]} {core_inst/data_generator_inst/db_data_generator_tdata_o[34]} {core_inst/data_generator_inst/db_data_generator_tdata_o[35]} {core_inst/data_generator_inst/db_data_generator_tdata_o[36]} {core_inst/data_generator_inst/db_data_generator_tdata_o[37]} {core_inst/data_generator_inst/db_data_generator_tdata_o[38]} {core_inst/data_generator_inst/db_data_generator_tdata_o[39]} {core_inst/data_generator_inst/db_data_generator_tdata_o[40]} {core_inst/data_generator_inst/db_data_generator_tdata_o[41]} {core_inst/data_generator_inst/db_data_generator_tdata_o[42]} {core_inst/data_generator_inst/db_data_generator_tdata_o[43]} {core_inst/data_generator_inst/db_data_generator_tdata_o[44]} {core_inst/data_generator_inst/db_data_generator_tdata_o[45]} {core_inst/data_generator_inst/db_data_generator_tdata_o[46]} {core_inst/data_generator_inst/db_data_generator_tdata_o[47]} {core_inst/data_generator_inst/db_data_generator_tdata_o[48]} {core_inst/data_generator_inst/db_data_generator_tdata_o[49]} {core_inst/data_generator_inst/db_data_generator_tdata_o[50]} {core_inst/data_generator_inst/db_data_generator_tdata_o[51]} {core_inst/data_generator_inst/db_data_generator_tdata_o[52]} {core_inst/data_generator_inst/db_data_generator_tdata_o[53]} {core_inst/data_generator_inst/db_data_generator_tdata_o[54]} {core_inst/data_generator_inst/db_data_generator_tdata_o[55]} {core_inst/data_generator_inst/db_data_generator_tdata_o[56]} {core_inst/data_generator_inst/db_data_generator_tdata_o[57]} {core_inst/data_generator_inst/db_data_generator_tdata_o[58]} {core_inst/data_generator_inst/db_data_generator_tdata_o[59]} {core_inst/data_generator_inst/db_data_generator_tdata_o[60]} {core_inst/data_generator_inst/db_data_generator_tdata_o[61]} {core_inst/data_generator_inst/db_data_generator_tdata_o[62]} {core_inst/data_generator_inst/db_data_generator_tdata_o[63]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe1]
set_property port_width 8 [get_debug_ports u_ila_0/probe1]
connect_debug_port u_ila_0/probe1 [get_nets [list {core_inst/data_generator_inst/db_data_generator_tkeep_o[0]} {core_inst/data_generator_inst/db_data_generator_tkeep_o[1]} {core_inst/data_generator_inst/db_data_generator_tkeep_o[2]} {core_inst/data_generator_inst/db_data_generator_tkeep_o[3]} {core_inst/data_generator_inst/db_data_generator_tkeep_o[4]} {core_inst/data_generator_inst/db_data_generator_tkeep_o[5]} {core_inst/data_generator_inst/db_data_generator_tkeep_o[6]} {core_inst/data_generator_inst/db_data_generator_tkeep_o[7]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe2]
set_property port_width 8 [get_debug_ports u_ila_0/probe2]
connect_debug_port u_ila_0/probe2 [get_nets [list {core_inst/db_fifo_tkeep_o[0]} {core_inst/db_fifo_tkeep_o[1]} {core_inst/db_fifo_tkeep_o[2]} {core_inst/db_fifo_tkeep_o[3]} {core_inst/db_fifo_tkeep_o[4]} {core_inst/db_fifo_tkeep_o[5]} {core_inst/db_fifo_tkeep_o[6]} {core_inst/db_fifo_tkeep_o[7]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe3]
set_property port_width 64 [get_debug_ports u_ila_0/probe3]
connect_debug_port u_ila_0/probe3 [get_nets [list {core_inst/db_fifo_tdata_o[0]} {core_inst/db_fifo_tdata_o[1]} {core_inst/db_fifo_tdata_o[2]} {core_inst/db_fifo_tdata_o[3]} {core_inst/db_fifo_tdata_o[4]} {core_inst/db_fifo_tdata_o[5]} {core_inst/db_fifo_tdata_o[6]} {core_inst/db_fifo_tdata_o[7]} {core_inst/db_fifo_tdata_o[8]} {core_inst/db_fifo_tdata_o[9]} {core_inst/db_fifo_tdata_o[10]} {core_inst/db_fifo_tdata_o[11]} {core_inst/db_fifo_tdata_o[12]} {core_inst/db_fifo_tdata_o[13]} {core_inst/db_fifo_tdata_o[14]} {core_inst/db_fifo_tdata_o[15]} {core_inst/db_fifo_tdata_o[16]} {core_inst/db_fifo_tdata_o[17]} {core_inst/db_fifo_tdata_o[18]} {core_inst/db_fifo_tdata_o[19]} {core_inst/db_fifo_tdata_o[20]} {core_inst/db_fifo_tdata_o[21]} {core_inst/db_fifo_tdata_o[22]} {core_inst/db_fifo_tdata_o[23]} {core_inst/db_fifo_tdata_o[24]} {core_inst/db_fifo_tdata_o[25]} {core_inst/db_fifo_tdata_o[26]} {core_inst/db_fifo_tdata_o[27]} {core_inst/db_fifo_tdata_o[28]} {core_inst/db_fifo_tdata_o[29]} {core_inst/db_fifo_tdata_o[30]} {core_inst/db_fifo_tdata_o[31]} {core_inst/db_fifo_tdata_o[32]} {core_inst/db_fifo_tdata_o[33]} {core_inst/db_fifo_tdata_o[34]} {core_inst/db_fifo_tdata_o[35]} {core_inst/db_fifo_tdata_o[36]} {core_inst/db_fifo_tdata_o[37]} {core_inst/db_fifo_tdata_o[38]} {core_inst/db_fifo_tdata_o[39]} {core_inst/db_fifo_tdata_o[40]} {core_inst/db_fifo_tdata_o[41]} {core_inst/db_fifo_tdata_o[42]} {core_inst/db_fifo_tdata_o[43]} {core_inst/db_fifo_tdata_o[44]} {core_inst/db_fifo_tdata_o[45]} {core_inst/db_fifo_tdata_o[46]} {core_inst/db_fifo_tdata_o[47]} {core_inst/db_fifo_tdata_o[48]} {core_inst/db_fifo_tdata_o[49]} {core_inst/db_fifo_tdata_o[50]} {core_inst/db_fifo_tdata_o[51]} {core_inst/db_fifo_tdata_o[52]} {core_inst/db_fifo_tdata_o[53]} {core_inst/db_fifo_tdata_o[54]} {core_inst/db_fifo_tdata_o[55]} {core_inst/db_fifo_tdata_o[56]} {core_inst/db_fifo_tdata_o[57]} {core_inst/db_fifo_tdata_o[58]} {core_inst/db_fifo_tdata_o[59]} {core_inst/db_fifo_tdata_o[60]} {core_inst/db_fifo_tdata_o[61]} {core_inst/db_fifo_tdata_o[62]} {core_inst/db_fifo_tdata_o[63]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe4]
set_property port_width 1 [get_debug_ports u_ila_0/probe4]
connect_debug_port u_ila_0/probe4 [get_nets [list core_inst/data_generator_inst/db_data_generator_tlast_o]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe5]
set_property port_width 1 [get_debug_ports u_ila_0/probe5]
connect_debug_port u_ila_0/probe5 [get_nets [list core_inst/data_generator_inst/db_data_generator_tready_i]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe6]
set_property port_width 1 [get_debug_ports u_ila_0/probe6]
connect_debug_port u_ila_0/probe6 [get_nets [list core_inst/data_generator_inst/db_data_generator_tuser_o]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe7]
set_property port_width 1 [get_debug_ports u_ila_0/probe7]
connect_debug_port u_ila_0/probe7 [get_nets [list core_inst/data_generator_inst/db_data_generator_tvalid_o]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe8]
set_property port_width 1 [get_debug_ports u_ila_0/probe8]
connect_debug_port u_ila_0/probe8 [get_nets [list core_inst/db_fifo_tlast_o]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe9]
set_property port_width 1 [get_debug_ports u_ila_0/probe9]
connect_debug_port u_ila_0/probe9 [get_nets [list core_inst/db_fifo_tready_i]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe10]
set_property port_width 1 [get_debug_ports u_ila_0/probe10]
connect_debug_port u_ila_0/probe10 [get_nets [list core_inst/db_fifo_tuser_o]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe11]
set_property port_width 1 [get_debug_ports u_ila_0/probe11]
connect_debug_port u_ila_0/probe11 [get_nets [list core_inst/db_fifo_tvalid_o]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe12]
set_property port_width 1 [get_debug_ports u_ila_0/probe12]
connect_debug_port u_ila_0/probe12 [get_nets [list core_inst/debug_rst]]
set_property C_CLK_INPUT_FREQ_HZ 300000000 [get_debug_cores dbg_hub]
set_property C_ENABLE_CLK_DIVIDER false [get_debug_cores dbg_hub]
set_property C_USER_SCAN_CHAIN 1 [get_debug_cores dbg_hub]
connect_debug_port dbg_hub/clk [get_nets pl_clk1_0]
