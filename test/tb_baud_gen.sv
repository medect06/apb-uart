`timescale 1ns/1ps
`default_nettype none

module tb_baud_gen;
    reg pclk = 1'b0;
    reg presetn = 1'b1;
    reg enable_i = 1'b0;
    reg load_i = 1'b0;
    reg [11:0] div_int_i = 12'd0;
    reg [3:0] div_frac_i = 4'd0;
    wire tick_o;
    integer cases_run = 0;
    integer frac;
    baud_gen dut (.*);
    always #5 pclk = ~pclk;

    task automatic step;
        @(posedge pclk);
        #1;
    endtask

    // Check external timing, without reading internal DUT state.
    task automatic check_rate(input reg [11:0] di, input reg [3:0] df);
        integer j, clocks, total;
        @(negedge pclk);
        load_i = 1'b1;
        enable_i = 1'b1;
        div_int_i = di;
        div_frac_i = df;
        step();
        if (tick_o !== 1'b0) $fatal(1, "tick during load");
        @(negedge pclk);
        load_i = 1'b0;
        step();
        if (tick_o !== 1'b1) $fatal(1, "missing first tick");
        total = 0;
        for (j = 0; j < 16; j = j + 1) begin
            clocks = 0;
            do begin
                step();
                clocks = clocks + 1;
                if (clocks > 4096) $fatal(1, "tick timeout");
            end while (tick_o !== 1'b1);
            if ((clocks != int'(di)) && (clocks != int'(di) + 1))
                $fatal(1, "invalid interval: %0d", clocks);
            total = total + clocks;
        end
        if (total != 16 * int'(di) + int'(df))
            $fatal(1, "rate mismatch di=%0d df=%0d total=%0d", di, df, total);
        cases_run = cases_run + 1;
    endtask

    initial begin
        // Explicit 1->0 transition avoids simulator-dependent time-zero reset.
        #1 presetn = 1'b0;
        #1;
        if (tick_o !== 1'b0) $fatal(1, "asynchronous reset failed");
        @(negedge pclk);
        presetn = 1'b1;
        for (frac = 0; frac < 16; frac = frac + 1) begin
            check_rate(12'd1, 4'(frac));
            check_rate(12'd13, 4'(frac));
            check_rate(12'd4095, 4'(frac));
        end
        // Zero divisor is contained locally; the APB layer must reject it (E5).
        @(negedge pclk);
        div_int_i = 12'd0;
        repeat (20) begin
            step();
            if (tick_o !== 1'b0) $fatal(1, "tick with zero divisor");
        end
        @(negedge pclk);
        enable_i = 1'b0;
        div_int_i = 12'd13;
        repeat (20) begin
            step();
            if (tick_o !== 1'b0) $fatal(1, "tick while disabled");
        end
        check_rate(12'd13, 4'd9);
        // Assert reset away from pclk edges, while the block is active.
        #1 presetn = 1'b0;
        #1;
        if (tick_o !== 1'b0) $fatal(1, "active asynchronous reset failed");
        $display("PASS: baud_gen %0d timing cases, zero divisor, disable, load, reset", cases_run);
        $finish;
    end
    initial begin
        #200000000;
        $fatal(1, "testbench watchdog timeout");
    end
endmodule

`default_nettype wire
