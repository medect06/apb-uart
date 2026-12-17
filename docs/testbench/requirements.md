# Bước 1 · Từ đặc tả đến phép kiểm

[Tổng quan](README.md) · [Yêu cầu](requirements.md) · [Testplan E4](test-plan.md) · [Assertion](assertions.md) · [Kết quả E5](simulation-results.md) · [Thử lỗi](mutation-testing.md)

Bảng tách hành vi thành 90 tình huống quan sát qua cổng hoặc thanh ghi. Cột mục tham chiếu hướng dẫn ET4030 và chú thích trong bộ kiểm thử. Chưa có toàn văn đặc tả 1.2 để xác nhận từng điều khoản. Các dòng có căn cứ “Bonus V3” mô tả tốc độ bổ sung. Xem [hợp đồng thiết kế](../../SPEC.md) và [bảng thanh ghi](../registers.md).

## G1

**Reset và thanh ghi** · 24 tình huống

| ID | Mục | Yêu cầu | Kích thích | Quan sát | Kỳ vọng | Căn cứ |
|---|---|---|---|---|---|---|
| R01 | 2 | Reset phần cứng | Giữ presetn thấp 5 PCLK | tx,rts_n,irq | 1,1,0 | Test P của thầy |
| R02 | 2 | Không báo lỗi trong reset | Giữ presetn thấp | pslverr | 0 | Test P của thầy |
| R03 | 2 | Không chèn chu kỳ chờ | Reset và truyền APB | pready | Luôn bằng 1 | Assertion khung gốc |
| R04 | 2 | Nhả reset | Lấy mẫu từ chu kỳ thứ hai | rts_n | 0 khi RX sẵn sàng | Test P của thầy |
| R05 | 2 | Reset khi TX hoạt động | Kéo reset lúc tx thấp | tx,STAT | Hủy truyền và về rảnh | Test biên V3 |
| R06 | 2 | Reset khi RX hoạt động | Reset giữa khung | STAT,RXDATA | Không giữ dữ liệu dở dang | Test biên V3 |
| R07 | 2 | Reset khi ngắt đang bật | Kéo reset lúc irq cao | irq,IER | Cả hai về 0 | Test biên V3 |
| R08 | 4 | Reset TXDATA | Đọc 0x000 sau reset | PRDATA | 0 | Test P của thầy |
| R09 | 4 | Reset RXDATA | Đọc 0x004 sau reset | PRDATA | 0 | Test P của thầy |
| R10 | 4 | Reset CFG | Đọc 0x008 sau reset | PRDATA | 0 tương ứng 5N1 | Test P của thầy |
| R11 | 4 | Đọc CTRL | Đọc 0x00C sau reset | PRDATA | 0 | Test P của thầy |
| R12 | 4.5 | Reset STAT | Đọc 0x010 sau reset | PRDATA,PSLVERR | 0x01 và không lỗi | Hướng dẫn testplan 1.2 |
| R13 | 4.3 | Reset BAUD | Đọc 0x014 sau reset | PRDATA | 0x900D | Test P của thầy |
| R14 | 4 | Reset IER | Đọc 0x018 sau reset | PRDATA | 0 | Test P của thầy |
| R15 | 5.1 | Giữ chọn giữa giao dịch | SETUP và ACCESS liên tiếp | PSEL,PENABLE,dữ liệu đọc | Mỗi giao dịch có SETUP riêng và trả đúng dữ liệu | Test biên V3 |
| R16 | 5.1 | Dữ liệu đọc xác định | ACCESS hợp lệ | PRDATA | Không X hoặc Z | Assertion khung gốc |
| R17 | 5.1 | Ghi TXDATA theo byte | 16 PSTRB trên 0x000 | Đọc TXDATA | Chỉ byte 0 có hiệu lực | Test D của đội |
| R18 | 5.1 | Ghi CFG theo byte | 16 PSTRB trên 0x008 | Đọc CFG | Chỉ bit 6:0 khi lane 0 bật | Test D của đội |
| R19 | 5.1 | Ghi BAUD theo byte | 16 PSTRB với giá trị hợp lệ | Đọc BAUD | Hai byte thấp đổi độc lập, bit cao đọc 0 | Test D của đội |
| R20 | 5.1 | Ghi IER theo byte | 16 PSTRB trên 0x018 | Đọc IER | Chỉ bit 2:0 khi lane 0 bật | Test D của đội |
| R21 | 5.1 | Không chọn byte | Ghi thanh ghi RW hợp lệ với PSTRB=0 | PSLVERR,đọc lại | Không lỗi và giữ nguyên | Test P của thầy |
| R22 | 5.1 | Che bit dự trữ | Ghi mẫu toàn 1 vào các thanh ghi RW | Đọc vùng RFU | Các bit dự trữ đọc 0 | Test P của thầy |
| R86 | 5.1 | Giữ tín hiệu từ SETUP sang ACCESS | Thực hiện ghi có PSTRB | PSEL,PENABLE,PADDR,PWRITE,PWDATA,PSTRB | Giữ chọn, điều khiển và dữ liệu ổn định | Assertion khung gốc |
| R87 | 4 | Bit dự trữ CTRL | Ghi 0xFFFFFEFE, quét 16 mask | CTRL,STAT,tx,rts_n,irq | Đọc CTRL=0, không phát hoặc tạo ngắt | Test biên V3 |

## G2

**Lỗi APB** · 18 tình huống

| ID | Mục | Yêu cầu | Kích thích | Quan sát | Kỳ vọng | Căn cứ |
|---|---|---|---|---|---|---|
| R23 | 5.2 | Lỗi chỉ tại ACCESS | Theo dõi giao dịch có lỗi | PSLVERR,PSEL,PENABLE | PSLVERR cao kéo theo PSEL và PENABLE cao | Assertion khung gốc |
| R24 | 5.2 E1 | Ngoài vùng | Truy cập 0x01C hoặc 0xFFF | PSLVERR | 1 | Test biên V3 |
| R25 | 5.2 E1 | Địa chỉ lệch hàng | Truy cập 0x002 hoặc 0x005 | PSLVERR | 1 | Test biên V3 |
| R26 | 5.2 E2 | RXDATA chỉ đọc | Ghi RXDATA khi giữ byte lỗi, kể cả PSTRB=0 | PSLVERR,STAT,RXDATA | Báo lỗi, giữ byte và cờ | Test D của đội |
| R27 | 5.2 E2 | STAT chỉ đọc | Ghi STAT với nhiều PSTRB | PSLVERR,STAT | Báo lỗi, giữ trạng thái | Test D của đội |
| R28 | 5.2 E3 | Không ghi đè khi TX bận | Ghi TXDATA lane 0 lúc tx_done=0 | PSLVERR,TXDATA | 1 và giữ dữ liệu cũ | Hướng dẫn testplan 1.2 |
| R29 | 5.2 E3 | Không phát chồng | Ghi CTRL.start khi TX đang phát | PSLVERR,tx | 1, chỉ một khung xuất hiện | Test P của thầy |
| R30 | 5.2 E3 | START bị che | Ghi CTRL=1 khi bận và PSTRB[0]=0 | PSLVERR | 0 | Test P của thầy |
| R31 | 5.2 E3 | TXDATA bị che | Ghi TXDATA khi bận, không chọn lane 0 | PSLVERR,TXDATA | Không lỗi và không đổi | Test D của đội |
| R32 | 5.2 E4 | Khóa CFG khi TX bận | Đang phát 9600, ghi CFG lane 0 | PSLVERR,CFG,tx | Lỗi, giữ CFG và khung hiện tại | Test D của đội |
| R33 | 5.2 E4 | Khóa BAUD khi TX bận | Ghi lane 0 hoặc 1 trong khi phát | PSLVERR,BAUD,tx | Lỗi, giữ BAUD và khung hiện tại | Test D của đội |
| R34 | 5.2 E4 | Khóa CFG khi RX bận | Đang nhận 0xC3, ghi CFG lane 0 | PSLVERR,CFG,RXDATA | Lỗi, giữ CFG, nhận đúng 0xC3 | Test D của đội |
| R35 | 5.2 E4 | Khóa BAUD khi RX bận | Ghi BAUD lane hữu hiệu lúc rx_busy=1 | PSLVERR,BAUD | Lỗi, BAUD không đổi | Test D của đội |
| R36 | 5.2 E4 | Lane ngoài trường | TX bận, ghi CFG mask E hoặc BAUD mask C | PSLVERR,đọc lại | Không lỗi và không đổi | Test D của đội |
| R37 | 5.2 E3 | TX rảnh trong lúc RX bận | Ghi TXDATA khi chỉ RX bận | PSLVERR | 0 | Test D của đội |
| R38 | 5.2 E5 | Phần nguyên bằng 0 | Ghi BAUD 0x0000 hoặc 0xF000 | PSLVERR,BAUD | 1, giữ cấu hình cũ | Test P của thầy |
| R39 | 5.2 E5 | Kiểm sau ghép byte | Từ 0x900D ghi byte thấp bằng 0 | PSLVERR,BAUD | 1, vẫn 0x900D | Test P của thầy |
| R40 | 5.2 E5 | Không báo lỗi giả | Từ 0x0100 ghi byte thấp bằng 0 | PSLVERR,BAUD | 0, vẫn 0x0100 | Test P của thầy |

## G3

**Phát UART** · 13 tình huống

| ID | Mục | Yêu cầu | Kích thích | Quan sát | Kỳ vọng | Căn cứ |
|---|---|---|---|---|---|---|
| R41 | 6.1 | Ghi chưa phát | Chỉ ghi TXDATA, không START | tx,STAT | Đường phát rảnh | Test biên V3 |
| R42 | 6.1 | Độ dài dữ liệu | Phát mẫu 0x55 với 5–8 bit | tx giải mã | Đúng số bit, LSB trước | Hướng dẫn testplan 1.2 |
| R43 | 6.1 | Cắt bit cao khi phát | Phát 0x41 và 0x80 ở 6 bit | tx và parity | Chỉ 6 bit thấp tham gia | Test D của đội |
| R44 | 6.1 | Parity phát | Quét N/O/E với mẫu 0x00,0xFF,0x96 | tx | Đúng sự hiện diện và giá trị parity | Test biên V3 |
| R45 | 6.3 | Đủ stop bit | Phát với 1 và 2 stop | tx,STAT.tx_done | Không hoàn thành sớm | Test P của thầy |
| R46 | 4.3 | Sai số baud TX | 24 dạng × 7 baud bắt buộc | Sườn tx | Sai số ≤1% có tính lượng tử PCLK theo checker | Hướng dẫn testplan 1.2 |
| R47 | 4.3 | Ba tốc độ cộng điểm | 230400, 460800, 921600 baud | tx | Mỗi baud có 24 khung TX đạt | Bonus V3 |
| R48 | 4.3 | Biên bộ chia | Thử 0x0001,0xF001,0xB00D,0x0FFF,0xFFFF | Khoảng sườn tx | Khớp 16 × phần nguyên + phần lẻ theo PCLK | Test biên V3 |
| R49 | 6.3 | Chờ CTS | START khi cts_n=1 | tx,tx_done | Không phát và tx_done=0 | Test P của thầy |
| R50 | 6.3 | Nhả CTS | Đổi cts_n về 0 khi có lệnh chờ | tx | Phát đúng khung đã yêu cầu | Test P của thầy |
| R51 | 6.3 | CTS đổi giữa khung | Kéo cts_n lên khi đang truyền | tx | Hoàn tất khung | Test P của thầy |
| R52 | 6.1 | Vô hiệu TX | CFG=0x23, ghi START | tx,STAT | Không phát, STAT=0x11 | Test biên V3 |
| R88 | 4.3 | Đổi tốc độ khi rảnh | Ghi BAUD=0x800D giữa hai khung 8N1 | Khoảng cách sườn tx | Từ 217 sang 216 PCLK mỗi bit | Test biên V3 |

## G4

**Nhận UART** · 14 tình huống

| ID | Mục | Yêu cầu | Kích thích | Quan sát | Kỳ vọng | Căn cứ |
|---|---|---|---|---|---|---|
| R53 | 6.2 | RX danh định | 24 dạng × 7 tốc độ, delta=0 | RXDATA,STAT | Đúng byte đã che bit cao, không lỗi | Hướng dẫn testplan 1.2 |
| R54 | 6.2 | RX chậm | Cùng ma trận, phía gửi −2% | RXDATA,STAT | Nhận đúng và không báo lỗi | Hướng dẫn testplan 1.2 |
| R55 | 6.2 | RX nhanh | Cùng ma trận, phía gửi +2% | RXDATA,STAT | Nhận đúng và không báo lỗi | Hướng dẫn testplan 1.2 |
| R56 | 6.2 | RX cộng điểm | 24 dạng × 3 baud bonus × 3 độ lệch | RXDATA,STAT | 216 tổ hợp RX đạt | Bonus V3 |
| R57 | 6.2 | Loại xung ngắn | Kéo RX thấp 0,30 bit khi rảnh | STAT | Không rx_done hay rx_busy ở điểm kiểm | Test P của thầy |
| R58 | 6.2 | Sát ngưỡng nhiễu | Kéo RX thấp 0,39 bit khi rảnh | STAT | Không hình thành khung | Hướng dẫn testplan 1.2 |
| R59 | 6.2 | Lỗi parity | Đảo parity ở chế độ chẵn và lẻ | RXDATA,STAT | Byte vẫn lưu, parity_err=1 | Test P của thầy |
| R60 | 6.2 | Lỗi stop đầu | Đưa stop đầu về 0 | STAT.frame_err | 1 | Test P của thầy |
| R61 | 6.2 | Lỗi stop thứ hai | Khung 8E2 với stop thứ hai thấp | STAT.frame_err | 1 | Test D của đội |
| R62 | 6.2 | Hai lỗi đồng thời | Sai parity và stop | STAT,RXDATA | Giữ cả hai cờ và byte | Test D của đội |
| R63 | 6.2 | Vô hiệu RX | CFG=0x43, gửi 0x96 | STAT,rts_n | STAT=0x21, RTS cao | Test biên V3 |
| R64 | 6.2 | Bật lại RX | CFG=3 sau vô hiệu, gửi 0x69 | RXDATA,rts_n | Sẵn sàng và nhận đúng byte | Test biên V3 |
| R65 | 6.2 | Thời điểm kết thúc RX | 8N1 và 8N2 ở nhiều pha cạnh | STAT.rx_done | Đối chiếu cửa sổ stop cuối, cần xác nhận mốc chuẩn | Test biên V3 |
| R89 | 6.2 | Hai khung liền nhau | 8E2, gửi 0x35 rồi byte đảo, đọc kịp byte đầu | RXDATA,STAT | Đủ hai byte đúng thứ tự, không tràn | Test biên V3 |

## G5

**Overrun và RTS** · 7 tình huống

| ID | Mục | Yêu cầu | Kích thích | Quan sát | Kỳ vọng | Căn cứ |
|---|---|---|---|---|---|---|
| R66 | 6.2 | Tràn bộ nhận | Hai khung không đọc giữa chừng | STAT,RXDATA | overrun=1, giữ byte đầu | Test P của thầy |
| R67 | 6.2 | Cờ gắn với byte đầu | A lỗi parity, B lỗi stop khi chưa đọc A | STAT,RXDATA | Giữ lỗi A và overrun, không lấy lỗi B | Test D của đội |
| R68 | 4.5 | Xóa cờ khi đọc | Đọc RXDATA rồi STAT ngay sau | STAT | rx_done,parity_err,frame_err,overrun về 0 | Test P của thầy |
| R69 | 6.4 | Sẵn sàng nhận | RX bật và không giữ byte | rts_n | 0 | Hướng dẫn testplan 1.2 |
| R70 | 6.4 | Báo đầy | Nhận xong, chưa đọc | rts_n | 1 khi có byte chờ | Hướng dẫn testplan 1.2 |
| R71 | 6.4 | Nhả sau đọc | Đọc RXDATA khi RX bật | rts_n | Trở về 0 | Test P của thầy |
| R72 | 6.2 | Đọc gần lúc nhận xong | Dịch ACCESS đọc qua 6 độ lệch | STAT,RXDATA | Ghi hành vi, cần quy tắc ưu tiên để chấm | Test biên V3 |

## G6

**Ngắt và reset mềm** · 11 tình huống

| ID | Mục | Yêu cầu | Kích thích | Quan sát | Kỳ vọng | Căn cứ |
|---|---|---|---|---|---|---|
| R73 | 7 | IRQ TX | Bật IER bit 0 lúc TX xong | irq | Lên theo tx_done | Test P của thầy |
| R74 | 7 | IRQ RX | Bật IER bit 1 và nhận byte | irq,RXDATA | Ngắt khi đầy, hạ sau đọc | Test D của đội |
| R75 | 7 | IRQ lỗi parity | Chỉ bật IER_ERR, gây sai parity | irq | Lên rồi hạ sau đọc | Test D của đội |
| R76 | 7 | IRQ lỗi frame | Chỉ bật IER_ERR, gây sai stop | irq | Lên rồi hạ sau đọc | Test D của đội |
| R77 | 7 | IRQ lỗi overrun | Chỉ bật IER_ERR, gửi hai byte chưa đọc | irq | Lên rồi hạ sau đọc | Test D của đội |
| R78 | 7 | Che nguồn ngắt | 5 nguồn × 8 mặt nạ IER | irq | Khớp OR các nguồn được cho phép | Test biên V3 |
| R79 | 7 | Mốc đáp ứng IRQ | So thời điểm IRQ với cờ nguồn quan sát qua STAT | irq,STAT | Kiểm giới hạn hai PCLK, còn sai số do thăm dò | Test biên V3 |
| R80 | 6.5 | Khôi phục sau reset mềm | Đổi cấu hình, ghi CTRL bit 8 lane 1 | CFG,BAUD,IER,TXDATA | Giá trị reset, truy cập từ chu kỳ thứ ba | Test P của thầy |
| R81 | 6.5 | Ưu tiên reset | CTRL=0x101 khi rảnh | tx,STAT | Không phát và STAT=1 | Test D của đội |
| R82 | 6.5 | Reset giữa TX | CTRL=0x101 khi phát 0x55 | tx,STAT | Hủy khung, về rảnh, phát lại được | Test D của đội |
| R83 | 6.5 | Reset giữa RX | Reset lúc nhận 0xFF, sau đó gửi 0x5A | STAT,RXDATA | Bỏ khung dở và nhận đúng khung sau | Test D của đội |

## G7

**Song công** · 3 tình huống

| ID | Mục | Yêu cầu | Kích thích | Quan sát | Kỳ vọng | Căn cứ |
|---|---|---|---|---|---|---|
| R84 | 1,6 | Song công công khai | 100 ký tự mỗi chiều, 8N1 115200 | tx,RXDATA | Hai chuỗi khớp dữ liệu gửi | Test P của thầy |
| R85 | 1,6 | Song công dài | 1.000 ký tự mỗi chiều, 8N1 115200 | tx,RXDATA | Cả hai chiều đủ và đúng thứ tự | Hướng dẫn testplan 1.2 |
| R90 | 1,6 | Song công lệch pha | 32 byte mỗi chiều với 3 pha bắt đầu RX | tx,RXDATA | Không mất hay đảo byte | Test biên V3 |
