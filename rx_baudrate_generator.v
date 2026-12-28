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


module rx_baudrate_generator(
input clk,rst,baud_enb,
output reg baud_tick
);
reg [8:0] count;
always@(posedge clk)
begin
    if(rst)
    begin
        count<=9'b0;
        baud_tick<=1'b0;
    end
    else if(!baud_enb)
    begin
            count<=9'b0;
            baud_tick<=1'b0;
    end
    else
        begin
            if(count==325)
            begin
                count<=9'b0;
                baud_tick<=1'b1;
            end
            else
            begin
                count<=count+1'b1;
                baud_tick<=1'b0;
            end
      end
end         
endmodule
