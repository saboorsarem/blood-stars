<p align="center">
  <a href="README.md">English</a> · <strong>Español</strong> · <a href="README.pt.md">Português</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.cs.md">Čeština</a> · <a href="README.hu.md">Magyar</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.ru.md">Русский</a> · <a href="README.ar.md">العربية</a> · <a href="README.he.md">עברית</a> · <a href="README.fa.md">دری</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.ms.md">Bahasa Melayu</a> · <a href="README.vi.md">Tiếng Việt</a> · <a href="README.th.md">ไทย</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.zh-TW.md">繁體中文</a>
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
