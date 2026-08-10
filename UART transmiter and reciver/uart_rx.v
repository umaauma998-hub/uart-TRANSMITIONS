module uart_rx #(
    parameter CLK_FREQ = 10_000_000,
    parameter BAUD_RATE = 1_000_000
)(
    input  wire       clk,
    input  wire       rst,
    input  wire       rx,

    output reg [7:0]  rx_data,
    output reg        rx_valid
);

localparam integer CLKS_PER_BIT = CLK_FREQ / BAUD_RATE;
localparam integer HALF_BIT = CLKS_PER_BIT / 2;

reg [31:0] clk_count;
reg [3:0]  bit_index;
reg [7:0]  data_reg;
reg        receiving;

always @(posedge clk or posedge rst) begin

    if (rst) begin
        clk_count <= 0;
        bit_index <= 0;
        data_reg  <= 0;
        rx_data   <= 0;
        rx_valid  <= 0;
        receiving <= 0;
    end

    else begin

        rx_valid <= 0;

        if (!receiving) begin

            if (rx == 1'b0) begin
                receiving <= 1'b1;
                clk_count <= HALF_BIT;
                bit_index <= 0;
            end

        end

        else begin

            if (clk_count < CLKS_PER_BIT - 1) begin
                clk_count <= clk_count + 1;
            end

            else begin

                clk_count <= 0;

                if (bit_index < 8) begin
                    data_reg[bit_index] <= rx;
                    bit_index <= bit_index + 1;
                end

                else begin
                    rx_data   <= data_reg;
                    rx_valid  <= 1'b1;
                    receiving <= 1'b0;
                    bit_index <= 0;
                end
            end
        end
    end
end

endmodule