## Assets

Releases ship **source only**: the GitHub source archives plus the documentation
and sample artwork below. Binaries are not attached — build them yourself with
Blood 0.0.30 (see the README "Install / build" section).

| Asset | Description |
|---|---|
| `star-history.svg` | Sample chart for `saboorsarem/Blood-Office` |
| `stars-badge.svg` | Sample stars badge |
| `README.md`, `LICENSE`, `CHANGELOG.md` | Documentation shipped with the release |
| `SHA256SUMS.txt` | SHA-256 checksums for the attached files |

Verify downloads with `sha256sum -c SHA256SUMS.txt` (Linux) or
`certutil -hashfile <file> SHA256` (Windows).

## Quick start

```sh
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
curl 'http://127.0.0.1:8787/v1/chart?repo=saboorsarem/Blood-Office&style=pulse'
curl 'http://127.0.0.1:8787/v1/chart?repo=saboorsarem/Blood-Office&format=json'
```

Embed on a site you host yourself (replace the host with your own; no public
deployment is claimed by this project):

```html
<img src="https://charts.example.com/v1/chart?repo=saboorsarem/Blood-Office&style=pulse"
     width="1200" alt="Blood Office GitHub star history">
```

Live GitHub fetch requires a token (`GITHUB_TOKEN`, `GH_TOKEN`, or
`gh auth login`) and the system `curl` binary. `--input` and `--offline` modes
are fully native, and `--serve --offline` answers from the on-disk cache without
touching the network.

## Known limits

- PNG rasterization is **blocked**: the endpoint serves SVG and JSON only.
- Release markers (`releases=1`) need one extra GitHub API call per chart.
- A `--serve --tls-cert`/`--tls-key` certificate chain must be a CA-issued leaf;
  self-signed chain building is not implemented.
