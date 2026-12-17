-- 행운로또: Supabase 스키마
create table if not exists public.lotto_draws (
  id         bigint generated always as identity primary key,
  numbers    smallint[] not null
             check (array_length(numbers, 1) = 6 and 1 <= all(numbers) and 45 >= all(numbers)),
  created_at timestamptz not null default now()
);

alter table public.lotto_draws enable row level security;

-- 누구나 기록 추가만 가능 (읽기는 아래 집계 함수로만)
drop policy if exists "anon can insert draws" on public.lotto_draws;
create policy "anon can insert draws" on public.lotto_draws
  for insert to anon with check (true);

grant usage on schema public to anon;
grant insert on public.lotto_draws to anon;

-- 번호별 뽑힌 횟수 집계 (개별 기록은 노출하지 않음)
create or replace function public.lotto_stats()
returns table(num int, cnt bigint)
language sql security definer set search_path = public as $$
  select n::int as num, count(*) as cnt
  from public.lotto_draws, unnest(numbers) as n
  group by n
  order by cnt desc, num
  limit 45;
$$;

revoke all on function public.lotto_stats() from public;
grant execute on function public.lotto_stats() to anon;
