# Các cổng G1–G9

Lịch dưới đây chép từ HTML ngày 01/11/2026, cần đối chiếu thông báo môn học nếu có cập nhật. Các cổng đều **chưa nghiệm thu**.

| Hạn theo tài liệu | Cổng | Đầu ra cần hoàn thành |
|---|---|---|
| 10/11/2026 | G1 | Đặc tả, register map, BAUD/sai số 25 MHz, kiến trúc, kế hoạch DV |
| 14/11/2026 | G2 | RTL, Verilator -Wall không cảnh báo, không latch, một clock |
| 18/11/2026 | G3/G4 | 20 test RTL/netlist, coverage Questa statement/branch ≥90% |
| 21/11/2026 | G5/G6 | DFT cộng điểm; STA 40 ns, setup/hold không âm theo corner yêu cầu, eqy LEC |
| 24/11/2026 | G7 | LibreLane hoàn tất, tile 1×1, timing sau route không âm |
| 26/11/2026 23:59 | G8/G9 | GLS SDF tt/ss/ff, DRC=0, LVS khớp, antenna=0, TT CI và báo cáo |
| 28/11/2026 | Bảo vệ | Theo tài liệu: 108 test ẩn và cấu hình flow chung của ban chấm |

Ưu tiên hiện tại: nhận đủ đặc tả/test gốc → khóa G1 → register bank và TX/RX → DV lõi → tích hợp wrapper → physical flow. Không chạy flow tapeout nặng ngay khi chỉ có bộ khung.
