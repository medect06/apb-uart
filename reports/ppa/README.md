# PPA evidence · approved G7 `dien03`

Extracted **13 December 2026** from the existing **2 December 2026** routed wrapper run; no flow or simulation rerun. [PPA interpretation](../../docs/ppa.md) · [current G7](../latest-20261202/g7/README.md).

| RC / library corner | Internal (W) | Switching (W) | Leakage (W) | Total (W) | Original report |
|---|---:|---:|---:|---:|---|
| max_ff_n40C_1v95 | 4.664286e-04 | 1.459781e-04 | 2.103184e-08 | 6.124277e-04 | [power.rpt](max_ff_n40C_1v95/power.rpt) |
| max_ss_100C_1v60 | 3.200484e-04 | 9.560922e-05 | 1.001718e-05 | 4.256748e-04 | [power.rpt](max_ss_100C_1v60/power.rpt) |
| max_tt_025C_1v80 | 4.043628e-04 | 1.227615e-04 | 8.001249e-09 | 5.271322e-04 | [power.rpt](max_tt_025C_1v80/power.rpt) |
| min_ff_n40C_1v95 | 4.659758e-04 | 1.315847e-04 | 2.103184e-08 | 5.975815e-04 | [power.rpt](min_ff_n40C_1v95/power.rpt) |
| min_ss_100C_1v60 | 3.197259e-04 | 8.591896e-05 | 1.001718e-05 | 4.156620e-04 | [power.rpt](min_ss_100C_1v60/power.rpt) |
| min_tt_025C_1v80 | 4.038746e-04 | 1.104972e-04 | 8.001249e-09 | 5.143798e-04 | [power.rpt](min_tt_025C_1v80/power.rpt) |
| nom_ff_n40C_1v95 | 4.662091e-04 | 1.386723e-04 | 2.103184e-08 | 6.049024e-04 | [power.rpt](nom_ff_n40C_1v95/power.rpt) |
| nom_ss_100C_1v60 | 3.198905e-04 | 9.069064e-05 | 1.001718e-05 | 4.205984e-04 | [power.rpt](nom_ss_100C_1v60/power.rpt) |
| nom_tt_025C_1v80 | 4.041214e-04 | 1.165363e-04 | 8.001249e-09 | 5.206657e-04 | [power.rpt](nom_tt_025C_1v80/power.rpt) |

All nine `power.rpt` files are genuine copies, with their printed precision retained. Power is a flow estimate with unrecorded activity assumptions, not a workload or silicon measurement. W × 1000 = mW; W × 10⁹ = nW.

[Original final metrics](metrics.json) retain the full original values. Its unqualified `power__total = 0.0006124277133494616 W` exactly matches the `max_ff_n40C_1v95` STA metric in [line-numbered log excerpts](sta-excerpts.txt). That is the largest observed total among these nine corners; this comparison does not establish the implementation's metric aggregation algorithm. It is distinct from nominal-RC TT `0.0005206657224334776 W`.

The excerpts preserve the library/netlist/SDC/SPEF load statements and exact power metrics from every corner log, with original line numbers and source hashes. The full original log names are `goi-rtl-v3/kiem-chung-dien-g6-g7/g7/design/runs/dien03/55-openroad-stapostpnr/<corner>/sta.log`. The published excerpts retain `/work`, `/pdk` and `/nix/store` paths as provenance, not runnable paths in this repository.

[Configuration](../latest-20261202/g7/55-openroad-stapostpnr/config.json), [SDC](../latest-20261202/g7/37-openroad-resizertimingpostcts/tt_um_hust_apb_uart.sdc), [nine-corner timing](../latest-20261202/g7/corners.csv), [artifact hashes](../latest-20261202/g7/final-artifacts.sha256), [PDK/template hashes](../latest-20261202/g7/pdk-template-sdc.sha256) and [publication provenance](../../provenance.json) identify the inputs and copies. `metrics.json` and power reports are copied without numerical edits; their original/published SHA-256 values are appended to provenance. The excerpts are an explicitly derived artifact. Third-party library/tool source and bulky physical databases are excluded.
