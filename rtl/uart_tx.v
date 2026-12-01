module uart_tx (
    input wire pclk, presetn, soft_rst, tick,
    input wire cts_s, start, tx_dis,
    input wire [7:0] tx_data,
    input wire [1:0] data_bits,
    input wire stop_bits, parity_en, parity_type,
    output reg tx,
    output wire tx_done
);
    localparam [2:0] IDLE=3'd0, WAIT_CTS=3'd1, START=3'd2,
                     DATA=3'd3, PARITY=3'd4, STOP=3'd5;
    reg [2:0] state;
    reg [3:0] tick_cnt, bit_idx;
    reg [7:0] shift_reg;
    reg parity_bit, stop_idx;
    wire [3:0] nbits = 4'd5 + {2'd0, data_bits};
    reg [7:0] masked_data;
    always @(data_bits or tx_data) begin
        case (data_bits)
            2'd0: masked_data = {3'd0, tx_data[4:0]};
            2'd1: masked_data = {2'd0, tx_data[5:0]};
            2'd2: masked_data = {1'b0, tx_data[6:0]};
            default: masked_data = tx_data;
        endcase
    end
    assign tx_done = (state == IDLE);
    always @(posedge pclk or negedge presetn) begin
        if (!presetn) begin
            state <= IDLE;
            tx <= 1'b1;
            tick_cnt <= 4'd0;
            bit_idx <= 4'd0;
            shift_reg <= 8'd0;
            parity_bit <= 1'b0;
            stop_idx <= 1'b0;
        end else if (soft_rst) begin
            state <= IDLE;
            tx <= 1'b1;
            tick_cnt <= 4'd0;
            bit_idx <= 4'd0;
            shift_reg <= 8'd0;
            parity_bit <= 1'b0;
            stop_idx <= 1'b0;
        end else begin
            case (state)
                // IDLE. Encodings 6 and 7 are unused; they land here and return to IDLE,
                // because start is never granted while tx_done = 0 (E3).
                default: begin
                    tx <= 1'b1;
                    state <= IDLE;
                    if (start && !tx_dis) begin
                        shift_reg <= masked_data;
                        parity_bit <= (^masked_data) ^ !parity_type;
                        state <= WAIT_CTS;
                    end
                end
                WAIT_CTS: begin
                    // Start on a tick boundary: even the start bit lasts 16 ticks.
                    if (tick && !cts_s) begin
                        tx <= 1'b0;
                        tick_cnt <= 4'd0;
                        bit_idx <= 4'd0;
                        stop_idx <= 1'b0;
                        state <= START;
                    end
                end
                START, DATA, PARITY, STOP: begin
                    if (tick) begin
                        tick_cnt <= tick_cnt + 4'd1;
                        if (tick_cnt == 4'd15) begin
                            bit_idx <= bit_idx + 4'd1;
                            case (state)
                                START: begin
                                    tx <= shift_reg[0];
                                    shift_reg <= {1'b0, shift_reg[7:1]};
                                    state <= DATA;
                                end
                                DATA: begin
                                    if (bit_idx == nbits) begin
                                        tx <= parity_en ? parity_bit : 1'b1;
                                        state <= parity_en ? PARITY : STOP;
                                    end else begin
                                        tx <= shift_reg[0];
                                        shift_reg <= {1'b0, shift_reg[7:1]};
                                    end
                                end
                                PARITY: begin tx <= 1'b1; state <= STOP; end
                                default: begin // STOP: the enclosing arm admits no fifth state
                                    if (stop_bits && !stop_idx) stop_idx <= 1'b1;
                                    else state <= IDLE;
                                end
                            endcase
                        end
                    end
                end
            endcase
        end
    end
endmodule
