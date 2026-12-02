task automatic hard_reset;
    reg [31:0] sample;
    realtime previous;
    prepare_state(param_a);
    reset_hw;
    defaults;
    #(12 * DEFAULT_BIT_NS);
    read_eq(STAT, 1);
    fork
        send_rx(0, DEFAULT_BIT_NS, 8'ha5, 0, 0);
        begin
            wait_stat(2, 2, 10.0 * DEFAULT_BIT_NS, "FRESH_RX_AFTER_RESET", sample, previous);
            expect_rx(0, 'ha5, 3, 0);
        end
    join
endtask

task automatic register_mask;
    reg [31:0] sample, old_value, stimulus, expected, valid_bits;
    reg [11:0] addr;
    addr = param_b;
    case (addr)
        TXDATA: begin old_value = 'ha5; stimulus = 'hffffff5a; valid_bits = 'hff; end
        CFG: begin old_value = 'h03; stimulus = 'hffffffc7; valid_bits = 'h7f; end
        CTRL: begin old_value = 0; stimulus = 'hfffffefe; valid_bits = 0; end
        BAUD: begin old_value = 'h900d; stimulus = 'hffff812b; valid_bits = 'hffff; end
        IER: begin old_value = 2; stimulus = 'hffffffff; valid_bits = 7; end
        default: $fatal(1, "unknown mask address");
    endcase
    write_reg(addr, old_value);
    expected = old_value;
    for (integer lane = 0; lane < 4; lane++)
        if (param_a[lane]) expected[lane * 8 +: 8] = stimulus[lane * 8 +: 8];
    transfer(1, addr, stimulus, param_a, 0, sample);
    read_eq(addr, expected & valid_bits);
    if (addr == CTRL) begin
        read_eq(STAT, 1);
        check(tx === 1 && rts_n === 0 && irq === 0, "CTRL_RFU_PINS",
              $sformatf("tx=%b rts=%b irq=%b", tx, rts_n, irq));
    end
endtask

task automatic setup_access;
    reg [31:0] sample;
    logic fault;
    setup(1, IER, 1, 1);
    @(posedge pclk);
    #1;
    check(irq === 0, "IER_SETUP_NO_EFFECT", $sformatf("observed=%b", irq));
    @(negedge pclk);
    penable = 1;
    #(CLOCK_NS / 2 - 1);
    check(irq === 0 && pslverr === 0 && pready === 1, "IER_BEFORE_ACCESS_EDGE",
          $sformatf("irq=%b err=%b ready=%b", irq, pslverr, pready));
    @(posedge pclk);
    #1;
    setup(0, IER, 0, 0);
    @(posedge pclk);
    #1;
    check(irq === 1, "IER_AFTER_ACCESS_EDGE", $sformatf("observed=%b", irq));
    access_bus(sample, fault);
    check(psel === 1 && fault === 0 && sample === 1, "APB_HELD_SELECT_READBACK",
          $sformatf("psel=%b err=%b value=%08h", psel, fault, sample));
    transfer_held(1, TXDATA, 'h96, 15, 0, sample);
    transfer_held(0, TXDATA, 0, 0, 0, sample);
    check(sample === 'h96, "APB_HELD_SELECT_TXDATA",
          $sformatf("expected=00000096 observed=%08h", sample));
    release_bus;
endtask

task automatic invalid_address;
    reg [31:0] sample;
    write_reg(IER, 2);
    write_reg(CFG, 3);
    if (param_a == IER) begin
        transfer(1, param_a, 5, param_b, 0, sample);
        read_eq(IER, param_b[0] ? 5 : 2);
    end else begin
        transfer(0, param_a, 0, 0, 1, sample);
        check(sample === 0, "E1_READ_ZERO", $sformatf("addr=%03h got=%08h", param_a, sample));
        transfer(1, param_a, 'hffffffff, param_b, 1, sample);
        read_eq(IER, 2);
        read_eq(CFG, 3);
        read_eq(STAT, 1);
    end
endtask

task automatic readonly_register;
    reg [31:0] sample;
    write_reg(CFG, 'h1f);
    #7;
    send_rx('h1f, DEFAULT_BIT_NS, 'h96, 1, 2);
    read_eq(STAT, 'h47);
    transfer(1, param_b, 0, param_a, 1, sample);
    expect_rx('h1f, 'h96, 'h47, 0);
endtask

task automatic busy_writes;
    reg [31:0] sample;
    reg [7:0] observed;
    bit received;
    realtime start_at, previous;
    integer starting_falls;
    write_reg(CFG, 3);
    write_reg(TXDATA, 'h55);
    if (param_a == 4) begin
        cts_n = 1;
        repeat (4) @(negedge pclk);
    end
    starting_falls = tx_falls;
    fork
        begin
            write_reg(CTRL, 1);
            if (param_a == 1)
                wait_tx_level(0, 2.0 * DEFAULT_BIT_NS, "E3_ACTIVE_START");
            read_eq(STAT, 0);
            transfer(1, TXDATA, 'hffffff96, param_b, param_b[0], sample);
            read_eq(TXDATA, 'h55);
            transfer(1, CTRL, 'hfffffef1, param_b, param_b[0], sample);
            read_eq(CTRL, 0);
            if (param_a == 4) begin
                #(2 * DEFAULT_BIT_NS);
                check(tx === 1 && tx_falls == starting_falls, "E3_CTS_STILL_BLOCKED",
                      $sformatf("tx=%b falling_edges=%0d", tx, tx_falls - starting_falls));
                cts_n = 0;
            end
            wait_stat(1, 1, 13.0 * DEFAULT_BIT_NS, "E3_FRAME_FINISH", sample, previous);
            #(12 * DEFAULT_BIT_NS);
            check(tx_falls - starting_falls == 5 && tx === 1, "E3_NO_EXTRA_FRAME",
                  $sformatf("payload=55 expected_falls=5 observed_falls=%0d tx=%b", tx_falls - starting_falls, tx));
        end
        begin
            decode_tx(3, DEFAULT_BIT_NS, 6.0 * DEFAULT_BIT_NS, 0, received, start_at, observed);
            check(received && observed === 8'h55, "E3_FRAME_PAYLOAD",
                  $sformatf("expected=55 observed=%02h received=%b", observed, received));
        end
    join
endtask

task automatic configure_busy;
    reg [31:0] sample;
    reg [7:0] observed;
    bit received;
    realtime start_at, previous, last_busy, cutoff, tx_end_at, setup_target;
    write_reg(CFG, 3);
    write_reg(TXDATA, 'h96);
    fork
        begin
            if (param_a == 1) begin
                write_reg(CTRL, 1);
                wait_tx_level(0, 2.0 * DEFAULT_BIT_NS, "E4_TX_START");
                tx_end_at = tx_last_fall_at + 10 * DEFAULT_BIT_NS;
                read_eq(STAT, 0);
            end else if (param_a == 2) begin
                #(2 * DEFAULT_BIT_NS);
                read_eq(STAT, 9);
            end
            transfer(1, CFG, 7, param_b, param_a != 0 && param_b[0], sample);
            transfer(1, BAUD, 'h800d, param_b, param_a != 0 && (|param_b[1:0]), sample);
            if (param_a != 0) begin
                read_eq(CFG, 3);
                read_eq(BAUD, 'h900d);
                if (param_a == 1) begin
                    setup_target = tx_end_at - 21;
                    if ($realtime < setup_target) #(setup_target - $realtime);
                    transfer(1, param_c ? BAUD : CFG, param_c ? 'h800d : 7, param_b, 0, sample);
                    check(access_at == tx_end_at + CLOCK_NS, "E4_TX_FIRST_IDLE_ACCESS",
                          $sformatf("pin_based_end_ns=%0.3f expected_ACCESS_ns=%0.3f observed_ACCESS_ns=%0.3f",
                                    tx_end_at, tx_end_at + CLOCK_NS, access_at));
                    read_reg(STAT, sample);
                    check(sample[3:0] === 1, "E4_TX_IDLE_CONFIRMED",
                          $sformatf("STAT=%08h", sample));
                end else begin
                    wait_stat('h09, 1, 13.0 * DEFAULT_BIT_NS, "E4_FIRST_IDLE_STAT", sample, previous);
                    last_busy = previous;
                    cutoff = access_at;
                    transfer(1, param_c ? BAUD : CFG, param_c ? 'h800d : 7, param_b, 0, sample);
                    $display("OBS UNRESOLVED E4_RX_EXACT_IDLE last_busy_STAT_ns=%0.3f first_idle_STAT_ns=%0.3f first_following_write_ns=%0.3f",
                              last_busy, cutoff, access_at);
                end
                transfer(1, param_c ? CFG : BAUD, param_c ? 7 : 'h800d, param_b, 0, sample);
            end
            read_eq(CFG, param_b[0] ? 7 : 3);
            read_eq(BAUD, param_b[1] ? 'h800d : 'h900d);
            if (param_a == 2) expect_rx(3, 'h69, 3, 0);
        end
        begin
            if (param_a == 1) begin
                decode_tx(3, DEFAULT_BIT_NS, 2.0 * DEFAULT_BIT_NS, 0, received, start_at, observed);
                check(received && observed === 8'h96, "E4_TX_PAYLOAD",
                      $sformatf("expected=96 observed=%02h", observed));
            end else if (param_a == 2) begin
                #7;
                send_rx(3, DEFAULT_BIT_NS, 'h69, 0, 0);
            end
        end
    join
endtask

task automatic invalid_baud;
    reg [31:0] sample;
    write_reg(BAUD, param_a);
    transfer(1, BAUD, param_b, param_c, (param_b == 0 || param_b == 'ha000), sample);
    case (param_a)
        'h900d: read_eq(BAUD, param_b == 0 ? 'h900d : 'h9001);
        'h9100: read_eq(BAUD, param_b == 'ha000 ? 'h9100 : 'ha001);
        default: $fatal(1, "unknown E5 baseline");
    endcase
endtask

task automatic soft_reset;
    reg [31:0] sample;
    logic fault;
    prepare_state(param_a);
    setup(1, CTRL, 'h101, param_b);
    access_bus(sample, fault);
    if (param_b[1]) begin
        check(fault === 0, "SOFT_RESET_ACCEPTED", $sformatf("mask=%0h err=%b", param_b, fault));
        check(tx === 1 && rts_n === 1 && irq === 0, "SOFT_RESET_EDGE1",
              $sformatf("tx=%b rts=%b irq=%b", tx, rts_n, irq));
        rx = 1;
        setup(0, BAUD, 0, 0);
        @(posedge pclk);
        #1;
        check(tx === 1 && rts_n === 1 && irq === 0, "SOFT_RESET_EDGE2",
              $sformatf("tx=%b rts=%b irq=%b", tx, rts_n, irq));
        access_bus(sample, fault);
        check(fault === 0 && sample === 'h900d && rts_n === 0, "SOFT_RESET_EDGE3",
              $sformatf("expected=0000900d observed=%08h err=%b rts=%b", sample, fault, rts_n));
        defaults;
        #(12 * DEFAULT_BIT_NS);
        read_eq(STAT, 1);
    end else begin
        release_bus;
        check(fault === (param_a == 1 && param_b[0]), "SOFT_RESET_MASKED",
              $sformatf("state=%0d mask=%0h observed_err=%b", param_a, param_b, fault));
        read_eq(CFG, 3);
        read_eq(BAUD, 'h800d);
        read_eq(IER, param_a == 3 ? 1 : 0);
        read_eq(TXDATA, 'h55);
    end
endtask
