// D-6BIT — spec 4.2 / 6.1: khung dữ liệu 6 bit (CFG.data_bits = 01), phát và thu.
// Nội dung kiểm: 6 dạng 6N1, 6N2, 6O1, 6O2, 6E1, 6E2 ở 115 200 baud. TX: bốn mẫu 0x2A, 0xFF, 0x41, 0x80 (bit 7:6 bị cắt; 0x41, 0x80 có đúng một bit cao nên parity tính trên 8 bit sẽ sai;
//   so với data_mask); tx_done quan sát phải rơi trong [t_end − 2T, t_end + 6T] của khung (bắt thiếu stop bit thứ hai) → đúng 6 bit dữ liệu, parity theo 6 bit, stop 1 hoặc 2. RX: cùng bốn mẫu; thêm lỗi parity (dạng có parity)
//   và lỗi stop bit đầu → cờ đúng, RXDATA đã cắt còn 6 bit.
// Tiêu chí đạt: mọi khung TX đúng dữ liệu, parity, stop, độ rộng bit; mọi khung RX đúng RXDATA, cờ; cờ xoá sau đọc RXDATA.
// Ca TB biên: B3.01/B3.02/B4.01 (uart_cases.svh), dòng 6 bit. Phủ dòng 21 của uart_tx.
// TX một khung rồi kiểm nội dung và thời điểm tx_done (như P3.2): bắt được khung 6N2 chỉ phát một stop bit
task automatic d_tx6(logic [7:0] d, frame_cfg_t c, real b, string tag);
  real fr = real'(frame_bits(c)) * b;
  real t_obs;
  logic [31:0] s;
  rx_frame_t f;
  bit ok;
  tx_char(d);
  rd_stat(s);
  check(s[ST_TX_DONE] === 1'b0, {tag, ": tx_done = 0 ở lệnh đọc liền sau start_tx"});
  wait_tx_done(3.0 * fr, tag);
  t_obs = apb.t_access;
  get_frame(fr, tag, ok, f);
  if (ok) begin
    check_frame(f, d, c, b, tag);
    check(t_obs >= f.t_end - 2.0 * T_PCLK_NS && t_obs <= f.t_end + 6.0 * T_PCLK_NS,
          $sformatf("%s: tx_done quan sát tại %.1f ns, cuối stop bit cuối %.1f ns (lệch %.1f ns)", tag, t_obs, f.t_end, t_obs - f.t_end));
  end
endtask

task automatic t_d_6bit();
  real b = bit_ns(BAUD_RATE[BAUD_I115200]);
  logic [7:0] pat [4] = '{8'h2A, 8'hFF, 8'h41, 8'h80};
  frame_cfg_t c;
  set_watchdog(30_000_000.0);
  tb_start();
  apb.idle_mode = 0;
  poll_gap_ns = 0.0;
  for (int p = 0; p < 3; p++) begin
    for (int s = 0; s < 2; s++) begin
      c = mk_cfg(6, s[0], p != 0, p == 2);
      uart_setup(c, BAUD_I115200);
      foreach (pat[i]) begin
        d_tx6(pat[i], c, b, $sformatf("D-6BIT TX %s 0x%02h", cfg_str(c), pat[i]));
        rx_and_check(pat[i], c, b, $sformatf("D-6BIT RX %s 0x%02h", cfg_str(c), pat[i]));
      end
      if (c.parity_en)
        rx_and_check(8'h2A, c, b, $sformatf("D-6BIT RX %s lỗi parity", cfg_str(c)), 1'b1, 1'b0, 1'b0);
      rx_and_check(8'h15, c, b, $sformatf("D-6BIT RX %s lỗi stop 1", cfg_str(c)), 1'b0, 1'b1, 1'b0);
      cov.sample_frame(c, BAUD_I115200);
    end
  end
endtask
