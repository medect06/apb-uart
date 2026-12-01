// Two-flop synchronizer; all serial inputs enter the pclk domain here.
module uart_sync_2ff #(
    parameter RESET_VALUE = 1'b1
) (
    input wire pclk, presetn, soft_rst,
    input wire async_in,
    output wire sync_out
);
    (* async_reg = "true" *) reg meta, sync_ff;
    always @(posedge pclk or negedge presetn) begin
        if (!presetn) begin
            meta <= RESET_VALUE;
            sync_ff <= RESET_VALUE;
        end else if (soft_rst) begin
            meta <= RESET_VALUE;
            sync_ff <= RESET_VALUE;
        end else begin
            meta <= async_in;
            sync_ff <= meta;
        end
    end
    assign sync_out = sync_ff;
endmodule
