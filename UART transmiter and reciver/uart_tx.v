module uart_tx #(
    parameter CLK_FREQ  = 10_000_000,
    parameter BAUD_RATE  = 1_000_000
)(
    input  wire       clk,
    input  wire       rst,
    input  wire       tx_start,
    input  wire [7:0] tx_data,

    output reg        tx,
    output reg        tx_busy
);

localparam integer CLKS_PER_BIT = CLK_FREQ / BAUD_RATE;

reg [3:0]  bit_index;
reg [7:0]  data_reg;
reg [31:0] clk_count;

always @(posedge clk or posedge rst) begin

    if (rst) begin
        tx        <= 1'b1;
        tx_busy   <= 1'b0;
        bit_index <= 4'd0;
        data_reg  <= 8'd0;
        clk_count <= 32'd0;
    end

    else begin

        if (!tx_busy) begin

            tx <= 1'b1;
            clk_count <= 0;
            bit_index <= 0;

            if (tx_start) begin
                tx_busy  <= 1'b1;
                data_reg <= tx_data;
                tx       <= 1'b0;       // Start bit
            end
        end

        else begin

            if (clk_count < CLKS_PER_BIT - 1) begin
                clk_count <= clk_count + 1;
            end

            else begin

                clk_count <= 0;

                if (bit_index < 8) begin
                    tx <= data_reg[bit_index];
                    bit_index <= bit_index + 1;
                end

                else begin
                    tx <= 1'b1;         // Stop bit
                    tx_busy <= 1'b0;
                    bit_index <= 0;
                end
            end
        end
    end
end

endmodule