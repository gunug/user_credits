# user_credits 프로젝트

## 프로젝트 개요
- Supabase 기반 사용자 크레딧 관리 시스템
- Supabase 프로젝트: `user_credits` (ref: `fnxifppjnzrhpapwmqlb`, Tokyo 리전)

## 규칙
- 의문사항/Q&A가 발생할 때마다 `QA/` 폴더에 md 파일로 기록할 것
  - 파일명 형식: `QA/YYYY-MM-DD_주제.md`
- 마이그레이션은 Supabase CLI (`supabase migration` / `supabase db push`)를 사용
- API 키, Secret 등 민감 정보는 `.env` 파일에만 기록 (md 파일에 직접 기록 금지)
- `.env`는 `.gitignore`에 포함되어 git에 커밋되지 않음

## 기술 스택
- Supabase (Auth, Database, Edge Functions)
- PostgreSQL

## 환경 변수 (.env)
- SUPABASE_URL, SUPABASE_ANON_KEY
- KAKAO_REST_API_KEY, KAKAO_JS_KEY
- NAVER_CLIENT_ID, NAVER_CLIENT_SECRET

## 소셜 로그인
- 카카오: Supabase 기본 Provider 사용 (완료)
- 네이버: Supabase 미지원, Edge Function 구현 필요
- Google: Supabase 기본 Provider 사용 (예정)

## DB 구조
- `users` — 사용자 프로필 (auth.users와 1:1)
- `credits` — 사용자별 크레딧 잔액 캐시
- `credit_transactions` — 크레딧 변동 이력 (충전/사용/환불)

## 폴더 구조
- `public/` — 웹 서빙 대상 (index.html, 로그인 테스트 페이지)
- `INFO/` — 설정 가이드 문서
- `QA/` — Q&A 기록
- `TODO/` — 작업 목록
- `supabase/` — Supabase 설정 및 마이그레이션
