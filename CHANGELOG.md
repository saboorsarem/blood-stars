# Changelog

All notable changes to `blood-stars` are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and this project uses
[Semantic Versioning](https://semver.org/).

## [Unreleased]

### Added

- Native HTTPS: `--serve --tls-cert cert.pem --tls-key key.pem` terminates TLS
  1.3 itself through Blood 0.0.28's `tls.awslc` backend (statically linked
  AWS-LC), read through `tls.io`. No reverse proxy required; the certificate
  chain must be a CA-issued leaf.

- Star data now comes from `GET /repos/{owner}/{name}/stargazers/history` (weekly
  buckets of daily counts for the last 30 weeks) plus `GET /repos/{owner}/{name}`
  for the real total, so the 5,000-star pagination ceiling is gone and charts
  work for any public repository, not only ones you own. Older stars become a
  flat baseline and the CLI prints a warning.
- CLI option parity with the endpoint: `--theme`, `--legend`, `--logscale`,
  `--releases`. `--repo` is now required (or `--input` / `--serve`); the
  personal default repository is gone and running bare prints help.
- `--allow-repo LIST` (and `ServeOptions.allow`) restricts which repositories
  `--serve` will chart: exact slugs or `owner/*` prefixes; others get
  `403 repo_not_allowed`.
- A fresh on-disk cache (under six hours old) is served without calling GitHub;
  a live fetch only happens when the cache is older or missing.
- `action.yml`: composite GitHub Action that builds blood-stars and renders a
  chart from workflow inputs.
- `Dockerfile` (multi-stage) and `.dockerignore` for `docker run` deployments;
  macOS binaries are attached to releases.
- README "Start here" block, refreshed data-source and authentication sections,
  updated option table and test badge.

### Changed

- `HEAD` requests now return headers only (no body). CORS advertises
  `GET, HEAD, OPTIONS`.
- The response cache is keyed by the parsed, normalised parameters, so junk
  query strings (`&cb=17`) can no longer bypass it; failed responses are cached
  for 60 seconds.
- The GitHub token is written to a curl config file inside a 0700 temp directory
  and passed with `-K` instead of appearing in the process arguments.

- Project icon set in `docs/assets/`: `icon-1024.png` down to `icon-32.png`
  (droplet, orbit and spark mark) with a transparent background that keeps the
  glowing red frame, a multi-size `favicon.ico`, and a 1280x640
  `social-preview.png` built from the icon, the wordmark and the tagline.
- Light-mode icon variants (`icon-light-*.png`): denser red and crisper edges so
  the mark reads on white; the README header picks the right one with `<picture>`
  based on the viewer's colour scheme.
- Self-hosted flat badges in `docs/assets/badges/` (release, license, Blood
  version, VM tests, endpoint, no FFI) so the README needs no external badge
  service.
- Theme previews in `docs/assets/theme-dark.svg`, `theme-light.svg` and a
  two-repository log-scale sample in `docs/assets/preview-overlay.svg`.
- README restructured: centred logo and badge row, table of contents, a "What it
  does" matrix, "How it works" pipeline, a themes table and the design tokens.

### Changed

- Minimal chart redesign: one shared layout for all four styles — a single
  title, a subtle subtitle, one large latest-count value, three to five light
  horizontal gridlines, five small x labels, a hairline baseline and one end
  dot per series. Removed the decorative sparkles, glow and drop-shadow
  filters, the gradient background and panel, the framed count pill, and the
  axis caption rows.
- `pulse` is now the accent line with a single ring around the last point, and
  `bars` draws up to 24 flat accent bars with no gradient or highlight strip.
- The legend is a flat dot-and-label row, drawn only when more than one series
  is present, and sits between the subtitle and the plot (or in a bottom
  corner when asked).
- Logarithmic scaling now uses an interpolated log2 mapping, so intermediate
  values land between the powers-of-ten grid lines instead of pinning to the top.
- `--no-particles` is still accepted but no longer changes the output.

### Added

- Deployment guide in the README: systemd, Docker/PaaS and LAN-plus-tunnel
  self-hosting for `blood-stars --serve`, plus the two honest edge options
  (CDN in front of a self-hosted origin, or pre-rendering SVG files with the
  CLI in CI). Edge function hosting itself is recorded as blocked.
- Five more VM tests (32 total) covering the minimal layout, legend visibility
  and position, log grid, release markers and theme repaint.
- Regenerated `docs/star-history.svg`, `docs/stars-badge.svg` and the four
  style previews in `docs/assets/` from the 149-star Blood Office snapshot.

## [0.2.0] — 2026-12-30

Web-first release: the live chart endpoint, the renderer additions that back it,
and the documentation for self-hosting it. The withdrawn `0.1.0` artifacts stay
unpublished; the CLI ships inside this release.

PNG rasterization remains **blocked** (see
[GAP_ANALYSIS.md](GAP_ANALYSIS.md)) — the endpoint serves SVG and JSON only, and
no deployment URL is claimed: point the embed snippets at your own host.

### Added

- `blood-stars --serve` (with `--port`, `--host`, `--cache-ttl`): a pure-Blood
  HTTP/1.1 server over `std.sys.Net`, so the endpoint ships inside the existing
  binary with zero FFI and no second entry point.
- `GET /v1/chart` (alias `GET /chart`) returning an SVG chart or a JSON summary,
  plus `GET /health`.
- Query parameters `repo` (repeatable or comma-separated, up to 8),
  `style`, `theme` (`blood`/`dark`/`light`), `timeline`, `logscale`, `releases`,
  `legend` (four corners or `none`), `badge`, `from`, `to`, `title`, `compare`
  and `format` (`svg`/`json`).
- Multi-repo overlay charts (`render.render_svg_all`) with a positioned legend
  and per-series colours.
- Logarithmic y axis with a powers-of-ten grid, and release-date markers from
  `GET /repos/{owner}/{name}/releases`.
- Error model: JSON `{"error","message"}` bodies with 400 `bad_param` /
  `invalid_repo` / `too_many_repos`, 404 `not_found` / `no_stars`,
  405 `method_not_allowed`, 429 `rate_limited`, 502 `upstream_failed`,
  503 `no_data`.
- Response caching: 10-minute in-memory cache (128 entries, configurable), the
  existing on-disk star cache, and `Cache-Control: public, max-age=300` with
  permissive CORS headers.
- A companion live chart generator section (`#live-chart`) for the project website
  (kept in the site repository, not in this one) with
  repo rows, every endpoint control, live preview, JSON summary, copy buttons
  for `<img>`/Markdown/`<picture>` snippets, JSON/CSV download, and a share
  link. The PNG button stays disabled and is labelled as not implemented.
- Docs: README "Use it on your website" (endpoint reference, parameters, error
  table, snippets, form script, deployment guide, token/rate-limit notes) and an
  endpoint section in `docs/ARCHITECTURE.md`.
- Tests: 11 new VM tests (27 total) covering query parsing, error mapping, cache
  TTL/eviction, JSON summary and the HTTP envelope, plus an HTTP section in
  `tests/integration.sh` that drives the real server over a loopback socket.

## [0.1.0] — 2026-12-30 (release withdrawn)

**The `v0.1.0` GitHub release and tag were deleted on 2026-12-30.** The build
shipped the CLI only, and its Windows binary did not run on Windows. The web
endpoint (`blood-stars --serve`, `GET /v1/chart`) is the next release path; it
ships as `0.2.0` once CI is green and reviewed. Nothing from this list is
retracted — only the published artifacts are gone, and the CLI stays in the
codebase.

Pure Blood 0.0.26, zero FFI, zero external packages.

### Added

- Native CLI `blood-stars` with `--repo`, `--input`, `--out`, `--style`,
  `--axis`, `--title`, `--compare`, `--from`, `--to`, `--badge`, `--rank`,
  `--cache-dir`, `--offline`, `--no-cache`, `--no-particles`, `--json`,
  `--version` and `--help`.
- GitHub stargazer fetching with pagination (100 per page), token lookup from
  `GITHUB_TOKEN`, `GH_TOKEN`, or `gh auth token`, and an offline JSON cache
  under `.blood-stars-cache/<owner>_<repo>.json`.
- Local JSON input supporting cache objects, GitHub stargazer arrays, and plain
  ISO/epoch timestamp arrays.
- Blood-themed deterministic SVG renderer: dark gradient panel, blood-red
  accent `#e11d3a`, area gradient, glow filter, droplet mark, subtle sparks,
  grid, latest-count pill, footer metadata, and four styles (`line`, `area`,
  `bars`, `pulse`).
- Date axis and elapsed-time timeline axis, optional comparison overlay for a
  second repository, and inclusive date-range filtering.
- Shields-style SVG badge (`stars: N`) with optional approximate GitHub rank
  (`stars: N · rank #M`).
- JSON summary output for automation.
- 16 VM unit tests (date parsing, JSON shapes, cache round-trip, rendering
  determinism, styles, comparison, badge, XML escaping) and a shell integration
  suite with XML/JSON validation and error-path checks.
- GitHub Actions CI for Linux and Windows (check, lint, tests, native build,
  integration smoke test) and a tag-driven release workflow publishing binaries,
  sample SVG, badge SVG and `SHA256SUMS.txt`.
- Documentation: README with embedded chart and examples, architecture notes,
  gap analysis, MIT license.
- Sample chart for `saboorsarem/Blood-Office` (149 stars) in
  `docs/star-history.svg`, style variants in `docs/assets/`, and badge in
  `docs/stars-badge.svg`.

### Known limitations

- SVG only; pure-Blood PNG rasterization is deferred (see `GAP_ANALYSIS.md`).
- Live fetch requires system `curl` and a GitHub token because the GitHub
  stargazers endpoint requires authentication.
- No native preview window; Blood's `ui` packages require FFI, which conflicts
  with the zero-FFI rule for this project.
- Rank is approximate and depends on GitHub's search API rate limit.
