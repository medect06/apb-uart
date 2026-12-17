# Kiểm chứng APB–UART từ đặc tả đến kết quả

[Trang dự án](../../README.md) · [Verification guide in English](../verification.md) · [Cách chạy Questa](../../verification/questa/README.md)

Testbench đóng vai CPU ở phía APB và thiết bị nối tiếp ở phía UART. Nhiệm vụ của đội là tạo tình huống, dự đoán phản hồi của `apb_uart` và phát hiện sai lệch qua 16 cổng của thiết kế. Bắt đầu bằng [P1.2](../../public-tests/tb/tests/t_p1_2.sv) để theo dõi một lần đọc STAT sau reset.

| Bước | Việc cần làm | Mở tài liệu hoặc mã nguồn |
|---|---|---|
| 1 | Tách hành vi thành điều kiện quan sát được | [90 tình huống](requirements.md) |
| 2 | Ghép yêu cầu với mã test và tiêu chí đạt | [Testplan E4](test-plan.md) |
| 3 | Nối DUT, CPU mô phỏng và thiết bị UART | [tb_top.sv](../../public-tests/tb/tb_top.sv) |
| 4 | Viết và đăng ký test | [20 test P](../../public-tests/tb/tests/) · [17 mã D](../../verification/questa/overlay/tb/tests_pkg.sv) |
| 5 | Kiểm tra giao thức theo chu kỳ | [9 assertion](assertions.md) |
| 6 | Đối chiếu kết quả mô phỏng | [Bảng E5](simulation-results.md) |
| 7 | Đánh giá độ phủ và khả năng phát hiện lỗi | [Coverage và thử lỗi](mutation-testing.md) |

## Đọc một phép kiểm cụ thể

1. Trong [P1.2](../../public-tests/tb/tests/t_p1_2.sv), tìm `ADDR_STAT`. Sau reset, bit `tx_done` bằng 1 nên giá trị mong đợi của STAT là `0x00000001`.
2. Trong [tests_pkg.sv](../../public-tests/tb/tests_pkg.sv), theo lời gọi từ `rd_chk` tới `rd`. [APB master](../../public-tests/tb/apb_master.sv) điều khiển [interface APB](../../public-tests/tb/apb_if.sv) qua SETUP và ACCESS. CPU mô phỏng đọc địa chỉ `0x010`.
3. Kiểm tra `PSLVERR` và so sánh `PRDATA` với giá trị mong đợi. Xem [tb_pkg.sv](../../public-tests/tb/tb_pkg.sv) để hiểu cách đếm phép kiểm và ghi kết quả.
4. Tìm P1.2 trong [E5](simulation-results.md). Mỗi dòng tổng hợp nhiều phép kiểm. Khi gặp FAIL, mở sim.log và tìm dòng ERR đầu tiên trước khi suy luận nguyên nhân.

## Từ một byte tới ma trận UART

[UART Ext TX](../../public-tests/tb/uart_ext_tx.sv) phát vào chân RX của DUT. [Scoreboard](../../public-tests/tb/scoreboard.sv) kiểm tra byte nhận và các cờ lỗi đọc qua APB. Theo chiều ngược lại, [UART Ext RX](../../public-tests/tb/uart_ext_rx.sv) giải mã tín hiệu TX của DUT. [Register model](../../public-tests/tb/reg_model.sv) dự đoán giá trị thanh ghi và lỗi truy cập.

[D-MATRIX](../../verification/questa/overlay/tb/tests/t_d_matrix.sv) dùng một task cho 10 tốc độ. Mỗi tốc độ có 24 dạng khung từ 4 độ dài dữ liệu, 3 chế độ parity và 2 số stop bit. Một lần phát và ba lần nhận ở −2%, 0%, +2% cho mỗi dạng tạo 240 phép thử TX và 720 phép thử RX trong toàn ma trận.

[Khung của giảng viên](../../public-tests/README.md) cung cấp 20 mã P, checker và [mô hình coverage](../../public-tests/tb/coverage.sv). Đội bổ sung bảy test định hướng cùng mười mã ma trận trong [thư mục riêng](../../verification/questa/overlay/tb/tests/). [D-BAUD](../../verification/questa/overlay/tb/tests/t_d_baud.sv) lấy mẫu từng độ lệch sau khi kiểm RX. [D-ERR](../../verification/questa/overlay/tb/tests/t_d_err.sv) ghi nhận nguồn ngắt RX và lỗi sau kiểm tra.

## Thực hành

Tìm `D-E4` trong [nhóm G2](test-plan.md#g2). Dự đoán PSLVERR nếu TX đang bận và CPU ghi BAUD với PSTRB bằng 0010 rồi 1100. So với [test](../../verification/questa/overlay/tb/tests/t_d_e4.sv) và [mạch giải mã](../../rtl/uart_apb_decode.v). Lần đầu chọn byte có hiệu lực nên bị từ chối. Lần sau chỉ chọn hai byte cao nên thanh ghi giữ nguyên và không báo lỗi.

G1–G7 trong testplan là các nhóm chức năng của phần A. Xem [mốc triển khai G1–G9](../milestones.md) để theo dõi tiến độ thiết kế. Giảng viên phụ trách 108 test H khi chấm. Báo cáo này chỉ trình bày bằng chứng của đội và [nguồn tài liệu](../attribution.md).
