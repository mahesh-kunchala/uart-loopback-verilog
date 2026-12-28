`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.12.2026 10:34:01
// Design Name: 
// Module Name: rx_top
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

module rx_top(
    input clk,
    input rst,
    input rx_in,

    output [7:0] rx_data,
    output rx_busy,
    output rx_done,
    output rx_framing_error
);

wire rx_baud_tick;

rx_baudrate_generator dut1(
    .clk(clk),
    .rst(rst),
    .baud_enb(rx_busy),
    .baud_tick(rx_baud_tick)
);

uart_rx dut2(
    .clk(clk),
    .rst(rst),
    .rx_in(rx_in),
    .rx_baud_tick(rx_baud_tick),
    .rx_data(rx_data),
    .rx_busy(rx_busy),
    .rx_done(rx_done),
    .rx_framing_error(rx_framing_error)
);

endmodule