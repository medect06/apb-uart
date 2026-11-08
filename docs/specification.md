# Đặc tả làm việc APB-UART

Nguồn hiện có: [HTML hướng dẫn 1.1 ngày 01/11/2026](reference/HD-APB-UART-tuong-tac.html). Đây là bản tóm tắt để bắt đầu thiết kế, chưa thay thế tài liệu đặc tả/tiêu chí chấm gốc. Hình trên HTML là minh họa, không phải bằng chứng mô phỏng của repo này.

## Giao tiếp bắt buộc của apb_uart

| Hướng | Cổng | Độ rộng |
|---|---|---:|
| vào | pclk, presetn, psel, penable, pwrite | mỗi cổng 1 |
| vào | paddr | 12 |
| vào | pstrb | 4 |
| vào | pwdata | 32 |
| vào | rx, cts_n | mỗi cổng 1 |
| ra | pready, pslverr | mỗi cổng 1 |
| ra | prdata | 32 |
| ra | tx, rts_n, irq | mỗi cổng 1 |

Sau reset: `tx=1`, `rts_n=1`, `irq=0`, `pslverr=0`, `pready=1`. Clock duy nhất `pclk`; RX và CTS đi qua 2 flip-flop đồng bộ. Không tạo clock từ logic.

## Thanh ghi

[registers.json](../spec/registers.json) là nguồn chuẩn địa chỉ/bitfield/reset trong repo. Bit RFU đọc 0, ghi không tác dụng.

| Offset | Tên | Quyền | Reset | Ý nghĩa |
|---|---|---|---|---|
| 0x000 | TXDATA | RW | 0 | dữ liệu phát [7:0] |
| 0x004 | RXDATA | RO | 0 | dữ liệu nhận [7:0], bit cao ngoài độ dài khung bằng 0 |
| 0x008 | CFG | RW | 0 | data_bits[1:0], stop_bits[2], parity_en[3], parity_type[4], tx_dis[5], rx_dis[6] |
| 0x00C | CTRL | RW | 0 | start_tx[0], soft_rst[8]; bit lệnh đọc trả 0 |
| 0x010 | STAT | RO | 1 | tx_done[0], rx_done[1], parity_err[2], rx_busy[3], tx_dis[4], rx_dis[5], frame_err[6], overrun[7] |
| 0x014 | BAUD | RW | 0x900D | div_int[11:0], div_frac[15:12] |
| 0x018 | IER | RW | 0 | tx_done_ie[0], rx_done_ie[1], err_ie[2] |

`data_bits`: 00/01/10/11 tương ứng 5/6/7/8 bit. `stop_bits`: 0/1 tương ứng 1/2 stop. `parity_type`: 1 chẵn, 0 lẻ, có hiệu lực khi parity_en=1. `CFG=0` sau reset là **5N1**, không phải 8N1; 8N1 dùng `CFG=0x03`.

Đọc RXDATA xóa rx_done/parity_err/frame_err/overrun. Không có FIFO; khi chưa đọc mà nhận thêm khung, ghi nhận overrun theo đặc tả và bỏ khung mới.

## APB và lỗi

Mỗi giao dịch: setup `psel=1,penable=0`, access `psel=penable=1`. Cập nhật trạng thái tại cạnh lên kết thúc access. `pready=1`, `pslverr` chỉ bật trong access. Giao dịch lỗi không được có tác dụng phụ.

| Mã | Điều kiện theo HTML |
|---|---|
| E1 | Địa chỉ ngoài bảng, kể cả lệch căn 4 byte; đọc trả 0 |
| E2 | Ghi RXDATA hoặc STAT |
| E3 | Ghi TXDATA hoặc yêu cầu start_tx khi tx_done=0; cần đối chiếu trường hợp pstrb=0 |
| E4 | Ghi byte cấu hình CFG/BAUD có hiệu lực khi TX hoặc RX đang bận |
| E5 | div_int sau khi ghép byte ghi BAUD bằng 0 |

Ghi `CTRL.soft_rst=1` ưu tiên hơn start_tx, không báo pslverr, hủy khung; hoàn tất reset trong 2 clock và nhận lệnh từ clock thứ 3. Phải xét `pstrb[1]` cho bit 8, không kích hoạt reset khi byte đó không được chọn.

## UART và ngắt

TX xét CTS đã đồng bộ trước start; khung đã bắt đầu phải phát hết. RX lấy mẫu 16×: xác nhận start ở tick 8, mỗi data/parity/stop sau 16 tick. Kiểm tra mọi stop bit; về IDLE ngay sau lấy mẫu giữa stop cuối. Yêu cầu RX lệch baud ±2%.

`irq = (IER[0] & tx_done) | (IER[1] & rx_done) | (IER[2] & (parity_err | frame_err | overrun))`, phản ánh thay đổi trong ≤2 clock.

## Wrapper SPI và TT (chưa triển khai)

`spi2apb`: slave Mode 0, MSB trước, khung 56 bit, SCLK ≤ pclk/10. B0 command, B1 turnaround, B2–B5 data big-endian, B6 status (cmd_err[1], pslverr[0]). Command bit7 ghi/đọc, bit[6:4]=0, bit[3:0]=paddr[5:2]. Đọc APB sau bit8, ghi sau bit48; read đã thực hiện vẫn có tác dụng phụ khi CS kết thúc sớm. MISO=0 khi CS cao; đồng bộ CS/SCLK/MOSI trong pclk, không clock FF bằng SCLK.

Wrapper dự kiến `tt_um_hust_apb_uart`; ui[0..4]=RX/CTS/CS/SCLK/MOSI; uo[0..6]=TX/RTS/MISO/tx_done/rx_done/parity_err/irq. Chân scan/test dự phòng, uio_oe=0. Đối chiếu template của lớp trước khi tạo wrapper/config TT.

## Điểm cần đối chiếu trước khi khóa thiết kế

- Cần bản `02-SPEC-APB-UART-DDAS.md`, tiêu chí chấm, 20 test công khai, phiên bản template TT của lớp.
- HTML bảng E3 và JavaScript minh họa khác nhau ở ghi TXDATA bận với pstrb=0; không lấy JavaScript làm chuẩn thay đặc tả.
- Ưu tiên khi đọc RXDATA trùng RX hoàn tất; sticky/ghi đè cờ lỗi trong overrun.
- Hành vi tx_dis/rx_dis khi đang phát/thu; rts_n sau nhả reset và khi buffer trống.
- Cách reset pha baud/TX/RX, ưu tiên khi reset mềm trùng lệnh lỗi.
- SDC input/output delay, corner và cấu hình công cụ chính thức; 40 ns chưa đủ để tạo bộ ràng buộc sign-off hoàn chỉnh.
