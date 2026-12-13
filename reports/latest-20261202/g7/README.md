# G7 approved routed wrapper · dien03

V3, `tt_um_hust_apb_uart`, TT tile 1×1, 40 ns clock, LibreLane 3.0.14, OpenROAD dcf36133 / OpenSTA 2.7.0, Sky130A open_pdks 8afc8346. Static analysis: seed not applicable. The [nine-corner CSV](corners.csv) retains historical baseline columns alongside current values: current slew/cap/fanout all **0**, worst setup **+20.536856 ns**, hold **+0.109744 ns**, both TNS 0 at every corner.

Read [independent audit](audit.log), [SAT log](formal/sat.log) and [199-FF map](formal/state-map.tsv), [route DRC](route-drc.log), [Magic DRC](62-magic-drc/magic-drc.log), [matching LVS](66-netgen-lvs/reports/lvs.netgen.rpt), [antenna](46-openroad-checkantennas-1.log). Route/Magic/LVS/antenna checks are zero; SAT compares 24 output bits plus D/CLK/asynchronous controls of 199 FF between routed baseline and repaired netlists. This is not a timing-GLS proof.

Constraints: [actual exported SDC](37-openroad-resizertimingpostcts/tt_um_hust_apb_uart.sdc), [post-route STA configuration](55-openroad-stapostpnr/config.json), [effective SDC source hashes](effective-sdc.sha256), [PDK/template hashes](pdk-template-sdc.sha256), [final artifact identities](final-artifacts.sha256). **KLayout DRC disabled**; local checks are not complete sign-off or fabricated silicon.

Source: `goi-rtl-v3/kiem-chung-dien-g6-g7/review-g7/dien03`. [Latest stage map](../README.md) · [Design contract](../../../SPEC.md).

[PPA table and conditions](../../../docs/ppa.md) · [current area metrics and nine-corner power estimates](../../ppa/README.md), extracted 13 December from this existing `dien03` run. Nominal-RC TT total is 0.520666 mW; the unqualified final metric matches maximum-RC FF, 0.6124277 mW. Activity assumptions remain unrecorded.
