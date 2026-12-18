# Verification requirements

These 90 scenarios map the [V3 contract](../../SPEC.md) and course test plan to observable behavior. Group numbers below describe verification functions. The [G1–G9 milestones](../milestones.md) track project stages separately. The complete specification 1.2 was unavailable for clause-by-clause confirmation.

Select a group link for stimulus, tests and observation limits.

## G1

[Reset and registers tests](test-plan.md#g1)

| ID | Section | Expected behavior | Basis |
|---|---|---|---|
| R01 | 2 | Hold presetn low for five PCLK cycles → TX and RTS high, IRQ low | Course |
| R02 | 2 | Check reset response → PSLVERR low | Course |
| R03 | 2 | Observe reset and APB transfers → PREADY high throughout | Course assertion |
| R04 | 2 | Sample from cycle two after release → RTS low when ready | Course |
| R05 | 2 | Reset while TX is low → Abort transmission and return to idle | Boundary |
| R06 | 2 | Reset during an RX frame → Discard the partial byte | Boundary |
| R07 | 2 | Reset with IRQ asserted → Clear IRQ and IER | Boundary |
| R08 | 4 | Read TXDATA after reset at 0x000 → Return zero | Course |
| R09 | 4 | Read RXDATA after reset at 0x004 → Return zero | Course |
| R10 | 4 | Read CFG after reset at 0x008 → Return zero (5N1) | Course |
| R11 | 4 | Read CTRL after reset at 0x00C → Return zero | Course |
| R12 | 4.5 | Read STAT after reset at 0x010 → Return 0x01 without error | Test plan 1.2 |
| R13 | 4.3 | Read BAUD after reset at 0x014 → Return 0x900D | Course |
| R14 | 4 | Read IER after reset at 0x018 → Return zero | Course |
| R15 | 5.1 | Keep PSEL high between transfers → Separate SETUP for each transfer and correct reads | Boundary |
| R16 | 5.1 | Perform a valid read ACCESS → PRDATA has no X or Z bits | Course assertion |
| R17 | 5.1 | Sweep 16 strobes on TXDATA → Only lane 0 writes data | Team |
| R18 | 5.1 | Sweep 16 strobes on CFG → Only lane 0 changes bits 6:0 | Team |
| R19 | 5.1 | Sweep 16 strobes on valid BAUD values → Low bytes update independently, upper bits read zero | Team |
| R20 | 5.1 | Sweep 16 strobes on IER → Only lane 0 changes bits 2:0 | Team |
| R21 | 5.1 | Write valid RW fields with PSTRB=0 → No error or update | Course |
| R22 | 5.1 | Write all ones to RW registers → Reserved bits read zero | Course |
| R86 | 5.1 | Issue a strobed APB write → Hold selection, address, direction, data and strobes through ACCESS | Course assertion |
| R87 | 4 | Write CTRL=0xFFFFFEFE across 16 masks → CTRL reads zero, no TX or IRQ | Boundary |

## G2

[APB errors tests](test-plan.md#g2)

| ID | Section | Expected behavior | Basis |
|---|---|---|---|
| R23 | 5.2 | Monitor an error response → PSLVERR requires PSEL and PENABLE | Course assertion |
| R24 | 5.2 E1 | Access 0x01C or 0xFFF → Reject out-of-range addresses | Boundary |
| R25 | 5.2 E1 | Access 0x002 or 0x005 → Reject misaligned addresses | Boundary |
| R26 | 5.2 E2 | Write RXDATA while holding an errored byte, including zero strobes → Reject write and retain byte and flags | Team |
| R27 | 5.2 E2 | Write STAT with multiple strobes → Reject write and preserve status | Team |
| R28 | 5.2 E3 | Write TXDATA lane 0 while transmitting → Reject write and preserve data | Test plan 1.2 |
| R29 | 5.2 E3 | Issue START during TX → Reject command and emit only one frame | Course |
| R30 | 5.2 E3 | Request START during TX with lane 0 masked → No error | Course |
| R31 | 5.2 E3 | Write TXDATA during TX with lane 0 masked → No error or update | Team |
| R32 | 5.2 E4 | Write CFG lane 0 while transmitting at 9600 baud → Reject write and preserve configuration and frame | Team |
| R33 | 5.2 E4 | Write BAUD lane 0 or 1 during TX → Reject write and preserve divider and frame | Team |
| R34 | 5.2 E4 | Write CFG lane 0 while receiving 0xC3 → Reject write, preserve CFG and receive 0xC3 | Team |
| R35 | 5.2 E4 | Write a selected BAUD lane during RX → Reject write and preserve divider | Team |
| R36 | 5.2 E4 | Write CFG with mask E or BAUD with mask C during TX → No error or update | Team |
| R37 | 5.2 E3 | Write TXDATA while only RX is busy → Accept write | Team |
| R38 | 5.2 E5 | Write BAUD=0x0000 or 0xF000 → Reject zero integer divisor and keep old value | Course |
| R39 | 5.2 E5 | Clear low BAUD byte from 0x900D → Reject merged divisor and keep 0x900D | Course |
| R40 | 5.2 E5 | Clear low BAUD byte from 0x0100 → Accept and retain 0x0100 | Course |

## G3

[Transmission tests](test-plan.md#g3)

| ID | Section | Expected behavior | Basis |
|---|---|---|---|
| R41 | 6.1 | Write TXDATA without START → TX stays idle | Boundary |
| R42 | 6.1 | Send 0x55 with 5–8 data bits → Correct width, LSB first | Test plan 1.2 |
| R43 | 6.1 | Send 0x41 and 0x80 in six-bit mode → Data and parity use only low six bits | Team |
| R44 | 6.1 | Send 0x00, 0xFF and 0x96 with N/O/E → Match parity presence and value | Boundary |
| R45 | 6.3 | Send with one or two stop bits → No early tx_done | Course |
| R46 | 4.3 | Sweep 24 formats at seven required rates → TX baud error ≤1% with checker clock quantization | Test plan 1.2 |
| R47 | 4.3 | Transmit at 230400, 460800 and 921600 baud → 24 valid formats per rate | Extended rate |
| R48 | 4.3 | Try 0x0001, 0xF001, 0xB00D, 0x0FFF and 0xFFFF → Bit period matches 16 × integer + fraction in PCLK cycles | Boundary |
| R49 | 6.3 | Start with cts_n high → Wait with TX idle and tx_done low | Course |
| R50 | 6.3 | Lower cts_n while a start is pending → Send the requested frame | Course |
| R51 | 6.3 | Raise cts_n mid-frame → Complete the frame | Course |
| R52 | 6.1 | Set CFG=0x23 and request START → No transmission, STAT=0x11 | Boundary |
| R88 | 4.3 | Write BAUD=0x800D between two 8N1 frames → Bit period changes from 217 to 216 PCLK cycles | Boundary |

## G4

[Reception tests](test-plan.md#g4)

| ID | Section | Expected behavior | Basis |
|---|---|---|---|
| R53 | 6.2 | Receive 24 formats at seven rates with zero offset → Correct masked byte without errors | Test plan 1.2 |
| R54 | 6.2 | Repeat with sender 2% slow → Correct byte without errors | Test plan 1.2 |
| R55 | 6.2 | Repeat with sender 2% fast → Correct byte without errors | Test plan 1.2 |
| R56 | 6.2 | Receive 24 formats at three extra rates and three offsets → 216 correct combinations | Extended rate |
| R57 | 6.2 | Pulse RX low for 0.30 bit while idle → Neither rx_done nor rx_busy at the sample | Course |
| R58 | 6.2 | Pulse RX low for 0.39 bit while idle → No frame | Test plan 1.2 |
| R59 | 6.2 | Invert odd and even parity → Store byte with parity_err | Course |
| R60 | 6.2 | Drive first stop bit low → Set frame_err | Course |
| R61 | 6.2 | Drive second stop bit low in 8E2 → Set frame_err | Team |
| R62 | 6.2 | Corrupt parity and stop together → Keep both error flags and byte | Team |
| R63 | 6.2 | Set CFG=0x43 and send 0x96 → STAT=0x21, RTS high | Boundary |
| R64 | 6.2 | Re-enable RX with CFG=3 and send 0x69 → Ready, byte received correctly | Boundary |
| R65 | 6.2 | Sweep 8N1 and 8N2 edge phases → Compare rx_done with the final stop window, exact bound open | Boundary |
| R89 | 6.2 | Send 0x35 then its complement in 8E2, reading the first byte promptly → Both bytes in order without overrun | Boundary |

## G5

[Overrun and RTS tests](test-plan.md#g5)

| ID | Section | Expected behavior | Basis |
|---|---|---|---|
| R66 | 6.2 | Receive two frames without a read → Keep first byte and set overrun | Course |
| R67 | 6.2 | Receive parity error A then stop error B before reading → Keep A flags and overrun, discard B flags | Team |
| R68 | 4.5 | Read RXDATA then STAT → Clear rx_done and all receive error flags | Course |
| R69 | 6.4 | Enable RX with no stored byte → RTS low | Test plan 1.2 |
| R70 | 6.4 | Leave a byte unread → RTS high | Test plan 1.2 |
| R71 | 6.4 | Read RXDATA with RX enabled → RTS returns low | Course |
| R72 | 6.2 | Shift RXDATA read ACCESS across six receive offsets → Record priority when read and receive overlap | Boundary |

## G6

[Interrupts and software reset tests](test-plan.md#g6)

| ID | Section | Expected behavior | Basis |
|---|---|---|---|
| R73 | 7 | Enable IER bit 0 when TX completes → IRQ follows tx_done | Course |
| R74 | 7 | Enable IER bit 1 and receive a byte → Assert IRQ then clear after read | Team |
| R75 | 7 | Enable only error IRQ and corrupt parity → Assert IRQ then clear after read | Team |
| R76 | 7 | Enable only error IRQ and corrupt stop → Assert IRQ then clear after read | Team |
| R77 | 7 | Enable only error IRQ and cause overrun → Assert IRQ then clear after read | Team |
| R78 | 7 | Sweep five sources and eight IER masks → IRQ equals the OR of enabled events | Boundary |
| R79 | 7 | Compare IRQ with flags observed in STAT → Evaluate two-cycle limit with polling uncertainty | Boundary |
| R80 | 6.5 | Change settings then write CTRL bit 8 on lane 1 → Restore defaults and check access from cycle three | Course |
| R81 | 6.5 | Write CTRL=0x101 while idle → Reset takes priority, no TX, STAT=1 | Team |
| R82 | 6.5 | Write CTRL=0x101 during TX of 0x55 → Abort, return to idle and permit retransmission | Team |
| R83 | 6.5 | Reset while receiving 0xFF then send 0x5A → Discard partial frame and receive next byte | Team |

## G7

[Full duplex tests](test-plan.md#g7)

| ID | Section | Expected behavior | Basis |
|---|---|---|---|
| R84 | 1,6 | Exchange 100 bytes each way in 8N1 at 115200 baud → Match both streams | Course |
| R85 | 1,6 | Exchange 1,000 bytes each way in 8N1 at 115200 baud → Match both streams in order | Test plan 1.2 |
| R90 | 1,6 | Exchange 32 bytes each way at three RX start phases → No loss or reordering | Boundary |
