// D-BAUD — spec 4.3: bảy tốc độ baud bắt buộc và sai lệch tốc độ ±2 % ở phía thu.
// Nội dung kiểm: với 2 400, 4 800, 9 600, 19 200, 38 400, 57 600, 115 200 baud, 8N1: TX hai mẫu (0x55, 0xA3) đo độ rộng bit
//   trong dung sai ±1 % (check_frame); RX với bên phát đúng danh định, lệch +2 % và −2 % (hai mẫu 0x96, 0x69 mỗi mức).
// Tiêu chí đạt: mọi khung TX đúng dữ liệu và độ rộng bit; mọi khung RX đúng RXDATA và cờ.
// Ca TB biên: B3.01, B3.03 (đo độ rộng bit theo BAUD), B4.01 (24 dạng × 7 baud × −2 %/0/+2 %). Bắt lỗi cài ở baud_gen ở D2.
task automatic t_d_baud();
  frame_cfg_t c = mk_cfg(8);
  real dl [3] = '{0.0, 0.02, -0.02};
  logic [7:0] tp [2] = '{8'h55, 8'hA3};
  logic [7:0] rp [2] = '{8'h96, 8'h69};
  real b;
  set_watchdog(150_000_000.0);
  tb_start();
  for (int bi = 0; bi < BAUD_MAND; bi++) begin
    uart_setup(c, bi);
    b = bit_ns(BAUD_RATE[bi]);
    foreach (tp[i])
      tx_and_check(tp[i], c, b, $sformatf("D-BAUD TX %0d baud 0x%02h", BAUD_RATE[bi], tp[i]));
    foreach (dl[j]) begin
      foreach (rp[i])
        rx_and_check(rp[i], c, bit_ns(BAUD_RATE[bi], dl[j]),
                     $sformatf("D-BAUD RX %0d baud lệch %0.0f%% 0x%02h", BAUD_RATE[bi], 100.0 * dl[j], rp[i]));
      if (n_errors == 0) cov.sample_frame(c, bi, dl[j]);
    end
  end
endtask
