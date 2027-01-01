<p align="center">
  <strong>English</strong> · <a href="docs/readmes/README.es.md">Español</a> · <a href="docs/readmes/README.pt.md">Português</a> · <a href="docs/readmes/README.de.md">Deutsch</a> · <a href="docs/readmes/README.fr.md">Français</a> · <a href="docs/readmes/README.it.md">Italiano</a> · <a href="docs/readmes/README.nl.md">Nederlands</a> · <a href="docs/readmes/README.pl.md">Polski</a> · <a href="docs/readmes/README.cs.md">Čeština</a> · <a href="docs/readmes/README.hu.md">Magyar</a> · <a href="docs/readmes/README.tr.md">Türkçe</a> · <a href="docs/readmes/README.ru.md">Русский</a> · <a href="docs/readmes/README.ar.md">العربية</a> · <a href="docs/readmes/README.he.md">עברית</a> · <a href="docs/readmes/README.fa.md">دری</a> · <a href="docs/readmes/README.id.md">Bahasa Indonesia</a> · <a href="docs/readmes/README.ms.md">Bahasa Melayu</a> · <a href="docs/readmes/README.vi.md">Tiếng Việt</a> · <a href="docs/readmes/README.th.md">ไทย</a> · <a href="docs/readmes/README.hi.md">हिन्दी</a> · <a href="docs/readmes/README.ja.md">日本語</a> · <a href="docs/readmes/README.ko.md">한국어</a> · <a href="docs/readmes/README.zh-CN.md">简体中文</a> · <a href="docs/readmes/README.zh-TW.md">繁體中文</a>
</p>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/assets/icon-128.png">
    <source media="(prefers-color-scheme: light)" srcset="docs/assets/icon-light-128.png">
    <img src="docs/assets/icon-128.png" width="72" height="72" alt="blood-stars">
  </picture>
</p>

<h1 align="center">blood-stars</h1>

<p align="center">
  <img src="docs/assets/badges/version.svg" alt="release v0.3.0">
  <img src="docs/assets/badges/license.svg" alt="license MIT">
  <img src="docs/assets/badges/blood.svg" alt="written in Blood 0.0.30">
  <img src="docs/assets/badges/tests.svg" alt="36 VM tests passing">
  <img src="docs/assets/badges/endpoint.svg" alt="HTTP endpoint GET /v1/chart">
  <img src="docs/assets/badges/ffi.svg" alt="no FFI">
</p>

<p align="center">
  <img src="docs/assets/social-preview.png" alt="blood-stars — native, zero-FFI star-history charts for GitHub repositories, written in Blood" width="900">
</p>

<p align="center">
  One binary: a CLI that writes SVG, and a live <code>GET /v1/chart</code> endpoint you can embed in an
  <code>&lt;img&gt;</code> tag.
</p>

<p align="center">
  <img src="docs/star-history.svg" alt="Blood Office star history" width="900">
</p>

<p align="center"><sub>Real output for <code>saboorsarem/Blood-Office</code> — 154 stars, generated from GitHub star-count data on 2026-12-30.</sub></p>

## Start here

Try it in the browser — no install: **<https://saboorsarem.com/#live-chart>** (the same
`/v1/chart` logic, served from the site's edge function), or use the CLI:

```sh
blood build bloodstars.main -o blood-stars                                   # 1. build
./blood-stars --repo owner/name --out star-history.svg                      # 2. chart a repo
./blood-stars --serve --port 8787 && open 'http://127.0.0.1:8787/v1/chart?repo=owner/name'  # 3. or serve it live
./blood-stars --serve --tls-cert cert.pem --tls-key key.pem      # HTTPS on the same port
```

Prebuilt Linux and Windows binaries are attached to every release. Build needs
Blood 0.0.30 and Clang 16+; live fetching needs the `curl` binary at runtime.

Embed the result in any README with one line:

```html
<img src="https://your-host/v1/chart?repo=owner/name&amp;style=area" width="1200" alt="star history">
```

Everything else — endpoint parameters, themes, self-hosting, architecture — is
below or in [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

## Contents

- [Quick start](#quick-start)
- [What it does](#what-it-does)
- [Why blood-stars](#why-blood-stars)
- [How it works](#how-it-works)
- [Features](#features)
- [Install / build](#install--build)
- [Usage](#usage) · [Options](#options) · [Styles and themes](#styles-and-themes)
- [GitHub API authentication](#github-api-authentication)
- [Input JSON formats](#input-json-formats)
- [Embedding in a README](#embedding-in-a-readme)
- [Use it on your website](#use-it-on-your-website) (endpoint reference, snippets, deployment)
- [Testing](#testing) · [Architecture](#architecture) · [Limitations and roadmap](#limitations-and-roadmap) · [License](#license)

## Quick start

```sh
# Build (Blood 0.0.30 + Clang 16+, needs the curl binary at runtime for live fetches)
blood check && blood lint src/ && blood test --engine vm --all-reaching
blood build bloodstars.main -o blood-stars

# 1. A chart file for a README
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# 2. The live endpoint for a website
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
# <img src="http://127.0.0.1:8787/v1/chart?repo=saboorsarem/Blood-Office">
```

Two ways to use the same binary: the [CLI](#usage) writes SVG/JSON files, the
[live endpoint](#use-it-on-your-website) answers HTTP for `<img>` tags. Both
share one renderer, one cache format and one data parser.

## What it does

| | |
|---|---|
| **Charts** | Cumulative star history from real `starred_at` timestamps, drawn in four styles: `line`, `area` (default), `bars`, `pulse` |
| **Look** | One title, one subtitle, one large latest-count value, 3–5 hairline gridlines, five date labels, a red accent line and one end dot — nothing decorative |
| **Themes** | `blood` (default), `dark` (indigo), `light` — the same layout repainted, so light and dark README embeds both stay legible |
| **Axes** | UTC dates, or an elapsed timeline (`+Nh` / `D+N`) since the first star; optional log scale |
| **Overlays** | Several repositories on one chart (CLI `--compare`, endpoint `repo=...&repo=...`, up to 8) with a compact legend |
| **Extras** | Release-date markers, inclusive `--from`/`--to` windows, shields-style `stars: N` badge with optional rank, JSON summary |
| **Data** | Live from the GitHub REST API through system `curl` + a token, a local JSON file, or the on-disk cache (`--offline`) |
| **Endpoint** | `blood-stars --serve`: `GET /v1/chart` (SVG or JSON), `GET /health`, CORS, 10-minute response cache, JSON errors with real HTTP statuses |
| **Code** | Pure Blood: parsing, date math, layout, SVG serialization, query handling, HTTP server, caching, tests. No Rust, TypeScript, Node, Python runtime, browser, Electron or FFI |

## Why blood-stars

- **Pure Blood implementation** — every source file in `src/` is `.blood`;
  `package.lock` has zero dependencies.
- **Deterministic SVG** — the same data always produces byte-identical output,
  checked by VM tests and a byte-for-byte compare in the integration suite.
- **Embeds anywhere** — one static SVG with explicit `width`/`height`/`viewBox`,
  or one `<img>` URL against your own `--serve` instance. No JavaScript needed
  on the page.
- **Honest about the data** — the curve comes from actual stargazer timestamps;
  totals, date range and the latest count are all derived from them.
- **Works offline** — fetched star data is cached as JSON; `--input` reads a
  local fixture; `--offline` never touches the network, and `--serve --offline`
  answers HTTP from the cache alone.

## How it works

```
repo slug ──► fetch (curl + token)  ─┐
local JSON ─► parse_json            ─┼─► StarSeries ─► filter (--from/--to) ─► render_svg_all ─► SVG
cache file ─► read_cache            ─┘                                          └► summary_json ─► JSON
```

- `src/main.blood` — CLI parsing, `--serve` mode switch, JSON summary.
- `src/serve.blood` — HTTP/1.1 loopback server over `std.sys.Net`.
- `src/web.blood` — `/v1/chart` query parsing, response cache, error mapping.
- `src/render.blood` — layout, themes, four styles, badge.
- `src/fetch.blood`, `src/data.blood`, `src/timefmt.blood` — GitHub fetch,
  cache, JSON parsing, civil date math.

See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for the request path, cache
layers, error model and layout coordinates.

## Features

| Feature | Status |
|---|---|
| GitHub repo input (`owner/name`) | Yes |
| Local JSON input (cache object, stargazer array, timestamp array) | Yes |
| Live GitHub stargazer fetch | Yes, via system `curl` + token (see below) |
| Offline cache (`.blood-stars-cache/<owner>_<repo>.json`) | Yes |
| Styles: `line`, `area`, `bars`, `pulse` | Yes |
| Axis modes: `date`, `timeline` (elapsed time since first star) | Yes |
| Log-scale axis and release markers | Yes (endpoint: `logscale=1`, `releases=1`) |
| Themes: `blood`, `dark`, `light` | Yes (endpoint: `theme=...`) |
| Multi-repo overlay with legend | Yes (endpoint: repeated `repo=`, up to 8) |
| Total stars, date range, latest count | Yes |
| Compare two repos (`--compare`) | Yes |
| Date-range diff (`--from` / `--to`) | Yes |
| Badge SVG (`--badge`, optional `--rank`) | Yes |
| JSON summary (`--json`) | Yes |
| Live HTTP endpoint (`--serve`, `GET /v1/chart`) | Yes |
| Deterministic output | Yes |
| Minimal chart design | One layout for every style; no decorative particles, glows or panel gradients |
| Native window preview / PNG rasterizer | Blocked — see [GAP_ANALYSIS.md](GAP_ANALYSIS.md) |

## Install / build

Requires **Blood 0.0.30** and Clang 16+. The toolchain pin lives in
`package.blood` and `package.lock` has zero external dependencies.

```sh
blood check
blood lint src/
blood test --engine vm --all-reaching
blood build bloodstars.main -o blood-stars
```

> **Release status:** `v0.3.0` is the current release (web-first: the CLI plus
> the live endpoint). The earlier `v0.1.0` release and tag were removed on
> 2026-12-30 — that build shipped the CLI only and its Windows binary did not run
> on Windows. Releases ship source only — the GitHub source archives plus the
> files below — and binaries are built from the tag with the commands above:

| Asset | Description |
|---|---|
| `star-history.svg` | Sample chart for `saboorsarem/Blood-Office` |
| `stars-badge.svg` | Sample `stars: N` badge |
| `README.md`, `LICENSE`, `CHANGELOG.md` | Documentation shipped with the release |
| `SHA256SUMS.txt` | SHA-256 checksums for the attached files |

No deployment is claimed: `--serve` binds `127.0.0.1` by default and the embed
snippets below use a placeholder host you replace with your own.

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
| `--repo OWNER/NAME` | Repository to chart (required unless `--input` or `--serve`) |
| `--input PATH` | Read star timestamps from local JSON instead of fetching |
| `--out PATH` | Output SVG path, or `-` for stdout (default `star-history.svg`) |
| `--style STYLE` | `line`, `area`, `bars`, `pulse` (default `area`) |
| `--axis MODE` | `date` or `timeline` (default `date`) |
| `--theme THEME` | `blood`, `dark` or `light` (default `blood`) |
| `--legend POS` | `top-left`, `top-right`, `bottom-left`, `bottom-right`, `none` |
| `--logscale` | Logarithmic star axis |
| `--releases` | Draw vertical markers for the repository's releases |
| `--title TEXT` | Chart title (default repository slug) |
| `--compare OWNER/NAME` | Overlay a second repository |
| `--from YYYY-MM-DD` | Keep stars on or after this UTC date |
| `--to YYYY-MM-DD` | Keep stars on or before this UTC date (whole day) |
| `--badge PATH` | Also write a shields-style SVG stars badge |
| `--rank` | Add GitHub stars rank to badge and JSON (approximate) |
| `--cache-dir DIR` | Offline cache directory (default `.blood-stars-cache`) |
| `--offline` | Use only cached JSON; never call GitHub |
| `--no-cache` | Do not read or write the cache |
| `--no-particles` | Accepted for compatibility; the minimal design draws no decorative particles |
| `--json` | Print a machine-readable JSON summary to stdout |
| `--serve` | Run the HTTP chart endpoint (`GET /v1/chart`) |
| `--port N` | Port for `--serve` (default `8787`) |
| `--host ADDR` | IPv4 address to bind for `--serve` (default `127.0.0.1`) |
| `--cache-ttl SECONDS` | In-memory response cache TTL for `--serve` (default `600`) |
| `--allow-repo LIST` | Comma separated repos the server may chart (`owner/name` or `owner/*`) |
| `--tls-cert PATH` | PEM certificate chain; with `--tls-key`, `--serve` answers HTTPS itself |
| `--tls-key PATH` | PEM private key for `--tls-cert` |
| `--version` | Print `blood-stars 0.3.0` |
| `--help`, `-h` | Show help |

Exit codes: `0` success, `1` runtime/input error, `2` is not used.

### Styles and themes

All four styles share one minimal layout: a single title, a subtle subtitle, one
large value (the latest star count), three or four light horizontal gridlines,
five small date labels and a hairline baseline. No decorative particles, no
glow filters, no gradient panels — just the data line in the blood-red accent.

| line | area | bars | pulse |
|---|---|---|---|
| <img src="docs/assets/style-line.svg" width="280" alt="line style"> | <img src="docs/assets/style-area.svg" width="280" alt="area style"> | <img src="docs/assets/style-bars.svg" width="280" alt="bars style"> | <img src="docs/assets/style-pulse.svg" width="280" alt="pulse style"> |

Timeline axis example:

<img src="docs/assets/style-timeline.svg" width="820" alt="timeline axis">

Themes (same data, same layout):

| blood (default) | dark | light |
|---|---|---|
| <img src="docs/star-history.svg" width="260" alt="blood theme"> | <img src="docs/assets/theme-dark.svg" width="260" alt="dark theme"> | <img src="docs/assets/theme-light.svg" width="260" alt="light theme"> |

Overlay of two repositories with the log scale on:

<img src="docs/assets/preview-overlay.svg" width="820" alt="two repository overlay on a log scale">

Design tokens: background `#0a0a10`, text `#f5f6fa`, muted `#9aa3b8`, faint
`#6c7488`, accent `#e11d3a`, overlay series `#4cc9f0` / `#f5a524` / `#a855f7` /
`#22c55e` / `#f472b6` / `#38bdf8`. Only the CLI writes charts; the endpoint adds
`theme`, `legend`, `logscale` and `releases` as query parameters.

## GitHub star data and authentication

Star counts come from two public GitHub REST endpoints:

- `GET /repos/{owner}/{name}/stargazers/history` — weekly buckets with per-day
  star counts for the last 30 weeks. GitHub closed the public stargazer list in
  2026, so older per-star timestamps are no longer available to anyone.
- `GET /repos/{owner}/{name}` — the repository's real star count.

Stars older than the 30-week window become a flat baseline at the start of the
window, and the CLI prints a warning when a chart is drawn that way.

Both endpoints work without a token at 60 requests per hour per IP. A token
raises the limit and is resolved in this order:

1. `GITHUB_TOKEN` environment variable
2. `GH_TOKEN` environment variable
3. `gh auth token` (if the GitHub CLI is installed and logged in)

Requests are made with the system `curl` binary so the project stays pure
Blood with no FFI/TLS code. `curl` is present on Windows 10/11 and mainstream
Linux distributions. The token is written to a private curl config file in a
0700 temp directory and passed with `-K`, so it never appears in the process
arguments, and it is never written to cache or output.

On a public server, use a public-only token (classic `public_repo` or a
fine-grained read-only token) and restrict the repositories it will chart.

**GitHub Actions note:** the built-in `secrets.GITHUB_TOKEN` works for the
public history endpoints. For a scheduled workflow store a user-owned personal
access token as a repository secret (for example `BLOOD_STARS_TOKEN`) and pass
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

## Use it on your website

`blood-stars --serve` runs a self-contained HTTP endpoint in the same native
Blood binary — no Node, no serverless runtime, no third-party service. It turns
`GET /v1/chart` into an SVG (or a JSON summary) that any `<img>` tag can point
at.

```sh
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
# GET http://127.0.0.1:8787/v1/chart?repo=saboorsarem/Blood-Office&style=pulse
```

### Endpoint reference

| Route | Result |
|---|---|
| `GET /v1/chart` (alias `GET /chart`) | Chart SVG (`format=svg`, default) or JSON summary (`format=json`) |
| `GET /health`, `GET /` | `{"status": "ok", "service": "blood-stars", "version": "0.3.0"}` |

Query parameters:

| Parameter | Values | Default | Meaning |
|---|---|---|---|
| `repo` | `owner/name` | required | Repository to chart. Repeat it or comma-separate it (up to 8) to overlay several repos; the first is the primary series |
| `style` | `line`, `area`, `bars`, `pulse` | `area` | Chart style of the primary series |
| `theme` | `blood`, `dark`, `light` | `blood` | Palette |
| `timeline` | `1`, `0` | `0` | `1` draws elapsed time since the first star instead of UTC dates |
| `logscale` | `1`, `0` | `0` | Logarithmic y axis |
| `releases` | `1`, `0` | `0` | Dotted markers at the primary repository's release dates (live fetch only) |
| `legend` | `top-left`, `top-right`, `bottom-left`, `bottom-right`, `none` | `top-left` | Legend placement for multi-repo charts |
| `badge` | `1`, `0` | `0` | Return the compact `stars: N` SVG badge instead of the chart (single repo) |
| `from`, `to` | `YYYY-MM-DD` | none | Inclusive UTC date window |
| `title` | text, up to 120 chars | repo slug | Chart title |
| `format` | `svg`, `json` | `svg` | Response body type |
| `compare` | `owner/name` | none | Alias for a second `repo` |
| `axis` | `date`, `timeline` | `date` | Equivalent to `timeline=0/1` |

Unknown parameters (cache-busters such as `&cb=17`) are ignored. Every success
ships `Access-Control-Allow-Origin: *` and `Cache-Control: public, max-age=300`;
successful responses are also kept in a 10-minute in-memory cache (change it
with `--cache-ttl`).

### Error model

Failures never return a chart. The body is always JSON and the status is
meaningful:

| Status | `error` | When |
|---|---|---|
| 400 | `bad_param` | Unknown style/theme/legend/format, missing `repo`, bad date, `from` after `to` |
| 400 | `invalid_repo` | Slug is not `owner/name` |
| 400 | `too_many_repos` | More than 8 repositories |
| 404 | `not_found` | GitHub reports the repo as missing or private |
| 404 | `no_stars` | The repo (or the date window) has no stars |
| 404 | `not_found` (route) | Unknown path |
| 405 | `method_not_allowed` | Anything other than `GET`/`OPTIONS` |
| 429 | `rate_limited` | GitHub rate limit hit; add a token |
| 502 | `upstream_failed` | GitHub returned an error, or `curl` is unavailable |
| 503 | `no_data` | `--offline` server and no cached data for that repo |

Example body:

```json
{"error": "invalid_repo", "message": "invalid repository not-a-slug; expected owner/name"}
```

### Copy-paste snippets

Markdown image (single repo, default blood theme):

```markdown
![Star history](https://charts.example.com/v1/chart?repo=saboorsarem/Blood-Office)
```

HTML with an explicit size and a style:

```html
<img src="https://charts.example.com/v1/chart?repo=saboorsarem/Blood-Office&style=pulse"
     width="1200" alt="Blood Office GitHub star history">
```

Multi-repo overlay with a legend and a log scale:

```html
<img src="https://charts.example.com/v1/chart?repo=saboorsarem/Blood-Office&repo=saboorsarem/blood-stars&logscale=1&legend=top-right"
     width="1200" alt="Star history comparison">
```

Light/dark pair for a README (GitHub swaps by scheme):

```html
<picture>
  <source media="(prefers-color-scheme: dark)"
          srcset="https://charts.example.com/v1/chart?repo=saboorsarem/Blood-Office&theme=blood">
  <source media="(prefers-color-scheme: light)"
          srcset="https://charts.example.com/v1/chart?repo=saboorsarem/Blood-Office&theme=light">
  <img src="https://charts.example.com/v1/chart?repo=saboorsarem/Blood-Office&theme=blood"
       width="1200" alt="Blood Office GitHub star history">
</picture>
```

Badge:

```markdown
![stars](https://charts.example.com/v1/chart?repo=saboorsarem/Blood-Office&badge=1)
```

### A form that builds the URL

```html
<form id="chart-form">
  <input name="repo" value="saboorsarem/Blood-Office" placeholder="owner/name">
  <select name="style">
    <option>area</option><option>line</option><option>bars</option><option>pulse</option>
  </select>
  <select name="theme"><option>blood</option><option>dark</option><option>light</option></select>
  <label><input type="checkbox" name="logscale" value="1"> log scale</label>
  <label><input type="checkbox" name="timeline" value="1"> timeline</label>
  <button type="submit">Preview</button>
</form>
<img id="chart-preview" alt="Star history preview" width="1200">

<script>
  const API = "https://charts.example.com";           // your blood-stars --serve host
  const form = document.getElementById("chart-form");
  const preview = document.getElementById("chart-preview");
  function build() {
    const data = new FormData(form);
    const params = new URLSearchParams();
    for (const [key, value] of data.entries()) {
      if (value !== "" && value !== "0") params.set(key, value);
    }
    return API + "/v1/chart?" + params.toString();
  }
  function redraw() { preview.src = build(); }
  form.addEventListener("submit", event => { event.preventDefault(); redraw(); });
  form.addEventListener("change", redraw);
  redraw();
</script>
```

For the numbers behind the chart, fetch `format=json`:

```js
const res = await fetch(API + "/v1/chart?repo=saboorsarem/Blood-Office&format=json");
const { series } = await res.json();   // [{ repo, stars, first_star, last_star, span_days }]
```

### Deploying the endpoint

`blood-stars --serve` is a single static binary, so any host that can run a
long-lived process works. Nothing here is wired to a domain: pick your own base
URL and put it in the snippets above.

**Self-hosted (recommended, the only option that runs the binary as-is)**

| Host | How |
|---|---|
| VPS with systemd | `blood-stars --serve --port 8787 --cache-dir /var/lib/blood-stars`, unit file with `Environment=GITHUB_TOKEN=...`, then nginx or Caddy in front for TLS and `proxy_read_timeout` |
| Docker / Compose | Copy the Linux binary into a slim image, `CMD ["./blood-stars","--serve","--host","0.0.0.0","--port","8787"]`, mount a volume at `--cache-dir`, healthcheck `GET /health` |
| PaaS that runs containers (Fly.io, Render, Railway) | Same image, one exposed port, a persistent volume for the cache, and the token as a secret |
| Spare machine on a LAN | Bind `127.0.0.1` (the default) and publish it with Cloudflare Tunnel or Tailscale |

A minimal systemd unit:

```ini
[Service]
ExecStart=/usr/local/bin/blood-stars --serve --port 8787 --cache-dir /var/lib/blood-stars
Environment=GITHUB_TOKEN=ghp_xxx
Restart=always
User=bloodstars
```

**Edge (Cloudflare, Vercel, Netlify)**

These platforms run JavaScript/WASM functions, and their function runtimes do
not execute a Linux ELF binary, so they cannot host `--serve` directly. Two
honest options:

1. **Edge in front, binary behind.** Put Cloudflare in front of a small VPS or
   container (CDN caching + TLS) and let the origin run `blood-stars --serve`.
   Cloudflare Cache Rules can cache `/v1/chart*` at the edge; the endpoint
   already sends `Cache-Control: public, max-age=300`.
2. **Pre-render at build time, serve statically.** Run the CLI in CI
   (`blood-stars --repo owner/name --out public/charts/owner_name.svg`) and ship
   the SVG files with the static site; no runtime needed at all.
3. **Mirror it on the edge (what the demo site does).** `saboorsarem.com`
   answers `/v1/chart` from a Cloudflare Pages Function
   (`functions/v1/chart.js` in the site repo) that follows this endpoint's query
   contract, error codes and chart design in JavaScript, with a `GITHUB_TOKEN`
   secret on the Pages project. It is a companion mirror for the public page;
   the Blood binary remains the reference implementation.

Writing a Cloudflare Worker or Vercel Function that regenerates charts itself
would require rewriting the renderer in JavaScript/TypeScript, which this
project deliberately does not do (pure Blood, zero FFI). It is listed as
blocked in [GAP_ANALYSIS.md](GAP_ANALYSIS.md).

Operational notes for any deployment:

- Bind `127.0.0.1` (the default) and let a reverse proxy terminate TLS, or let
  blood-stars terminate TLS itself: `--tls-cert cert.pem --tls-key key.pem`
  serves HTTPS on the same port using Blood 0.0.30's `tls.awslc` backend
  (TLS 1.3, statically linked AWS-LC, no OpenSSL). The certificate must be a
  leaf issued by a CA — a self-signed CA certificate used as a leaf is rejected.
  Pass `--host 0.0.0.0` only when you mean to expose the port directly.
- A token (`GITHUB_TOKEN` or `GH_TOKEN`) is optional: without one GitHub allows
  60 requests per hour per IP and the endpoint answers `429` when the budget is
  spent. On a shared server use a public-only token, and add
  `--allow-repo "owner/name,owner/*"` to limit which repositories the endpoint
  will chart.
- Successful responses are cached in memory for `--cache-ttl` seconds (600 by
  default) and every repository is cached on disk under `--cache-dir`, so a
  restart keeps working; start with `--offline` to serve cached data only and
  never call GitHub.
- Each uncached request makes two GitHub calls per repository (star history and
  repository metadata) and is cached by the parsed parameters, so junk query
  strings cannot bypass the cache; failed lookups are cached for 60 seconds and
  a disk cache younger than six hours is reused without calling GitHub.

## Testing

```sh
blood test --engine vm --all-reaching     # 32 VM tests: parsing, dates, minimal layout, themes, endpoint params
bash tests/integration.sh ./blood-stars   # CLI integration, XML/JSON validation, error paths
BLOOD_STARS_LIVE_TEST=1 bash tests/integration.sh ./blood-stars   # optional live check (user token)
```

CI runs the offline fixture integration suite. The live check was verified
locally with a user token (`gh auth token`); it is optional in CI because the
built-in Actions token gets `403` from the stargazers endpoint.

`tests/integration.sh` uses Python only to validate JSON/XML outputs and compare
fixture expectations; the binary itself has no Python dependency.

## Architecture

See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for the request path, cache
layers, error model and renderer layout. Source layout:

- `src/main.blood` — CLI parsing, loading, filtering, output, JSON summary, `--serve`
- `src/fetch.blood` — GitHub API via `curl`, token lookup, cache read/write, releases
- `src/data.blood` — JSON parsing, sorting, cache serialization, filtering
- `src/timefmt.blood` — ISO-8601 parsing, civil date math, axis formatting
- `src/render.blood` — minimal layout, themes, four styles, legend/log scale/release markers, badge
- `src/web.blood` — `/v1/chart` query parsing, response cache, error mapping, JSON summary
- `src/serve.blood` — the `--serve` HTTP/1.1 loopback server over `std.sys.Net`
- `src/*_tests.blood` — 32 VM unit tests
- `tests/` — fixtures and the shell integration suite (CLI + HTTP endpoint)
- `docs/` — architecture, sample SVG outputs, example workflow

## Limitations and roadmap

Honest status is tracked in [GAP_ANALYSIS.md](GAP_ANALYSIS.md):

- **PNG output**: not implemented. A pure-Blood rasterizer + PNG encoder is
  feasible but deferred; the endpoint serves SVG and JSON only, and the site
  section disables its PNG button instead of faking it.
- **Native animated preview window**: blocked by the zero-FFI rule because
  Blood's `ui` packages require `allow_ffi`; deferred.
- **SVG animation**: static SVG only; no SMIL/CSS animation. The `pulse` style is a
  single static ring around the last point, not a moving effect.
- **Rank**: approximate (`total_count + 1` from GitHub search for repos with
  more stars); optional and subject to GitHub search rate limits.
- **Live fetch dependency**: system `curl`; a GitHub token is optional (public
  endpoints, 60 requests per hour per IP). Offline and `--input` modes are fully
  native Blood.
- **TLS**: `--tls-cert/--tls-key` uses Blood's `tls.awslc`, which the toolchain
  marks early and unaudited — fine for a chart endpoint, not for secrets.
- **30-week window**: GitHub only publishes weekly star buckets for the last 30
  weeks. Longer histories start from a baseline count, not real timestamps.

## Brand assets

| File | Use |
|---|---|
| `docs/assets/icon-1024.png`, `icon-512.png`, `icon-256.png`, `icon-128.png`, `icon-64.png`, `icon-32.png` | App icon for dark backgrounds: transparent, droplet, orbit, spark and glowing red frame |
| `docs/assets/icon-light-1024.png`, `icon-light-512.png`, `icon-light-256.png`, `icon-light-128.png`, `icon-light-64.png`, `icon-light-32.png` | The same mark tuned for light backgrounds (denser red, crisper edges). The README header swaps between the two with `<picture>` |
| `docs/assets/favicon.ico` | Favicon |
| `docs/assets/social-preview.png` | 1280x640 social card / README banner (icon, wordmark, tagline) |

The mark is transparent, drawn in the chart palette (#ff4d63 highlight, #e11d3a accent, #8c1024 deep red), so it sits on any background; the light variants raise the mid-tone opacity for white pages.

## License

MIT © 2026 Saboor Sarem. See [LICENSE](LICENSE).
