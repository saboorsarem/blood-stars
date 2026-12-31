<p align="center">
  [English](../../README.md) · [Español](README.es.md) · [Português](README.pt.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · **Čeština** · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [עברית](README.he.md) · [دری](README.fa.md) · [Bahasa Indonesia](README.id.md) · [Bahasa Melayu](README.ms.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
</p>

# blood-stars

Generátor grafu historie hvězdiček napsaný v Blood — CLI, SVG, živý HTTP endpoint, bez FFI.

Kreslí kumulativní historii hvězdiček GitHubu ze skutečných časových razítek `starred_at` ve čtyřech stylech (line, area, bars, pulse), třech tématech, volitelném logaritmickém měřítku, překryvu více repozitářů a odznaku s hvězdičkami.

## Rychlý start

```sh
# zapsat soubor grafu
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# živý HTTP endpoint
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
```

`GET /v1/chart` vrací SVG nebo JSON; `GET /health` vrací stav.

- [Úplná dokumentace (anglicky)](../../README.md)
- [Licence](../../LICENSE)
