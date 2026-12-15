# Power, performance and area · approved G7 wrapper

These are **tool estimates and static implementation results** for `tt_um_hust_apb_uart`, approved routed repair **`dien03`**, from **2 December 2026**, extracted for this table on **13 December 2026**. The same [ten V3 RTL sources](../RTL_SHA256SUMS.txt) feed the wrapper, SPI bridge and APB–UART core. This is the implemented wrapper, including clock/repair/physical cells; the figures do not isolate the bare UART core.

| PPA item | Result | Conditions and direct evidence |
|---|---:|---|
| Power, total | **0.520666 mW** | Nominal RC, TT, 25°C, 1.80 V, 40 ns clock; flow activity assumptions unrecorded; [original power report](../reports/ppa/nom_tt_025C_1v80/power.rpt) |
| Power, internal / switching | 0.4041214 / 0.1165363 mW | Same nominal-RC TT report; sum is dynamic power, approximately **0.520658 mW** |
| Power, leakage | 8.001249 nW | Same report; 0.000008001249 mW; included in total |
| Performance, constrained clock | **25 MHz (40 ns)** | [Actual config](../reports/latest-20261202/g7/55-openroad-stapostpnr/config.json) and [SDC](../reports/latest-20261202/g7/37-openroad-resizertimingpostcts/tt_um_hust_apb_uart.sdc); constrained STA operating point, not validated Fmax |
| Performance, worst setup / hold slack | **+20.536856 / +0.109744 ns** | Maximum-RC SS / minimum-RC FF respectively; positive setup/hold and zero TNS at all [nine corners](../reports/latest-20261202/g7/corners.csv) |
| Area, tile / die | **17,954.7 µm²** | [Final metrics](../reports/ppa/metrics.json), `design__die__area`; 161.00 × 111.52 µm nominal tile dimensions give 17,954.72 µm² before report rounding |
| Area, floorplan core | 16,493.3 µm² | `design__core__area` in the same metrics; a floorplan region |
| Area, generic instance metric | 16,493.3 µm² | `design__instance__area`, as reported by the flow; its accounting definition is unresolved; numerical equality to core area is not proof of a logic-only cell sum |
| Area, standard cells | **15,282.2 µm²** | `design__instance__area__stdcell`; use the flow's classification, not an independently measured logic-only area |

## Measurement conditions

The run used **LibreLane 3.0.14 Classic**, **Sky130A / `sky130_fd_sc_hd`**, open_pdks `8afc8346a57fe1ab7934ba5a6056ea8b43078e71`, flow Yosys **0.62**, OpenROAD **`dcf36133a369abc8f3c5e5738cd4d82e4903c0e0`** and OpenSTA **2.7.0**. The tile is 1×1 and routing ends at met4. [Current G7 configuration and proof](../reports/latest-20261202/g7/README.md) preserve the constraints and [PDK/template source hashes](../reports/latest-20261202/g7/pdk-template-sdc.sha256). Independent G6 synthesis used another Yosys version and is a separate stage.

The captured STA logs show the filled post-route netlist, the flow's `base.sdc`, 8 ns input/output delay, 0.25 ns clock uncertainty, 0.15 ns clock transition and 5% timing derate. The logs explicitly read extracted SPEF for each nominal/minimum/maximum RC corner. Thus power includes the extracted interconnect context rather than being an RTL-only estimate. [Line-numbered source excerpts](../reports/ppa/sta-excerpts.txt) and the [exported SDC](../reports/latest-20261202/g7/37-openroad-resizertimingpostcts/tt_um_hust_apb_uart.sdc) make these conditions inspectable.

Library conditions are TT 25°C/1.80 V, SS 100°C/1.60 V and FF −40°C/1.95 V, each with three RC corners. There is no randomized-test seed for this static report extraction. Nominal-RC SS setup slack is +20.75760777573583 ns; the main table uses the worse maximum-RC SS value.

## What the power estimate establishes

`power.rpt` explicitly labels its power columns **Watts**. The conversion to mW is ×1000, and to nW is ×10⁹. Its nominal-RC TT total is `5.206657e-4 W`; the corresponding log's higher precision is `0.0005206657224334776 W`. Small differences between sums of printed components and printed totals are report rounding.

**Activity assumptions are unknown in the captured evidence.** No workload VCD/SAIF annotation or explicit toggle-rate command was found in the captured post-route STA config/logs. The runtime Tcl path recorded by the command log is unavailable in the present environment, so its power activity setup could not be independently inspected. No specific default toggle value, UART traffic mix, duty cycle, stimulus duration or achieved throughput is asserted. The original G7 Liberty file is identified by hash but is not bundled; these conversions use the report's explicit Watts heading, without assuming Liberty leakage units. This is a static flow power estimate under its captured assumptions, not measured silicon, workload-characterized power, energy per byte, or a board power figure.

The TT report groups approximately 57.6% of its total into clock power, 39.3% sequential and 3.0% combinational. Those group totals already include their internal/switching/leakage components; do not add them again to the total. Internal plus switching is dynamic power; leakage is separate.

The [nine original power reports](../reports/ppa/README.md) disclose corner dependence. Final `metrics.json` has an unqualified `power__total` of **0.6124277133494616 mW**. That exact value matches the **maximum-RC FF** log's metric and is the largest of the nine observed totals. It is **not nominal-RC TT power**. This equality traces the numerical source; it does not prove the flow's aggregation algorithm. All components and corners remain available separately.

## Area and timing limits

Tile area is the allocated rectangle. Core area is the internal floorplan region. The generic `design__instance__area` field is retained as a reported metric; its precise accounting definition has not been independently established here. Its equality to core area must not be interpreted as a verified sum of logic-cell areas. Physical cell classes including fillers, taps, clock buffers, timing-repair buffers and antenna cells are reported separately. Standard-cell area is the metric's own category and should not be called bare UART logic area. The metrics report 1,211.16 µm² of fill cells and 281.52 µm² of tap cells; cell classes and standard-cell totals can overlap, so they must not be blindly added. No SRAM macros or pad-cell area is reported in this wrapper's metrics. Package, external pads and board footprint are outside this tile result.

A 25 MHz timing constraint with positive slack establishes the reported STA result under these models and constraints. It does **not** demonstrate a tested maximum clock frequency; no frequency sweep or faster-clock GLS is supplied. Slack-to-frequency extrapolation is omitted from the PPA headline.

Current wrapper G7 has zero slew/cap/fanout violations at nine corners and zero route/Magic DRC, LVS and antenna counts. **KLayout DRC is disabled**, hosted Tiny Tapeout physical CI and complete sign-off remain pending. **Historical G8 APB `slew03` is TT 20/20, SS 20/20, FF 11/20**, a separate top/netlist; the PPA table does not close its timing-GLS failures. [Stage-specific limitations](../reports/latest-20261202/g8/README.md) remain in force. The historical 1 December render/timing baseline is separately labeled in [physical design](physical-design.md).

## Evidence and reproduction scope

[Evidence index](../reports/ppa/README.md) contains nine unchanged power reports, unchanged final metrics and explicit derived log excerpts. [Provenance](../provenance.json) records original and published hashes, with the existing path-redaction policy. The repository preserves report extraction evidence, configuration and source identities, not a self-contained rerun of LibreLane/PDK tools. `make check` verifies the published artifact hashes and existing evidence; it does not regenerate PPA.

Latest APB core opt02 local reference (15 December): public P seed 1, Questa 2021.2_1, FF/TT/SS 20/20 each. Lab acceptance, hidden tests and full signoff remain pending. [Evidence](../reports/g8-opt02-20261215/README.md).
