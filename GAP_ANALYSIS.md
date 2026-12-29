# Gap analysis — blood-stars v0.1.0

This document records what is implemented, what is deferred, and what is
blocked by constraints. It is intentionally blunt: no feature is claimed unless
it is implemented and tested.

## Implemented and verified

| Requirement | Status | Evidence |
|---|---|---|
| Input: GitHub repo `owner/name` | Done | `--repo`, `src/fetch.blood`, live test in `tests/integration.sh` |
| Input: local JSON of star timestamps | Done | `--input`; cache object, stargazer array, plain ISO/epoch arrays; `src/data_tests.blood` |
| Fetch via GitHub API | Done | Paginated `/stargazers?per_page=100` via system `curl`; token from env or `gh auth token`; 149 stars fetched in live check |
| Offline cached JSON | Done | `.blood-stars-cache/<owner>_<repo>.json`; `--offline`; integration test |
| Pure Blood SVG generation | Done | `src/render.blood`; no web/Electron/HTML runtime |
| Blood-themed style | Done | Dark panel, blood-red accent, glow, grid, sparks, droplet mark, latest-count pill |
| Total stars / date range / latest count | Done | Header subtitle, latest pill, y-axis, JSON summary |
| Timeline vs date axis | Done | `--axis date` (UTC dates/times) and `--axis timeline` (elapsed `+Nh` / `D+N` since first star) |
| Styles: line, area, bars, pulse | Done | `--style`; each rendered and XML-validated in integration test |
| Badge generation | Done | `--badge`; shields-style SVG `stars: 149` |
| Badge with rank | Done (optional, approximate) | `--rank` uses GitHub search `total_count + 1`; verified live (`rank #362903` for 149 stars on 2026-12-30) |
| Diff mode: two repos | Done | `--compare owner/name`; overlay line + legend + JSON delta |
| Diff mode: two dates | Done | `--from` / `--to` inclusive UTC filtering; integration test |
| CLI `--json` automation output | Done | JSON summary; validated with Python `json.loads` |
| Deterministic SVG output | Done | Two runs byte-identical in integration test and VM test |
| VM tests | Done | 16 tests, all passing |
| Shell/integration test | Done | `tests/integration.sh`; fixed fixture + XML/JSON checks + error paths |
| Lint 0 warnings | Done | `blood lint src/` reports `0 lint findings` |
| CI Linux | Done | `.github/workflows/linux.yml` (check, lint, test, build, offline integration) |
| CI Windows | Done | `.github/workflows/windows.yml` (check, lint, test, build, offline integration) |
| Release v0.1.0 | Done | Tag `v0.1.0`; release workflow publishes Windows/Linux binaries, sample SVG, badge, `SHA256SUMS.txt` |
| Real chart for saboorsarem/Blood-Office | Done | `docs/star-history.svg`, 149 stars, first `2026-12-26T21:56:14Z`, last `2026-12-29T22:45:26Z` |
| Pure Blood, no C/Rust/TS/Node/FFI | Done for tool code | Only `.blood` sources in `src/`; shell script only runs CLI + Python validation |
| MIT license | Done | `LICENSE` |

## Deferred / not implemented in v0.1.0

### PNG rasterization (optional in the brief)

- **Status:** Not implemented. Output is SVG only.
- **Why:** A pure-Blood rasterizer would need scanline polygon filling for
  lines/areas/bars, glow approximation, text rasterization (font glyphs), a
  deflate/zlib encoder, and PNG CRC/Adler32 chunk writing. That is a substantial
  subsystem; v0.1.0 prioritizes a reliable, embeddable SVG and a clean CLI.
- **Feasibility:** Yes, feasible in pure Blood later (`std.compress` provides
  deflate building blocks; PNG chunk/CRC code is small). It is deferred, not
  blocked by the language.
- **Workaround:** Render the SVG to PNG with any local tool (browser, Inkscape,
  ImageMagick) if a raster is needed; the README uses the SVG directly.

### Native animated preview window (optional in the brief)

- **Status:** Not implemented.
- **Why:** Blood's `ui` / `ui.app` packages require `allow_ffi` (and platform
  FFI shims). The brief's hard rule says pure Blood, no FFI. Shipping a preview
  window would violate that rule or require a second FFI-enabled package.
- **Classification:** Blocked by the zero-FFI constraint. The SVG's static
  pulse/glow style is the visual showcase in v0.1.0.

### Animated SVG / CSS/SMIL effects

- **Status:** Not implemented. Charts are static SVGs (no `<animate>`, no
  script, no CSS animation).
- **Why:** Static SVG is deterministic, safe in README embeds, and renders
  identically everywhere. A future `--animate` flag could add SMIL line-draw
  and pulse animations while keeping the default static.

### Arbitrary custom themes / logo input

- **Status:** Not implemented. The theme is the Blood identity (dark + red).
- **Why:** Scope control for v0.1.0. The renderer is structured with theme
  constants in `src/render.blood`, so a `--theme` option is a small follow-up.

### Live fetch without external tools

- **Status:** Live fetch invokes the system `curl` binary.
- **Why:** Pure-Blood HTTPS would require Blood's `tls`/`http` packages and
  certificates; TLS in Blood 0.0.26 is early/pre-alpha and networking packages
  may pull FFI constraints. Using `curl` keeps the tool zero-FFI and works on
  Windows and Linux CI.
- **Constraint, not hidden:** Documented in README; `--offline` and `--input`
  are fully native and require no external binary. `curl` is present on
  Windows 10/11 and standard Linux images.

### GitHub authentication

- **Status:** Required for live fetch.
- **Finding:** On 2026-12-30, `GET /repos/saboorsarem/Blood-Office/stargazers`
  returned `401 {"message":"Requires authentication"}` without a token; with a
  token it returned `200` and the full stargazer list.
- **Handling:** blood-stars reads `GITHUB_TOKEN`, then `GH_TOKEN`, then runs
  `gh auth token`. Clear error if none exists.
- **GitHub Actions finding:** `secrets.GITHUB_TOKEN` is an installation token and
  returned `403` from the stargazers endpoint in CI; CI therefore runs the
  offline fixture suite, and scheduled user workflows should use a user-owned
  PAT secret (see `docs/examples/star-history.yml`).

### Rank accuracy

- **Status:** Approximate.
- **Method:** `GET /search/repositories?q=stars:%3E{count}&per_page=1` and
  `rank = total_count + 1`. This ranks by repositories with more stars, not an
  official GitHub rank; search indexing and rate limits can affect it.
- **Failure behavior:** `--rank` never fails the run; `rank` is `null` in JSON
  if the search request fails.

### Multi-series / >2 repos

- **Status:** Two series max (primary + `--compare`). More would need a legend
  layout and palette extension; deferred.

## Verification checklist (v0.1.0)

- `blood check` — ok
- `blood lint src/` — `0 lint findings`
- `blood test --engine vm --all-reaching` — 16 passed, 0 failed
- `bash tests/integration.sh ./blood-stars` — all checks passed
- `BLOOD_STARS_LIVE_TEST=1 ...` — live GitHub fetch passed (149 stars, cache written)
- Sample chart XML-valid, visually inspected at 1200×640 (hero, line, area, bars,
  pulse, timeline, compare)
- `docs/star-history.svg` generated from real `saboorsarem/Blood-Office` data
