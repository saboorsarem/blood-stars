<p align="center">
  [English](../../README.md) · [Español](README.es.md) · [Português](README.pt.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Čeština](README.cs.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [עברית](README.he.md) · [دری](README.fa.md) · [Bahasa Indonesia](README.id.md) · [Bahasa Melayu](README.ms.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · **繁體中文**
</p>

# blood-stars

用 Blood 撰寫的 Star 歷史圖表產生器 — CLI、SVG、即時 HTTP 端點，零 FFI。

依真實的 `starred_at` 時間戳繪製 GitHub Star 的累計歷史，支援四種樣式（line、area、bars、pulse）、三套主題、可選對數刻度、多倉庫疊加與星標徽章。

## 快速開始

```sh
# 寫出圖表檔案
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# 即時 HTTP 端點
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
```

`GET /v1/chart` 回傳 SVG 或 JSON；`GET /health` 回傳狀態。

- [完整文件（英文）](../../README.md)
- [授權條款](../../LICENSE)
