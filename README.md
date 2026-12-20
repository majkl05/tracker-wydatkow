# Tracker wydatków — uruchomienie (GitHub Pages + Supabase, 0 zł)

## 1. Supabase (baza i logowanie)
1. Załóż konto na https://supabase.com (logowanie przez GitHub).
2. New project: nazwa np. `tracker-wydatkow`, region Frankfurt (eu-central-1), hasło bazy zapisz w menedżerze haseł.
3. SQL Editor -> wklej zawartość `schema.sql`, **podmień adresy e-mail na swój i żony**, Run.
4. Authentication -> Providers -> Email: włączone (domyślnie). Wyłącz „Allow new users to sign up” NIE jest wymagane — reguły RLS i tak wpuszczą tylko Wasze dwa adresy.
5. Authentication -> URL Configuration: jako Site URL wpisz adres strony z kroku 2 (np. `https://majkl05.github.io/tracker-wydatkow/`), dodaj go też do Redirect URLs.
6. Settings -> API: skopiuj **Project URL** i klucz **anon public**.

## 2. GitHub Pages (strona)
1. Utwórz publiczne repo `tracker-wydatkow` (kod strony jest jawny, dane chroni Supabase RLS).
2. Wgraj pliki `index.html` i `config.js`.
3. W `config.js` podmień `SUPABASE_URL` i `SUPABASE_ANON_KEY` na wartości z kroku 1.6. Klucz anon jest publiczny z założenia — nie wklejaj nigdy klucza `service_role`.
4. Settings -> Pages -> Source: Deploy from a branch, branch `main`, folder `/ (root)`. Po chwili strona będzie pod `https://majkl05.github.io/tracker-wydatkow/`.

## 3. Pierwsze logowanie
Każde z Was otwiera stronę, podaje swój e-mail z listy w `schema.sql`, klika link z maila. Gotowe — wpisy widzą oboje, z oznaczeniem, kto dodał wydatek.

## Uwagi
- Darmowy plan Supabase usypia projekt po ok. tygodniu bez aktywności; obudzenie to jedno kliknięcie w panelu. Przy regularnym wpisywaniu problem nie występuje.
- Kopię danych zrobisz w Supabase: Table Editor -> expenses -> Export CSV.
