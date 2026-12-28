-- Синхронізація гривневого та доларового балансу між пристроями.
create table if not exists public.personal_balances (
  user_id uuid primary key references auth.users(id) on delete cascade,
  uah numeric(14,2) not null default 0,
  usd numeric(14,2) not null default 0,
  updated_at timestamptz not null default now()
);

alter table public.personal_balances enable row level security;

drop policy if exists "personal_balances_select_own" on public.personal_balances;
create policy "personal_balances_select_own"
  on public.personal_balances for select
  using (auth.uid() = user_id);

drop policy if exists "personal_balances_insert_own" on public.personal_balances;
create policy "personal_balances_insert_own"
  on public.personal_balances for insert
  with check (auth.uid() = user_id);

drop policy if exists "personal_balances_update_own" on public.personal_balances;
create policy "personal_balances_update_own"
  on public.personal_balances for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

grant select, insert, update on public.personal_balances to authenticated;
