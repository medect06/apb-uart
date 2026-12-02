realtime tx_edges [0:15];
integer measured_edges = 0;
bit measuring_tx = 0;

always @(tx) begin
    if (measuring_tx && measured_edges < 16) begin
        tx_edges[measured_edges] = $realtime;
        measured_edges++;
    end
end

task automatic transmit(input integer cfg, input realtime period, input [7:0] payload,
                         input bit public_window, output realtime actual_start);
    reg [31:0] stat;
    reg [7:0] observed;
    bit received;
    realtime previous, expected_end, limit;
    write_reg(TXDATA, payload);
    actual_start = -1;
    fork
        begin
            decode_tx(cfg, period, 2.0 * period, 0, received, actual_start, observed);
            check(received && observed === data_value(cfg, payload), "TX_PAYLOAD",
                  $sformatf("index=0 expected=%02h observed=%02h received=%b",
                            data_value(cfg, payload), observed, received));
        end
        begin
            // The first following STAT is the next genuine ACCESS.
            transfer_held(1, CTRL, 1, 15, 0, stat);
            transfer_held(0, STAT, 0, 0, 0, stat);
            check(stat[0] === 0, "TX_DONE_START_CLEARED", $sformatf("STAT=%08h", stat));
            release_bus;
            wait_tx_level(0, 2.0 * period, "TX_DONE_REFERENCE_START");
            expected_end = tx_last_fall_at + frame_bits(cfg) *
                           (public_window ? 1.0e9 / 115200.0 : period);
            // Keep the 80 ns cadence, starting shortly before the final stop
            // center so an early done remains observable with idle-high TX.
            limit = expected_end - (0.65 * period);
            if ($realtime < limit) #(limit - $realtime);
            wait_stat(1, 1, 2.0 * period + 300, "TX_DONE_COMPLETES", stat, previous);
            if (public_window)
                check(access_at >= expected_end - 80 && access_at <= expected_end + 240,
                      "P3_2_TX_DONE_WINDOW",
                      $sformatf("expected_end_ns=%0.3f last_busy_ns=%0.3f first_done_ns=%0.3f",
                                expected_end, previous, access_at));
            else
                check(previous > 0 && access_at >= expected_end &&
                      access_at <= expected_end + 120 &&
                      previous >= expected_end - 120 && previous <= expected_end,
                      "TX_STOP_DURATION",
                      $sformatf("expected_end_ns=%0.3f last_busy_ns=%0.3f first_done_ns=%0.3f",
                                expected_end, previous, access_at));
            $display("OBS TX_DONE expected_end_ns=%0.3f last_busy_ns=%0.3f first_done_ns=%0.3f",
                     expected_end, previous, access_at);
        end
    join
endtask

task automatic verify_baud_edges(input integer cfg, input integer nominal,
                                  input integer exact_clocks);
    realtime observed_ns, measured_rate, expected_ns;
    expected_ns = exact_clocks * CLOCK_NS;
    check(measured_edges >= data_bits(cfg) + 1, "TX_BAUD_EDGE_COUNT",
          $sformatf("minimum=%0d observed=%0d", data_bits(cfg) + 1, measured_edges));
    for (integer index = 1; index <= data_bits(cfg) && index < measured_edges; index++) begin
        observed_ns = tx_edges[index] - tx_edges[index - 1];
        measured_rate = 1.0e9 / observed_ns;
        check(observed_ns == expected_ns, "TX_BAUD_CLOCKS",
              $sformatf("edge=%0d expected_ns=%0.3f observed_ns=%0.3f",
                        index, expected_ns, observed_ns));
        if (nominal > 0)
            check(measured_rate >= 0.99 * nominal && measured_rate <= 1.01 * nominal,
                  "TX_BAUD_NOMINAL", $sformatf("edge=%0d nominal=%0d observed=%0.3f",
                                              index, nominal, measured_rate));
    end
    if (measured_edges > 1)
        $display("OBS TX_BAUD clocks=%0.3f nominal=%0d measured_rate=%0.3f measured_edges=%0d",
                 (tx_edges[1] - tx_edges[0]) / CLOCK_NS, nominal,
                 1.0e9 / (tx_edges[1] - tx_edges[0]), measured_edges);
endtask

task automatic tx_matrix;
    realtime start_at;
    write_reg(CFG, cfg_word);
    write_reg(BAUD, baud_word);
    read_eq(BAUD, baud_word);
    measuring_tx = payload == 'h55;
    measured_edges = 0;
    transmit(cfg_word, CLOCK_NS * bit_clocks(baud_word), payload, 0, start_at);
    measuring_tx = 0;
    if (payload == 'h55) verify_baud_edges(cfg_word, rate, bit_clocks(baud_word));
endtask

task automatic idle_baud;
    realtime start_at;
    write_reg(CFG, 3);
    measured_edges = 0;
    measuring_tx = 1;
    transmit(3, 217.0 * CLOCK_NS, 'h55, 0, start_at);
    measuring_tx = 0;
    verify_baud_edges(3, 115200, 217);
    write_reg(BAUD, 'h800d);
    read_eq(BAUD, 'h800d);
    measured_edges = 0;
    measuring_tx = 1;
    transmit(3, 216.0 * CLOCK_NS, 'h55, 0, start_at);
    measuring_tx = 0;
    verify_baud_edges(3, 115200, 216);
endtask

task automatic tx_control;
    reg [31:0] stat;
    reg [7:0] observed;
    integer before_falls;
    bit received;
    realtime start_at, previous;
    write_reg(CFG, param_a == 1 ? 'h23 : 3);
    before_falls = tx_falls;
    write_reg(TXDATA, 'h96);
    #(2 * DEFAULT_BIT_NS);
    check(tx_falls == before_falls && tx === 1, "TXDATA_DOES_NOT_START",
          $sformatf("tx=%b added_falls=%0d", tx, tx_falls - before_falls));
    read_eq(STAT, param_a == 1 ? 'h11 : 1);
    if (param_a == 1) begin
        write_reg(CTRL, 1);
        #(11 * DEFAULT_BIT_NS);
        check(tx_falls == before_falls && tx === 1, "TX_DISABLE",
              $sformatf("tx=%b added_falls=%0d", tx, tx_falls - before_falls));
        read_eq(STAT, 'h11);
        write_reg(CFG, 3);
    end
    if (param_a == 2) begin
        cts_n = 1;
        repeat (4) @(negedge pclk);
        write_reg(CTRL, 1);
        read_eq(STAT, 0);
        #(3 * DEFAULT_BIT_NS);
        check(tx_falls == before_falls && tx === 1, "TX_CTS_WAIT",
              $sformatf("tx=%b added_falls=%0d", tx, tx_falls - before_falls));
        fork
            begin
                cts_n = 0;
                wait_tx_level(0, DEFAULT_BIT_NS, "TX_CTS_RELEASE");
                #(3.5 * DEFAULT_BIT_NS);
                cts_n = 1;
                wait_stat(1, 1, 10.0 * DEFAULT_BIT_NS, "TX_CTS_MIDFRAME_DONE", stat, previous);
            end
            begin
                decode_tx(3, DEFAULT_BIT_NS, 2.0 * DEFAULT_BIT_NS, 0, received, start_at, observed);
                check(received && observed === 'h96, "TX_CTS_MIDFRAME_PAYLOAD",
                      $sformatf("expected=96 observed=%02h received=%b", observed, received));
            end
        join
        cts_n = 0;
    end else
        transmit(3, DEFAULT_BIT_NS, 'h96, 0, start_at);
    transmit(3, DEFAULT_BIT_NS, 'h69, 0, start_at);
endtask

task automatic public_tx_done_window;
    realtime start_at;
    write_reg(CFG, cfg_word);
    transmit(cfg_word, DEFAULT_BIT_NS, 'h55, 1, start_at);
endtask

task automatic rx_matrix;
    realtime period;
    period = CLOCK_NS * bit_clocks(baud_word) / (1.0 + delta_pct / 100.0);
    write_reg(CFG, cfg_word);
    write_reg(BAUD, baud_word);
    #(phase_ns);
    $display("OBS RX start_ns=%0.3f external_bit_ns=%0.3f", $realtime, period);
    send_rx(cfg_word, period, payload, 0, 0);
    expect_rx(cfg_word, payload, 3, 0);
endtask

task automatic rx_glitch;
    realtime duration, previous;
    reg [31:0] stat;
    duration = DEFAULT_BIT_NS * param_a / 100.0;
    write_reg(CFG, 3);
    #(phase_ns);
    rx = 0;
    #(duration);
    rx = 1;
    wait_stat('h02, 0, 2.0 * DEFAULT_BIT_NS, "GLITCH_NO_EARLY_BYTE", stat, previous);
    #(12 * DEFAULT_BIT_NS);
    check(rts_n === 0, "GLITCH_RTS", $sformatf("observed=%b duration_ns=%0.3f", rts_n, duration));
    read_eq(STAT, 1);
    send_rx(3, DEFAULT_BIT_NS, 'h96, 0, 0);
    expect_rx(3, 'h96, 3, 0);
endtask

task automatic rx_faults;
    write_reg(CFG, cfg_word);
    #(phase_ns);
    send_rx(cfg_word, DEFAULT_BIT_NS, payload, param_a, param_b);
    expect_rx(cfg_word, payload, 3 | (param_a ? 'h04 : 0) | (param_b ? 'h40 : 0), 0);
    #(DEFAULT_BIT_NS);
    send_rx(cfg_word, DEFAULT_BIT_NS, ~payload, 0, 0);
    expect_rx(cfg_word, ~payload, 3, 1);
endtask

task automatic rx_adjacent;
    reg [31:0] stat;
    realtime period, previous, start_at, first_read;
    period = DEFAULT_BIT_NS / (1.0 + delta_pct / 100.0);
    write_reg(CFG, cfg_word);
    #(phase_ns);
    start_at = $realtime;
    fork
        begin
            send_rx(cfg_word, period, payload, 0, 0);
            send_rx(cfg_word, period, ~payload, 0, 0);
        end
        begin
            #((frame_bits(cfg_word) - 0.9) * period);
            wait_stat(2, 2, 1.5 * period, "RX_BACK_TO_BACK_FIRST", stat, previous);
            expect_rx(cfg_word, payload, 3, 0);
            first_read = access_at;
            check(first_read < start_at + (2 * frame_bits(cfg_word) - 1) * period,
                  "RX_BACK_TO_BACK_FIRST_CONSUMED", $sformatf("read_ns=%0.3f start_ns=%0.3f",
                                                           first_read, start_at));
            #((frame_bits(cfg_word) - 1.5) * period);
            wait_stat(2, 2, 3.0 * period, "RX_BACK_TO_BACK_SECOND", stat, previous);
            expect_rx(cfg_word, ~payload, 3, 1);
        end
    join
endtask

task automatic rx_disable;
    write_reg(CFG, 'h43);
    read_eq(STAT, 'h21);
    check(rts_n === 1, "RX_DISABLED_RTS", $sformatf("observed=%b", rts_n));
    send_rx(3, DEFAULT_BIT_NS, 'h96, 0, 0);
    read_eq(STAT, 'h21);
    write_reg(CFG, 3);
    check(rts_n === 0, "RX_REENABLED_RTS", $sformatf("observed=%b", rts_n));
    send_rx(3, DEFAULT_BIT_NS, 'h69, 0, 0);
    expect_rx(3, 'h69, 3, 0);
endtask

task automatic rx_stop_complete;
    reg [31:0] stat;
    realtime center_ns, last_end, previous;
    write_reg(CFG, cfg_word);
    #(phase_ns);
    center_ns = $realtime + (frame_bits(cfg_word) - 0.5) * DEFAULT_BIT_NS;
    last_end = center_ns + 0.5 * DEFAULT_BIT_NS;
    fork
        send_rx(cfg_word, DEFAULT_BIT_NS, payload, 0, 0);
        begin
            #((frame_bits(cfg_word) - 1.2) * DEFAULT_BIT_NS);
            read_reg(STAT, stat);
            check(stat[1] === 0, "RX_DONE_NOT_BEFORE_LAST_STOP",
                  $sformatf("STAT=%08h sample_ns=%0.3f last_stop_center_ns=%0.3f",
                            stat, access_at, center_ns));
            wait_stat(2, 2, 2.0 * DEFAULT_BIT_NS, "RX_DONE_AFTER_STOP_SAMPLE", stat, previous);
            // SI-08 (helper rx_done_timing của giảng viên): [giữa − b/16 + T, giữa + 8T]
            check(stat[3] === 0 && access_at >= center_ns - DEFAULT_BIT_NS / 16.0 + CLOCK_NS &&
                  access_at <= center_ns + 8.0 * CLOCK_NS,
                  "RX_DONE_WITHIN_LAST_STOP",
                  $sformatf("last_done0_ns=%0.3f first_done1_ns=%0.3f center_ns=%0.3f lo_ns=%0.3f hi_ns=%0.3f STAT=%08h",
                            previous, access_at, center_ns, center_ns - DEFAULT_BIT_NS / 16.0 + CLOCK_NS,
                            center_ns + 8.0 * CLOCK_NS, stat));
            expect_rx(cfg_word, payload, 3, 0);
        end
    join
endtask

task automatic rx_overrun;
    reg [31:0] stat;
    write_reg(CFG, cfg_word);
    check(rts_n === 0, "RTS_BEFORE_BUFFER_FULL", $sformatf("observed=%b", rts_n));
    #(phase_ns);
    send_rx(cfg_word, DEFAULT_BIT_NS, 'h35, param_a, param_a ? 2 : 0);
    stat = 3 | (param_a ? 'h44 : 0);
    read_eq(STAT, stat);
    check(rts_n === 1, "RTS_WHILE_BUFFER_FULL", $sformatf("observed=%b", rts_n));
    #(DEFAULT_BIT_NS);
    send_rx(cfg_word, DEFAULT_BIT_NS, 'hca, param_b, param_b ? 2 : 0);
    check(rts_n === 1, "RTS_THROUGH_OVERRUN", $sformatf("observed=%b", rts_n));
    expect_rx(cfg_word, 'h35, stat | 'h80, 0);
    check(rts_n === 0, "RTS_AFTER_READ", $sformatf("observed=%b", rts_n));
endtask

task automatic rx_read_overlap;
    reg [31:0] old_byte, after_pop, next_byte;
    realtime start_at, reference_at, read_at, candidate;
    bit reference_seen;
    // Calibrate B's full-buffer edge with no prior byte. Then replay the
    // same B waveform at the same divider phase, this time with A pending.
    write_reg(CFG, 3);
    write_reg(BAUD, 'h900d);
    #(phase_ns);
    start_at = $realtime;
    fork
        send_rx(3, DEFAULT_BIT_NS, 'hca, 0, 0);
        begin
            realtime limit;
            limit = $realtime + 11 * DEFAULT_BIT_NS;
            while (rts_n !== 1 && $realtime < limit) #1;
            reference_seen = rts_n === 1;
            reference_at = $realtime - start_at;
        end
    join
    check(reference_seen, "RX_OVERLAP_CALIBRATION", $sformatf("RTS=%b", rts_n));
    expect_rx(3, 'hca, 3, 0);

    reset_hw;
    write_reg(CFG, 3);
    write_reg(BAUD, 'h900d);
    #(phase_ns);
    send_rx(3, DEFAULT_BIT_NS, 'h35, 0, 0);
    candidate = $realtime + 2 * DEFAULT_BIT_NS;
    read_eq(STAT, 3);
    #(candidate - $realtime);
    start_at = $realtime;
    candidate = start_at + reference_at + param_a;
    fork
        send_rx(3, DEFAULT_BIT_NS, 'hca, 0, 0);
        begin
            // SETUP begins 60 ns before the chosen ACCESS sampling edge.
            #(candidate - $realtime - 61);
            read_reg(RXDATA, old_byte);
            read_at = access_at;
        end
    join
    read_reg(STAT, after_pop);
    read_reg(RXDATA, next_byte);
    check(old_byte === 'h35, "RX_OVERLAP_OLD_PAYLOAD",
          $sformatf("expected=35 observed=%08h", old_byte));
    $display("DIAGNOSTIC RX_READ_OVERLAP source_priority=unconfirmed B_start_ns=%0.3f reference_full_delay_ns=%0.3f read_ACCESS_ns=%0.3f offset_from_reference_ns=%0.3f read=%08h after_STAT=%08h after_RXDATA=%08h",
             start_at, reference_at, read_at, read_at - start_at - reference_at,
             old_byte, after_pop, next_byte);
endtask

task automatic irq_from_access(input bit expected, input string context_name);
    realtime elapsed;
    elapsed = $realtime - access_at;
    while (irq !== expected && elapsed < 2 * CLOCK_NS) begin
        @(posedge pclk);
        #1;
        elapsed = $realtime - access_at;
    end
    check(irq === expected, "IRQ_ACCESS_WITHIN_2",
          $sformatf("%s expected=%b observed=%b source_ACCESS_ns=%0.3f observed_sample_ns=%0.3f",
                    context_name, expected, irq, access_at, $realtime));
    $display("OBS IRQ_ACCESS %s expected=%b source_ACCESS_ns=%0.3f last_irq_change_ns=%0.3f",
             context_name, expected, access_at, irq_change_at);
endtask

task automatic irq_from_stat(input bit expected, input bit old_level, input realtime previous,
                             input string context_name);
    realtime newest;
    newest = access_at;
    if (irq !== expected) begin
        repeat (2) @(posedge pclk);
        #1;
    end
    check(irq === expected, "IRQ_STAT_LEVEL",
          $sformatf("%s expected=%b observed=%b", context_name, expected, irq));
    if (expected != old_level) begin
        check(irq_change_at >= previous && irq_change_at <= newest + 2 * CLOCK_NS, "IRQ_STAT_BOUND",
              $sformatf("%s last_old_ns=%0.3f first_new_ns=%0.3f irq_change_ns=%0.3f",
                        context_name, previous, newest, irq_change_at));
        if (previous < 0 || irq_change_at > previous + 2 * CLOCK_NS)
            $display("OBS UNRESOLVED IRQ_STAT %s last_old_ns=%0.3f first_new_ns=%0.3f irq_change_ns=%0.3f bound_ns=80",
                     context_name, previous, newest, irq_change_at);
        else
            $display("OBS IRQ_STAT %s last_old_ns=%0.3f first_new_ns=%0.3f irq_change_ns=%0.3f",
                     context_name, previous, newest, irq_change_at);
    end
endtask

task automatic irq_sources;
    reg [31:0] stat, value;
    bit idle_level, first_level, source_level;
    realtime previous;
    integer flags;
    idle_level = param_b[0];
    write_reg(CFG, 'h1f);
    write_reg(IER, param_b);
    irq_from_access(idle_level, "IER_IDLE_WRITE");
    if (param_a == 0) begin
        write_reg(TXDATA, 'h55);
        write_reg(CTRL, 1);
        irq_from_access(0, "TX_START_WRITE");
        #(10.5 * DEFAULT_BIT_NS);
        wait_stat(1, 1, 3.0 * DEFAULT_BIT_NS, "IRQ_TX_DONE_SOURCE", stat, previous);
        irq_from_stat(idle_level, 0, previous, "TX_DONE");
    end else begin
        flags = 2 | (param_a == 2 ? 'h04 : 0) | (param_a == 3 ? 'h40 : 0);
        first_level = idle_level || param_b[1] || (param_b[2] && (param_a == 2 || param_a == 3));
        fork
            begin
                #7;
                send_rx('h1f, DEFAULT_BIT_NS, 'h35, param_a == 2, param_a == 3 ? 2 : 0);
                if (param_a == 4) send_rx('h1f, DEFAULT_BIT_NS, 'hca, 0, 0);
            end
            begin
                #(10.5 * DEFAULT_BIT_NS);
                wait_stat('h46, flags, 3.0 * DEFAULT_BIT_NS, "IRQ_RX_SOURCE", stat, previous);
                irq_from_stat(first_level, idle_level, previous, "RX_DONE_OR_ERROR");
                if (param_a == 4) begin
                    #(11 * DEFAULT_BIT_NS);
                    wait_stat('hc6, 'h82, 4.0 * DEFAULT_BIT_NS, "IRQ_OVERRUN_SOURCE", stat, previous);
                    irq_from_stat(first_level || param_b[2], first_level, previous, "OVERRUN");
                end
            end
        join
        source_level = first_level || (param_b[2] && param_a == 4);
        read_reg(STAT, stat);
        check(stat === (1 | flags | (param_a == 4 ? 'h80 : 0)) && irq === source_level,
              "IRQ_STAT_PRESERVES", $sformatf("STAT=%08h irq expected=%b observed=%b", stat, source_level, irq));
        read_reg(RXDATA, value);
        check(value === 'h35, "IRQ_SOURCE_RXDATA", $sformatf("expected=35 observed=%08h", value));
        irq_from_access(idle_level, "RXDATA_CLEAR");
        read_eq(STAT, 1);
    end
    write_reg(IER, 0);
    irq_from_access(0, "IER_CLEAR");
endtask

function automatic [31:0] next_random(input [31:0] state);
    reg [31:0] value;
    value = state ^ (state << 13);
    value = value ^ (value >> 17);
    return value ^ (value << 5);
endfunction

function automatic integer expected_falls(input [7:0] payload);
    integer count;
    bit previous;
    count = 1;
    previous = 0;
    for (integer index = 0; index < 8; index++) begin
        if (previous && !payload[index]) count++;
        previous = payload[index];
    end
    return count;
endfunction

task automatic duplex;
    reg [31:0] tx_random, rx_random, stat, value;
    reg [7:0] tx_payload, rx_payload, observed;
    integer tx_count, rx_count, start_falls, expected_total;
    bit received;
    realtime start_at, previous, rx_delay;
    tx_random = param_b;
    rx_random = param_c;
    tx_count = 0;
    rx_count = 0;
    expected_total = 0;
    start_falls = tx_falls;
    rx_delay = phase_ns;
    write_reg(CFG, 3);
    for (integer index = 0; index < param_a; index++) begin
        tx_random = next_random(tx_random);
        rx_random = next_random(rx_random);
        tx_payload = tx_random[15:8];
        rx_payload = rx_random[23:16];
        expected_total += expected_falls(tx_payload);
        write_reg(TXDATA, tx_payload);
        fork
            begin
                decode_tx(3, DEFAULT_BIT_NS, 2.0 * DEFAULT_BIT_NS, index, received, start_at, observed);
                if (received) tx_count++;
                check(received && observed === tx_payload, "DUPLEX_TX_BYTE",
                      $sformatf("index=%0d expected=%02h observed=%02h received=%b",
                                index, tx_payload, observed, received));
            end
            begin
                #(rx_delay);
                send_rx(3, DEFAULT_BIT_NS, rx_payload, 0, 0);
            end
            begin
                write_reg(CTRL, 1);
                read_reg(STAT, stat);
                check(stat[0] === 0, "DUPLEX_TX_BUSY",
                      $sformatf("index=%0d STAT=%08h", index, stat));
                #(rx_delay + 9.0 * DEFAULT_BIT_NS);
                wait_stat(2, 2, 2.0 * DEFAULT_BIT_NS, "DUPLEX_RX_READY", stat, previous);
                if (stat[1] === 1) rx_count++;
                check(stat[7:1] === 7'b0000001, "DUPLEX_RX_FLAGS",
                      $sformatf("index=%0d payload=%02h expected_RX_FLAGS=02 observed_STAT=%08h",
                                index, rx_payload, stat));
                read_reg(RXDATA, value);
                check(stat[1] === 1 && value === {24'h0, rx_payload}, "DUPLEX_RX_BYTE",
                      $sformatf("index=%0d expected=%02h observed=%08h ready=%b",
                                index, rx_payload, value, stat[1]));
                wait_stat(1, 1, 2.0 * DEFAULT_BIT_NS, "DUPLEX_TX_DONE", stat, previous);
            end
        join
    end
    #(12 * DEFAULT_BIT_NS);
    read_eq(STAT, 1);
    check(rts_n === 0 && tx === 1 && tx_falls - start_falls == expected_total,
          "DUPLEX_TAIL", $sformatf("rts=%b tx=%b falls_expected=%0d falls_observed=%0d",
                                  rts_n, tx, expected_total, tx_falls - start_falls));
    check(tx_count == param_a && rx_count == param_a, "DUPLEX_COUNTS",
          $sformatf("expected_each=%0d TX=%0d RX=%0d", param_a, tx_count, rx_count));
    $display("OBS DUPLEX expected_each=%0d TX=%0d RX=%0d TX_seed=%08h RX_seed=%08h phase_ns=%0d",
             param_a, tx_count, rx_count, param_b, param_c, phase_ns);
endtask
