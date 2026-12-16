// D-LANE — spec 4 / 5.2: pstrb từng byte (lane) cho mọi thanh ghi, kể cả E3 chỉ tính lane 0.
// Nội dung kiểm: (a) với TXDATA, CFG, BAUD, IER: 16 giá trị pstrb × 4 mẫu pwdata (0xFFFF_FFFF, 0xA5A5_A5A5, 0x5A5A_5A5A,
//   0): pslverr theo mô hình (rm.predict_err, gồm E5 khi div_int ghép = 0); đọc lại khớp mô hình (lane không bật giữ giá trị
//   cũ). (b) CTRL: ghi 0x100 với pstrb[1] = 0 không reset mềm; ghi 0x100 với pstrb = 0010 reset mềm; ghi 0xFFFF_FFFF với
//   pstrb = 0001 chỉ start_tx (bit 8 bị bỏ qua), phát đúng một khung 0x5A; ghi 0x1 với pstrb = 1110 không start.
//   (c) TX bận (9 600 baud): ghi TXDATA pstrb = 1110 và CTRL 0x1 pstrb = 1110 → không lỗi, TXDATA giữ 0x3C; ghi TXDATA
//   hoặc CTRL start với pstrb = 0001 → E3.
// Nền: trước mỗi lần ghi ở (a) nạp ~pwdata ^ 0x0F0F để lane bật và lane giữ đều khác mẫu ghi.
// Tiêu chí đạt: pslverr, giá trị đọc lại, khung phát đúng theo từng lane.
// Ca TB biên: B1.02 (register_mask), B2.03 (busy_writes), B6.02 (quét mask CTRL). Bắt lỗi kiểu R1 (lane sai) ở D2.
task automatic t_d_lane();
  logic [31:0] pat [4] = '{32'hFFFF_FFFF, 32'hA5A5_A5A5, 32'h5A5A_5A5A, 32'h0000_0000};
  logic [11:0] rw  [4] = '{ADDR_TXDATA, ADDR_CFG, ADDR_BAUD, ADDR_IER};
  frame_cfg_t c = mk_cfg(8);
  real b = bit_ns(BAUD_RATE[BAUD_I115200]);
  real fr = real'(frame_bits(c)) * b;
  real b96 = bit_ns(BAUD_RATE[BAUD_I9600]);
  real fr96 = real'(frame_bits(c)) * b96;
  int e;
  logic [31:0] s;
  rx_frame_t f;
  bit ok;
  set_watchdog(30_000_000.0);
  tb_start();
  // (a) ghi từng lane các thanh ghi RW
  foreach (rw[i]) begin
    for (int k = 0; k < 4; k++) begin
      for (int m = 0; m < 16; m++) begin
        wr(rw[i], ~pat[k] ^ 32'h0000_0F0F, 4'hF);   // nền khác mẫu ở mọi lane, BAUD nền hợp lệ
        e = rm.predict_err(rw[i], 1'b1, 4'(m), pat[k]);
        wr(rw[i], pat[k], 4'(m), e != E_NONE);
        rd_chk(rw[i], rm.exp_read(rw[i]), $sformatf("D-LANE %s pwdata=0x%08h pstrb=%b", REG_NAME[rw[i][4:2]], pat[k], 4'(m)));
      end
    end
  end
  wr(ADDR_CFG,    32'h0, 4'hF);
  wr(ADDR_BAUD,   BAUD_RESET, 4'hF);
  wr(ADDR_IER,    32'h0, 4'hF);
  wr(ADDR_TXDATA, 32'h0, 4'hF);
  // (b) CTRL
  uart_setup(c, BAUD_I115200);
  wr(ADDR_IER, 32'h5);
  wr(ADDR_CTRL, 32'h0000_0100, 4'b0001);
  wr(ADDR_CTRL, 32'h0000_0100, 4'b1101);
  rd_chk(ADDR_IER, 32'h5, "D-LANE CTRL 0x100 không có pstrb[1]: không reset mềm (IER giữ)");
  rd_chk(ADDR_BAUD, {16'h0, BAUD_REG[BAUD_I115200]}, "D-LANE: BAUD giữ khi không reset mềm");
  wr(ADDR_CTRL, 32'h0000_0100, 4'b0010);
  apb.idle(2);
  rm.reset();
  check_model_regs("D-LANE CTRL 0x100 pstrb=0010: reset mềm");
  uart_setup(c, BAUD_I115200);
  wr(ADDR_CTRL, 32'h0000_0001, 4'b1110);
  #(2.0 * fr);
  check(urx.pending() == 0, "D-LANE CTRL start_tx pstrb=1110: không phát khung");
  wr(ADDR_TXDATA, 32'h5A);
  wr(ADDR_CTRL, 32'hFFFF_FFFF, 4'b0001);
  wait_tx_done(3.0 * fr + 10_000.0, "D-LANE start pstrb=0001");
  get_frame(2.0 * fr, "D-LANE start pstrb=0001", ok, f);
  if (ok) check_frame(f, 8'h5A, c, b, "D-LANE khung start pstrb=0001");
  rd_chk(ADDR_BAUD, {16'h0, BAUD_REG[BAUD_I115200]}, "D-LANE: bit 8 bị bỏ qua khi pstrb[1] = 0 (BAUD giữ)");
  #(2.0 * fr);
  check(urx.pending() == 0, "D-LANE: chỉ một khung trên tx");
  // (c) E3 theo lane 0
  uart_setup(c, BAUD_I9600);
  tx_char(8'h3C);
  rd_stat(s);
  check(s[ST_TX_DONE] === 1'b0, "D-LANE: tx_done = 0 sau start_tx");
  wr(ADDR_TXDATA, 32'h0000_0011, 4'b1110, 1'b0);
  wr(ADDR_CTRL,   32'h0000_0001, 4'b1110, 1'b0);
  wr(ADDR_TXDATA, 32'h0000_0011, 4'b0001, 1'b1);
  wr(ADDR_CTRL,   32'h0000_0001, 4'b0001, 1'b1);
  cov.sample_err(E3);
  rd_chk(ADDR_TXDATA, 32'h3C, "D-LANE E3: TXDATA giữ 0x3C");
  wait_tx_done(2.0 * fr96, "D-LANE E3");
  get_frame(fr96, "D-LANE E3", ok, f);
  if (ok) check_frame(f, 8'h3C, c, b96, "D-LANE khung 0x3C");
  #(2.0 * fr96);
  check(urx.pending() == 0, "D-LANE E3: chỉ một khung trên tx");
endtask
