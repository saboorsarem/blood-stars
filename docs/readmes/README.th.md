<p align="center">
  <a href="README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt.md">Português</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.cs.md">Čeština</a> · <a href="README.hu.md">Magyar</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.ru.md">Русский</a> · <a href="README.ar.md">العربية</a> · <a href="README.he.md">עברית</a> · <a href="README.fa.md">دری</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.ms.md">Bahasa Melayu</a> · <a href="README.vi.md">Tiếng Việt</a> · <strong>ไทย</strong> · <a href="README.hi.md">हिन्दी</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.zh-TW.md">繁體中文</a>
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
