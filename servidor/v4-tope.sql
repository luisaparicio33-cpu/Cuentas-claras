-- Antiva v4.4 · Tope mensual para tarjetas adicionales
-- Ejecutar UNA vez en Supabase → SQL Editor → New query → Run
alter table public.vinculos add column if not exists tope numeric;
