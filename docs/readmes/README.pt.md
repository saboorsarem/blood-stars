<p align="center">
  <a href="README.md">English</a> · <a href="README.es.md">Español</a> · <strong>Português</strong> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.cs.md">Čeština</a> · <a href="README.hu.md">Magyar</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.ru.md">Русский</a> · <a href="README.ar.md">العربية</a> · <a href="README.he.md">עברית</a> · <a href="README.fa.md">دری</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.ms.md">Bahasa Melayu</a> · <a href="README.vi.md">Tiếng Việt</a> · <a href="README.th.md">ไทย</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.zh-TW.md">繁體中文</a>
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
