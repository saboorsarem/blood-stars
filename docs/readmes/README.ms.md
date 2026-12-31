<p align="center">
  <a href="README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt.md">Português</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.cs.md">Čeština</a> · <a href="README.hu.md">Magyar</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.ru.md">Русский</a> · <a href="README.ar.md">العربية</a> · <a href="README.he.md">עברית</a> · <a href="README.fa.md">دری</a> · <a href="README.id.md">Bahasa Indonesia</a> · <strong>Bahasa Melayu</strong> · <a href="README.vi.md">Tiếng Việt</a> · <a href="README.th.md">ไทย</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.zh-TW.md">繁體中文</a>
</p>

# blood-stars

Penjana graf sejarah bintang yang ditulis dalam Blood — CLI, SVG, titik akhir HTTP langsung, tanpa FFI.

Melukis sejarah bintang GitHub terkumpul daripada cap masa `starred_at` sebenar dalam empat gaya (line, area, bars, pulse), tiga tema, skala logaritma pilihan, tindanan beberapa repositori dan lencana bintang.

## Mula pantas

```sh
# tulis fail graf
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# titik akhir HTTP langsung
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
```

`GET /v1/chart` memulangkan SVG atau JSON; `GET /health` memulangkan status.

- [Dokumentasi penuh (Inggeris)](../../README.md)
- [Lesen](../../LICENSE)
