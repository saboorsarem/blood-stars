<p align="center">
  [English](../../README.md) · [Español](README.es.md) · [Português](README.pt.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Čeština](README.cs.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [עברית](README.he.md) · [دری](README.fa.md) · [Bahasa Indonesia](README.id.md) · [Bahasa Melayu](README.ms.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [हिन्दी](README.hi.md) · **日本語** · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
</p>

# blood-stars

Blood で書かれたスター履歴チャート生成器 — CLI、SVG、ライブ HTTP エンドポイント、FFI なし。

実際の `starred_at` タイムスタンプから GitHub スターの累積履歴を 4 つのスタイル（line, area, bars, pulse）、3 つのテーマ、任意の対数スケール、複数リポジトリの重ね描き、スター バッジで描きます。

## クイックスタート

```sh
# チャートファイルを書き出す
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# ライブ HTTP エンドポイント
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
```

`GET /v1/chart` は SVG または JSON を返します。`GET /health` は状態を返します。

- [完全なドキュメント（英語）](../../README.md)
- [ライセンス](../../LICENSE)
