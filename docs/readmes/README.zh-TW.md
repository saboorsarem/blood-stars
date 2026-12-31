<p align="center">
  <a href="README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt.md">Português</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.cs.md">Čeština</a> · <a href="README.hu.md">Magyar</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.ru.md">Русский</a> · <a href="README.ar.md">العربية</a> · <a href="README.he.md">עברית</a> · <a href="README.fa.md">دری</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.ms.md">Bahasa Melayu</a> · <a href="README.vi.md">Tiếng Việt</a> · <a href="README.th.md">ไทย</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.zh-CN.md">简体中文</a> · <strong>繁體中文</strong>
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
