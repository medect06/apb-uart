// D-E2 — spec 5.2 E2: ghi thanh ghi chỉ đọc RXDATA (0x004) và STAT (0x010).
// Nội dung kiểm: nhận một khung 8E1 có lỗi parity (STAT có rx_done, parity_err; RXDATA = 0xA5). Với 5 giá trị pstrb
//   (1111, 0000, 0001, 0010, 1110) ghi 0xFFFF_FFFF và 0x0 vào RXDATA rồi STAT → pslverr = 1 (kể cả pstrb = 0, SI-20).
//   Sau các lệnh ghi lỗi: STAT giữ nguyên giá trị trước đó, RXDATA vẫn là 0xA5 và còn nguyên cờ; đọc RXDATA xoá cờ; sau
//   đó đọc RXDATA làm mốc, ghi lỗi lần nữa: STAT = 0x1, RXDATA bằng mốc (không nêu giá trị tuyệt đối), không có khung nào trên tx.
// Tiêu chí đạt: mọi lệnh ghi E2 có pslverr = 1; STAT, RXDATA không đổi do lệnh ghi lỗi.
// Ca TB biên: B2.02 (apb_cases.svh, readonly_register). Phủ nhánh E2 của uart_apb_decode.
task automatic t_d_e2();
  frame_cfg_t c = mk_cfg(8, 1'b0, 1'b1, 1'b1);   // 8E1
  real b = bit_ns(BAUD_RATE[BAUD_I115200]);
  real fr = real'(frame_bits(c)) * b;
  logic [3:0] strbs [5] = '{4'b1111, 4'b0000, 4'b0001, 4'b0010, 4'b1110};
  logic [31:0] s0, s1, r, r0, r1;
  set_watchdog(5_000_000.0);
  tb_start();
  uart_setup(c, BAUD_I115200);
  sb.expect_frame(data_mask(c, 8'hA5), 1'b1, 1'b0, 1'b0, "D-E2 khung lỗi parity");
  utx.send(8'hA5, c, b, 1'b1, 1'b0, 1'b0, 1.0);
  wait_rx_done(fr + 10_000.0, "D-E2", s0);
  check(s0[ST_PARITY_ERR] === 1'b1, "D-E2: parity_err = 1 trước các lệnh ghi lỗi");
  foreach (strbs[i]) begin
    wr(ADDR_RXDATA, 32'hFFFF_FFFF, strbs[i], 1'b1);
    wr(ADDR_RXDATA, 32'h0000_0000, strbs[i], 1'b1);
    wr(ADDR_STAT,   32'hFFFF_FFFF, strbs[i], 1'b1);
    wr(ADDR_STAT,   32'h0000_0000, strbs[i], 1'b1);
    cov.sample_err(E2);
    rd_stat(s1);
    check_eq(s1, s0, $sformatf("D-E2: STAT không đổi sau ghi lỗi pstrb=%b", strbs[i]));
  end
  rd(ADDR_RXDATA, r);
  sb.check_rx(r, s1);                       // RXDATA = 0xA5, rx_done, parity_err
  rd_stat(s1);
  check_eq(s1, STAT_RESET, "D-E2: STAT = 0x1 sau khi đọc RXDATA xoá cờ");
  rd(ADDR_RXDATA, r0);                      // mốc: RXDATA v2 giữ byte cũ, chỉ cờ bị xoá
  wr(ADDR_RXDATA, 32'hFFFF_FFFF, 4'hF, 1'b1);
  wr(ADDR_STAT,   32'hFFFF_FFFF, 4'hF, 1'b1);
  rd(ADDR_RXDATA, r1);
  check_eq(r1, r0, "D-E2: RXDATA không đổi sau hai lệnh ghi bị từ chối");
  rd_chk(ADDR_STAT, STAT_RESET, "D-E2: STAT = 0x1 sau ghi lỗi khi RX trống");
  #(2.0 * fr);
  check(urx.pending() == 0, "D-E2: không có khung nào trên tx");
endtask
