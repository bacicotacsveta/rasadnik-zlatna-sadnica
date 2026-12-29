-- =====================================================================
-- Rasadnik Zlatna Sadnica — kompletna šema baze (Supabase / Postgres)
-- Nalepi CEO fajl u Supabase → SQL Editor → Run.
-- Fajl može bezbedno da se pokrene više puta (ne briše podatke).
-- Uputstvo za admin korisnika je na dnu fajla.
-- =====================================================================

-- ---------------------------------------------------------------------
-- 1. ENUM tipovi
-- ---------------------------------------------------------------------
do $$
begin
  if not exists (select 1 from pg_type where typname = 'stock_status') then
    create type public.stock_status as enum ('in_stock', 'low_stock', 'out_of_stock');
  end if;
  if not exists (select 1 from pg_type where typname = 'order_status') then
    create type public.order_status as enum
      ('new', 'in_preparation', 'shipped', 'cancelled', 'returned');
  end if;
end $$;

-- ---------------------------------------------------------------------
-- 2. Admini
--    Admin = korisnik iz Supabase Auth čiji je id upisan u ovu tabelu.
--    U tabelu se upisuje SAMO ručno iz SQL Editora (nema politike za upis).
-- ---------------------------------------------------------------------
create table if not exists public.admins (
  user_id    uuid primary key references auth.users (id) on delete cascade,
  created_at timestamptz not null default now()
);

create or replace function public.is_admin()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (select 1 from public.admins a where a.user_id = (select auth.uid()));
$$;

revoke all on function public.is_admin() from public;
grant execute on function public.is_admin() to anon, authenticated;

-- ---------------------------------------------------------------------
-- 3. Tabele
-- ---------------------------------------------------------------------
create table if not exists public.categories (
  id         uuid primary key default gen_random_uuid(),
  name       text not null check (char_length(btrim(name)) between 1 and 120),
  slug       text not null unique check (slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$'),
  created_at timestamptz not null default now()
);

-- Kratak opis i slika kategorije (menjaju se iz admin panela)
alter table public.categories
  add column if not exists description text
    check (description is null or char_length(description) <= 600),
  add column if not exists image_url text;

-- Podkategorije (parent_id) i redosled prikaza (sort_order)
alter table public.categories
  add column if not exists parent_id uuid references public.categories (id) on delete restrict,
  add column if not exists sort_order integer not null default 0;

create index if not exists categories_parent_id_idx on public.categories (parent_id);

create table if not exists public.plants (
  id               uuid primary key default gen_random_uuid(),
  name             text not null check (char_length(btrim(name)) between 1 and 160),
  slug             text not null unique check (slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$'),
  description      text not null default '' check (char_length(description) <= 15000),
  category_id      uuid not null references public.categories (id) on delete restrict,
  price            numeric(10,2) check (price is null or price >= 0),
  price_on_request boolean not null default false,
  image_url        text,
  stock_status     public.stock_status not null default 'in_stock',
  is_active        boolean not null default true,
  created_at       timestamptz not null default now(),
  updated_at       timestamptz not null default now(),
  -- sadnica mora imati ili cenu ili oznaku "Cena na upit"
  constraint plants_price_or_request check (price_on_request or price is not null)
);

-- Akcija: sale_price je nova (niža) cena; price ostaje stara cena (prikazuje se precrtano).
alter table public.plants add column if not exists sale_price numeric(10,2);
-- Opis sadnice: do 15000 znakova (duži stručni opisi sa podnaslovima).
alter table public.plants drop constraint if exists plants_description_check;
alter table public.plants add constraint plants_description_check
  check (char_length(description) <= 15000);

alter table public.plants drop constraint if exists plants_sale_price_check;
alter table public.plants add constraint plants_sale_price_check
  check (sale_price is null or (price is not null and sale_price >= 0 and sale_price < price));

-- Druga slika (sadnica/kalem) koja se prikazuje kad se mišem pređe preko kartice proizvoda.
alter table public.plants add column if not exists hover_image_url text;

-- Dodatne slike sadnice (galerija na stranici sadnice), redom kojim se prikazuju.
alter table public.plants add column if not exists gallery_urls text[] not null default '{}';

create table if not exists public.customers (
  id          uuid primary key default gen_random_uuid(),
  first_name  text not null,
  last_name   text not null,
  email       text not null unique check (email = lower(email)),
  phone       text not null,
  address     text not null default '',
  city        text not null,
  postal_code text not null,
  created_at  timestamptz not null default now()
);

-- Ako je tabela već postojala pre uvođenja adrese, "create table if not exists"
-- iznad ne dodaje novu kolonu — mora eksplicitno.
alter table public.customers add column if not exists address text not null default '';

-- Email kupca je OPCION (porudžbina može i bez njega). Postojeće baze: skini NOT NULL.
alter table public.customers alter column email drop not null;

create sequence if not exists public.order_number_seq start with 1001;

create table if not exists public.orders (
  id            uuid primary key default gen_random_uuid(),
  order_number  bigint not null unique default nextval('public.order_number_seq'),
  customer_id   uuid not null references public.customers (id) on delete restrict,
  first_name    text not null,
  last_name     text not null,
  phone         text not null,
  email         text not null,
  address       text not null default '',
  city          text not null,
  postal_code   text not null,
  subtotal      numeric(10,2) not null check (subtotal >= 0),
  shipping_cost numeric(10,2) not null default 0 check (shipping_cost >= 0),
  total         numeric(10,2) not null check (total >= 0),
  status        public.order_status not null default 'new',
  created_at    timestamptz not null default now(),
  updated_at    timestamptz not null default now()
);

alter table public.orders add column if not exists address text not null default '';
alter table public.orders alter column email drop not null;

alter sequence public.order_number_seq owned by public.orders.order_number;

-- Kada je kupcu poslata potvrda porudžbine (da se mejl ne pošalje dvaput).
-- Upisuje je samo Edge Function send-order-email.
alter table public.orders
  add column if not exists confirmation_email_sent_at timestamptz;

create table if not exists public.order_items (
  id         uuid primary key default gen_random_uuid(),
  order_id   uuid not null references public.orders (id) on delete cascade,
  -- null ako je sadnica kasnije obrisana; naziv i cena ostaju kao snapshot
  plant_id   uuid references public.plants (id) on delete set null,
  plant_name text not null,
  unit_price numeric(10,2) not null check (unit_price >= 0),
  quantity   integer not null check (quantity between 1 and 99),
  line_total numeric(10,2) not null check (line_total >= 0)
);

create index if not exists plants_category_id_idx   on public.plants (category_id);
create index if not exists orders_customer_id_idx   on public.orders (customer_id);
create index if not exists orders_status_idx        on public.orders (status);
create index if not exists orders_created_at_idx    on public.orders (created_at desc);
create index if not exists order_items_order_id_idx on public.order_items (order_id);

-- ---------------------------------------------------------------------
-- 4. Trigger za updated_at
-- ---------------------------------------------------------------------
create or replace function public.set_updated_at()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.updated_at := now();
  return new;
end $$;

drop trigger if exists plants_set_updated_at on public.plants;
create trigger plants_set_updated_at
  before update on public.plants
  for each row execute function public.set_updated_at();

drop trigger if exists orders_set_updated_at on public.orders;
create trigger orders_set_updated_at
  before update on public.orders
  for each row execute function public.set_updated_at();

-- ---------------------------------------------------------------------
-- 5. View: kupci sa agregatima (broj porudžbina, ukupno potrošeno)
--    security_invoker = RLS važi i kroz view (vidi ga samo admin).
--    "Ukupno potrošeno" ne računa otkazane i vraćene porudžbine.
-- ---------------------------------------------------------------------
-- "create or replace view" ne dozvoljava da se postojećoj koloni promeni mesto
-- (Postgres bi to video kao preimenovanje kolone na toj poziciji) — zato drop pre create.
drop view if exists public.customer_stats;

create view public.customer_stats
with (security_invoker = true) as
select
  c.id,
  c.first_name,
  c.last_name,
  c.email,
  c.phone,
  c.address,
  c.city,
  c.postal_code,
  c.created_at,
  count(o.id)::int as orders_count,
  coalesce(sum(o.total) filter (where o.status not in ('cancelled', 'returned')), 0)::numeric(12,2)
    as total_spent,
  max(o.created_at) as last_order_at
from public.customers c
left join public.orders o on o.customer_id = c.id
group by c.id;

-- ---------------------------------------------------------------------
-- 6. Privilegije (RLS ispod dodatno sužava pristup)
-- ---------------------------------------------------------------------
revoke all on public.admins, public.categories, public.plants, public.customers,
              public.orders, public.order_items, public.customer_stats
  from anon, authenticated;

grant select on public.categories, public.plants to anon, authenticated;
grant insert, update, delete on public.categories, public.plants to authenticated;
grant select on public.admins to authenticated;
grant select, update, delete on public.customers, public.orders, public.order_items to authenticated;
grant select on public.customer_stats to authenticated;

-- Edge funkcija send-order-email radi kao service_role (čita porudžbinu, beleži da je
-- potvrda poslata, proverava admina). Novi Supabase projekti tu ulogu ne dobijaju sami.
grant select, update on public.orders to service_role;
grant select on public.order_items, public.admins to service_role;

-- ---------------------------------------------------------------------
-- 7. RLS — uključen na SVIM tabelama
-- ---------------------------------------------------------------------
alter table public.admins      enable row level security;
alter table public.categories  enable row level security;
alter table public.plants      enable row level security;
alter table public.customers   enable row level security;
alter table public.orders      enable row level security;
alter table public.order_items enable row level security;

-- admins: korisnik vidi samo svoj red (provera "da li sam admin"); upis samo iz SQL Editora
drop policy if exists "admins_select_own" on public.admins;
create policy "admins_select_own" on public.admins
  for select to authenticated
  using (user_id = (select auth.uid()));

-- categories: svi čitaju, samo admin piše
drop policy if exists "categories_public_read" on public.categories;
create policy "categories_public_read" on public.categories
  for select to anon, authenticated
  using (true);

drop policy if exists "categories_admin_insert" on public.categories;
create policy "categories_admin_insert" on public.categories
  for insert to authenticated with check ((select public.is_admin()));

drop policy if exists "categories_admin_update" on public.categories;
create policy "categories_admin_update" on public.categories
  for update to authenticated
  using ((select public.is_admin())) with check ((select public.is_admin()));

drop policy if exists "categories_admin_delete" on public.categories;
create policy "categories_admin_delete" on public.categories
  for delete to authenticated using ((select public.is_admin()));

-- plants: javnost čita samo aktivne, admin čita sve i piše
drop policy if exists "plants_public_read_active" on public.plants;
create policy "plants_public_read_active" on public.plants
  for select to anon, authenticated
  using (is_active or (select public.is_admin()));

drop policy if exists "plants_admin_insert" on public.plants;
create policy "plants_admin_insert" on public.plants
  for insert to authenticated with check ((select public.is_admin()));

drop policy if exists "plants_admin_update" on public.plants;
create policy "plants_admin_update" on public.plants
  for update to authenticated
  using ((select public.is_admin())) with check ((select public.is_admin()));

drop policy if exists "plants_admin_delete" on public.plants;
create policy "plants_admin_delete" on public.plants
  for delete to authenticated using ((select public.is_admin()));

-- plant_extra_categories: ista sadnica prikazana i u DODATNIM kategorijama
-- (npr. Kruška Kaluđerka: glavna „Sadnice kruške“, dodatna „Stare sorte voća“).
-- Adresa sadnice ostaje u glavnoj kategoriji (plants.category_id).
create table if not exists public.plant_extra_categories (
  plant_id    uuid not null references public.plants (id) on delete cascade,
  category_id uuid not null references public.categories (id) on delete cascade,
  primary key (plant_id, category_id)
);
create index if not exists plant_extra_categories_category_idx
  on public.plant_extra_categories (category_id);

grant select on public.plant_extra_categories to anon, authenticated;
grant insert, update, delete on public.plant_extra_categories to authenticated;
alter table public.plant_extra_categories enable row level security;

drop policy if exists "plant_extra_categories_public_read" on public.plant_extra_categories;
create policy "plant_extra_categories_public_read" on public.plant_extra_categories
  for select to anon, authenticated using (true);

drop policy if exists "plant_extra_categories_admin_write" on public.plant_extra_categories;
create policy "plant_extra_categories_admin_write" on public.plant_extra_categories
  for all to authenticated
  using ((select public.is_admin())) with check ((select public.is_admin()));

-- customers / orders / order_items: samo admin (čitanje, izmena, brisanje).
-- Upis NE postoji kao politika — porudžbine nastaju isključivo kroz create_order().
drop policy if exists "customers_admin_select" on public.customers;
create policy "customers_admin_select" on public.customers
  for select to authenticated using ((select public.is_admin()));

drop policy if exists "customers_admin_update" on public.customers;
create policy "customers_admin_update" on public.customers
  for update to authenticated
  using ((select public.is_admin())) with check ((select public.is_admin()));

drop policy if exists "customers_admin_delete" on public.customers;
create policy "customers_admin_delete" on public.customers
  for delete to authenticated using ((select public.is_admin()));

drop policy if exists "orders_admin_select" on public.orders;
create policy "orders_admin_select" on public.orders
  for select to authenticated using ((select public.is_admin()));

drop policy if exists "orders_admin_update" on public.orders;
create policy "orders_admin_update" on public.orders
  for update to authenticated
  using ((select public.is_admin())) with check ((select public.is_admin()));

drop policy if exists "orders_admin_delete" on public.orders;
create policy "orders_admin_delete" on public.orders
  for delete to authenticated using ((select public.is_admin()));

drop policy if exists "order_items_admin_select" on public.order_items;
create policy "order_items_admin_select" on public.order_items
  for select to authenticated using ((select public.is_admin()));

drop policy if exists "order_items_admin_update" on public.order_items;
create policy "order_items_admin_update" on public.order_items
  for update to authenticated
  using ((select public.is_admin())) with check ((select public.is_admin()));

drop policy if exists "order_items_admin_delete" on public.order_items;
create policy "order_items_admin_delete" on public.order_items
  for delete to authenticated using ((select public.is_admin()));

-- ---------------------------------------------------------------------
-- 8. RPC: create_order — jedini način da kupac (anonimno) napravi porudžbinu
--    p_items: [{"plant_id": "<uuid>", "quantity": 2}, ...]
--    Cene se čitaju ISKLJUČIVO iz tabele plants. Vraća:
--    {"order_id", "order_number", "subtotal", "shipping_cost", "total"}
-- ---------------------------------------------------------------------
-- Stara verzija (bez adrese) imala je drugačiji broj parametara — mora se obrisati,
-- jer "create or replace" ne menja funkciju ako se broj parametara razlikuje.
drop function if exists public.create_order(text, text, text, text, text, text, jsonb);

create or replace function public.create_order(
  p_first_name  text,
  p_last_name   text,
  p_phone       text,
  p_email       text,
  p_address     text,
  p_city        text,
  p_postal_code text,
  p_items       jsonb
)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  -- Dostava se NE naplaćuje preko sajta (cena nije fiksna, dogovara se telefonom).
  v_shipping constant numeric(10,2) := 0;

  v_first   text := btrim(coalesce(p_first_name, ''));
  v_last    text := btrim(coalesce(p_last_name, ''));
  v_phone   text := btrim(coalesce(p_phone, ''));
  v_email   text := lower(btrim(coalesce(p_email, '')));
  v_address text := btrim(coalesce(p_address, ''));
  v_city    text := btrim(coalesce(p_city, ''));
  v_postal  text := btrim(coalesce(p_postal_code, ''));

  v_elem     jsonb;
  v_plant_id uuid;
  v_qty      integer;
  v_map      jsonb := '{}'::jsonb;   -- plant_id -> ukupna količina
  v_entry    record;
  v_plant    public.plants%rowtype;
  v_subtotal numeric(10,2) := 0;
  v_total    numeric(10,2);

  v_customer_id  uuid;
  v_order_id     uuid;
  v_order_number bigint;
begin
  -- 1) Validacija podataka kupca (email je opcion)
  if v_first = '' or v_last = '' or v_phone = '' or v_address = '' or v_city = '' or v_postal = '' then
    raise exception 'Popunite sva obavezna polja.';
  end if;
  if char_length(v_first) > 60 or char_length(v_last) > 60 then
    raise exception 'Ime i prezime su predugački.';
  end if;
  if char_length(v_address) > 120 then
    raise exception 'Adresa je predugačka.';
  end if;
  if char_length(v_city) > 80 then
    raise exception 'Naziv grada je predugačak.';
  end if;
  if v_email = '' then
    v_email := null;
  elsif char_length(v_email) > 254 or v_email !~ '^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$' then
    raise exception 'Email adresa nije ispravna.';
  end if;
  if char_length(v_phone) > 30
     or regexp_replace(v_phone, '[ ./()-]', '', 'g') !~ '^\+?[0-9]{6,15}$' then
    raise exception 'Broj telefona nije ispravan.';
  end if;
  if v_postal !~ '^[0-9]{5}$' then
    raise exception 'Poštanski broj mora imati 5 cifara.';
  end if;

  -- 2) Validacija korpe
  if p_items is null or jsonb_typeof(p_items) <> 'array' or jsonb_array_length(p_items) = 0 then
    raise exception 'Korpa je prazna.';
  end if;
  if jsonb_array_length(p_items) > 50 then
    raise exception 'Korpa ima previše stavki.';
  end if;

  for v_elem in select * from jsonb_array_elements(p_items)
  loop
    begin
      v_plant_id := (v_elem ->> 'plant_id')::uuid;
      v_qty      := (v_elem ->> 'quantity')::integer;
    exception when others then
      raise exception 'Neispravna stavka u korpi.';
    end;
    if v_plant_id is null or v_qty is null or v_qty < 1 then
      raise exception 'Neispravna stavka u korpi.';
    end if;
    v_qty := v_qty + coalesce((v_map ->> v_plant_id::text)::integer, 0);
    if v_qty > 99 then
      raise exception 'Najveća količina po sadnici je 99.';
    end if;
    v_map := jsonb_set(v_map, array[v_plant_id::text], to_jsonb(v_qty));
  end loop;

  -- 3) Provera sadnica i računanje međuzbira iz baze
  for v_entry in select key, value::integer as qty from jsonb_each_text(v_map)
  loop
    select * into v_plant
    from public.plants
    where id = v_entry.key::uuid and is_active
    for share;

    if not found then
      raise exception 'Jedna od sadnica iz korpe više nije u ponudi.';
    end if;
    if v_plant.stock_status = 'out_of_stock' then
      raise exception 'Sadnica "%" trenutno nije na stanju.', v_plant.name;
    end if;
    if v_plant.price_on_request or v_plant.price is null then
      raise exception 'Sadnica "%" se ne može naručiti online (cena na upit).', v_plant.name;
    end if;

    v_subtotal := v_subtotal + coalesce(v_plant.sale_price, v_plant.price) * v_entry.qty;
  end loop;

  -- Minimalna porudžbina: 1200 RSD (isto kao MIN_ORDER_TOTAL u src/config/shop.ts)
  if v_subtotal < 1200 then
    raise exception 'Minimalna vrednost porudžbine je 1.200 RSD.';
  end if;

  v_total := v_subtotal + v_shipping;

  -- 4) Kupac: sa email-om — napravi ili ažuriraj po email-u;
  --    bez email-a — pronađi po telefonu (među kupcima bez email-a) ili napravi novog.
  if v_email is not null then
    insert into public.customers (first_name, last_name, email, phone, address, city, postal_code)
    values (v_first, v_last, v_email, v_phone, v_address, v_city, v_postal)
    on conflict (email) do update
      set first_name  = excluded.first_name,
          last_name   = excluded.last_name,
          phone       = excluded.phone,
          address     = excluded.address,
          city        = excluded.city,
          postal_code = excluded.postal_code
    returning id into v_customer_id;
  else
    select c.id into v_customer_id
    from public.customers c
    where c.email is null and c.phone = v_phone
    order by c.created_at desc
    limit 1;
    if v_customer_id is null then
      insert into public.customers (first_name, last_name, email, phone, address, city, postal_code)
      values (v_first, v_last, null, v_phone, v_address, v_city, v_postal)
      returning id into v_customer_id;
    else
      update public.customers
        set first_name = v_first, last_name = v_last, address = v_address,
            city = v_city, postal_code = v_postal
      where id = v_customer_id;
    end if;
  end if;

  -- 5) Zaštita od spama: najviše 5 porudžbina po kupcu u sat vremena
  if (select count(*) from public.orders o
      where o.customer_id = v_customer_id
        and o.created_at > now() - interval '1 hour') >= 5 then
    raise exception 'Previše porudžbina u kratkom roku. Pokušajte kasnije ili nas pozovite.';
  end if;

  -- 6) Porudžbina + stavke (naziv i cena kao snapshot)
  insert into public.orders
    (customer_id, first_name, last_name, phone, email, address, city, postal_code,
     subtotal, shipping_cost, total)
  values
    (v_customer_id, v_first, v_last, v_phone, v_email, v_address, v_city, v_postal,
     v_subtotal, v_shipping, v_total)
  returning id, order_number into v_order_id, v_order_number;

  insert into public.order_items
    (order_id, plant_id, plant_name, unit_price, quantity, line_total)
  select v_order_id, p.id, p.name,
         coalesce(p.sale_price, p.price),
         m.value::integer,
         coalesce(p.sale_price, p.price) * m.value::integer
  from jsonb_each_text(v_map) m
  join public.plants p on p.id = m.key::uuid;

  return jsonb_build_object(
    'order_id',      v_order_id,
    'order_number',  v_order_number,
    'subtotal',      v_subtotal,
    'shipping_cost', v_shipping,
    'total',         v_total
  );
end $$;

revoke all on function public.create_order(text, text, text, text, text, text, text, jsonb) from public;
grant execute on function public.create_order(text, text, text, text, text, text, text, jsonb)
  to anon, authenticated;

-- ---------------------------------------------------------------------
-- 8a. RPC: get_order_public — kupac gleda SVOJU porudžbinu preko linka / QR koda
--     Ključ je id porudžbine (nasumičan uuid koji zna samo kupac: dobija ga na
--     stranici „Hvala” i u mejlu). Bez tačnog id-a ne vraća ništa; porudžbine se
--     ne mogu izlistati. Namerno NE vraća telefon i email kupca.
-- ---------------------------------------------------------------------
create or replace function public.get_order_public(p_order_id uuid)
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  select jsonb_build_object(
    'order_number',  o.order_number,
    'status',        o.status,
    'created_at',    o.created_at,
    'first_name',    o.first_name,
    'last_name',     o.last_name,
    'address',       o.address,
    'city',          o.city,
    'postal_code',   o.postal_code,
    'subtotal',      o.subtotal,
    'shipping_cost', o.shipping_cost,
    'total',         o.total,
    'items', coalesce((
      select jsonb_agg(jsonb_build_object(
               'plant_name', i.plant_name,
               'unit_price', i.unit_price,
               'quantity',   i.quantity,
               'line_total', i.line_total
             ) order by i.plant_name)
      from public.order_items i
      where i.order_id = o.id
    ), '[]'::jsonb)
  )
  from public.orders o
  where o.id = p_order_id;
$$;

revoke all on function public.get_order_public(uuid) from public;
grant execute on function public.get_order_public(uuid) to anon, authenticated;

-- ---------------------------------------------------------------------
-- 8b. Zaštita od zloupotrebe: ukupan broj porudžbina u jedinici vremena
--     Porudžbinu može da pošalje bilo ko, a svaka šalje i mejlove. Bez ovoga
--     neko može da zatrpa bazu lažnim porudžbinama i potroši dnevni limit mejlova.
--     Granice (30 na sat, 120 na dan, za ceo sajt) menjaju se ovde.
-- ---------------------------------------------------------------------
create or replace function public.limit_order_rate()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if (select count(*) from public.orders where created_at > now() - interval '1 hour') >= 30
     or (select count(*) from public.orders where created_at > now() - interval '1 day') >= 120 then
    raise exception 'Trenutno ne možemo da primimo porudžbinu preko sajta. Pokušajte kasnije ili nas pozovite.';
  end if;
  return new;
end $$;

drop trigger if exists orders_rate_limit on public.orders;
create trigger orders_rate_limit
  before insert on public.orders
  for each row execute function public.limit_order_rate();

-- ---------------------------------------------------------------------
-- 9. Storage: bucket plant-images (javno čitanje, upload samo admin)
--    Ograničenje: jpg/png/webp, najviše 5 MB.
-- ---------------------------------------------------------------------
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('plant-images', 'plant-images', true, 5242880,
        array['image/jpeg', 'image/png', 'image/webp'])
on conflict (id) do update
  set public             = excluded.public,
      file_size_limit    = excluded.file_size_limit,
      allowed_mime_types = excluded.allowed_mime_types;

-- Javni bucket služi slike preko javnog URL-a bez SELECT politike
-- (namerno je nema za anon, da niko ne može da izlista sve fajlove).
drop policy if exists "plant_images_admin_select" on storage.objects;
create policy "plant_images_admin_select" on storage.objects
  for select to authenticated
  using (bucket_id = 'plant-images' and (select public.is_admin()));

drop policy if exists "plant_images_admin_insert" on storage.objects;
create policy "plant_images_admin_insert" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'plant-images' and (select public.is_admin()));

drop policy if exists "plant_images_admin_update" on storage.objects;
create policy "plant_images_admin_update" on storage.objects
  for update to authenticated
  using (bucket_id = 'plant-images' and (select public.is_admin()))
  with check (bucket_id = 'plant-images' and (select public.is_admin()));

drop policy if exists "plant_images_admin_delete" on storage.objects;
create policy "plant_images_admin_delete" on storage.objects
  for delete to authenticated
  using (bucket_id = 'plant-images' and (select public.is_admin()));

-- ---------------------------------------------------------------------
-- 10. Realtime: live stanje sadnica na sajtu i nove porudžbine u adminu
--     (Realtime poštuje RLS — porudžbine dobija samo admin.)
-- ---------------------------------------------------------------------
do $$
declare
  t text;
begin
  foreach t in array array['plants', 'categories', 'orders']
  loop
    if not exists (
      select 1 from pg_publication_tables
      where pubname = 'supabase_realtime' and schemaname = 'public' and tablename = t
    ) then
      execute format('alter publication supabase_realtime add table public.%I', t);
    end if;
  end loop;
end $$;

-- ---------------------------------------------------------------------
-- 11. Kategorije i sadnice
--     Nisu u ovom fajlu: posle ovog fajla pokreni supabase/katalog.sql
--     (6 kategorija, 2 podkategorije i cela ponuda sa cenama).
-- ---------------------------------------------------------------------

-- =====================================================================
-- UPUTSTVO: KAKO NAPRAVITI ADMIN KORISNIKA
-- =====================================================================
-- 1. Supabase Dashboard → Authentication → Users → "Add user" → "Create new user".
--    Unesi email i JAKU lozinku, štikliraj "Auto Confirm User".
--
-- 2. Preporuka: Authentication → Sign In / Providers → isključi "Allow new users
--    to sign up", da niko sa strane ne može da napravi nalog. (I ako ostane
--    uključeno, novi nalog NIJE admin dok ga ručno ne upišeš u tabelu admins.)
--
-- 3. U SQL Editoru pokreni (zameni email svojim):
--
--      insert into public.admins (user_id)
--      select id from auth.users where email = 'tvoj@email.com'
--      on conflict do nothing;
--
-- 4. Provera (treba da vrati jedan red):
--
--      select u.email from public.admins a join auth.users u on u.id = a.user_id;
--
-- Uklanjanje admina:
--      delete from public.admins
--      where user_id = (select id from auth.users where email = 'tvoj@email.com');
-- =====================================================================
