# Historical Latest evidence · 2 December 2026

The ten RTL V3 files remain unchanged. The user approved the wrapper G6/G7 electrical-repair diffs and APB `eco01 → slew03` diff on 2 December. These are distinct mapped stages and tops. [Contract](../../SPEC.md) · [Current milestones](../../docs/milestones.md).

| Stage / top | Current bounded result | Evidence |
|---|---|---|
| G6 pre-route optimized wrapper | 0 slew/cap/fanout across 3 corners; SS setup +19.8000 ns; FF hold −0.0207 ns; EQY 24/24 output bits PASS | [G6 index](g6/README.md) |
| G7 routed wrapper `dien03` | 0 slew/cap/fanout across 9 corners; worst setup +20.536856 ns / hold +0.109744 ns; SAT compares 24 outputs and 199 FF; route/Magic DRC, LVS, antenna 0 | [G7 index](g7/README.md) |
| G8 routed APB core `slew03` | Local Questa public suite, seed 1, timing checks ON: TT 20/20, SS 20/20, FF 11/20; **not passed** | [G8 cases and classification](g8/README.md) |

KLayout DRC is disabled, TT physical CI and complete report remain pending. Portable CI seeds 1/7 passing is a separate flow. Official lab GLS acceptance remains pending. Historical 1 December baseline logs in `reports/timing` remain unchanged; electrical/timing improvements must be read with the 2 December stage labels.

Source paths, SHA-256 before/after path sanitization and replacement counts are in [provenance.json](../../provenance.json). Only local absolute paths are redacted. `.gz` logs preserve all textual results after that same sanitization; decompress with `gzip -dc FILE.gz`. Original `.sha256` files identify original source artifacts and are not checksums of sanitized published copies; use `make check` for publication hashes. The [public course harness](../../public-tests/README.md) is available separately. Cell models, PDKs and layout databases are excluded.

For the newer opt02 local reference see [15 December evidence](../g8-opt02-20261215/README.md).
