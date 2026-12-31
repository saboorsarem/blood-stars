<p align="center">
  <a href="README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt.md">Português</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <strong>Italiano</strong> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.cs.md">Čeština</a> · <a href="README.hu.md">Magyar</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.ru.md">Русский</a> · <a href="README.ar.md">العربية</a> · <a href="README.he.md">עברית</a> · <a href="README.fa.md">دری</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.ms.md">Bahasa Melayu</a> · <a href="README.vi.md">Tiếng Việt</a> · <a href="README.th.md">ไทย</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.zh-TW.md">繁體中文</a>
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
