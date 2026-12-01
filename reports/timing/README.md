# Local G7 physical and timing evidence

Approved V3 wrapper top `tt_um_hust_apb_uart`, 40 ns clock, LibreLane 3.0.14 / Sky130A, successful local run 1 December 2026. These are genuine output files from that baseline, with personal/temporary paths sanitized. No later electrical-repair candidate is mixed in.

| Evidence | How to read it |
|---|---|
| [nine-corners.csv](nine-corners.csv) | Setup/hold worst slack and both TNS for all nine PVT × RC combinations |
| [spi-hold.csv](spi-hold.csv) | 27 measurements for three short SPI synchronizer paths |
| [postroute/summary.rpt](postroute/summary.rpt) | STA summary including electrical violation counts |
| [metrics.json](metrics.json), [metrics.csv](metrics.csv) | Actual final flow metrics |
| [flow-02.log](flow-02.log.gz) | Complete successful flow log |
| [versions.log](versions.log) | Actual tool versions |
| [warning.log](warning.log) | Unedited tool warnings, except filesystem path substitution |

Worst nine-corner setup is **+16.359519 ns** (maximum-RC SS); worst hold is **+0.108816 ns** (minimum-RC FF). Setup and hold TNS are zero in all nine corners. Nominal-RC SS setup is +16.787992 ns. The three SPI paths that were negative before route are positive after CTS, repair and extracted routing.

## Detailed corner reports

Each `postroute/<corner>/` directory contains actual `ws.max.rpt`, `ws.min.rpt`, `tns.max.rpt`, `tns.min.rpt`, and detailed min/max/check/violator reports. Large reports end `.rpt.gz` to keep the repository small; gzip decompression restores the sanitized text verbatim.

```bash
# From repository root; example of a worst-corner detailed report
gzip -dc reports/timing/postroute/min_ff_n40C_1v95/min.rpt.gz | head -60
```

| PVT | Nominal RC | Minimum RC | Maximum RC |
|---|---|---|---|
| TT 25°C / 1.80 V | [nom_tt](postroute/nom_tt_025C_1v80/) | [min_tt](postroute/min_tt_025C_1v80/) | [max_tt](postroute/max_tt_025C_1v80/) |
| SS 100°C / 1.60 V | [nom_ss](postroute/nom_ss_100C_1v60/) | [min_ss](postroute/min_ss_100C_1v60/) | [max_ss](postroute/max_ss_100C_1v60/) |
| FF −40°C / 1.95 V | [nom_ff](postroute/nom_ff_n40C_1v95/) | [min_ff](postroute/min_ff_n40C_1v95/) | [max_ff](postroute/max_ff_n40C_1v95/) |

## Open limitations

Max slew/cap/fanout violations remain; maximum-RC SS reports 318 slew-violating pins and two capacitance violations. Magic DRC/LVS/antenna report zero, but KLayout DRC and XOR were disabled by the template. Team hosted physical-flow CI and G8 post-route SDF simulation are incomplete. These files establish local baseline results, not tapeout-ready sign-off. [Physical design details](../../docs/physical-design.md).

## Separate pre-route G6 measurements

Historical V3 wrapper summaries: [TT](preroute/tt/summary.txt), [SS](preroute/ss/summary.txt), [FF](preroute/ff/summary.txt). The FF hold result is **−0.0207 ns**, rather than the positive post-route result. [Tool versions](preroute/tool-versions.log) and [input hashes](preroute/input-hashes.sha256) distinguish the flow: OpenSTA 2.7.0, Yosys synthesis 0.70+240, teacher wrapper SDC and PDK `no_synth.cells`/`drc_exclude.cells` inputs. The input-hash record is an identification record, not an instruction to load PDK libraries from this repository. PDK sources are excluded.

The instructor STA guide says the score-bearing setup/hold values are taken after routing. A local G7 result can demonstrate post-route timing without changing the archived G6 negative pre-route hold. Different synthesis versions, cell exclusions and SDC inputs must remain identifiable. See [milestone requirements](../../docs/milestones.md#g6--timing-and-equivalence).
