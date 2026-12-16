// D-E4 — spec 5.2 E4: ghi CFG hoặc BAUD khi bộ phát bận (tx_done = 0) hoặc bộ thu bận (rx_busy = 1).
// Nội dung kiểm: (a) TX bận (9 600 baud): ghi CFG lane 0 (pstrb = 1111, 0001) → pslverr = 1; ghi BAUD lane 0/1 (1111, 0001,
//   0010) → pslverr = 1; ghi CFG pstrb = 1110 và BAUD pstrb = 1100 → không lỗi, giá trị không đổi (E4 chỉ tính lane 0, 1,
//   SI-02); CFG, BAUD đọc lại như cũ; khung đang phát vẫn đúng 0x96 8N1 9 600 baud. Sau khi xong: ghi CFG hợp lệ không lỗi.
//   (b) RX bận: chờ rx_busy = 1 trong lúc nhận khung 0xC3, ghi CFG, BAUD như (a) → pslverr = 1 và giá trị không đổi; ghi
//   TXDATA khi RX bận mà TX rảnh → không lỗi (E3 chỉ xét tx_done). Khung đang nhận vẫn đúng 0xC3.
// Tiêu chí đạt: pslverr đúng từng giao dịch, CFG/BAUD không đổi khi lỗi, hai khung đúng.
// Ca TB biên: B2.04 (apb_cases.svh, configure_busy: 16 rảnh + 32 TX + 32 RX). Phủ nhánh E4 của uart_apb_decode.
task automatic t_d_e4();
  frame_cfg_t c = mk_cfg(8);
  real b = bit_ns(BAUD_RATE[BAUD_I9600]);
  real fr = real'(frame_bits(c)) * b;
  logic [31:0] s, r;
  rx_frame_t f;
  bit ok;
  set_watchdog(8.0 * fr);
  tb_start();
  uart_setup(c, BAUD_I9600);
  // (a) TX bận
  tx_char(8'h96);
  rd_stat(s);
  check(s[ST_TX_DONE] === 1'b0, "D-E4: tx_done = 0 sau start_tx");
  wr(ADDR_CFG,  32'h0000_000F, 4'b1111, 1'b1);
  wr(ADDR_CFG,  32'h0000_000F, 4'b0001, 1'b1);
  wr(ADDR_CFG,  32'h0000_000F, 4'b1110, 1'b0);
  wr(ADDR_BAUD, 32'h0000_8145, 4'b1111, 1'b1);
  wr(ADDR_BAUD, 32'h0000_8145, 4'b0001, 1'b1);
  wr(ADDR_BAUD, 32'h0000_8145, 4'b0010, 1'b1);
  wr(ADDR_BAUD, 32'h0000_8145, 4'b1100, 1'b0);
  cov.sample_err(E4);
  rd_chk(ADDR_CFG,  cfg_word(c),            "D-E4 TX bận: CFG giữ nguyên");
  rd_chk(ADDR_BAUD, {16'h0, BAUD_REG[BAUD_I9600]}, "D-E4 TX bận: BAUD giữ nguyên");
  wait_tx_done(2.0 * fr, "D-E4 TX");
  get_frame(fr, "D-E4 TX", ok, f);
  if (ok) check_frame(f, 8'h96, c, b, "D-E4 khung TX đang chạy");
  wr(ADDR_CFG, cfg_word(mk_cfg(8, 1'b1)), 4'hF, 1'b0);   // rảnh: ghi được
  rd_chk(ADDR_CFG, cfg_word(mk_cfg(8, 1'b1)), "D-E4 rảnh: CFG ghi được");
  uart_setup(c, BAUD_I9600);
  // (b) RX bận
  sb.expect_frame(data_mask(c, 8'hC3), 1'b0, 1'b0, 1'b0, "D-E4 RX");
  fork
    utx.send(8'hC3, c, b, 1'b0, 1'b0, 1'b0, 1.0);
    begin
      bit ok2;
      logic [31:0] s2;
      wait_stat(ST_RX_BUSY, 1'b1, 2.0 * fr, ok2, s2);
      check(ok2, "D-E4: rx_busy không lên 1 trong lúc nhận khung");
      if (ok2) begin
        wr(ADDR_CFG,  32'h0000_000F, 4'b1111, 1'b1);
        wr(ADDR_CFG,  32'h0000_000F, 4'b0001, 1'b1);
        wr(ADDR_BAUD, 32'h0000_8145, 4'b1111, 1'b1);
        wr(ADDR_BAUD, 32'h0000_8145, 4'b0001, 1'b1);
        wr(ADDR_BAUD, 32'h0000_8145, 4'b0010, 1'b1);
        wr(ADDR_CFG,  32'h0000_000F, 4'b1110, 1'b0);
        wr(ADDR_BAUD, 32'h0000_8145, 4'b1100, 1'b0);
        wr(ADDR_TXDATA, 32'h0000_005A, 4'b1111, 1'b0);
        cov.sample_err(E4);
        rd_chk(ADDR_CFG,    cfg_word(c),                   "D-E4 RX bận: CFG giữ nguyên");
        rd_chk(ADDR_BAUD,   {16'h0, BAUD_REG[BAUD_I9600]}, "D-E4 RX bận: BAUD giữ nguyên");
        rd_chk(ADDR_TXDATA, 32'h5A,                        "D-E4 RX bận: TXDATA ghi được (TX rảnh)");
      end
    end
  join
  wait_rx_done(fr + 10_000.0, "D-E4 RX", s);
  rd(ADDR_RXDATA, r);
  sb.check_rx(r, s);
endtask
