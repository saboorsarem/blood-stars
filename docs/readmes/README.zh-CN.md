<p align="center">
  <a href="README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt.md">Português</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.cs.md">Čeština</a> · <a href="README.hu.md">Magyar</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.ru.md">Русский</a> · <a href="README.ar.md">العربية</a> · <a href="README.he.md">עברית</a> · <a href="README.fa.md">دری</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.ms.md">Bahasa Melayu</a> · <a href="README.vi.md">Tiếng Việt</a> · <a href="README.th.md">ไทย</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <strong>简体中文</strong> · <a href="README.zh-TW.md">繁體中文</a>
</p>

# blood-stars

用 Blood 编写的 Star 历史图表生成器 — CLI、SVG、实时 HTTP 端点，零 FFI。

根据真实的 `starred_at` 时间戳绘制 GitHub Star 的累计历史，支持四种样式（line、area、bars、pulse）、三套主题、可选对数刻度、多仓库叠加和星标徽章。

## 快速开始

```sh
# 写出图表文件
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# 实时 HTTP 端点
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
```

`GET /v1/chart` 返回 SVG 或 JSON；`GET /health` 返回状态。

- [完整文档（英文）](../../README.md)
- [许可证](../../LICENSE)
