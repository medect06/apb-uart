// A shared clock ENABLE, never a generated clock.
// Each group of 16 tick intervals lasts exactly 16*div_int+div_frac clocks.
module baud_gen (
    input wire pclk, presetn, soft_rst, baud_wr,
    input wire [11:0] div_int,
    input wire [3:0] div_frac,
    output wire tick
);
    reg [11:0] cnt;
    reg [3:0] acc;
    wire [4:0] sum = {1'b0, acc} + {1'b0, div_frac};
    // Compare against L-1, so div_int=4095 with carry=1 fits in 12 bits.
    wire [11:0] terminal = sum[4] ? div_int : div_int - 12'd1;
    // No presetn here: every flop that uses tick (baud_gen, uart_tx, uart_rx) is
    // held by its async presetn reset, so gating tick again only put the rst_n
    // input on the data path. That path was the worst setup path at SS.
    assign tick = !soft_rst && !baud_wr && (cnt == terminal);
    always @(posedge pclk or negedge presetn) begin
        if (!presetn) begin
            cnt <= 12'd0;
            acc <= 4'd0;
        end else if (soft_rst || baud_wr) begin
            cnt <= 12'd0;
            acc <= 4'd0;
        end else if (tick) begin
            cnt <= 12'd0;
            acc <= sum[3:0];
        end else begin
            cnt <= cnt + 12'd1;
        end
    end
endmodule
