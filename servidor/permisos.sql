-- Antiva · Permisos para la app (corrige "permission denied" / "No se pudo crear la invitación")
-- Supabase → SQL Editor → New query → pegar → Run
grant usage on schema public to authenticated, service_role;
grant select, insert, update, delete on public.vinculos, public.perfiles, public.gastos_compartidos, public.push_subs to authenticated, service_role;
grant execute on function public.aceptar_vinculo(text), public.salir_vinculo(uuid) to authenticated, service_role;
