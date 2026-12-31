<p align="center">
  [English](../../README.md) · [Español](README.es.md) · [Português](README.pt.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Čeština](README.cs.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [עברית](README.he.md) · [دری](README.fa.md) · [Bahasa Indonesia](README.id.md) · [Bahasa Melayu](README.ms.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · **हिन्दी** · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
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
