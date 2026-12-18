# Routed wrapper · place3

The [Tiny Tapeout wrapper](../../rtl/tt_um_hust_apb_uart.v) includes the SPI bridge. The [nine-corner STA results](corners.csv) combine three RC extractions with FF, TT and SS cell conditions at 25 MHz. All setup and hold TNS values are zero, with zero slew, fanout and capacitance violations.

| Measurement | Result | Source |
|---|---:|---|
| Minimum setup slack | +21.493979 ns | Maximum RC, SS |
| Minimum hold slack | +0.109748 ns | Minimum RC, FF |
| Standard-cell area | 15,083.2 µm² | [Final metrics](metrics.json) |
| Estimated power | 0.513087 mW | Nominal RC, TT without workload activity traces |

The [SPI path table](spi-hold.csv) lists the minimum reported hold slack between the two synchronization stages of CS, SCLK and MOSI. Their FF/minimum-RC slacks are +305.532, +306.268 and +305.117 ps respectively. The design-wide minimum belongs to another path.

The [frequency sweep](frequency-sweep.csv) held the routed layout fixed. With 8 ns of delay per I/O side, 54.03 MHz passed all nine corners and 54.04 MHz failed. Scaling each I/O delay to 20% of the period moved these points to 62.52 and 62.53 MHz. These are static timing estimates. [Timing simulation](../g8/README.md) used 25 MHz.

[Power and area details](../../docs/ppa.md) · [Layout and extracted views](../../physical-design/README.md) · [Physical checks](../g9/README.md)
