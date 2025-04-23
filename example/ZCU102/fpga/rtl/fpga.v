/*

Copyright (c) 2020-2021 Alex Forencich

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in
all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
THE SOFTWARE.

*/

// Language: Verilog 2001

`resetall
`timescale 1ns / 1ps
`default_nettype none

/*
 * FPGA top-level module
 */
module fpga (
    /*
     * Clock: 125MHz LVDS
     * Reset: Push button, active low
     */
    //input  wire       clk_125mhz_p,
    //input  wire       clk_125mhz_n,
    input  wire       reset,
    input  wire       sfp0_rx_p,
    input  wire       sfp0_rx_n,
    output wire       sfp0_tx_p,
    output wire       sfp0_tx_n,
    
    input  wire       sfp1_rx_p,
    input  wire       sfp1_rx_n,
    output wire       sfp1_tx_p,
    output wire       sfp1_tx_n,
    
    input  wire       sfp2_rx_p,
    input  wire       sfp2_rx_n,
    output wire       sfp2_tx_p,
    output wire       sfp2_tx_n,
    
    input  wire       sfp3_rx_p,
    input  wire       sfp3_rx_n,
    output wire       sfp3_tx_p,
    output wire       sfp3_tx_n,
    
    input  wire       sfp_mgt_refclk_0_p,
    input  wire       sfp_mgt_refclk_0_n
);

// Clock and reset
wire clk_125mhz_ibufg;
wire clk_125mhz_bufg;

// Internal 125 MHz clock
//wire clk_125mhz_mmcm_out;
wire clk_125mhz_int;

// Internal 156.25 MHz clock
wire clk_156mhz_int;
wire rst_156mhz_int;

wire mmcm_rst = reset;
wire mmcm_locked;
wire mmcm_clkfb;

wire pl_clk_125;
wire pl_clk_300;

wire debug_rst;

wire [63:0]  RX_AXIS_core_tdata_0;
wire [7:0]   RX_AXIS_core_tkeep_0;
wire         RX_AXIS_core_tlast_0;
wire         RX_AXIS_core_tready_0;
wire         RX_AXIS_core_tuser_0;
wire         RX_AXIS_core_tvalid_0;
wire [63:0]  TX_AXIS_core_tdata_0;
wire [7:0]   TX_AXIS_core_tkeep_0;
wire         TX_AXIS_core_tlast_0;
wire         TX_AXIS_core_tready_0;
wire         TX_AXIS_core_tuser_0;
wire         TX_AXIS_core_tvalid_0;

wire [63:0]  RX_AXIS_core_tdata_1;
wire [7:0]   RX_AXIS_core_tkeep_1;
wire         RX_AXIS_core_tlast_1;
wire         RX_AXIS_core_tready_1;
wire         RX_AXIS_core_tuser_1;
wire         RX_AXIS_core_tvalid_1;
wire [63:0]  TX_AXIS_core_tdata_1;
wire [7:0]   TX_AXIS_core_tkeep_1;
wire         TX_AXIS_core_tlast_1;
wire         TX_AXIS_core_tready_1;
wire         TX_AXIS_core_tuser_1;
wire         TX_AXIS_core_tvalid_1;

wire [63:0]  RX_AXIS_core_tdata_2;
wire [7:0]   RX_AXIS_core_tkeep_2;
wire         RX_AXIS_core_tlast_2;
wire         RX_AXIS_core_tready_2;
wire         RX_AXIS_core_tuser_2;
wire         RX_AXIS_core_tvalid_2;
wire [63:0]  TX_AXIS_core_tdata_2;
wire [7:0]   TX_AXIS_core_tkeep_2;
wire         TX_AXIS_core_tlast_2;
wire         TX_AXIS_core_tready_2;
wire         TX_AXIS_core_tuser_2;
wire         TX_AXIS_core_tvalid_2;

wire [63:0]  RX_AXIS_core_tdata_3;
wire [7:0]   RX_AXIS_core_tkeep_3;
wire         RX_AXIS_core_tlast_3;
wire         RX_AXIS_core_tready_3;
wire         RX_AXIS_core_tuser_3;
wire         RX_AXIS_core_tvalid_3;
wire [63:0]  TX_AXIS_core_tdata_3;
wire [7:0]   TX_AXIS_core_tkeep_3;
wire         TX_AXIS_core_tlast_3;
wire         TX_AXIS_core_tready_3;
wire         TX_AXIS_core_tuser_3;
wire         TX_AXIS_core_tvalid_3;
wire [9:0]   package_length;
        
//-------------------------------------------------------------------------------------DEBUG
(* MARK_DEBUG = "TRUE" *) wire [64-1:0] db_TX_AXIS_core_tdata;
(* MARK_DEBUG = "TRUE" *) wire [8-1:0]  db_TX_AXIS_core_tkeep;
(* MARK_DEBUG = "TRUE" *) wire          db_TX_AXIS_core_tvalid;
(* MARK_DEBUG = "TRUE" *) wire          db_dTX_AXIS_core_tready;
(* MARK_DEBUG = "TRUE" *) wire          db_TX_AXIS_core_tlast;

assign db_TX_AXIS_core_tdata = TX_AXIS_core_tdata_0;
assign db_TX_AXIS_core_tkeep = TX_AXIS_core_tkeep_0;
assign db_TX_AXIS_core_tvalid = TX_AXIS_core_tvalid_0;
assign db_dTX_AXIS_core_tready = TX_AXIS_core_tready_0;
assign db_TX_AXIS_core_tlast = TX_AXIS_core_tlast_0;
 //------------------------------------------------------------------------------------------
 

design_1_wrapper design_1_inst(

        .M_AXIS_0_tdata(RX_AXIS_core_tdata_0),
        .M_AXIS_0_tkeep(RX_AXIS_core_tkeep_0),
        .M_AXIS_0_tlast(RX_AXIS_core_tlast_0),
        .M_AXIS_0_tready(RX_AXIS_core_tready_0),
        .M_AXIS_0_tuser(RX_AXIS_core_tuser_0),
        .M_AXIS_0_tvalid(RX_AXIS_core_tvalid_0),
        .S_AXIS_0_tdata(TX_AXIS_core_tdata_0),
        .S_AXIS_0_tkeep(TX_AXIS_core_tkeep_0),
        .S_AXIS_0_tlast(TX_AXIS_core_tlast_0),
        .S_AXIS_0_tready(TX_AXIS_core_tready_0),
        .S_AXIS_0_tvalid(TX_AXIS_core_tvalid_0),
        
        .M_AXIS_1_tdata(RX_AXIS_core_tdata_1),
        .M_AXIS_1_tkeep(RX_AXIS_core_tkeep_1),
        .M_AXIS_1_tlast(RX_AXIS_core_tlast_1),
        .M_AXIS_1_tready(RX_AXIS_core_tready_1),
        .M_AXIS_1_tuser(RX_AXIS_core_tuser_1),
        .M_AXIS_1_tvalid(RX_AXIS_core_tvalid_1),
        .S_AXIS_1_tdata(TX_AXIS_core_tdata_1),
        .S_AXIS_1_tkeep(TX_AXIS_core_tkeep_1),
        .S_AXIS_1_tlast(TX_AXIS_core_tlast_1),
        .S_AXIS_1_tready(TX_AXIS_core_tready_1),
        .S_AXIS_1_tvalid(TX_AXIS_core_tvalid_1),
        
        .M_AXIS_2_tdata(RX_AXIS_core_tdata_2),
        .M_AXIS_2_tkeep(RX_AXIS_core_tkeep_2),
        .M_AXIS_2_tlast(RX_AXIS_core_tlast_2),
        .M_AXIS_2_tready(RX_AXIS_core_tready_2),
        .M_AXIS_2_tuser(RX_AXIS_core_tuser_2),
        .M_AXIS_2_tvalid(RX_AXIS_core_tvalid_2),
        .S_AXIS_2_tdata(TX_AXIS_core_tdata_2),
        .S_AXIS_2_tkeep(TX_AXIS_core_tkeep_2),
        .S_AXIS_2_tlast(TX_AXIS_core_tlast_2),
        .S_AXIS_2_tready(TX_AXIS_core_tready_2),
        .S_AXIS_2_tvalid(TX_AXIS_core_tvalid_2),
        
        .M_AXIS_3_tdata(RX_AXIS_core_tdata_3),
        .M_AXIS_3_tkeep(RX_AXIS_core_tkeep_3),
        .M_AXIS_3_tlast(RX_AXIS_core_tlast_3),
        .M_AXIS_3_tready(RX_AXIS_core_tready_3),
        .M_AXIS_3_tuser(RX_AXIS_core_tuser_3),
        .M_AXIS_3_tvalid(RX_AXIS_core_tvalid_3),
        .S_AXIS_3_tdata(TX_AXIS_core_tdata_3),
        .S_AXIS_3_tkeep(TX_AXIS_core_tkeep_3),
        .S_AXIS_3_tlast(TX_AXIS_core_tlast_3),
        .S_AXIS_3_tready(TX_AXIS_core_tready_3),
        .S_AXIS_3_tvalid(TX_AXIS_core_tvalid_3),
        /*
         * Input GT diff clock
         */
        .gt_ref_clk_clk_n(sfp_mgt_refclk_0_n),
        .gt_ref_clk_clk_p(sfp_mgt_refclk_0_p),        
        /*
         * Output GT CLK 156.25 reference clock and reset
         */
        .gt_refclk_out(clk_156mhz_int),
        .gt_rst(rst_156mhz_int),
        /*
         *GT pins
         */
        .gt_rx_gt_port_0_n(sfp0_rx_n),
        .gt_rx_gt_port_0_p(sfp0_rx_p),
        .gt_tx_gt_port_0_n(sfp0_tx_n),
        .gt_tx_gt_port_0_p(sfp0_tx_p),
        
        .gt_rx_gt_port_1_n(sfp1_rx_n),
        .gt_rx_gt_port_1_p(sfp1_rx_p),
        .gt_tx_gt_port_1_n(sfp1_tx_n),
        .gt_tx_gt_port_1_p(sfp1_tx_p),
       
        .gt_rx_gt_port_2_n(sfp2_rx_n),
        .gt_rx_gt_port_2_p(sfp2_rx_p),
        .gt_tx_gt_port_2_n(sfp2_tx_n),
        .gt_tx_gt_port_2_p(sfp2_tx_p),
        
        .gt_rx_gt_port_3_n(sfp3_rx_n),
        .gt_rx_gt_port_3_p(sfp3_rx_p),
        .gt_tx_gt_port_3_n(sfp3_tx_n),
        .gt_tx_gt_port_3_p(sfp3_tx_p),
        /*
         *OUTPUT CLOCKS
         */
        .pl_clk0_0(pl_clk_125),
        .pl_clk1_0(pl_clk_300),
        .probe_out0_0(debug_rst),
        .probe_out0_1(package_length)
);


// Configuration
wire [47:0] local_mac_0   = 48'h00_0A_35_00_00_01;
wire [31:0] local_ip_0    = {8'd20, 8'd0, 8'd0,   8'd2};
wire [31:0] gateway_ip_0  = {8'd20, 8'd0, 8'd0,   8'd1};
wire [31:0] subnet_mask_0 = {8'd255, 8'd0, 8'd0, 8'd0};

// Configuration
wire [47:0] local_mac_1   = 48'h00_0A_35_00_00_02;
wire [31:0] local_ip_1    = {8'd30, 8'd0, 8'd0,   8'd2};
wire [31:0] gateway_ip_1  = {8'd30, 8'd0, 8'd0,   8'd1};
wire [31:0] subnet_mask_1 = {8'd255, 8'd0, 8'd0, 8'd0};

// Configuration
wire [47:0] local_mac_2   = 48'h00_0A_35_00_00_03;
wire [31:0] local_ip_2    = {8'd40, 8'd0, 8'd0,   8'd2};
wire [31:0] gateway_ip_2  = {8'd40, 8'd0, 8'd0,   8'd1};
wire [31:0] subnet_mask_2 = {8'd255, 8'd0, 8'd0, 8'd0};

// Configuration
wire [47:0] local_mac_3   = 48'h00_0A_35_00_00_04;
wire [31:0] local_ip_3    = {8'd50, 8'd0, 8'd0,   8'd2};
wire [31:0] gateway_ip_3  = {8'd50, 8'd0, 8'd0,   8'd1};
wire [31:0] subnet_mask_3 = {8'd255, 8'd0, 8'd0, 8'd0};

fpga_core
core_inst_0 (
    .clk(clk_156mhz_int),
    .clk_db(pl_clk_300),
    .rst(rst_156mhz_int),
    .package_length(package_length),
    .debug_rst(debug_rst),
    .local_mac(local_mac_0),
    .local_ip(local_ip_0),
    .gateway_ip(gateway_ip_0),
    .subnet_mask(subnet_mask_0),
    .rx_axis_tdata(RX_AXIS_core_tdata_0),
    .rx_axis_tkeep(RX_AXIS_core_tkeep_0),
    .rx_axis_tlast(RX_AXIS_core_tlast_0),
    .rx_axis_tready(RX_AXIS_core_tready_0),
    .rx_axis_tuser(RX_AXIS_core_tuser_0),
    .rx_axis_tvalid(RX_AXIS_core_tvalid_0),
    .tx_axis_tdata(TX_AXIS_core_tdata_0),
    .tx_axis_tkeep(TX_AXIS_core_tkeep_0),
    .tx_axis_tlast(TX_AXIS_core_tlast_0),
    .tx_axis_tready(TX_AXIS_core_tready_0),
    .tx_axis_tuser(TX_AXIS_core_tuser_0),
    .tx_axis_tvalid(TX_AXIS_core_tvalid_0)
);

fpga_core
core_inst_1 (
    .clk(clk_156mhz_int),
    .clk_db(pl_clk_300),
    .rst(rst_156mhz_int),
    .package_length(package_length),
    .debug_rst(debug_rst),
    .local_mac(local_mac_1),
    .local_ip(local_ip_1),
    .gateway_ip(gateway_ip_1),
    .subnet_mask(subnet_mask_1),
    .rx_axis_tdata(RX_AXIS_core_tdata_1),
    .rx_axis_tkeep(RX_AXIS_core_tkeep_1),
    .rx_axis_tlast(RX_AXIS_core_tlast_1),
    .rx_axis_tready(RX_AXIS_core_tready_1),
    .rx_axis_tuser(RX_AXIS_core_tuser_1),
    .rx_axis_tvalid(RX_AXIS_core_tvalid_1),
    .tx_axis_tdata(TX_AXIS_core_tdata_1),
    .tx_axis_tkeep(TX_AXIS_core_tkeep_1),
    .tx_axis_tlast(TX_AXIS_core_tlast_1),
    .tx_axis_tready(TX_AXIS_core_tready_1),
    .tx_axis_tuser(TX_AXIS_core_tuser_1),
    .tx_axis_tvalid(TX_AXIS_core_tvalid_1)
);


fpga_core
core_inst_2 (
    .clk(clk_156mhz_int),
    .clk_db(pl_clk_300),
    .rst(rst_156mhz_int),
    .package_length(package_length),
    .debug_rst(debug_rst),
    .local_mac(local_mac_2),
    .local_ip(local_ip_2),
    .gateway_ip(gateway_ip_2),
    .subnet_mask(subnet_mask_2),
    .rx_axis_tdata(RX_AXIS_core_tdata_2),
    .rx_axis_tkeep(RX_AXIS_core_tkeep_2),
    .rx_axis_tlast(RX_AXIS_core_tlast_2),
    .rx_axis_tready(RX_AXIS_core_tready_2),
    .rx_axis_tuser(RX_AXIS_core_tuser_2),
    .rx_axis_tvalid(RX_AXIS_core_tvalid_2),
    .tx_axis_tdata(TX_AXIS_core_tdata_2),
    .tx_axis_tkeep(TX_AXIS_core_tkeep_2),
    .tx_axis_tlast(TX_AXIS_core_tlast_2),
    .tx_axis_tready(TX_AXIS_core_tready_2),
    .tx_axis_tuser(TX_AXIS_core_tuser_2),
    .tx_axis_tvalid(TX_AXIS_core_tvalid_2)
);


fpga_core
core_inst_3 (
    .clk(clk_156mhz_int),
    .clk_db(pl_clk_300),
    .rst(rst_156mhz_int),
    .package_length(package_length),
    .debug_rst(debug_rst),
    .local_mac(local_mac_3),
    .local_ip(local_ip_3),
    .gateway_ip(gateway_ip_3),
    .subnet_mask(subnet_mask_3),
    .rx_axis_tdata(RX_AXIS_core_tdata_3),
    .rx_axis_tkeep(RX_AXIS_core_tkeep_3),
    .rx_axis_tlast(RX_AXIS_core_tlast_3),
    .rx_axis_tready(RX_AXIS_core_tready_3),
    .rx_axis_tuser(RX_AXIS_core_tuser_3),
    .rx_axis_tvalid(RX_AXIS_core_tvalid_3),
    .tx_axis_tdata(TX_AXIS_core_tdata_3),
    .tx_axis_tkeep(TX_AXIS_core_tkeep_3),
    .tx_axis_tlast(TX_AXIS_core_tlast_3),
    .tx_axis_tready(TX_AXIS_core_tready_3),
    .tx_axis_tuser(TX_AXIS_core_tuser_3),
    .tx_axis_tvalid(TX_AXIS_core_tvalid_3)
);


endmodule

`resetall
