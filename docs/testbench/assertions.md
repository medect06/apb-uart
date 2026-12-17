# Bước 5 · Chín assertion cấp cổng

[Tổng quan](README.md) · [Yêu cầu](requirements.md) · [Testplan E4](test-plan.md) · [Assertion](assertions.md) · [Kết quả E5](simulation-results.md) · [Thử lỗi](mutation-testing.md)

[Top của testbench](../../public-tests/tb/tb_top.sv) nối checker vào cổng thiết kế. Sáu assertion theo dõi DUT và ba assertion kiểm tra master APB do testbench điều khiển. Cả chín thuộc khung của giảng viên.

| Assertion | Mục | Phía | Điểm kiểm |
|---|---|---|---|
| [ap_pready_const](../../public-tests/tb/checker.sv#L25) | 2 | DUT | PREADY luôn bằng 1 |
| [ap_pslverr_only_access](../../public-tests/tb/checker.sv#L28) | 5.2 | DUT | Chỉ báo lỗi ở ACCESS |
| [ap_pslverr_zero_in_reset](../../public-tests/tb/checker.sv#L31) | 2 | DUT | Reset không báo lỗi |
| [ap_prdata_known](../../public-tests/tb/checker.sv#L34) | 5.1 | DUT | PRDATA xác định khi ACCESS |
| [ap_reset_outputs](../../public-tests/tb/checker.sv#L37) | 2 | DUT | Đầu ra khi nhả reset |
| [ap_rts_eq](../../public-tests/tb/checker.sv#L48) | 6.4, 6.5 | DUT | RTS khi đọc STAT ngoài cửa sổ reset mềm |
| [ap_penable_after_psel](../../public-tests/tb/checker.sv#L53) | 5.1 | Master TB | PENABLE đi sau PSEL |
| [ap_stable_in_access](../../public-tests/tb/checker.sv#L56) | 5.1 | Master TB | Tín hiệu APB ổn định |
| [ap_psel_hold](../../public-tests/tb/checker.sv#L60) | 5.1 | Master TB | Giữ PSEL qua SETUP |

Ví dụ, ap_rts_eq chỉ kiểm khi đọc STAT ngoài cửa sổ reset mềm. Với IRQ, [D-ERR](../../verification/questa/overlay/tb/tests/t_d_err.sv) kiểm tại các thời điểm được chọn. Hiện chưa có assertion riêng theo dõi mọi chu kỳ khi IER bằng 0.
