# Verification and implementation reports

| Stage | Results | Scope |
|---|---|---|
| G2 | [Lint](lint/README.md) | Both RTL tops |
| G3 | [Simulation](simulation/README.md) · [Coverage](coverage/README.md) | Public baseline and expanded V3 tests |
| G4 | [Gate-level tests](simulation/netlist-public/README.md) | Synthesized APB core without post-route SDF |
| G6 | [Timing](g6/README.md) · [Equivalence](formal/README.md) | Pre-route STA and proof records |
| G7 | [Timing and power](g7/README.md) · [Physical views](../physical-design/README.md) | Routed Tiny Tapeout wrapper, `place3` |
| G8 | [Timing simulation](g8/README.md) | APB core `eco3` and wrapper `place3` |
| G9 | [Physical checks](g9/README.md) | Wrapper DRC, LVS and antenna checks |

Run `make check` from the repository root to check the published hashes, test counts and timing data. The [provenance record](../provenance.json) identifies the supplied files and their published copies. Replaying the complete physical flow requires the external toolchain and PDK.
