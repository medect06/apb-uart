// One rate per test. Only sample after checking the DUT via its ports.
task automatic t_d_matrix(int bi);
  frame_cfg_t c;
  real dl [3] = '{-0.02, 0.0, 0.02};
  real b = bit_ns(BAUD_RATE[bi]);
  real saved_gap = poll_gap_ns;
  int ntx = 0, nrx = 0;
  string tag;
  set_watchdog(2.0e9);
  tb_start();
  poll_gap_ns = b / 8.0;
  for (int k = 0; k < 24; k++) begin
    c = cfg_of_index(k);
    tag = $sformatf("D-MATRIX baud=%0d cfg=%0d", BAUD_RATE[bi], k);
    uart_setup(c, bi);
    rd_chk(ADDR_BAUD, {16'h0, BAUD_REG[bi]}, {tag, " BAUD"});
    rd_chk(ADDR_CFG, cfg_word(c), {tag, " CFG"});
    tx_and_check(8'h55, c, b, {tag, " TX"});
    check(urx.pending() == 0, {tag, " unexpected TX"});
    if (n_errors == 0) ntx++;
    foreach (dl[j]) begin
      rx_and_check(8'h96, c, bit_ns(BAUD_RATE[bi], dl[j]),
                   $sformatf("%s RX delta=%0.2f", tag, dl[j]));
      check(sb.pending() == 0, {tag, " pending RX"});
      if (n_errors == 0) begin
        cov.sample_frame(c, bi, dl[j]);
        nrx++;
      end
    end
  end
  poll_gap_ns = saved_gap;
  check(ntx == 24 && nrx == 72, "D-MATRIX incomplete");
  $display("MATRIX baud=%0d TX=%0d RX=%0d", BAUD_RATE[bi], ntx, nrx);
endtask
