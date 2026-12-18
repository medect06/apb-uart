# Mutation testing

Each directed Icarus case ran against V3 and a copy with one RTL edit. All ten edits were detected. The first failing check identifies a symptom. For example, a divider fault in m08 surfaced at the stop bit.

| ID | Injected fault | Test | Variant | Original | Mutant | First failed check |
|---|---|---|---|---|---|---|
| m01 | Allow STAT write | [B2.02](../../verification/boundary/apb_cases.svh) | stat-mf | PASS | FAIL | APB_ERROR |
| m02 | Ignore RX busy | [B2.04](../../verification/boundary/apb_cases.svh) | rx-mf-cfg-first | PASS | FAIL | APB_ERROR |
| m03 | Change CFG byte lane | [B1.02](../../verification/boundary/apb_cases.svh) | cfg-m1 | PASS | FAIL | REG_VALUE |
| m04 | Change reset byte lane | [B6.02](../../verification/boundary/apb_cases.svh) | idle-m2 | PASS | FAIL | SOFT_RESET_EDGE1 |
| m05 | Send seven bits in six-bit mode | [B3.02](../../verification/boundary/uart_cases.svh) | 6E1-115200-96 | PASS | FAIL | TX_PARITY |
| m06 | Retain rx_done after read | [B4.01](../../verification/boundary/uart_cases.svh) | 8N1-115200-d+0 | PASS | FAIL | REG_VALUE |
| m07 | Suppress parity IRQ | [B6.01](../../verification/boundary/uart_cases.svh) | parity-ier4 | PASS | FAIL | IRQ_STAT_LEVEL |
| m08 | Extend divider period | [B3.01](../../verification/boundary/uart_cases.svh) | 8N1-115200 | PASS | FAIL | TX_STOP |
| m09 | Ignore reset during TX | [B6.02](../../verification/boundary/apb_cases.svh) | tx-low-mf | PASS | FAIL | SOFT_RESET_EDGE1 |
| m10 | Invert TX parity | [B3.02](../../verification/boundary/uart_cases.svh) | 8E1-115200-96 | PASS | FAIL | TX_PARITY |

The full 37-test suite has yet to run on each mutant. The five [portable controls](../../verification/boundary/run.py) run separately via `make controls`. These local experiments do not determine the course D2 score.
