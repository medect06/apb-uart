# APB-UART

Đồ án ET4030: thiết kế bộ thu phát UART qua APB4 bằng Verilog/SystemVerilog, hướng tới Tiny Tapeout sky130A, tile 1×1.

**Trạng thái:** repo khởi tạo. Đã có bộ sinh tick baud phân số và testbench riêng; chưa có lõi `apb_uart`, bộ TX/RX hoàn chỉnh, `spi2apb` hoặc wrapper tapeout. CI hiện chỉ kiểm tra phần đã triển khai, không chứng minh đạt G1–G9.

## Mục tiêu theo tài liệu được cung cấp

- Một clock `pclk`, danh định 25 MHz; reset `presetn` tích cực thấp, bất đồng bộ.
- APB4 32 bit, địa chỉ 12 bit, `pstrb[3:0]`; `pready = 1`, lỗi E1–E5.
- TX/RX: 5–8 data bit, parity không/lẻ/chẵn, 1–2 stop bit (24 kiểu khung), LSB trước.
- Lấy mẫu 16×, chia baud phân số bước 1/16; 2400–115200 baud bắt buộc.
- Một ký tự đệm mỗi chiều, RTS/CTS, ngắt và reset mềm.

Các thông số trên lấy từ [HTML hướng dẫn 1.1](docs/reference/HD-APB-UART-tuong-tac.html). Chưa có bản đặc tả gốc, tiêu chí chấm và 20 test công khai được nhắc trong HTML; các điểm chưa rõ nằm trong [đặc tả](docs/specification.md).

## Cấu trúc

```text
src/                       RTL tổng hợp được (.v; .sv nếu cần)
test/                      Testbench và kiểm chứng (.sv)
sim/                       Danh sách file mô phỏng
spec/registers.json        Địa chỉ, bitfield và giá trị reset tham chiếu
docs/                      Đặc tả, kiến trúc, kế hoạch kiểm chứng, toolchain
docs/reference/            Bản hướng dẫn người dùng cung cấp
scripts/project.py         Lệnh hỗ trợ, Python chuẩn, không thêm framework DV
.github/                   CI và mẫu đóng góp
```

## Bắt đầu

Mở terminal tại thư mục clone, dùng Python 3.10 trở lên:

```powershell
python scripts/project.py check
python scripts/project.py baud
```

Khi `iverilog`, `vvp`, `verilator`, `yosys` có trong PATH:

```powershell
python scripts/project.py sim
python scripts/project.py lint
python scripts/project.py synth
```

[Toolchain](docs/toolchain.md) giải thích phạm vi từng lệnh và hướng dẫn Questa. [Testbench hiện có](test/README.md) chỉ kiểm tra bộ sinh tick, không phải bộ test chấm đồ án.

## Làm tiếp theo

1. Đối chiếu bản đặc tả gốc và các câu hỏi còn mở trong [specification](docs/specification.md).
2. Hoàn thành [G1 và bảng BAUD](docs/baud-table.md), [kiến trúc](docs/architecture.md), [kế hoạch test](docs/verification-plan.md).
3. Triển khai APB register bank, TX, RX theo hợp đồng, sau đó tích hợp `apb_uart`.
4. Thực hiện DV/netlist/LEC/STA, rồi bổ sung SPI wrapper và flow TT đúng cấu hình môn học.

Lịch và đầu ra từng cổng: [roadmap](docs/roadmap.md). Quy trình nhóm: [CONTRIBUTING](CONTRIBUTING.md). Nguồn tổ chức tham khảo: [references](docs/references.md).

Repo private; chưa chọn giấy phép phát hành mã nguồn. Không bật GitHub Pages hoặc tạo artifact công khai cho tài liệu môn học.
