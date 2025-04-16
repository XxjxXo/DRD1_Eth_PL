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

wire [63:0]  RX_AXIS_core_tdata;
wire [7:0]   RX_AXIS_core_tkeep;
wire         RX_AXIS_core_tlast;
wire         RX_AXIS_core_tready;
wire         RX_AXIS_core_tuser;
wire         RX_AXIS_core_tvalid;

wire [63:0]  TX_AXIS_core_tdata;
wire [7:0]   TX_AXIS_core_tkeep;
wire         TX_AXIS_core_tlast;
wire         TX_AXIS_core_tready;
wire         TX_AXIS_core_tuser;
wire         TX_AXIS_core_tvalid;
        
//-------------------------------------------------------------------------------------DEBUG
(* MARK_DEBUG = "TRUE" *) wire [64-1:0] db_TX_AXIS_core_tdata;
(* MARK_DEBUG = "TRUE" *) wire [8-1:0] db_TX_AXIS_core_tkeep;
(* MARK_DEBUG = "TRUE" *) wire                  db_TX_AXIS_core_tvalid;
(* MARK_DEBUG = "TRUE" *) wire                  db_dTX_AXIS_core_tready;
(* MARK_DEBUG = "TRUE" *) wire                  db_TX_AXIS_core_tlast;

assign db_TX_AXIS_core_tdata = TX_AXIS_core_tdata;
assign db_TX_AXIS_core_tkeep = TX_AXIS_core_tkeep;
assign db_TX_AXIS_core_tvalid = TX_AXIS_core_tvalid;
assign db_dTX_AXIS_core_tready = TX_AXIS_core_tready;
assign db_TX_AXIS_core_tlast = TX_AXIS_core_tlast;
 //------------------------------------------------------------------------------------------
 

design_1_wrapper design_1_inst( 
        /*
         * RX
         */
        .M_AXIS_0_tdata(RX_AXIS_core_tdata),
        .M_AXIS_0_tkeep(RX_AXIS_core_tkeep),
        .M_AXIS_0_tlast(RX_AXIS_core_tlast),
        .M_AXIS_0_tready(RX_AXIS_core_tready),
        .M_AXIS_0_tuser(RX_AXIS_core_tuser),
        .M_AXIS_0_tvalid(RX_AXIS_core_tvalid),
        /*
         * TX
         */
        .S_AXIS_0_tdata(TX_AXIS_core_tdata),
        .S_AXIS_0_tkeep(TX_AXIS_core_tkeep),
        .S_AXIS_0_tlast(TX_AXIS_core_tlast),
        .S_AXIS_0_tready(TX_AXIS_core_tready),
        .S_AXIS_0_tvalid(TX_AXIS_core_tvalid),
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
        /*
         *OUTPUT CLOCKS
         */
        .pl_clk0_0(pl_clk_125),
        .pl_clk1_0(pl_clk_300),
        .probe_out0_0(debug_rst)
);


/*
MMCME4_BASE #(
    .BANDWIDTH("OPTIMIZED"),
    .CLKOUT0_DIVIDE_F(8),
    .CLKOUT0_DUTY_CYCLE(0.5),
    .CLKOUT0_PHASE(0),
    .CLKOUT1_DIVIDE(1),
    .CLKOUT1_DUTY_CYCLE(0.5),
    .CLKOUT1_PHASE(0),
    .CLKOUT2_DIVIDE(1),
    .CLKOUT2_DUTY_CYCLE(0.5),
    .CLKOUT2_PHASE(0),
    .CLKOUT3_DIVIDE(1),
    .CLKOUT3_DUTY_CYCLE(0.5),
    .CLKOUT3_PHASE(0),
    .CLKOUT4_DIVIDE(1),
    .CLKOUT4_DUTY_CYCLE(0.5),
    .CLKOUT4_PHASE(0),
    .CLKOUT5_DIVIDE(1),
    .CLKOUT5_DUTY_CYCLE(0.5),
    .CLKOUT5_PHASE(0),
    .CLKOUT6_DIVIDE(1),
    .CLKOUT6_DUTY_CYCLE(0.5),
    .CLKOUT6_PHASE(0),
    .CLKFBOUT_MULT_F(8),
    .CLKFBOUT_PHASE(0),
    .DIVCLK_DIVIDE(1),
    .REF_JITTER1(0.010),
    .CLKIN1_PERIOD(8.0),
    .STARTUP_WAIT("FALSE"),
    .CLKOUT4_CASCADE("FALSE")
)
clk_mmcm_inst (
    .CLKIN1(pl_clk_125),
    .CLKFBIN(mmcm_clkfb),
    .RST(mmcm_rst),
    .PWRDWN(1'b0),
    .CLKOUT0(clk_125mhz_mmcm_out),
    .CLKOUT0B(),
    .CLKOUT1(),
    .CLKOUT1B(),
    .CLKOUT2(),
    .CLKOUT2B(),
    .CLKOUT3(),
    .CLKOUT3B(),
    .CLKOUT4(),
    .CLKOUT5(),
    .CLKOUT6(),
    .CLKFBOUT(mmcm_clkfb),
    .CLKFBOUTB(),
    .LOCKED(mmcm_locked)
);
*/
/*
BUFG
clk_125mhz_bufg_inst (
    .I(clk_125mhz_mmcm_out),
    .O(clk_125mhz_int)
);
*/
/*
sync_reset #(
    .N(4)
)
sync_reset_125mhz_inst (
    .clk(clk_125mhz_int),
    .rst(~mmcm_locked),
    .out(rst_125mhz_int)
);
*/
/*
wire        sfp0_tx_clk_int;
wire        sfp0_tx_rst_int;
wire [63:0] sfp0_txd_int;
wire [7:0]  sfp0_txc_int;
wire        sfp0_rx_clk_int;
wire        sfp0_rx_rst_int;
wire [63:0] sfp0_rxd_int;
wire [7:0]  sfp0_rxc_int;
*/
/*
assign clk_156mhz_int = sfp0_tx_clk_int;
assign rst_156mhz_int = sfp0_tx_rst_int;
*/
//wire sfp0_rx_block_lock;

/*
IBUFDS_GTE4 ibufds_gte4_sfp_mgt_refclk_0_inst (
    .I     (sfp_mgt_refclk_0_p),
    .IB    (sfp_mgt_refclk_0_n),
    .CEB   (1'b0),
    .O     (sfp_mgt_refclk_0),
    .ODIV2 ()
);
*/
/*
eth_xcvr_phy_quad_wrapper
#(
    .COUNT(1)
)
sfp_phy_inst (
    .xcvr_ctrl_clk(clk_125mhz_int),
    .xcvr_ctrl_rst(rst_125mhz_int),
    .xcvr_gtpowergood_out(),
    
    .xcvr_gtrefclk00_in(sfp_mgt_refclk_0),
    .xcvr_txp(sfp0_tx_p),
    .xcvr_txn(sfp0_tx_n),
    .xcvr_rxp(sfp0_rx_p),
    .xcvr_rxn(sfp0_rx_n),
    .phy_1_tx_clk(sfp0_tx_clk_int),
    .phy_1_tx_rst(sfp0_tx_rst_int),
    .phy_1_xgmii_txd(sfp0_txd_int),
    .phy_1_xgmii_txc(sfp0_txc_int),
    .phy_1_rx_clk(sfp0_rx_clk_int),
    .phy_1_rx_rst(sfp0_rx_rst_int),
    .phy_1_xgmii_rxd(sfp0_rxd_int),
    .phy_1_xgmii_rxc(sfp0_rxc_int),
    .phy_1_tx_bad_block(),
    .phy_1_rx_error_count(),
    .phy_1_rx_bad_block(),
    .phy_1_rx_sequence_error(),
    .phy_1_rx_block_lock(sfp0_rx_block_lock),
    .phy_1_rx_status(),
    .phy_1_cfg_tx_prbs31_enable(1'b0),
    .phy_1_cfg_rx_prbs31_enable(1'b0)
);
*/


fpga_core
core_inst (
    .clk(clk_156mhz_int),
    .clk_db(pl_clk_300),
    .rst(rst_156mhz_int),
    .debug_rst(debug_rst),    
    /*
     * RX
     */
    .rx_axis_tdata(RX_AXIS_core_tdata),
    .rx_axis_tkeep(RX_AXIS_core_tkeep),
    .rx_axis_tlast(RX_AXIS_core_tlast),
    .rx_axis_tready(RX_AXIS_core_tready),
    .rx_axis_tuser(RX_AXIS_core_tuser),
    .rx_axis_tvalid(RX_AXIS_core_tvalid),
    /*
     * TX
     */
    .tx_axis_tdata(TX_AXIS_core_tdata),
    .tx_axis_tkeep(TX_AXIS_core_tkeep),
    .tx_axis_tlast(TX_AXIS_core_tlast),
    .tx_axis_tready(TX_AXIS_core_tready),
    .tx_axis_tuser(TX_AXIS_core_tuser),
    .tx_axis_tvalid(TX_AXIS_core_tvalid)
);

endmodule

`resetall
