`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.12.2026 09:32:55
// Design Name: 
// Module Name: uart_rx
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


module uart_rx(
    input clk,
    input rst,
    input rx_in,
    input rx_baud_tick,

    output reg [7:0] rx_data,
    output reg rx_busy,
    output reg rx_done,
    output reg rx_framing_error
);

reg [7:0] rx_shift_reg;
reg [1:0] rx_ps;
reg rx_sync1, rx_sync2;

reg [3:0] sample_count;
reg [2:0] bit_count;

parameter IDLE  = 2'b00,
          START = 2'b01,
          DATA  = 2'b10,
          STOP  = 2'b11;

always @(posedge clk)
begin
    if(rst)
    begin
        rx_data      <= 8'b0;
        rx_shift_reg <= 8'b0;
        rx_busy      <= 1'b0;
        rx_done      <= 1'b0;
        sample_count <= 4'b0;
        bit_count    <= 3'b0;
        rx_sync1     <=1'b1;
        rx_sync2     <=1'b1;
        rx_framing_error<=1'b0;
        rx_ps        <= IDLE;
    end

    else
    begin
        rx_done <= 1'b0;
        rx_sync1<=rx_in;
        rx_sync2 <= rx_sync1;

        case(rx_ps)

        // IDLE STATE
        IDLE:
        begin
            rx_busy      <= 1'b0;
            sample_count <= 4'b0;
            bit_count    <= 3'b0;

            // Detect start bit
            if(!rx_sync2)
            begin
                rx_busy <= 1'b1;
                rx_ps   <= START;
                rx_framing_error<=1'b0;
                rx_shift_reg<=8'b0;
            end
        end

        // START STATE
        START:
        begin
            rx_busy <= 1'b1;

            if(rx_baud_tick)
            begin
                // Wait for 8 ticks (half bit duration)
                if(sample_count == 4'd7)
                begin
                    sample_count <= 4'b0;

                    // Validate start bit
                    if(!rx_sync2)
                        rx_ps <= DATA;
                    else
                    begin
                        rx_ps   <= IDLE;
                        rx_busy <= 1'b0;
                        sample_count<=4'b0;
                    end
                end
                else
                    sample_count <= sample_count + 1'b1;
            end
        end

        // DATA STATE
        DATA:
        begin
            rx_busy <= 1'b1;

            if(rx_baud_tick)
            begin
                // Wait for 16 ticks per data bit
                if(sample_count == 4'd15)
                begin
                    sample_count <= 4'b0;

                    // Store received bit
                    rx_shift_reg <= {rx_sync2, rx_shift_reg[7:1]};

                    if(bit_count == 3'd7)
                    begin
                        bit_count <= 3'b0;
                        rx_ps <= STOP;
                    end
                    else
                        bit_count <= bit_count + 1'b1;
                end
                else
                    sample_count <= sample_count + 1'b1;
            end
        end

        // STOP STATE
        STOP:
        begin
            rx_busy <= 1'b1;

            if(rx_baud_tick)
            begin
                // Wait for 16 ticks to reach stop bit center
                if(sample_count == 4'd15)
                begin
                    sample_count <= 4'b0;

                    // Validate stop bit
                    if(rx_sync2)
                    begin
                        rx_data <= rx_shift_reg;
                        rx_done <= 1'b1;
                        rx_framing_error<=1'b0;
                    end
                    else 
                    begin
                        rx_framing_error<=1'b1;
                    end

                    rx_busy <= 1'b0;
                    rx_ps <= IDLE;
                end
                else
                    sample_count <= sample_count + 1'b1;
            end
        end

        default:
            rx_ps <= IDLE;

        endcase
    end
end

endmodule
