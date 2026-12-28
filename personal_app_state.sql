-- Повний хмарний стан особистого кабінету.
-- Виконайте цей SQL один раз у Supabase SQL Editor.

create table if not exists public.personal_app_state (
  user_id uuid primary key references auth.users(id) on delete cascade,
  state jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.personal_app_state enable row level security;

drop policy if exists "personal_app_state_select_own" on public.personal_app_state;
create policy "personal_app_state_select_own"
  on public.personal_app_state for select
  using (auth.uid() = user_id);

drop policy if exists "personal_app_state_insert_own" on public.personal_app_state;
create policy "personal_app_state_insert_own"
  on public.personal_app_state for insert
  with check (auth.uid() = user_id);

drop policy if exists "personal_app_state_update_own" on public.personal_app_state;
create policy "personal_app_state_update_own"
  on public.personal_app_state for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
