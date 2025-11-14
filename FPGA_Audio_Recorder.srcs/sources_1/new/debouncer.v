`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/12/2025 04:15:42 PM
// Design Name: 
// Module Name: debouncer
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


module debouncer(
    input clk, rst,
    input button_in,
    output reg button_out
    );
    
    localparam CLK_FREQ = 100_000_000;
    localparam DEBOUNCE_TIME = 10;
    
    localparam COUNT_MAX = CLK_FREQ / 1000 * DEBOUNCE_TIME;
    localparam COUNT_WIDTH = $clog2(COUNT_MAX);
    
    reg [COUNT_WIDTH-1:0] counter;
    reg sync1, sync2;
    
    always @(posedge clk or posedge rst)
    begin
        if (rst) 
        begin
            sync1 <= 1'b0;
            sync2 <= 1'b0;
        end else begin
            sync1 <= button_in;
            sync2 <= sync1;
        end
    end
    
    reg stable;
    
    always @(posedge clk or posedge rst)
    begin
        if (rst)
        begin
            counter <= 0;
            button_out <= 0;
            stable <= 0;
        end else begin
            if (sync2 != stable) begin
                counter <= counter + 1;
            end else begin
                stable <= sync2;
            end
            button_out <= stable;
        end
    end
    
    
endmodule
