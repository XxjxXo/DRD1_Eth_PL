`timescale 1ns / 1ps

module data_generator #
(
    // Width of AXI stream interfaces in bits
    parameter DATA_WIDTH = 64,
    parameter KEEP_ENABLE = (DATA_WIDTH>8),
    parameter KEEP_WIDTH = ((DATA_WIDTH+7)/8),
    parameter DEST_WIDTH = 8,
    parameter ID_WIDTH = 8,
    //parameter DATA_COUNT = 184,
    //parameter DATA_COUNT = 200,
    parameter DATA_COUNT = 197,
    parameter USER_WIDTH = 1
)
(
    input wire debug_rst,
    input wire clk,
    input wire rst,
    output wire [DATA_WIDTH-1:0]  m_axis_tdata,
    output wire [KEEP_WIDTH-1:0]  m_axis_tkeep,
    output wire                   m_axis_tvalid,
    input  wire                   m_axis_tready,
    output wire                   m_axis_tlast,
    output wire [USER_WIDTH-1:0]  m_axis_tuser,
    input wire [9:0] package_length
    
 );
 //-------------------------------------------------------------------------------------DEBUG
(* MARK_DEBUG = "TRUE" *) wire [DATA_WIDTH-1:0] db_data_generator_tdata_o;
(* MARK_DEBUG = "TRUE" *) wire [KEEP_WIDTH-1:0] db_data_generator_tkeep_o;
(* MARK_DEBUG = "TRUE" *) wire                  db_data_generator_tvalid_o;
(* MARK_DEBUG = "TRUE" *) wire                  db_data_generator_tready_i;
(* MARK_DEBUG = "TRUE" *) wire                  db_data_generator_tlast_o;
(* MARK_DEBUG = "TRUE" *) wire [USER_WIDTH-1:0] db_data_generator_tuser_o;
(* MARK_DEBUG = "TRUE" *) wire db_vio_reset_i;
(* MARK_DEBUG = "TRUE" *) wire db_reset_i;
(* MARK_DEBUG = "TRUE" *) wire [10:0] db_bytes_in_data_count;

assign db_bytes_in_data_count = bytes_in_data_count_reg;
assign db_data_generator_tdata_o = m_axis_tdata;
assign db_data_generator_tkeep_o = m_axis_tkeep;
assign db_data_generator_tvalid_o = m_axis_tvalid;
assign db_data_generator_tready_i = m_axis_tready;
assign db_data_generator_tlast_o = m_axis_tlast;
assign db_data_generator_tuser_o = m_axis_tuser;
assign db_vio_reset_i = debug_rst;
assign db_reset_i = rst;
 //------------------------------------------------------------------------------------------
 //generate the values for all the signals
 localparam [DATA_WIDTH-1:0] DATA_PATTERN = 64'hAC123456DEADBEEF;
 // Registro para mantener los valores de salida
reg [DATA_WIDTH-1:0] tdata_reg;
reg [KEEP_WIDTH-1:0] tkeep_reg;
reg tvalid_reg;
reg tready_reg;
reg tlast_reg;
reg [ID_WIDTH-1:0] tid_reg;
reg [DEST_WIDTH-1:0] tdest_reg;
reg [USER_WIDTH-1:0] tuser_reg;
 
reg last_bit;
reg [63:0] lfsr_out;
(* MARK_DEBUG = "TRUE" *) reg [2:0] db_count;
reg prev_tready_reg;

reg clk_enable;
reg [10:0] bytes_in_data_count_reg;
// Asignaciones a las salidas
assign m_axis_tdata  = {tdata_reg[7:0], tdata_reg[15:8], tdata_reg[23:16], tdata_reg[31:24], tdata_reg[39:32], tdata_reg[47:40], tdata_reg[55:48], tdata_reg[63:56]};
assign m_axis_tkeep  = {KEEP_WIDTH{1'b1}};  // All bytes are valid
assign m_axis_tvalid = tvalid_reg;
assign m_axis_tlast  = tlast_reg;
assign m_axis_tuser  = tuser_reg;

// data generator
always @(posedge clk or posedge rst) begin
    if (rst) begin 
        clk_enable <= 1'b0;
    end else begin
        if ((m_axis_tready == 1'b1) && (tvalid_reg == 1'b1)) begin
            clk_enable <= 1'b1;
        end else begin
            clk_enable <= 1'b0;
        end
    end
end

always @(posedge clk or posedge rst) begin
    if (rst || debug_rst) begin
        lfsr_out <= DATA_PATTERN; 
        last_bit <= 1'b1;
        //tdata_reg  <= lfsr_out;
        tdata_reg  <= DATA_PATTERN;
        tvalid_reg <= 1'b0;
        tlast_reg  <= 1'b0;
        tid_reg    <= {ID_WIDTH{1'b0}};
        tdest_reg  <= {DEST_WIDTH{1'b0}};
        tuser_reg  <= {USER_WIDTH{1'b0}};
        prev_tready_reg <= 1'b0;
        bytes_in_data_count_reg <= 0;
    end else begin
        tvalid_reg <= 1'b1;
        tuser_reg  <= {USER_WIDTH{1'b0}};
        
        if (bytes_in_data_count_reg >= (package_length-1)) begin
            tlast_reg  <= 1'b1;
            bytes_in_data_count_reg <= 0;
        end else begin 
            tlast_reg  <= 1'b0;
            bytes_in_data_count_reg <= bytes_in_data_count_reg + 1;
        end
        
        if (clk_enable) begin   
            lfsr_out <= {lfsr_out[62:0], last_bit};
            last_bit <= lfsr_out[63] ^ lfsr_out[62] ^ lfsr_out[60] ^ lfsr_out[59];
            tdata_reg  <= {lfsr_out[62:0], lfsr_out[63] ^ lfsr_out[62] ^ lfsr_out[60] ^ lfsr_out[59]};
        end 
       
    end
end


endmodule

