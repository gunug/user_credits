-- 1. users 테이블: auth.users와 1:1 연결되는 공개 프로필
create table public.users (
  id uuid primary key references auth.users(id) on delete cascade,
  email text,
  name text,
  created_at timestamptz default now() not null,
  updated_at timestamptz default now() not null
);

-- 2. credits 테이블: 사용자별 크레딧 잔액 캐시
create table public.credits (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.users(id) on delete cascade unique,
  balance bigint not null default 0 check (balance >= 0),
  created_at timestamptz default now() not null,
  updated_at timestamptz default now() not null
);

-- 3. credit_transactions 테이블: 크레딧 변동 이력
create type public.transaction_type as enum ('charge', 'use', 'refund', 'expire', 'admin');

create table public.credit_transactions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.users(id) on delete cascade,
  amount bigint not null,
  type public.transaction_type not null,
  description text,
  reference_id text,
  balance_after bigint not null,
  created_at timestamptz default now() not null
);

-- 인덱스
create index idx_credits_user_id on public.credits(user_id);
create index idx_credit_transactions_user_id on public.credit_transactions(user_id);
create index idx_credit_transactions_created_at on public.credit_transactions(created_at);
create index idx_credit_transactions_type on public.credit_transactions(type);

-- RLS 활성화
alter table public.users enable row level security;
alter table public.credits enable row level security;
alter table public.credit_transactions enable row level security;

-- RLS 정책: 사용자는 자기 데이터만 조회 가능
create policy "Users can view own profile"
  on public.users for select
  using (auth.uid() = id);

create policy "Users can view own credits"
  on public.credits for select
  using (auth.uid() = user_id);

create policy "Users can view own transactions"
  on public.credit_transactions for select
  using (auth.uid() = user_id);

-- updated_at 자동 갱신 트리거
create or replace function public.handle_updated_at()
returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language plpgsql;

create trigger on_users_updated
  before update on public.users
  for each row execute function public.handle_updated_at();

create trigger on_credits_updated
  before update on public.credits
  for each row execute function public.handle_updated_at();

-- 새 유저 가입 시 자동으로 users + credits 행 생성
create or replace function public.handle_new_user()
returns trigger as $$
begin
  insert into public.users (id, email)
  values (new.id, new.email);

  insert into public.credits (user_id, balance)
  values (new.id, 0);

  return new;
end;
$$ language plpgsql security definer;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();
