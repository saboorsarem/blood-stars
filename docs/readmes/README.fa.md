<p align="center">
  <a href="README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt.md">Português</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.cs.md">Čeština</a> · <a href="README.hu.md">Magyar</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.ru.md">Русский</a> · <a href="README.ar.md">العربية</a> · <a href="README.he.md">עברית</a> · <strong>دری</strong> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.ms.md">Bahasa Melayu</a> · <a href="README.vi.md">Tiếng Việt</a> · <a href="README.th.md">ไทย</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.zh-TW.md">繁體中文</a>
</p>

# blood-stars

تولیدکنندهٔ نمودار تاریخ ستاره‌ها نوشته‌شده با Blood — خط فرمان، SVG، نقطهٔ پایانی HTTP زنده، بدون FFI.

تاریخ تجمعی ستاره‌های گیت‌هاب را از زمان‌های واقعی `starred_at` در چهار سبک (line, area, bars, pulse)، سه پوسته، مقیاس لگاریتمی اختیاری، هم‌پوشانی چند مخزن و نشان ستاره رسم می‌کند.

## شروع سریع

```sh
# نوشتن پروندهٔ نمودار
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# نقطهٔ پایانی HTTP زنده
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
```

`GET /v1/chart` فرمت SVG یا JSON برمی‌گرداند؛ `GET /health` وضعیت را برمی‌گرداند.

- [مستندات کامل (انگلیسی)](../../README.md)
- [پروانه](../../LICENSE)
