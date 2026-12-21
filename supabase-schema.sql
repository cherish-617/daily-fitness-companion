-- 每位登录用户只能读写自己的每日记录。
create table if not exists public.daily_logs (
  user_id uuid not null references auth.users(id) on delete cascade,
  log_date date not null,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (user_id, log_date)
);
alter table public.daily_logs enable row level security;
drop policy if exists "Users can read their own daily logs" on public.daily_logs;
create policy "Users can read their own daily logs" on public.daily_logs for select to authenticated using ((select auth.uid()) = user_id);
drop policy if exists "Users can insert their own daily logs" on public.daily_logs;
create policy "Users can insert their own daily logs" on public.daily_logs for insert to authenticated with check ((select auth.uid()) = user_id);
drop policy if exists "Users can update their own daily logs" on public.daily_logs;
create policy "Users can update their own daily logs" on public.daily_logs for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
grant select, insert, update on public.daily_logs to authenticated;
