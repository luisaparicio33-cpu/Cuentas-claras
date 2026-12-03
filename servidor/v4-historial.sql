-- Antiva v4.6 · El titular envía al adicional el historial de su tarjeta adicional
-- Ejecutar UNA vez en Supabase → SQL Editor → New query → Run
alter table public.gastos_compartidos add column if not exists origen text not null default 'adicional';
alter table public.gastos_compartidos add column if not exists ancla text;
alter table public.gastos_compartidos add column if not exists pend int;
alter table public.gastos_compartidos add column if not exists imp_cuota numeric(14,2);
drop policy if exists "gastos: envía el titular" on public.gastos_compartidos;
create policy "gastos: envía el titular" on public.gastos_compartidos
  for insert with check (autor = auth.uid() and exists (select 1 from public.vinculos v
    where v.id = gastos_compartidos.vinculo and v.titular = auth.uid() and v.estado = 'activo'));
drop policy if exists "gastos: modifica el titular lo suyo" on public.gastos_compartidos;
create policy "gastos: modifica el titular lo suyo" on public.gastos_compartidos
  for update using (autor = auth.uid())
  with check (autor = auth.uid() and exists (select 1 from public.vinculos v
    where v.id = gastos_compartidos.vinculo and v.titular = auth.uid() and v.estado = 'activo'));
