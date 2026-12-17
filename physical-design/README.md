# Post-route layout · APB–UART Tiny Tapeout wrapper

[Download the GDSII layout](https://github.com/medect06/apb-uart-asic/raw/main/physical-design/gds/tt_um_hust_apb_uart.gds) · [Checksums](SHA256SUMS) · [Timing and layout review](../docs/physical-design.md) · [Power, performance and area](../docs/ppa.md)

These files come from the G7 `dien03` run on 2 December 2026. The top is [tt_um_hust_apb_uart](../rtl/tt_um_hust_apb_uart.v), including the SPI bridge and APB–UART core. The flow used LibreLane 3.0.14, Sky130A HD, a 1 × 1 tile and a 40 ns clock (25 MHz).

## Inspect the layout

From the repository root, run these commands with KLayout installed.

```sh
(cd physical-design && sha256sum -c SHA256SUMS)
klayout physical-design/gds/tt_um_hust_apb_uart.gds
```

Select the top cell and display the full hierarchy. KLayout 0.30.7 read 74 cell definitions and a 161.00 × 111.52 µm bounding box with a 0.001 µm database unit. This readback checks the layout hierarchy and dimensions. KLayout DRC remains pending.

| File | Use |
|---|---|
| [GDSII](gds/tt_um_hust_apb_uart.gds) | Final layout geometry from the canonical GDS output |
| [DEF](def/tt_um_hust_apb_uart.def) | Placement and routing. Load matching technology and cell LEFs for physical inspection. |
| [Verilog netlist](netlist/tt_um_hust_apb_uart.nl.v) | Routed wrapper connectivity |
| [SDC](sdc/tt_um_hust_apb_uart.sdc) | Exported clock and I/O timing constraints |
| [Minimum](spef/tt_um_hust_apb_uart.min.spef), [nominal](spef/tt_um_hust_apb_uart.nom.spef), [maximum](spef/tt_um_hust_apb_uart.max.spef) SPEF | Extracted interconnect resistance and capacitance |

## SDF timing views

Choose one file for the intended extraction corner and cell operating conditions. Timing simulation also needs matching Sky130 cell models and a wrapper testbench. The PDK and simulation libraries are external dependencies.

| Interconnect | FF · −40 °C · 1.95 V | TT · 25 °C · 1.80 V | SS · 100 °C · 1.60 V |
|---|---|---|---|
| Minimum RC | [SDF](sdf/tt_um_hust_apb_uart__min_ff_n40C_1v95.sdf) | [SDF](sdf/tt_um_hust_apb_uart__min_tt_025C_1v80.sdf) | [SDF](sdf/tt_um_hust_apb_uart__min_ss_100C_1v60.sdf) |
| Nominal RC | [SDF](sdf/tt_um_hust_apb_uart__nom_ff_n40C_1v95.sdf) | [SDF](sdf/tt_um_hust_apb_uart__nom_tt_025C_1v80.sdf) | [SDF](sdf/tt_um_hust_apb_uart__nom_ss_100C_1v60.sdf) |
| Maximum RC | [SDF](sdf/tt_um_hust_apb_uart__max_ff_n40C_1v95.sdf) | [SDF](sdf/tt_um_hust_apb_uart__max_tt_025C_1v80.sdf) | [SDF](sdf/tt_um_hust_apb_uart__max_ss_100C_1v60.sdf) |

The [G8 public-suite result](../reports/g8-opt02-20261215/README.md) used the separate `apb_uart` core layout `opt02`. Its testbench and timing results cannot be applied directly to this wrapper. The nine files above are timing views, not nine completed simulation runs. Tiny Tapeout physical CI and final sign-off remain open.
