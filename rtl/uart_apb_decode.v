// APB4 decode and E1-E5 checking. No state changes on an erroneous transfer.
module uart_apb_decode (
    input wire presetn, reset_hold,
    input wire psel, penable, pwrite,
    input wire [11:0] paddr,
    input wire [3:0] pstrb,
    input wire [31:0] pwdata,
    input wire tx_done, rx_busy,
    input wire [15:0] baud,
    input wire [31:0] reg_rdata,
    output wire pready,
    output reg pslverr,
    output wire [31:0] prdata,
    output wire txdata_wr, cfg_wr, baud_wr, ier_wr,
    output wire rxdata_rd, start, soft_req,
    output wire [15:0] baud_next
);
    wire access_en = presetn && !reset_hold && psel && penable;
    wire valid_addr = (paddr == 12'h000) || (paddr == 12'h004) ||
                      (paddr == 12'h008) || (paddr == 12'h00c) ||
                      (paddr == 12'h010) || (paddr == 12'h014) ||
                      (paddr == 12'h018);
    wire reset_cmd = pwrite && (paddr == 12'h00c) && pstrb[1] && pwdata[8];
    assign baud_next = {pstrb[1] ? pwdata[15:8] : baud[15:8],
                        pstrb[0] ? pwdata[7:0] : baud[7:0]};
    assign pready = 1'b1;
    always @(access_en or reset_cmd or valid_addr or pwrite or paddr or
             tx_done or pstrb or pwdata or rx_busy or baud_next) begin
        pslverr = 1'b0;
        if (access_en && !reset_cmd) begin
            if (!valid_addr) pslverr = 1'b1; // E1, including unaligned addresses
            else if (pwrite) begin
                if ((paddr == 12'h004) || (paddr == 12'h010))
                    pslverr = 1'b1; // E2, even with pstrb=0
                else if (!tx_done &&
                         (((paddr == 12'h000) && pstrb[0]) ||
                          ((paddr == 12'h00c) && pstrb[0] && pwdata[0])))
                    pslverr = 1'b1; // E3
                else if ((!tx_done || rx_busy) &&
                         (((paddr == 12'h008) && pstrb[0]) ||
                          ((paddr == 12'h014) && (|pstrb[1:0]))))
                    pslverr = 1'b1; // E4
                else if ((paddr == 12'h014) && (baud_next[11:0] == 12'd0))
                    pslverr = 1'b1; // E5, check the merged byte lanes
            end
        end
    end
    wire write_ok = access_en && pwrite && !pslverr && !reset_cmd;
    assign txdata_wr = write_ok && (paddr == 12'h000) && pstrb[0];
    assign cfg_wr = write_ok && (paddr == 12'h008) && pstrb[0];
    assign baud_wr = write_ok && (paddr == 12'h014) && (|pstrb[1:0]);
    assign ier_wr = write_ok && (paddr == 12'h018) && pstrb[0];
    assign start = write_ok && (paddr == 12'h00c) && pstrb[0] && pwdata[0];
    assign soft_req = access_en && reset_cmd;
    assign rxdata_rd = access_en && !pwrite && (paddr == 12'h004) && !pslverr;
    assign prdata = (access_en && !pwrite && !pslverr) ? reg_rdata : 32'd0;
    // Reserved input bits intentionally have no effect.
    wire unused_pwdata = |{pwdata[31:16], pwdata[7:1]};
endmodule
