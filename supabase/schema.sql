-- LiteZilla Studio — esquema para la biblioteca en Supabase
-- NO hace falta ejecutarlo todavía. Se usará cuando conectemos la app a Supabase.
-- Cómo usarlo: Supabase → SQL Editor → New query → pegar todo → Run.

-- 1) Tabla de diseños
create table if not exists public.designs (
  id          uuid primary key default gen_random_uuid(),
  user_id     uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name        text not null check (char_length(name) between 1 and 120),
  category    text not null default 'general',
  width       int  not null check (width  between 1 and 200),
  height      int  not null check (height between 1 and 200),
  -- Un carácter por clavija (base 36): '0' = vacío, '1'..'c' = colores 0..11.
  -- Es la misma codificación que usa hoy la biblioteca local de la app.
  data        text not null,
  is_public   boolean not null default false,   -- true = visible para todos (paquete de ejemplo)
  created_at  timestamptz not null default now(),
  constraint designs_data_len check (char_length(data) = width * height)
);

create index if not exists designs_user_idx   on public.designs (user_id, created_at desc);
create index if not exists designs_public_idx on public.designs (is_public) where is_public;

-- 2) Seguridad por filas (RLS): cada persona solo ve y modifica lo suyo.
--    Esto es lo que protege los datos, porque la clave pública de la app es visible para cualquiera.
alter table public.designs enable row level security;

create policy "ver propios o publicos" on public.designs
  for select using (auth.uid() = user_id or is_public);

create policy "crear propios" on public.designs
  for insert with check (auth.uid() = user_id and is_public = false);

create policy "editar propios" on public.designs
  for update using (auth.uid() = user_id) with check (auth.uid() = user_id and is_public = false);

create policy "borrar propios" on public.designs
  for delete using (auth.uid() = user_id);

-- 3) Nota: los usuarios solo pueden crear diseños privados. Para publicar un diseño
--    (paquete de ejemplo visible para todos) hazlo tú desde el panel de Supabase:
--    Table Editor → designs → cambia is_public a true en esa fila.
