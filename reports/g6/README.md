# G6 optimized pre-route wrapper

Approved V3, `tt_um_hust_apb_uart`, ideal 40 ns clock. Synthesis Yosys 0.70+240 / STA OpenSTA 2.7.0, proof EQY 0.54 / Yosys 0.52. Static analysis: seed not applicable. Three corners have **0 slew/cap/fanout** violations. SS setup **+19.8000 ns**; FF hold remains **−0.0207 ns**, hold TNS −0.0476 ns.

Read [six baseline/candidate measurements](sta-results.txt), [commands](commands.log), [input audit](input-audit.log), [actual SDC](../../public-tests/sta/tt_wrapper.sdc), candidate summaries [TT](candidate/sta/out/tt/summary.txt), [SS](candidate/sta/out/ss/summary.txt), [FF](candidate/sta/out/ff/summary.txt), [FF paths](hold-ff-paths.log), [proof configuration](eqy/proof.eqy), [EQY output](eqy/eqy.log) and [24-bit coverage](eqy/eqy-results.txt). Full candidate check/setup/hold reports are adjacent to each corner summary.

Source: `goi-rtl-v3/kiem-chung-dien-g6-g7/review-g6/run-02`. [Evidence index](../README.md) · [Design contract](../../SPEC.md). This pre-route hold measurement must not be replaced by the separate routed result.

### Three fast-corner hold violations

At FF, the three SPI synchronizer paths had pre-route slack of −20.7 ps (CS), −13.4 ps (SCLK) and −13.4 ps (MOSI). The reported total of −47.6 ps uses unrounded path values. Compare the [routed place3 paths](../g7/spi-hold.csv) separately.
