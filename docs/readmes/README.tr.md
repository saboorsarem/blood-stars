<p align="center">
  [English](../../README.md) · [Español](README.es.md) · [Português](README.pt.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Čeština](README.cs.md) · [Magyar](README.hu.md) · **Türkçe** · [Русский](README.ru.md) · [العربية](README.ar.md) · [עברית](README.he.md) · [دری](README.fa.md) · [Bahasa Indonesia](README.id.md) · [Bahasa Melayu](README.ms.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
</p>

# blood-stars

Blood ile yazılmış bir yıldız geçmişi grafik üreticisi — CLI, SVG, canlı HTTP uç noktası, FFI yok.

GitHub yıldızlarının kümülatif geçmişini gerçek `starred_at` zaman damgalarından dört stilde (line, area, bars, pulse), üç temada, isteğe bağlı logaritmik ölçekle, birden çok depo kaplaması ve yıldız rozetiyle çizer.

## Hızlı başlangıç

```sh
# grafik dosyası yaz
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# canlı HTTP uç noktası
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
```

`GET /v1/chart` SVG veya JSON döndürür; `GET /health` durumu döndürür.

- [Tam belge (İngilizce)](../../README.md)
- [Lisans](../../LICENSE)
