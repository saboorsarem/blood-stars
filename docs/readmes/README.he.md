<p align="center">
  <a href="README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt.md">Português</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.cs.md">Čeština</a> · <a href="README.hu.md">Magyar</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.ru.md">Русский</a> · <a href="README.ar.md">العربية</a> · <strong>עברית</strong> · <a href="README.fa.md">دری</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.ms.md">Bahasa Melayu</a> · <a href="README.vi.md">Tiếng Việt</a> · <a href="README.th.md">ไทย</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.zh-TW.md">繁體中文</a>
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
