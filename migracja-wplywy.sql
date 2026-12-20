-- Migracja: wpływy w trackerze wydatków
-- Wklej w Supabase -> SQL Editor -> Run (jednorazowo).
-- Istniejące wpisy dostaną typ 'expense' (wydatek).

alter table public.expenses
  add column if not exists type text not null default 'expense'
  check (type in ('expense','income'));

-- Uprawnienia tabeli dla zalogowanych (bez tego: permission denied).
grant select, insert, update, delete on public.expenses to authenticated;
