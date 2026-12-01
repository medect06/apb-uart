# Historical Questa coverage

Actual `vcover` output from QuestaSim 2021.2_1, V3, seed 1, 1 December 2026:

| Suite | Summary by design unit | Detailed report |
|---|---|---|
| Public RTL | [cov_summary.txt](rtl-public/cov_summary.txt) | [cov.txt](rtl-public/cov.txt) |
| Team RTL | [cov_summary.txt](team/cov_summary.txt) | [cov.txt](team/cov.txt) |

The RTL aggregate sums **six instrumented RTL modules**: `apb_regs`, `baud_gen`, `uart_apb_decode`, `uart_rx`, `uart_sync_2ff`, `uart_tx`. It does not average percentages, include testbench bins, or imply measurement of all ten RTL sources.

| Metric | Public | Team |
|---|---|---|
| Statements | 184/187 = 98.40% | 187/187 = 100% |
| Branches | 112/115 = 97.39% | 115/115 = 100% |
| `uart_apb_decode` branches | **14/16 = 87.50%** | 16/16 = 100% |
| RX FSM states | 5/5 | 5/5 |
| TX FSM states | 6/6 | 6/6 |
| RX FSM transitions | 7/9 | 8/9 |
| TX FSM transitions | 8/16 | 8/16 |

The raw reports also list testbench design units. Their global total is not the six-module RTL aggregate above. The `vcover -summary` option produced a warning for design-unit reporting; that warning is preserved. Coverage is evidence of exercised bins, not proof of functional correctness. No coverage results are claimed for the portable Icarus runs or the SPI wrapper from these six-module reports.
