<p align="center">
  [English](../../README.md) · [Español](README.es.md) · [Português](README.pt.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Čeština](README.cs.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [עברית](README.he.md) · [دری](README.fa.md) · [Bahasa Indonesia](README.id.md) · [Bahasa Melayu](README.ms.md) · **Tiếng Việt** · [ไทย](README.th.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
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
