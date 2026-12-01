module apb_regs (
    input wire pclk, presetn,
    input wire psel, penable, pwrite,
    input wire [11:0] paddr,
    input wire [3:0] pstrb,
    input wire [31:0] pwdata,
    output wire pready, pslverr,
    output wire [31:0] prdata,
    input wire tx_done, rx_busy, rx_valid,
    input wire [7:0] rx_data,
    input wire rx_parity_err, rx_frame_err,
    output reg [7:0] tx_data,
    output wire [1:0] data_bits,
    output wire stop_bits, parity_en, parity_type, tx_dis, rx_dis,
    output wire [11:0] div_int,
    output wire [3:0] div_frac,
    output wire start, soft_rst, baud_wr,
    output reg rx_done, parity_err, frame_err, overrun,
    output reg irq
);
    reg [6:0] cfg;
    reg [15:0] baud;
    reg [2:0] ier;
    reg [7:0] rxdata;
    reg reset_hold;
    wire txdata_wr, cfg_wr, ier_wr, rxdata_rd, soft_req;
    wire [15:0] baud_next;
    reg [31:0] reg_rdata;
    assign {rx_dis, tx_dis, parity_type, parity_en, stop_bits, data_bits} = cfg;
    assign {div_frac, div_int} = baud;
    assign soft_rst = soft_req || reset_hold;
    uart_apb_decode u_apb_if (
        .presetn(presetn), .reset_hold(reset_hold),
        .psel(psel), .penable(penable), .pwrite(pwrite), .paddr(paddr),
        .pstrb(pstrb), .pwdata(pwdata), .tx_done(tx_done), .rx_busy(rx_busy),
        .baud(baud), .reg_rdata(reg_rdata), .pready(pready), .pslverr(pslverr),
        .prdata(prdata), .txdata_wr(txdata_wr), .cfg_wr(cfg_wr),
        .baud_wr(baud_wr), .ier_wr(ier_wr), .rxdata_rd(rxdata_rd),
        .start(start), .soft_req(soft_req), .baud_next(baud_next)
    );
    always @(paddr or tx_data or rxdata or cfg or overrun or frame_err or
             rx_dis or tx_dis or rx_busy or parity_err or rx_done or tx_done or
             baud or ier) begin
        reg_rdata = 32'd0;
        case (paddr)
            12'h000: reg_rdata = {24'd0, tx_data};
            12'h004: reg_rdata = {24'd0, rxdata};
            12'h008: reg_rdata = {25'd0, cfg};
            12'h00c: reg_rdata = 32'd0;
            12'h010: reg_rdata = {24'd0, overrun, frame_err, rx_dis,
                                  tx_dis, rx_busy, parity_err, rx_done, tx_done};
            12'h014: reg_rdata = {16'd0, baud};
            12'h018: reg_rdata = {29'd0, ier};
            default: reg_rdata = 32'd0;
        endcase
    end
    always @(posedge pclk or negedge presetn) begin
        if (!presetn) reset_hold <= 1'b0;
        else reset_hold <= soft_req;
    end
    always @(posedge pclk or negedge presetn) begin
        if (!presetn) begin
            tx_data <= 8'd0;
            cfg <= 7'd0;
            baud <= 16'h900d;
            ier <= 3'd0;
            rxdata <= 8'd0;
            rx_done <= 1'b0;
            parity_err <= 1'b0;
            frame_err <= 1'b0;
            overrun <= 1'b0;
            irq <= 1'b0;
        end else if (soft_rst) begin
            tx_data <= 8'd0;
            cfg <= 7'd0;
            baud <= 16'h900d;
            ier <= 3'd0;
            rxdata <= 8'd0;
            rx_done <= 1'b0;
            parity_err <= 1'b0;
            frame_err <= 1'b0;
            overrun <= 1'b0;
            irq <= 1'b0;
        end else begin
            if (txdata_wr) tx_data <= pwdata[7:0];
            if (cfg_wr) cfg <= pwdata[6:0];
            if (baud_wr) baud <= baud_next;
            if (ier_wr) ier <= pwdata[2:0];
            if (rxdata_rd) begin
                rx_done <= 1'b0;
                parity_err <= 1'b0;
                frame_err <= 1'b0;
                overrun <= 1'b0;
            end
            // A simultaneous read consumes the old byte; the new byte is kept.
            // Hardware events win over software flag clearing.
            if (rx_valid) begin
                if (!rx_done || rxdata_rd) begin
                    rxdata <= rx_data;
                    rx_done <= 1'b1;
                    parity_err <= rx_parity_err;
                    frame_err <= rx_frame_err;
                end else begin
                    overrun <= 1'b1;
                end
            end
            irq <= (ier[0] && tx_done) || (ier[1] && rx_done) ||
                   (ier[2] && (parity_err || frame_err || overrun));
        end
    end
endmodule
