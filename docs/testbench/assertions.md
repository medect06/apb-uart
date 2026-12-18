# Interface assertions

The [checker](../../public-tests/tb/checker.sv) monitors six DUT properties and three bus-master properties through interface signals.

| Property | Section | Owner | Check |
|---|---|---|---|
| [ap_pready_const](../../public-tests/tb/checker.sv#L25) | 2 | DUT | PREADY stays high |
| [ap_pslverr_only_access](../../public-tests/tb/checker.sv#L28) | 5.2 | DUT | PSLVERR requires ACCESS |
| [ap_pslverr_zero_in_reset](../../public-tests/tb/checker.sv#L31) | 2 | DUT | PSLVERR is low in reset |
| [ap_prdata_known](../../public-tests/tb/checker.sv#L34) | 5.1 | DUT | PRDATA is known in ACCESS |
| [ap_reset_outputs](../../public-tests/tb/checker.sv#L37) | 2 | DUT | Outputs match reset defaults at release |
| [ap_rts_eq](../../public-tests/tb/checker.sv#L48) | 6.4, 6.5 | DUT | RTS agrees with STAT outside software reset |
| [ap_penable_after_psel](../../public-tests/tb/checker.sv#L53) | 5.1 | Master TB | PENABLE follows selection |
| [ap_stable_in_access](../../public-tests/tb/checker.sv#L56) | 5.1 | Master TB | APB controls and data remain stable |
| [ap_psel_hold](../../public-tests/tb/checker.sv#L60) | 5.1 | Master TB | PSEL remains asserted after SETUP |

[D-ERR](../../verification/questa/overlay/tb/tests/t_d_err.sv) checks IRQ at selected observation points. There is no dedicated assertion monitoring every cycle with IER cleared.
