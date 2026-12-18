#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
if [[ -n ${QUESTA_BIN:-} ]]; then export PATH="$QUESTA_BIN:$PATH"; fi
for tool in vsim vlog vlib vcover make; do command -v "$tool"; done
out=$(mktemp -d /tmp/apb-fc-v3.XXXXXXXX)
echo "Results directory: $out"
exec > >(tee "$out/run.log") 2>&1
vsim -version
cp -r rtl public-tests RTL_SHA256SUMS.txt "$out/"
cp -r verification/questa/overlay/. "$out/public-tests/"
cd "$out"
sha256sum -c RTL_SHA256SUMS.txt
cd public-tests
unset RTL FILES_F RUNTAG TOP SUITE_FILE VSIM_SUPP MAKEFLAGS
db=()
run_suite() {
  local suite=$1 count=$2 t dir
  mapfile -t tests < "suites/$suite.txt"
  [[ ${#tests[@]} == "$count" ]]
  if ! make regress 'DO_COV=coverage attribute -name TESTNAME -value $(TEST)_$(SEED); coverage save cov.ucdb;' SUITE="$suite" SEEDS=1 COV=1 STOP_ON_FAIL=1 REGRESS_DIR="$suite"; then
    tail -n 3 "$suite/summary.csv"
    t=$(tail -n 1 "$suite/summary.csv" | cut -d, -f1)
    tail -n 15 "$suite/$t.1.out" "run_${t}_1/vlog.log" "run_${t}_1/sim.log" || true
    exit 1
  fi
  awk -F, 'NR>1 && ($2!=1 || $3+0<1 || $4!="0" || $5!="PASS" || seen[$1]++) {exit 1}' "$suite/summary.csv"
  diff -u "suites/$suite.txt" <(tail -n +2 "$suite/summary.csv" | cut -d, -f1)
  for t in "${tests[@]}"; do
    dir=run_${t}_1
    [[ $(cat "$dir/sim.status") == 0 && $(cat "$dir/vsim.rc") == 0 && -s "$dir/cov.ucdb" ]]
    db+=("$dir/cov.ucdb")
  done
}
report() {
  local name=$1
  vcover merge "../$name.ucdb" "${db[@]}" > "../$name-merge.log" 2>&1
  if grep -Eq 'Error[s]?: [1-9]|[*][*] Error' "../$name-merge.log"; then
    tail -n 12 "../$name-merge.log"
    exit 1
  fi
  vcover report -cvg -details "../$name.ucdb" > "../$name-functional.txt"
  vcover report -summary -code bfs -du='*' "../$name.ucdb" > "../$name-code.txt"
  echo "$name (${#db[@]} tests)"
  grep -E '^[[:space:]]+Covergroups |Covergroup Bins|^ TYPE .*cg_' "../$name-functional.txt" | head -n 5
}
run_suite team-base 34
report base
run_suite team-bonus 3
report full
echo "Results directory: $out"
awk '$1=="Covergroups" && $2==3 && $NF+0>95 {ok=1}
     $1=="Covergroup" && $2=="Bins" && $3==367 {bins=1}
     END {if (!(ok && bins)) {print "Functional coverage check failed. Inspect full-functional.txt."; exit 1}}' ../full-functional.txt
