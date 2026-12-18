# Post-route gate-level simulation

QuestaSim 10.7c ran the 25 MHz designs with 1 ps resolution, timing checks enabled and typical SDF delays at nominal RC for FF, TT and SS. Each row counts all three corners.

| Target | Stimulus | Passed | Checks | Errors |
|---|---|---:|---:|---:|
| APB core `eco3` | [20 public cases, seed 1](core-eco3.csv) | 60/60 | 1,697,064 | 0 |
| SPI wrapper `place3` | [Original 1 ns sample, seed 0](spi-1ns.csv) | 0/78 | 1,083 | 81 |
| SPI wrapper `place3` | [Supplemental 11 ns sample, seed 0](spi-11ns.csv) | 78/78 | 1,083 | 0 |

**The original SPI testbench fails.** All 78 runs failed the reset pin check. Three also failed the MISO check after CS deassertion. The supplemental testbench waited 11 ns at both observation points. Its result applies only to that sampling window and does not establish acceptance of the original timing requirement.

The [core audit](core-audit.json) and [supplemental SPI audit](spi-11ns-audit.json) retain SDF warnings. Each core run annotated 1,089 timing checks and reported 106 incomplete RESET_B-to-Q edges (IATE:01). Each supplemental wrapper run annotated 1,791 checks and reported 183 such edges. The [core log index](core-log-index.csv) and [SPI log index](spi-11ns-log-index.csv) include log and annotation hashes. The original SPI table includes its own log hashes.

[Additional P7.1 trials](core-baud.csv) exercised 100 characters in each direction at 921,600 and 1,562,500 baud in 8N1 mode. All six runs passed. These trials are separate from the 60 public runs and cover only that frame format.

[Core STA](core-corners.csv) · [Wrapper STA](../g7/README.md) · [Public testbench](../../public-tests/README.md)
