# Physical design: local Sky130A baseline

![Actual G7 routed layout](assets/layout.png)

The archived **G7** run completed locally on 1 December 2026, using the approved V3 sources and `tt_um_hust_apb_uart` top. The 1×1 Tiny Tapeout tile is 161.00 × 111.52 µm, with met4 as the highest routing layer. This is an implementation result, not a tapeout or silicon claim.

## Flow and constraints

| Item | Actual configuration |
|---|---|
| Flow | LibreLane 3.0.14 Classic |
| Process/library | Sky130A, `sky130_fd_sc_hd` |
| open_pdks revision | `8afc8346a57fe1ab7934ba5a6056ea8b43078e71` |
| Clock | 40 ns / 25 MHz |
| Default generated IO constraints | 8 ns input/output delay, 0.25 ns uncertainty, 0.15 ns transition, 5% derate |
| Template hold margins | 0.1 / 0.05 ns |
| Flow tools | Yosys 0.62 in the flow image; OpenSTA 2.7.0; OpenROAD `dcf36133a369abc8f3c5e5738cd4d82e4903c0e0` |
| STA combinations | TT 25°C/1.80 V, SS 100°C/1.60 V, FF −40°C/1.95 V × nominal/minimum/maximum RC |

The independent G6 pre-route synthesis used Yosys 0.70+240 (the EQY proof then used Yosys 0.52), rather than G7's bundled Yosys 0.62. Mixing their reports without identifying the stage would misstate the tool provenance.

## Timing results

| Metric | Local G7 result |
|---|---|
| Setup at nominal RC, SS | +16.787992 ns |
| Worst setup across nine corners | +16.359519 ns, maximum RC / SS |
| Worst hold across nine corners | +0.108816 ns, minimum RC / FF |
| Setup and hold TNS | 0 at all nine corners |

Three short SPI synchronizer paths had negative pre-route G6 hold slack: CS −0.0207 ns, SCLK/MOSI −0.0134 ns. After CTS, hold repair and extracted routing, their minimum-RC FF hold slacks are +0.314989, +0.344456 and +0.340271 ns respectively. The worst full-chip hold path is elsewhere. This illustrates why pre-route min-delay analysis and routed STA are separate measurements.

Use the actual [nine-corner table](../reports/timing/nine-corners.csv), [27 SPI path measurements](../reports/timing/spi-hold.csv), [post-route summary](../reports/timing/postroute/summary.rpt) and [full timing evidence index](../reports/timing/README.md). Detailed reports are gzip-compressed without changing their text beyond documented path sanitization.

## Checks and unfinished sign-off

The baseline reports route DRC, Magic DRC, LVS and antenna counts of zero. **KLayout DRC and XOR were disabled by the template**, so no KLayout-clean assertion is made.

Electrical constraints remain violated: max slew reaches 318 violating pins at maximum-RC SS, max capacitance has two violations there, and fanout constraints remain open. The baseline's clock-tree root fanout is 16 against a limit of 10; a signal driver has 11 loads including an antenna diode against a limit of 10. Positive setup/hold slack is compatible with these electrical violations. Later electrical-repair candidates are outside this portfolio's approved baseline.

No team hosted physical-flow CI run is demonstrated here. G8 post-route SDF simulation remains pending; archived public netlist simulation uses a synthesized netlist and is not G8. G7 produced GDS, netlists, SDF and SPEF in the source project. This lightweight portfolio includes their image and text evidence, excluding bulky databases, third-party library models, PDKs and runtimes.

## Historical source revisions

- Tiny Tapeout `ttsky-verilog-template`: `a42e6662fab316e93b4e26399e21d41664a460b7`.
- `tt-gds-action@ttsky26d`: `df73a1e7b52e940423ff55f9354b2b8140d38cb7`.
- `tt-support-tools`: `01145c35bd99e27b4b7499883aca2d238b9b8077`.

The [captured versions](../reports/timing/versions.log), [complete successful flow log](../reports/timing/flow-02.log.gz), and [final metrics](../reports/timing/metrics.json) identify this historical run. Full physical reproduction requires the external template/tool/PDK inputs and configuration from that project; this repository does not supply a portable physical-flow target.
