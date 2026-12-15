#!/usr/bin/env python3
"""Check published provenance, historical result triplets and timing tables."""
import csv
import gzip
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

    latest = ROOT / 'reports/latest-20261202'
    rows = list(csv.DictReader((latest / 'g7/corners.csv').open()))
    assert len(rows) == 9
    for row in rows:
        assert all(int(row[k]) == 0 for k in ('slew', 'cap', 'fanout'))
        assert float(row['setup_ns']) > 0 and float(row['hold_ns']) > 0
        assert float(row['setup_tns_ns']) == float(row['hold_tns_ns']) == 0
    assert abs(min(float(r['setup_ns']) for r in rows) - 20.536856352346607) < 1e-9
    assert abs(min(float(r['hold_ns']) for r in rows) - 0.10974410579803999) < 1e-9
    print('Latest G7 dien03: 9/9 electrical limits zero; setup/hold positive, TNS=0')
    candidate = [line.split() for line in (latest / 'g6/sta-results.txt').read_text().splitlines() if line.startswith('candidate ')]
    assert len(candidate) == 3 and all(r[2:5] == ['0', '0', '0'] for r in candidate)
    assert next(r for r in candidate if r[1] == 'ss')[5] == '19.8000'
    assert next(r for r in candidate if r[1] == 'ff')[7] == '-0.0207'
    failures = list(csv.DictReader((latest / 'g8/failures.csv').open()))
    assert {r['test'] for r in failures} == {'P3.3', 'P4.1', 'P4.2', 'P4.3', 'P4.4', 'P4.5', 'P5.1', 'P5.2', 'P7.1'}
    assert sum(int(r['functional_errors']) == 0 for r in failures) == 8
    assert next(r for r in failures if r['test'] == 'P7.1')['functional_errors'] == '301783'
    fail_by_test = {r['test']: r for r in failures}
    for corner, passed, total in [('tt', 20, 565688), ('ss', 20, 565688), ('ff', 11, 564969)]:
        base = latest / 'g8' / corner
        rows = list(csv.DictReader((base / 'summary.csv').open()))
        assert len(rows) == len({r['test'] for r in rows}) == 20
        assert sum(r['result'] == 'PASS' for r in rows) == passed
        assert sum(int(r['checks']) for r in rows) == total
        for row in rows:
            run = base / row['test']
            path = run / 'sim.log'
            log = path.read_text() if path.exists() else gzip.decompress(Path(str(path) + '.gz').read_bytes()).decode()
            assert row['seed'] == '1'
            assert re.search(r'Timing checks\s*=\s*1089', log), run
            assert f"checks={row['checks']} errors={row['errors']}" in log, run
            timing = len(re.findall(r'\*\* Error: \$setup\(', log))
            expected_fail = corner == 'ff' and row['test'] in fail_by_test
            assert (row['result'] == 'FAIL') == expected_fail
            if expected_fail:
                f = fail_by_test[row['test']]
                assert timing == int(f['timing_errors'])
                assert row['errors'] == f['functional_errors']
                assert (run / 'sim.status').read_text().strip() == f['sim_status']
                assert (run / 'vsim.rc').read_text().strip() == f['vsim_rc']
            else:
                assert timing == 0 and row['errors'] == '0'
                assert (run / 'sim.status').read_text().strip() == (run / 'vsim.rc').read_text().strip() == '0'
        print(f'Historical APB G8 slew03 {corner}: {passed}/20 PASS, {total} checks; 1089 annotated timing checks per case; failures retained')


    current = ROOT / 'reports/g8-opt02-20261215'
    for corner in ('ff', 'tt', 'ss'):
        with (current / f'summary_{corner}.csv').open() as stream:
            rows = list(csv.DictReader(stream))
        with (ROOT / 'reports/latest-20261202/g8' / corner / 'summary.csv').open() as stream:
            expected = {r['test'] for r in csv.DictReader(stream)}
        assert len(rows) == len(expected) == 20 and {r['test'] for r in rows} == expected
        assert all(r['result'] == 'PASS' and r['errors'] == '0' and r['seed'] == '1' for r in rows)
        assert sum(int(r['checks']) for r in rows) == 565688
        print(f'Opt02 local reference {corner}: 20/20 PASS, 565688 checks, seed 1')
    with (current / 'corners.csv').open() as stream:
        corners = list(csv.DictReader(stream))
    assert len(corners) == len({r['corner'] for r in corners}) == 9
    for row in corners:
        assert all(float(row[key]) == 0 for key in ('slew','cap','fanout','setup_TNS_ns','hold_TNS_ns'))
        assert min(float(row['setup_ns']), float(row['hold_ns'])) >= 0


if __name__ == '__main__':
    check()
