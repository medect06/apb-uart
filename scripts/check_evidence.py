#!/usr/bin/env python3
"""Check published provenance, historical result triplets and timing tables."""
import csv
import xml.etree.ElementTree as ET
import hashlib
import json
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]


def read_csv(relative_path):
    with (ROOT / "reports" / relative_path).open(newline="") as stream:
        return list(csv.DictReader(stream))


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
    print(f"Provenance: {len(provenance['copied_artifacts'])} copied artifacts match; derived hashes match")
    statuses = read_csv('simulation/exit-codes.csv')
    assert len(statuses) == 40
    codes = {(r['suite'], r['test'], r['seed']): (r['sim_status'], r['vsim_rc']) for r in statuses}
    for category, count in [('rtl-public', 20), ('netlist-public', 20)]:
        base = ROOT / 'reports/simulation' / category
        rows = list(csv.DictReader((base / 'summary.csv').open()))
        assert len(rows) == count
        assert len({row['test'] for row in rows}) == count
        total = 0
        for row in rows:
            assert row['seed'] == '1' and row['result'] == 'PASS' and int(row['errors']) == 0
            run = base / f"{row['test']}-seed{row['seed']}"
            assert codes[category, row['test'], row['seed']] == ('0', '0')
            marker = rf"(?:^|\n)#?\s*PASS {re.escape(row['test'])} checks={row['checks']} errors=0(?:\s|$)"
            assert re.search(marker, (run / 'sim.log').read_text()), run
            total += int(row['checks'])
        assert total == 565688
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
    public = set((ROOT / 'public-tests/suites/public.txt').read_text().split())
    assert len(public) == 20
    team = read_csv('coverage/fc-v3/team-base.csv') + read_csv('coverage/fc-v3/team-bonus.csv')
    assert len(team) == len({row['test'] for row in team}) == 37
    assert public <= {row['test'] for row in team}
    assert all(row['seed'] == '1' and row['result'] == 'PASS' and row['errors'] == '0' for row in team)
    assert sum(int(row['checks']) for row in team) == 1447484
    report = (ROOT / 'reports/coverage/fc-v3/full-functional.txt').read_text()
    assert re.search(r'Covergroup Bins\s+367\s+367\s+0\s+100.00%', report)
    print('G3 combined: 37/37, 367/367 modeled bins')

    g6 = ROOT / 'reports/g6'
    candidates = [s.split() for s in (g6 / 'sta-results.txt').read_text().splitlines()
                  if s.startswith('candidate ')]
    assert {r[1] for r in candidates} == {'ff', 'tt', 'ss'}
    assert all(r[2:5] == ['0'] * 3 and float(r[5]) > 0 for r in candidates)
    assert min(float(r[7]) for r in candidates) == -0.0207
    assert '24/24' in (g6 / 'eqy/eqy-results.txt').read_text()
    print('G6: 24/24 output bits, known FF hold slack -0.0207 ns')

    views = ROOT / 'physical-design'
    files = (views / 'SHA256SUMS').read_text().splitlines()
    assert len(files) == len(set(files)) == 16
    for line in files:
        digest, name = line.split()
        assert hashlib.sha256((views / name).read_bytes()).hexdigest() == digest, name
    metrics = json.loads((ROOT / 'reports/g7/metrics.json').read_text())
    corners = {f'{rc}_{pvt}' for rc in ('min', 'nom', 'max')
               for pvt in ('ff_n40C_1v95', 'tt_025C_1v80', 'ss_100C_1v60')}
    for table in ('g7/corners.csv', 'g8/core-corners.csv'):
        data = read_csv(table)
        assert len(data) == 9 and {r['corner'] for r in data} == corners
        for row in data:
            assert min(float(row['setup_ns']), float(row['hold_ns'])) > 0
            assert all(float(row[k]) == 0 for k in ('setup_tns_ns', 'hold_tns_ns', 'slew', 'cap', 'fanout'))
            if table == 'g7/corners.csv':
                for mode in ('setup', 'hold'):
                    measured = metrics[f"timing__{mode}__ws__corner:{row['corner']}"]
                    assert abs(measured - float(row[mode + '_ns'])) < 1e-7
    spi = read_csv('g7/spi-hold.csv')
    assert len(spi) == 27 and all(float(r['hold_ns']) > 0 for r in spi)
    assert {(r['corner'], r['signal']) for r in spi} == {
        (corner, signal) for corner in corners for signal in ('cs', 'sclk', 'mosi')}
    print('G7: all 16 views match, 9/9 timing corners and 27 SPI path checks passed')

    core = read_csv('g8/core-eco3.csv')
    original, supplemental = [read_csv(f'g8/spi-{sample}ns.csv') for sample in (1, 11)]
    assert len(core) == 60 and len(original) == len(supplemental) == 78
    for corner in ('ff', 'tt', 'ss'):
        cases = [r for r in core if r['corner'] == corner]
        assert {r['test'] for r in cases} == public
        assert sum(int(r['checks']) for r in cases) == 565688
        for row in cases:
            assert row['seed'] == '1' and row['result'] == 'PASS' and row['annotated'] == '1089'
            assert all(row[k] == '0' for k in ('errors', 'timing', 'simulator_errors', 'status', 'rc'))
        variants = set()
        for group, delay, expected in ((original, '1', 'FAIL'), (supplemental, '11', 'PASS')):
            rows = [r for r in group if r['corner'] == corner]
            ids = {(r['case'], r['variant']) for r in rows}
            assert len(rows) == len(ids) == 26 and (not variants or ids == variants)
            variants = ids
            assert sum(int(r['checks']) for r in rows) == 361
            assert all(r['sample_ns'] == delay and r['annotated'] == '1791' and
                       r['result'] == expected and (r['errors'] == '0') == (expected == 'PASS')
                       for r in rows)
    assert sum(int(r['errors']) for r in original) == 81
    print('G8 recorded outcomes: core 60/60, original SPI 0/78, supplemental SPI 78/78')

    for key in ('route__drc_errors', 'magic__drc_error__count', 'klayout__drc_error__count',
                'antenna__violating__nets', 'antenna__violating__pins', 'design__lvs_error__count'):
        assert metrics[key] == 0, key
    g9 = ROOT / 'reports/g9'
    assert 'Final result: Circuits match uniquely.' in (g9 / 'lvs.txt').read_text()
    assert '[INFO] COUNT: 0' in (g9 / 'magic.txt').read_text()
    items = ET.parse(g9 / 'klayout.lyrdb').find('items')
    assert items is not None and len(items) == 0
    print('G9: zero reported DRC and antenna violations, unique LVS match')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run this checker without Python optimization flags.')
    check()
