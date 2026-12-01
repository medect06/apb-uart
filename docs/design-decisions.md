# Design decisions and lessons

## One core, two integration tops

The direct APB top preserves the assignment interface, while the Tiny Tapeout wrapper exposes SPI and diagnostic pins. `apb_uart_core` avoids maintaining two divergent UART implementations. The APB decoder is named `uart_apb_decode`; the teacher testbench has its own `apb_if`, so using a distinct RTL module name prevents a namespace collision.

## A tick enable instead of a derived clock

The fractional generator distributes extra clock cycles over tick intervals. All UART state stays in the system clock domain, simplifying timing and synchronous control. At extreme divisors, comparison against the interval length minus one avoids overflow when a 12-bit maximum divisor receives a fractional carry. The mean serial bit length is `16*div_int + div_frac` system clocks.

## Byte-lane validation and event priority

Writes are accepted according to the selected lane, rather than any nonzero strobe. BAUD validation checks the merged register value. Invalid writes do not update state. For receive data, hardware events take priority over a simultaneous software flag clear so that reading the old byte can retain the arriving byte. An occupied receive slot otherwise preserves the old byte and sets overrun.

These choices deserve targeted tests: an ordinary 32-bit write can pass while a single-byte write remains wrong, and ordinary reads do not exercise the read/receive collision boundary.

## V3 receive timing (R5 / SI-08) and test alignment (T2)

V3 includes an approved receiver timing correction and aligns the internal stop-sample test window with the accepted helper sequence. The packaged `uart_cases.svh` includes this T2 window; using an older workspace copy produces six timing failures even when the RTL is V3. Provenance must identify both RTL and testbench versions.

The full optional teacher-helper SI-08 diagnostic is excluded from publication. The approved sequence and a separately explored phase-shifted start do not have the same acceptance scope. The 4,800-baud 8E2 shifted-start observation can sample ACCESS 9.5 ns early; the portfolio reports this limit instead of claiming exhaustive receive-timing closure.

## Reset and physical timing (S2)

V3 removes redundant reset gating from the baud tick and MISO datapaths where the consuming/storage flops already have asynchronous reset. This removes reset-to-output data paths. MISO still clears when its asynchronous-reset flop responds; an infinitesimal propagation interval is not treated as a synchronous functional failure.

## Formal, simulation and physical evidence answer different questions

An EQY PASS shows equivalence of the specified RTL/netlist pair under the proof setup; it does not prove the UART specification. Self-checking tests examine expected behavior but cannot prove every trace. Code coverage identifies unexercised implementation bins but is not a correctness proof. Routed setup/hold checks use extracted delays and clock trees, while max slew/cap/fanout and DRC/LVS remain distinct obligations.

This project therefore reports separate counts and separate logs for each stage. A positive timing number never erases an electrical violation, and a passing synthesized-netlist regression is not post-route SDF simulation.
