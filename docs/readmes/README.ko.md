<p align="center">
  [English](../../README.md) · [Español](README.es.md) · [Português](README.pt.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Čeština](README.cs.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [العربية](README.ar.md) · [עברית](README.he.md) · [دری](README.fa.md) · [Bahasa Indonesia](README.id.md) · [Bahasa Melayu](README.ms.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [हिन्दी](README.hi.md) · [日本語](README.ja.md) · **한국어** · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
</p>

# blood-stars

Blood로 작성된 스타 히스토리 차트 생성기 — CLI, SVG, 라이브 HTTP 엔드포인트, FFI 없음.

실제 `starred_at` 타임스탬프로 GitHub 스타 누적 히스토리를 네 가지 스타일(line, area, bars, pulse), 세 가지 테마, 선택적 로그 스케일, 여러 저장소 오버레이, 스타 배지로 그립니다.

## 빠른 시작

```sh
# 차트 파일 쓰기
blood-stars --repo saboorsarem/Blood-Office --out star-history.svg

# 라이브 HTTP 엔드포인트
blood-stars --serve --port 8787 --cache-dir .blood-stars-cache
```

`GET /v1/chart`는 SVG 또는 JSON을 반환하고, `GET /health`는 상태를 반환합니다.

- [전체 문서(영어)](../../README.md)
- [라이선스](../../LICENSE)
