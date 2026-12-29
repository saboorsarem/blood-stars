#!/usr/bin/env bash
# Integration smoke test for the blood-stars CLI.
# Usage: bash tests/integration.sh [path-to-binary]
set -euo pipefail

BIN="${1:-./blood-stars}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

if [ ! -x "$BIN" ]; then
  echo "FAIL: binary not found or not executable: $BIN" >&2
  exit 1
fi

PY="${PYTHON:-}"
if [ -z "$PY" ]; then
  if command -v python3 >/dev/null 2>&1; then PY=python3; else PY=python; fi
fi

OUT="target/integration"
rm -rf "$OUT"
mkdir -p "$OUT/cache"

fail() { echo "FAIL: $*" >&2; exit 1; }
pass() { echo "ok - $*"; }

# 1. Version and help
"$BIN" --version > "$OUT/version.txt"
grep -q '^blood-stars 0\.1\.0$' "$OUT/version.txt" || fail "unexpected version output"
"$BIN" --help > "$OUT/help.txt"
grep -q 'USAGE:' "$OUT/help.txt" || fail "help is missing USAGE"
grep -q -- '--style' "$OUT/help.txt" || fail "help is missing --style"
pass "version and help"

# 2. Generate a deterministic pulse chart from the fixed fixture
"$BIN" --input tests/fixtures/stars.json --out "$OUT/stars.svg" \
  --style pulse --title "Blood Office — Star History" \
  --badge "$OUT/stars-badge.svg" --json > "$OUT/summary.json"
"$BIN" --input tests/fixtures/stars.json --out "$OUT/stars2.svg" \
  --style pulse --title "Blood Office — Star History" --json > /dev/null
cmp -s "$OUT/stars.svg" "$OUT/stars2.svg" || fail "SVG output is not deterministic"

"$PY" - "$OUT" <<'PY'
import json, sys, xml.etree.ElementTree as ET
from pathlib import Path

out = Path(sys.argv[1])
summary = json.loads((out / "summary.json").read_text(encoding="utf-8"))
assert summary["tool"] == "blood-stars", summary
assert summary["version"] == "0.1.0", summary
assert summary["stars"] == 12, summary
assert summary["repo"] == "saboorsarem/Blood-Office", summary
assert summary["first_star"] == "2026-12-26T03:15:00Z", summary
assert summary["last_star"] == "2026-12-29T21:15:00Z", summary
assert summary["style"] == "pulse", summary
assert summary["axis"] == "date", summary
assert summary["source"] == "input", summary
assert summary["out"] == "target/integration/stars.svg", summary
assert summary["badge"] == "target/integration/stars-badge.svg", summary
assert summary["warning"] == "", summary

ns = {"svg": "http://www.w3.org/2000/svg"}
root = ET.parse(out / "stars.svg").getroot()
assert root.tag == "{http://www.w3.org/2000/svg}svg", root.tag
assert root.attrib["width"] == "1200" and root.attrib["height"] == "640"
text = (out / "stars.svg").read_text(encoding="utf-8")
for needle in ["Blood Office", "saboorsarem/Blood-Office", "12 GitHub stars",
               "LATEST COUNT", "STYLE PULSE", "DATE (UTC)", "areaGrad", "glow"]:
    assert needle in text, f"missing {needle!r}"
assert "NaN" not in text and "None" not in text

badge = ET.parse(out / "stars-badge.svg").getroot()
assert badge.attrib["aria-label"] == "stars: 12", badge.attrib
assert ">12</text>" in (out / "stars-badge.svg").read_text(encoding="utf-8")
print("xml and json checks passed")
PY
pass "deterministic SVG, badge and JSON summary from fixture"

# 3. All styles and both axes produce valid SVG
for style in line area bars pulse; do
  "$BIN" --input tests/fixtures/stars.json --out "$OUT/style-$style.svg" --style "$style" > /dev/null
  "$PY" - "$OUT/style-$style.svg" <<'PY'
import sys, xml.etree.ElementTree as ET
root = ET.parse(sys.argv[1]).getroot()
assert root.tag == "{http://www.w3.org/2000/svg}svg"
PY
done
grep -q 'barGrad' "$OUT/style-bars.svg" || fail "bars style missing barGrad"
grep -q 'STYLE LINE' "$OUT/style-line.svg" || fail "line style label missing"

"$BIN" --input tests/fixtures/stars.json --out "$OUT/timeline.svg" --style line --axis timeline > /dev/null
"$PY" - "$OUT/timeline.svg" <<'PY'
import sys, xml.etree.ElementTree as ET
from pathlib import Path
ET.parse(sys.argv[1])
text = Path(sys.argv[1]).read_text(encoding="utf-8")
assert "ELAPSED TIMELINE (SINCE FIRST STAR)" in text
assert "TIMELINE AXIS" in text
assert "DATE (UTC)" not in text
assert "+90h" in text
PY
pass "all styles and timeline axis"

# 4. Offline cache and compare mode (two repos)
cp tests/fixtures/stars.json "$OUT/cache/saboorsarem_Blood-Office.json"
cp tests/fixtures/compare.json "$OUT/cache/owner_other.json"
"$BIN" --repo saboorsarem/Blood-Office --offline --cache-dir "$OUT/cache" \
  --compare owner/other --style area --out "$OUT/compare.svg" --json > "$OUT/compare.json"
"$PY" - "$OUT" <<'PY'
import json, sys, xml.etree.ElementTree as ET
from pathlib import Path
out = Path(sys.argv[1])
data = json.loads((out / "compare.json").read_text(encoding="utf-8"))
assert data["source"] == "cache", data
assert data["stars"] == 12, data
assert data["compare"]["repo"] == "owner/other", data
assert data["compare"]["stars"] == 8, data
assert data["compare"]["delta"] == 4, data
ET.parse(out / "compare.svg")
text = (out / "compare.svg").read_text(encoding="utf-8")
assert "owner/other (8)" in text and "#4cc9f0" in text
print("compare checks passed")
PY
pass "offline cache and compare overlay"

# 5. Date-range diff mode
"$BIN" --input tests/fixtures/blood-office-stars.json --from 2026-12-28 --to 2026-12-29 \
  --out "$OUT/range.svg" --json > "$OUT/range.json"
"$PY" - "$OUT" <<'PY'
import json, sys, datetime as dt, xml.etree.ElementTree as ET
from pathlib import Path
out = Path(sys.argv[1])
fixture = json.loads(Path("tests/fixtures/blood-office-stars.json").read_text(encoding="utf-8"))
parse = lambda s: dt.datetime.fromisoformat(s.replace("Z", "+00:00"))
lo = dt.datetime(2026, 12, 28, tzinfo=dt.timezone.utc)
hi = dt.datetime(2026, 12, 29, 23, 59, 59, tzinfo=dt.timezone.utc)
expected = sum(1 for s in fixture["stars"] if lo <= parse(s) <= hi)
data = json.loads((out / "range.json").read_text(encoding="utf-8"))
assert data["stars"] == expected, (data["stars"], expected)
assert data["first_star"].startswith("2026-12-28"), data
assert data["last_star"].startswith("2026-12-29"), data
ET.parse(out / "range.svg")
print("range checks passed", expected)
PY
pass "date range filtering"

# 6. Stdout mode
"$BIN" --input tests/fixtures/stars.json --out - > "$OUT/stdout.svg"
head -c 4 "$OUT/stdout.svg" | grep -q '<svg' || fail "stdout mode did not emit SVG"
"$PY" - "$OUT/stdout.svg" <<'PY'
import sys, xml.etree.ElementTree as ET
ET.parse(sys.argv[1])
PY
pass "SVG to stdout"

# 7. Error paths
expect_fail() {
  local label="$1"; shift
  set +e
  "$@" > "$OUT/err.out" 2> "$OUT/err.txt"
  local rc=$?
  set -e
  [ "$rc" -ne 0 ] || fail "$label should have failed"
  [ -s "$OUT/err.txt" ] || fail "$label produced no stderr message"
}
expect_fail "unknown style" "$BIN" --input tests/fixtures/stars.json --style nope --out "$OUT/bad.svg"
grep -q 'unknown style' "$OUT/err.txt" || fail "unknown style message missing"
expect_fail "unknown flag" "$BIN" --bogus
grep -q 'unknown argument' "$OUT/err.txt" || fail "unknown flag message missing"
expect_fail "missing input" "$BIN" --input tests/fixtures/does-not-exist.json --out "$OUT/bad.svg"
expect_fail "stdout + json" "$BIN" --input tests/fixtures/stars.json --out - --json
expect_fail "offline missing cache" "$BIN" --repo nobody/none --offline --cache-dir "$OUT/cache" --out "$OUT/bad.svg"
grep -q 'no cached star data' "$OUT/err.txt" || fail "offline cache message missing"
pass "error paths"

# 8. Optional live GitHub check
if [ "${BLOOD_STARS_LIVE_TEST:-0}" = "1" ]; then
  "$BIN" --repo saboorsarem/Blood-Office --cache-dir "$OUT/live-cache" --out "$OUT/live.svg" --json > "$OUT/live.json"
  "$PY" - "$OUT" <<'PY'
import json, sys, xml.etree.ElementTree as ET
from pathlib import Path
out = Path(sys.argv[1])
data = json.loads((out / "live.json").read_text(encoding="utf-8"))
assert data["source"] == "live", data
assert data["stars"] > 0, data
ET.parse(out / "live.svg")
assert (out / "live-cache" / "saboorsarem_Blood-Office.json").exists()
print("live checks passed", data["stars"])
PY
  pass "live GitHub fetch and cache"
fi

echo "All integration checks passed."
