<p align="center">
  <a href="README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt.md">Português</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.cs.md">Čeština</a> · <a href="README.hu.md">Magyar</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.ru.md">Русский</a> · <a href="README.ar.md">العربية</a> · <a href="README.he.md">עברית</a> · <a href="README.fa.md">دری</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.ms.md">Bahasa Melayu</a> · <strong>Tiếng Việt</strong> · <a href="README.th.md">ไทย</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.zh-TW.md">繁體中文</a>
</p>

# blood-stars

Trình tạo biểu đồ lịch sử sao viết bằng Blood — CLI, SVG, điểm cuối HTTP trực tiếp, không FFI.

Vẽ lịch sử sao GitHub tích lũy từ dấu thời gian `starred_at` thực tế theo bốn kiểu (line, area, bars, pulse), ba chủ đề, thang log tùy chọn, chồng nhiều kho và huy hiệu sao.

## Bắt đầu nhanh

```sh
# ghi tệp biểu đồ
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# điểm cuối HTTP trực tiếp
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
```

`GET /v1/chart` trả về SVG hoặc JSON; `GET /health` trả về trạng thái.

- [Tài liệu đầy đủ (tiếng Anh)](../../README.md)
- [Giấy phép](../../LICENSE)
