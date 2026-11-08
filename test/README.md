# Kiểm chứng SystemVerilog

[tb_baud_gen.sv](tb_baud_gen.sv) kiểm tra qua cổng, không đọc trạng thái nội bộ DUT:

- 16 giá trị phân số × 3 phần nguyên (1, 13, 4095) và cấu hình reset BAUD (13, 9).
- Khoảng tick hợp lệ và tổng 16 khoảng đúng công thức.
- Load, disable, divisor bằng 0 và reset bất đồng bộ khi hoạt động.
- `$fatal` trả lỗi khi không đạt; watchdog giới hạn thời gian mô phỏng.

Chạy: `python scripts/project.py sim` từ repo. Test này chưa kiểm tra TX, RX, APB hay wrapper. Chưa có 20 test công khai của môn học hoặc kết quả coverage Questa.

Khi bổ sung DV, testbench dùng `.sv`, stimulus/monitor/scoreboard theo cổng; chưa cần UVM cho bộ khung hiện tại. Ma trận yêu cầu nằm ở [verification-plan](../docs/verification-plan.md).
