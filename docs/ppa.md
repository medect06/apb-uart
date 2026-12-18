# Power, performance and area

[Wrapper layout](../physical-design/README.md) · [Timing data](../reports/g7/corners.csv) · [Flow metrics](../reports/g7/metrics.json)

All figures below describe the routed `place3` SPI wrapper on SKY130A with the `sky130_fd_sc_hd` library. The nominal system clock is 25 MHz (40 ns). The table reports static timing and power estimates from implementation tools.

| Measure | Result | Conditions |
|---|---:|---|
| Total power | 0.513087 mW | Nominal RC, TT, 25 °C, 1.80 V |
| Minimum setup slack | +21.493979 ns | Maximum RC, SS, 100 °C, 1.60 V |
| Minimum hold slack | +0.109748 ns | Minimum RC, FF, −40 °C, 1.95 V |
| Die area | 17,954.72 µm² | 161 × 111.52 µm, one Tiny Tapeout tile |
| Core area | 16,493.3 µm² | Available placement region |
| Standard-cell area | 15,083.2 µm² | 1,405 standard cells |
| Core utilization | 91.45% | Standard-cell area divided by core area |
| Routed wire length | 35.916 mm | 9,053 vias |

## Nine-corner analysis

Each entry gives **setup / hold slack in ns**. The timing model combines three process, voltage and temperature conditions with three extracted resistance and capacitance corners. The last column gives power at nominal RC only.

| PVT | Minimum RC | Nominal RC | Maximum RC | Power (mW) |
|---|---:|---:|---:|---:|
| FF, −40 °C, 1.95 V | 23.237 / 0.110 | 23.228 / 0.112 | 23.221 / 0.114 | 0.595952 |
| TT, 25 °C, 1.80 V | 22.966 / 0.320 | 22.954 / 0.323 | 22.943 / 0.326 | 0.513087 |
| SS, 100 °C, 1.60 V | 21.741 / 0.868 | 21.614 / 0.876 | 21.494 / 0.886 | 0.414432 |

All nine corners have zero setup and hold TNS, and zero slew, capacitance and fanout violations. The [full CSV](../reports/g7/corners.csv) includes all nine power estimates. The power analysis lacks workload-specific switching traces. Actual power depends on traffic, voltage, temperature and switching activity.

## Clock frequency limits

The course estimate uses the slowest setup path. At 40 ns, the inferred delay is 40 − 21.493979 = 18.506021 ns, giving approximately **54.04 MHz**. Rounding matters at this boundary.

The [static frequency sweep](../reports/g7/frequency-sweep.csv) holds the netlist, clock tree and extracted parasitics fixed. Each point must pass all nine corners.

| Input and output delay per side | Highest passing point | Next failing point |
|---|---:|---:|
| Fixed at 8 ns | 54.03 MHz | 54.04 MHz |
| 20% of each tested period | 62.52 MHz | 62.53 MHz |

The second policy shortens the external delay budget as frequency increases. The two limits therefore assume different interfaces. Neither frequency has been validated by gate-level simulation or silicon measurement. The [GLS results](../reports/g8/README.md) use 25 MHz.
