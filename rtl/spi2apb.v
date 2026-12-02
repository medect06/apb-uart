// SPI mode 0, MSB first, 56 bits. All sequential logic uses pclk only.
module spi2apb (
    input wire pclk, presetn,
    input wire spi_cs_n, spi_sclk, spi_mosi,
    output wire spi_miso,
    output wire psel, penable,
    output reg pwrite,
    output reg [11:0] paddr,
    output wire [3:0] pstrb,
    output reg [31:0] pwdata,
    input wire pready, pslverr,
    input wire [31:0] prdata
);
    wire cs_s, sclk_s, mosi_s;
    uart_sync_2ff u_cs_sync (.pclk(pclk), .presetn(presetn), .soft_rst(1'b0),
        .async_in(spi_cs_n), .sync_out(cs_s));
    uart_sync_2ff #(.RESET_VALUE(1'b0)) u_sclk_sync (
        .pclk(pclk), .presetn(presetn), .soft_rst(1'b0),
        .async_in(spi_sclk), .sync_out(sclk_s));
    uart_sync_2ff #(.RESET_VALUE(1'b0)) u_mosi_sync (
        .pclk(pclk), .presetn(presetn), .soft_rst(1'b0),
        .async_in(spi_mosi), .sync_out(mosi_s));
    reg sclk_prev;
    wire rise = sclk_s && !sclk_prev;
    wire fall = !sclk_s && sclk_prev;
    reg [5:0] bit_count;
    reg [7:0] cmd_shift;
    reg [31:0] data_shift;
    reg cmd_err, request, miso_ff;
    wire [7:0] cmd = {cmd_shift[6:0], mosi_s};
    reg [31:0] read_data;
    reg apb_error;
    localparam [1:0] APB_IDLE=2'd0, APB_SETUP=2'd1, APB_ACCESS=2'd2;
    reg [1:0] apb_state;
    wire [5:0] miso_index = 6'd47 - bit_count;
    assign psel = (apb_state != APB_IDLE);
    assign penable = (apb_state == APB_ACCESS);
    assign pstrb = 4'hf;
    // No presetn here: miso_ff is cleared by the async reset, so MISO is already 0
    // during reset. Gating it again made a rst_n -> uo_out[2] input-to-output path.
    assign spi_miso = (!spi_cs_n && !cs_s) ? miso_ff : 1'b0;
    always @(posedge pclk or negedge presetn) begin
        if (!presetn) begin
            apb_state <= APB_IDLE;
            read_data <= 32'd0;
            apb_error <= 1'b0;
        end else begin
            case (apb_state)
                APB_IDLE: if (request) begin
                    apb_state <= APB_SETUP;
                    read_data <= 32'd0;
                    apb_error <= 1'b0;
                end
                APB_SETUP: apb_state <= APB_ACCESS;
                APB_ACCESS: if (pready) begin
                    read_data <= (!pwrite && !pslverr) ? prdata : 32'd0;
                    apb_error <= pslverr;
                    apb_state <= APB_IDLE;
                end
                default: apb_state <= APB_IDLE;
            endcase
        end
    end
    always @(posedge pclk or negedge presetn) begin
        if (!presetn) begin
            sclk_prev <= 1'b0;
            bit_count <= 6'd0;
            cmd_shift <= 8'd0;
            data_shift <= 32'd0;
            cmd_err <= 1'b0;
            request <= 1'b0;
            miso_ff <= 1'b0;
            pwrite <= 1'b0;
            paddr <= 12'd0;
            pwdata <= 32'd0;
        end else begin
            sclk_prev <= sclk_s;
            request <= 1'b0;
            if (cs_s) begin
                bit_count <= 6'd0;
                cmd_shift <= 8'd0;
                data_shift <= 32'd0;
                cmd_err <= 1'b0;
                miso_ff <= 1'b0;
            end else begin
                if (rise && (bit_count < 6'd56)) begin
                    bit_count <= bit_count + 6'd1;
                    if (bit_count < 6'd8) begin
                        cmd_shift <= cmd;
                        if (bit_count == 6'd7) begin
                            cmd_err <= |cmd[6:4];
                            pwrite <= cmd[7];
                            paddr <= {6'd0, cmd[3:0], 2'b00};
                            if (!(|cmd[6:4]) && !cmd[7]) request <= 1'b1;
                        end
                    end
                    if ((bit_count >= 6'd16) && (bit_count < 6'd48)) begin
                        data_shift <= {data_shift[30:0], mosi_s};
                        if ((bit_count == 6'd47) && pwrite && !cmd_err) begin
                            pwdata <= {data_shift[30:0], mosi_s};
                            request <= 1'b1;
                        end
                    end
                end
                if (fall) begin
                    miso_ff <= 1'b0;
                    if ((bit_count >= 6'd16) && (bit_count < 6'd48) && !pwrite && !cmd_err)
                        miso_ff <= read_data[miso_index[4:0]];
                    if (bit_count == 6'd54) miso_ff <= cmd_err;
                    if (bit_count == 6'd55) miso_ff <= !cmd_err && apb_error;
                end
            end
        end
    end
    wire unused_bits = |{cmd_shift[7], data_shift[31], miso_index[5]};
endmodule
