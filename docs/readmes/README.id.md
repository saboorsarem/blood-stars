<p align="center">
  [English](../../README.md) · [Español](README.es.md) · [Português](README.pt.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Čeština](README.cs.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [עברית](README.he.md) · [دری](README.fa.md) · **Bahasa Indonesia** · [Bahasa Melayu](README.ms.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
</p>

# blood-stars

Pembuat grafik riwayat bintang yang ditulis dalam Blood — CLI, SVG, endpoint HTTP langsung, tanpa FFI.

Menggambar riwayat bintang GitHub kumulatif dari stempel waktu `starred_at` nyata dalam empat gaya (line, area, bars, pulse), tiga tema, skala logaritmik opsional, tumpukan beberapa repositori, dan lencana bintang.

## Mulai cepat

```sh
# menulis berkas grafik
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# endpoint HTTP langsung
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
```

`GET /v1/chart` mengembalikan SVG atau JSON; `GET /health` mengembalikan status.

- [Dokumentasi lengkap (Inggris)](../../README.md)
- [Lisensi](../../LICENSE)
