# Architecture

[Design contract](../SPEC.md) · [Reading paths and code map](../README.md#how-to-read-this-project) · [Latest evidence](../reports/README.md)

The source-of-truth implementation is the ten V3 `.v` files under `rtl/`. There are two integration tops:

| Top | Purpose | Main instances |
|---|---|---|
| `apb_uart` | Direct APB-facing IP, 16 assignment ports | `apb_uart_core` |
| `tt_um_hust_apb_uart` | Tiny Tapeout pin wrapper | `spi2apb`, `apb_uart_core` |

`apb_uart_core` contains two `uart_sync_2ff` instances for RX/CTS, `apb_regs`, `baud_gen`, `uart_tx` and `uart_rx`. `apb_regs` instantiates `uart_apb_decode`. Each SPI input CS/SCLK/MOSI has another two-flop synchronizer inside `spi2apb`.

## Register transfers

APB uses `psel && penable` for ACCESS, `pready=1`, and a combinational `pslverr`. Invalid addresses, writes to read-only registers, selected busy writes and a zero integer baud divisor are rejected. Write pulses include the corresponding byte-lane enable, and erroneous transactions do not update state. Read data is zero outside a valid read ACCESS.

Hardware reset is active low and asynchronous. Software reset is requested through CTRL bit 8 with lane 1 enabled and held through `reset_hold`; it overrides normal writes. It resets the UART core while the SPI bridge retains its own hardware-reset domain.

## UART timing

The baud generator produces a synchronous 16× tick enable. `BAUD[11:0]` is the integer tick divisor and `[15:12]` the fractional numerator over 16. Over 16 tick intervals it uses exactly `16*div_int + div_frac` system clocks. Thus the nominal serial baud is `f_pclk / (16*div_int + div_frac)`. At 25 MHz, `0x900D` gives 25,000,000 / 217 ≈ 115,207 baud.

TX and RX use the system clock, never a generated UART clock. TX serializes LSB first with configurable parity and stop length; CTS holds a pending start until permitted. RX qualifies the start and samples using the oversampling tick; its V3 timing correction is described in [design decisions](design-decisions.md).

## Receive storage, events and IRQ

There is one unread-byte register, rather than a FIFO. An RXDATA read clears `rx_done`, parity, frame and overrun status. A simultaneous new receive event wins over software clearing and keeps the new byte. If an unread byte remains and there is no simultaneous read, a later event sets overrun and preserves the old byte and its associated error flags.

IRQ is a registered level OR of enabled TX-done, RX-done and receive-error conditions. Because its assignment samples the previous register values at the edge, software should allow the register update latency. CTS/RTS are active low; `rts_n` is the RX block's readiness signal, and does not turn the single receive register into a FIFO.

## Clock-domain boundary

External RX/CTS and SPI pins are sampled through two-flop synchronizers. SPI edge detection runs in the system-clock domain. The SPI host must leave sufficient time for sampling and APB completion; the bridge is not an asynchronous high-speed SPI engine. These synchronizers reduce metastability propagation; neither RTL simulation nor digital timing proof measures analog MTBF.

## Signal flow

The APB master is external on the direct top. On the wrapper, the SPI bridge generates the same transactions.

```mermaid
flowchart LR
  SPI["CS, SCLK, MOSI"] --> Bridge[spi2apb]
  Bridge --> MISO
  Bridge <-->|APB| Regs["apb_regs + uart_apb_decode"]
  CPU["Direct master"] <-->|APB| Regs
  Regs -->|div_int, div_frac| Baud[baud_gen]
  Baud -->|tick| TX[uart_tx]
  Baud -->|tick| RX[uart_rx]
  Regs -->|start, tx_data, CFG| TX
  TX -->|tx_done| Regs
  Regs -->|CFG, rx_done| RX
  RX -->|rx_data, rx_valid, flags| Regs
  CTS["cts_n"] --> Sync1["2 FF"] --> TX
  In["rx"] --> Sync2["2 FF"] --> RX
  TX --> Out["tx"]
  RX --> RTS["rts_n"]
  Regs --> IRQ["irq"]
```
