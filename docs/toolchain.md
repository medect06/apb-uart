# Môi trường và lệnh kiểm tra

## Kiểm tra nhẹ trên Windows/Linux

Python 3.10+ chỉ dùng thư viện chuẩn. Chạy từ thư mục repo (script cũng tự xác định đường dẫn repo):

```text
python scripts/project.py check
python scripts/project.py baud
```

`check` kiểm tra metadata, tính BAUD, đường dẫn Markdown và filelist; không biên dịch RTL hoặc chứng minh chức năng UART.

## RTL hiện có

Đưa `iverilog`, `vvp`, `verilator`, `yosys` vào PATH bằng bộ công cụ của bạn; không thay toolchain đang dùng. GitHub Actions dùng Ubuntu 24.04 và cài các gói này từ apt, ghi phiên bản trong log cài đặt.

```text
python scripts/project.py sim
python scripts/project.py lint
python scripts/project.py synth
```

`sim`: Icarus `-g2012` biên dịch RTL `.v` và testbench `.sv`, rồi vvp chạy và trả lỗi nếu `$fatal`. `lint`: Verilator `--lint-only -Wall` cho baud_gen. `synth`: Yosys proc/opt/check, chưa ánh xạ sky130 hoặc STA. Output tạm nằm trong `build/` và không commit.

## Questa (môn học)

Khi đã có Questa trong PATH và license hợp lệ, có thể chạy từ thư mục repo:

```text
vlib work
vlog -sv -f sim/baud_gen.f
vsim -c -onfinish exit tb_baud_gen -do "onerror {quit -code 1}; run -all; quit -code 0"
```

Các lệnh Questa là hướng dẫn chưa kiểm chứng trên máy hiện tại; phải đối chiếu exit code của phiên bản đang dùng trước khi dùng làm CI. Chưa thiết lập coverage vì cần xác nhận phiên bản Questa và cấu hình chấm.

## Netlist, LEC và tapeout

Cần Yosys/eqy, STA, PDK sky130A và LibreLane/template của lớp. Chưa chốt phiên bản, đường dẫn thư viện, IO delay hoặc các corner sign-off; vì vậy chưa tạo SDC giả hoặc info.yaml trỏ tới top chưa tồn tại. Tham khảo [nguồn chính thức](references.md) rồi đối chiếu cấu hình môn học trước khi tích hợp.
