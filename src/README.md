# RTL

Mã tổng hợp được dùng `.v` (Verilog-2001); dùng `.sv` khi công cụ môn học đã xác nhận hỗ trợ. Testbench để ở `test/`. Một module cùng tên file, `default_nettype none`, nonblocking cho thanh ghi; không `initial`, `#delay`, `$display` hoặc gọi trực tiếp cell `sky130_` trong RTL.

Đã triển khai: [baud_gen.v](baud_gen.v).

Hợp đồng baud generator:

- Tất cả trạng thái dùng `pclk`, reset bất đồng bộ khi `presetn = 0`.
- `load_i = 1` xóa pha và không phát tick; `enable_i = 0` hoặc `div_int_i = 0` cũng xóa pha, giữ tick bằng 0.
- Chu kỳ hoạt động đầu tiên sau khởi động lại phát tick; các khoảng tiếp theo dài `div_int` hoặc `div_int+1` clock.
- Trong 16 khoảng tick, tổng độ dài bằng `16*div_int + div_frac` clock.
- Cấu hình phải giữ ổn định khi hoạt động; sau thay đổi cấu hình, phía tích hợp phải phát `load_i`.
- `tick_o` là clock enable, không dùng làm clock. Với D = 1, tick có thể cao ở các chu kỳ liên tiếp.
- Đây là hợp đồng module nội bộ được đề xuất, chưa phải giao tiếp tích hợp đã chốt trong đặc tả môn học.

Các module dự kiến `apb_uart`, register bank, `uart_tx`, `uart_rx`, bộ đồng bộ, `spi2apb`, `tt_um_hust_apb_uart` chưa tạo stub giả; xem [kiến trúc](../docs/architecture.md).
