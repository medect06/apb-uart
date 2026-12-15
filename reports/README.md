# Evidence index

Each directory holds actual output from a specific verification stage, rather than a replacement narrative.

| Start here | Contents |
|---|---|
| [G8 opt02](g8-opt02-20261215/README.md) | Approved local APB core reference: public P suite 60/60; lab acceptance pending |
| [Lint](lint/README.md) | Actual V3 Verilator logs for both tops |
| [Simulation](simulation/README.md) | 67 original Questa per-test log/status/exit-code triplets and CSVs; separate portable snapshots |
| [Coverage](coverage/README.md) | Genuine Questa code/FSM text reports, plus precise aggregate scope |
| [Formal](formal/README.md) | Full EQY logs for both V3 top modules |
| [Timing](timing/README.md) | Nine-corner post-route summaries, metrics, flow log and detailed STA evidence |

Archived commercial-tool results include runs from 1 December 2026; the opt02 local reference is dated 15 December 2026. Newly generated portable Icarus results have their own tool/version/seed records. Source identity is [V3](../RTL_SHA256SUMS.txt). [provenance.json](../provenance.json) identifies every copied artifact with original and published SHA-256 and path-substitution counts. See [sanitization/rights](../docs/attribution.md).
