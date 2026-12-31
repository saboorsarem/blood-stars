# Gap analysis — blood-stars v0.3.0

This document records what is implemented, what is deferred, and what is
blocked by constraints. It is intentionally blunt: no feature is claimed unless
it is implemented and tested.

## Implemented and verified

| Requirement | Status | Evidence |
|---|---|---|
| Input: GitHub repo `owner/name` | Done | `--repo`, `src/fetch.blood`, live test in `tests/integration.sh` |
| Input: local JSON of star timestamps | Done | `--input`; cache object, stargazer array, plain ISO/epoch arrays; `src/data_tests.blood` |
| Fetch via GitHub API | Done | `GET /repos/{repo}/stargazers/history` (weekly buckets, last 30 weeks) plus `GET /repos/{repo}` for the real total, via system `curl`; optional token from env or `gh auth token`, passed through a private curl config; 122,551 stars for `rust-lang/rust` and 162 for `saboorsarem/Blood-Office` verified live |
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
| Live web endpoint `GET /v1/chart` (+ `/chart` alias) | Done | `src/serve.blood`, `src/web.blood`; `--serve`; exercised over a loopback socket in `tests/integration.sh` section 8 |
| Endpoint parameters: `repo` (repeatable/comma), `style`, `from`, `to`, `timeline`, `logscale`, `releases`, `legend`, `badge`, `theme`, `compare`, `format` | Done | `web.parse_query` + `web_tests.blood` (defaults, multi-repo, every rejection) |
| Multi-repo overlay with legend | Done | `render_svg_all`; up to 8 series; legend positions `top-left/right`, `bottom-left/right`, `none` |
| Themes: blood, dark, light | Done | `render.apply_theme` palette substitution; VM and integration assertions |
| Log-scale axis and release markers | Done | `render.log_grid`, `render.release_marks`, `fetch.fetch_releases` |
| Endpoint error model | Done | JSON body `{"error","message"}` with 400/404/405/429/502/503; `web.map_fetch_error`; asserted in VM + integration |
| Response caching | Done | 600 s in-memory TTL cache (128 entries) + on-disk star cache + `Cache-Control: public, max-age=300` |
| Site section: live chart generator | Done in `saboorsarem-site` | Static `#live-chart` section (`index.html`, `live-chart.css`, `live-chart.js`): repo rows, all controls, live preview, JSON summary, copy buttons for `<img>`/Markdown/`<picture>`, JSON+CSV download, share link |
| Endpoint docs | Done | README "Use it on your website", `docs/ARCHITECTURE.md` endpoint section |
| Minimal chart design | Done | One shared layout for all four styles: title, subtitle, one value, 3–5 gridlines, hairline baseline, one end dot; no particles, glow or panel gradients. Verified by rendering the 149-star sample and checking the PNG |
| Deployment guide | Done (docs only) | README: systemd/Docker/PaaS self-hosting plus the edge options (CDN in front, or CLI pre-render to static files). No deployment is performed or claimed |
| Deterministic SVG output | Done | Two runs byte-identical in integration test and VM test |
| VM tests | Done | 36 tests, all passing |
| Shell/integration test | Done | `tests/integration.sh`; fixed fixture + XML/JSON checks + error paths |
| Lint 0 warnings | Done | `blood lint src/` reports `0 lint findings` |
| CI Linux | Done | `.github/workflows/linux.yml` (check, lint, test, build, offline integration) |
| CI Windows | Done | `.github/workflows/windows.yml` (check, lint, test, build, offline integration) |
| Release v0.1.0 | Withdrawn | GitHub release and tag deleted 2026-12-30: the CLI-only build's Windows binary did not run on Windows. The release workflow still exists for the next tag |
| Release v0.2.0 | Done | Web endpoint first: `--serve`, `GET /v1/chart`, renderer themes/legend/log scale, endpoint docs. Tag `v0.2.0`; release assets built by `.github/workflows/release.yml` |
| Release v0.3.0 | Done | 30-week star history, native HTTPS through `tls.awslc`, `--allow-repo`, the composite Action, the minimal chart redesign, macOS asset. Tag `v0.3.0` |
| Real chart for saboorsarem/Blood-Office | Done | `docs/star-history.svg`, 149 stars, first `2026-12-26T21:56:14Z`, last `2026-12-29T22:45:26Z` |
| Pure Blood, no C/Rust/TS/Node/FFI | Done for tool code | Only `.blood` sources in `src/`; shell script only runs CLI + Python validation |
| MIT license | Done | `LICENSE` |

## Blocked / not implemented (still true after the endpoint work)

### PNG download on the site
- **Status:** BLOCKED as before. The endpoint returns SVG and JSON only; the
  site's "Download PNG" button is disabled and says so. No rasterizer exists in
  pure Blood yet, and no external rasterizer is bundled (zero-dependency rule).

### Edge-hosted rendering of the binary (Cloudflare Workers / Vercel Functions)
- **Status:** BLOCKED for the Blood binary itself. Those runtimes execute
  JavaScript/WASM, not a Linux ELF, so `--serve` cannot run there; a
  `wasm32-unknown-unknown` build of the CLI fails to link (the filesystem and
  process symbols do not exist on that target).
- **What ships instead:** the public site `saboorsarem.com` serves `/v1/chart`
  from a Cloudflare Pages Function (`functions/v1/chart.js` in the site repo)
  that mirrors this endpoint's query contract, error codes and minimal chart
  design. It is a companion JavaScript mirror for the demo page, not the Blood
  implementation; the native binary stays the reference. The Pages project
  needs a `GITHUB_TOKEN` secret because GitHub requires auth for stargazer data.

### Hosting the endpoint in this repository
- **Status:** Not deployed. `blood-stars --serve` runs anywhere a binary can
  run, but this repo ships no deployment for a specific host, and no public URL
  is claimed. The site section defaults to a placeholder base URL that the user
  sets in its "Chart endpoint" field. Serverless platforms (Vercel/Cloudflare
  Workers) are not supported: they need a function entry point, and the endpoint
  is a long-lived process.

### Release markers without a token
- **Status:** Degraded, not blocked. `releases=1` needs one extra GitHub API
  call per request; without a token the 60/hour anonymous budget is consumed
  faster and the markers simply do not appear (the chart still renders).

### Local verification of the endpoint
- **Status:** Verified in CI, not on the development laptop. Blood binaries need
  Clang 16+, which is not installed locally (WSL has no clang and no sudo), and
  the VM test engine refuses real socket host effects ("host effects require
  native execution"). CI runs `tests/integration.sh` section 8 against the built
  binary, and both workflows report `ok - HTTP endpoint` plus `27 passed,
  0 failed` and `0 lint findings` (Linux run 52646919510, Windows run
  52646919371, 2026-12-30). Local gates are `blood check`,
  `blood lint src/` (0 findings) and the 36 VM tests.

## Deferred / not implemented in v0.3.0

### PNG rasterization (optional in the brief)

- **Status:** Not implemented. Output is SVG only.
- **Why:** A pure-Blood rasterizer would need scanline polygon filling for
  lines/areas/bars, glow approximation, text rasterization (font glyphs), a
  deflate/zlib encoder, and PNG CRC/Adler32 chunk writing. That is a substantial
  subsystem; v0.2.0 prioritizes the live endpoint and a reliable, embeddable SVG.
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
  pulse/glow style is the visual showcase.

### Animated SVG / CSS/SMIL effects

- **Status:** Not implemented. Charts are static SVGs (no `<animate>`, no
  script, no CSS animation).
- **Why:** Static SVG is deterministic, safe in README embeds, and renders
  identically everywhere. A future `--animate` flag could add SMIL line-draw
  and pulse animations while keeping the default static.

### Arbitrary custom themes / logo input

- **Status:** Not implemented. The theme is the Blood identity (dark + red).
- **Why:** Scope control. The renderer is structured with theme
  constants in `src/render.blood`, so a `--theme` option is a small follow-up.

### Live fetch without external tools

- **Status:** Live fetch invokes the system `curl` binary.
- **Why:** Pure-Blood HTTPS would require Blood's `tls`/`http` packages and
  certificates; TLS in Blood 0.0.29 is early/pre-alpha and networking packages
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

## Verification checklist (v0.3.0)

- `blood check` — ok
- `blood lint src/` — `0 lint findings`
- `blood test --engine vm --all-reaching` — 16 passed, 0 failed
- `bash tests/integration.sh ./blood-stars` — all checks passed
- `BLOOD_STARS_LIVE_TEST=1 ...` — live GitHub fetch passed (149 stars, cache written)
- Sample chart XML-valid, visually inspected at 1200×640 (hero, line, area, bars,
  pulse, timeline, compare)
- `docs/star-history.svg` generated from real `saboorsarem/Blood-Office` data
