#!/usr/bin/env python3
"""Check published provenance, historical result triplets and timing tables."""
import csv
import hashlib
import json
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]


def check():
    manifest = ROOT / 'RTL_SHA256SUMS.txt'
    expected = {name: digest for digest, name in
                (line.split(maxsplit=1) for line in manifest.read_text().splitlines())}
    assert len(expected) == 10, 'expected exactly ten RTL files'
    assert {str(p.relative_to(ROOT)) for p in (ROOT / 'rtl').glob('*.v')} == set(expected)
    for name, digest in expected.items():
        assert hashlib.sha256((ROOT / name).read_bytes()).hexdigest() == digest, name
    print('V3 RTL: 10/10 SHA-256 match')
    provenance = json.loads((ROOT / 'provenance.json').read_text())
    for item in provenance['copied_artifacts']:
        path = ROOT / item['destination']
        assert hashlib.sha256(path.read_bytes()).hexdigest() == item['published_sha256'], path
    for item in provenance.get('derived_artifacts', []):
        assert hashlib.sha256((ROOT / item['destination']).read_bytes()).hexdigest() == item['published_sha256']
    print(f"Provenance: {len(provenance['copied_artifacts'])} copied artifacts match; derived runner hash matches")
    for category, count in [('rtl-public', 20), ('netlist-public', 20), ('team', 27)]:
        base = ROOT / 'reports/simulation' / category
        rows = list(csv.DictReader((base / 'summary.csv').open()))
        assert len(rows) == count
        assert len({row['test'] for row in rows}) == count
        total = 0
        for row in rows:
            assert row['seed'] == '1' and row['result'] == 'PASS' and int(row['errors']) == 0
            run = base / f"{row['test']}-seed{row['seed']}"
            for status in ['sim.status', 'vsim.rc']:
                assert (run / status).read_text().strip() == '0', run / status
            marker = rf"(?:^|\n)#?\s*PASS {re.escape(row['test'])} checks={row['checks']} errors=0(?:\s|$)"
            assert re.search(marker, (run / 'sim.log').read_text()), run
            total += int(row['checks'])
        print(f'{category}: {count}/{count} PASS, {total} checks, errors=0, seed=1; log/status/rc agree')
    for seed in (1, 7):
        base = ROOT / f'reports/simulation/portable/seed-{seed}'
        rows = list(csv.DictReader((base / 'actual.csv').open()))
        assert len(rows) == 1234
        assert len({(row['case'], row['variant']) for row in rows}) == 1234
        assert sum(row['status'] == 'PASS' for row in rows) == 1228
        assert sum(row['status'] == 'DIAGNOSTIC' for row in rows) == 6
        assert all(row['completed'] == '1' and row['duplicates'] == '0' for row in rows)
        assert sum(int(row['checks']) for row in rows) == 1182195
        print(f'Portable archived seed {seed}: 1228 PASS + 6 DIAGNOSTIC; 1234/1234 complete')
    corners = list(csv.DictReader((ROOT / 'reports/timing/nine-corners.csv').open()))
    assert len(corners) == 9
    for row in corners:
        assert float(row['setup_ws_ns']) > 0 and float(row['hold_ws_ns']) > 0
        assert float(row['setup_tns_ns']) == 0 and float(row['hold_tns_ns']) == 0
    print('G7 archived timing: 9/9 positive setup/hold; both TNS=0')


if __name__ == '__main__':
    check()
