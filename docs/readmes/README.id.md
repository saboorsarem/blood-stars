<p align="center">
  <a href="README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt.md">Português</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.cs.md">Čeština</a> · <a href="README.hu.md">Magyar</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.ru.md">Русский</a> · <a href="README.ar.md">العربية</a> · <a href="README.he.md">עברית</a> · <a href="README.fa.md">دری</a> · <strong>Bahasa Indonesia</strong> · <a href="README.ms.md">Bahasa Melayu</a> · <a href="README.vi.md">Tiếng Việt</a> · <a href="README.th.md">ไทย</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.zh-TW.md">繁體中文</a>
</p>

# blood-stars

Pembuat grafik riwayat bintang yang ditulis dalam Blood — CLI, SVG, endpoint HTTP langsung, tanpa FFI.

Menggambar riwayat bintang GitHub kumulatif dari stempel waktu `starred_at` nyata dalam empat gaya (line, area, bars, pulse), tiga tema, skala logaritmik opsional, tumpukan beberapa repositori, dan lencana bintang.

## Mulai cepat

```sh
# menulis berkas grafik
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# endpoint HTTP langsung
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
```

`GET /v1/chart` mengembalikan SVG atau JSON; `GET /health` mengembalikan status.

- [Dokumentasi lengkap (Inggris)](../../README.md)
- [Lisensi](../../LICENSE)
