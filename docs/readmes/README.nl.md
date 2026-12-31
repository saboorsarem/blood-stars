<p align="center">
  <a href="README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt.md">Português</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.it.md">Italiano</a> · <strong>Nederlands</strong> · <a href="README.pl.md">Polski</a> · <a href="README.cs.md">Čeština</a> · <a href="README.hu.md">Magyar</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.ru.md">Русский</a> · <a href="README.ar.md">العربية</a> · <a href="README.he.md">עברית</a> · <a href="README.fa.md">دری</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.ms.md">Bahasa Melayu</a> · <a href="README.vi.md">Tiếng Việt</a> · <a href="README.th.md">ไทย</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.zh-TW.md">繁體中文</a>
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
