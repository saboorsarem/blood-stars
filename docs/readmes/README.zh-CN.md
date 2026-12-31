<p align="center">
  [English](../../README.md) · [Español](README.es.md) · [Português](README.pt.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Čeština](README.cs.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [עברית](README.he.md) · [دری](README.fa.md) · [Bahasa Indonesia](README.id.md) · [Bahasa Melayu](README.ms.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · **简体中文** · [繁體中文](README.zh-TW.md)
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
