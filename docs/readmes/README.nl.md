<p align="center">
  [English](../../README.md) · [Español](README.es.md) · [Português](README.pt.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · **Nederlands** · [Polski](README.pl.md) · [Čeština](README.cs.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [עברית](README.he.md) · [دری](README.fa.md) · [Bahasa Indonesia](README.id.md) · [Bahasa Melayu](README.ms.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
</p>

# blood-stars

Een sterren-historiekgenerator geschreven in Blood — CLI, SVG, live HTTP-eindpunt, geen FFI.

Tekent de cumulatieve GitHub-sterrenhistorie uit echte `starred_at`-tijdstempels in vier stijlen (line, area, bars, pulse), drie thema's, optionele logaritmische schaal, overlays van meerdere repositories en een sterrenbadge.

## Snelstart

```sh
# een grafiekbestand schrijven
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# live HTTP-eindpunt
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
```

`GET /v1/chart` geeft SVG of JSON terug; `GET /health` geeft de status terug.

- [Volledige documentatie (Engels)](../../README.md)
- [Licentie](../../LICENSE)
