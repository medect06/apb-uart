# ET4030 APB–UART · public instructor testbench

The ET4030 course staff supplied this SystemVerilog harness and its 20 public P tests. The accompanying testplan guide (`HD-testplan-testbench.html`, footer) credits **Nguyễn Đức Minh – SEEE – HUST & AI Assistant**. The guide does not identify individual authors of each source file. The project team developed the [separate boundary suite](../verification/boundary/).

This page replaces the original package instructions to cover the public subset only. All included HDL, test lists, build files and STA scripts retain their original bytes. See [source paths and SHA-256 values](../provenance.json). The encrypted H package, its file list and the hidden and combined suite lists remain outside this repository. The public [dispatcher](tb/tests_pkg.sv) includes [h_lib.sv](tb/tests/h_lib.sv) for shared helper tasks.

## Run from the repository root

Use Questa with SystemVerilog verification support, including covergroups. The default RTL path is `../rtl` relative to this directory.

```bash
make -C public-tests sim TEST=P1.1 SEED=1
make -C public-tests regress SUITE=public SEEDS=1
```

The regression prints the path to its summary CSV. Inspect each simulation log alongside the exit status. These commands exercise RTL. Gate-level runs additionally require a matching netlist and cell models. Post-route timing runs also require the corresponding SDF. See [G8 results](../reports/g8-opt02-20261215/README.md).

## Read one test

1. Start with [files.f](files.f) and [tb_top.sv](tb/tb_top.sv). Follow the selected test in [tests_pkg.sv](tb/tests_pkg.sv) to [P1.1](tb/tests/t_p1_1.sv) or [P7.1](tb/tests/t_p7_1.sv). All [20 IDs](suites/public.txt) have [source files](tb/tests/).
2. Trace the [APB master](tb/apb_master.sv), [register model](tb/reg_model.sv), [external transmitter](tb/uart_ext_tx.sv) and [external receiver](tb/uart_ext_rx.sv).
3. Inspect the [scoreboard](tb/scoreboard.sv), [assertions](tb/checker.sv), [coverage](tb/coverage.sv) and [result handling](tb/tb_pkg.sv). Compare them with the [archived public RTL results](../reports/simulation/rtl-public/README.md).
