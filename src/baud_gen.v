`timescale 1ns/1ps
`default_nettype none

// Fractional 16x UART tick generator, synchronous to pclk.
// div_int_i must be nonzero and configuration stable while enabled.
// load_i restarts phase; disabling or a zero divisor suppresses ticks.
// First enabled edge after restart emits a tick. tick_o is a clock enable.
module baud_gen (
    input  wire        pclk,
    input  wire        presetn,
    input  wire        enable_i,
    input  wire        load_i,
    input  wire [11:0] div_int_i,
    input  wire [3:0]  div_frac_i,
    output reg         tick_o
);
    reg [11:0] remaining;
    reg [3:0] fraction;
    wire [4:0] sum = {1'b0, fraction} + {1'b0, div_frac_i};
    // Store L-1 so the longest interval (4096 clocks) fits in 12 bits.
    wire [11:0] reload_count = div_int_i - 12'd1 + {11'd0, sum[4]};

    always @(posedge pclk or negedge presetn) begin
        if (!presetn) begin
            remaining <= 12'd0;
            fraction <= 4'd0;
            tick_o <= 1'b0;
        end else begin
            tick_o <= 1'b0;
            if (load_i || !enable_i || (div_int_i == 12'd0)) begin
                remaining <= 12'd0;
                fraction <= 4'd0;
            end else if (remaining == 12'd0) begin
                tick_o <= 1'b1;
                remaining <= reload_count;
                fraction <= sum[3:0];
            end else begin
                remaining <= remaining - 12'd1;
            end
        end
    end
endmodule

`default_nettype wire
