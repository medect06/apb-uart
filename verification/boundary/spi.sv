`timescale 1ns/1ps

module spi_boundary_tb;
    localparam integer CLOCK_NS = 40, BIT_NS = 217 * CLOCK_NS;
    localparam integer SPI_HALF_NS = 200, ABORT_HOLD_CLOCKS = 16;
    reg pclk = 0;
    always #(CLOCK_NS / 2) pclk = ~pclk;

    reg reset_n = 1, cs_n = 1, sclk = 0, mosi = 0, rx = 1;
    wire [7:0] uo, uio_out, uio_oe;
    wire tx = uo[0], rts_n = uo[1], miso = uo[2], tx_done = uo[3],
         rx_done = uo[4], parity_err = uo[5], irq = uo[6];
    integer param_a, param_b, phase_ns, delta_pct;
    realtime rx_done_rise, irq_rise;

    tt_um_hust_apb_uart dut (
        .ui_in({3'b0, mosi, sclk, cs_n, 1'b0, rx}), .uo_out(uo), .uio_in(8'b0),
        .uio_out(uio_out), .uio_oe(uio_oe), .ena(1'b1), .clk(pclk), .rst_n(reset_n)
    );

    always @(posedge rx_done) rx_done_rise = $realtime;
    always @(posedge irq) irq_rise = $realtime;
    `include "report.svh"
    `include "uart.svh"

    task automatic reset_wrapper;
        @(negedge pclk);
        #3 reset_n = 0;
        #1;
        check(uo === 8'h0b && uio_oe === 0 && uio_out === 0, "SPI_RESET_PINS",
              $sformatf("expected=0b observed=%02h uio_oe=%02h uio_out=%02h", uo, uio_oe, uio_out));
        repeat (4) @(negedge pclk);
        #3 reset_n = 1;
        repeat (4) @(negedge pclk);
    endtask

    // Adapted from review_tb's Mode 0 MSB-first driver. Count only rising
    // SCLK edges. Sample MISO 1 ns before each edge, after a full setup phase.
    task automatic spi_frame(input [7:0] cmd, input [31:0] value, input integer edges,
                             input integer expected_pending, output [55:0] observed);
        reg [55:0] sent;
        integer index;
        sent = {cmd, 8'h00, value, 8'h00};
        observed = 0;
        @(negedge pclk);
        #(phase_ns);
        cs_n = 0;
        for (index = 55; index > 55 - edges; index--) begin
            mosi = sent[index];
            #(SPI_HALF_NS - 1);
            observed[index] = miso;
            #1 sclk = 1;
            #(SPI_HALF_NS) sclk = 0;
        end
        if (edges < 56) begin
            #(ABORT_HOLD_CLOCKS * CLOCK_NS);
            if (expected_pending >= 0)
                check(rx_done === (expected_pending == 1), "SPI_RX_DONE_EDGE",
                      $sformatf("rises=%0d hold_pclk=%0d phase_ns=%0d expected=%0d observed=%b",
                                edges, ABORT_HOLD_CLOCKS, phase_ns, expected_pending, rx_done));
            $display("OBS SPI_ABORT cmd=%02h rises=%0d phase_ns=%0d hold_pclk=%0d rx_done=%b",
                     cmd, edges, phase_ns, ABORT_HOLD_CLOCKS, rx_done);
        end
        cs_n = 1;
        #1;
        check(miso === 0, "SPI_MISO_CS_HIGH",
              $sformatf("cmd=%02h rises=%0d observed=%b", cmd, edges, miso));
        #(4 * CLOCK_NS);
    endtask

    task automatic spi_expect(input [7:0] cmd, input [31:0] value, input [55:0] expected);
        reg [55:0] observed;
        spi_frame(cmd, value, 56, -1, observed);
        check(observed === expected, "SPI_ALL_SEVEN_BYTES",
              $sformatf("cmd=%02h data=%08h expected=%014h observed=%014h",
                        cmd, value, expected, observed));
        $display("OBS SPI_FRAME cmd=%02h phase_ns=%0d MOSI_data=%08h MISO=%014h",
                 cmd, phase_ns, value, observed);
    endtask

    task automatic wait_pin_done(input realtime limit, input string label_name);
        realtime timeout_at;
        timeout_at = $realtime + limit;
        while (rx_done !== 1 && $realtime < timeout_at) #(CLOCK_NS);
        check(rx_done === 1, label_name, $sformatf("rx_done=%b elapsed_limit_ns=%0.3f", rx_done, limit));
    endtask

    task automatic wait_irq(input bit expected, input realtime source_at, input string label_name);
        while (irq !== expected && $realtime < source_at + 2 * CLOCK_NS + 1) #1;
        check(irq === expected && (expected == 0 ||
              (irq_rise >= source_at && irq_rise <= source_at + 2 * CLOCK_NS)),
              label_name, $sformatf("expected=%b observed=%b source_ns=%0.3f irq_rise_ns=%0.3f",
                                    expected, irq, source_at, irq_rise));
    endtask

    task automatic spi_read_boundary;
        reg [55:0] ignored;
        spi_expect('h82, 3, 0);
        #7;
        send_rx(3, BIT_NS, 'ha5, 0, 0);
        check(rx_done === 1 && rts_n === 1, "SPI_PENDING_RX_PRECONDITION",
              $sformatf("rx_done=%b rts_n=%b", rx_done, rts_n));
        spi_frame('h01, 0, param_a, param_a == 7 ? 1 : 0, ignored);
        check(rx_done === (param_a == 7) && rts_n === (param_a == 7),
              "SPI_RX_DONE_AFTER_ABORT", $sformatf("rises=%0d rx_done=%b rts_n=%b", param_a, rx_done, rts_n));
        spi_expect('h04, 0, {16'b0, 32'h1 | (param_a == 7 ? 32'h2 : 32'h0), 8'b0});
        if (param_a == 8) begin
            #7;
            send_rx(3, BIT_NS, 'h5a, 0, 0);
        end
        spi_expect('h01, 0, {16'b0, (param_a == 7 ? 32'ha5 : 32'h5a), 8'b0});
        check(rx_done === 0 && rts_n === 0, "SPI_READBACK_POP",
              $sformatf("rx_done=%b rts_n=%b", rx_done, rts_n));
    endtask

    task automatic spi_write_boundary;
        reg [55:0] ignored;
        spi_expect('h85, 'h800d, 0);
        spi_expect('h05, 0, {16'b0, 32'h800d, 8'b0});
        spi_frame('h85, 'hc0a2, param_a, -1, ignored);
        spi_expect('h05, 0, {16'b0, (param_a == 47 ? 32'h800d : 32'hc0a2), 8'b0});
        // Write a different value with all 56 rises to verify recovery.
        spi_expect('h85, 'h900d, 0);
        spi_expect('h05, 0, {16'b0, 32'h900d, 8'b0});
    endtask

    task automatic spi_response;
        spi_expect('h05, 0, {16'b0, 32'h900d, 8'b0});
        spi_expect('h15, 0, 56'h00000000000002);
        spi_expect('h07, 0, 56'h00000000000001);
        spi_expect('h82, 3, 0);
        #7;
        send_rx(3, BIT_NS, 'ha5, 0, 0);
        check(rx_done === 1, "SPI_BAD_CMD_PENDING_SETUP", $sformatf("observed=%b", rx_done));
        spi_expect('h11, 0, 56'h00000000000002);
        check(rx_done === 1 && rts_n === 1, "SPI_BAD_CMD_PRESERVES_RX",
              $sformatf("rx_done=%b rts_n=%b", rx_done, rts_n));
        spi_expect('h01, 0, {16'b0, 32'ha5, 8'b0});
        check(rx_done === 0, "SPI_VALID_CMD_CONSUMES_RX", $sformatf("observed=%b", rx_done));
    endtask

    task automatic spi_duplex;
        reg [7:0] observed;
        bit received;
        realtime start_at, rx_start, finish_limit;
        spi_expect('h82, 3, 0);
        spi_expect('h86, 2, 0);
        spi_expect('h80, 'h96, 0);
        fork
            spi_expect('h83, 1, 0);
            begin
                decode_tx(3, BIT_NS, 35000, 0, received, start_at, observed);
                check(received && observed === 'h96, "SPI_TX_PAYLOAD",
                      $sformatf("expected=96 observed=%02h received=%b", observed, received));
            end
            begin
                #(16000 + phase_ns);
                rx_start = $realtime;
                send_rx(3, BIT_NS, 'h69, 0, 0);
            end
            begin
                wait_pin_done(13.0 * BIT_NS, "SPI_RX_DONE");
                wait_irq(1, rx_done_rise, "SPI_RX_IRQ_WITHIN_2");
            end
        join
        check(start_at >= rx_start - 9 * BIT_NS && start_at < rx_start + 10 * BIT_NS,
              "SPI_TX_RX_OVERLAP", $sformatf("TX_start_ns=%0.3f RX_start_ns=%0.3f", start_at, rx_start));
        finish_limit = $realtime + 2 * BIT_NS;
        while (tx_done !== 1 && $realtime < finish_limit) #(CLOCK_NS);
        check(tx_done === 1 && rx_done === 1 && irq === 1, "SPI_DUPLEX_FLAGS",
              $sformatf("tx_done=%b rx_done=%b irq=%b", tx_done, rx_done, irq));
        spi_expect('h04, 0, {16'b0, 32'h3, 8'b0});
        check(irq === 1, "SPI_STAT_PRESERVES_IRQ", $sformatf("observed=%b", irq));
        spi_expect('h01, 0, {16'b0, 32'h69, 8'b0});
        check(irq === 0 && rts_n === 0 && rx_done === 0, "SPI_RXDATA_CLEARS_IRQ",
              $sformatf("irq=%b rts_n=%b rx_done=%b", irq, rts_n, rx_done));
    endtask

    task automatic spi_adjacent;
        realtime period;
        period = BIT_NS / (1.0 + delta_pct / 100.0);
        spi_expect('h82, 'h1f, 0);
        #(phase_ns);
        fork
            begin
                send_rx('h1f, period, 'h35, 0, 0);
                send_rx('h1f, period, 'hca, 0, 0);
            end
            begin
                wait_pin_done(13.0 * period, "SPI_RX_ADJACENT_FIRST");
                spi_expect('h01, 0, {16'b0, 32'h35, 8'b0});
                check(rx_done === 0, "SPI_RX_FIRST_READ_BEFORE_SECOND",
                      $sformatf("delta=%0d rx_done=%b", delta_pct, rx_done));
                wait_pin_done(13.0 * period, "SPI_RX_ADJACENT_SECOND");
                spi_expect('h01, 0, {16'b0, 32'hca, 8'b0});
            end
        join
        spi_expect('h04, 0, {16'b0, 32'h1, 8'b0});
    endtask

    task automatic spi_overrun;
        spi_expect('h82, 'h1f, 0);
        spi_expect('h86, 4, 0);
        #7;
        send_rx('h1f, BIT_NS, 'h35, param_a, param_a ? 2 : 0);
        check(rx_done === 1 && parity_err === (param_a != 0) && irq === (param_a != 0),
              "SPI_A_FLAGS", $sformatf("rx_done=%b parity=%b irq=%b", rx_done, parity_err, irq));
        #(BIT_NS);
        send_rx('h1f, BIT_NS, 'hca, param_b, param_b ? 2 : 0);
        spi_expect('h04, 0, {16'b0, 32'h83 | (param_a ? 32'h44 : 32'h0), 8'b0});
        check(rx_done === 1 && parity_err === (param_a != 0) && irq === 1 && rts_n === 1,
              "SPI_OVERRUN_RETENTIVE_FLAGS",
              $sformatf("rx_done=%b parity=%b irq=%b rts_n=%b", rx_done, parity_err, irq, rts_n));
        spi_expect('h01, 0, {16'b0, 32'h35, 8'b0});
        spi_expect('h04, 0, {16'b0, 32'h1, 8'b0});
        check(rx_done === 0 && parity_err === 0 && irq === 0 && rts_n === 0,
              "SPI_OVERRUN_CLEARS", $sformatf("rx_done=%b parity=%b irq=%b rts_n=%b",
                                             rx_done, parity_err, irq, rts_n));
    endtask

    task automatic run_case;
        reset_wrapper;
        case (case_id)
            "SPI.01": spi_read_boundary;
            "SPI.02": spi_write_boundary;
            "SPI.03": spi_response;
            "SPI.04": spi_duplex;
            "SPI.05": spi_adjacent;
            "SPI.06": spi_overrun;
            default: $fatal(1, "unknown SPI case %0s", case_id);
        endcase
        end_result;
    endtask

    initial begin
        read_identity;
        if (!$value$plusargs("a=%d", param_a) || !$value$plusargs("b=%d", param_b) ||
            !$value$plusargs("phase=%d", phase_ns) || !$value$plusargs("delta=%d", delta_pct))
            $fatal(1, "missing wrapper variant arguments");
        if (phase_ns < 1 || phase_ns > 39 || phase_ns == 20)
            $fatal(1, "SPI phase must avoid pclk edges");
        fork
            deadline;
            run_case;
        join
    end
endmodule
