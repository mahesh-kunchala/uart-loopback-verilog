`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.12.2026 18:09:27
// Design Name: 
// Module Name: uart_top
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


module uart_top(
input clk,rst,tx_start,
input [7:0]tx_data,
output wire tx_line,
output wire tx_busy,
output wire tx_done
    );
 
 wire baud_tick;
 baudrate dut1(.clk(clk),.rst(rst),.baud_enb(tx_busy),.baud_tick(baud_tick));
 uart_tx dut2(.clk(clk),.rst(rst),.tx_start(tx_start),.tx_baud_tick(baud_tick),.tx_data(tx_data),.tx_line(tx_line),.tx_busy(tx_busy),.tx_done(tx_done));
endmodule
