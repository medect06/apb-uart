// Format encoding and polarity follow public-tests/tb/tb_pkg.sv.
function automatic integer data_bits(input integer cfg);
    return 5 + (cfg & 3);
endfunction

function automatic integer frame_bits(input integer cfg);
    return 1 + data_bits(cfg) + ((cfg >> 3) & 1) + 1 + ((cfg >> 2) & 1);
endfunction

function automatic [7:0] data_value(input integer cfg, input [7:0] payload);
    return payload & (8'hff >> (8 - data_bits(cfg)));
endfunction

function automatic bit parity_value(input integer cfg, input [7:0] payload);
    return (^data_value(cfg, payload)) ^ !cfg[4];
endfunction

function automatic integer bit_clocks(input integer baud_code);
    return 16 * (baud_code & 'hfff) + ((baud_code >> 12) & 15);
endfunction

// Adapted from review_tb's pin driver. With no extra delay here, callers
// can join two frames at the exact stop/start boundary.
task automatic send_rx(input integer cfg, input realtime period, input [7:0] payload,
                       input bit bad_parity, input integer bad_stop);
    integer index;
    rx = 0;
    #(period);
    for (index = 0; index < data_bits(cfg); index++) begin
        rx = payload[index];
        #(period);
    end
    if (cfg[3]) begin
        rx = parity_value(cfg, payload) ^ bad_parity;
        #(period);
    end
    for (index = 1; index <= (cfg[2] ? 2 : 1); index++) begin
        rx = index != bad_stop;
        #(period);
    end
    rx = 1;
endtask

// Sample the actual TX pin at every bit center. The decoder does not read
// TXDATA back or derive its expected payload from another DUT signal.
task automatic decode_tx(input integer cfg, input realtime period, input realtime start_limit,
                         input integer byte_index, output bit received, output realtime start_at,
                         output [7:0] observed);
    integer index;
    start_at = $realtime;
    observed = 0;
    while (tx !== 1'b0 && $realtime < start_at + start_limit) #5;
    received = tx === 1'b0;
    check(received, "TX_START", $sformatf("index=%0d observed=%b", byte_index, tx));
    if (received) begin
        start_at = $realtime;
        #(period / 2);
        check(tx === 1'b0, "TX_START_BIT", $sformatf("index=%0d observed=%b", byte_index, tx));
        for (index = 0; index < data_bits(cfg); index++) begin
            #(period);
            observed[index] = tx;
        end
        if (cfg[3]) begin
            #(period);
            check(tx === parity_value(cfg, observed), "TX_PARITY",
                  $sformatf("index=%0d data=%02h expected=%b observed=%b",
                            byte_index, observed, parity_value(cfg, observed), tx));
        end
        for (index = 1; index <= (cfg[2] ? 2 : 1); index++) begin
            #(period);
            check(tx === 1'b1, "TX_STOP", $sformatf("index=%0d stop=%0d observed=%b",
                  byte_index, index, tx));
        end
    end
endtask
