-- Tracker wydatków: schemat bazy Supabase
-- Wklej całość w Supabase -> SQL Editor -> Run.
-- WAŻNE: przed uruchomieniem podmień adresy e-mail na dole na Wasze dwa adresy.

create table if not exists public.expenses (
  id uuid primary key default gen_random_uuid(),
  amount numeric(12,2) not null check (amount > 0),
  type text not null default 'expense' check (type in ('expense','income')),
  spent_on date not null default current_date,
  category text not null,
  note text,
  paid_by text,
  user_id uuid references auth.users(id),
  created_at timestamptz not null default now()
);

-- Dla baz utworzonych przed dodaniem wpływów: ponowne uruchomienie
-- tego pliku działa też jako migracja (istniejące wpisy = wydatki).
alter table public.expenses
  add column if not exists type text not null default 'expense'
  check (type in ('expense','income'));

alter table public.expenses enable row level security;

-- Dostęp tylko dla dwóch wskazanych adresów e-mail.
-- Podmień adresy poniżej na swój i żony.
drop policy if exists "dostep dwojga" on public.expenses;
create policy "dostep dwojga" on public.expenses
  for all
  to authenticated
  using (auth.jwt() ->> 'email' in ('twoj@email.pl', 'zona@email.pl'))
  with check (auth.jwt() ->> 'email' in ('twoj@email.pl', 'zona@email.pl'));

-- Uprawnienia tabeli dla zalogowanych (RLS powyżej nadal ogranicza
-- dostęp tylko do dwóch wskazanych adresów e-mail).
grant select, insert, update, delete on public.expenses to authenticated;
