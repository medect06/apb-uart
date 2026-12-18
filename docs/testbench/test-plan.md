# Test plan · E4

The plan links 90 [requirements](requirements.md) to their test sources. Of these, 55 use Questa only, 18 use Icarus only and 17 use both. A source link indicates a related test. See [measurement limits](simulation-results.md#measurement-limits) for R65, R72 and R79.

D-MATRIX-0 through 6 exercise the seven required rates. Cases 7 through 9 cover the extended rates. For boundary cases, pair the linked task with the [dispatcher](../../verification/boundary/core.sv) and its [variant definitions](../../verification/boundary/run.py).

## G1

Reset and registers

| ID | Stimulus | Acceptance check | Test source | Simulator |
|---|---|---|---|---|
| [R01](requirements.md#g1) | Hold presetn low for five PCLK cycles | TX and RTS high, IRQ low | [P1.1](../../public-tests/tb/tests/t_p1_1.sv) | Questa |
| [R02](requirements.md#g1) | Check reset response | PSLVERR low | [P1.1](../../public-tests/tb/tests/t_p1_1.sv) | Questa |
| [R03](requirements.md#g1) | Observe reset and APB transfers | PREADY high throughout | [P1.1](../../public-tests/tb/tests/t_p1_1.sv) | Questa |
| [R04](requirements.md#g1) | Sample from cycle two after release | RTS low when ready | [P1.1](../../public-tests/tb/tests/t_p1_1.sv) | Questa |
| [R05](requirements.md#g1) | Reset while TX is low | Abort transmission and return to idle | [B1.01](../../verification/boundary/apb_cases.svh) | Icarus |
| [R06](requirements.md#g1) | Reset during an RX frame | Discard the partial byte | [B1.01](../../verification/boundary/apb_cases.svh) | Icarus |
| [R07](requirements.md#g1) | Reset with IRQ asserted | Clear IRQ and IER | [B1.01](../../verification/boundary/apb_cases.svh) | Icarus |
| [R08](requirements.md#g1) | Read TXDATA after reset at 0x000 | Return zero | [P1.2](../../public-tests/tb/tests/t_p1_2.sv) | Questa |
| [R09](requirements.md#g1) | Read RXDATA after reset at 0x004 | Return zero | [P1.2](../../public-tests/tb/tests/t_p1_2.sv) | Questa |
| [R10](requirements.md#g1) | Read CFG after reset at 0x008 | Return zero (5N1) | [P1.2](../../public-tests/tb/tests/t_p1_2.sv) | Questa |
| [R11](requirements.md#g1) | Read CTRL after reset at 0x00C | Return zero | [P1.2](../../public-tests/tb/tests/t_p1_2.sv) | Questa |
| [R12](requirements.md#g1) | Read STAT after reset at 0x010 | Return 0x01 without error | [P1.2](../../public-tests/tb/tests/t_p1_2.sv) | Questa |
| [R13](requirements.md#g1) | Read BAUD after reset at 0x014 | Return 0x900D | [P1.2](../../public-tests/tb/tests/t_p1_2.sv) | Questa |
| [R14](requirements.md#g1) | Read IER after reset at 0x018 | Return zero | [P1.2](../../public-tests/tb/tests/t_p1_2.sv) | Questa |
| [R15](requirements.md#g1) | Keep PSEL high between transfers | Separate SETUP for each transfer and correct reads | [B1.03](../../verification/boundary/apb_cases.svh) | Icarus |
| [R16](requirements.md#g1) | Perform a valid read ACCESS | PRDATA has no X or Z bits | [P1.2](../../public-tests/tb/tests/t_p1_2.sv) | Questa |
| [R17](requirements.md#g1) | Sweep 16 strobes on TXDATA | Only lane 0 writes data | [D-LANE](../../verification/questa/overlay/tb/tests/t_d_lane.sv) · [B1.02](../../verification/boundary/apb_cases.svh) | Questa + Icarus |
| [R18](requirements.md#g1) | Sweep 16 strobes on CFG | Only lane 0 changes bits 6:0 | [D-LANE](../../verification/questa/overlay/tb/tests/t_d_lane.sv) · [B1.02](../../verification/boundary/apb_cases.svh) | Questa + Icarus |
| [R19](requirements.md#g1) | Sweep 16 strobes on valid BAUD values | Low bytes update independently, upper bits read zero | [D-LANE](../../verification/questa/overlay/tb/tests/t_d_lane.sv) · [P1.3](../../public-tests/tb/tests/t_p1_3.sv) | Questa |
| [R20](requirements.md#g1) | Sweep 16 strobes on IER | Only lane 0 changes bits 2:0 | [D-LANE](../../verification/questa/overlay/tb/tests/t_d_lane.sv) · [P1.3](../../public-tests/tb/tests/t_p1_3.sv) | Questa |
| [R21](requirements.md#g1) | Write valid RW fields with PSTRB=0 | No error or update | [P1.3](../../public-tests/tb/tests/t_p1_3.sv) | Questa |
| [R22](requirements.md#g1) | Write all ones to RW registers | Reserved bits read zero | [P1.3](../../public-tests/tb/tests/t_p1_3.sv) · [D-LANE](../../verification/questa/overlay/tb/tests/t_d_lane.sv) | Questa |
| [R86](requirements.md#g1) | Issue a strobed APB write | Hold selection, address, direction, data and strobes through ACCESS | [P1.3](../../public-tests/tb/tests/t_p1_3.sv) | Questa |
| [R87](requirements.md#g1) | Write CTRL=0xFFFFFEFE across 16 masks | CTRL reads zero, no TX or IRQ | [B1.02](../../verification/boundary/apb_cases.svh) | Icarus |

## G2

APB errors

| ID | Stimulus | Acceptance check | Test source | Simulator |
|---|---|---|---|---|
| [R23](requirements.md#g2) | Monitor an error response | PSLVERR requires PSEL and PENABLE | [P2.1](../../public-tests/tb/tests/t_p2_1.sv) | Questa |
| [R24](requirements.md#g2) | Access 0x01C or 0xFFF | Reject out-of-range addresses | [B2.01](../../verification/boundary/apb_cases.svh) · [P2.1](../../public-tests/tb/tests/t_p2_1.sv) | Questa + Icarus |
| [R25](requirements.md#g2) | Access 0x002 or 0x005 | Reject misaligned addresses | [B2.01](../../verification/boundary/apb_cases.svh) · [P2.1](../../public-tests/tb/tests/t_p2_1.sv) | Questa + Icarus |
| [R26](requirements.md#g2) | Write RXDATA while holding an errored byte, including zero strobes | Reject write and retain byte and flags | [D-E2](../../verification/questa/overlay/tb/tests/t_d_e2.sv) · [B2.02](../../verification/boundary/apb_cases.svh) | Questa + Icarus |
| [R27](requirements.md#g2) | Write STAT with multiple strobes | Reject write and preserve status | [D-E2](../../verification/questa/overlay/tb/tests/t_d_e2.sv) · [B2.02](../../verification/boundary/apb_cases.svh) | Questa + Icarus |
| [R28](requirements.md#g2) | Write TXDATA lane 0 while transmitting | Reject write and preserve data | [P2.2](../../public-tests/tb/tests/t_p2_2.sv) | Questa |
| [R29](requirements.md#g2) | Issue START during TX | Reject command and emit only one frame | [P2.2](../../public-tests/tb/tests/t_p2_2.sv) | Questa |
| [R30](requirements.md#g2) | Request START during TX with lane 0 masked | No error | [P2.2](../../public-tests/tb/tests/t_p2_2.sv) | Questa |
| [R31](requirements.md#g2) | Write TXDATA during TX with lane 0 masked | No error or update | [D-LANE](../../verification/questa/overlay/tb/tests/t_d_lane.sv) · [B2.03](../../verification/boundary/apb_cases.svh) | Questa + Icarus |
| [R32](requirements.md#g2) | Write CFG lane 0 while transmitting at 9600 baud | Reject write and preserve configuration and frame | [D-E4](../../verification/questa/overlay/tb/tests/t_d_e4.sv) | Questa |
| [R33](requirements.md#g2) | Write BAUD lane 0 or 1 during TX | Reject write and preserve divider and frame | [D-E4](../../verification/questa/overlay/tb/tests/t_d_e4.sv) | Questa |
| [R34](requirements.md#g2) | Write CFG lane 0 while receiving 0xC3 | Reject write, preserve CFG and receive 0xC3 | [D-E4](../../verification/questa/overlay/tb/tests/t_d_e4.sv) | Questa |
| [R35](requirements.md#g2) | Write a selected BAUD lane during RX | Reject write and preserve divider | [D-E4](../../verification/questa/overlay/tb/tests/t_d_e4.sv) | Questa |
| [R36](requirements.md#g2) | Write CFG with mask E or BAUD with mask C during TX | No error or update | [D-E4](../../verification/questa/overlay/tb/tests/t_d_e4.sv) | Questa |
| [R37](requirements.md#g2) | Write TXDATA while only RX is busy | Accept write | [D-E4](../../verification/questa/overlay/tb/tests/t_d_e4.sv) | Questa |
| [R38](requirements.md#g2) | Write BAUD=0x0000 or 0xF000 | Reject zero integer divisor and keep old value | [P2.3](../../public-tests/tb/tests/t_p2_3.sv) | Questa |
| [R39](requirements.md#g2) | Clear low BAUD byte from 0x900D | Reject merged divisor and keep 0x900D | [P2.3](../../public-tests/tb/tests/t_p2_3.sv) | Questa |
| [R40](requirements.md#g2) | Clear low BAUD byte from 0x0100 | Accept and retain 0x0100 | [P2.3](../../public-tests/tb/tests/t_p2_3.sv) | Questa |

## G3

Transmission

| ID | Stimulus | Acceptance check | Test source | Simulator |
|---|---|---|---|---|
| [R41](requirements.md#g3) | Write TXDATA without START | TX stays idle | [B3.05](../../verification/boundary/uart_cases.svh) | Icarus |
| [R42](requirements.md#g3) | Send 0x55 with 5–8 data bits | Correct width, LSB first | [D-MATRIX-0…6](../../verification/questa/overlay/tb/tests/t_d_matrix.sv) · [B3.01](../../verification/boundary/uart_cases.svh) · [P3.1](../../public-tests/tb/tests/t_p3_1.sv) | Questa + Icarus |
| [R43](requirements.md#g3) | Send 0x41 and 0x80 in six-bit mode | Data and parity use only low six bits | [D-6BIT](../../verification/questa/overlay/tb/tests/t_d_6bit.sv) | Questa |
| [R44](requirements.md#g3) | Send 0x00, 0xFF and 0x96 with N/O/E | Match parity presence and value | [B3.02](../../verification/boundary/uart_cases.svh) | Icarus |
| [R45](requirements.md#g3) | Send with one or two stop bits | No early tx_done | [P3.2](../../public-tests/tb/tests/t_p3_2.sv) · [B3.06](../../verification/boundary/uart_cases.svh) | Questa + Icarus |
| [R46](requirements.md#g3) | Sweep 24 formats at seven required rates | TX baud error ≤1% with checker clock quantization | [D-MATRIX-0…6](../../verification/questa/overlay/tb/tests/t_d_matrix.sv) · [D-BAUD](../../verification/questa/overlay/tb/tests/t_d_baud.sv) | Questa |
| [R47](requirements.md#g3) | Transmit at 230400, 460800 and 921600 baud | 24 valid formats per rate | [D-MATRIX-7…9](../../verification/questa/overlay/tb/tests/t_d_matrix.sv) | Questa |
| [R48](requirements.md#g3) | Try 0x0001, 0xF001, 0xB00D, 0x0FFF and 0xFFFF | Bit period matches 16 × integer + fraction in PCLK cycles | [B3.03](../../verification/boundary/uart_cases.svh) | Icarus |
| [R49](requirements.md#g3) | Start with cts_n high | Wait with TX idle and tx_done low | [P3.3](../../public-tests/tb/tests/t_p3_3.sv) | Questa |
| [R50](requirements.md#g3) | Lower cts_n while a start is pending | Send the requested frame | [P3.3](../../public-tests/tb/tests/t_p3_3.sv) | Questa |
| [R51](requirements.md#g3) | Raise cts_n mid-frame | Complete the frame | [P3.3](../../public-tests/tb/tests/t_p3_3.sv) | Questa |
| [R52](requirements.md#g3) | Set CFG=0x23 and request START | No transmission, STAT=0x11 | [B3.05](../../verification/boundary/uart_cases.svh) | Icarus |
| [R88](requirements.md#g3) | Write BAUD=0x800D between two 8N1 frames | Bit period changes from 217 to 216 PCLK cycles | [B3.04](../../verification/boundary/uart_cases.svh) | Icarus |

## G4

Reception

| ID | Stimulus | Acceptance check | Test source | Simulator |
|---|---|---|---|---|
| [R53](requirements.md#g4) | Receive 24 formats at seven rates with zero offset | Correct masked byte without errors | [D-MATRIX-0…6](../../verification/questa/overlay/tb/tests/t_d_matrix.sv) · [B4.01](../../verification/boundary/uart_cases.svh) · [P4.1](../../public-tests/tb/tests/t_p4_1.sv) | Questa + Icarus |
| [R54](requirements.md#g4) | Repeat with sender 2% slow | Correct byte without errors | [D-MATRIX-0…6](../../verification/questa/overlay/tb/tests/t_d_matrix.sv) · [B4.01](../../verification/boundary/uart_cases.svh) | Questa + Icarus |
| [R55](requirements.md#g4) | Repeat with sender 2% fast | Correct byte without errors | [D-MATRIX-0…6](../../verification/questa/overlay/tb/tests/t_d_matrix.sv) · [B4.01](../../verification/boundary/uart_cases.svh) | Questa + Icarus |
| [R56](requirements.md#g4) | Receive 24 formats at three extra rates and three offsets | 216 correct combinations | [D-MATRIX-7…9](../../verification/questa/overlay/tb/tests/t_d_matrix.sv) | Questa |
| [R57](requirements.md#g4) | Pulse RX low for 0.30 bit while idle | Neither rx_done nor rx_busy at the sample | [P4.2](../../public-tests/tb/tests/t_p4_2.sv) | Questa |
| [R58](requirements.md#g4) | Pulse RX low for 0.39 bit while idle | No frame | [P4.2](../../public-tests/tb/tests/t_p4_2.sv) · [B4.02](../../verification/boundary/uart_cases.svh) | Questa + Icarus |
| [R59](requirements.md#g4) | Invert odd and even parity | Store byte with parity_err | [P4.3](../../public-tests/tb/tests/t_p4_3.sv) | Questa |
| [R60](requirements.md#g4) | Drive first stop bit low | Set frame_err | [P4.4](../../public-tests/tb/tests/t_p4_4.sv) · [D-ERR](../../verification/questa/overlay/tb/tests/t_d_err.sv) | Questa |
| [R61](requirements.md#g4) | Drive second stop bit low in 8E2 | Set frame_err | [D-ERR](../../verification/questa/overlay/tb/tests/t_d_err.sv) · [B4.03](../../verification/boundary/uart_cases.svh) | Questa + Icarus |
| [R62](requirements.md#g4) | Corrupt parity and stop together | Keep both error flags and byte | [D-ERR](../../verification/questa/overlay/tb/tests/t_d_err.sv) | Questa |
| [R63](requirements.md#g4) | Set CFG=0x43 and send 0x96 | STAT=0x21, RTS high | [B4.05](../../verification/boundary/uart_cases.svh) | Icarus |
| [R64](requirements.md#g4) | Re-enable RX with CFG=3 and send 0x69 | Ready, byte received correctly | [B4.05](../../verification/boundary/uart_cases.svh) | Icarus |
| [R65](requirements.md#g4) | Sweep 8N1 and 8N2 edge phases | Compare rx_done with the final stop window, exact bound open **Limited** | [B4.06](../../verification/boundary/uart_cases.svh) | Icarus |
| [R89](requirements.md#g4) | Send 0x35 then its complement in 8E2, reading the first byte promptly | Both bytes in order without overrun | [B4.04](../../verification/boundary/uart_cases.svh) | Icarus |

## G5

Overrun and RTS

| ID | Stimulus | Acceptance check | Test source | Simulator |
|---|---|---|---|---|
| [R66](requirements.md#g5) | Receive two frames without a read | Keep first byte and set overrun | [P5.1](../../public-tests/tb/tests/t_p5_1.sv) | Questa |
| [R67](requirements.md#g5) | Receive parity error A then stop error B before reading | Keep A flags and overrun, discard B flags | [D-ERR](../../verification/questa/overlay/tb/tests/t_d_err.sv) · [B5.01](../../verification/boundary/uart_cases.svh) | Questa + Icarus |
| [R68](requirements.md#g5) | Read RXDATA then STAT | Clear rx_done and all receive error flags | [P4.5](../../public-tests/tb/tests/t_p4_5.sv) | Questa |
| [R69](requirements.md#g5) | Enable RX with no stored byte | RTS low | [P5.2](../../public-tests/tb/tests/t_p5_2.sv) | Questa |
| [R70](requirements.md#g5) | Leave a byte unread | RTS high | [P5.2](../../public-tests/tb/tests/t_p5_2.sv) | Questa |
| [R71](requirements.md#g5) | Read RXDATA with RX enabled | RTS returns low | [P5.2](../../public-tests/tb/tests/t_p5_2.sv) | Questa |
| [R72](requirements.md#g5) | Shift RXDATA read ACCESS across six receive offsets | Record priority when read and receive overlap **Diagnostic** | [B5.02](../../verification/boundary/uart_cases.svh) | Icarus |

## G6

Interrupts and software reset

| ID | Stimulus | Acceptance check | Test source | Simulator |
|---|---|---|---|---|
| [R73](requirements.md#g6) | Enable IER bit 0 when TX completes | IRQ follows tx_done | [P6.1](../../public-tests/tb/tests/t_p6_1.sv) | Questa |
| [R74](requirements.md#g6) | Enable IER bit 1 and receive a byte | Assert IRQ then clear after read | [D-ERR](../../verification/questa/overlay/tb/tests/t_d_err.sv) · [B6.01](../../verification/boundary/uart_cases.svh) | Questa + Icarus |
| [R75](requirements.md#g6) | Enable only error IRQ and corrupt parity | Assert IRQ then clear after read | [D-ERR](../../verification/questa/overlay/tb/tests/t_d_err.sv) | Questa |
| [R76](requirements.md#g6) | Enable only error IRQ and corrupt stop | Assert IRQ then clear after read | [D-ERR](../../verification/questa/overlay/tb/tests/t_d_err.sv) | Questa |
| [R77](requirements.md#g6) | Enable only error IRQ and cause overrun | Assert IRQ then clear after read | [D-ERR](../../verification/questa/overlay/tb/tests/t_d_err.sv) | Questa |
| [R78](requirements.md#g6) | Sweep five sources and eight IER masks | IRQ equals the OR of enabled events | [B6.01](../../verification/boundary/uart_cases.svh) | Icarus |
| [R79](requirements.md#g6) | Compare IRQ with flags observed in STAT | Evaluate two-cycle limit with polling uncertainty **Limited** | [B6.01](../../verification/boundary/uart_cases.svh) · [D-ERR](../../verification/questa/overlay/tb/tests/t_d_err.sv) | Questa + Icarus |
| [R80](requirements.md#g6) | Change settings then write CTRL bit 8 on lane 1 | Restore defaults and check access from cycle three | [P6.2](../../public-tests/tb/tests/t_p6_2.sv) | Questa |
| [R81](requirements.md#g6) | Write CTRL=0x101 while idle | Reset takes priority, no TX, STAT=1 | [D-RST](../../verification/questa/overlay/tb/tests/t_d_rst.sv) | Questa |
| [R82](requirements.md#g6) | Write CTRL=0x101 during TX of 0x55 | Abort, return to idle and permit retransmission | [D-RST](../../verification/questa/overlay/tb/tests/t_d_rst.sv) · [P3.4](../../public-tests/tb/tests/t_p3_4.sv) | Questa |
| [R83](requirements.md#g6) | Reset while receiving 0xFF then send 0x5A | Discard partial frame and receive next byte | [D-RST](../../verification/questa/overlay/tb/tests/t_d_rst.sv) | Questa |

## G7

Full duplex

| ID | Stimulus | Acceptance check | Test source | Simulator |
|---|---|---|---|---|
| [R84](requirements.md#g7) | Exchange 100 bytes each way in 8N1 at 115200 baud | Match both streams | [P7.1](../../public-tests/tb/tests/t_p7_1.sv) | Questa |
| [R85](requirements.md#g7) | Exchange 1,000 bytes each way in 8N1 at 115200 baud | Match both streams in order | [B7.01](../../verification/boundary/uart_cases.svh) | Icarus |
| [R90](requirements.md#g7) | Exchange 32 bytes each way at three RX start phases | No loss or reordering | [B7.02](../../verification/boundary/uart_cases.svh) | Icarus |
