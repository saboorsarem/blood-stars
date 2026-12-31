<p align="center">
  [English](../../README.md) · [Español](README.es.md) · [Português](README.pt.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Čeština](README.cs.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [עברית](README.he.md) · [دری](README.fa.md) · [Bahasa Indonesia](README.id.md) · **Bahasa Melayu** · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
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
