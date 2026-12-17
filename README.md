# APB UART Controller with SPI Bridge — RTL Design, Verification & Physical Implementation on SKY130

**[Testbench walkthrough · Tiếng Việt](docs/testbench/README.md)** · [90 verification scenarios](docs/testbench/test-plan.md) · [Assertions](docs/testbench/assertions.md) · [Simulation results](docs/testbench/simulation-results.md)

**[Questa team regression](verification/questa/README.md)** · 37/37 PASS · [367/367 functional bins](reports/coverage/fc-v3/full-functional.txt) · [187/187 statements and 115/115 branches](reports/coverage/fc-v3/full-code.txt) across six measured RTL modules. [Public-only results and scope](reports/coverage/README.md).

**[Open the G7 layout](physical-design/README.md)** · [GDSII](physical-design/gds/tt_um_hust_apb_uart.gds) · [Routed netlist](physical-design/netlist/tt_um_hust_apb_uart.nl.v) · [DEF](physical-design/def/tt_um_hust_apb_uart.def) · [SDC](physical-design/sdc/tt_um_hust_apb_uart.sdc) · [SPEF](physical-design/spef/) · [SDF](physical-design/sdf/)

V3 is a configurable UART peripheral in Verilog, with an APB4 register interface and an SPI bridge for a Tiny Tapeout wrapper. This educational digital design project follows the path from register transfers and serial framing to simulation, formal equivalence and a local Sky130 layout.

**Latest local reference, 15 December 2026:** APB core opt02, public P seed 1, Questa 2021.2_1, FF/TT/SS 20/20 each (60/60); lab and hidden tests and full signoff remain pending. [Evidence](reports/g8-opt02-20261215/README.md).

**Start here:** [design contract](SPEC.md) · [run the RTL](#quick-start) · [read the register map](docs/registers.md) · [inspect genuine test logs](reports/simulation/README.md) · [review physical results](docs/physical-design.md) · [G1–G9 checklist](docs/milestones.md).

## Contents

- [Architecture](#architecture)
- [Features and engineering scope](#features-and-engineering-scope)
- [Milestones](#milestones)
- [Quick start](#quick-start)
- [Results and evidence](#results-and-evidence)
- [Repository map](#repository-map)
- [Limitations](#limitations)
- [Credits and rights](#credits-and-rights)

## How to read this project

Follow one path, then use the code map to move between a requirement, its implementation and its evidence.

| Reader | Reading path |
|---|---|
| Beginner | [SPEC](SPEC.md) → [architecture](docs/architecture.md) → [registers](docs/registers.md) / [pinout](docs/pinout.md) → code map below → [test scope](docs/verification.md) → [one public case log](reports/simulation/rtl-public/P1.1-seed1/sim.log) → [milestones](docs/milestones.md) |
| Interviewer / reviewer | [Contract and limits](SPEC.md) → [design decisions](docs/design-decisions.md) → [latest APB core evidence](reports/g8-opt02-20261215/README.md) → [G1–G9 criteria](docs/milestones.md); distinguish local evidence from instructor acceptance |
| RTL engineer | [Interface invariants](SPEC.md#interfaces-and-invariants) → [APB fields/errors](docs/registers.md) → `apb_uart_core` → decode/registers → baud/TX/RX → [SPI protocol](docs/pinout.md) → related TB and logs below |
| Reproduce results | [Quick start](#quick-start) → [verification commands and scope](docs/verification.md) → [runner](verification/boundary/run.py) → [archived portable results](reports/simulation/portable/README.md); physical/formal logs require external toolchains for a full rerun |

## Follow the code

| Purpose | Exact source | Related portable TB | Evidence / explanation |
|---|---|---|---|
| APB integration and shared wiring | [apb_uart.v](rtl/apb_uart.v), [apb_uart_core.v](rtl/apb_uart_core.v) | [core.sv](verification/boundary/core.sv) | [Architecture](docs/architecture.md), [public RTL logs](reports/simulation/rtl-public/README.md) |
| APB decode, errors, lanes and register priorities | [uart_apb_decode.v](rtl/uart_apb_decode.v), [apb_regs.v](rtl/apb_regs.v) | [core.sv](verification/boundary/core.sv) | [Register contract](docs/registers.md), [coverage](reports/coverage/README.md) |
| Fractional baud tick | [baud_gen.v](rtl/baud_gen.v) | [core.sv](verification/boundary/core.sv) | [Equation](docs/architecture.md#uart-timing), [BAUD table](docs/milestones.md#g1--design-documentation) |
| Transmit / receive framing and flow control | [uart_tx.v](rtl/uart_tx.v), [uart_rx.v](rtl/uart_rx.v) | [core.sv](verification/boundary/core.sv) | [Verification matrix](docs/verification.md), [decisions / SI-08](docs/design-decisions.md) |
| Asynchronous input sampling | [uart_sync_2ff.v](rtl/uart_sync_2ff.v) | [core.sv](verification/boundary/core.sv) | [Clock-domain boundary](docs/architecture.md#clock-domain-boundary), [current G8 reference](reports/g8-opt02-20261215/README.md), [historical G8 failures](reports/latest-20261202/g8/README.md) |
| SPI bridge and tile mapping | [spi2apb.v](rtl/spi2apb.v), [tt_um_hust_apb_uart.v](rtl/tt_um_hust_apb_uart.v) | [spi.sv](verification/boundary/spi.sv) | [Protocol/pins](docs/pinout.md), [latest routed wrapper evidence](reports/latest-20261202/g7/README.md) |

The testbenches share included helpers listed in [verification/boundary](verification/boundary/). The [ET4030 instructor suite](public-tests/README.md) has its own [dispatcher](public-tests/tb/tests_pkg.sv), [coverage](public-tests/tb/coverage.sv) and [20 public tests](public-tests/tb/tests/). The accompanying course guide credits Nguyễn Đức Minh – SEEE – HUST & AI Assistant.

## Architecture

```mermaid
flowchart LR
    APB[APB4 master] --> TOP[apb_uart]
    SPI[SPI mode 0 host] --> BR[spi2apb]
    BR --> CORE[apb_uart_core]
    TOP --> CORE
    CORE --> REG[apb_regs + uart_apb_decode]
    REG --> BAUD[baud_gen / 16x tick enable]
    REG --> TX[uart_tx]
    BAUD --> TX
    BAUD --> RX[uart_rx]
    RX --> REG
    SYNC[RX + CTS two-flop synchronizers] --> RX
    SYNC --> TX
    TX --> TXPIN[TX]
    RX --> RTS[RTS active low]
    REG --> IRQ[IRQ]
```

The APB and SPI paths are **alternative integrations** of the same core. `apb_uart` exposes the assignment's APB interface. `tt_um_hust_apb_uart` connects `spi2apb` to `apb_uart_core` and maps serial/status signals onto the tile pins. All sequential logic uses the system clock; baud timing is a clock enable. See [architecture](docs/architecture.md) and [pinout / SPI transaction format](docs/pinout.md).

## Features and engineering scope

| Area | Implemented behavior |
|---|---|
| Register interface | 32-bit APB data, 12-bit byte address, four byte strobes; zero wait states; error checking without erroneous register updates |
| UART framing | 5–8 data bits; no/odd/even parity; 1 or 2 stop bits; independent TX/RX operation |
| Baud timing | 12-bit integer + 4-bit fractional divisor; 16× sampling tick; default `0x900D` at 25 MHz |
| Flow control | Active-low CTS and RTS; synchronized external RX/CTS |
| Receive status | Single unread-byte storage; sticky parity, framing and overrun status; read-to-clear behavior |
| Interrupts/reset | Registered level interrupt with three enables; asynchronous hardware reset and software reset |
| SPI bridge | Mode 0, MSB first, 56-bit frames; command and APB error response bits |
| Verification | Self-checking SystemVerilog, randomized stream seeds, fault controls, historical Questa coverage and EQY equivalence |
| Physical design | Local Sky130A placement, CTS, routing and extracted timing across nine corners |

These are project capabilities; individual authorship is not inferred from the archived artifacts. [Design decisions](docs/design-decisions.md) explain the tradeoffs and V3 changes.

## Milestones

The [G1–G9 checklist and instructor criteria](docs/milestones.md) maps each course gate to concrete evidence and unfinished work. **Local G7 layout/timing and G4 public netlist tests have evidence; G3 coverage acceptance needs clarification, G5 DFT is unimplemented, G8 lab acceptance and G9 sign-off remain open.** G6 pre-route FF hold is negative while the separate G7 routed result is positive. The checklist also records available A/B/C/D/E grading rules and explicitly marks missing rubric/hidden results unknown; project gates and functional scoring groups are different labels.

The checklist below marks only the bounded local criteria named in each line. See the linked detailed checklist for source requirements, thresholds and missing evidence.

- [ ] **G1 — design documentation:** register/BAUD/architecture docs present; full specification 1.2 traceability remains partial.
- [ ] **G2 — RTL and lint:** both V3 tops lint clean; consolidated latch/clock/CDC structural evidence remains partial.
- [ ] **G3 — RTL verification:** 20/20 public PASS; decode branch 87.50% requires clarification against the 90% coverage criterion.
- [x] **G4 — public netlist simulation:** 20/20 PASS on the synthesized netlist, seed 1; separate from timing GLS.
- [ ] **G5 — optional DFT:** not implemented; detailed bonus rubric unavailable.
- [ ] **G6 — timing and equivalence:** EQY PASS and local routed timing positive; negative pre-route FF hold and official flow acceptance remain qualified; optimized electrical counts are zero.
- [x] **G7 — local layout/timing:** TT tile 1 × 1 flow complete, post-route setup/hold positive; electrical repair approved 2 December; KLayout/official sign-off remains open.
- [x] **G8 — local core GLS:** [opt02](reports/g8-opt02-20261215/README.md) passed 20/20 public tests at each nominal FF, TT and SS corner.
- [ ] **G8 — lab acceptance:** The separate wrapper passed 26/26 supplemental variants per corner with adjusted sampling. Its original SPI.03 preflight still fails.
- [ ] **G9 — sign-off/report:** KLayout DRC skipped; TT physical CI and complete section-E report unresolved.

## Quick start

Requires Python 3.10+, GNU Make and Icarus Verilog (`iverilog` and `vvp`; locally checked with Icarus 12.0 stable). No Python packages or commercial simulator are needed for the included tests.

```bash
# Debian / Ubuntu
sudo apt-get update
sudo apt-get install -y iverilog make python3

# From this repository's root
make check                 # exact V3 hashes + historical evidence consistency
make smoke                 # four reset scenarios
make test SEED=1            # full internal boundary suite
make test SEED=7            # repeat randomized streams with another seed
```

Expected for **each full seed**: **1,228 PASS, 6 DIAGNOSTIC, 0 FAIL**, with no missing or duplicate variants. The six read/receive collision diagnostics remain observations and are counted separately. A full run launches over 1,200 simulator processes and can take several minutes. Each invocation prints its unique output directory under `verification/boundary/results/`, containing full logs, tool versions, source hashes, expected/actual CSVs and reproduction commands. Local output is ignored by Git.

```bash
# Inspect or reproduce one precise case
python3 verification/boundary/run.py --list
python3 verification/boundary/run.py --seed 1 --case SPI.01 --tuple read-n8-p7
# Run both complete seeds, or five matched baseline/fault controls
make regression
make controls
```

The [CI workflow](.github/workflows/verify.yml) installs Icarus, checks provenance and runs seeds 1/7 with uploaded logs. Hosted [run 46761659390](https://github.com/medect06/apb-uart-asic/actions/runs/46761659390) passed both seeds with uploaded logs on 2 December 2026. Follow the repository’s [Actions runs](https://github.com/medect06/apb-uart-asic/actions) for current status and artifacts. Portable CI is separate from the instructor’s TT physical-flow sign-off requirement. [Verification guide](docs/verification.md) explains coverage and what is excluded.

## Results and evidence

### PPA · approved G7 `dien03` (2 December)

| Power | Performance | Area |
|---|---|---|
| **0.520666 mW** estimated total, nominal RC / TT / 25°C / 1.80 V; activity assumptions unrecorded | **25 MHz** constrained clock; worst setup/hold **+20.536856/+0.109744 ns** across nine corners | **17,954.7 µm² tile**, **15,282.2 µm² standard cells** |

Full `tt_um_hust_apb_uart` wrapper, same V3 RTL, Sky130A HD, LibreLane 3.0.14. These are post-route tool results; Fmax and silicon/workload power are unmeasured. [PPA conditions, components and limitations](docs/ppa.md) · [genuine reports and provenance](reports/ppa/README.md). The separate APB opt02 local reference passes 60/60; lab acceptance remains pending.

### Historical functional and physical evidence

**Historical baseline, 1 December:** the rows below retain their original mapped netlists and values. They are superseded for current wrapper electrical/timing status by the [approved 2 December G6/G7 evidence](reports/latest-20261202/README.md). All historical rows below refer to the exact ten-file **approved V3** baseline identified by [RTL_SHA256SUMS.txt](RTL_SHA256SUMS.txt), dated **1 December 2026**. Newly generated portable logs are separate from these archived results.

| Evidence | Result | Tool / scope | Read the actual output |
|---|---|---|---|
| Public RTL regression | 20/20 PASS, seed 1 | QuestaSim 2021.2_1 | [CSV and per-test logs](reports/simulation/rtl-public/README.md) |
| Public synthesized-netlist regression | 20/20 PASS; 565,688 checks; seed 1 | QuestaSim 2021.2_1; filtered Sky130 cell models | [CSV and per-test logs](reports/simulation/netlist-public/README.md) |
| Team RTL regression | 27/27 PASS; 1,378,491 checks; seed 1 | QuestaSim 2021.2_1 | [CSV and per-test logs](reports/simulation/team/README.md) |
| Public RTL coverage | Statements 184/187; branches 112/115 | Sum over six measured RTL modules | [Coverage reports](reports/coverage/README.md) |
| Team RTL coverage | Statements 187/187; branches 115/115 | Same six modules; FSM transitions remain incomplete | [Coverage reports](reports/coverage/README.md) |
| RTL ↔ synthesized-netlist equivalence | PASS for both top modules | EQY 0.54 / proof Yosys 0.52; synthesis Yosys 0.70+240 | [Unabridged EQY logs](reports/formal/README.md) |
| Post-route setup / hold | Worst +16.359519 ns / +0.108816 ns | LibreLane 3.0.14, 40 ns clock, nine corners | [CSV, metrics and STA reports](reports/timing/README.md) |
| Local layout checks | Magic DRC 0; LVS 0; antenna 0 | KLayout DRC disabled; electrical violations remain | [Physical scope and caveats](docs/physical-design.md) |

![Actual routed Sky130A layout of the V3 Tiny Tapeout wrapper](docs/assets/layout.png)

*Actual local G7 render, 161.00 × 111.52 µm tile. This image is a layout artifact, not evidence of fabricated silicon.*

## Repository map

```text
physical-design/         Routed wrapper GDS, DEF, netlist, SDC, SPEF and SDF
rtl/                     Ten unchanged V3 Verilog sources + files.f
public-tests/            ET4030 instructor harness and 20 public P tests
verification/boundary/   Internal self-checking tests and portable runner
scripts/                 Evidence / hash checker
.github/workflows/       Portable regression CI configuration
docs/                    Architecture, registers, SPI pinout, decisions, verification
  assets/layout.png      Actual routed layout image
reports/
  simulation/            RTL public / netlist public / team logs, each with its CSV
  coverage/              Genuine Questa text reports
  formal/                Actual EQY proof logs, one directory per top
  timing/                Historical 1 December timing baseline
  g8-opt02-20261215/     Current APB GLS and STA summaries
  latest-20261202/        Approved G6/G7 repair + historical slew03 GLS logs
RTL_SHA256SUMS.txt        Stable source identity
provenance.json          Original/published hashes and path-redaction counts
```

## Limitations

- The public P testbench is included. The encrypted H suite remains private. Their archived result logs are included; the portable internal suite is a separate suite. The optional SI-08 helper diagnostic is excluded and does not contribute to the 1,228 + 6 portable result count.
- The portable suite also retains 32 `UNRESOLVED` observation rows about the exact RX busy-to-idle edge in B2.04; sampled APB polling does not locate that edge exactly. These are disclosed separately from functional PASS/FAIL.
- The public RTL coverage has `uart_apb_decode` branch coverage **87.50%**. Aggregate coverage refers to six instrumented RTL modules, not all ten sources or all testbench units. Team TX/RX state coverage reaches 100%, while transition coverage is TX 8/16 and RX 8/9.
- A phase-shifted 4,800-baud 8E2 start case can put ACCESS 9.5 ns early relative to the helper's window; that exploration lies outside the approved helper-sequence acceptance scope.
- The 1 December baseline had electrical violations; the approved 2 December wrapper G6/G7 repair has zero slew/cap/fanout violations at its measured corners. KLayout DRC was disabled. TT physical CI remains pending; the historical APB slew03 GLS failed nine FF cases; the approved opt02 local reference passes all 60 public tests, with lab acceptance pending. See [opt02 evidence](reports/g8-opt02-20261215/README.md).
- The local layout is for `tt_um_hust_apb_uart`; the public APB tests instantiate `apb_uart`. Public netlist simulation is a synthesized-netlist result, not post-route SDF simulation.
- PDKs, cell models, tools, commercial runtimes and their licenses are not bundled. Full formal/physical reruns require the original toolchains and inputs; this repository makes portable RTL simulation reproducible and preserves historical evidence.

## Credits and rights

This portfolio packages an educational APB–UART project and its approved V3 evidence. The assignment/test infrastructure is credited to its instructors; see [course attribution and public test sources](public-tests/README.md). Tool names and copyright notices in logs remain attributed to their respective owners. Sky130, Tiny Tapeout, LibreLane, Yosys, EQY, OpenSTA, OpenROAD, Icarus and Questa retain their respective rights and terms.

No blanket license or third-party redistribution grant is asserted here. See [attribution and publication scope](docs/attribution.md), [repository-organization references](docs/references.md), and the exact-source [provenance manifest](provenance.json). Publication remains subject to the project's owner review.
