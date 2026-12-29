# blood-stars

**A native, zero-FFI star-history chart generator written in Blood 0.0.26.**
It fetches real GitHub stargazer timestamps, renders a Blood-themed SVG chart
(dark panel, blood-red glow, subtle grid, sparks, optional pulse rings), and
writes a README-ready `star-history.svg` plus an optional `stars` badge.

![Blood Office star history](docs/star-history.svg)

The chart above is a real v0.1.0 output for `saboorsarem/Blood-Office`
(149 stars, generated from GitHub stargazer data on 2026-12-30).

## Why blood-stars

- **Pure Blood implementation** — parsing, date math, layout, SVG serialization,
  CLI, caching, tests and build logic are `.blood` files. No Rust, TypeScript,
  Node, Python runtime, browser/Electron, or FFI in the tool.
- **Native SVG output** — deterministic, self-contained, no web runtime needed
  to generate a chart.
- **Blood visual identity** — deep black/violet canvas, blood-red `#e11d3a`
  accent, gradient area fill, glow filter, droplet mark, subtle sparks, and a
  latest-count pill.
- **Real data, not a mock** — cumulative star curve from actual `starred_at`
  timestamps, with total stars, date range, latest count, and optional rank.
- **Fast and embeddable** — one static SVG for a README; no JavaScript, no
  external fonts, no external assets.
- **Works offline** — fetched star data is cached as JSON; `--input` reads a
  local JSON fixture; `--offline` never touches the network.

## Features

| Feature | Status |
|---|---|
| GitHub repo input (`owner/name`) | Yes |
| Local JSON input (cache object, stargazer array, timestamp array) | Yes |
| Live GitHub stargazer fetch | Yes, via system `curl` + token (see below) |
| Offline cache (`.blood-stars-cache/<owner>_<repo>.json`) | Yes |
| Styles: `line`, `area`, `bars`, `pulse` | Yes |
| Axis modes: `date`, `timeline` (elapsed time since first star) | Yes |
| Total stars, date range, latest count | Yes |
| Compare two repos (`--compare`) | Yes |
| Date-range diff (`--from` / `--to`) | Yes |
| Badge SVG (`--badge`, optional `--rank`) | Yes |
| JSON summary (`--json`) | Yes |
| Deterministic output | Yes |
| Native window preview / PNG rasterizer | Not in v0.1.0 — see [GAP_ANALYSIS.md](GAP_ANALYSIS.md) |

## Install / build

Requires **Blood 0.0.26** and Clang 16+. The toolchain pin lives in
`package.blood` and `package.lock` has zero external dependencies.

```sh
blood check
blood lint src/
blood test --engine vm --all-reaching
blood build bloodstars.main -o blood-stars
```

Release binaries are attached to [v0.1.0](https://github.com/saboorsarem/blood-stars/releases/tag/v0.1.0):

| Asset | Description |
|---|---|
| `blood-stars-windows-x86_64.exe` | Windows x64 CLI |
| `blood-stars-linux-x86_64` | Linux x86-64 CLI |
| `star-history.svg` | Sample chart for `saboorsarem/Blood-Office` |
| `stars-badge.svg` | Sample `stars: 149` badge |
| `SHA256SUMS.txt` | SHA-256 checksums for all assets |

## Usage

```sh
# Default repo: saboorsarem/Blood-Office, writes star-history.svg
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# Offline from a fixed JSON fixture
blood-stars --input tests/fixtures/stars.json --style pulse --out pulse.svg

# Timeline axis (elapsed time since the first star)
blood-stars --repo saboorsarem/Blood-Office --axis timeline --out timeline.svg

# Compare two repositories on one chart
blood-stars --repo saboorsarem/Blood-Office --compare owner/other --out compare.svg

# Diff a date window
blood-stars --repo saboorsarem/Blood-Office --from 2026-12-28 --to 2026-12-29 --out range.svg

# Badge + JSON summary for automation
blood-stars --repo saboorsarem/Blood-Office --badge stars.svg --rank --json

# Fully offline from cache
blood-stars --repo saboorsarem/Blood-Office --offline --json
```

### Options

| Option | Meaning |
|---|---|
| `--repo OWNER/NAME` | Repository to chart (default `saboorsarem/Blood-Office`) |
| `--input PATH` | Read star timestamps from local JSON instead of fetching |
| `--out PATH` | Output SVG path, or `-` for stdout (default `star-history.svg`) |
| `--style STYLE` | `line`, `area`, `bars`, `pulse` (default `area`) |
| `--axis MODE` | `date` or `timeline` (default `date`) |
| `--title TEXT` | Chart title (default repository slug) |
| `--compare OWNER/NAME` | Overlay a second repository |
| `--from YYYY-MM-DD` | Keep stars on or after this UTC date |
| `--to YYYY-MM-DD` | Keep stars on or before this UTC date (whole day) |
| `--badge PATH` | Also write a shields-style SVG stars badge |
| `--rank` | Add GitHub stars rank to badge and JSON (approximate) |
| `--cache-dir DIR` | Offline cache directory (default `.blood-stars-cache`) |
| `--offline` | Use only cached JSON; never call GitHub |
| `--no-cache` | Do not read or write the cache |
| `--no-particles` | Disable decorative sparks |
| `--json` | Print a machine-readable JSON summary to stdout |
| `--version` | Print `blood-stars 0.1.0` |
| `--help`, `-h` | Show help |

Exit codes: `0` success, `1` runtime/input error, `2` is not used.

### Styles

| line | area | bars | pulse |
|---|---|---|---|
| <img src="docs/assets/style-line.svg" width="280" alt="line style"> | <img src="docs/assets/style-area.svg" width="280" alt="area style"> | <img src="docs/assets/style-bars.svg" width="280" alt="bars style"> | <img src="docs/assets/style-pulse.svg" width="280" alt="pulse style"> |

Timeline axis example:

<img src="docs/assets/style-timeline.svg" width="820" alt="timeline axis">

## GitHub API authentication

The GitHub stargazers endpoint currently requires authentication (unauthenticated
requests return `401 Requires authentication`). blood-stars resolves a token in
this order:

1. `GITHUB_TOKEN` environment variable
2. `GH_TOKEN` environment variable
3. `gh auth token` (if the GitHub CLI is installed and logged in)

If no token is available, live fetch fails with a clear message; use
`--offline` with a cache file or `--input` with a local JSON file.

The request is made with the system `curl` binary so the project stays pure
Blood with no FFI/TLS code. `curl` is present on Windows 10/11 and mainstream
Linux distributions. Only the `stargazers` (and optional search rank) endpoints
are called; the token is passed in an `Authorization` header and never written
to cache or output.

**GitHub Actions note:** the built-in `secrets.GITHUB_TOKEN` is an installation
token and receives `403` from the stargazers endpoint (observed in CI). For a
scheduled workflow, store a user-owned personal access token as a repository
secret (for example `BLOOD_STARS_TOKEN`, classic scope `public_repo`) and pass
it as `GITHUB_TOKEN`; see `docs/examples/star-history.yml`.

## Input JSON formats

`--input` accepts any of:

```json
{"repo":"saboorsarem/Blood-Office","fetched_at":"2026-12-30T00:00:00Z","count":2,"stars":["2026-12-26T21:56:14Z","2026-12-29T22:45:26Z"]}
```

```json
[{"starred_at":"2026-12-26T21:56:14Z","user":{"login":"someone"}}]
```

```json
["2026-12-26T21:56:14Z", 1798596697]
```

Timestamps may be ISO-8601 UTC strings (`Z`), `YYYY-MM-DD` dates, epoch
seconds, or epoch milliseconds. The cache written by blood-stars uses the
first object format.

## Embedding in a README

```markdown
![Star history](docs/star-history.svg)
```

or with a fixed width:

```html
<img src="docs/star-history.svg" width="1200" alt="Blood Office GitHub star history">
```

The SVG has explicit `width="1200" height="640"` and `viewBox`, so it scales
cleanly. For a badge:

```markdown
![stars](docs/stars-badge.svg)
```

To refresh automatically in your own repository, run blood-stars in a scheduled
workflow (see `docs/examples/star-history.yml`) and commit the
changed SVG. GitHub caches raw images for up to five minutes; press Ctrl+F5 to
see a fresh push immediately.

## Testing

```sh
blood test --engine vm --all-reaching     # 16 VM tests: parsing, dates, layout, SVG determinism
bash tests/integration.sh ./blood-stars   # CLI integration, XML/JSON validation, error paths
BLOOD_STARS_LIVE_TEST=1 bash tests/integration.sh ./blood-stars   # optional live check (user token)
```

CI runs the offline fixture integration suite. The live check was verified
locally with a user token (`gh auth token`); it is optional in CI because the
built-in Actions token gets `403` from the stargazers endpoint.

`tests/integration.sh` uses Python only to validate JSON/XML outputs and compare
fixture expectations; the binary itself has no Python dependency.

## Architecture

See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md). Source layout:

- `src/main.blood` — CLI parsing, loading, filtering, output, JSON summary
- `src/fetch.blood` — GitHub API via `curl`, token lookup, cache read/write
- `src/data.blood` — JSON parsing, sorting, cache serialization, filtering
- `src/timefmt.blood` — ISO-8601 parsing, civil date math, axis formatting
- `src/render.blood` — chart layout, Blood theme, four styles, badge rendering
- `src/*_tests.blood` — VM unit tests
- `tests/` — fixtures and shell integration test
- `docs/` — architecture, sample SVG outputs

## Limitations and roadmap

Honest status is tracked in [GAP_ANALYSIS.md](GAP_ANALYSIS.md):

- **PNG output**: not implemented in v0.1.0. A pure-Blood rasterizer + PNG
  encoder is feasible but deferred; v0.1.0 ships SVG only.
- **Native animated preview window**: blocked by the zero-FFI rule because
  Blood's `ui` packages require `allow_ffi`; deferred.
- **SVG animation**: static SVG with glow/pulse styling; no SMIL/CSS animation.
- **Rank**: approximate (`total_count + 1` from GitHub search for repos with
  more stars); optional and subject to GitHub search rate limits.
- **Live fetch dependency**: system `curl` plus a GitHub token. Offline and
  `--input` modes are fully native Blood.

## License

MIT © 2026 Saboor Sarem. See [LICENSE](LICENSE).
