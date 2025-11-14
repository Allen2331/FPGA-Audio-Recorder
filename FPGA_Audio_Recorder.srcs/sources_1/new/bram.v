`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/13/2025 07:34:47 PM
// Design Name: 
// Module Name: bram
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module bram #(
    parameter ADDR_WIDTH = 18,
    parameter DATA_WIDTH = 8
    )
    (
    input                   bram_clk,
    input                   wr_en,
    input [ADDR_WIDTH-1:0]  wr_addr,
    input [DATA_WIDTH-1:0]  wr_data,
    input [ADDR_WIDTH-1:0]  rd_addr,
    output reg [DATA_WIDTH-1:0] rd_data
    );

    reg [DATA_WIDTH-1:0] memory [(2**ADDR_WIDTH)-1:0]; // Memory block with 256 entries, each one is 8 bits wide
    
    always @(posedge bram_clk)
    begin
        if (wr_en)
        begin
            memory[wr_addr] <= wr_data;
        end
    end
    
    always @(posedge bram_clk)
    begin
        rd_data <= memory[rd_addr];
    end
endmodule
