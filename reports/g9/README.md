# Physical checks · place3 wrapper

| Check | Result | Evidence |
|---|---|---|
| Routing DRC | 0 violations | [Flow metrics](../g7/metrics.json) |
| Magic DRC | 0 errors | [Magic log](magic.txt) |
| KLayout DRC | 0 items | [KLayout report database](klayout.lyrdb) |
| Netgen LVS | Unique circuit match | [LVS report](lvs.txt) |
| Antenna | 0 violating pins or nets | [Flow metrics](../g7/metrics.json) |

These results cover the [routed wrapper](../../physical-design/README.md) under the rules and settings used in the supplied run. Fabrication sign-off remains unconfirmed.
