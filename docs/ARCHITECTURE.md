# Architecture

`blood-stars` is a single-package Blood 0.0.26 CLI with zero external package
dependencies. It fetches or reads star timestamps, normalizes them to Unix
seconds, lays out a 1200×640 SVG chart using integer/tenth-pixel math, and
writes deterministic output.

## Module map

| File | Namespace | Responsibility |
|---|---|---|
| `src/main.blood` | `bloodstars` | CLI parsing, load orchestration, date-range filtering, output writing, JSON summary, help/version, exit codes |
| `src/fetch.blood` | `bloodstars.fetch` | Token resolution, `curl` invocation, pagination, cache read/write, rank lookup, error messages |
| `src/data.blood` | `bloodstars.data` | JSON parsing with `std.json.Cursor`, timestamp normalization/sorting, cache serialization, range filter, slug validation |
| `src/timefmt.blood` | `bloodstars.timefmt` | ISO-8601 parsing, civil-date conversions, UTC formatting for axes/header/cache |
| `src/render.blood` | `bloodstars.render` | Theme constants, layout geometry, grid/axes, four chart styles, comparison overlay, badge SVG |
| `src/*_tests.blood` | matching namespace | VM unit tests colocated with modules |
| `tests/integration.sh` | — | Shell integration: CLI behavior, XML/JSON validation, determinism, error paths, optional live check |
| `tests/fixtures/` | — | Deterministic small fixture, compare fixture, real 149-star Blood-Office fixture |

## Data flow

```
CLI args
  │
  ├─ --input PATH ──► Fs.read_text ──► data.parse_json ──► StarSeries {repo, stars: Vec<i64>}
  │
  └─ --repo OWNER/NAME
        ├─ default: fetch.fetch_github
        │     ├─ token(): GITHUB_TOKEN → GH_TOKEN → `gh auth token`
        │     ├─ curl -sS -f -H "Accept: application/vnd.github.star+json"
        │     │       https://api.github.com/repos/{repo}/stargazers?per_page=100&page=N
        │     ├─ data.parse_json(page) → collect timestamps
        │     └─ stop when page has <100 entries; sort; cache JSON on success
        └─ --offline or fetch failure: fetch.read_cache (JSON cache)
  │
  ├─ optional --compare: same load path for second repo
  ├─ optional --from/--to: data.filter_range (inclusive UTC bounds)
  ├─ optional --rank: fetch.fetch_rank (GitHub search total_count + 1)
  │
  ├─ render.render_svg(series, compare?, ChartOptions)
  │     └─ returns deterministic SVG string (no timestamps/random state)
  ├─ render.render_badge(count, rank?) ──► badge SVG string
  └─ write SVG/badge to files or stdout; optionally print JSON summary
```

## Rendering design

- **Canvas:** 1200×640 SVG with explicit `width`, `height`, `viewBox`; rounded
  outer panel, inner translucent panel, radial red glow, linear background.
- **Layout:** plot bounds `left=86`, `right=width-44`, `top=188`,
  `bottom=height-100`; y-axis "nice" step chosen from a fixed candidate table
  so the chart has at most ~5 y intervals.
- **Geometry:** all coordinates are computed as integer tenths of a pixel
  (`i64`), formatted as `whole.tenths`; avoids floating-point non-determinism
  and keeps SVG compact.
- **Curve:** cumulative step curve: for each star, horizontal segment at count
  `i`, vertical step to `i+1`; start at `(t_min, 0)`, end at last timestamp.
  A single SVG path with round joins/caps plus a blurred glow underlay.
- **Styles:**
  - `area`: glow line + gradient area fill + endpoint marker.
  - `line`: glow line + endpoint marker, no fill.
  - `bars`: up to 32 cumulative buckets across the time range, rounded bars with
    gradient fill and a hot top cap; respects date/timeline axis labels.
  - `pulse`: area + concentric pulse rings at roughly ten evenly spaced stars +
    endpoint marker.
- **Axes:** 5 x ticks. `date` labels use `Mon DD HH:MM` for spans ≤4 days and
  `Mon DD` otherwise; `timeline` labels show elapsed hours (`+Nh`) or days
  (`D+N`) since the first star. Caption switches accordingly.
- **Header:** droplet logo, title, repo · count · date range, latest-count pill
  with date. Comparison adds legend pills in red (primary) and cyan (compare).
- **Determinism:** sparks use fixed modular arithmetic seeded from star count;
  no clock/random calls in render; same input bytes → same SVG bytes.
- **XML safety:** all text interpolated into SVG passes through `escape_xml`
  (byte-wise UTF-8 safe; escapes `& < > " '`).
- **Badge:** shields-style flat 20px SVG with label `stars` and value `N` or
  `N · rank #R`; width computed from value length.

## Data formats and caching

- `StarSeries` holds `repo: str` and `stars: Vec<i64>` (Unix seconds, UTC,
  sorted ascending). Duplicate timestamps are preserved.
- `parse_json` accepts:
  - cache object: `{repo, fetched_at, count, stars:[ISO...]}`;
  - GitHub stargazer array: `[{starred_at: ISO, user: {...}}]`;
  - plain array of ISO strings, `YYYY-MM-DD` dates, epoch seconds or epoch
    milliseconds (values ≥ 1e11 treated as milliseconds).
- Cache path: `<cache-dir>/<owner>_<repo>.json`; default
  `.blood-stars-cache`. `--offline` requires cache; `--no-cache` bypasses both
  read and write. Live fetch writes cache on success; live failure falls back
  to cache with a warning (unless `--no-cache`).
- Cache JSON uses `fetched_at` from `std.sys.Clock.wall()`, never embedded in
  the chart (keeps chart output deterministic).

## Networking and security

- Live GitHub access uses `std.sys.Process.run` with `curl` arguments, a
  45-second timeout and `--max-time 30` per request. No FFI, no TLS code in
  this repository.
- Token precedence: `GITHUB_TOKEN`, `GH_TOKEN`, `gh auth token`; only passed as
  a curl header argument, never logged, cached, or emitted in JSON/SVG.
- `valid_repo_slug` restricts input to `owner/name` with `[A-Za-z0-9._-]` and
  exactly one slash before interpolation into API URLs and cache filenames.
- `--input` data is strictly parsed with `std.json.Cursor` (RFC 8259); bad
  shapes/timestamps produce explicit errors and exit code 1.
- Output paths create parent directories; SVG/badge text is generated locally.

## Tests and CI

- **VM unit tests (16):** time parsing/round-trip/rejection; JSON shapes/cache
  round-trip/filter/slug validation; render determinism, labels, styles,
  timeline, compare, badge, XML escaping; cache path and error messages.
- **Integration (`tests/integration.sh`):** version/help; fixture chart with
  deterministic byte compare; XML parse and key-element assertions; badge;
  all styles/axes; offline cache + compare JSON delta; date-range count computed
  independently in Python; stdout mode; error paths; optional live fetch/cache.
- **Linux CI:** Ubuntu runner, install Clang/lld + Blood 0.0.26 via official
  installer, lock, check, lint, VM tests, build, integration, live check with
  `GITHUB_TOKEN`, upload binary artifact.
- **Windows CI:** Windows runner, ensure LLVM/Clang on PATH, install Blood
  0.0.26, same gates, native build, integration with `.exe`, upload artifact.
- **Release:** tag `v*` builds both binaries, runs tests, assembles release
  directory with binaries, `star-history.svg`, `stars-badge.svg`, README,
  LICENSE, CHANGELOG and `SHA256SUMS.txt`, then creates/updates GitHub release.

## Build constraints

- Blood 0.0.26 pinned in `package.blood`; `package.lock` has zero dependencies.
- No C/Rust/TypeScript/Node/FFI sources in the repository.
- Linux build requires Clang 16+ and lld; Windows build requires Clang/LLVM +
  MSVC Build Tools/Windows SDK (GitHub `windows-latest` provides both).
- CI uses `blood pkg lock`, `blood check`, `blood lint src/`,
  `blood test --engine vm --all-reaching`, `blood build bloodstars.main`.
