# V3 design contract and requirement map

Read this before the [architecture](docs/architecture.md), [register map](docs/registers.md) and [RTL navigation](README.md#follow-the-code). This is the public design contract for the exact ten-file [V3 source identity](RTL_SHA256SUMS.txt); it is separate from the source project's internal work tickets and approval SPECs. It describes required interfaces, implemented behavior and known limits. It does not certify all instructor clauses or replace the original assignment.

## Sources and scope

The supplied specification guide is **1.1, dated 1 November 2026**. The supplied testplan refers to **1.2**, whose complete specification is unavailable. Requirements below are concise paraphrases; where this text specifies a V3 implementation detail rather than a confirmed instructor requirement, it says so. [Source identities and anchors](docs/milestones.md#source-identity-and-attribution) record all three SHA-256 hashes and section references; [provenance](provenance.json) also records `documentation_sources`. The [public course harness](public-tests/README.md) is included. Course HTML, encrypted tests and cell models remain excluded. No new authorship or instructor endorsement is asserted.

## Interfaces and invariants

| ID | Contract / observable V3 behavior | Read implementation and tests |
|---|---|---|
| IF-01 | Direct top `apb_uart` has exactly 16 named ports below. APB 32-bit data, 12-bit byte address and four byte strobes; SETUP then ACCESS. `pready=1`; valid transfers complete without wait states. | [Top](rtl/apb_uart.v), [decode](rtl/uart_apb_decode.v), [core TB](verification/boundary/core.sv) |
| IF-02 | One system clock (`pclk`, or wrapper `clk`), nominal 25 MHz / 40 ns; UART baud is a clock enable. Hardware reset active low and asynchronous (`presetn` / `rst_n`). RX/CTS and sampled SPI inputs cross two-FF synchronizers. This is a structural digital contract, not an MTBF measurement. | [Core](rtl/apb_uart_core.v), [synchronizer](rtl/uart_sync_2ff.v), [reset TB](verification/boundary/core.sv) |
| REG-01 | Seven aligned registers TXDATA/RXDATA/CFG/CTRL/STAT/BAUD/IER at `0x000` through `0x018`; fields, lanes, defaults and side effects in the linked map are normative for this V3. Reserved bits read zero. | [Complete register contract](docs/registers.md), [register logic](rtl/apb_regs.v) |
| UART-01 | TX/RX operate independently; 5–8 data bits, LSB first, no/odd/even parity, 1/2 stop bits (24 formats). Guide's mandatory rates are 2400–115200 baud; TX tolerance ±1%, RX stimulus deviation ±2% are test acceptance targets, not universal measured guarantees. | [TX](rtl/uart_tx.v), [RX](rtl/uart_rx.v), [rate table](docs/milestones.md#g1--design-documentation), [TB scope](docs/verification.md) |
| BAUD-01 | BAUD is 12-bit integer `[11:0]` plus 4-bit fraction `[15:12]`. Sixteen tick intervals use `16*integer+fraction` clocks; serial baud is `f_pclk/(16*integer+fraction)`. Default `0x900D` gives about 115207 baud at 25 MHz. Integer zero is invalid. | [Baud generator](rtl/baud_gen.v), [timing explanation](docs/architecture.md#uart-timing) |
| FC-01 | Active-low CTS gates a pending TX start; active-low RTS describes RX readiness. One unread receive byte, not a FIFO. RXDATA read clears receive status; a simultaneous receive event wins over clearing. Overrun preserves unread data and associated errors. These priority details describe V3. | [RX](rtl/uart_rx.v), [register priority](rtl/apb_regs.v), [receive events](docs/architecture.md#receive-storage-events-and-irq) |
| IRQ-01 | Registered level IRQ ORs enabled TX-done, RX-done and receive-error conditions; IER `[2:0]` selects them. Allow a clock of register update latency. | [Registers](rtl/apb_regs.v), [IRQ fields](docs/registers.md#cfg-and-status) |
| RST-01 | Hardware reset restores map defaults; CTRL bit 8 with byte lane 1 selects software reset, which overrides normal commands and resets UART core state. Wrapper SPI bridge has its own hardware-reset domain. | [Architecture reset](docs/architecture.md#register-transfers), [reset TB](verification/boundary/core.sv) |
| SPI-01 | Alternative top `tt_um_hust_apb_uart` connects sampled mode-0/MSB-first SPI to the same core. Seven-byte/56-bit frame, command/error response and tile mapping follow the linked protocol. `ena` unused; `uio_out/uio_oe=0`; reset propagation clears MISO. Guide 1.1 `#spi` requires `f_SCLK ≤ f_pclk/10` (2.5 MHz at 25 MHz); this is the intended interface bound, not a silicon-qualified maximum-frequency measurement. | [Pinout and protocol](docs/pinout.md), [wrapper](rtl/tt_um_hust_apb_uart.v), [bridge](rtl/spi2apb.v), [SPI TB](verification/boundary/spi.sv) |

The direct top inputs are `pclk`, `presetn`, `psel`, `penable`, `pwrite`, `paddr[11:0]`, `pstrb[3:0]`, `pwdata[31:0]`, `rx`, `cts_n`; outputs are `pready`, `pslverr`, `prdata[31:0]`, `tx`, `rts_n`, `irq`. Extra completion/error outputs exist only on the shared internal core. The wrapper has the standard tile ports `ui_in`, `uo_out`, `uio_in`, `uio_out`, `uio_oe`, `ena`, `clk`, `rst_n` with widths in [its RTL](rtl/tt_um_hust_apb_uart.v).

## APB errors E1–E5

These labels follow the project's error categories; inspect the [decode priority](rtl/uart_apb_decode.v) and [register write enables](rtl/apb_regs.v) together. `pslverr` is evaluated for ACCESS. Error transfers must preserve register state; invalid reads return zero. Byte strobes select actual fields before write validation, including BAUD's merged value. CTRL software reset has priority over normal commands.

| ID | Rejected transfer |
|---|---|
| E1 | Address outside the seven-register map, including unaligned address |
| E2 | Write to RXDATA or STAT, including zero strobes |
| E3 | TX busy while writing selected TXDATA lane or selected CTRL start |
| E4 | TX or RX busy while writing selected CFG/BAUD fields |
| E5 | BAUD write whose merged integer divisor is zero |

These rules are the implemented APB subset; they do not imply support for every optional APB feature. [Register examples](docs/registers.md#minimal-transmit-sequence) show a valid transaction sequence.

## Acceptance and unresolved differences

Requirement IDs provide a compact reading map, not the full 60–90-row instructor testplan. The [G1–G9 and scoring checklist](docs/milestones.md) preserves the supplied thresholds, public/hidden distinction and source anchors. The [verification guide](docs/verification.md) maps internal tests to behaviors; [raw reports](reports/simulation/README.md) support the bounded results. No hidden 108-test result or academic mark is inferred.

- **SI-08 window:** V3 passed 240/240 checks following the approved helper sequence in the source project. A phase-shifted 4800-baud 8E2 start exploration can place ACCESS 9.5 ns early relative to that helper's window. The V3 stop-bit sample uses tick 7; the guide describes midpoint sampling, so this timing must not be presented as full 1.2 conformance. Applicability under specification 1.2 remains unresolved; see [design decisions](docs/design-decisions.md). The teacher-derived helper is excluded from the portable suite.
- **Coverage:** public decode branch coverage is 87.50%; aggregate coverage exceeds 90%, but per-module versus aggregate acceptance needs clarification.
- **Physical:** approved 2 December wrapper G6/G7 electrical repair retains V3 RTL. Pre-route G6 FF hold remains negative; G7 routed setup/hold and electrical limits pass locally. KLayout and TT physical CI remain open.
- **G8:** Latest opt02 APB core local reference passes 60/60 public P tests at FF/TT/SS, seed 1, Questa 2021.2_1; lab acceptance, hidden tests and full signoff remain pending. [Opt02 evidence](reports/g8-opt02-20261215/README.md). Historical 2 December APB `slew03` full local public run seed 1, timing checks enabled, is TT 20/20, SS 20/20, **FF 11/20**. Eight FF failures are timing-only; P7.1 has timing plus 301783 functional errors and X propagation. Wrapper supplemental GLS passes 26/26 variants per corner using a local 10 ns sampling adjustment; original SPI.03 retains 1/2/1 failed checks and official settling acceptance remains open. [Historical evidence](reports/latest-20261202/README.md) records stage/tool/top distinctions. Local Questa is reference evidence; official lab acceptance is pending.
