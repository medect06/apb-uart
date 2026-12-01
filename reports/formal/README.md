# Formal equivalence logs

These are the complete actual `eqy.log` files from the V3 G6 rerun on 1 December 2026, with path-only sanitization. Both end `DONE (PASS, rc=0)` and `eqy_rc=0`.

| Top | Actual output | Result |
|---|---|---|
| `apb_uart` | [eqy.log](eqy-apb_uart/eqy.log) | Equivalent; 37/37 output bits in source run record |
| `tt_um_hust_apb_uart` | [eqy.log](eqy-tt_um_hust_apb_uart/eqy.log) | Equivalent; 24/24 output bits in source run record |

Proof toolchain: EQY 0.54 and Yosys 0.52, with SBY 0.52 / Z3 4.13.3; see the captured [APB](eqy-apb_uart/tool-versions.log) and [wrapper](eqy-tt_um_hust_apb_uart/tool-versions.log) versions. The mapped netlist synthesis used Yosys 0.70+240, a separate stage. The logs show the proof partitions, strategies and engine outcomes. The output-bit counts describe interface width in the source run record; they are not the number of proof partitions shown in these logs.

This is RTL-to-synthesized-netlist equivalence for the historical pair. It does not prove conformance to the UART specification, analog CDC reliability, routed timing or all possible environment behavior. Mapped netlists and third-party cell models are not included, so no standalone formal rerun command is advertised. See [verification scope](../../docs/verification.md).
