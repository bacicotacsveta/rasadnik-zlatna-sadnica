-- =====================================================================
-- Rasadnik Zlatna Sadnica — „Stare sorte voća“ kao DODATNA kategorija
-- Postojeće sadnice ostaju u svojoj kategoriji i prikazuju se i u „Stare sorte voća“.
-- Nalepi CEO fajl u Supabase → SQL Editor → Run. Bezbedno je pokrenuti više puta.
-- =====================================================================

-- 1) Tabela za dodatne kategorije (ista kao u schema.sql)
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

-- 2) Stare sorte → „Stare sorte voća“
insert into public.plant_extra_categories (plant_id, category_id)
select p.id, c.id
from public.plants p
join public.categories c on c.slug = 'stare-sorte-voca'
where p.category_id <> c.id
  and p.slug in (
    'oskorusa',
    'jabuka-petrovaca',
    'sadnice-domace-musmule',
    'vinova-loza-crna-tamnjanika',
    'sadnica-kruska-lubenicarka',
    'sadnice-kruske-boskova-bocica',
    'vinova-loza-vranac-neprskanac',
    'vinova-loza-bela-tamnjanika',
    'vinova-loza-lasta',
    'sadnica-jabuke-budimka',
    'sadnice-jabuke-kolacara',
    'sadnice-jabuka-kozara',
    'sadnice-visnje-sumadinke',
    'sadnica-kajsije-keckemetska-ruza',
    'sadnice-dunje-leskovacke',
    'sadnice-vinogradarske-breskve',
    'sadnice-kruske-kaludjerka',
    'sadnice-kruske-viljamova-zuta',
    'sadnice-kruske-santa-marija',
    'sadnice-smokve'
  )
on conflict do nothing;

-- 3) Samo sorte sa rasadnikmango.rs/kategorija/stare-sorte-voca — ostale izbaci iz „Stare sorte voća“
delete from public.plant_extra_categories e
using public.categories c, public.plants p
where c.id = e.category_id and p.id = e.plant_id
  and c.slug = 'stare-sorte-voca'
  and p.slug in (
    'sadnice-dunje-vranjska',
    'vinova-loza-prokupac',
    'vinova-loza-smederevka',
    'sadnice-visnje-oblacinske',
    'sadnice-sljive-crvena-ranka'
  );

-- Provera (treba da vrati 20):
select count(*) as stare_sorte
from public.plant_extra_categories e
join public.categories c on c.id = e.category_id
where c.slug = 'stare-sorte-voca';
