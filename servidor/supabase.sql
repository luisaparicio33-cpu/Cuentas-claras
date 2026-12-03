-- =====================================================================
--  Antiva · Tarjetas adicionales compartidas
--  Pegá TODO este script en Supabase → SQL Editor → New query → Run
--  Se puede ejecutar más de una vez sin romper nada.
-- =====================================================================

-- 1) Vínculos titular ↔ adicional (uno por tarjeta adicional)
create table if not exists public.vinculos (
  id               uuid primary key default gen_random_uuid(),
  titular          uuid not null default auth.uid() references auth.users(id) on delete cascade,
  adicional        uuid references auth.users(id) on delete set null,
  tarjeta          text not null,
  adicional_nombre text not null,
  cierre           int,
  venc             int,
  cierres          jsonb not null default '[]'::jsonb,
  codigo           text not null unique,
  estado           text not null default 'pendiente' check (estado in ('pendiente','activo','revocado')),
  creado           timestamptz not null default now()
);
alter table public.vinculos add column if not exists tope numeric;
alter table public.vinculos enable row level security;

drop policy if exists "vinculos: ver los propios" on public.vinculos;
create policy "vinculos: ver los propios" on public.vinculos
  for select using (titular = auth.uid() or adicional = auth.uid());
drop policy if exists "vinculos: crea el titular" on public.vinculos;
create policy "vinculos: crea el titular" on public.vinculos
  for insert with check (titular = auth.uid());
drop policy if exists "vinculos: modifica el titular" on public.vinculos;
create policy "vinculos: modifica el titular" on public.vinculos
  for update using (titular = auth.uid()) with check (titular = auth.uid());
drop policy if exists "vinculos: borra el titular" on public.vinculos;
create policy "vinculos: borra el titular" on public.vinculos
  for delete using (titular = auth.uid());

-- 2) Perfiles (nombre visible para el otro integrante del vínculo)
create table if not exists public.perfiles (
  id     uuid primary key references auth.users(id) on delete cascade,
  nombre text not null default '',
  creado timestamptz not null default now()
);
alter table public.perfiles enable row level security;
drop policy if exists "perfiles: el propio" on public.perfiles;
create policy "perfiles: el propio" on public.perfiles
  for all using (id = auth.uid()) with check (id = auth.uid());
drop policy if exists "perfiles: los vinculados" on public.perfiles;
create policy "perfiles: los vinculados" on public.perfiles
  for select using (exists (select 1 from public.vinculos v
    where (v.titular = auth.uid() and v.adicional = perfiles.id)
       or (v.adicional = auth.uid() and v.titular = perfiles.id)));

-- 3) Gastos que carga el adicional con la tarjeta compartida
create table if not exists public.gastos_compartidos (
  vinculo     uuid not null references public.vinculos(id) on delete cascade,
  id          text not null,
  autor       uuid not null default auth.uid() references auth.users(id) on delete cascade,
  fecha       date not null,
  hora        text,
  importe     numeric(14,2) not null check (importe > 0),
  moneda      text not null default 'ARS',
  cuotas      int not null default 1 check (cuotas between 1 and 60),
  categoria   text,
  cat_nombre  text,
  cat_e       text,
  descripcion text,
  borrado     boolean not null default false,
  actualizado timestamptz not null default now(),
  primary key (vinculo, id)
);
create index if not exists gastos_compartidos_act on public.gastos_compartidos (vinculo, actualizado);
alter table public.gastos_compartidos enable row level security;

drop policy if exists "gastos: ven titular y adicional" on public.gastos_compartidos;
create policy "gastos: ven titular y adicional" on public.gastos_compartidos
  for select using (exists (select 1 from public.vinculos v
    where v.id = gastos_compartidos.vinculo and (v.titular = auth.uid() or v.adicional = auth.uid())));
drop policy if exists "gastos: carga el adicional" on public.gastos_compartidos;
create policy "gastos: carga el adicional" on public.gastos_compartidos
  for insert with check (autor = auth.uid() and exists (select 1 from public.vinculos v
    where v.id = gastos_compartidos.vinculo and v.adicional = auth.uid() and v.estado = 'activo'));
drop policy if exists "gastos: modifica el adicional" on public.gastos_compartidos;
create policy "gastos: modifica el adicional" on public.gastos_compartidos
  for update using (autor = auth.uid())
  with check (autor = auth.uid() and exists (select 1 from public.vinculos v
    where v.id = gastos_compartidos.vinculo and v.adicional = auth.uid() and v.estado = 'activo'));
-- (sin política de DELETE: los borrados se marcan con borrado = true para que le lleguen al titular)
-- v4.6: el titular también puede enviar al adicional el historial de su tarjeta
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


create or replace function public.tocar_actualizado() returns trigger language plpgsql as $$
begin new.actualizado := now(); return new; end $$;
drop trigger if exists gastos_actualizado on public.gastos_compartidos;
create trigger gastos_actualizado before update on public.gastos_compartidos
  for each row execute function public.tocar_actualizado();

-- 4) Suscripciones de notificaciones push (una por teléfono)
create table if not exists public.push_subs (
  endpoint text primary key,
  usuario  uuid not null default auth.uid() references auth.users(id) on delete cascade,
  p256dh   text not null,
  auth     text not null,
  lang     text not null default 'es',
  creado   timestamptz not null default now()
);
alter table public.push_subs add column if not exists lang text not null default 'es';
alter table public.push_subs enable row level security;
drop policy if exists "push: las propias" on public.push_subs;
create policy "push: las propias" on public.push_subs
  for all using (usuario = auth.uid()) with check (usuario = auth.uid());

-- 5) Aceptar una invitación con el código (lo usa el adicional)
create or replace function public.aceptar_vinculo(p_codigo text) returns json
language plpgsql security definer set search_path = public as $$
declare v public.vinculos;
begin
  if auth.uid() is null then raise exception 'Tenés que iniciar sesión'; end if;
  select * into v from public.vinculos
   where codigo = upper(trim(p_codigo)) and estado = 'pendiente' and creado > now() - interval '7 days'
   for update;
  if not found then raise exception 'Código inválido, vencido o ya usado'; end if;
  if v.titular = auth.uid() then raise exception 'No podés vincularte a tu propia tarjeta'; end if;
  update public.vinculos set adicional = auth.uid(), estado = 'activo' where id = v.id returning * into v;
  return json_build_object('id', v.id, 'tarjeta', v.tarjeta, 'adicional_nombre', v.adicional_nombre,
    'cierre', v.cierre, 'venc', v.venc, 'cierres', v.cierres,
    'titular_nombre', (select nombre from public.perfiles where id = v.titular));
end $$;

-- 6) Salir de un vínculo (lo usa el adicional)
create or replace function public.salir_vinculo(p_id uuid) returns void
language plpgsql security definer set search_path = public as $$
begin
  update public.vinculos set estado = 'revocado' where id = p_id and adicional = auth.uid();
end $$;

revoke all on function public.aceptar_vinculo(text) from public, anon;
revoke all on function public.salir_vinculo(uuid) from public, anon;
grant execute on function public.aceptar_vinculo(text) to authenticated;
grant execute on function public.salir_vinculo(uuid) to authenticated;

-- 7) Tiempo real: avisar a la app cuando cambian estas tablas
do $$ begin
  begin alter publication supabase_realtime add table public.gastos_compartidos; exception when duplicate_object then null; end;
  begin alter publication supabase_realtime add table public.vinculos; exception when duplicate_object then null; end;
end $$;

-- 8) Permisos para la app (necesario en proyectos creados desde mayo de 2026)
grant usage on schema public to authenticated, service_role;
grant select, insert, update, delete on public.vinculos, public.perfiles, public.gastos_compartidos, public.push_subs to authenticated, service_role;
grant execute on function public.aceptar_vinculo(text), public.salir_vinculo(uuid) to authenticated, service_role;

-- Listo. Debería decir "Success. No rows returned".
