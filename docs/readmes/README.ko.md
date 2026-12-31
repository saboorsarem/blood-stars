<p align="center">
  <a href="README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt.md">Português</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.cs.md">Čeština</a> · <a href="README.hu.md">Magyar</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.ru.md">Русский</a> · <a href="README.ar.md">العربية</a> · <a href="README.he.md">עברית</a> · <a href="README.fa.md">دری</a> · <a href="README.id.md">Bahasa Indonesia</a> · <a href="README.ms.md">Bahasa Melayu</a> · <a href="README.vi.md">Tiếng Việt</a> · <a href="README.th.md">ไทย</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.ja.md">日本語</a> · <strong>한국어</strong> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.zh-TW.md">繁體中文</a>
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
