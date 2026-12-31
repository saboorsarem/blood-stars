<p align="center">
  [English](../../README.md) · [Español](README.es.md) · [Português](README.pt.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Nederlands](README.nl.md) · **Polski** · [Čeština](README.cs.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [עברית](README.he.md) · [دری](README.fa.md) · [Bahasa Indonesia](README.id.md) · [Bahasa Melayu](README.ms.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
</p>

# blood-stars

Generator wykresu historii gwiazdek napisany w Blood — CLI, SVG, działający endpoint HTTP, bez FFI.

Rysuje skumulowaną historię gwiazdek GitHuba z rzeczywistych znaczników czasu `starred_at` w czterech stylach (line, area, bars, pulse), trzech motywach, opcjonalnej skali logarytmicznej, nakładaniu wielu repozytoriów i plakietce z gwiazdkami.

## Szybki start

```sh
# zapisz plik wykresu
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# działający endpoint HTTP
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
```

`GET /v1/chart` zwraca SVG lub JSON; `GET /health` zwraca status.

- [Pełna dokumentacja (angielska)](../../README.md)
- [Licencja](../../LICENSE)
