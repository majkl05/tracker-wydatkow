-- Tracker wydatków: schemat bazy Supabase
-- Wklej całość w Supabase -> SQL Editor -> Run.
-- WAŻNE: przed uruchomieniem podmień adresy e-mail na dole na Wasze dwa adresy.

create table if not exists public.expenses (
  id uuid primary key default gen_random_uuid(),
  amount numeric(12,2) not null check (amount > 0),
  spent_on date not null default current_date,
  category text not null,
  note text,
  paid_by text,
  user_id uuid references auth.users(id),
  created_at timestamptz not null default now()
);

alter table public.expenses enable row level security;

-- Dostęp tylko dla dwóch wskazanych adresów e-mail.
-- Podmień adresy poniżej na swój i żony.
drop policy if exists "dostep dwojga" on public.expenses;
create policy "dostep dwojga" on public.expenses
  for all
  to authenticated
  using (auth.jwt() ->> 'email' in ('twoj@email.pl', 'zona@email.pl'))
  with check (auth.jwt() ->> 'email' in ('twoj@email.pl', 'zona@email.pl'));
