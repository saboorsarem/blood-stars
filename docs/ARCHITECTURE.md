# Architecture

`blood-stars` is a single-package Blood 0.0.29 CLI with zero external package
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
        ├─ fresh disk cache (<6h, fetch.load_repo) → serve it without calling GitHub
        ├─ fetch.fetch_github
        │     ├─ token(): GITHUB_TOKEN → GH_TOKEN → `gh auth token` (optional)
        │     ├─ curl -K <0700 config> https://api.github.com/repos/{repo}/stargazers/history
        │     │       weekly buckets → data.series_from_history → per-day timestamps
        │     ├─ curl https://api.github.com/repos/{repo} → stargazers_count
        │     ├─ stars older than 30 weeks become a baseline at the window start (warning)
        │     └─ cache JSON on success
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

## Renderer layout (minimal design)

Every style shares one canvas: `1200 x 640` by default, with the plot area at
`left 72`, `right width-40`, `top 132`, `bottom height-68`.

| Element | Where | Notes |
|---|---|---|
| Title | `(40, 58)`, 25px, 650 weight | the only heading; title text or the repo slug |
| Subtitle | `(40, 82)`, 13px muted | `repo · N stars · first → last` |
| Latest value | right-aligned `(right, 60)`, 32px | the star count, with a 10px `STARS` caption |
| Legend | `(left, top-16)` or a bottom corner when asked | only drawn when more than one series is present |
| Grid | 3–5 horizontal hairline rules at `stroke-opacity 0.07` | no vertical rules, no chart junk |
| Baseline | one 1px rule at the plot bottom | replaces the old framed axes |
| X labels | 5 ticks, 11px | first label left-aligned, last right-aligned, no tick marks |
| Series | 2.5px accent line, 2px overlay lines | the primary series also gets the subtle `areaGrad` fill for `area`/`pulse` |
| End marker | one 4.5px dot per series | `pulse` adds a single 11px ring instead of the old multi-ring sweep |
| Bars | up to 24 flat accent bars, `rx=2` | no gradient, no highlight strip |
| Release markers | dashed `2 6` hairlines at 0.22 opacity | only inside the visible window, max 16 |
| Footer | right-aligned 10px `blood-stars · style` | plus `· LOG SCALE` when log scale is on |

Dropped on purpose: random sparkle dots, `feGaussianBlur` glow, drop-shadow
filters, the gradient background and panel, the framed latest-count pill, and
the vertical/horizontal axis caption rows. Themes still repaint the same layout
through `apply_theme` (`blood` default, `dark` indigo, `light`), so light and
dark README embeds stay legible.

`--no-particles` is still accepted by the CLI but no longer changes anything,
because nothing decorative is drawn.

## Live endpoint (`--serve`)

`blood-stars --serve` turns the same binary into an HTTP/1.1 server; there is no
second executable because a Blood package has exactly one entry point.

### Request path

```
std.sys.Net.listen(SocketAddr.v4(host, port), backlog 64)
  └─ accept loop            src/serve.blood
       ├─ read_request      recv until CRLFCRLF (16 KiB ceiling)
       ├─ route              /health | / | /v1/chart | /chart
       │    └─ handle_chart  src/web.blood
       │         ├─ parse_query      tag/value pairs -> ChartRequest
       │         ├─ cache_lookup     10 min in-memory hit -> replay
       │         ├─ load_series      fetch.load_repo per repo (+ date window)
       │         ├─ render_svg_all   src/render.blood (N series overlay)
       │         └─ summary_json     format=json body
       └─ http_text          status line, CORS, Content-Length, Cache-Control
```

### Cache layers

1. **In-memory response cache** — keyed by the exact query string, TTL
   `--cache-ttl` (600 s), max 128 entries with oldest-first eviction. Only 200
   responses are stored, and nothing is stored in `--offline` mode (a cache is
   pointless when the disk cache already answers).
2. **On-disk star cache** — `.blood-stars-cache/<owner>_<repo>.json` written by
   `fetch.write_cache` after a live fetch; `--offline` reads it and never calls
   GitHub.
3. **HTTP cache headers** — `Cache-Control: public, max-age=300` on success,
   `no-store` on errors, plus `Access-Control-Allow-Origin: *` so a browser can
   embed the SVG from another origin.

### Error model

`RequestError` (parse/validation) and `FetchError` (upstream/data) are both
mapped to `Response { status, content_type, body }` with a JSON body
`{"error": "<code>", "message": "<text>"}`:

| Source | Status | `error` |
|---|---|---|
| unknown style/theme/legend/format, missing `repo`, bad date, `from > to` | 400 | `bad_param` |
| slug fails `valid_repo_slug` | 400 | `invalid_repo` |
| more than 8 repos | 400 | `too_many_repos` |
| GitHub 404/451 in the curl message | 404 | `not_found` |
| `FetchError.NoStars` or an empty date window | 404 | `no_stars` |
| GitHub 403 or "rate limit" in the message | 429 | `rate_limited` |
| `ProcessFailed`, `BadResponse`, any other HTTP code | 502 | `upstream_failed` |
| `CacheMissing` under `--offline` | 503 | `no_data` |
| non-GET/HEAD (OPTIONS answers 200) | 405 | `method_not_allowed` |
| any other path | 404 | `not_found` |

Ordering matters: `403`/rate-limit is checked before the `404` rule so a
rate-limited response is never reported as a missing repository.

### Rendering options behind the query string

`render_svg_all(series_list, opts)` is the single renderer; `render_svg(series,
compare, opts)` remains as a two-series wrapper. `ChartOptions` carries `theme`,
`legend`, `logscale` and `releases` so the CLI and the endpoint share one code
path. Themes are applied as a deterministic palette substitution over the base
Blood colours (`apply_theme`), which keeps the frozen layout byte-identical for
the default theme. Log scaling maps values through `log10(v+1)` with its own
grid; release markers are drawn only inside the visible date window (max 16).

### Tests

- `src/web_tests.blood` — URL decoding, every parameter, every rejection
  message, all error-status mappings, TTL and eviction, JSON summary, health
  payload.
- `src/serve_tests.blood` — HTTP envelope (status line, headers, CORS).
- `tests/integration.sh` section 8 — starts the real binary with
  `--serve --offline --cache-dir tests/fixtures/web-cache`, polls `/health`,
  then curls `/v1/chart` (SVG, JSON, badge, multi-repo, alias) and every error
  class through the socket, checking status, content type and body.

## Tests and CI

- **VM unit tests (32):** time parsing/round-trip/rejection; JSON shapes/cache
  round-trip/filter/slug validation; render determinism, labels, styles,
  timeline, compare, badge, XML escaping; cache path and error messages;
  endpoint query parsing, cache TTL/eviction, error mapping, HTTP envelope;
  minimal-layout assertions (no glow/sparkle/filter markup, one end dot per
  series, legend hidden for a single series, theme repaint, log grid).
- **Integration (`tests/integration.sh`):** version/help; fixture chart with
  deterministic byte compare; XML parse and key-element assertions; badge;
  all styles/axes; offline cache + compare JSON delta; date-range count computed
  independently in Python; stdout mode; error paths; the `--serve` endpoint
  over a real loopback socket (SVG/JSON/badge/multi-repo and 400/404/503
  error bodies); optional live fetch/cache.
- **Linux CI:** Ubuntu runner, install Clang/lld + Blood 0.0.29 via official
  installer, lock, check, lint, VM tests, build, integration, live check with
  `GITHUB_TOKEN`, upload binary artifact.
- **Windows CI:** Windows runner, ensure LLVM/Clang on PATH, install Blood
  0.0.29, same gates, native build, integration with `.exe`, upload artifact.
- **Release:** tag `v*` builds both binaries, runs tests, assembles release
  directory with binaries, `star-history.svg`, `stars-badge.svg`, README,
  LICENSE, CHANGELOG and `SHA256SUMS.txt`, then creates/updates GitHub release.

## Build constraints

- Blood 0.0.29 pinned in `package.blood`; `package.lock` has zero dependencies.
- No C/Rust/TypeScript/Node/FFI sources in the repository.
- Linux build requires Clang 16+ and lld; Windows build requires Clang/LLVM +
  MSVC Build Tools/Windows SDK (GitHub `windows-latest` provides both).
- CI uses `blood pkg lock`, `blood check`, `blood lint src/`,
  `blood test --engine vm --all-reaching`, `blood build bloodstars.main`.
