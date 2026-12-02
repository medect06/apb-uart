# APB register map

[Design contract](../SPEC.md) · [Reading paths and code map](../README.md#how-to-read-this-project) · [Latest evidence](../reports/latest-20261202/README.md)

Addresses are byte addresses on `paddr[11:0]`. Only the seven aligned addresses below are valid. `pwdata/prdata` are 32 bits, and `pstrb[3:0]` enables the corresponding byte lanes. Reserved bits read as zero and have no effect when written. Hardware and software reset use the defaults below.

| Offset | Register | Access | Reset | Meaning |
|---|---|---|---|---|
| `0x000` | TXDATA | RW | `0` | `[7:0]` transmit holding byte; lane 0 |
| `0x004` | RXDATA | RO | `0` | `[7:0]` unread receive byte; read clears receive flags |
| `0x008` | CFG | RW | `0` | `[6:0]` framing and direction disables; lane 0 |
| `0x00C` | CTRL | W; reads 0 | `0` | bit 0 start (lane 0); bit 8 software reset (lane 1) |
| `0x010` | STAT | RO | `0x01` once reset settles | Status below; TX is initially done/idle |
| `0x014` | BAUD | RW | `0x900D` | `[11:0]` integer, `[15:12]` fraction; lanes 0/1 |
| `0x018` | IER | RW | `0` | Interrupt enables `[2:0]`; lane 0 |

## CFG and status

CFG bits `[1:0]` encode 5/6/7/8 data bits as 0/1/2/3. Bit 2 selects 1/2 stop bits as 0/1; bit 3 enables parity; bit 4 selects odd/even as 0/1. Bits 5 and 6 disable TX and RX respectively. Example: `0x03` is 8N1, `0x1F` is 8E2. The reset CFG therefore selects 5N1.

| STAT bit | Name | Meaning |
|---|---|---|
| 0 | tx_done | TX idle/completed |
| 1 | rx_done | An unread receive byte is stored |
| 2 | parity_err | Parity error associated with stored byte |
| 3 | rx_busy | Receiver active |
| 4 | tx_dis | CFG TX disable |
| 5 | rx_dis | CFG RX disable |
| 6 | frame_err | Framing error associated with stored byte |
| 7 | overrun | Another byte arrived while unread data was retained |

IER bit 0 enables TX-done IRQ; bit 1 RX-done IRQ; bit 2 any parity/frame/overrun IRQ. Receive flag clearing and simultaneous event priority are explained in [architecture](architecture.md).

## APB errors and byte-lane behavior

| Condition | `pslverr` |
|---|---|
| Address outside map, including unaligned | Error |
| Any write to RXDATA or STAT, including zero strobes | Error |
| TX busy and lane-0 TXDATA write or selected CTRL start | Error |
| TX/RX busy and selected CFG or BAUD write | Error |
| BAUD merged value has integer divisor zero | Error |

BAUD validation checks the merged value after applying lanes 0/1. A selected CTRL software reset has priority over these normal command checks. Upper lanes on narrow registers do not enable their lower fields. See `uart_apb_decode.v` for the complete priority order; this register interface is the project's specific APB4 subset.

## Minimal transmit sequence

With TX/RX idle at a 25 MHz system clock: write CFG=`0x03` with lane 0, BAUD=`0x900D` with lanes 0/1, TXDATA=`0x55` with lane 0, then CTRL=`1` with lane 0. Each transaction follows SETUP then ACCESS. Check `pslverr` at ACCESS completion and poll STAT bit 0 for completion. Hold external `cts_n=0` to permit transmission. Avoid changing CFG/BAUD during an active frame.
