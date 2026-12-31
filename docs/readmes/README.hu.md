<p align="center">
  <a href="README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt.md">Português</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.cs.md">Čeština</a> · <strong>Magyar</strong> · <a href="README.tr.md">Türkçe</a> · <a href="README.ru.md">Русский</a> · <a href="README.ar.md">العربية</a> · <a href="README.he.md">עברית</a> · <a href="README.fa.md">دری</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.ms.md">Bahasa Melayu</a> · <a href="README.vi.md">Tiếng Việt</a> · <a href="README.th.md">ไทย</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.zh-TW.md">繁體中文</a>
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
