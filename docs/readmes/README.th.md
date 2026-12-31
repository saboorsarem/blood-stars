<p align="center">
  [English](../../README.md) · [Español](README.es.md) · [Português](README.pt.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Čeština](README.cs.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [עברית](README.he.md) · [دری](README.fa.md) · [Bahasa Indonesia](README.id.md) · [Bahasa Melayu](README.ms.md) · [Tiếng Việt](README.vi.md) · **ไทย** · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
</p>

# blood-stars

เครื่องมือสร้างกราฟประวัติดาวที่เขียนด้วย Blood — CLI, SVG, ปลายทาง HTTP สด, ไม่ใช้ FFI

วาดประวัติดาว GitHub สะสมจากเวลาจริง `starred_at` ในสี่สไตล์ (line, area, bars, pulse) สามธีม สเกลลอการิทึมเสริม การซ้อนหลายรีโป และป้ายดาว

## เริ่มต้นอย่างรวดเร็ว

```sh
# เขียนไฟล์กราฟ
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# ปลายทาง HTTP สด
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
```

`GET /v1/chart` คืนค่า SVG หรือ JSON; `GET /health` คืนค่าสถานะ

- [เอกสารฉบับเต็ม (ภาษาอังกฤษ)](../../README.md)
- [สัญญาอนุญาต](../../LICENSE)
