module uart_rx (
    input wire pclk, presetn, soft_rst, tick,
    input wire rx_s, rx_dis, rx_done,
    input wire [1:0] data_bits,
    input wire stop_bits, parity_en, parity_type,
    output wire [7:0] rx_data,
    output reg rx_valid, parity_err, frame_err,
    output wire rx_busy, rts_n
);
    localparam [2:0] IDLE=3'd0, START=3'd1, DATA=3'd2,
                     PARITY=3'd3, STOP=3'd4;
    reg [2:0] state;
    reg [3:0] tick_cnt, bit_idx;
    reg [7:0] shift_reg;
    reg rx_prev, parity_acc, stop_idx, reset_guard;
    wire [3:0] nbits = 4'd5 + {2'd0, data_bits};
    wire [3:0] data_idx = bit_idx - 4'd1;
    assign rx_data = shift_reg;
    wire last_stop = !stop_bits || stop_idx;
    // rx_valid covers the pclk between leaving STOP and rx_done rising (SI-08).
    assign rx_busy = (state == DATA) || (state == PARITY) || (state == STOP) ||
                     ((state == START) && (tick_cnt > 4'd8)) || rx_valid;
    assign rts_n = reset_guard || rx_dis || rx_done;
    always @(posedge pclk or negedge presetn) begin
        if (!presetn) begin
            state <= IDLE;
            tick_cnt <= 4'd0;
            bit_idx <= 4'd0;
            shift_reg <= 8'd0;
            rx_prev <= 1'b1;
            parity_acc <= 1'b0;
            stop_idx <= 1'b0;
            rx_valid <= 1'b0;
            parity_err <= 1'b0;
            frame_err <= 1'b0;
            reset_guard <= 1'b1;
        end else if (soft_rst) begin
            state <= IDLE;
            tick_cnt <= 4'd0;
            bit_idx <= 4'd0;
            shift_reg <= 8'd0;
            rx_prev <= 1'b1;
            parity_acc <= 1'b0;
            stop_idx <= 1'b0;
            rx_valid <= 1'b0;
            parity_err <= 1'b0;
            frame_err <= 1'b0;
            reset_guard <= 1'b1;
        end else begin
            reset_guard <= 1'b0;
            rx_valid <= 1'b0;
            if (rx_dis) begin
                state <= IDLE;
                rx_prev <= rx_s;
            end else if (tick) begin
                rx_prev <= rx_s;
                if (state == IDLE) begin
                    if (rx_prev && !rx_s) begin
                        state <= START;
                        // The next tick is tick 1; sample exactly eight ticks later.
                        tick_cnt <= 4'd1;
                        bit_idx <= 4'd0;
                        shift_reg <= 8'd0;
                        parity_acc <= 1'b0;
                        parity_err <= 1'b0;
                        frame_err <= 1'b0;
                        stop_idx <= 1'b0;
                    end
                end else begin
                    tick_cnt <= tick_cnt + 4'd1;
                    // The last stop is sampled one tick early: the start edge is seen
                    // up to one tick late, so rx_done meets the SI-08 window.
                    if ((state == STOP) && last_stop && (tick_cnt == 4'd7)) begin
                        frame_err <= frame_err || !rx_s;
                        rx_valid <= 1'b1;
                        state <= IDLE;
                    end
                    if (tick_cnt == 4'd8) begin
                        case (state)
                            START: if (rx_s) state <= IDLE;
                            DATA: begin
                                shift_reg[data_idx[2:0]] <= rx_s;
                                parity_acc <= parity_acc ^ rx_s;
                            end
                            PARITY: parity_err <= (rx_s != (parity_acc ^ !parity_type));
                            default: // STOP (first of two): IDLE is never here, 5..7 unused
                                frame_err <= frame_err || !rx_s;
                        endcase
                    end
                    if (tick_cnt == 4'd15) begin
                        bit_idx <= bit_idx + 4'd1;
                        case (state)
                            START: state <= DATA;
                            DATA: if (bit_idx == nbits) state <= parity_en ? PARITY : STOP;
                            PARITY: state <= STOP;
                            default: stop_idx <= 1'b1; // STOP
                        endcase
                    end
                end
            end
        end
    end
    wire unused_data_idx = data_idx[3];
endmodule
