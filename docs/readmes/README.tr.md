<p align="center">
  <a href="README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt.md">Português</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.cs.md">Čeština</a> · <a href="README.hu.md">Magyar</a> · <strong>Türkçe</strong> · <a href="README.ru.md">Русский</a> · <a href="README.ar.md">العربية</a> · <a href="README.he.md">עברית</a> · <a href="README.fa.md">دری</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.ms.md">Bahasa Melayu</a> · <a href="README.vi.md">Tiếng Việt</a> · <a href="README.th.md">ไทย</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.zh-TW.md">繁體中文</a>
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
