#!/usr/bin/env python3
"""Run and record the supplemental APB–UART boundary tests."""
import argparse
import csv
import difflib
import hashlib
import itertools
import os
from pathlib import Path
import re
import shlex
import shutil
import subprocess
import tempfile
from collections import Counter
from dataclasses import asdict, dataclass
from datetime import datetime, timezone

HERE = Path(__file__).resolve().parent
PROJECT = HERE.parents[1]
PACKAGE = PROJECT
RATES = ((2400, 0x128B), (4800, 0x8145), (9600, 0xC0A2), (19200, 0x6051),
         (38400, 0xB028), (57600, 0x201B), (115200, 0x900D))
FORMATS = tuple((f"{bits}{parity}{stop}", bits - 5 | (stop - 1) << 2 |
                 {"N": 0, "O": 8, "E": 24}[parity])
                for bits, parity, stop in itertools.product(range(5, 9), "NOE", (1, 2)))


@dataclass(frozen=True)
class Variant:
    case: str
    variant: str
    top: str = "core"
    a: int = 0
    b: int = 0
    c: int = 0
    cfg: int = 0
    code: int = 0x900D
    rate: int = 115200
    delta: int = 0
    phase: int = 0
    payload: int = 0
    random: bool = False
    diagnostic: bool = False
    frame_budget: int = 40
    fixed_ns: int = 100_000

    def deadline(self):
        clocks = 16 * (self.code & 0xFFF) + (self.code >> 12)
        bit_ns = clocks * 40
        bits = 7 + (self.cfg & 3) + ((self.cfg >> 2) & 1) + ((self.cfg >> 3) & 1)
        return self.fixed_ns + self.frame_budget * (round(bits * bit_ns / 0.98) + 1000)


def planned_variants():
    for state, label in enumerate(("idle", "tx-low", "rx", "irq")):
        yield Variant("B1.01", label, a=state)
    for addr, label in ((0, "txdata"), (8, "cfg"), (12, "ctrl"), (20, "baud"), (24, "ier")):
        for mask in range(16):
            yield Variant("B1.02", f"{label}-m{mask:x}", a=mask, b=addr)
    yield Variant("B1.03", "held-select")
    for addr, mask in itertools.product((0x18, 0x1C, 0x005, 0x002, 0xFFF), range(16)):
        yield Variant("B2.01", f"a{addr:03x}-m{mask:x}", a=addr, b=mask)
    for addr, label in ((4, "rxdata"), (16, "stat")):
        for mask in range(16):
            yield Variant("B2.02", f"{label}-m{mask:x}", a=mask, b=addr, cfg=31, payload=0x96)
    for state, label in ((1, "tx"), (4, "cts")):
        for mask in range(16):
            yield Variant("B2.03", f"{label}-m{mask:x}", a=state, b=mask, cfg=3, payload=0x55)
    for state, label in enumerate(("idle", "tx", "rx")):
        for mask in range(16):
            for first in range(1 if state == 0 else 2):
                suffix = ("-cfg-first", "-baud-first")[first] if state else ""
                yield Variant("B2.04", f"{label}-m{mask:x}{suffix}", a=state, b=mask, c=first, cfg=3)
    for prior, data, mask in ((0x900D, 0, 1), (0x900D, 1, 1), (0x9100, 0xA000, 2),
                              (0x9100, 0xA001, 3)):
        yield Variant("B2.05", f"b{prior:04x}-d{data:04x}-m{mask:x}", a=prior, b=data, c=mask)
    for (label, cfg), (baud, code) in itertools.product(FORMATS, RATES):
        yield Variant("B3.01", f"{label}-{baud}", cfg=cfg, code=code, rate=baud, payload=0x55)
    for (label, cfg), payload in itertools.product(FORMATS, (0x00, 0xFF, 0x96)):
        yield Variant("B3.02", f"{label}-115200-{payload:02x}", cfg=cfg, payload=payload)
    for label, code in (("min", 0x0001), ("min-carry", 0xF001),
                        ("fraction-carry", 0xB00D), ("max", 0x0FFF), ("max-carry", 0xFFFF)):
        yield Variant("B3.03", label, cfg=3, code=code, rate=0, payload=0x55, frame_budget=3)
    yield Variant("B3.04", "217-to-216", cfg=3, payload=0x55)
    for mode, label in enumerate(("next-frame", "disable-reenable", "cts-release-and-midframe")):
        yield Variant("B3.05", label, a=mode, cfg=3)
    for label, cfg in (("8N1", 3), ("8N2", 7)):
        yield Variant("B3.06", f"{label}-115200", cfg=cfg, payload=0x55)
    for (fmt_index, (label, cfg)), (baud_index, (baud, code)), (delta_index, delta) in itertools.product(
            enumerate(FORMATS), enumerate(RATES), enumerate((-2, 0, 2))):
        phase_slot = (fmt_index + 2 * baud_index + delta_index) % 5
        phase = (code & 0xFFF) * 40 * phase_slot // 5 + (3, 11, 17, 23, 37)[phase_slot]
        payload = (0x00, 0xFF, 0x55, 0x96, 0xA5, 0x69)[(fmt_index + baud_index + 2 * delta_index) % 6]
        yield Variant("B4.01", f"{label}-{baud}-d{delta:+d}", cfg=cfg, code=code, rate=baud,
                      delta=delta, phase=phase, payload=payload)
    for percent, phase in itertools.product((30, 39), (7, 19, 31, 127)):
        yield Variant("B4.02", f"width{percent}-p{phase}", a=percent, cfg=3, phase=phase, payload=0x96)
    for par, stop, label in ((1, 0, "parity"), (0, 1, "stop1"), (0, 2, "stop2"), (1, 2, "both")):
        yield Variant("B4.03", label, a=par, b=stop, cfg=31, phase=17, payload=0x96)
    for delta in (-2, 0, 2):
        yield Variant("B4.04", f"8E2-d{delta:+d}", cfg=31, delta=delta, phase=13, payload=0x35)
    yield Variant("B4.05", "disable-reenable", cfg=3)
    for cfg, phase in itertools.product((3, 7), (7, 31, 139)):
        yield Variant("B4.06", f"8N{1 + (cfg >> 2)}-p{phase}", cfg=cfg, phase=phase, payload=0xA5)
    for a, b in ((0, 0), (0, 1), (1, 0), (1, 1)):
        yield Variant("B5.01", f"A{'bad' if a else 'good'}-B{'bad' if b else 'good'}",
                      a=a, b=b, cfg=31, phase=11)
    for offset in (-240, -80, 0, 80, 240, 400):
        yield Variant("B5.02", f"read-offset{offset:+d}", a=offset, cfg=3, phase=17,
                      diagnostic=True)
    for (source, label), mask in itertools.product(
            enumerate(("tx", "rx", "parity", "frame", "overrun")), range(8)):
        yield Variant("B6.01", f"{label}-ier{mask:x}", a=source, b=mask, cfg=31, phase=7)
    for state, label in enumerate(("idle", "tx-low", "rx", "irq")):
        for mask in range(16):
            yield Variant("B6.02", f"{label}-m{mask:x}", a=state, b=mask, cfg=3)
    yield Variant("B7.01", "1000-bytes-each", a=1000, cfg=3, phase=2177,
                  random=True, frame_budget=1350)
    for phase in (7, 17417, 43517):
        yield Variant("B7.02", f"32-bytes-p{phase}", a=32, cfg=3, phase=phase,
                      random=True, frame_budget=64)
    for phase in (7, 17, 31):
        for edges in (7, 8):
            yield Variant("SPI.01", f"read-n{edges}-p{phase}", top="spi", a=edges, cfg=3,
                          phase=phase, payload=0xA5)
        for edges in (47, 48):
            yield Variant("SPI.02", f"write-n{edges}-p{phase}", top="spi", a=edges, phase=phase)
        yield Variant("SPI.03", f"responses-p{phase}", top="spi", cfg=3, phase=phase, payload=0xA5)
        yield Variant("SPI.04", f"duplex-p{phase}", top="spi", cfg=3, phase=phase, payload=0x96)
        for delta in (-2, 2):
            yield Variant("SPI.05", f"adjacent-d{delta:+d}-p{phase}", top="spi", cfg=31,
                          delta=delta, phase=phase, payload=0x35)
    for a in (0, 1):
        yield Variant("SPI.06", f"A{'bad' if a else 'good'}-B{'good' if a else 'bad'}",
                      top="spi", a=a, b=1-a, cfg=31, phase=17, payload=0x35)


# One independent model defect per copy. No checker is changed by the controls.
CONTROL_TARGETS = {
    "apb-lane": ("B2.03", "cts-me", "APB_ERROR", "uart_apb_decode.v",
                 "((paddr == 12'h000) && pstrb[0])",
                 "((paddr == 12'h000) && (|pstrb))"),
    "parity": ("B3.02", "8E1-115200-96", "TX_PARITY", "uart_tx.v",
               "(^masked_data) ^ !parity_type", "(^masked_data) ^ parity_type"),
    "stop2": ("B3.01", "8N2-115200", "TX_STOP_DURATION", "uart_tx.v",
              "if (stop_bits && !stop_idx) stop_idx <= 1'b1;",
              "if (1'b0) stop_idx <= 1'b1;"),
    "duplex-drop": ("B7.01", "1000-bytes-each", "DUPLEX_RX_BYTE", "apb_regs.v",
                    "            if (rx_valid) begin",
                    "            if (rx_valid && boundary_rx_events != 499) begin"),
    "spi-edge": ("SPI.01", "read-n8-p7", "SPI_RX_DONE_EDGE", "spi2apb.v",
                 "                            if (!(|cmd[6:4]) && !cmd[7]) request <= 1'b1;",
                 ("                            // Diagnostic control: request on rise 9.\n"
                  "                        end\n"
                  "                        if (bit_count == 6'd8 && !pwrite && !cmd_err) begin\n"
                  "                            request <= 1'b1;")),
}


def apply_mutation(name, work, report_dir, meta):
    _, _, _, filename, old, new = CONTROL_TARGETS[name]
    path = work / "rtl" / filename
    source = path.read_text()
    if source.count(old) != 1:
        raise ValueError(f"{name}: expected exactly one original RTL fragment")
    modified = source.replace(old, new)
    if name == "duplex-drop":
        declaration = "    reg [6:0] cfg;"
        if modified.count(declaration) != 1:
            raise ValueError("duplex-drop: counter insertion anchor missing")
        modified = modified.replace(declaration, """    integer boundary_rx_events;
    always @(posedge pclk or negedge presetn) begin
        if (!presetn) boundary_rx_events <= 0;
        else if (soft_rst) boundary_rx_events <= 0;
        else if (rx_valid) boundary_rx_events <= boundary_rx_events + 1;
    end
    reg [6:0] cfg;""")
    meta.write(f"mutant={name} file={filename} "
               f"before={hashlib.sha256(source.encode()).hexdigest()} "
               f"after={hashlib.sha256(modified.encode()).hexdigest()}\n")
    path.write_text(modified)
    patch = difflib.unified_diff(source.splitlines(keepends=True), modified.splitlines(keepends=True),
                                 f"original/{filename}", f"copy/{filename}")
    (report_dir / "mutation.patch").write_text("".join(patch))


def snapshot_tests(work, meta):
    tb = work / "boundary_tb"
    tb.mkdir()
    paths = [*HERE.glob("*.sv"), *HERE.glob("*.svh")]
    for source in sorted(paths):
        data = source.read_bytes()
        meta.write(f"testbench_sha256={hashlib.sha256(data).hexdigest()}  {source.name}\n")
        (tb / source.name).write_bytes(data)


def identity(variant):
    return variant.case, variant.variant


RESULT = re.compile(r"^RESULT (\S+) (\S+) checks=(\d+) errors=(\d+) last=(\S+)$", re.M)
TIMEOUT = re.compile(r"^SIM_TIMEOUT (\S+) (\S+) checks=(\d+) errors=(\d+) last=(\S+) ", re.M)
FAILURE = re.compile(r"^CHECK_FAIL (\S+)", re.M)


def record_command(argv, work, output, seconds):
    output.write(f"$ {shlex.join(str(arg) for arg in argv)}\n")
    output.flush()
    try:
        result = subprocess.run(argv, cwd=work, timeout=seconds, stdout=subprocess.PIPE,
                                stderr=subprocess.STDOUT, text=True, errors="replace", check=False)
        output.write(result.stdout)
        output.write(f"exit={result.returncode}\n")
        return result.returncode, result.stdout, False
    except subprocess.TimeoutExpired as failure:
        data = failure.stdout or b""
        if isinstance(data, bytes):
            data = data.decode(errors="replace")
        output.write(data)
        output.write(f"WALL_TIMEOUT seconds={seconds}\n")
        return 124, data, True
    except OSError as failure:
        output.write(f"TOOL_ERROR {failure}\n")
        return 127, "", False


def verified_copy(work, meta):
    manifest = PACKAGE / "RTL_SHA256SUMS.txt"
    expected = {Path(name).name: digest for digest, name in
                (line.split(maxsplit=1) for line in manifest.read_text().splitlines())}
    actual = {p.name: hashlib.sha256(p.read_bytes()).hexdigest()
              for p in (PACKAGE / "rtl").glob("*.v")}
    if len(expected) != 10 or actual != expected:
        raise ValueError("V3 RTL differs from RTL_SHA256SUMS.txt")
    meta.write(f"rtl_version=V3\nrtl_package={PACKAGE}\nclean_copy={work}\n"
               f"manifest_sha256={hashlib.sha256(manifest.read_bytes()).hexdigest()}\n"
               "verified_checksums=10\n")
    shutil.copytree(PACKAGE / "rtl", work / "rtl")
    for tool in ("iverilog", "vvp"):
        rc, _, timeout = record_command([tool, "-V"], work, meta, 15)
        if rc or timeout:
            raise ValueError(f"{tool} unavailable")


def compile_top(top, work, log, timeout):
    sources = sorted((work / "rtl").glob("*.v"))
    top_name, filename = {"core": ("core_boundary_tb", "core.sv"),
                          "spi": ("spi_boundary_tb", "spi.sv")}[top]
    executable = work / f"{top}.vvp"
    tb = work / "boundary_tb"
    argv = ["iverilog", "-g2012", "-I", tb, "-s", top_name, "-o", executable, *sources, tb / filename]
    rc, _, expired = record_command(argv, work, log, timeout)
    return executable, rc, expired


def rerun_command(variant, args):
    command = ["python3", "verification/boundary/run.py", "--seed",
               str(args.seed), "--case", variant.case, "--tuple", variant.variant]
    if args.mutant:
        command.extend(("--mutant", args.mutant))
    return shlex.join(command)


def run_variant(variant, args, executable, work, output):
    item = asdict(variant)
    item["seed"] = args.seed if variant.random else "n/a"
    if variant.random:
        for name, stream in (("b", "tx"), ("c", "rx")):
            key = f"{args.seed}/{variant.case}/{variant.variant}/{stream}".encode()
            item[name] = int.from_bytes(hashlib.sha256(key).digest()[:4], "big") or 1
    item["deadline_ns"] = variant.deadline()
    item["reproduce"] = rerun_command(variant, args)
    output.write("\n" + f"VARIANT {variant.case} {variant.variant} " +
                 " ".join(f"{key}={value}" for key, value in item.items()
                          if key not in ("case", "variant", "reproduce")) + "\n")
    output.write(f"REPRODUCE {item['reproduce']}\n")
    plusargs = {name: item[name] for name in ("case", "variant", "a", "b", "c", "cfg", "code",
                                             "rate", "delta", "phase", "payload")}
    plusargs["seed"] = args.seed if variant.random else 0
    plusargs["deadline"] = item["deadline_ns"]
    argv = ["vvp", executable, *(f"+{name}={value}" for name, value in plusargs.items())]
    rc, data, expired = record_command(argv, work, output, args.wall_timeout)
    seen = RESULT.findall(data)
    sim_timeout = TIMEOUT.findall(data)
    checks = errors = completed = 0
    last = "none"
    duplicates = max(0, len(seen) - 1)
    observations = []
    for line in data.splitlines():
        if line.startswith("OBS UNRESOLVED "):
            observations.append(("UNRESOLVED", line.removeprefix("OBS UNRESOLVED ")))
        elif line.startswith("DIAGNOSTIC "):
            observations.append(("OPEN_SOURCE", line.removeprefix("DIAGNOSTIC ")))
    if expired:
        status = "WALL_TIMEOUT"
    elif sim_timeout:
        status = "SIM_TIMEOUT"
        if sim_timeout:
            _, _, checks, errors, last = sim_timeout[-1]
    elif len(seen) == 1 and seen[0][:2] == identity(variant):
        _, _, checks, errors, last = seen[0]
        if int(checks) == 0:
            status = "NO_CHECKS"
        else:
            completed = 1
            if int(errors) > 0 and rc == 1:
                status = "FAIL"
            elif int(errors) == 0 and rc == 0:
                status = "DIAGNOSTIC" if variant.diagnostic else "PASS"
            else:
                status = "TOOL_ERROR"
    else:
        status = "TOOL_ERROR"
    failures = FAILURE.findall(data)
    item.update(status=status, rc=rc, checks=int(checks), errors=int(errors), last=last,
                completed=completed, duplicates=duplicates,
                first_failure=next(iter(failures), ""), failed_checks=" ".join(dict.fromkeys(failures)),
                open_source=sum(kind == "OPEN_SOURCE" for kind, _ in observations),
                unresolved=sum(kind == "UNRESOLVED" for kind, _ in observations),
                log=f"{variant.case}.log")
    return item, observations


def write_csv(path, rows, fields):
    with path.open("w", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=fields)
        writer.writeheader()
        writer.writerows(rows)


def parse_args():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--seed", type=int, default=1)
    parser.add_argument("--case", action="append", help="case ID, repeatable")
    parser.add_argument("--tuple", dest="variant", help="exact stable variant ID")
    parser.add_argument("--controls", action="store_true", help="run matched baseline and installed faults")
    parser.add_argument("--mutant", choices=CONTROL_TARGETS, help="install a single fault into the clean copy")
    parser.add_argument("--wall-timeout", type=float, default=45.0, help="seconds per command")
    parser.add_argument("--list", action="store_true", help="print selected IDs without simulation")
    args = parser.parse_args()
    if not 1 <= args.seed <= 2147483647 or not 0 < args.wall_timeout <= 600:
        parser.error("seed must be 1..2147483647 and wall timeout must be 0..600")
    if args.controls and (args.case or args.variant or args.mutant or args.list):
        parser.error("--controls cannot be combined with a case, tuple, list or mutant")
    planned = list(planned_variants())
    if len(planned) != len({identity(variant) for variant in planned}):
        parser.error("duplicate planned variant ID")
    known = {variant.case for variant in planned}
    if args.case and set(args.case) - known:
        parser.error(f"unknown case ID: {', '.join(sorted(set(args.case) - known))}")
    selected = [variant for variant in planned
                if (not args.case or variant.case in args.case)
                and (not args.variant or variant.variant == args.variant)]
    if not selected:
        parser.error("selection matched no variants")
    if args.mutant and [identity(variant) for variant in selected] != [CONTROL_TARGETS[args.mutant][:2]]:
        case, variant = CONTROL_TARGETS[args.mutant][:2]
        parser.error(f"--mutant {args.mutant} requires --case {case} --tuple {variant}")
    return args, planned, selected


def run_suite(args, planned, selected):
    results_base = HERE / "results"
    results_base.mkdir(exist_ok=True)
    output_dir = Path(tempfile.mkdtemp(prefix=datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%SZ-"),
                                       dir=results_base))
    print(f"logs={output_dir}", flush=True)
    selected_ids = {identity(variant) for variant in selected}
    plan_rows = [dict(asdict(variant), selected=int(identity(variant) in selected_ids)) for variant in planned]
    write_csv(output_dir / "expected.csv", plan_rows, list(plan_rows[0]))
    actual, observations = [], []
    infrastructure = None
    with tempfile.TemporaryDirectory(prefix="apb-uart-boundary-") as temp:
        work = Path(temp)
        with (output_dir / "environment.log").open("w") as meta:
            meta.write(f"argv={shlex.join(os.sys.argv)}\nseed={args.seed}\n")
            try:
                verified_copy(work, meta)
                snapshot_tests(work, meta)
                if args.mutant:
                    apply_mutation(args.mutant, work, output_dir, meta)
            except (OSError, ValueError) as error:
                infrastructure = str(error)
                meta.write(f"TOOL_ERROR {error}\n")
        if infrastructure is None:
            compiled = {}
            for top in sorted({variant.top for variant in selected}):
                with (output_dir / f"compile-{top}.log").open("w") as log:
                    compiled[top] = compile_top(top, work, log, args.wall_timeout)
            for variant in selected:
                executable, rc, expired = compiled[variant.top]
                if rc:
                    status = "WALL_TIMEOUT" if expired else "TOOL_ERROR" if rc == 127 else "COMPILE_ERROR"
                    actual.append(dict(asdict(variant), status=status, rc=rc, checks=0, errors=0,
                                       completed=0, duplicates=0, first_failure="", failed_checks="",
                                       open_source=0, unresolved=0, last="compile",
                                       seed=args.seed if variant.random else "n/a",
                                       deadline_ns=variant.deadline(),
                                       reproduce=rerun_command(variant, args),
                                       log=f"compile-{variant.top}.log"))
                    continue
                with (output_dir / f"{variant.case}.log").open("a") as log:
                    row, noted = run_variant(variant, args, executable, work, log)
                    actual.append(row)
                    observations.extend(dict(case=variant.case, variant=variant.variant, status=kind,
                                             observation=detail, log=row["log"], reproduce=row["reproduce"])
                                        for kind, detail in noted)
    fields = [*asdict(selected[0]), "seed", "deadline_ns", "status", "rc", "checks", "errors",
              "last", "completed", "duplicates", "first_failure", "failed_checks", "open_source",
              "unresolved", "log", "reproduce"]
    write_csv(output_dir / "actual.csv", actual, fields)
    write_csv(output_dir / "wrapper.csv", [row for row in actual if row["top"] == "spi"], fields)
    write_csv(output_dir / "observations.csv", observations,
              ["case", "variant", "status", "observation", "log", "reproduce"])
    complete_ids = {(row["case"], row["variant"]) for row in actual if row["completed"]}
    missing = sorted(selected_ids - complete_ids)
    duplicates = sum(row["duplicates"] for row in actual)
    counts = Counter(row["status"] for row in actual)
    print(f"planned={len(planned)} selected={len(selected)} skipped={len(planned) - len(selected)} "
          f"completed={len(complete_ids)} missing={len(missing)} duplicates={duplicates} "
          + " ".join(f"{key}={value}" for key, value in sorted(counts.items())))
    with (output_dir / "summary.log").open("w") as summary:
        print(f"seed={args.seed} planned={len(planned)} selected={len(selected)} "
              f"skipped={len(planned) - len(selected)} completed={len(complete_ids)} "
              f"missing={len(missing)} duplicates={duplicates} checks={sum(x['checks'] for x in actual)}",
              file=summary)
        for key, value in sorted(counts.items()):
            print(f"{key}={value}", file=summary)
        for key, value in sorted(Counter(item["status"] for item in observations).items()):
            print(f"observations_{key}={value}", file=summary)
        for case in sorted({variant.case for variant in selected}):
            case_rows = [row for row in actual if row["case"] == case]
            case_counts = Counter(row["status"] for row in case_rows)
            print(f"{case} selected={sum(variant.case == case for variant in selected)} "
                  f"completed={sum(row['completed'] for row in case_rows)} "
                  + " ".join(f"{key}={value}" for key, value in sorted(case_counts.items())), file=summary)
        for case, variant in missing:
            print(f"MISSING {case} {variant}", file=summary)
        if infrastructure:
            print(f"TOOL_ERROR {infrastructure}", file=summary)
    if infrastructure or missing or duplicates or set(counts) - {"PASS", "FAIL", "DIAGNOSTIC"}:
        return 2, output_dir, actual
    return int(counts["FAIL"] > 0), output_dir, actual


def run_controls(args, planned):
    results_base = HERE / "results"
    results_base.mkdir(exist_ok=True)
    controls_dir = Path(tempfile.mkdtemp(prefix="controls-", dir=results_base))
    index = {identity(variant): variant for variant in planned}
    rows = []
    for name, (case, variant, expected, *_) in CONTROL_TARGETS.items():
        selected = [index[case, variant]]
        baseline_args = argparse.Namespace(**vars(args))
        mutant_args = argparse.Namespace(**vars(args))
        mutant_args.mutant = name
        baseline_rc, baseline_dir, baseline = run_suite(baseline_args, planned, selected)
        mutant_rc, mutant_dir, mutant = run_suite(mutant_args, planned, selected)
        observed = mutant[0]["failed_checks"].split() if mutant else []
        caught = (baseline_rc == 0 and baseline and baseline[0]["status"] == "PASS"
                  and mutant_rc == 1 and mutant and mutant[0]["status"] == "FAIL"
                  and expected in observed)
        rows.append(dict(control=name, case=case, variant=variant, seed=args.seed,
                         expected_checker=expected, observed_checkers=" ".join(observed),
                         result="CAUGHT" if caught else "NOT_CAUGHT",
                         baseline_rc=baseline_rc, baseline_dir=baseline_dir.name,
                         baseline_reproduce=rerun_command(selected[0], baseline_args),
                         mutant_rc=mutant_rc, mutant_dir=mutant_dir.name,
                         mutant_reproduce=rerun_command(selected[0], mutant_args)))
    write_csv(controls_dir / "controls.csv", rows, list(rows[0]))
    good = sum(row["result"] == "CAUGHT" for row in rows)
    print(f"controls={controls_dir} caught={good}/{len(rows)}")
    if any(2 in (row["baseline_rc"], row["mutant_rc"]) for row in rows):
        return 2
    return 0 if good == len(rows) else 1


def main():
    args, planned, selected = parse_args()
    if args.list:
        for variant in selected:
            print(variant.case, variant.variant)
        return 0
    if args.controls:
        return run_controls(args, planned)
    rc, _, _ = run_suite(args, planned, selected)
    return rc


if __name__ == "__main__":
    raise SystemExit(main())
