# Verification guide

[Testbench walkthrough in Vietnamese](testbench/README.md) · [Requirements](testbench/requirements.md) · [Test plan](testbench/test-plan.md) · [Mutation checks](testbench/mutation-testing.md)

[Questa team regression](../verification/questa/README.md) · [37-test functional and code coverage](../reports/coverage/README.md) · [matrix source](../verification/questa/overlay/tb/tests/t_d_matrix.sv)

[Design contract](../SPEC.md) · [Reading paths and code map](../README.md#how-to-read-this-project) · [Latest evidence](../reports/latest-20261202/README.md)

## Reproducible portable suite

From the repository root, `make check`, `make smoke`, then `make test SEED=1` or `make regression`. The runner checks all ten approved V3 RTL hashes, creates an isolated temporary RTL copy, snapshots testbench hashes, captures simulator versions and compiles the core/SPI test tops with `iverilog -g2012`. It runs each variant with its own simulation deadline and wall timeout, then writes a CSV with expected versus completed variants.

The six `.sv`/`.svh` testbench files are byte-identical copies of the approved V3 package, including its T2 stop-sample window. They were not changed to make this portfolio pass. The Python runner is adapted from that package: standalone RTL manifest, portable paths and reproduction commands, no teacher-helper dependency. No checker or tested variant in the core/SPI suite is changed. The private optional `DIAG.SI08` probe and its teacher-derived helper are excluded. The six independent `B5.02` diagnostics are retained.

| Group | Scope |
|---|---|
| B1 | Reset and byte-lane behavior |
| B2 | Decode errors, read-only writes, busy guards, merged BAUD validation |
| B3 | TX format/rate matrix, fraction/boundary divisors, frame control and flow control |
| B4 | RX format/rate matrix, ±2% rate offset, phases, false starts, parity/framing and timing |
| B5 | Receive error association and simultaneous read/receive diagnostics |
| B6 | Interrupt masks and software reset |
| B7 | Seeded full-duplex streams and phase variations |
| SPI | Command edge boundaries, response bits, duplex traffic, adjacent frames and reset |

Each full run selects 1,234 variants: 1,228 functional PASS expected plus six DIAGNOSTIC observations. The full count is not the number of clock cycles or assertions; individual variants perform many checks. Random stream seeds are derived deterministically from the global seed, case, variant and stream. Fixed variants record seed `n/a` in `actual.csv`; randomized variants record seed 1 or 7.

The runner distinguishes compile errors, tool errors, wall timeouts, simulation timeouts and functional failures. Exit 0 means selected variants completed with only PASS/DIAGNOSTIC; exit 1 means a completed functional failure; exit 2 indicates infrastructure/incomplete/duplicate results. `summary.log` and `actual.csv` retain the distinction. No diagnostic is promoted to PASS. The run also retains 32 `UNRESOLVED` B2.04 observations about the exact RX idle transition: APB polling brackets the edge but does not prove its exact instant. They are observation rows, not additional functional tests.

`make controls` runs five paired baseline/installed-fault checks on temporary RTL copies: APB lane acceptance, TX parity, second stop bit, dropped receive byte and SPI request edge. Each must produce a passing baseline and a specific failing checker for the altered copy. These are sensitivity checks, not the historical instructor grading mutation suite.

## Where to find output

Every run prints its unique folder under `verification/boundary/results/`:

| File | Purpose |
|---|---|
| `environment.log` | Exact invocation, tool versions, V3 source identity and TB hashes |
| `compile-core.log`, `compile-spi.log` | Real compiler output and return codes |
| `B*.log`, `SPI*.log` | Full simulator output, parameters and reproduction commands |
| `expected.csv`, `actual.csv` | Selected plan and observed result per variant |
| `observations.csv` | Diagnostic/open observations |
| `wrapper.csv` | SPI subset |
| `summary.log` | Counts, missing/duplicate accounting and per-group totals |

These local files may contain local paths and are ignored by Git. Committed [portable run evidence](../reports/simulation/portable/README.md) is a separately sanitized snapshot with hashes. The CI configuration uploads local output for each seed; this is separate from the archived commercial-tool results below.

## Historical tool evidence

The [simulation index](../reports/simulation/README.md) contains original result content for 20 public RTL tests, 20 successful synthesized-netlist tests and 27 team tests, all seed 1. Every test has its actual `sim.log`, `sim.status` and `vsim.rc`, checked against the corresponding CSV. The [public sources](../public-tests/README.md) are included. Simulator work databases are omitted.

[Coverage reports](../reports/coverage/README.md) come from genuine Questa `vcover` reports, not Icarus coverage. The reported RTL aggregate sums bins over six instrumented RTL modules; raw files also contain teacher testbench units and their tool-generated statistics. Those statistics do not publish their source code.

[Formal logs](../reports/formal/README.md) record historical EQY equivalence against synthesized mapped netlists. [Timing reports](../reports/timing/README.md) record a separate local physical run. Portable simulation does not rerun these tool flows or establish physical sign-off.

## Latest timing GLS · 2 December

Historical 2 December result: APB `slew03`, user local Questa Sim-64 2021.2_1, original public P suite seed 1 with timing checks enabled: **TT 20/20, SS 20/20, FF 11/20**. All 60 cases annotate 1089 timing checks. Eight FF failures are timing-only at CTS/RX first synchronizer stages; P7.1 adds X propagation and 301783 functional errors. [Actual logs/status/rc, annotation, failure classification](../reports/latest-20261202/g8/README.md). Local runs are reference evidence; official lab acceptance pending. Wrapper supplemental tests have separate limited sampling-window acceptance. Historical G4 public netlist results are not routed/SDF GLS. No RTL/TB/runner behavior was changed by this documentation update.

Latest APB core opt02 local reference (15 December): public P seed 1, Questa 2021.2_1, FF/TT/SS 20/20 each. Lab acceptance, hidden tests and full signoff remain pending. [Evidence](../reports/g8-opt02-20261215/README.md).
