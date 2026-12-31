<p align="center">
  <a href="README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt.md">Português</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <strong>Čeština</strong> · <a href="README.hu.md">Magyar</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.ru.md">Русский</a> · <a href="README.ar.md">العربية</a> · <a href="README.he.md">עברית</a> · <a href="README.fa.md">دری</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.ms.md">Bahasa Melayu</a> · <a href="README.vi.md">Tiếng Việt</a> · <a href="README.th.md">ไทย</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.zh-TW.md">繁體中文</a>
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
