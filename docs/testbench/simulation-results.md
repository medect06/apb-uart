# Bước 6 · Kết quả E5

[Tổng quan](README.md) · [Yêu cầu](requirements.md) · [Testplan E4](test-plan.md) · [Assertion](assertions.md) · [Kết quả E5](simulation-results.md) · [Thử lỗi](mutation-testing.md)

**RTL V3 · Questa Sim-64 2021.2_1 · 17/12/2026 · 37/37 PASS · 1.447.484 phép kiểm.** Mã test liên kết tới mã nguồn. Cột cuối dẫn tới bảng kết quả đã đối chiếu với sim.log nội bộ. Khi [chạy lại](../../verification/questa/README.md), mỗi log nằm trong thư mục kết quả tại `public-tests/run_<TEST>_<SEED>/sim.log`.

| Test | Seed | Số phép kiểm | Lỗi | Kết quả | Bảng gốc |
|---|---|---|---|---|---|
| [P1.1](../../public-tests/tb/tests/t_p1_1.sv) | 1 | 49 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L2) |
| [P1.2](../../public-tests/tb/tests/t_p1_2.sv) | 1 | 28 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L3) |
| [P1.3](../../public-tests/tb/tests/t_p1_3.sv) | 1 | 164 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L4) |
| [P2.1](../../public-tests/tb/tests/t_p2_1.sv) | 1 | 66 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L5) |
| [P2.2](../../public-tests/tb/tests/t_p2_2.sv) | 1 | 157242 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L6) |
| [P2.3](../../public-tests/tb/tests/t_p2_3.sv) | 1 | 56 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L7) |
| [P3.1](../../public-tests/tb/tests/t_p3_1.sv) | 1 | 20658 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L8) |
| [P3.2](../../public-tests/tb/tests/t_p3_2.sv) | 1 | 6893 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L9) |
| [P3.3](../../public-tests/tb/tests/t_p3_3.sv) | 1 | 5413 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L10) |
| [P3.4](../../public-tests/tb/tests/t_p3_4.sv) | 1 | 3304 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L11) |
| [P4.1](../../public-tests/tb/tests/t_p4_1.sv) | 1 | 160 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L12) |
| [P4.2](../../public-tests/tb/tests/t_p4_2.sv) | 1 | 36 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L13) |
| [P4.3](../../public-tests/tb/tests/t_p4_3.sv) | 1 | 72 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L14) |
| [P4.4](../../public-tests/tb/tests/t_p4_4.sv) | 1 | 104 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L15) |
| [P4.5](../../public-tests/tb/tests/t_p4_5.sv) | 1 | 46 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L16) |
| [P5.1](../../public-tests/tb/tests/t_p5_1.sv) | 1 | 34 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L17) |
| [P5.2](../../public-tests/tb/tests/t_p5_2.sv) | 1 | 15 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L18) |
| [P6.1](../../public-tests/tb/tests/t_p6_1.sv) | 1 | 39307 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L19) |
| [P6.2](../../public-tests/tb/tests/t_p6_2.sv) | 1 | 3321 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L20) |
| [P7.1](../../public-tests/tb/tests/t_p7_1.sv) | 1 | 328720 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L21) |
| [D-E2](../../verification/questa/overlay/tb/tests/t_d_e2.sv) | 1 | 97 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L22) |
| [D-E4](../../verification/questa/overlay/tb/tests/t_d_e4.sv) | 1 | 41554 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L23) |
| [D-6BIT](../../verification/questa/overlay/tb/tests/t_d_6bit.sv) | 1 | 72799 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L24) |
| [D-LANE](../../verification/questa/overlay/tb/tests/t_d_lane.sv) | 1 | 44692 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L25) |
| [D-ERR](../../verification/questa/overlay/tb/tests/t_d_err.sv) | 1 | 20651 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L26) |
| [D-BAUD](../../verification/questa/overlay/tb/tests/t_d_baud.sv) | 1 | 629643 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L27) |
| [D-RST](../../verification/questa/overlay/tb/tests/t_d_rst.sv) | 1 | 3368 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L28) |
| [D-MATRIX-0](../../verification/questa/overlay/tb/tests/t_d_matrix.sv) | 1 | 7489 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L29) |
| [D-MATRIX-1](../../verification/questa/overlay/tb/tests/t_d_matrix.sv) | 1 | 7489 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L30) |
| [D-MATRIX-2](../../verification/questa/overlay/tb/tests/t_d_matrix.sv) | 1 | 7420 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L31) |
| [D-MATRIX-3](../../verification/questa/overlay/tb/tests/t_d_matrix.sv) | 1 | 7417 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L32) |
| [D-MATRIX-4](../../verification/questa/overlay/tb/tests/t_d_matrix.sv) | 1 | 7306 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L33) |
| [D-MATRIX-5](../../verification/questa/overlay/tb/tests/t_d_matrix.sv) | 1 | 7210 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L34) |
| [D-MATRIX-6](../../verification/questa/overlay/tb/tests/t_d_matrix.sv) | 1 | 6922 | 0 | PASS | [team-base](../../reports/coverage/fc-v3/team-base.csv#L35) |
| [D-MATRIX-7](../../verification/questa/overlay/tb/tests/t_d_matrix.sv) | 1 | 6643 | 0 | PASS | [team-bonus](../../reports/coverage/fc-v3/team-bonus.csv#L2) |
| [D-MATRIX-8](../../verification/questa/overlay/tb/tests/t_d_matrix.sv) | 1 | 6097 | 0 | PASS | [team-bonus](../../reports/coverage/fc-v3/team-bonus.csv#L3) |
| [D-MATRIX-9](../../verification/questa/overlay/tb/tests/t_d_matrix.sv) | 1 | 4999 | 0 | PASS | [team-bonus](../../reports/coverage/fc-v3/team-bonus.csv#L4) |

## Đọc giới hạn của phép đo

- **R65** · B4.06 kiểm cửa sổ của stop cuối ở nhiều pha. Cần xác nhận mốc lấy mẫu chính xác với đặc tả 1.2.
- **R72** · B5.02 dịch thời điểm đọc RXDATA quanh sự kiện nhận byte mới. Sáu ca là DIAGNOSTIC vì cần xác định thứ tự ưu tiên khi hai sự kiện trùng nhau.
- **R79** · Có thể xác định cạnh ACCESS của APB. Khi phải thăm dò STAT mới biết cờ nguồn đã đổi, thời điểm đổi thực nằm giữa hai lần quan sát. Cần tính khoảng này khi đánh giá giới hạn hai PCLK của IRQ.

[Icarus seed 1](../../reports/simulation/portable/seed-1/actual.csv) và [seed 7](../../reports/simulation/portable/seed-7/actual.csv) có 1.228 PASS và 6 DIAGNOSTIC mỗi seed. B7.01 chạy 1.000 byte mỗi chiều. P7.1 của Questa chạy 100 byte mỗi chiều. Hai kết quả thuộc hai bộ kiểm thử riêng.
