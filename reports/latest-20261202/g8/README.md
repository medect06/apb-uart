# Historical G8 timing GLS · APB slew03

**Historical 2 December result:** local user-run Questa Sim-64 2021.2_1, public suite P, seed 1, top `apb_uart`, V3 RTL, routed `slew03` netlist and nominal RC / typ SDF separately at TT/SS/FF. Timing checks remain enabled. Official lab acceptance is pending. [Input identities](nominal.sha256) · [validation of all 60 cases](validation.log) · [nine failures](failures.csv).

| Corner | Runner result | Checker total | Summary |
|---|---|---:|---|
| TT | 20/20 PASS | 565688 | [CSV](tt/summary.csv) |
| SS | 20/20 PASS | 565688 | [CSV](ss/summary.csv) |
| FF | 11/20 PASS, 9 FAIL | 564969 | [CSV](ff/summary.csv) |

Each case directory contains actual `sim.log`, `sim.status`, `vsim.rc`, and `annotation.rpt`. Each of the 60 cases annotates **1089 timing checks**; 37 known SDF port diagnostics are preserved. Read a passing [TT P1.1 log](tt/P1.1/sim.log), timing-only [FF P3.3 log](ff/P3.3/sim.log), and timing-plus-functional [FF P7.1 log](ff/P7.1/sim.log.gz). No simulator rerun was performed during this documentation refresh.

Eight FF cases have checker PASS, zero functional errors and simulator status/rc 0, but runner FAIL due to setup timing errors: P3.3 at `_1120_` (`u_core.u_cts_sync.meta`); P4.1–P4.5/P5.1/P5.2 at `_1122_` (`u_core.u_rx_sync.meta`). P7.1 also has setup violations at `_1122_`, then X on `prdata` reading STAT 0x010, and **301783 functional errors**, status/rc 1. Reading only the exit code or checker PASS would misclassify these cases.

Historical `apb01` FF 17/20 failed P1.3/P3.4/P6.1; these three now pass on `slew03`. There is no matched `eco01`/`slew03` baseline at identical conditions to attribute the new failures to the max-slew ECO. Next investigation compares P3.3/P4.1/P7.1 under matched nominal FF conditions and traces asynchronous stimulus → first-stage FF/notifier → X propagation. Do not disable timing checks to declare completion. The independent static SAT comparison (37 outputs / 121 FF) is not functional GLS acceptance.

## Wrapper evidence is separate

The initial `dien03` SPI.03 preflight retained 1/2/1 failed checks at TT/SS/FF. Independent **Questa Altera FPGA Edition 2025.2** review subsequently verified a supplemental TB with two sampling points delayed by 10 ns: **26/26 variants, 361 checks per corner**, all three corners. The 10 ns settling window is a local experiment (¼ system-clock period) and requires instructor confirmation; it does not change the original V3 test result or close APB G8.

[Wrapper matrix audit](wrapper/matrix.log), [annotation review](wrapper/annotations.log) and [raw variant CSV](wrapper/results.csv) preserve that scope. Wrapper views have 1791 timing checks and UATC=0; 17 constant-output interconnect warnings were traced to tied-low outputs. Earlier preflight counted 24 warnings under its own logging configuration; counts must not be merged. See the [public APB harness](../../../public-tests/README.md). Cell models remain excluded.

Source APB run: `goi-rtl-v3/kiem-chung-g8/slew03-20261202/questa-full-20261202-165249`; wrapper review: `goi-rtl-v3/kiem-chung-g8/review`. [Latest stage map](../README.md) · [Design contract](../../../SPEC.md).
