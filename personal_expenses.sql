-- Особисті витрати для OFFLINE SAVINGS.
-- Виконати один раз у Supabase SQL Editor.

create table if not exists public.personal_expenses (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  local_id text not null,
  title text not null check (char_length(trim(title)) between 1 and 120),
  category text not null check (category in ('Транспорт', 'Господарство', 'Інше')),
  amount numeric(14,2) not null check (amount > 0),
  currency text not null default 'UAH' check (currency = 'UAH'),
  expense_date date not null default current_date,
  note text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (user_id, local_id)
);

alter table public.personal_expenses enable row level security;

drop policy if exists "Users can read own personal expenses" on public.personal_expenses;
create policy "Users can read own personal expenses"
on public.personal_expenses for select to authenticated
using (user_id = auth.uid());

drop policy if exists "Users can insert own personal expenses" on public.personal_expenses;
create policy "Users can insert own personal expenses"
on public.personal_expenses for insert to authenticated
with check (user_id = auth.uid());

drop policy if exists "Users can update own personal expenses" on public.personal_expenses;
create policy "Users can update own personal expenses"
on public.personal_expenses for update to authenticated
using (user_id = auth.uid())
with check (user_id = auth.uid());

drop policy if exists "Users can delete own personal expenses" on public.personal_expenses;
create policy "Users can delete own personal expenses"
on public.personal_expenses for delete to authenticated
using (user_id = auth.uid());

grant select, insert, update, delete on public.personal_expenses to authenticated;
