<p align="center">
  [English](../../README.md) · [Español](README.es.md) · [Português](README.pt.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Čeština](README.cs.md) · **Magyar** · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [עברית](README.he.md) · [دری](README.fa.md) · [Bahasa Indonesia](README.id.md) · [Bahasa Melayu](README.ms.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
</p>

# blood-stars

Csillagtörténet-diagram generátor Bloodban írva — CLI, SVG, élő HTTP végpont, FFI nélkül.

A GitHub csillagok kumulált történetét rajzolja valódi `starred_at` időbélyegekből négy stílusban (line, area, bars, pulse), három témában, opcionális logaritmikus skálával, több tároló átfedésével és csillagjelvénnyel.

## Gyors kezdés

```sh
# diagramfájl írása
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# élő HTTP végpont
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
```

`GET /v1/chart` SVG-t vagy JSON-t ad vissza; `GET /health` az állapotot adja vissza.

- [Teljes dokumentáció (angolul)](../../README.md)
- [Licenc](../../LICENSE)
