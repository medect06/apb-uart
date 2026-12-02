# Tiny Tapeout pinout and SPI protocol

[Design contract](../SPEC.md) · [Reading paths and code map](../README.md#how-to-read-this-project) · [Latest evidence](../reports/latest-20261202/README.md)

Top: `tt_um_hust_apb_uart`. System clock `clk` is 25 MHz in the archived physical run (40 ns period); `rst_n` is active-low asynchronous reset. `ena` is unused by this wrapper, rather than a clock gate.

| Port | Signal |
|---|---|
| `ui_in[0]` | UART RX |
| `ui_in[1]` | CTS active low |
| `ui_in[2]` | SPI CS active low |
| `ui_in[3]` | SPI SCLK |
| `ui_in[4]` | SPI MOSI |
| `ui_in[7:5]` | Unused |
| `uo_out[0]` | UART TX |
| `uo_out[1]` | RTS active low |
| `uo_out[2]` | SPI MISO |
| `uo_out[3]` | TX done |
| `uo_out[4]` | RX done |
| `uo_out[5]` | Parity error |
| `uo_out[6]` | IRQ |
| `uo_out[7]` | Constant zero |
| `uio_in[7:0]` | Unused |
| `uio_out[7:0]`, `uio_oe[7:0]` | Zero; bidirectional pins are inputs |

## Seven-byte SPI frame

Mode 0, MSB first. Hold CS low for the entire **56-bit / 7-byte** transaction. MOSI is sampled on synchronized rising edges; MISO changes on synchronized falling edges.

| Byte | MOSI | MISO |
|---|---|---|
| 0 | Command: bit 7 write=1/read=0; bits 6:4 must be 0; bits 3:0 register word index | 0 |
| 1 | Dummy / turnaround | 0 |
| 2–5 | Write data `[31:24]`, `[23:16]`, `[15:8]`, `[7:0]`; ignored for reads | Read data in the same order; 0 for writes |
| 6 | Dummy | bit 1 command error; bit 0 APB error; other bits 0 |

The address is `{6'b0, cmd[3:0], 2'b0}`; SPI writes always drive APB `pstrb=4'hF`. A read launches APB after command rising edge 8; a write launches after payload rising edge 48. For a malformed command, no request is issued and read data remains zero. APB errors also return zero read data. Bits beyond 56 are ignored until CS deasserts. MISO is zero when CS is high; after an asynchronous reset its flop clears as reset propagates.

For example, read STAT: MOSI bytes `04 00 00 00 00 00 00`. Write TXDATA=`0x55`: `80 00 00 00 00 55 00`. Inspect response byte 6, then deassert CS and leave enough time for the synchronized CS to reset frame state.

## Timing scope

This is a sampled-input bridge, not an SCLK-clocked shift register. CS, SCLK and MOSI cross two-flop synchronizers before edge detection. The host must allow sampling latency, data settling and APB turnaround; guide 1.1 `#spi` specifies `f_SCLK ≤ f_pclk/10` (2.5 MHz at 25 MHz). This intended interface bound is not a silicon-qualified maximum-frequency measurement. The internal SPI boundary tests exercise edge counts, phase offsets, response bits, duplex operation and reset. See `verification/boundary/spi.sv` for the exact tested stimulus timing.
