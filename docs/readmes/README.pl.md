<p align="center">
  <a href="README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt.md">Português</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <strong>Polski</strong> · <a href="README.cs.md">Čeština</a> · <a href="README.hu.md">Magyar</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.ru.md">Русский</a> · <a href="README.ar.md">العربية</a> · <a href="README.he.md">עברית</a> · <a href="README.fa.md">دری</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.ms.md">Bahasa Melayu</a> · <a href="README.vi.md">Tiếng Việt</a> · <a href="README.th.md">ไทย</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.zh-TW.md">繁體中文</a>
</p>

# blood-stars

Generator wykresu historii gwiazdek napisany w Blood — CLI, SVG, działający endpoint HTTP, bez FFI.

Rysuje skumulowaną historię gwiazdek GitHuba z rzeczywistych znaczników czasu `starred_at` w czterech stylach (line, area, bars, pulse), trzech motywach, opcjonalnej skali logarytmicznej, nakładaniu wielu repozytoriów i plakietce z gwiazdkami.

## Szybki start

```sh
# zapisz plik wykresu
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# działający endpoint HTTP
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
```

`GET /v1/chart` zwraca SVG lub JSON; `GET /health` zwraca status.

- [Pełna dokumentacja (angielska)](../../README.md)
- [Licencja](../../LICENSE)
