<p align="center">
  [English](../../README.md) · [Español](README.es.md) · [Português](README.pt.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · **Italiano** · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Čeština](README.cs.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [עברית](README.he.md) · [دری](README.fa.md) · [Bahasa Indonesia](README.id.md) · [Bahasa Melayu](README.ms.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
</p>

# blood-stars

Un generatore di grafici dello storico delle stelle scritto in Blood — CLI, SVG, endpoint HTTP live, nessun FFI.

Disegna lo storico cumulativo delle stelle di GitHub da timestamp reali `starred_at` in quattro stili (line, area, bars, pulse), tre temi, scala logaritmica opzionale, sovrapposizione di più repository e un badge delle stelle.

## Avvio rapido

```sh
# scrivere un file di grafico
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# endpoint HTTP live
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
```

`GET /v1/chart` restituisce SVG o JSON; `GET /health` restituisce lo stato.

- [Documentazione completa (in inglese)](../../README.md)
- [Licenza](../../LICENSE)
