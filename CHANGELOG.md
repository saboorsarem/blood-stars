# Changelog

All notable changes to `blood-stars` are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and this project uses
[Semantic Versioning](https://semver.org/).

## [0.1.0] — 2026-12-30

First public release. Pure Blood 0.0.26, zero FFI, zero external packages.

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
