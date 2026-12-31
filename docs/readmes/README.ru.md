<p align="center">
  <a href="README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt.md">Português</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.cs.md">Čeština</a> · <a href="README.hu.md">Magyar</a> · <a href="README.tr.md">Türkçe</a> · <strong>Русский</strong> · <a href="README.ar.md">العربية</a> · <a href="README.he.md">עברית</a> · <a href="README.fa.md">دری</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.ms.md">Bahasa Melayu</a> · <a href="README.vi.md">Tiếng Việt</a> · <a href="README.th.md">ไทย</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.zh-TW.md">繁體中文</a>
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
