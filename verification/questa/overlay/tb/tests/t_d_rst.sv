// D-RST — spec 6.5: soft reset giữa khung và ưu tiên reset hơn start_tx.
// Nội dung kiểm: (a) ghi TXDATA = 0xA5 rồi CTRL = 0x101 (soft_rst + start_tx) khi rảnh: không phát khung nào trên tx,
//   tx = 1, các thanh ghi về giá trị reset, STAT = 0x1. (b) TX đang phát 0x55 ở 9 600 baud: sau 2,5 bit (tx đang ở mức thấp) ghi CTRL = 0x101
//   → pslverr = 0 (SI-01, kể cả tx_done = 0), tx = 1 trong 2 chu kỳ, STAT = 0x1, sau đó phát khung mới 0xA5 ở 115 200 baud
//   đúng. (c) RX đang nhận khung 0xFF ở 115 200 baud (giữa bit 4,5): soft_rst → từ chu kỳ thứ 3 STAT = 0x1 (rx_busy = 0, rx_done
//   = 0), RXDATA = 0, rts_n = 0; khung 0x5A kế tiếp nhận đúng.
// Tiêu chí đạt: các giá trị trên đúng; khung sau reset đúng.
// Ca TB biên: B6.02 (soft_reset: 0x101, quét mask, bốn trạng thái). Bắt lỗi cài ở reset mềm ở D2.
task automatic t_d_rst();
  frame_cfg_t c = mk_cfg(8);
  real b = bit_ns(BAUD_RATE[BAUD_I115200]);
  real fr = real'(frame_bits(c)) * b;
  real b96 = bit_ns(BAUD_RATE[BAUD_I9600]);
  real fr96 = real'(frame_bits(c)) * b96;
  logic [31:0] s;
  set_watchdog(40_000_000.0);
  tb_start();
  // (a) reset ưu tiên hơn start khi rảnh
  uart_setup(c, BAUD_I115200);
  wr(ADDR_IER, 32'h5);
  wr(ADDR_TXDATA, 32'hA5);
  wr(ADDR_CTRL, CTRL_SOFT_RST | CTRL_START_TX);
  apb.idle(2);
  rm.reset();
  check_model_regs("D-RST (a) sau CTRL = 0x101");
  rd_chk(ADDR_STAT, STAT_RESET, "D-RST (a) STAT");
  #(2.0 * fr);
  check(urx.pending() == 0, "D-RST (a): không có khung nào trên tx");
  check(vuart.tx === 1'b1, "D-RST (a): tx = 1");
  // (b) reset giữa khung TX
  uart_setup(c, BAUD_I9600);
  fork
    tx_char(8'h55);
    begin
      @(negedge vuart.tx);
      #(2.5 * b96);   // 0x55 LSB trước: data[1] = 0, tx đang ở mức thấp
    end
  join
  check(vuart.tx === 1'b0, "D-RST (b): tx đang ở mức thấp ngay trước soft_rst");
  wr(ADDR_CTRL, CTRL_SOFT_RST | CTRL_START_TX, 4'hF, 1'b0);
  repeat (2) @(vapb.cb);
  #1;
  check(vuart.tx === 1'b1, "D-RST (b): tx = 1 trong 2 chu kỳ sau soft_rst");
  rm.reset();
  rd_chk(ADDR_STAT, STAT_RESET, "D-RST (b) STAT sau soft_rst");
  #(fr96);
  urx.flush();
  uart_setup(c, BAUD_I115200);
  tx_and_check(8'hA5, c, b, "D-RST (b) khung sau soft_rst");
  // (c) reset giữa khung RX (dữ liệu 0xFF: đường nhàn rỗi sau reset, không có khung rác)
  fork
    begin
      #(100.0);   // để nhánh bên kia kịp chờ sườn xuống rx
      utx.send(8'hFF, c, b, 1'b0, 1'b0, 1'b0, 1.0);
    end
    begin
      @(negedge vuart.rx);
      #(4.5 * b);
      soft_reset();
      rd_stat(s);
      check_eq(s, STAT_RESET, "D-RST (c) STAT sau soft_rst giữa khung RX");
      rd_chk(ADDR_RXDATA, 32'h0, "D-RST (c) RXDATA = 0");
      check(vuart.rts_n === 1'b0, "D-RST (c): rts_n = 0 sau reset mềm");
    end
  join
  #(2.0 * b);
  rd_chk(ADDR_STAT, STAT_RESET, "D-RST (c) STAT sau khi khung bị huỷ đi qua");
  uart_setup(c, BAUD_I115200);              // soft_rst đưa CFG về 5N1: đặt lại 8N1 trước khi gửi khung 8N1
  rx_and_check(8'h5A, c, b, "D-RST (c) khung RX sau soft_rst");
endtask
