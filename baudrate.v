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
