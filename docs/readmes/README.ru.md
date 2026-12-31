<p align="center">
  [English](../../README.md) · [Español](README.es.md) · [Português](README.pt.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Čeština](README.cs.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · **Русский** · [العربية](README.ar.md) · [עברית](README.he.md) · [دری](README.fa.md) · [Bahasa Indonesia](README.id.md) · [Bahasa Melayu](README.ms.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
</p>

# blood-stars

Генератор графика истории звёзд, написанный на Blood — CLI, SVG, живой HTTP-эндпоинт, без FFI.

Рисует накопленную историю звёзд GitHub по реальным меткам времени `starred_at` в четырёх стилях (line, area, bars, pulse), трёх темах, с необязательной логарифмической шкалой, наложением нескольких репозиториев и значком звёзд.

## Быстрый старт

```sh
# записать файл графика
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# живой HTTP-эндпоинт
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
```

`GET /v1/chart` возвращает SVG или JSON; `GET /health` возвращает статус.

- [Полная документация (на английском)](../../README.md)
- [Лицензия](../../LICENSE)
