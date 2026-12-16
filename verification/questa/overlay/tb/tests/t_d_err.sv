// D-ERR — spec 6.2, 6.4, 7: lỗi parity, lỗi frame, overrun và irq theo IER.
// Nội dung kiểm: (a) 8E2 ở 115 200 baud: lỗi parity; lỗi stop 1; lỗi stop 2; parity + stop 1; parity + stop 2; mỗi khung kiểm
//   cờ và dữ liệu, đọc RXDATA xoá cờ; khung đúng ngay sau đó không còn cờ. (b) Overrun: khung A có lỗi parity, khung B có
//   lỗi stop, không đọc: STAT giữ cờ của A (rx_done, parity_err), thêm overrun, không có frame_err (cờ B bị bỏ); RXDATA = A;
//   rts_n = 1 khi đầy; đọc RXDATA xoá hết cờ, rts_n = 0. (c) irq (kiểm 2 chu kỳ sau lần đọc STAT đầu thấy cờ lên, độ phân giải = một lần đọc STAT): IER = 0 → irq = 0 dù có lỗi;
//   IER_ERR: khung đúng irq = 0, lỗi parity, lỗi frame, overrun (hai khung đúng) irq = 1, đọc RXDATA → irq = 0; IER_RX_DONE:
//   khung đúng irq = 1, đọc → 0; IER_TX_DONE: irq = 1 khi rảnh; IER = IER_ERR không bật tx_done/rx_done → irq = 0 khi rảnh.
// Tiêu chí đạt: cờ, dữ liệu, rts_n, irq đúng từng bước.
// Ca TB biên: B4.03 (rx_faults), B5.01 (rx_overrun), B6.01 (irq_sources). Bắt lỗi cài ở uart_rx, apb_regs (cờ, irq) ở D2.
task automatic d_irq_chk(bit exp, string tag);
  repeat (2) @(vapb.cb);
  #1;
  check(vuart.irq === exp, $sformatf("%s: irq = %b, kỳ vọng %b", tag, vuart.irq, exp));
endtask

// Gửi một khung song song với việc đọc STAT liên tục; khi đọc thấy cờ flagbit lên thì đợi 2 chu kỳ rồi kiểm irq.
// Độ phân giải: một lần đọc STAT (vài chu kỳ), nên chỉ bắt irq trễ hơn cỡ đó; không đo giới hạn 2 pclk chính xác.
task automatic d_rx_irq(logic [7:0] d, frame_cfg_t c, real b, bit ip, bit is1, bit is2, int flagbit, bit exp, string tag);
  real fr = real'(frame_bits(c)) * b;
  fork
    utx.send(d, c, b, ip, is1, is2, 1.0);
    begin
      bit ok;
      logic [31:0] s;
      wait_stat(flagbit, 1'b1, fr + 20_000.0, ok, s);
      check(ok, {tag, ": cờ không lên trong thời hạn"});
      if (ok) d_irq_chk(exp, tag);
    end
  join
endtask

task automatic t_d_err();
  frame_cfg_t c2 = mk_cfg(8, 1'b1, 1'b1, 1'b1);   // 8E2
  frame_cfg_t c  = mk_cfg(8, 1'b0, 1'b1, 1'b1);   // 8E1
  real b = bit_ns(BAUD_RATE[BAUD_I115200]);
  logic [31:0] s, r;
  set_watchdog(20_000_000.0);
  tb_start();
  // (a) từng loại lỗi
  uart_setup(c2, BAUD_I115200);
  rx_and_check(8'h5A, c2, b, "D-ERR parity",           1'b1, 1'b0, 1'b0);
  rx_and_check(8'hA5, c2, b, "D-ERR stop 1",           1'b0, 1'b1, 1'b0);
  rx_and_check(8'h3C, c2, b, "D-ERR stop 2",           1'b0, 1'b0, 1'b1);
  rx_and_check(8'hC3, c2, b, "D-ERR parity + stop 1",  1'b1, 1'b1, 1'b0);
  rx_and_check(8'h81, c2, b, "D-ERR parity + stop 2",  1'b1, 1'b0, 1'b1);
  rx_and_check(8'h7E, c2, b, "D-ERR khung đúng cuối");
  // (b) overrun giữ cờ của khung A
  uart_setup(c, BAUD_I115200);
  utx.send(8'h35, c, b, 1'b1, 1'b0, 1'b0, 1.0);
  check(vuart.rts_n === 1'b1, "D-ERR: rts_n = 1 khi bộ đệm đầy");
  utx.send(8'hCA, c, b, 1'b0, 1'b1, 1'b0, 1.0);
  rd_stat(s);
  check(s[ST_RX_DONE] === 1'b1 && s[ST_PARITY_ERR] === 1'b1, "D-ERR overrun: giữ rx_done, parity_err của khung A");
  check(s[ST_OVERRUN] === 1'b1,   "D-ERR overrun: overrun = 1");
  check(s[ST_FRAME_ERR] === 1'b0, "D-ERR overrun: cờ frame_err của khung B bị bỏ");
  check(vuart.rts_n === 1'b1,     "D-ERR overrun: rts_n = 1 xuyên overrun");
  rd(ADDR_RXDATA, r);
  check_eq(r, 32'h35, "D-ERR overrun: RXDATA giữ khung A");
  repeat (2) @(vapb.cb);
  #1;
  check(vuart.rts_n === 1'b0, "D-ERR: rts_n = 0 sau khi đọc RXDATA");
  rd_chk(ADDR_STAT, STAT_RESET, "D-ERR: STAT = 0x1 sau khi đọc RXDATA");
  if (n_errors == 0) cov.sample_err(E_NONE);
  // (c) irq theo IER: gửi khung song song với việc đọc STAT liên tục; kiểm irq 2 chu kỳ sau lần đọc đầu thấy cờ lên
  wr(ADDR_IER, 32'h0);
  d_rx_irq(8'h5A, c, b, 1'b1, 1'b0, 1'b0, ST_RX_DONE, 1'b0, "D-ERR IER=0 có lỗi parity");
  rd(ADDR_RXDATA, r);
  wr(ADDR_IER, IER_ERR);
  d_irq_chk(1'b0, "D-ERR IER_ERR khi rảnh");
  d_rx_irq(8'hA3, c, b, 1'b0, 1'b0, 1'b0, ST_RX_DONE, 1'b0, "D-ERR IER_ERR khung đúng (không bật rx_done_ie)");
  rd(ADDR_RXDATA, r);
  check_eq(r, 32'hA3, "D-ERR RXDATA khung đúng");
  d_rx_irq(8'h3C, c, b, 1'b1, 1'b0, 1'b0, ST_RX_DONE, 1'b1, "D-ERR IER_ERR lỗi parity");
  rd(ADDR_RXDATA, r);
  d_irq_chk(1'b0, "D-ERR IER_ERR sau đọc RXDATA (parity)");
  d_rx_irq(8'hC3, c, b, 1'b0, 1'b1, 1'b0, ST_RX_DONE, 1'b1, "D-ERR IER_ERR lỗi frame");
  rd(ADDR_RXDATA, r);
  d_irq_chk(1'b0, "D-ERR IER_ERR sau đọc RXDATA (frame)");
  utx.send(8'h11, c, b, 1'b0, 1'b0, 1'b0, 1.0);
  d_rx_irq(8'h22, c, b, 1'b0, 1'b0, 1'b0, ST_OVERRUN, 1'b1, "D-ERR IER_ERR overrun");
  rd_stat(s);
  check(s[ST_OVERRUN] === 1'b1, "D-ERR IER_ERR: overrun = 1");
  rd(ADDR_RXDATA, r);
  check_eq(r, 32'h11, "D-ERR overrun hai khung đúng: RXDATA = khung đầu");
  d_irq_chk(1'b0, "D-ERR IER_ERR sau đọc RXDATA (overrun)");
  if (n_errors == 0) cov.sample_irq(3);
  wr(ADDR_IER, IER_RX_DONE);
  d_irq_chk(1'b0, "D-ERR IER_RX_DONE khi rảnh (không có rx_done)");
  d_rx_irq(8'h77, c, b, 1'b0, 1'b0, 1'b0, ST_RX_DONE, 1'b1, "D-ERR IER_RX_DONE khung đúng");
  rd(ADDR_RXDATA, r);
  check_eq(r, 32'h77, "D-ERR IER_RX_DONE RXDATA");
  d_irq_chk(1'b0, "D-ERR IER_RX_DONE sau đọc RXDATA");
  if (n_errors == 0) cov.sample_irq(2);
  wr(ADDR_IER, IER_TX_DONE);
  d_irq_chk(1'b1, "D-ERR IER_TX_DONE khi rảnh");
  wr(ADDR_IER, IER_ERR | IER_RX_DONE);
  d_irq_chk(1'b0, "D-ERR IER_ERR|IER_RX_DONE khi rảnh (tx_done_ie = 0)");
  wr(ADDR_IER, 32'h7);
  d_irq_chk(1'b1, "D-ERR IER = 7 khi rảnh (tx_done)");
  wr(ADDR_IER, 32'h0);
  d_irq_chk(1'b0, "D-ERR IER = 0");
endtask
