-- Tienda universal para emprendedores — esquema Supabase (plan gratuito)
-- Ejecutar entero en Supabase > SQL Editor, una sola vez.
-- Antes de ejecutarlo, cambia el correo del dueño en la función es_dueno().

create extension if not exists pgcrypto;

create table if not exists public.tiendas (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  owner_name text not null default '',
  name text not null,
  tagline text not null default '',
  sector text not null default '',
  about text not null default '',
  phone text not null default '',
  whatsapp text not null default '',
  telegram text not null default '',
  contact_email text not null default '',
  logo_color text not null default '#1d6b4f',
  logo_image text not null default '',
  name_align text not null default 'center',
  name_font text not null default 'moderna',
  name_size text not null default 'grande',
  name_color text not null default '#14503a',
  active boolean not null default true,
  is_principal boolean not null default false,
  payments jsonb not null default '{"transferencia":false,"iban":"","titular":"","efectivo":true,"bizum":false,"bizumNumero":"","acordado":true,"instrucciones":""}'::jsonb,
  created_at timestamptz not null default now()
);

create table if not exists public.productos (
  id uuid primary key default gen_random_uuid(),
  tienda_id uuid not null references public.tiendas(id) on delete cascade,
  name text not null,
  price numeric(12,2) not null default 0,
  category text not null default '',
  description text not null default '',
  available boolean not null default true,
  image text not null default '',
  created_at timestamptz not null default now()
);

create table if not exists public.pedidos (
  id uuid primary key default gen_random_uuid(),
  tienda_id uuid not null references public.tiendas(id) on delete cascade,
  code text not null,
  customer_name text not null,
  customer_phone text not null,
  delivery text not null default 'acordar',
  payment_method text not null, -- transferencia | efectivo | bizum | acordado (sin tarjeta)
  status text not null default 'pendiente', -- pendiente | cobrado | cancelado
  claimed_paid boolean not null default false,
  items jsonb not null default '[]'::jsonb,
  total numeric(12,2) not null default 0,
  created_at timestamptz not null default now()
);

create table if not exists public.ventas (
  id uuid primary key default gen_random_uuid(),
  tienda_id uuid not null references public.tiendas(id) on delete cascade,
  pedido_id uuid references public.pedidos(id) on delete set null,
  concept text not null default '',
  amount numeric(12,2) not null,
  sale_date date not null default current_date,
  created_at timestamptz not null default now()
);

create table if not exists public.clientes_crm (
  id uuid primary key default gen_random_uuid(),
  tienda_id uuid not null references public.tiendas(id) on delete cascade,
  nombre text not null,
  telefono text not null default '',
  correo text not null default '',
  cumpleanos text not null default '', -- DD-MM
  permiso boolean not null default false,
  created_at timestamptz not null default now()
);

create table if not exists public.empresas (
  id uuid primary key default gen_random_uuid(),
  tienda_id uuid not null references public.tiendas(id) on delete cascade,
  name text not null,
  place text not null default '',
  provides text not null default '',
  product_type text not null default '',
  size text not null default 'familiar', -- grande | familiar
  phone text not null default '',
  whatsapp text not null default '',
  telegram text not null default '',
  email text not null default '',
  web text not null default '',
  created_at timestamptz not null default now()
);

-- Dueño de la plataforma (Cristian): cambia este correo por el suyo.
create or replace function public.es_dueno() returns boolean
language sql stable as $$
  select coalesce(auth.jwt() ->> 'email', '') = 'PON_AQUI_EL_CORREO_DE_CRISTIAN'
$$;

alter table public.tiendas enable row level security;
alter table public.productos enable row level security;
alter table public.pedidos enable row level security;
alter table public.ventas enable row level security;
alter table public.clientes_crm enable row level security;
alter table public.empresas enable row level security;

-- Escaparate público: tiendas activas y sus productos, para cualquiera.
create policy "tiendas activas visibles" on public.tiendas
  for select using (active = true or owner_id = auth.uid() or public.es_dueno());
create policy "productos de tiendas activas visibles" on public.productos
  for select using (exists (select 1 from public.tiendas t
    where t.id = tienda_id and (t.active = true or t.owner_id = auth.uid() or public.es_dueno())));

-- Cada emprendedor gestiona solo lo suyo.
create policy "crear mi tienda" on public.tiendas
  for insert with check (owner_id = auth.uid());
create policy "editar mi tienda" on public.tiendas
  for update using (owner_id = auth.uid() or public.es_dueno());
create policy "borrar mi tienda" on public.tiendas
  for delete using (owner_id = auth.uid());

create policy "gestionar mis productos" on public.productos
  for all using (exists (select 1 from public.tiendas t where t.id = tienda_id and t.owner_id = auth.uid()))
  with check (exists (select 1 from public.tiendas t where t.id = tienda_id and t.owner_id = auth.uid()));

-- Pedidos: el cliente crea el pedido sin cuenta; solo la tienda lo ve y lo marca cobrado.
create policy "crear pedido" on public.pedidos
  for insert with check (exists (select 1 from public.tiendas t where t.id = tienda_id and t.active = true));
create policy "ver pedidos de mi tienda" on public.pedidos
  for select using (exists (select 1 from public.tiendas t where t.id = tienda_id and t.owner_id = auth.uid()));
create policy "marcar pedidos de mi tienda" on public.pedidos
  for update using (exists (select 1 from public.tiendas t where t.id = tienda_id and t.owner_id = auth.uid()));

create policy "ventas de mi tienda" on public.ventas
  for all using (exists (select 1 from public.tiendas t where t.id = tienda_id and t.owner_id = auth.uid()))
  with check (exists (select 1 from public.tiendas t where t.id = tienda_id and t.owner_id = auth.uid()));

create policy "crm de mi tienda" on public.clientes_crm
  for all using (exists (select 1 from public.tiendas t where t.id = tienda_id and t.owner_id = auth.uid()))
  with check (exists (select 1 from public.tiendas t where t.id = tienda_id and t.owner_id = auth.uid()));

create policy "empresas de mi tienda" on public.empresas
  for all using (exists (select 1 from public.tiendas t where t.id = tienda_id and t.owner_id = auth.uid()))
  with check (exists (select 1 from public.tiendas t where t.id = tienda_id and t.owner_id = auth.uid()));

-- Panel de control del dueño: SOLO el 2 % mensual y pedidos sin cobrar.
-- No devuelve ventas, productos ni clientes de ningún emprendedor.
create or replace function public.panel_dueno()
returns table (tienda_id uuid, tienda text, emprendedor text, activa boolean,
               mes text, dos_por_ciento numeric, pedidos_sin_cobrar bigint)
language sql security definer set search_path = public as $$
  select t.id, t.name, t.owner_name, t.active,
         to_char(coalesce(v.sale_date, current_date), 'YYYY-MM') as mes,
         round(coalesce(sum(v.amount), 0) * 0.02, 2) as dos_por_ciento,
         (select count(*) from public.pedidos p where p.tienda_id = t.id and p.status = 'pendiente')
  from public.tiendas t
  left join public.ventas v on v.tienda_id = t.id
  where t.is_principal = false and public.es_dueno()
  group by t.id, t.name, t.owner_name, t.active, to_char(coalesce(v.sale_date, current_date), 'YYYY-MM')
$$;

-- Fotos de productos: crear en Supabase > Storage un bucket público
-- llamado "productos" (1 GB gratis) o guardar la foto como URL.
