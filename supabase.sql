-- Rucurrú! · ranking do reto do día
-- Proyecto de Supabase: xogos · prefijo de tablas: ruc_
-- Pégalo en SQL Editor > New query y pulsa Run. Se puede ejecutar varias veces sin romper nada.

create table if not exists public.ruc_reto (
  id           bigint generated always as identity primary key,
  dia          date        not null,                 -- día del reto (fecha local de quien juega)
  n            int,                                  -- número de reto
  nome         text        not null check (char_length(nome) between 1 and 16),
  puntos       int         not null check (puntos between 0 and 8000),
  tema         text,                                 -- tema de la semana (nadal, samain…)
  lugar        text,                                 -- lugar del reto (mariapita, obradoiro…)
  dispositivo  text        not null check (char_length(dispositivo) between 6 and 40),
  creado       timestamptz not null default now(),
  unique (dia, dispositivo)                          -- un envío por móvil y día
);

create index if not exists ruc_reto_dia_puntos on public.ruc_reto (dia, puntos desc);

alter table public.ruc_reto enable row level security;

drop policy if exists "ruc ler" on public.ruc_reto;
create policy "ruc ler" on public.ruc_reto for select to anon, authenticated using (true);

drop policy if exists "ruc enviar" on public.ruc_reto;
create policy "ruc enviar" on public.ruc_reto for insert to anon, authenticated
  with check (dia between current_date - 1 and current_date + 1);

grant select, insert on public.ruc_reto to anon, authenticated;
