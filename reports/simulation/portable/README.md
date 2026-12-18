# Portable boundary runs — 2 December 2026 local time

Actual new executions of the included suite, separate from historical Questa results. Tool: Icarus Verilog 12.0 stable; Python 3; approved V3 RTL and exact V3 packaged testbench including T2. UTC start times were 1 December 2026 22:23:42 and 22:23:43 (2 December in Asia/Bangkok).

| Seed | Actual results | Summary | Full per-variant results | Tool versions / TB hashes |
|---|---|---|---|---|
| 1 | 1,228 PASS + 6 DIAGNOSTIC, 0 FAIL | [summary.log](seed-1/summary.log) | [actual.csv](seed-1/actual.csv) | [environment.log](seed-1/environment.log) |
| 7 | 1,228 PASS + 6 DIAGNOSTIC, 0 FAIL | [summary.log](seed-7/summary.log) | [actual.csv](seed-7/actual.csv) | [environment.log](seed-7/environment.log) |

Each seed completed all **1,234/1,234 selected** variants, with zero missing/duplicates and **1,182,195 checks**. Both commands exited 0. The six `B5.02` read/receive collision diagnostics remain observations. Each run also retains 32 `UNRESOLVED` observations about the exact busy-to-idle RX edge in B2.04; sampled APB accesses bracket that edge without identifying its exact instant. These observations are disclosed separately from functional PASS/FAIL.

| Browse all real output | Observations | Expected plan | SPI subset |
|---|---|---|---|
| [Seed 1 logs](seed-1/) | [observations.csv](seed-1/observations.csv) | [expected.csv](shared/expected.csv) | [wrapper.csv](seed-1/wrapper.csv) |
| [Seed 7 logs](seed-7/) | [observations.csv](seed-7/observations.csv) | [expected.csv](shared/expected.csv) | [wrapper.csv](seed-7/wrapper.csv) |

Reproduce from the repository root:

```bash
make test SEED=1
make test SEED=7
```

Each `actual.csv` row has a precise reproduction command and log name. Both seeds share the same [input plan and compilation logs](shared/). Snapshot paths were sanitized with the same path-only rule as historical evidence; [provenance](../../../provenance.json) preserves original/published hashes and counts. Future local outputs remain in ignored `verification/boundary/results/`.
