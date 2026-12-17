# Bước 7 · Coverage và thử lỗi

[Tổng quan](README.md) · [Yêu cầu](requirements.md) · [Testplan E4](test-plan.md) · [Assertion](assertions.md) · [Kết quả E5](simulation-results.md) · [Thử lỗi](mutation-testing.md)

[Questa, seed 1](../../reports/coverage/README.md) ghi nhận 187/187 statement, 115/115 branch và 11/11 trạng thái FSM trên sáu module RTL. Ba covergroup đạt [367/367 bin](../../reports/coverage/fc-v3/full-functional.txt). Mô hình có hai cross riêng cho dạng khung × baud và dạng khung × độ lệch. Kết quả chỉ áp dụng cho tình huống đã mô hình hóa.

## Mười phép thử có đối chứng trên V3

Mỗi dòng dùng một ca Icarus định hướng trên RTL sạch và trên một bản sao chỉ thay đổi một dòng RTL. Cả mười ca đạt trên bản sạch và phát hiện sai khác trên bản cài lỗi. Điểm kiểm đầu tiên cho biết triệu chứng, nguyên nhân nằm ở thay đổi RTL. Ví dụ m08 thay bộ chia nhưng bị phát hiện ở stop bit.

| Mã | Lỗi cài | Test | Biến thể | Gốc | Có lỗi | Điểm kiểm đầu tiên |
|---|---|---|---|---|---|---|
| m01 | Bỏ chặn ghi STAT | [B2.02](../../verification/boundary/apb_cases.svh) | stat-mf | PASS | FAIL | APB_ERROR |
| m02 | Bỏ điều kiện RX bận | [B2.04](../../verification/boundary/apb_cases.svh) | rx-mf-cfg-first | PASS | FAIL | APB_ERROR |
| m03 | Sai byte cho CFG | [B1.02](../../verification/boundary/apb_cases.svh) | cfg-m1 | PASS | FAIL | REG_VALUE |
| m04 | Sai byte cho reset mềm | [B6.02](../../verification/boundary/apb_cases.svh) | idle-m2 | PASS | FAIL | SOFT_RESET_EDGE1 |
| m05 | Phát 7 bit ở cấu hình 6 bit | [B3.02](../../verification/boundary/uart_cases.svh) | 6E1-115200-96 | PASS | FAIL | TX_PARITY |
| m06 | Giữ rx_done sau khi đọc | [B4.01](../../verification/boundary/uart_cases.svh) | 8N1-115200-d+0 | PASS | FAIL | REG_VALUE |
| m07 | Bỏ ngắt parity | [B6.01](../../verification/boundary/uart_cases.svh) | parity-ier4 | PASS | FAIL | IRQ_STAT_LEVEL |
| m08 | Tăng chu kỳ bộ chia | [B3.01](../../verification/boundary/uart_cases.svh) | 8N1-115200 | PASS | FAIL | TX_STOP |
| m09 | Bỏ reset khi TX bận | [B6.02](../../verification/boundary/apb_cases.svh) | tx-low-mf | PASS | FAIL | SOFT_RESET_EDGE1 |
| m10 | Đảo parity phát | [B3.02](../../verification/boundary/uart_cases.svh) | 8E1-115200-96 | PASS | FAIL | TX_PARITY |

Đây là phép thử nội bộ với ca chọn trước. Chưa có kết quả chạy đủ 37 ca Questa trên từng bản lỗi hay điểm D2 chính thức. Lệnh `make controls` chạy [năm phép đối chứng khác](../../verification/boundary/run.py), gồm cả SPI. Không cộng hai bộ để tính điểm.
