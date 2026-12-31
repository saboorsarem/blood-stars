<p align="center">
  [English](../../README.md) · [Español](README.es.md) · [Português](README.pt.md) · [Deutsch](README.de.md) · **Français** · [Italiano](README.it.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Čeština](README.cs.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [עברית](README.he.md) · [دری](README.fa.md) · [Bahasa Indonesia](README.id.md) · [Bahasa Melayu](README.ms.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
</p>

# blood-stars

Un générateur de graphiques d'historique d'étoiles écrit en Blood — CLI, SVG, point de terminaison HTTP en direct, sans FFI.

Trace l'historique cumulé des étoiles GitHub à partir des horodatages réels `starred_at` en quatre styles (line, area, bars, pulse), trois thèmes, échelle logarithmique optionnelle, superposition de plusieurs dépôts et un badge d'étoiles.

## Démarrage rapide

```sh
# écrire un fichier de graphique
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# point de terminaison HTTP en direct
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
```

`GET /v1/chart` renvoie du SVG ou du JSON ; `GET /health` renvoie l'état.

- [Documentation complète (en anglais)](../../README.md)
- [Licence](../../LICENSE)
