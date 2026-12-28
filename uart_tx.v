`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.12.2026 16:44:25
// Design Name: 
// Module Name: uart_tx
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


module uart_tx(
input clk,rst,
input tx_start,
input [7:0]tx_data,
input tx_baud_tick,
output reg tx_line,
output reg tx_busy,
output reg tx_done);

reg [7:0] tx_shift_reg;
reg [2:0] tx_counter;
reg [1:0] tx_ps;

parameter IDLE=2'b00,
          START=2'b01,
          DATA=2'b10,
          STOP=2'b11;
          
          always@(posedge clk)
          begin
            if(rst)
            begin
                tx_line<=1'b1;
                tx_busy<=1'b0;
                tx_done<=1'b0;
                tx_ps<=IDLE;
                tx_shift_reg<=8'b0;
                tx_counter<=3'b0;
            end
            else 
            begin 
                tx_done<=1'b0;
            case(tx_ps)
            IDLE:
                begin
                        tx_line<=1'b1;
                        tx_busy<=1'b0;
                        
                    if(tx_start)
                    begin
                        tx_shift_reg<=tx_data;
                        tx_counter<=3'b0;
                        tx_busy<=1'b1;
                        tx_ps<=START;
                    end
                end
                    
            START:
                begin
                    tx_line<=1'b0;
                    tx_busy<=1'b1;
                        
                    if(tx_baud_tick)
                    begin
                        tx_ps<=DATA;
                        tx_line<=tx_shift_reg[0];
                    end
                end
                
            DATA:
                begin
                    tx_busy<=1'b1;
                
                if(tx_baud_tick )
                begin
                    if(tx_counter==3'd7)
                    begin
                        tx_ps<=STOP;
                        tx_line<=1'b1;
                    end
                    else
                    begin
                        tx_shift_reg<={1'b0,tx_shift_reg[7:1]};
                        tx_counter<=tx_counter+1'b1;
                        tx_line<=tx_shift_reg[1];
                    end
                        
                            
                end
                end
                
            STOP:
                begin
                    tx_line<=1'b1;
                    tx_busy<=1'b1;
                    
                    if(tx_baud_tick)
                    begin
                        tx_done<=1'b1;
                        tx_busy<=1'b0;
                        tx_ps<=IDLE;
                    end
                end
              
            default :
            begin
                 tx_ps<=IDLE;
                 tx_line<=1'b1;
                 tx_busy<=1'b0;
            end
            endcase
end                      
end        
endmodule
