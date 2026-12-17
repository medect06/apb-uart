# Bước 2 · Testplan E4

[Tổng quan](README.md) · [Yêu cầu](requirements.md) · [Testplan E4](test-plan.md) · [Assertion](assertions.md) · [Kết quả E5](simulation-results.md) · [Thử lỗi](mutation-testing.md)

**90 tình huống** · 55 dòng liên kết đến Questa, 18 đến Icarus và 17 đến cả hai. Mỗi liên kết mở mã kiểm thử. Cột kết luận cho biết có test liên quan hoặc còn giới hạn quan sát. Không dùng số dòng để tính phần trăm coverage.

Ba mục cần làm rõ là [R65](#g4) về thời điểm nhận xong, [R72](#g5) về ưu tiên đọc và ghi đồng thời, [R79](#g6) về độ trễ IRQ. Xem [điều kiện đo](simulation-results.md). Các mã D-MATRIX-0…6 quét bảy tốc độ bắt buộc, D-MATRIX-7…9 quét ba tốc độ bổ sung. Các mã B trỏ đến nhóm task, tra [bảng điều phối](../../verification/boundary/core.sv) và [cấu hình](../../verification/boundary/run.py) để xác định từng biến thể.


## G1

**Reset và thanh ghi** · 24 tình huống

| ID / Mục | Cấu hình và kích thích | Điểm kiểm và điều kiện đạt | Mã test | Môi trường | Kết luận |
|---|---|---|---|---|---|
| [R01](requirements.md#g1) · 2 | Giữ presetn thấp 5 PCLK | tx,rts_n,irq → 1,1,0 | [P1.1](../../public-tests/tb/tests/t_p1_1.sv) | Questa | Có đối chiếu |
| [R02](requirements.md#g1) · 2 | Giữ presetn thấp | pslverr → 0 | [P1.1](../../public-tests/tb/tests/t_p1_1.sv) | Questa | Có đối chiếu |
| [R03](requirements.md#g1) · 2 | Reset và truyền APB | pready → Luôn bằng 1 | [P1.1](../../public-tests/tb/tests/t_p1_1.sv) | Questa | Có đối chiếu |
| [R04](requirements.md#g1) · 2 | Lấy mẫu từ chu kỳ thứ hai | rts_n → 0 khi RX sẵn sàng | [P1.1](../../public-tests/tb/tests/t_p1_1.sv) | Questa | Có đối chiếu |
| [R05](requirements.md#g1) · 2 | Kéo reset lúc tx thấp | tx,STAT → Hủy truyền và về rảnh | [B1.01](../../verification/boundary/apb_cases.svh) | Icarus | Có đối chiếu |
| [R06](requirements.md#g1) · 2 | Reset giữa khung | STAT,RXDATA → Không giữ dữ liệu dở dang | [B1.01](../../verification/boundary/apb_cases.svh) | Icarus | Có đối chiếu |
| [R07](requirements.md#g1) · 2 | Kéo reset lúc irq cao | irq,IER → Cả hai về 0 | [B1.01](../../verification/boundary/apb_cases.svh) | Icarus | Có đối chiếu |
| [R08](requirements.md#g1) · 4 | Đọc 0x000 sau reset | PRDATA → 0 | [P1.2](../../public-tests/tb/tests/t_p1_2.sv) | Questa | Có đối chiếu |
| [R09](requirements.md#g1) · 4 | Đọc 0x004 sau reset | PRDATA → 0 | [P1.2](../../public-tests/tb/tests/t_p1_2.sv) | Questa | Có đối chiếu |
| [R10](requirements.md#g1) · 4 | Đọc 0x008 sau reset | PRDATA → 0 tương ứng 5N1 | [P1.2](../../public-tests/tb/tests/t_p1_2.sv) | Questa | Có đối chiếu |
| [R11](requirements.md#g1) · 4 | Đọc 0x00C sau reset | PRDATA → 0 | [P1.2](../../public-tests/tb/tests/t_p1_2.sv) | Questa | Có đối chiếu |
| [R12](requirements.md#g1) · 4.5 | Đọc 0x010 sau reset | PRDATA,PSLVERR → 0x01 và không lỗi | [P1.2](../../public-tests/tb/tests/t_p1_2.sv) | Questa | Có đối chiếu |
| [R13](requirements.md#g1) · 4.3 | Đọc 0x014 sau reset | PRDATA → 0x900D | [P1.2](../../public-tests/tb/tests/t_p1_2.sv) | Questa | Có đối chiếu |
| [R14](requirements.md#g1) · 4 | Đọc 0x018 sau reset | PRDATA → 0 | [P1.2](../../public-tests/tb/tests/t_p1_2.sv) | Questa | Có đối chiếu |
| [R15](requirements.md#g1) · 5.1 | SETUP và ACCESS liên tiếp | PSEL,PENABLE,dữ liệu đọc → Mỗi giao dịch có SETUP riêng và trả đúng dữ liệu | [B1.03](../../verification/boundary/apb_cases.svh) | Icarus | Có đối chiếu |
| [R16](requirements.md#g1) · 5.1 | ACCESS hợp lệ | PRDATA → Không X hoặc Z | [P1.2](../../public-tests/tb/tests/t_p1_2.sv) | Questa | Có đối chiếu |
| [R17](requirements.md#g1) · 5.1 | 16 PSTRB trên 0x000 | Đọc TXDATA → Chỉ byte 0 có hiệu lực | [D-LANE](../../verification/questa/overlay/tb/tests/t_d_lane.sv) · [B1.02](../../verification/boundary/apb_cases.svh) | Questa + Icarus | Có đối chiếu |
| [R18](requirements.md#g1) · 5.1 | 16 PSTRB trên 0x008 | Đọc CFG → Chỉ bit 6:0 khi lane 0 bật | [D-LANE](../../verification/questa/overlay/tb/tests/t_d_lane.sv) · [B1.02](../../verification/boundary/apb_cases.svh) | Questa + Icarus | Có đối chiếu |
| [R19](requirements.md#g1) · 5.1 | 16 PSTRB với giá trị hợp lệ | Đọc BAUD → Hai byte thấp đổi độc lập, bit cao đọc 0 | [D-LANE](../../verification/questa/overlay/tb/tests/t_d_lane.sv) · [P1.3](../../public-tests/tb/tests/t_p1_3.sv) | Questa | Có đối chiếu |
| [R20](requirements.md#g1) · 5.1 | 16 PSTRB trên 0x018 | Đọc IER → Chỉ bit 2:0 khi lane 0 bật | [D-LANE](../../verification/questa/overlay/tb/tests/t_d_lane.sv) · [P1.3](../../public-tests/tb/tests/t_p1_3.sv) | Questa | Có đối chiếu |
| [R21](requirements.md#g1) · 5.1 | Ghi thanh ghi RW hợp lệ với PSTRB=0 | PSLVERR,đọc lại → Không lỗi và giữ nguyên | [P1.3](../../public-tests/tb/tests/t_p1_3.sv) | Questa | Có đối chiếu |
| [R22](requirements.md#g1) · 5.1 | Ghi mẫu toàn 1 vào các thanh ghi RW | Đọc vùng RFU → Các bit dự trữ đọc 0 | [P1.3](../../public-tests/tb/tests/t_p1_3.sv) · [D-LANE](../../verification/questa/overlay/tb/tests/t_d_lane.sv) | Questa | Có đối chiếu |
| [R86](requirements.md#g1) · 5.1 | Thực hiện ghi có PSTRB | PSEL,PENABLE,PADDR,PWRITE,PWDATA,PSTRB → Giữ chọn, điều khiển và dữ liệu ổn định | [P1.3](../../public-tests/tb/tests/t_p1_3.sv) | Questa | Có đối chiếu |
| [R87](requirements.md#g1) · 4 | Ghi 0xFFFFFEFE, quét 16 mask | CTRL,STAT,tx,rts_n,irq → Đọc CTRL=0, không phát hoặc tạo ngắt | [B1.02](../../verification/boundary/apb_cases.svh) | Icarus | Có đối chiếu |

## G2

**Lỗi APB** · 18 tình huống

| ID / Mục | Cấu hình và kích thích | Điểm kiểm và điều kiện đạt | Mã test | Môi trường | Kết luận |
|---|---|---|---|---|---|
| [R23](requirements.md#g2) · 5.2 | Theo dõi giao dịch có lỗi | PSLVERR,PSEL,PENABLE → PSLVERR cao kéo theo PSEL và PENABLE cao | [P2.1](../../public-tests/tb/tests/t_p2_1.sv) | Questa | Có đối chiếu |
| [R24](requirements.md#g2) · 5.2 E1 | Truy cập 0x01C hoặc 0xFFF | PSLVERR → 1 | [B2.01](../../verification/boundary/apb_cases.svh) · [P2.1](../../public-tests/tb/tests/t_p2_1.sv) | Questa + Icarus | Có đối chiếu |
| [R25](requirements.md#g2) · 5.2 E1 | Truy cập 0x002 hoặc 0x005 | PSLVERR → 1 | [B2.01](../../verification/boundary/apb_cases.svh) · [P2.1](../../public-tests/tb/tests/t_p2_1.sv) | Questa + Icarus | Có đối chiếu |
| [R26](requirements.md#g2) · 5.2 E2 | Ghi RXDATA khi giữ byte lỗi, kể cả PSTRB=0 | PSLVERR,STAT,RXDATA → Báo lỗi, giữ byte và cờ | [D-E2](../../verification/questa/overlay/tb/tests/t_d_e2.sv) · [B2.02](../../verification/boundary/apb_cases.svh) | Questa + Icarus | Có đối chiếu |
| [R27](requirements.md#g2) · 5.2 E2 | Ghi STAT với nhiều PSTRB | PSLVERR,STAT → Báo lỗi, giữ trạng thái | [D-E2](../../verification/questa/overlay/tb/tests/t_d_e2.sv) · [B2.02](../../verification/boundary/apb_cases.svh) | Questa + Icarus | Có đối chiếu |
| [R28](requirements.md#g2) · 5.2 E3 | Ghi TXDATA lane 0 lúc tx_done=0 | PSLVERR,TXDATA → 1 và giữ dữ liệu cũ | [P2.2](../../public-tests/tb/tests/t_p2_2.sv) | Questa | Có đối chiếu |
| [R29](requirements.md#g2) · 5.2 E3 | Ghi CTRL.start khi TX đang phát | PSLVERR,tx → 1, chỉ một khung xuất hiện | [P2.2](../../public-tests/tb/tests/t_p2_2.sv) | Questa | Có đối chiếu |
| [R30](requirements.md#g2) · 5.2 E3 | Ghi CTRL=1 khi bận và PSTRB[0]=0 | PSLVERR → 0 | [P2.2](../../public-tests/tb/tests/t_p2_2.sv) | Questa | Có đối chiếu |
| [R31](requirements.md#g2) · 5.2 E3 | Ghi TXDATA khi bận, không chọn lane 0 | PSLVERR,TXDATA → Không lỗi và không đổi | [D-LANE](../../verification/questa/overlay/tb/tests/t_d_lane.sv) · [B2.03](../../verification/boundary/apb_cases.svh) | Questa + Icarus | Có đối chiếu |
| [R32](requirements.md#g2) · 5.2 E4 | Đang phát 9600, ghi CFG lane 0 | PSLVERR,CFG,tx → Lỗi, giữ CFG và khung hiện tại | [D-E4](../../verification/questa/overlay/tb/tests/t_d_e4.sv) | Questa | Có đối chiếu |
| [R33](requirements.md#g2) · 5.2 E4 | Ghi lane 0 hoặc 1 trong khi phát | PSLVERR,BAUD,tx → Lỗi, giữ BAUD và khung hiện tại | [D-E4](../../verification/questa/overlay/tb/tests/t_d_e4.sv) | Questa | Có đối chiếu |
| [R34](requirements.md#g2) · 5.2 E4 | Đang nhận 0xC3, ghi CFG lane 0 | PSLVERR,CFG,RXDATA → Lỗi, giữ CFG, nhận đúng 0xC3 | [D-E4](../../verification/questa/overlay/tb/tests/t_d_e4.sv) | Questa | Có đối chiếu |
| [R35](requirements.md#g2) · 5.2 E4 | Ghi BAUD lane hữu hiệu lúc rx_busy=1 | PSLVERR,BAUD → Lỗi, BAUD không đổi | [D-E4](../../verification/questa/overlay/tb/tests/t_d_e4.sv) | Questa | Có đối chiếu |
| [R36](requirements.md#g2) · 5.2 E4 | TX bận, ghi CFG mask E hoặc BAUD mask C | PSLVERR,đọc lại → Không lỗi và không đổi | [D-E4](../../verification/questa/overlay/tb/tests/t_d_e4.sv) | Questa | Có đối chiếu |
| [R37](requirements.md#g2) · 5.2 E3 | Ghi TXDATA khi chỉ RX bận | PSLVERR → 0 | [D-E4](../../verification/questa/overlay/tb/tests/t_d_e4.sv) | Questa | Có đối chiếu |
| [R38](requirements.md#g2) · 5.2 E5 | Ghi BAUD 0x0000 hoặc 0xF000 | PSLVERR,BAUD → 1, giữ cấu hình cũ | [P2.3](../../public-tests/tb/tests/t_p2_3.sv) | Questa | Có đối chiếu |
| [R39](requirements.md#g2) · 5.2 E5 | Từ 0x900D ghi byte thấp bằng 0 | PSLVERR,BAUD → 1, vẫn 0x900D | [P2.3](../../public-tests/tb/tests/t_p2_3.sv) | Questa | Có đối chiếu |
| [R40](requirements.md#g2) · 5.2 E5 | Từ 0x0100 ghi byte thấp bằng 0 | PSLVERR,BAUD → 0, vẫn 0x0100 | [P2.3](../../public-tests/tb/tests/t_p2_3.sv) | Questa | Có đối chiếu |

## G3

**Phát UART** · 13 tình huống

| ID / Mục | Cấu hình và kích thích | Điểm kiểm và điều kiện đạt | Mã test | Môi trường | Kết luận |
|---|---|---|---|---|---|
| [R41](requirements.md#g3) · 6.1 | Chỉ ghi TXDATA, không START | tx,STAT → Đường phát rảnh | [B3.05](../../verification/boundary/uart_cases.svh) | Icarus | Có đối chiếu |
| [R42](requirements.md#g3) · 6.1 | Phát mẫu 0x55 với 5–8 bit | tx giải mã → Đúng số bit, LSB trước | [D-MATRIX-0…6](../../verification/questa/overlay/tb/tests/t_d_matrix.sv) · [B3.01](../../verification/boundary/uart_cases.svh) · [P3.1](../../public-tests/tb/tests/t_p3_1.sv) | Questa + Icarus | Có đối chiếu |
| [R43](requirements.md#g3) · 6.1 | Phát 0x41 và 0x80 ở 6 bit | tx và parity → Chỉ 6 bit thấp tham gia | [D-6BIT](../../verification/questa/overlay/tb/tests/t_d_6bit.sv) | Questa | Có đối chiếu |
| [R44](requirements.md#g3) · 6.1 | Quét N/O/E với mẫu 0x00,0xFF,0x96 | tx → Đúng sự hiện diện và giá trị parity | [B3.02](../../verification/boundary/uart_cases.svh) | Icarus | Có đối chiếu |
| [R45](requirements.md#g3) · 6.3 | Phát với 1 và 2 stop | tx,STAT.tx_done → Không hoàn thành sớm | [P3.2](../../public-tests/tb/tests/t_p3_2.sv) · [B3.06](../../verification/boundary/uart_cases.svh) | Questa + Icarus | Có đối chiếu |
| [R46](requirements.md#g3) · 4.3 | 24 dạng × 7 baud bắt buộc | Sườn tx → Sai số ≤1% có tính lượng tử PCLK theo checker | [D-MATRIX-0…6](../../verification/questa/overlay/tb/tests/t_d_matrix.sv) · [D-BAUD](../../verification/questa/overlay/tb/tests/t_d_baud.sv) | Questa | Có đối chiếu |
| [R47](requirements.md#g3) · 4.3 | 230400, 460800, 921600 baud | tx → Mỗi baud có 24 khung TX đạt | [D-MATRIX-7…9](../../verification/questa/overlay/tb/tests/t_d_matrix.sv) | Questa | Có đối chiếu |
| [R48](requirements.md#g3) · 4.3 | Thử 0x0001,0xF001,0xB00D,0x0FFF,0xFFFF | Khoảng sườn tx → Khớp 16 × phần nguyên + phần lẻ theo PCLK | [B3.03](../../verification/boundary/uart_cases.svh) | Icarus | Có đối chiếu |
| [R49](requirements.md#g3) · 6.3 | START khi cts_n=1 | tx,tx_done → Không phát và tx_done=0 | [P3.3](../../public-tests/tb/tests/t_p3_3.sv) | Questa | Có đối chiếu |
| [R50](requirements.md#g3) · 6.3 | Đổi cts_n về 0 khi có lệnh chờ | tx → Phát đúng khung đã yêu cầu | [P3.3](../../public-tests/tb/tests/t_p3_3.sv) | Questa | Có đối chiếu |
| [R51](requirements.md#g3) · 6.3 | Kéo cts_n lên khi đang truyền | tx → Hoàn tất khung | [P3.3](../../public-tests/tb/tests/t_p3_3.sv) | Questa | Có đối chiếu |
| [R52](requirements.md#g3) · 6.1 | CFG=0x23, ghi START | tx,STAT → Không phát, STAT=0x11 | [B3.05](../../verification/boundary/uart_cases.svh) | Icarus | Có đối chiếu |
| [R88](requirements.md#g3) · 4.3 | Ghi BAUD=0x800D giữa hai khung 8N1 | Khoảng cách sườn tx → Từ 217 sang 216 PCLK mỗi bit | [B3.04](../../verification/boundary/uart_cases.svh) | Icarus | Có đối chiếu |

## G4

**Nhận UART** · 14 tình huống

| ID / Mục | Cấu hình và kích thích | Điểm kiểm và điều kiện đạt | Mã test | Môi trường | Kết luận |
|---|---|---|---|---|---|
| [R53](requirements.md#g4) · 6.2 | 24 dạng × 7 tốc độ, delta=0 | RXDATA,STAT → Đúng byte đã che bit cao, không lỗi | [D-MATRIX-0…6](../../verification/questa/overlay/tb/tests/t_d_matrix.sv) · [B4.01](../../verification/boundary/uart_cases.svh) · [P4.1](../../public-tests/tb/tests/t_p4_1.sv) | Questa + Icarus | Có đối chiếu |
| [R54](requirements.md#g4) · 6.2 | Cùng ma trận, phía gửi −2% | RXDATA,STAT → Nhận đúng và không báo lỗi | [D-MATRIX-0…6](../../verification/questa/overlay/tb/tests/t_d_matrix.sv) · [B4.01](../../verification/boundary/uart_cases.svh) | Questa + Icarus | Có đối chiếu |
| [R55](requirements.md#g4) · 6.2 | Cùng ma trận, phía gửi +2% | RXDATA,STAT → Nhận đúng và không báo lỗi | [D-MATRIX-0…6](../../verification/questa/overlay/tb/tests/t_d_matrix.sv) · [B4.01](../../verification/boundary/uart_cases.svh) | Questa + Icarus | Có đối chiếu |
| [R56](requirements.md#g4) · 6.2 | 24 dạng × 3 baud bonus × 3 độ lệch | RXDATA,STAT → 216 tổ hợp RX đạt | [D-MATRIX-7…9](../../verification/questa/overlay/tb/tests/t_d_matrix.sv) | Questa | Có đối chiếu |
| [R57](requirements.md#g4) · 6.2 | Kéo RX thấp 0,30 bit khi rảnh | STAT → Không rx_done hay rx_busy ở điểm kiểm | [P4.2](../../public-tests/tb/tests/t_p4_2.sv) | Questa | Có đối chiếu |
| [R58](requirements.md#g4) · 6.2 | Kéo RX thấp 0,39 bit khi rảnh | STAT → Không hình thành khung | [P4.2](../../public-tests/tb/tests/t_p4_2.sv) · [B4.02](../../verification/boundary/uart_cases.svh) | Questa + Icarus | Có đối chiếu |
| [R59](requirements.md#g4) · 6.2 | Đảo parity ở chế độ chẵn và lẻ | RXDATA,STAT → Byte vẫn lưu, parity_err=1 | [P4.3](../../public-tests/tb/tests/t_p4_3.sv) | Questa | Có đối chiếu |
| [R60](requirements.md#g4) · 6.2 | Đưa stop đầu về 0 | STAT.frame_err → 1 | [P4.4](../../public-tests/tb/tests/t_p4_4.sv) · [D-ERR](../../verification/questa/overlay/tb/tests/t_d_err.sv) | Questa | Có đối chiếu |
| [R61](requirements.md#g4) · 6.2 | Khung 8E2 với stop thứ hai thấp | STAT.frame_err → 1 | [D-ERR](../../verification/questa/overlay/tb/tests/t_d_err.sv) · [B4.03](../../verification/boundary/uart_cases.svh) | Questa + Icarus | Có đối chiếu |
| [R62](requirements.md#g4) · 6.2 | Sai parity và stop | STAT,RXDATA → Giữ cả hai cờ và byte | [D-ERR](../../verification/questa/overlay/tb/tests/t_d_err.sv) | Questa | Có đối chiếu |
| [R63](requirements.md#g4) · 6.2 | CFG=0x43, gửi 0x96 | STAT,rts_n → STAT=0x21, RTS cao | [B4.05](../../verification/boundary/uart_cases.svh) | Icarus | Có đối chiếu |
| [R64](requirements.md#g4) · 6.2 | CFG=3 sau vô hiệu, gửi 0x69 | RXDATA,rts_n → Sẵn sàng và nhận đúng byte | [B4.05](../../verification/boundary/uart_cases.svh) | Icarus | Có đối chiếu |
| [R65](requirements.md#g4) · 6.2 | 8N1 và 8N2 ở nhiều pha cạnh | STAT.rx_done → Đối chiếu cửa sổ stop cuối, cần xác nhận mốc chuẩn | [B4.06](../../verification/boundary/uart_cases.svh) | Icarus | GIỚI HẠN |
| [R89](requirements.md#g4) · 6.2 | 8E2, gửi 0x35 rồi byte đảo, đọc kịp byte đầu | RXDATA,STAT → Đủ hai byte đúng thứ tự, không tràn | [B4.04](../../verification/boundary/uart_cases.svh) | Icarus | Có đối chiếu |

## G5

**Overrun và RTS** · 7 tình huống

| ID / Mục | Cấu hình và kích thích | Điểm kiểm và điều kiện đạt | Mã test | Môi trường | Kết luận |
|---|---|---|---|---|---|
| [R66](requirements.md#g5) · 6.2 | Hai khung không đọc giữa chừng | STAT,RXDATA → overrun=1, giữ byte đầu | [P5.1](../../public-tests/tb/tests/t_p5_1.sv) | Questa | Có đối chiếu |
| [R67](requirements.md#g5) · 6.2 | A lỗi parity, B lỗi stop khi chưa đọc A | STAT,RXDATA → Giữ lỗi A và overrun, không lấy lỗi B | [D-ERR](../../verification/questa/overlay/tb/tests/t_d_err.sv) · [B5.01](../../verification/boundary/uart_cases.svh) | Questa + Icarus | Có đối chiếu |
| [R68](requirements.md#g5) · 4.5 | Đọc RXDATA rồi STAT ngay sau | STAT → rx_done,parity_err,frame_err,overrun về 0 | [P4.5](../../public-tests/tb/tests/t_p4_5.sv) | Questa | Có đối chiếu |
| [R69](requirements.md#g5) · 6.4 | RX bật và không giữ byte | rts_n → 0 | [P5.2](../../public-tests/tb/tests/t_p5_2.sv) | Questa | Có đối chiếu |
| [R70](requirements.md#g5) · 6.4 | Nhận xong, chưa đọc | rts_n → 1 khi có byte chờ | [P5.2](../../public-tests/tb/tests/t_p5_2.sv) | Questa | Có đối chiếu |
| [R71](requirements.md#g5) · 6.4 | Đọc RXDATA khi RX bật | rts_n → Trở về 0 | [P5.2](../../public-tests/tb/tests/t_p5_2.sv) | Questa | Có đối chiếu |
| [R72](requirements.md#g5) · 6.2 | Dịch ACCESS đọc qua 6 độ lệch | STAT,RXDATA → Ghi hành vi, cần quy tắc ưu tiên để chấm | [B5.02](../../verification/boundary/uart_cases.svh) | Icarus | CHẨN ĐOÁN |

## G6

**Ngắt và reset mềm** · 11 tình huống

| ID / Mục | Cấu hình và kích thích | Điểm kiểm và điều kiện đạt | Mã test | Môi trường | Kết luận |
|---|---|---|---|---|---|
| [R73](requirements.md#g6) · 7 | Bật IER bit 0 lúc TX xong | irq → Lên theo tx_done | [P6.1](../../public-tests/tb/tests/t_p6_1.sv) | Questa | Có đối chiếu |
| [R74](requirements.md#g6) · 7 | Bật IER bit 1 và nhận byte | irq,RXDATA → Ngắt khi đầy, hạ sau đọc | [D-ERR](../../verification/questa/overlay/tb/tests/t_d_err.sv) · [B6.01](../../verification/boundary/uart_cases.svh) | Questa + Icarus | Có đối chiếu |
| [R75](requirements.md#g6) · 7 | Chỉ bật IER_ERR, gây sai parity | irq → Lên rồi hạ sau đọc | [D-ERR](../../verification/questa/overlay/tb/tests/t_d_err.sv) | Questa | Có đối chiếu |
| [R76](requirements.md#g6) · 7 | Chỉ bật IER_ERR, gây sai stop | irq → Lên rồi hạ sau đọc | [D-ERR](../../verification/questa/overlay/tb/tests/t_d_err.sv) | Questa | Có đối chiếu |
| [R77](requirements.md#g6) · 7 | Chỉ bật IER_ERR, gửi hai byte chưa đọc | irq → Lên rồi hạ sau đọc | [D-ERR](../../verification/questa/overlay/tb/tests/t_d_err.sv) | Questa | Có đối chiếu |
| [R78](requirements.md#g6) · 7 | 5 nguồn × 8 mặt nạ IER | irq → Khớp OR các nguồn được cho phép | [B6.01](../../verification/boundary/uart_cases.svh) | Icarus | Có đối chiếu |
| [R79](requirements.md#g6) · 7 | So thời điểm IRQ với cờ nguồn quan sát qua STAT | irq,STAT → Kiểm giới hạn hai PCLK, còn sai số do thăm dò | [B6.01](../../verification/boundary/uart_cases.svh) · [D-ERR](../../verification/questa/overlay/tb/tests/t_d_err.sv) | Questa + Icarus | GIỚI HẠN |
| [R80](requirements.md#g6) · 6.5 | Đổi cấu hình, ghi CTRL bit 8 lane 1 | CFG,BAUD,IER,TXDATA → Giá trị reset, truy cập từ chu kỳ thứ ba | [P6.2](../../public-tests/tb/tests/t_p6_2.sv) | Questa | Có đối chiếu |
| [R81](requirements.md#g6) · 6.5 | CTRL=0x101 khi rảnh | tx,STAT → Không phát và STAT=1 | [D-RST](../../verification/questa/overlay/tb/tests/t_d_rst.sv) | Questa | Có đối chiếu |
| [R82](requirements.md#g6) · 6.5 | CTRL=0x101 khi phát 0x55 | tx,STAT → Hủy khung, về rảnh, phát lại được | [D-RST](../../verification/questa/overlay/tb/tests/t_d_rst.sv) · [P3.4](../../public-tests/tb/tests/t_p3_4.sv) | Questa | Có đối chiếu |
| [R83](requirements.md#g6) · 6.5 | Reset lúc nhận 0xFF, sau đó gửi 0x5A | STAT,RXDATA → Bỏ khung dở và nhận đúng khung sau | [D-RST](../../verification/questa/overlay/tb/tests/t_d_rst.sv) | Questa | Có đối chiếu |

## G7

**Song công** · 3 tình huống

| ID / Mục | Cấu hình và kích thích | Điểm kiểm và điều kiện đạt | Mã test | Môi trường | Kết luận |
|---|---|---|---|---|---|
| [R84](requirements.md#g7) · 1,6 | 100 ký tự mỗi chiều, 8N1 115200 | tx,RXDATA → Hai chuỗi khớp dữ liệu gửi | [P7.1](../../public-tests/tb/tests/t_p7_1.sv) | Questa | Có đối chiếu |
| [R85](requirements.md#g7) · 1,6 | 1.000 ký tự mỗi chiều, 8N1 115200 | tx,RXDATA → Cả hai chiều đủ và đúng thứ tự | [B7.01](../../verification/boundary/uart_cases.svh) | Icarus | Có đối chiếu |
| [R90](requirements.md#g7) · 1,6 | 32 byte mỗi chiều với 3 pha bắt đầu RX | tx,RXDATA → Không mất hay đảo byte | [B7.02](../../verification/boundary/uart_cases.svh) | Icarus | Có đối chiếu |
