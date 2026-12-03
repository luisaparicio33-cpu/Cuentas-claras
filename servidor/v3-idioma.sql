-- Antiva v3.0 · idioma de las notificaciones (ejecutar una vez en Supabase → SQL Editor)
alter table public.push_subs add column if not exists lang text not null default 'es';
