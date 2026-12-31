<p align="center">
  [English](../../README.md) · [Español](README.es.md) · [Português](README.pt.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Čeština](README.cs.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [עברית](README.he.md) · **دری** · [Bahasa Indonesia](README.id.md) · [Bahasa Melayu](README.ms.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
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
