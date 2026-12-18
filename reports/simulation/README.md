# Simulation evidence

| Suite | Target | Result |
|---|---|---|
| [Public RTL](rtl-public/README.md) | APB core | 20/20, 565,688 checks |
| [Public netlist](netlist-public/README.md) | Synthesized APB core | 20/20, 565,688 checks |
| [Expanded RTL suite](../coverage/README.md) | Public tests plus 17 team cases | 37/37, 1,447,484 checks |
| [Portable boundary tests](portable/README.md) | Core and SPI wrapper | 1,228 passes and six diagnostics per seed |
| [Post-route GLS](../g8/README.md) | Core and SPI wrapper | Separate timing results for each testbench |

The first two rows use QuestaSim 2021.2_1, seed 1. Each case has a simulator log. The [exit-code table](exit-codes.csv) combines the original status and process return codes. The [earlier 27-test summary](team-27.csv) overlaps the full suite and is retained for comparison only.
