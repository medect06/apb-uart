# Changelog

## 2026-12-17 · Verification documentation

Published the Vietnamese testbench walkthrough and a 90-scenario test plan. Renamed the Questa suite lists and summary files to team-base and team-bonus. The test IDs, RTL and coverage model are unchanged.

## 2026-12-17 · Team functional coverage

Added checked UART format and baud combinations, RX offsets and IRQ sampling. The 37-test Questa regression hit 367/367 modeled bins. RTL and public tests are unchanged.

## 17 December 2026

Added the [G7 wrapper layout and timing views](physical-design/README.md) with checksums and KLayout readback instructions. RTL and reported results are unchanged.

## 15 December 2026

Added the opt02 APB core local reference: public P seed 1, 60/60 across FF/TT/SS, plus nine-corner physical summary. Lab acceptance and full signoff remain pending; previous slew03 results are historical.

## 2026-12-02 · contract, navigation and current evidence

Added the public V3 SPEC and reading paths from requirements through exact RTL/TB files to logs. Preserved the 1 December baseline and added approved 2 December G6/G7 electrical-repair evidence plus all 60 then-latest APB slew03 GLS cases. G8 remains open (TT20/SS20/FF11); wrapper supplemental sampling-window results have separate scope. No RTL, TB or runner behavior changed. `make check` validates 689 copied artifacts, baseline results and latest failure classifications; 10 RTL and six TB/include files retain their bytes.

## Portfolio snapshot — 2026-12-02

- Package the exact ten approved V3 RTL sources, with per-file SHA-256 identity.
- Include unchanged V3 core/SPI boundary testbench files and a portable Python runner. Remove dependence on the unpublished teacher-derived optional SI-08 helper; retain all 1,234 default core/SPI variants.
- Add Make targets and GitHub Actions configuration for evidence checks and Icarus seeds 1/7; hosted CI execution is not yet demonstrated.
- Organize actual historical simulation logs by RTL-public, netlist-public and team runs, with CSVs and status/exit-code triplets.
- Preserve genuine coverage, EQY and routed timing reports, with explicit path sanitization and compressed large timing files.
- Explain architecture, registers, pinout, decisions, physical results and unfinished sign-off. Include the actual layout render.

## Approved source baseline — 2026-12-01

V3 consists of V2 plus the approved R5/SI-08 receiver correction and S2 reset-path correction; its packaged internal testbench includes T2. This portfolio does not modify the RTL and does not include later electrical-repair candidates.
