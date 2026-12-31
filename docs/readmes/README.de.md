<p align="center">
  <a href="README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt.md">Português</a> · <strong>Deutsch</strong> · <a href="README.fr.md">Français</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.cs.md">Čeština</a> · <a href="README.hu.md">Magyar</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.ru.md">Русский</a> · <a href="README.ar.md">العربية</a> · <a href="README.he.md">עברית</a> · <a href="README.fa.md">دری</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.ms.md">Bahasa Melayu</a> · <a href="README.vi.md">Tiếng Việt</a> · <a href="README.th.md">ไทย</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.zh-TW.md">繁體中文</a>
</p>

# blood-stars

Ein Sternverlaufs-Diagramm-Generator in Blood — CLI, SVG, Live-HTTP-Endpunkt, kein FFI.

Zeichnet den kumulierten GitHub-Sternverlauf aus echten `starred_at`-Zeitstempeln in vier Stilen (line, area, bars, pulse), drei Themes, optionaler logarithmischer Skala, Überlagerung mehrerer Repositories und einem Sterne-Badge.

## Schnellstart

```sh
# eine Diagrammdatei schreiben
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# HTTP-Endpunkt im Betrieb
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
```

`GET /v1/chart` liefert SVG oder JSON; `GET /health` liefert den Status.

- [Vollständige Dokumentation (englisch)](../../README.md)
- [Lizenz](../../LICENSE)
