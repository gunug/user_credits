# user_credits 프로젝트

## 프로젝트 개요
- Supabase 기반 사용자 크레딧 관리 시스템
- Supabase 프로젝트: `user_credits` (ref: `fnxifppjnzrhpapwmqlb`, Tokyo 리전)

## 규칙
- 의문사항/Q&A가 발생할 때마다 `QA/` 폴더에 md 파일로 기록할 것
  - 파일명 형식: `QA/YYYY-MM-DD_주제.md`
- 마이그레이션은 Supabase CLI (`supabase migration` / `supabase db push`)를 사용

## 기술 스택
- Supabase (Auth, Database, Edge Functions)
- PostgreSQL

## DB 구조
- `users` — 사용자 프로필 (auth.users와 1:1)
- `credits` — 사용자별 크레딧 잔액 캐시
- `credit_transactions` — 크레딧 변동 이력 (충전/사용/환불)
