# Testbench walkthrough

The SystemVerilog environment drives the [APB top](../../rtl/apb_uart.v) through its 16 ports. The [public harness](../../public-tests/README.md) supplies 20 tests, the interface checker and coverage groups. The [team overlay](../../verification/questa/README.md) adds seven directed tests and ten baud-rate sweeps.

| Question | Where to look |
|---|---|
| What behavior is expected? | [90 requirements](requirements.md) |
| Which test exercises each scenario? | [Test plan](test-plan.md) |
| How does the simulation start? | [Top-level wiring](../../public-tests/tb/tb_top.sv) · [team dispatcher](../../verification/questa/overlay/tb/tests_pkg.sv) |
| Which protocol checks run continuously? | [Nine assertions](assertions.md) |
| What passed and what remains uncertain? | [Simulation results](simulation-results.md) · [coverage](../../reports/coverage/README.md) · [mutation tests](mutation-testing.md) |

## Trace a register read

1. Open [P1.2](../../public-tests/tb/tests/t_p1_2.sv) and find `ADDR_STAT`. After reset, TX is idle and the expected status is `0x00000001`.
2. Follow `rd_chk` and `rd` in the [test package](../../public-tests/tb/tests_pkg.sv). The [master](../../public-tests/tb/apb_master.sv) drives SETUP and ACCESS through the [APB interface](../../public-tests/tb/apb_if.sv).
3. The master checks the error response. The test compares the read data with the expected value. The [reporting package](../../public-tests/tb/tb_pkg.sv) counts checks and errors.
4. Compare the [P1.2 result](simulation-results.md) with the new run’s `sim.log`. Start debugging at the first reported error.

## Trace a serial frame

The [external transmitter](../../public-tests/tb/uart_ext_tx.sv) drives RX. The [scoreboard](../../public-tests/tb/scoreboard.sv) compares the expected byte and flags with the data read through APB. In the opposite direction, the [external receiver](../../public-tests/tb/uart_ext_rx.sv) decodes TX. The [register model](../../public-tests/tb/reg_model.sv) predicts readback and access errors.

[D-MATRIX](../../verification/questa/overlay/tb/tests/t_d_matrix.sv) exercises four data widths, three parity choices and two stop lengths at ten rates. Each format and rate pair has one TX case and three RX offsets (−2%, 0%, +2%), giving 240 TX and 720 RX cases. [D-BAUD](../../verification/questa/overlay/tb/tests/t_d_baud.sv) samples each offset after the receive check. [D-ERR](../../verification/questa/overlay/tb/tests/t_d_err.sv) samples RX and error interrupts.
