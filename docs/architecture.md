# Kiến trúc dự kiến

```mermaid
flowchart LR
  RP[RP2040 SPI master] --> SP[spi2apb trong wrapper]
  SP --> REG[APB decode và register bank]
  REG --> TX[UART TX]
  RX[UART RX] --> REG
  REG --> BG[baud_gen]
  BG --> TX
  BG --> RX
  SY[2FF: RX và CTS] --> TX
  SY --> RX
  REG --> IRQ[Ngắt mức]
```

Đây là sơ đồ đề xuất, không phải mô tả netlist đã có. Toàn bộ logic tuần tự dùng `pclk`; tick chỉ là clock enable. Clock serial SPI được đồng bộ và phát hiện sườn trong pclk.

| Module dự kiến | Trách nhiệm | Trạng thái |
|---|---|---|
| baud_gen | Tick 16×, chia phân số 1/16 | Đã có RTL/testbench riêng |
| apb register bank | Đọc/ghi byte lane, E1–E5, lệnh, cờ và ngắt | Chưa triển khai |
| uart_tx | IDLE/WAIT_CTS/START/DATA/PARITY/STOP, 24 kiểu khung | Chưa triển khai |
| uart_rx | 2FF, xác nhận start, lấy mẫu giữa bit, lỗi và overrun | Chưa triển khai |
| apb_uart | Tích hợp, giữ đúng tên/độ rộng cổng chấm điểm | Chưa triển khai |
| spi2apb | Khung SPI 56 bit, APB setup/access | Chưa triển khai |
| tt_um_hust_apb_uart | Pinout TT, xuất trạng thái, chân dự phòng | Chưa triển khai |

Chốt hợp đồng giữa register bank và TX/RX trước khi viết: pulse lệnh, ownership buffer, rx_complete, thao tác clear và thứ tự ưu tiên reset/clear/receive. Không đưa SPI vào lõi `apb_uart` vì test chấm nối trực tiếp APB.

Do RX phải canh pha theo start độc lập TX, khi tích hợp phải xác định cách đếm tick/pha RX; module baud_gen hiện tại chưa tự giải quyết bài toán dung sai và back-to-back RX.
