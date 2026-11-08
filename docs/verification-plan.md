# Kế hoạch kiểm chứng

Đây là ma trận dự kiến; chỉ test BG-01 có testbench hiện tại. Chưa có kết quả test công khai hoặc coverage của lõi. Bằng chứng phải ghi tool/version, commit, lệnh, log và mức kiểm tra.

| REQ | Nội dung | Kiểm tra dự kiến | Hiện trạng |
|---|---|---|---|
| BG-01 | Khoảng tick và trung bình phân số | tb_baud_gen: 49 cấu hình, biên, reset/load/disable | Có testbench |
| APB-01 | Reset/mapping/RFU/readback | Đọc mọi địa chỉ hợp lệ, reset từng bit | Chưa có |
| APB-02 | Setup/access, back-to-back, zero wait | Bus driver/monitor chỉ qua cổng | Chưa có |
| APB-03 | pstrb và E1–E5, không tác dụng phụ khi lỗi | Từng byte lane, lỗi và no-op | Chưa có |
| UART-01 | TX 24 kiểu khung | Decode chân TX, kiểm tra bit/parity/stop/timing | Chưa có |
| UART-02 | RX 24 kiểu khung, ±2% | UART source độc lập thời gian, back-to-back, lệch pha | Chưa có |
| UART-03 | False start, parity/frame error, overrun | Chèn lỗi cả hai stop, full buffer | Chưa có |
| FLOW-01 | RTS/CTS, disable | CTS trước/giữa khung, RX full/read | Chưa có |
| CTRL-01 | IRQ và soft reset | Nguồn ngắt riêng/kết hợp, reset giữa khung, ưu tiên | Chưa có |
| SPI-01 | 56 bit Mode 0, turnaround/status/abort | Master BFM, tốc độ/pha biên, CS hủy | Chưa có |
| PHY-01 | Netlist/LEC/STA/layout/GLS | Bộ test chung RTL/netlist, SDF tt/ss/ff | Chưa chạy |

Testbench SystemVerilog không đọc state nội bộ `apb_uart`. Expected UART được tính từ cấu hình và dữ liệu stimulus, không lấy output DUT làm chuẩn. Dùng timeout cho tác vụ chờ và `$fatal` khi không đạt. Waveform chỉ hỗ trợ debug, không thay scoreboard.

Mục tiêu môn học: 20 test công khai trên RTL/netlist, statement/branch ≥90% bằng Questa. Chưa có bộ test đó trong repo. Số trường hợp tb_baud_gen không thay thế số test công khai.
