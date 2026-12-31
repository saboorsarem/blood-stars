<p align="center">
  [English](../../README.md) · [Español](README.es.md) · [Português](README.pt.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Čeština](README.cs.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · **العربية** · [עברית](README.he.md) · [دری](README.fa.md) · [Bahasa Indonesia](README.id.md) · [Bahasa Melayu](README.ms.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
</p>

# blood-stars

مولِّد مخطط تاريخ النجوم مكتوب بلغة Blood — سطر أوامر، SVG، نقطة نهاية HTTP حية، بلا FFI.

يرسم تاريخ نجوم GitHub التراكمي من طوابع الوقت الحقيقية `starred_at` بأربعة أنماط (line, area, bars, pulse) وثلاثة سمات ومقياس لوغاريتمي اختياري وتراكب لعدة مستودعات وشارة نجوم.

## البداية السريعة

```sh
# كتابة ملف المخطط
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# نقطة نهاية HTTP حية
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
```

يُرجع `GET /v1/chart` صيغة SVG أو JSON؛ ويُرجع `GET /health` الحالة.

- [الوثائق الكاملة (بالإنجليزية)](../../README.md)
- [الترخيص](../../LICENSE)
