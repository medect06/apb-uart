# Project gates G1–G9 and instructor criteria

Updated **2 December 2026**. This checklist maps the supplied instructor requirements to the **approved V3** sources and actual evidence in this portfolio. It reports engineering progress, not academic marks or instructor acceptance. Historical due dates belong to the November 2026 course plan; completion now does not establish on-time submission.

**Two different naming systems:** project **gates G1–G9** below are the specification→sign-off milestones. The testplan also calls its seven **functional scoring groups G1–G7**; those mean reset/errors/TX/RX/etc. and are listed separately under [scoring](#scoring-criteria-found-in-the-supplied-files). They are not the project gates.

## Gate overview

`[x]` means the stated, bounded item has supporting evidence. `[ ]` means incomplete, unavailable or awaiting acceptance. A locally met criterion does not imply the entire gate or the course is passed.

| Project gate | Instructor requirement | Evidence and current state | Remaining work |
|---|---|---|---|
| G1 · design specification | Seven-register map; seven-rate BAUD/error table at 25 MHz; fractional accumulator; named-signal block diagram; requirement-to-test plan | **Documentation present, traceability partial.** [Registers](registers.md), [architecture](architecture.md), [baud table below](#g1--design-documentation), [test scope](verification.md) | Complete clause-by-clause traceability against full specification 1.2; resolve version differences |
| G2 · RTL and lint | Correct top/ports; Verilator `-Wall` zero warnings; zero inferred latches; one clock net; two-FF RX/CTS synchronization; synthesizable RTL restrictions | **Lint evidenced; full structural evidence partial.** [Both V3 lint logs](../reports/lint/README.md); [RTL](../rtl/) | Consolidate latch/netlist clock/CDC structural audit for this exact V3; lint alone is insufficient |
| G3 · RTL verification | 20 public tests pass on RTL; statement and branch coverage ≥ 90%; DUT access only through ports | **Public tests met; coverage interpretation open.** [20/20](../reports/simulation/rtl-public/README.md); aggregate statement 98.40%, branch97.39%; **decode branch87.50%** | Confirm whether ≥ 90% is per module or aggregate; retain per-module shortfall; obtain official hidden results |
| G4 · netlist verification | 20 public tests pass on Yosys netlist | **Public simulation criterion met locally.** [20/20 successful synthesized-netlist run](../reports/simulation/netlist-public/README.md) | Instructor acceptance; no substitution for G8 post-route/SDF simulation |
| G5 · optional DFT | DFT is listed as bonus work | **Not implemented/evidenced.** Reserved pins are tied/unused | Obtain detailed DFT rubric before claiming its criteria or points |
| G6 · STA and equivalence | 40 ns SDC with IO delays; setup SS ≥ 0; hold ≥ 0 at all corners; EQY equivalence; detailed STA guide uses post-route timing | **Local timing/equivalence evidence available, scope qualified.** EQY both tops PASS; pre-route FF hold −0.0207 ns; G7 all nine post-route corners positive | Keep stages/tool/SDC/cell exclusions distinct; close electrical limits and official flow acceptance |
| G7 · layout | Complete LibreLane flow on TT template, tile 1 × 1; post-route setup/hold ≥ 0 | **Local flow/tile/timing criteria met.** [Actual layout, flow and nine-corner STA](physical-design.md) | Electrical slew/cap/fanout issues remain; local results are not full sign-off |
| G8 · timing GLS | 20 public tests with post-route SDF at TT, SS and FF | **Pending.** No timing-annotated result set here | Confirm top/fixture; run correct post-route netlist + cell models + matching SDF at all three corners |
| G9 · sign-off and report | Magic DRC = 0; KLayout DRC = 0; matching LVS; antenna = 0; green TT physical CI; report with all 10 section-E items | **Incomplete.** Local Magic/LVS/antenna counts 0; KLayout DRC skipped; physical TT CI not established; full E rubric unavailable | Run required KLayout DRC, close electrical issues, provide TT physical CI for exact source, complete E checklist |

## G1 · design documentation

Source: instructor specification guide **1.1, 1 November 2026**, `HD-APB-UART-tuong-tac.html#tong-quan` and `#kiem-tra`; testplan guide `#b1`/`#b2` refers to specification **1.2**.

- [x] Seven-register map with addresses, fields, access permissions and reset values: [registers.md](registers.md).
- [x] Fractional accumulator and bit-period equation: [architecture.md](architecture.md#uart-timing) and `rtl/baud_gen.v`.
- [x] Architecture and module/signal descriptions: [architecture](architecture.md), [pinout](pinout.md), README diagram. These describe the implemented V3; they do not claim to reproduce every instructor diagram.
- [x] Seven-rate BAUD/error table at 25 MHz, below; calculated directly from `Q=16*div_int+div_frac`, actual baud `25,000,000/Q`, error `100*(actual/target−1)`.
- [x] Verification scope maps functional areas to actual B1–B7/SPI tests: [verification guide](verification.md#reproducible-portable-suite).
- [ ] Full requirement-by-requirement plan against specification 1.2, with precise expected values and check times for each mandatory clause. The supplied testplan suggests roughly 60–90 requirement rows; the portfolio's compact scope table is not that full compliance matrix.

| Target baud | Integer | Fraction /16 | BAUD | Clocks/bit | Actual baud | Error % |
|---:|---:|---:|---|---:|---:|---:|
| 2400 | 651 | 1 | `0x128B` | 10417 | 2399.923202 | −0.003200 |
| 4800 | 325 | 8 | `0x8145` | 5208 | 4800.307220 | +0.006400 |
| 9600 | 162 | 12 | `0xC0A2` | 2604 | 9600.614439 | +0.006400 |
| 19200 | 81 | 6 | `0x6051` | 1302 | 19201.228879 | +0.006400 |
| 38400 | 40 | 11 | `0xB028` | 651 | 38402.457757 | +0.006400 |
| 57600 | 27 | 2 | `0x201B` | 434 | 57603.686636 | +0.006400 |
| 115200 | 13 | 9 | `0x900D` | 217 | 115207.373272 | +0.006400 |

The instructor overview lists 2400–115200 baud as mandatory and 230400–921600 baud as bonus rates; no bonus points are inferred. These static calculations do not replace measured TX timing or RX tolerance tests.

## G2 · RTL integrity and structure

Source: specification guide `#cong`, `#so-do`, `#kiem-tra`.

- [x] Exact approved V3 identity: [ten RTL hashes](../RTL_SHA256SUMS.txt).
- [x] `apb_uart` top and interface are published; [register/pin documentation](registers.md) and [wrapper mapping](pinout.md) correspond to the actual source.
- [x] Archived Verilator 5.032 `--lint-only -Wall` invocations for both tops exit 0 with zero `%Warning`: [actual logs](../reports/lint/README.md).
- [ ] Consolidated Yosys `proc` zero-latch evidence and complete one-clock/two-FF structural audit are not bundled here. `uart_sync_2ff` and the single-clock implementation are visible in RTL, but these lint logs alone do not establish the full gate.

The source checklist also disallows `initial`, `#delay`, `$display` in synthesizable RTL and direct `sky130_` cell instantiations. Those restrictions apply to `rtl/`, not to testbench stimulus. No extra DFT behavior is inferred from reserved pins.

## G3 / G4 · simulation and coverage

Source: specification guide `#tong-quan` / `#kiem-tra`; testplan `#b1`, `#b6`–`#b8`.

- [x] G3: V3 public RTL suite **20/20 PASS**, seed 1, QuestaSim 2021.2_1, [CSV and all actual logs](../reports/simulation/rtl-public/README.md).
- [x] G4: V3 Yosys synthesized-netlist public suite **20/20 PASS**, seed 1, same simulator, [successful filtered-cell run](../reports/simulation/netlist-public/README.md). The earlier compiler-failed attempt is not used as a functional result.
- [x] Genuine `vcover` reports: public six-module aggregate statements 184/187=98.40%, branches 112/115=97.39%; team 187/187 and 115/115.
- [ ] **Do not call G3 coverage unconditionally complete:** public `uart_apb_decode` branches 14/16=87.50% is below 90%. The available gate wording does not settle per-module versus aggregate acceptance. Team coverage differs from the public-suite coverage and does not silently replace it.
- [ ] Instructor hidden-suite results on final V3 and official grading seeds are unavailable. The 108 H tests are not the included 1,234 internal boundary variants.
- [ ] The teacher TB's port-only constraint is stated in the source; its source is intentionally not republished here, so these logs are not a new full audit of that TB restriction.

The included portable core/SPI suite passes 1,228 variants plus 6 diagnostics at each seed 1/7. Its separate 32 unresolved observation rows and acceptance scope are explained in [portable results](../reports/simulation/portable/README.md). These do not become instructor hidden-test scores.

## G5 · optional DFT

Source: specification guide `#tong-quan` lists G5 DFT as bonus. `#cong` reserves scan/test pins and permits teams without DFT to tie reserved pins to constants. V3 does not implement a scan chain or show scan/ATPG results. Detailed DFT thresholds and weights were not found in the supplied guides; status and points remain unclaimed.

## G6 · timing and equivalence

Source: specification guide `#kiem-tra`; **HD-STA.html#s1** clarifies that grading timing is measured after route: setup SS ≥ 0, hold ≥ 0 at all corners, clock 40 ns. Sections `#s2`/`#s3` identify the flow and cell exclusions; `#s6` treats negative pre-route hold as a warning to be assessed after route.

- [x] G6 pre-route run uses teacher wrapper SDC with IO delays, OpenSTA 2.7.0, synthesis Yosys 0.70+240 and Sky130A. [Captured input hashes and versions](../reports/timing/README.md#separate-pre-route-g6-measurements) identify its four flow files, three Liberty corners and two cell-exclusion inputs.
- [x] Actual pre-route SS setup +16.7798 ns, FF hold **−0.0207 ns** ([FF summary](../reports/timing/preroute/ff/summary.txt)); that result remains negative in the archive.
- [x] EQY 0.54 proofs on both tops PASS; proof engine uses Yosys 0.52, separate from synthesis 0.70+240. [Actual proof logs and versions](../reports/formal/README.md).
- [x] G7 local post-route timing meets the detailed guide's nonnegative timing criterion: nominal-RC SS setup +16.787992 ns; all 9 corner worst setup +16.359519 ns, worst hold +0.108816 ns.
- [ ] Official common-flow acceptance and complete electrical closure remain open. A blanket claim that every pre-route G6 hold is positive would be false.

The supplied STA guide's tested Yosys version is **0.70+255**; the G6 run actually used **0.70+240**. Its `dont_use` list is the union of PDK `no_synth.cells` and `drc_exclude.cells`. The local G7 flow uses bundled Yosys 0.62 and the TT/LibreLane configuration. These are different mapped flows despite identical RTL. Do not combine their cell counts or timing values without naming the stage, SDC and cell exclusions; hashes support input identification, not a claim of identical netlists. Older audit-flow positive numbers are not substituted for these approved V3 measurements.

## G7 · local layout

Source: specification guide `#tong-quan`/`#kiem-tra`, STA guide `#s7`.

- [x] LibreLane 3.0.14 completed locally on the TT template, Sky130A, tile 1 × 1, 40 ns clock: [flow and artifact evidence](../reports/timing/README.md).
- [x] Post-route setup/hold positive on all 9 PVT × RC corners; both TNS 0.
- [x] Actual [layout image](assets/layout.png) and [physical documentation](physical-design.md).
- [ ] Baseline maxslew/cap/fanout remain violated. Positive timing and an image do not establish sign-off or fabricated silicon.

## G8 · post-route timing GLS

Source: specification guide `#kiem-tra` requires 20 public tests with SDF at TT/SS/FF. **No such complete result set is provided.** The G4 synthesized-netlist run has no post-route SDF. G7's top is `tt_um_hust_apb_uart`, while public tests connect directly to `apb_uart`; the instructor must confirm the fixture/top before running the intended timing GLS. A routed SDF file existing in the source project does not establish successful annotation or tests.

- [ ] Confirm compatible top, cell models, post-route netlist and SDF.
- [ ] Capture annotation logs and 20 test outcomes at each of TT/SS/FF.
- [ ] Archive stage-specific results and exact source identity.

## G9 · sign-off and complete report

Source: specification guide `#kiem-tra`.

- [x] Local G7 reports Magic DRC 0, matching LVS and antenna 0: [metrics and warnings](../reports/timing/README.md).
- [ ] **KLayout DRC was disabled/skipped**, so required KLayout DRC 0 is not established. XOR was also disabled.
- [ ] Resolve electrical slew/cap/fanout issues rather than treating setup/hold as complete electrical sign-off.
- [ ] Provide a green **TT physical-flow** GitHub Actions run tied to the final source. The [portable Icarus run 46761659390](https://github.com/medect06/apb-uart/actions/runs/46761659390) passed both seeds, but is a different flow and cannot satisfy this item.
- [ ] Complete all 10 section-E report items against the original rubric. The supplied guides identify E4 testplan, E5 simulation results and E7 critical-path analysis, but do not supply the complete ten-item list or its weighting.

## Scoring criteria found in the supplied files

No academic score, award or overall completion percentage is asserted. The underlying `03-tieu-chi-cham.md` rubric is referenced by the guides but was not available in the inspected materials.

| Part | Explicit criterion available | What can be concluded here |
|---|---|---|
| **A /40** | Testplan `#b2`/`#b8`: `A = Σ(weight_g × passed_H_g / total_H_g)`, separately per seed | Final V3 hidden 108 H results and grading seed unavailable; **A unknown**, not 40/40 from 20 public passes |
| **B** | No B-specific weight/formula/threshold found in the supplied guides | **Unknown**; do not infer from other parts or a presumed 100-point total |
| **C** | STA `#s1`: ranking estimate `f_est = 1 / (40 ns − WS_setup,ss)`, measured after route; setup SS ≥ 0 and hold ≥ 0 at all corners | Local timing available; C's point weight, ranking conversion and awarded score **unknown** |
| **D1 /6** | Testplan `#b7`: average statement/branch/FSM-state coverage `cov`; `D1 = 6 × min(cov,95%) /95%` | Team raw coverage is published; the formula cap is not an instructor-awarded mark. FSM transitions remain separate/incomplete |
| **D2** | Testplan `#b1`/`#b7`: team TB tested on 10 faulty reference RTLs; false FAIL on correct reference forces D2=0; hierarchical DUT access also forces D2=0 | Official reference/mutant results and D2 weight/formula beyond these conditions **unknown**; internal 5 controls are not official D2 |
| **E** | Specification-guide checklist requests all 10 report items; testplan identifies E4 testplan/E5 simulation and STA identifies E7 critical path | Full ten-item wording, weights and awarded score **unknown** |

### Functional scoring groups for A (not project gates)

These seven rows are the original guide's **test-group G labels**. Source: testplan `#b2` and the `#b8` score calculator. Numeric test counts/weights are reproduced as criteria; descriptions are concise paraphrases.

| Functional group | Scope | Hidden tests | Weight within A/40 |
|---|---|---:|---:|
| G1 | Reset, registers, reserved bits, byte strobes | 12 | 6 |
| G2 | APB E1–E5 errors and state preservation | 10 | 5 |
| G3 | TX 24 formats × 7 rates, ±1.0% timing, CTS/disable | 30 | 9 |
| G4 | RX 24 formats × 7 rates, δ ±2.0%, noise/errors/disable | 36 | 10 |
| G5 | Overrun and RTS | 8 | 4 |
| G6 | IRQ, IER and software reset during frames | 8 | 3 |
| G7 | Full duplex 1000 characters | 4 | 3 |
| Total | Official hidden suite | **108** | **40** |

The supplied guide's sample reference-RTL performance describes the instructor's reference, not this project. It is not imported as V3 evidence. Local self-checking tests and historical team mutation experiments are useful engineering checks but cannot establish scores on the official hidden/reference sets.

## Source identity and attribution

The instructor HTML is **not republished**. Requirements above are concise paraphrases/numeric criteria from the exact local files below; filenames and section anchors allow an owner with the supplied files to locate them. Source hashes are also recorded in [provenance.json](../provenance.json).

| Source filename and version | Sections used | SHA-256 |
|---|---|---|
| `HD-APB-UART-tuong-tac.html`, specification 1.1, 2026-11-01 | `#tong-quan`, `#kiem-tra` (including JS checklist), `#cong`, `#baud` | `c39ba342c7776988cb239b03de69a5430c60976f04dd8b4d3ed4960cd583e52f` |
| `HD-testplan-testbench.html`, guide citing specification 1.2 | `#b1`, `#b2`, `#b6`, `#b7`, `#b8` | `d1129e3d25be96691198ae7843b1d167563e3f00a7cec89ac87eb14c13439798` |
| `HD-STA.html`, guide's tested tools listed in `#s2` | `#s1`, `#s2`, `#s3`, `#s6`, `#s7` | `5bd0f11b96d9abd409e0df4f721e11d1b37cae3453f5c1835cdec75eb2e05264` |

The older internal progress file `docs/tien-do-G1-G9.md` was consulted as a historical roadmap, not treated as current V3 evidence or an authoritative replacement for the instructor's source. Its earlier blocked G3/G4/G7 states are superseded by the dated logs linked here; unspecified rubric details remain unknown. Original guides credit Nguyễn Đức Minh / SEEE / HUST and an AI assistant; no redistribution license or instructor endorsement is implied.
