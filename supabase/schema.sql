-- +decimas: tablas y reglas de acceso para Supabase.
-- Pégalo completo en Supabase → SQL Editor → New query → Run.

create table if not exists public.decimas (
  id          text primary key,
  curso       text not null,
  estudiante  text not null,
  asignatura  text not null,
  cantidad    integer not null check (cantidad between 1 and 20),
  motivo      text not null,
  detalle     text default '',
  fecha       text not null,
  creado      bigint
);

create table if not exists public.alumnos (
  id      text primary key,
  curso   text not null,
  nombre  text not null
);

alter table public.decimas enable row level security;
alter table public.alumnos enable row level security;

-- Cualquiera (estudiantes sin cuenta) puede LEER.
create policy "leer decimas" on public.decimas for select using (true);
create policy "leer alumnos" on public.alumnos for select using (true);

-- Solo usuarios con sesión iniciada (el docente) pueden ESCRIBIR.
create policy "docente escribe decimas" on public.decimas for all
  to authenticated using (true) with check (true);
create policy "docente escribe alumnos" on public.alumnos for all
  to authenticated using (true) with check (true);

-- Actualización en vivo (los estudiantes ven los cambios sin recargar).
alter publication supabase_realtime add table public.decimas;
alter publication supabase_realtime add table public.alumnos;
