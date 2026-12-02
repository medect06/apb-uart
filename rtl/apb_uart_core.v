// Shared implementation. Status taps serve only the Tiny Tapeout wrapper;
// apb_uart exposes exactly the 16 ports specified by the assignment.
module apb_uart_core (
    input wire pclk, presetn, psel, penable, pwrite,
    input wire [11:0] paddr,
    input wire [3:0] pstrb,
    input wire [31:0] pwdata,
    output wire pready, pslverr,
    output wire [31:0] prdata,
    input wire rx, cts_n,
    output wire tx, rts_n, irq,
    output wire tx_done, rx_done, parity_err
);
    wire rx_s, cts_s, tick, start, soft_rst, baud_wr;
    wire [7:0] tx_data, rx_data;
    wire [1:0] data_bits;
    wire stop_bits, parity_en, parity_type, tx_dis, rx_dis;
    wire [11:0] div_int;
    wire [3:0] div_frac;
    wire rx_valid, rx_busy, rx_parity_err, rx_frame_err;
    wire unused_frame_err, unused_overrun;
    uart_sync_2ff u_rx_sync (
        .pclk(pclk), .presetn(presetn), .soft_rst(soft_rst),
        .async_in(rx), .sync_out(rx_s)
    );
    uart_sync_2ff u_cts_sync (
        .pclk(pclk), .presetn(presetn), .soft_rst(soft_rst),
        .async_in(cts_n), .sync_out(cts_s)
    );
    apb_regs u_apb_regs (
        .pclk(pclk), .presetn(presetn), .psel(psel), .penable(penable),
        .pwrite(pwrite), .paddr(paddr), .pstrb(pstrb), .pwdata(pwdata),
        .pready(pready), .pslverr(pslverr), .prdata(prdata),
        .tx_done(tx_done), .rx_busy(rx_busy), .rx_valid(rx_valid),
        .rx_data(rx_data), .rx_parity_err(rx_parity_err), .rx_frame_err(rx_frame_err),
        .tx_data(tx_data), .data_bits(data_bits), .stop_bits(stop_bits),
        .parity_en(parity_en), .parity_type(parity_type), .tx_dis(tx_dis), .rx_dis(rx_dis),
        .div_int(div_int), .div_frac(div_frac), .start(start), .soft_rst(soft_rst),
        .baud_wr(baud_wr), .rx_done(rx_done), .parity_err(parity_err),
        .frame_err(unused_frame_err), .overrun(unused_overrun), .irq(irq)
    );
    baud_gen u_baud_gen (
        .pclk(pclk), .presetn(presetn), .soft_rst(soft_rst), .baud_wr(baud_wr),
        .div_int(div_int), .div_frac(div_frac), .tick(tick)
    );
    uart_tx u_uart_tx (
        .pclk(pclk), .presetn(presetn), .soft_rst(soft_rst), .tick(tick),
        .cts_s(cts_s), .start(start), .tx_dis(tx_dis), .tx_data(tx_data),
        .data_bits(data_bits), .stop_bits(stop_bits), .parity_en(parity_en),
        .parity_type(parity_type), .tx(tx), .tx_done(tx_done)
    );
    uart_rx u_uart_rx (
        .pclk(pclk), .presetn(presetn), .soft_rst(soft_rst), .tick(tick),
        .rx_s(rx_s), .rx_dis(rx_dis), .rx_done(rx_done),
        .data_bits(data_bits), .stop_bits(stop_bits), .parity_en(parity_en),
        .parity_type(parity_type), .rx_data(rx_data), .rx_valid(rx_valid),
        .parity_err(rx_parity_err), .frame_err(rx_frame_err), .rx_busy(rx_busy), .rts_n(rts_n)
    );
endmodule
