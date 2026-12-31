<p align="center">
  <a href="README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt.md">Português</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.cs.md">Čeština</a> · <a href="README.hu.md">Magyar</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.ru.md">Русский</a> · <a href="README.ar.md">العربية</a> · <a href="README.he.md">עברית</a> · <a href="README.fa.md">دری</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.ms.md">Bahasa Melayu</a> · <a href="README.vi.md">Tiếng Việt</a> · <a href="README.th.md">ไทย</a> · <strong>हिन्दी</strong> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.zh-TW.md">繁體中文</a>
</p>

# blood-stars

Blood में लिखा स्टार-इतिहास चार्ट जनरेटर — CLI, SVG, लाइव HTTP एंडपॉइंट, बिना FFI।

असली `starred_at` टाइमस्टैम्प से GitHub स्टार्स का संचयी इतिहास चार शैलियों (line, area, bars, pulse), तीन थीम, वैकल्पिक लघुगणक पैमाना, कई रिपॉज़िटरी का ओवरले और स्टार बैज में बनाता है।

## त्वरित शुरुआत

```sh
# चार्ट फ़ाइल लिखें
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# लाइव HTTP एंडपॉइंट
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
```

`GET /v1/chart` SVG या JSON देता है; `GET /health` स्थिति देता है।

- [पूर्ण दस्तावेज़ (अंग्रेज़ी)](../../README.md)
- [लाइसेंस](../../LICENSE)
