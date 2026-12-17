# Questa team regression

Run `bash verification/questa/run.sh` from the repository root with Bash, Make and Questa supporting svverification and coverage. Set QUESTA_BIN to the directory containing vsim if needed. The script creates a fresh temporary copy of the [instructor framework](../../public-tests/README.md) and V3 RTL, then applies the [team dispatcher](overlay/tb/tests_pkg.sv), team tests and suite lists there. The original 20 P cases and [covergroups](../../public-tests/tb/coverage.sv) stay unchanged. See [attribution](../../docs/attribution.md).

1. [Base](overlay/suites/team-base.txt) runs 20 P tests, seven directed team tests and seven mandatory baud rates.
2. [Bonus](overlay/suites/team-bonus.txt) adds 230400, 460800 and 921600 baud. The full report combines all 37 passing cases at seed 1.
3. Read full-functional.txt for covergroups and full-code.txt for design units in the printed output directory. The script checks for three groups, 367 bins and a score above 95%. That threshold is a team goal. See [measured results](../../reports/coverage/README.md).

[Matrix](overlay/tb/tests/t_d_matrix.sv) checks 24 formats per rate through DUT ports, with one TX and three RX checks per format at −2%, nominal and +2% incoming baud offset. [D-BAUD](overlay/tb/tests/t_d_baud.sv) samples the observed scenario after RX checks. [D-ERR](overlay/tb/tests/t_d_err.sv) records successful APB access and verified RX and error interrupts. Each UCDB test record has a distinct name. Portable CI runs the Icarus suite separately.
