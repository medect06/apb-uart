# APB UART ASIC with an SPI bridge

A full-duplex UART in Verilog for SKY130, with a 32-bit APB interface and a pin-limited Tiny Tapeout wrapper. Both top modules share one UART core. This repository follows the design from the register contract through RTL verification, synthesis and a routed GDSII layout.

[Specification](SPEC.md) · [RTL](rtl/) · [Test plan](docs/testbench/test-plan.md) · [Timing and power](docs/ppa.md) · [GDSII](physical-design/gds/tt_um_hust_apb_uart.gds)

## Results

| Stage | Scope | Measured result |
|---|---|---|
| [RTL simulation](docs/testbench/simulation-results.md) | APB core, Questa, seed 1 | 20 public + 17 team tests passed, 1,447,484 checks |
| [Coverage](reports/coverage/README.md) | Combined team run | 187/187 statements and 115/115 branches across six RTL modules, 367/367 modeled functional bins |
| [Synthesized netlist](reports/simulation/netlist-public/README.md) | APB core, no routed delays | 20/20 public tests passed |
| [Post-route timing](reports/g7/README.md) | SPI wrapper at 25 MHz, nine corners | Worst setup +21.494 ns, worst hold +0.110 ns |
| [Timing simulation](reports/g8/README.md) | APB core, nominal RC, three PVT corners | 60/60 public tests passed with SDF |
| [Physical verification](reports/g9/README.md) | SPI wrapper | Magic and KLayout DRC clean, LVS matched, no antenna violations |

**Open issue.** The separate SPI wrapper failed all 78 cases at the testbench’s original 1 ns sampling delay. A diagnostic run passed all 78 cases at 11 ns. [See the two measurements](docs/physical-design.md#spi-sampling). Fabrication sign-off remains open.

## Run a test

Install Python 3, GNU Make and Icarus Verilog with SystemVerilog support. Run from the repository root.

```sh
make check         # Verify the RTL and archived evidence
make smoke         # Run one APB boundary case
make regression    # Run the portable suite with seeds 1 and 7
```

The [portable CI workflow](.github/workflows/verify.yml) runs the boundary suite. Each reference seed has 1,228 passes and six read/receive overlap diagnostics. The [37-test Questa regression](verification/questa/README.md) requires a simulator with SystemVerilog verification and coverage support.

## How to read this project

1. Start with the [seven registers](docs/registers.md) and [architecture](docs/architecture.md). Follow the [transmit sequence](docs/registers.md#minimal-transmit-sequence) from a CPU write to the serial pin.
2. Trace a [testbench transaction](docs/testbench/README.md) and compare [public and extended coverage](reports/coverage/README.md).
3. Inspect the [physical implementation](docs/physical-design.md), [routed files](physical-design/README.md) and [G1–G9 evidence](docs/milestones.md).

## Follow the code

| Function | Source |
|---|---|
| Direct APB and SPI integration | [APB top](rtl/apb_uart.v) · [Tiny Tapeout top](rtl/tt_um_hust_apb_uart.v) · [SPI bridge](rtl/spi2apb.v) · [pinout](docs/pinout.md) |
| APB control and interrupts | [Shared core](rtl/apb_uart_core.v) · [address decoder](rtl/uart_apb_decode.v) · [register bank](rtl/apb_regs.v) |
| Serial data and timing | [Transmitter](rtl/uart_tx.v) · [receiver](rtl/uart_rx.v) · [fractional tick generator](rtl/baud_gen.v) · [two-flop synchronizer](rtl/uart_sync_2ff.v) |

## Routed SPI wrapper

[![Routed place3 layout of the SKY130 SPI wrapper on one Tiny Tapeout tile](docs/assets/layout.png)](physical-design/README.md)

The 161 × 111.52 µm tile uses 91.45% of its core area for standard cells. The nominal TT power estimate is 0.513 mW at 25 MHz. [Measurement conditions and limits](docs/ppa.md)

Team F · ET4030 · [Contributors and course materials](docs/attribution.md) · [Design decisions](docs/design-decisions.md) · [Changes](CHANGELOG.md)
