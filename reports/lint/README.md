# Historical V3 lint evidence

Actual Verilator 5.032 `--lint-only -Wall` output, approved V3 package, 1 December 2026. Both invocations end `exit=0` and contain zero `%Warning` lines.

| Top | Actual output |
|---|---|
| `apb_uart` | [lint-apb_uart.log](lint-apb_uart.log) |
| `tt_um_hust_apb_uart` | [lint-tt_um_hust_apb_uart.log](lint-tt_um_hust_apb_uart.log) |

[Captured version](verilator-version.log). Personal paths in the command lines are replaced by `<LOCAL_PATH>`; every result and tool message is preserved. Source/published hashes and replacement counts are in [provenance](../../provenance.json). These are archived lint invocations on the approved source package, not new runs or proof of all G2 structural criteria. The exact ten-file V3 identity is [RTL_SHA256SUMS.txt](../../RTL_SHA256SUMS.txt). Full latch/clock/CDC structural-audit evidence is not claimed from these two lint logs.
