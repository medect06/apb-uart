# Simulation logs

The historical categories below are deliberately separate. Every test links to a genuine `sim.log`, `sim.status` and `vsim.rc`, checked against its original summary CSV by `make check`. Seed is 1 throughout these Questa runs; all use the exact approved V3 baseline.

| Category | Tool | Result | What it establishes |
|---|---|---|---|
| [RTL public](rtl-public/README.md) | QuestaSim 2021.2_1 | 20/20 PASS; 565,688 checks | Instructor public suite on direct APB RTL |
| [Netlist public](netlist-public/README.md) | QuestaSim 2021.2_1 | 20/20 PASS; 565,688 checks | Successful filtered-cell rerun on synthesized netlist |
| [Team RTL](team/README.md) | QuestaSim 2021.2_1 | 27/27 PASS; 1,378,491 checks | Team suite doi on direct APB RTL |
| [Portable internal](portable/README.md) | Icarus Verilog 12.0 | See per-seed snapshots | Reproducible internal core/SPI boundary suite included here |

The netlist category contains only the successful `_cell_filtered` directories from G4, not the earlier compile-failed attempt. It does not use a post-route netlist/SDF. The team/public suites are different from the portable boundary suite and must not be added together as one acceptance score.

See the [public instructor sources](../../public-tests/README.md). Encrypted tests, cell models, UCDBs and simulator databases are excluded. Only filesystem paths in copied text are sanitized, with exact counts and dual hashes in [provenance](../../provenance.json). Status and result content are retained. Run `make check` from the repository root to repeat the consistency check.
