`timescale 1ns/1ps

module core_boundary_tb;
    localparam [11:0] TXDATA = 'h000, RXDATA = 'h004, CFG = 'h008, CTRL = 'h00c,
                      STAT = 'h010, BAUD = 'h014, IER = 'h018;
    localparam integer CLOCK_NS = 40, DEFAULT_BIT_NS = 217 * CLOCK_NS;
    reg pclk = 0;
    always #(CLOCK_NS / 2) pclk = ~pclk;

    reg presetn = 1, psel = 0, penable = 0, pwrite = 0, rx = 1, cts_n = 0;
    reg [11:0] paddr = 0;
    reg [3:0] pstrb = 0;
    reg [31:0] pwdata = 0;
    wire pready, pslverr, tx, rts_n, irq;
    wire [31:0] prdata;
    integer param_a, param_b, param_c, cfg_word, baud_word, rate, delta_pct, phase_ns, payload, seed;
    realtime access_at;
    integer tx_falls = 0;
    realtime tx_last_fall_at, irq_change_at;
    always @(negedge tx) begin
        tx_falls++;
        tx_last_fall_at = $realtime;
    end
    always @(irq) irq_change_at = $realtime;

    apb_uart dut (
        .pclk(pclk), .presetn(presetn), .psel(psel), .penable(penable), .pwrite(pwrite),
        .paddr(paddr), .pstrb(pstrb), .pwdata(pwdata), .pready(pready),
        .pslverr(pslverr), .prdata(prdata), .rx(rx), .cts_n(cts_n), .tx(tx),
        .rts_n(rts_n), .irq(irq)
    );

    `include "report.svh"
    `include "uart.svh"

    // Based on the existing audit's falling-edge driver. The next call can
    // keep PSEL asserted and start SETUP on the falling edge after ACCESS.
    task automatic setup(input bit write_en, input [11:0] addr, input [31:0] value,
                         input [3:0] mask);
        @(negedge pclk);
        psel = 1;
        penable = 0;
        pwrite = write_en;
        paddr = addr;
        pwdata = value;
        pstrb = mask;
        #1;
        check(pready === 1'b1 && pslverr === 1'b0, "APB_SETUP",
              $sformatf("addr=%03h ready=%b error=%b", addr, pready, pslverr));
    endtask

    task automatic access_bus(output [31:0] value, output logic fault);
        @(negedge pclk);
        penable = 1;
        #(CLOCK_NS / 2 - 1);
        value = prdata;
        fault = pslverr;
        check(pready === 1'b1, "APB_READY", $sformatf("addr=%03h observed=%b", paddr, pready));
        @(posedge pclk);
        access_at = $realtime;
        #1;
    endtask

    task automatic release_bus;
        @(negedge pclk);
        psel = 0;
        penable = 0;
        #1;
        check(pready === 1'b1 && pslverr === 1'b0, "APB_IDLE",
              $sformatf("ready=%b error=%b", pready, pslverr));
    endtask

    task automatic transfer_held(input bit write_en, input [11:0] addr, input [31:0] data,
                            input [3:0] mask, input bit expected_error, output [31:0] value);
        logic fault;
        setup(write_en, addr, data, mask);
        access_bus(value, fault);
        check(fault === expected_error, "APB_ERROR",
              $sformatf("write=%b addr=%03h data=%08h mask=%h expected=%b observed=%b",
                        write_en, addr, data, mask, expected_error, fault));
    endtask

    task automatic transfer(input bit write_en, input [11:0] addr, input [31:0] data,
                            input [3:0] mask, input bit expected_error, output [31:0] value);
        transfer_held(write_en, addr, data, mask, expected_error, value);
        release_bus;
    endtask

    task automatic write_reg(input [11:0] addr, input [31:0] value);
        reg [31:0] ignored;
        transfer(1, addr, value, 15, 0, ignored);
    endtask

    task automatic read_reg(input [11:0] addr, output [31:0] value);
        transfer(0, addr, 0, 0, 0, value);
    endtask

    task automatic read_eq(input [11:0] addr, input [31:0] expected);
        reg [31:0] value;
        read_reg(addr, value);
        check(value === expected, "REG_VALUE",
              $sformatf("addr=%03h expected=%08h observed=%08h", addr, expected, value));
    endtask

    task automatic reset_hw;
        @(negedge pclk);
        psel = 0;
        penable = 0;
        #3 presetn = 0;
        #1;
        check(tx === 1'b1 && rts_n === 1'b1 && irq === 1'b0 &&
              pready === 1'b1 && pslverr === 1'b0, "ASYNC_RESET_PINS",
              $sformatf("tx=%b rts_n=%b irq=%b pready=%b pslverr=%b",
                        tx, rts_n, irq, pready, pslverr));
        rx = 1;
        cts_n = 0;
        repeat (3) @(negedge pclk);
        #3 presetn = 1;
        repeat (4) @(negedge pclk);
    endtask

    task automatic defaults;
        read_eq(STAT, 1);  // Read flags before the RXDATA side effect.
        read_eq(TXDATA, 0);
        read_eq(RXDATA, 0);
        read_eq(CFG, 0);
        read_eq(CTRL, 0);
        read_eq(BAUD, 'h900d);
        read_eq(IER, 0);
    endtask

    task automatic expect_rx(input integer cfg, input [7:0] expected,
                             input [31:0] expected_stat, input integer byte_index);
        reg [31:0] sample;
        read_reg(STAT, sample);
        check(sample === expected_stat, "RX_FLAGS",
              $sformatf("index=%0d expected=%08h observed=%08h", byte_index, expected_stat, sample));
        read_reg(RXDATA, sample);
        check(sample === {24'h0, data_value(cfg, expected)}, "RX_PAYLOAD",
              $sformatf("index=%0d expected=%02h observed=%08h",
                        byte_index, data_value(cfg, expected), sample));
        read_eq(STAT, expected_stat & 'h39);
    endtask

    task automatic wait_stat(input [31:0] mask, input [31:0] wanted, input realtime limit,
                             input string name, output [31:0] value, output realtime previous);
        realtime until_ns;
        until_ns = $realtime + limit;
        previous = -1.0;
        transfer_held(0, STAT, 0, 0, 0, value);
        while ((value & mask) !== wanted && $realtime < until_ns) begin
            previous = access_at;
            transfer_held(0, STAT, 0, 0, 0, value);
        end
        check((value & mask) === wanted, name,
              $sformatf("mask=%02h expected=%02h observed=%02h last_old_ns=%0.3f first_new_ns=%0.3f",
                        mask, wanted, value, previous, access_at));
        release_bus;
    endtask

    task automatic wait_tx_level(input bit level, input realtime limit, input string name);
        realtime end_at;
        end_at = $realtime + limit;
        while (tx !== level && $realtime < end_at) #5;
        check(tx === level, name, $sformatf("expected=%b observed=%b", level, tx));
    endtask

    task automatic prepare_state(input integer state_id);
        reg [31:0] value;
        write_reg(CFG, 'h03);
        write_reg(BAUD, 'h800d);
        write_reg(TXDATA, 'h55);
        case (state_id)
            1: begin
                write_reg(CTRL, 1);
                wait_tx_level(0, 2.0 * DEFAULT_BIT_NS, "ACTIVE_TX_LOW");
                read_eq(STAT, 0);
            end
            2: begin
                #(7);
                rx = 0;
                #(2 * DEFAULT_BIT_NS);
                read_reg(STAT, value);
                check(value === 9, "ACTIVE_RX", $sformatf("expected=09 observed=%08h", value));
            end
            3: begin
                write_reg(IER, 1);
                repeat (2) @(posedge pclk);
                #1;
                check(irq === 1, "ACTIVE_IRQ", $sformatf("observed=%b", irq));
            end
            4: begin
                cts_n = 1;
                repeat (4) @(negedge pclk);
                write_reg(CTRL, 1);
                read_eq(STAT, 0);
                check(tx === 1, "CTS_BLOCKED", $sformatf("observed=%b", tx));
            end
            default: ;
        endcase
    endtask

    `include "apb_cases.svh"
    `include "uart_cases.svh"

    task automatic run_case;
        reset_hw;
        case (case_id)
            "B1.01": hard_reset;
            "B1.02": register_mask;
            "B1.03": setup_access;
            "B2.01": invalid_address;
            "B2.02": readonly_register;
            "B2.03": busy_writes;
            "B2.04": configure_busy;
            "B2.05": invalid_baud;
            "B3.01", "B3.02", "B3.03": tx_matrix;
            "B3.04": idle_baud;
            "B3.05": tx_control;
            "B3.06": public_tx_done_window;
            "B4.01": rx_matrix;
            "B4.02": rx_glitch;
            "B4.03": rx_faults;
            "B4.04": rx_adjacent;
            "B4.05": rx_disable;
            "B4.06": rx_stop_complete;
            "B5.01": rx_overrun;
            "B5.02": rx_read_overlap;
            "B6.01": irq_sources;
            "B6.02": soft_reset;
            "B7.01", "B7.02": duplex;
            default: $fatal(1, "unknown core case %s", case_id);
        endcase
        release_bus;
        end_result;
    endtask

    initial begin
        read_identity;
        if (!$value$plusargs("a=%d", param_a) || !$value$plusargs("b=%d", param_b) ||
            !$value$plusargs("c=%d", param_c) || !$value$plusargs("cfg=%d", cfg_word) ||
            !$value$plusargs("code=%d", baud_word) || !$value$plusargs("rate=%d", rate) ||
            !$value$plusargs("delta=%d", delta_pct) || !$value$plusargs("phase=%d", phase_ns) ||
            !$value$plusargs("payload=%d", payload) || !$value$plusargs("seed=%d", seed))
            $fatal(1, "missing variant arguments");
        fork
            deadline;
            run_case;
        join
    end
endmodule
