# Nguồn tham khảo

## Yêu cầu dự án

[HTML APB-UART người dùng cung cấp](reference/HD-APB-UART-tuong-tac.html), đặc tả hiển thị 1.1 ngày 01/11/2026, tác giả hiển thị Nguyễn Đức Minh — SEEE — HUST & AI Assistant. Bản gốc được giữ nguyên; chưa coi là tài liệu có giấy phép tái phát hành công khai.

Tài liệu này nhắc các bản đặc tả/tiêu chí chấm/test riêng chưa được cung cấp. Khi có, đối chiếu và cập nhật thay vì suy ra quy tắc còn thiếu từ hình minh họa/JavaScript.

## Tổ chức và công cụ

- [Tiny Tapeout SKY Verilog template](https://github.com/TinyTapeout/ttsky-verilog-template): tham khảo nguồn RTL, test, docs và cấu hình TT; chưa sao chép flow hoặc tuyên bố tương thích tapeout.
- [lowRISC Verilog style guide](https://github.com/lowRISC/style-guides/blob/master/VerilogCodingStyle.md): tham khảo clock/reset, cách viết RTL và phân biệt mã tổng hợp/testbench; chỉ áp dụng quy tắc phù hợp môn học.
- [GitHub repository practices](https://docs.github.com/en/repositories/creating-and-managing-repositories/best-practices-for-repositories): README và làm việc qua nhánh/PR.
- [Icarus Verilog](https://github.com/steveicarus/iverilog), [Verilator](https://github.com/verilator/verilator), [Yosys](https://github.com/YosysHQ/yosys): công cụ kiểm tra RTL.

RTL và testbench hiện tại được viết cho repo này; không copy lõi UART bên ngoài. Mỗi lần nhập mã ngoài phải ghi URL, commit/tag và giấy phép.
