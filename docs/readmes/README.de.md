<p align="center">
  [English](../../README.md) · [Español](README.es.md) · [Português](README.pt.md) · **Deutsch** · [Français](README.fr.md) · [Italiano](README.it.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Čeština](README.cs.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [עברית](README.he.md) · [دری](README.fa.md) · [Bahasa Indonesia](README.id.md) · [Bahasa Melayu](README.ms.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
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
