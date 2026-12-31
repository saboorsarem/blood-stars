<p align="center">
  <a href="README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt.md">Português</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.cs.md">Čeština</a> · <a href="README.hu.md">Magyar</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.ru.md">Русский</a> · <strong>العربية</strong> · <a href="README.he.md">עברית</a> · <a href="README.fa.md">دری</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.ms.md">Bahasa Melayu</a> · <a href="README.vi.md">Tiếng Việt</a> · <a href="README.th.md">ไทย</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.zh-TW.md">繁體中文</a>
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
