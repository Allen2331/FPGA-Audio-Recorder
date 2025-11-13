`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/11/2025 09:08:39 PM
// Design Name: 
// Module Name: pdm_pcm_signal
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


module pdm_pcm_signal#(
    parameter               PCM_WIDTH = 16,
    parameter               DECIMATION = 64, // Downsampling factor/ Decimation rate for CIC compiler
    parameter               PCM_SAMPLE_RATE = 48000,
    parameter               CIC_WIDTH = 16
    )
    
    (
    input                   sys_clk, sys_rst, // Active-high reset
    input                   mic_en,
    input                   mic_data,
    output                  mic_clk,
    output                  mic_lr_sel,
    output reg[PCM_WIDTH-1:0]  pcm_out,
    output reg              pcm_valid
    );
    
    assign mic_lr_sel = 0; // Doesn't matter which channel is used
    
    localparam SYS_CLK_FREQ = 'd100_000_000; // 100 MHz clock on board
    localparam MIC_CLK_TARGET = PCM_SAMPLE_RATE * DECIMATION; // Gives a 3.072 MHz mic clock
    localparam DIVISOR = SYS_CLK_FREQ / (2*MIC_CLK_TARGET); 
    
    // Clock divider for microphone clock
    
    reg [$clog2(DIVISOR)-1:0] clk_count;
    reg mic_clk_reg;
    
    always @(posedge sys_clk)
    begin
        if (sys_rst)
        begin
            clk_count <= 0;
            mic_clk_reg <= 0;
        end
        
        else 
        begin
            if (clk_count == DIVISOR-1)
            begin
                mic_clk_reg <= ~mic_clk_reg;
                clk_count <= 0;
            end
            
            else 
            begin
                clk_count <= clk_count + 1;
            end
        end
    end
    
    assign mic_clk = mic_clk_reg;
    
    // PDM data collection
    
    reg signed [1:0] pdm_sample; // 2-bits because CIC expects signed values, 0->-1, 1-> 1
    reg mic_clk_delay; 
    
    wire mic_clk_en = mic_clk & ~mic_clk_delay; // Checks to see that one is high and one is low
    
    always @(posedge sys_clk) // This block detects mic_clk rising edge
        begin
        if (sys_rst) begin
        mic_clk_delay <= 1'b0;
        end else begin
        mic_clk_delay <= mic_clk; // Used for rising edge detection
        end
    end
    
    // 2-FF Synchronizer
    reg mic_sync1, mic_sync2;
    
    always @(posedge sys_clk)
    begin
        if (sys_rst)
        begin
            mic_sync1 <= 1'b0;
            mic_sync2 <= 1'b0;
        end
        else 
        begin
            mic_sync1 <= mic_data;
            mic_sync2 <= mic_sync1;
        end
    end
    
    always @(posedge sys_clk)
    begin
        if (sys_rst)
        begin
            pdm_sample <= 2'sd0;
        end
        
        else if (mic_en && mic_clk_en)
        begin
            pdm_sample <= mic_sync2 ? 2'sd1 : -2'sd1;
        end 
    end
    
    // CIC Compiler
    
    wire [15:0]     cic_out;
    wire            cic_valid;
    
    wire [7:0] filled_pdm;
    assign filled_pdm = {{6{pdm_sample[1]}}, pdm_sample};
    
    cic_compiler_0 cic_filter (
    .aclk(sys_clk),
    .s_axis_data_tdata(filled_pdm), // This is 8-bits
    .s_axis_data_tvalid(mic_clk_en), 
    .s_axis_data_tready(),
    .m_axis_data_tdata(cic_out), // This is 32-bits
    .m_axis_data_tvalid(cic_valid)
    );
    
    always @(posedge sys_clk) 
    begin
        if (sys_rst) 
        begin
            pcm_out <= 16'sd0;
            pcm_valid <= 1'b0;
        end
        else
        begin
            pcm_valid <= cic_valid;
            if (cic_valid)
                pcm_out <= cic_out;
        end
    end
    
endmodule
