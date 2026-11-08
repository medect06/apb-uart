# Đóng góp

RTL trong `src/` dùng `.v`; SystemVerilog tổng hợp được dùng `.sv` khi cần và được toolchain hỗ trợ. Testbench dùng `.sv` trong `test/`. Script Python/Tcl, filelist, JSON/YAML/SDC chỉ hỗ trợ phát triển và flow.

Trước sửa: `git status`, đọc diff và tài liệu module. Với thay đổi tiếp theo, tạo branch theo công việc, ví dụ `feat/apb-registers`, `feat/uart-tx`, `test/rx-baud-tolerance`; gửi PR nhỏ về `main`. Không tạo branch cố định cho từng người.

Chạy các lệnh phù hợp:

```text
python scripts/project.py check
python scripts/project.py lint
python scripts/project.py sim
python scripts/project.py synth
```

Kiểm tra ban đầu chỉ bao phủ baud_gen; khi thêm module cần mở rộng filelist, lint/synth top và test chức năng tương ứng. Không thêm waiver cảnh báo chỉ để đạt CI; không đổi expected khi đặc tả chưa thay đổi.

Ghi commit rõ phạm vi, ví dụ `feat(tx): implement 8N1 state machine`. Khi thay interface hoặc ưu tiên trạng thái, cập nhật đặc tả và REQ/test. Không commit waveform, tool build directory, PDK, file license hoặc credential.
