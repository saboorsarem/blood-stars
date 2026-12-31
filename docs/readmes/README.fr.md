<p align="center">
  <a href="README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt.md">Português</a> · <a href="README.de.md">Deutsch</a> · <strong>Français</strong> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.cs.md">Čeština</a> · <a href="README.hu.md">Magyar</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.ru.md">Русский</a> · <a href="README.ar.md">العربية</a> · <a href="README.he.md">עברית</a> · <a href="README.fa.md">دری</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.ms.md">Bahasa Melayu</a> · <a href="README.vi.md">Tiếng Việt</a> · <a href="README.th.md">ไทย</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.zh-TW.md">繁體中文</a>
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
