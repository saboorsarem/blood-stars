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

VERSION="$(awk -F'"' '/^ *version:/ {print $2; exit}' package.blood)"
export VERSION

fail() { echo "FAIL: $*" >&2; exit 1; }
pass() { echo "ok - $*"; }

# 1. Version and help
"$BIN" --version > "$OUT/version.txt"
grep -q "^blood-stars ${VERSION}$" "$OUT/version.txt" || fail "unexpected version output"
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
import os
assert summary["version"] == os.environ["VERSION"], summary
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
for needle in ["Blood Office", "saboorsarem/Blood-Office", "12 stars",
               "areaGrad", "blood-stars · pulse"]:
    assert needle in text, f"missing {needle!r}"
for banned in ["feGaussianBlur", "LATEST COUNT", "GITHUB STARS", "DATE (UTC)",
               "barGrad", "glow", "softShadow"]:
    assert banned not in text, f"minimal chart still contains {banned!r}"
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
grep -q '<rect ' "$OUT/style-bars.svg" || fail "bars style draws no bars"
grep -q 'blood-stars · line' "$OUT/style-line.svg" || fail "line style label missing"
grep -q 'blood-stars · area' "$OUT/style-area.svg" || fail "area style label missing"
grep -q 'blood-stars · pulse' "$OUT/style-pulse.svg" || fail "pulse style label missing"

"$BIN" --input tests/fixtures/stars.json --out "$OUT/timeline.svg" --style line --axis timeline > /dev/null
"$PY" - "$OUT/timeline.svg" <<'PY'
import sys, xml.etree.ElementTree as ET
from pathlib import Path
ET.parse(sys.argv[1])
text = Path(sys.argv[1]).read_text(encoding="utf-8")
assert "+0h" in text and "+90h" in text
assert "Dec 26" not in text
assert "DATE (UTC)" not in text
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
assert "owner/other · 8" in text and "#4cc9f0" in text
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

# 8. HTTP endpoint (serve mode) against the offline fixture cache
if command -v curl >/dev/null 2>&1; then
  PORT="$("$PY" -c 'import socket; s=socket.socket(); s.bind(("127.0.0.1",0)); print(s.getsockname()[1]); s.close()')"
  "$BIN" --serve --port "$PORT" --offline --cache-dir tests/fixtures/web-cache > "$OUT/serve.log" 2>&1 &
  SERVER_PID=$!
  BASE="http://127.0.0.1:$PORT"
  READY=0
  for _ in $(seq 1 40); do
    if curl -fsS "$BASE/health" > "$OUT/health.json" 2>/dev/null; then READY=1; break; fi
    sleep 0.25
  done
  if [ "$READY" -ne 1 ]; then
    cat "$OUT/serve.log" >&2 || true
    kill "$SERVER_PID" 2>/dev/null || true
    fail "server did not start"
  fi
  grep -q '"status": "ok"' "$OUT/health.json" || fail "health payload missing status"

  CODE="$(curl -s -o "$OUT/chart.svg" -w '%{http_code}' "$BASE/v1/chart?repo=saboorsarem/Blood-Office&style=pulse")"
  [ "$CODE" = "200" ] || fail "chart returned HTTP $CODE"
  grep -q '<svg ' "$OUT/chart.svg" || fail "chart body is not SVG"
  grep -q 'blood-stars · pulse' "$OUT/chart.svg" || fail "chart style not applied"
  curl -s -D "$OUT/chart.headers" -o /dev/null "$BASE/v1/chart?repo=saboorsarem/Blood-Office"
  grep -qi '^content-type: image/svg+xml' "$OUT/chart.headers" || fail "chart content type wrong"
  grep -qi '^access-control-allow-origin: \*' "$OUT/chart.headers" || fail "CORS header missing"
  grep -qi '^cache-control: public, max-age=300' "$OUT/chart.headers" || fail "cache header missing"

  CODE="$(curl -s -o "$OUT/alias.svg" -w '%{http_code}' "$BASE/chart?repo=saboorsarem/Blood-Office")"
  [ "$CODE" = "200" ] || fail "/chart alias returned HTTP $CODE"
  grep -q '<svg ' "$OUT/alias.svg" || fail "/chart alias body is not SVG"

  CODE="$(curl -s -o "$OUT/chart.json" -w '%{http_code}' "$BASE/v1/chart?repo=saboorsarem/Blood-Office&repo=saboorsarem/blood-stars&format=json&theme=dark&logscale=1")"
  [ "$CODE" = "200" ] || fail "json format returned HTTP $CODE"
  "$PY" - "$OUT" <<'JSONCHK'
import json, os, sys
from pathlib import Path
out = Path(sys.argv[1])
data = json.loads((out / "chart.json").read_text(encoding="utf-8"))
assert data["tool"] == "blood-stars", data
assert data["version"] == os.environ["VERSION"], data
assert data["theme"] == "dark", data
assert data["logscale"] is True, data
assert len(data["series"]) == 2, data
assert data["series"][0]["repo"] == "saboorsarem/Blood-Office", data
assert data["series"][0]["stars"] == 12, data
assert data["series"][1]["repo"] == "saboorsarem/blood-stars", data
assert data["series"][1]["stars"] == 8, data
assert data["series"][0]["first_star"] == "2026-12-26T03:15:00Z", data
JSONCHK

  CODE="$(curl -s -o "$OUT/badge.svg" -w '%{http_code}' "$BASE/v1/chart?repo=saboorsarem/Blood-Office&badge=1")"
  [ "$CODE" = "200" ] || fail "badge returned HTTP $CODE"
  grep -q '<svg ' "$OUT/badge.svg" || fail "badge body is not SVG"

  CODE="$(curl -s -o "$OUT/multi.svg" -w '%{http_code}' "$BASE/v1/chart?repo=saboorsarem/Blood-Office,saboorsarem/blood-stars&logscale=1&timeline=1")"
  [ "$CODE" = "200" ] || fail "multi repo chart returned HTTP $CODE"
  grep -q 'saboorsarem/blood-stars' "$OUT/multi.svg" || fail "legend is missing the second repo"
  grep -q '+0h' "$OUT/multi.svg" || fail "timeline axis not applied"
  grep -q 'LOG SCALE' "$OUT/multi.svg" || fail "log scale not applied"

  check_error() {
    local label="$1" path="$2" status="$3" code="$4"
    local got
    got="$(curl -s -o "$OUT/err.json" -D "$OUT/err.headers" -w '%{http_code}' "$BASE$path")"
    if [ "$got" != "$status" ]; then
      echo "FAIL: $label returned HTTP $got (want $status): $(cat "$OUT/err.json")" >&2
      kill "$SERVER_PID" 2>/dev/null || true
      exit 1
    fi
    if ! grep -q "\"error\": \"$code\"" "$OUT/err.json"; then
      echo "FAIL: $label body: $(cat "$OUT/err.json")" >&2
      kill "$SERVER_PID" 2>/dev/null || true
      exit 1
    fi
    if ! grep -qi '^content-type: application/json' "$OUT/err.headers"; then
      echo "FAIL: $label content type" >&2
      kill "$SERVER_PID" 2>/dev/null || true
      exit 1
    fi
  }
  check_error "missing repo" "/v1/chart" 400 bad_param
  check_error "invalid slug" "/v1/chart?repo=not-a-slug" 400 invalid_repo
  check_error "unknown style" "/v1/chart?repo=saboorsarem/Blood-Office&style=wobble" 400 bad_param
  check_error "unknown path" "/nope" 404 not_found
  check_error "uncached repo offline" "/v1/chart?repo=saboorsarem/Unknown-Repo" 503 no_data

  kill "$SERVER_PID" 2>/dev/null || true
  wait "$SERVER_PID" 2>/dev/null || true
  pass "HTTP endpoint"
else
  echo "skip - curl not available, HTTP endpoint checks skipped"
fi

# 9. Optional live GitHub check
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
