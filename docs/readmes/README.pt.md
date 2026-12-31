<p align="center">
  [English](../../README.md) · [Español](README.es.md) · **Português** · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Čeština](README.cs.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [עברית](README.he.md) · [دری](README.fa.md) · [Bahasa Indonesia](README.id.md) · [Bahasa Melayu](README.ms.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
</p>

# blood-stars

Um gerador de gráficos de histórico de estrelas escrito em Blood — CLI, SVG, endpoint HTTP ao vivo, sem FFI.

Desenha o histórico acumulado de estrelas do GitHub a partir de carimbos de data reais `starred_at` em quatro estilos (line, area, bars, pulse), três temas, escala logarítmica opcional, sobreposição de vários repositórios e um selo de estrelas.

## Início rápido

```sh
# escrever um arquivo de gráfico
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# endpoint HTTP ao vivo
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
```

`GET /v1/chart` devolve SVG ou JSON; `GET /health` devolve o estado.

- [Documentação completa (em inglês)](../../README.md)
- [Licença](../../LICENSE)
