"""Small, dependency-free project commands; run from any working directory."""
import argparse
import json
from pathlib import Path
import re
import shutil
import subprocess
import sys
from urllib.parse import unquote, urlsplit

ROOT = Path(__file__).resolve().parents[1]
BAUDS = (2400, 4800, 9600, 19200, 38400, 57600, 115200,
         230400, 460800, 921600)


def baud_rows():
    rows = []
    for target in BAUDS:
        # 16*D = round(fclk/baud). Integer arithmetic, nearest with ties up.
        clocks = (25_000_000 + target // 2) // target
        di, df = divmod(clocks, 16)
        actual = 25_000_000 / clocks
        error = (actual / target - 1) * 100
        rows.append((target, di, df, (df << 12) | di, actual, error))
    return rows


def baud_table():
    lines = ["# Bảng BAUD tại pclk = 25 MHz", "",
             "Bảng tính theo công thức, không phải số đo hoặc kết quả mô phỏng.",
             "Tạo lại: `python scripts/project.py baud --write`.", "",
             "`D = div_int + div_frac/16`; `baud = 25_000_000/(16*D)`.", "",
             "| Baud yêu cầu | div_int | div_frac | BAUD | Baud tính | Sai số (%) | Phạm vi |",
             "|---:|---:|---:|---|---:|---:|---|"]
    for b, di, df, reg, actual, error in baud_rows():
        kind = "Bắt buộc" if b <= 115200 else "Cộng điểm"
        lines.append(f"| {b} | {di} | {df} | 0x{reg:04X} | {actual:.3f} | {error:+.4f} | {kind} |")
    return "\n".join(lines) + "\n"


def run_tool(name, *args):
    exe = shutil.which(name)
    if not exe:
        raise RuntimeError(f"Missing tool '{name}' in PATH; see docs/toolchain.md")
    subprocess.run([exe, *args], cwd=ROOT, check=True)


def check():
    data = json.loads((ROOT / "spec/registers.json").read_text(encoding="utf-8"))
    regs = data["registers"]
    assert [r["name"] for r in regs] == ["TXDATA", "RXDATA", "CFG", "CTRL", "STAT", "BAUD", "IER"]
    assert [int(r["address"], 16) for r in regs] == list(range(0, 28, 4))
    for reg in regs:
        used = 0
        for hi, lo in reg["fields"].values():
            assert 0 <= lo <= hi < 32, reg["name"]
            mask = ((1 << (hi - lo + 1)) - 1) << lo
            assert not used & mask, reg["name"]
            used |= mask
        assert not int(reg["reset"], 16) & ~used, reg["name"]
    assert (ROOT / "docs/baud-table.md").read_text(encoding="utf-8") == baud_table(), "Regenerate baud table"
    for b, di, df, reg, actual, error in baud_rows():
        assert 1 <= di <= 4095 and 0 <= df <= 15
        if b <= 115200:
            assert abs(error) <= 1, (b, error)
    for md in ROOT.rglob("*.md"):
        if ".git" in md.parts:
            continue
        for target in re.findall(r"\]\(([^)]+)\)", md.read_text(encoding="utf-8")):
            parsed = urlsplit(target)
            if parsed.scheme or not parsed.path:
                continue
            assert (md.parent / unquote(parsed.path)).exists(), f"Broken link in {md}: {target}"
    for line in (ROOT / "sim/baud_gen.f").read_text().splitlines():
        assert (ROOT / line).is_file(), line
    print("PASS: register metadata, baud calculations, Markdown paths and simulation filelist")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("command", choices=("check", "baud", "sim", "lint", "synth"))
    parser.add_argument("--write", action="store_true", help="write the computed baud table")
    args = parser.parse_args()
    if args.write and args.command != "baud":
        parser.error("--write is only valid for baud")
    if args.command == "check":
        check()
    elif args.command == "baud":
        if args.write:
            (ROOT / "docs/baud-table.md").write_text(baud_table(), encoding="utf-8", newline="\n")
        else:
            print(baud_table(), end="")
    elif args.command == "lint":
        run_tool("verilator", "--lint-only", "-Wall", "--top-module", "baud_gen", "src/baud_gen.v")
    elif args.command == "sim":
        (ROOT / "build").mkdir(exist_ok=True)
        run_tool("iverilog", "-g2012", "-Wall", "-s", "tb_baud_gen", "-o", "build/baud_gen.vvp", "-f", "sim/baud_gen.f")
        run_tool("vvp", "build/baud_gen.vvp")
    else:
        run_tool("yosys", "-p", "read_verilog src/baud_gen.v; hierarchy -check -top baud_gen; proc; opt; check -assert; stat")


if __name__ == "__main__":
    try:
        main()
    except (AssertionError, RuntimeError, subprocess.CalledProcessError) as exc:
        print(f"FAIL: {exc}", file=sys.stderr)
        sys.exit(1)
