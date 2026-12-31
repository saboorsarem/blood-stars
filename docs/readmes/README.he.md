<p align="center">
  [English](../../README.md) · [Español](README.es.md) · [Português](README.pt.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Čeština](README.cs.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · **עברית** · [دری](README.fa.md) · [Bahasa Indonesia](README.id.md) · [Bahasa Melayu](README.ms.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
</p>

# blood-stars

מחולל גרפי היסטוריית כוכבים שנכתב ב-Blood — CLI, SVG, נקודת קצה HTTP חיה, ללא FFI.

מצייר את היסטוריית הכוכבים המצטברת של GitHub מחותמות הזמן האמיתיות `starred_at` בארבעה סגנונות (line, area, bars, pulse), שלוש ערכות נושא, קנה מידה לוגריתמי אופציונלי, חפיפת מספר מאגרים ותג כוכבים.

## התחלה מהירה

```sh
# כתיבת קובץ גרף
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# נקודת קצה HTTP חיה
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
```

`GET /v1/chart` מחזיר SVG או JSON; `GET /health` מחזיר סטטוס.

- [תיעוד מלא (אנגלית)](../../README.md)
- [רישיון](../../LICENSE)
