`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.12.2026 10:47:16
// Design Name: 
// Module Name: top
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


module top(
    input clk,
    input rst,
    input tx_start,
    input [7:0] tx_data,

    output wire tx_line,
    output wire tx_busy,
    output wire tx_done,

    output wire [7:0] rx_data,
    output wire rx_busy,
    output wire rx_done,
    output wire rx_framing_error
);

// UART Transmitter
uart_top dut1(
    .clk(clk),
    .rst(rst),
    .tx_start(tx_start),
    .tx_data(tx_data),
    .tx_line(tx_line),
    .tx_busy(tx_busy),
    .tx_done(tx_done)
);

// UART Receiver - Internal Loopback
rx_top dut2(
    .clk(clk),
    .rst(rst),
    .rx_in(tx_line),
    .rx_data(rx_data),
    .rx_busy(rx_busy),
    .rx_done(rx_done),
    .rx_framing_error(rx_framing_error)
);

endmodule
