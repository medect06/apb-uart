# Physical implementation

[Layout files](../physical-design/README.md) · [Power, performance and area](ppa.md) · [Project milestones](milestones.md)

## Two routed designs

The [Tiny Tapeout wrapper](../rtl/tt_um_hust_apb_uart.v) exposes an SPI port and instantiates the shared UART core. The [direct APB top](../rtl/apb_uart.v) exposes the APB bus for verification. Each routed netlist needs the SDF from its own build.

| Build | Top | Evidence |
|---|---|---|
| `place3` | `tt_um_hust_apb_uart` | [Wrapper timing](../reports/g7/README.md), [SPI simulation](../reports/g8/README.md), [physical checks](../reports/g9/README.md) |
| `eco3` | `apb_uart` | [Core timing](../reports/g8/core-corners.csv), [60 public simulations](../reports/g8/core-eco3.csv) |

## From synthesis to routing

The [G6 pre-route wrapper](../reports/g6/README.md) uses an ideal 40 ns clock. At the fast corner, the first synchronizer stage can change its output too soon for the next flip-flop. Three SPI paths have negative hold slack. The G6 worst slack is −20.7 ps and total negative slack is −47.6 ps.

For G7, the physical flow places standard cells, builds the clock tree, repairs timing, routes wires and extracts parasitics. The [routed timing report](../reports/g7/spi-hold.csv) tracks each synchronizer path by signal across the two implementations.

| SPI synchronizer | Pre-route FF hold (ps) | Routed FF, minimum RC hold (ps) |
|---|---:|---:|
| CS | −20.7 | +305.532 |
| SCLK | −13.4 | +306.268 |
| MOSI | −13.4 | +305.117 |

The minimum hold slack across **all** routed paths is +109.748 ps. These three paths are a subset. Digital timing analysis alone cannot quantify the analog reliability of a synchronizer.

## SPI sampling

At nominal RC, the wrapper testbench runs 26 variants per PVT corner. The [original run](../reports/g8/spi-1ns.csv) samples the outputs 1 ns after reset assertion and CS release. All 78 cases fail the reset-pin check, and three also fail the MISO check after CS release.

In the [supplemental run](../reports/g8/spi-11ns.csv), moving the observation points to 11 ns yields 78/78 passes. This establishes sensitivity to the sampling window. The interface timing requirement still needs confirmation before the later observation can serve as an acceptance criterion.

## Physical checks

For the wrapper, Magic and KLayout report zero design-rule errors, Netgen reports matching circuits, and the antenna check reports zero violations. [Inspect the G9 reports](../reports/g9/README.md). These local results do not establish foundry sign-off, silicon performance or completion of the Tiny Tapeout submission workflow.
