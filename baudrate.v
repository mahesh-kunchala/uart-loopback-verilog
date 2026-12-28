`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.12.2026 18:01:42
// Design Name: 
// Module Name: rx_baudrate_generator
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
module baudrate(
    input clk,
    input rst,
    input baud_enb,
    output reg baud_tick
);

reg [12:0] count;

always @(posedge clk)
begin
    if (rst)
    begin
        count     <= 13'd0;
        baud_tick <= 1'b0;
    end
    else if (!baud_enb)
    begin
        count     <= 13'd0;
        baud_tick <= 1'b0;
    end
    else
    begin
        if (count == 5207)
        begin
            baud_tick <= 1'b1;
            count     <= 13'd0;
        end
        else
        begin
            baud_tick <= 1'b0;
            count     <= count + 1'b1;
        end
    end
end

endmodule
