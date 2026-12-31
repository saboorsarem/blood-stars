<p align="center">
  <a href="README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt.md">Português</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.cs.md">Čeština</a> · <a href="README.hu.md">Magyar</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.ru.md">Русский</a> · <a href="README.ar.md">العربية</a> · <a href="README.he.md">עברית</a> · <a href="README.fa.md">دری</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.ms.md">Bahasa Melayu</a> · <a href="README.vi.md">Tiếng Việt</a> · <a href="README.th.md">ไทย</a> · <a href="README.hi.md">हिन्दी</a> · <strong>日本語</strong> · <a href="README.ko.md">한국어</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.zh-TW.md">繁體中文</a>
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
