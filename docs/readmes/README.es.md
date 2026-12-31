<p align="center">
  [English](../../README.md) · **Español** · [Português](README.pt.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Čeština](README.cs.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [עברית](README.he.md) · [دری](README.fa.md) · [Bahasa Indonesia](README.id.md) · [Bahasa Melayu](README.ms.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
</p>

# blood-stars

Un generador de gráficas de historial de estrellas escrito en Blood — CLI, SVG, endpoint HTTP en vivo, sin FFI.

Dibuja el historial acumulado de estrellas de GitHub a partir de marcas de tiempo reales `starred_at` en cuatro estilos (line, area, bars, pulse), tres temas, escala logarítmica opcional, superposición de varios repositorios y una insignia de estrellas.

## Inicio rápido

```sh
# escribir un archivo de gráfica
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# endpoint HTTP en vivo
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
```

`GET /v1/chart` devuelve SVG o JSON; `GET /health` devuelve el estado.

- [Documentación completa (en inglés)](../../README.md)
- [Licencia](../../LICENSE)
