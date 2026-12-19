-- =====================================================================
-- Rasadnik Zlatna Sadnica — SEO dodaci za bazu
-- Nalepi CEO fajl u Supabase → SQL Editor → Run. Može da se pokrene više puta.
-- =====================================================================

-- ---------------------------------------------------------------------
-- 1. Automatski novi build sajta kad se promeni ponuda
--    Kad se u adminu doda, izmeni ili obriše sadnica ili kategorija, baza to
--    zabeleži. Na svaka 2 minuta proverava da li ima izmena i, ako je od
--    poslednje izmene prošlo bar 3 minuta, JEDNOM pozove Netlify build hook.
--    Tako deset izmena zaredom pravi jedan build, a ne deset.
--
--    Ne radi ništa dok se ne upiše adresa build hook-a (korak na dnu odeljka).
-- ---------------------------------------------------------------------
create extension if not exists pg_net;
create extension if not exists pg_cron;

create table if not exists public.site_build (
  id           boolean primary key default true check (id),
  hook_url     text,         -- adresa Netlify build hook-a (tajna: ko je zna, može da pokrene build)
  requested_at timestamptz,  -- poslednja izmena ponude
  triggered_at timestamptz   -- poslednji put kad je build pokrenut
);
insert into public.site_build (id) values (true) on conflict (id) do nothing;

-- Tabelu ne sme da čita ni menja niko preko API-ja (ni admin sajta) — samo SQL Editor.
alter table public.site_build enable row level security;
revoke all on public.site_build from anon, authenticated;

create or replace function public.request_site_build()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  update public.site_build set requested_at = now() where id;
  return null;
end $$;

drop trigger if exists plants_request_site_build on public.plants;
create trigger plants_request_site_build
  after insert or update or delete on public.plants
  for each statement execute function public.request_site_build();

drop trigger if exists categories_request_site_build on public.categories;
create trigger categories_request_site_build
  after insert or update or delete on public.categories
  for each statement execute function public.request_site_build();

create or replace function public.run_site_build()
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  s public.site_build%rowtype;
begin
  select * into s from public.site_build where id for update;
  if coalesce(s.hook_url, '') = '' or s.requested_at is null then return; end if;
  if s.triggered_at is not null and s.triggered_at >= s.requested_at then return; end if;
  -- sačekaj da prođu 3 minuta bez novih izmena
  if s.requested_at > now() - interval '3 minutes' then return; end if;
  perform net.http_post(url := s.hook_url, body := '{}'::jsonb);
  update public.site_build set triggered_at = now() where id;
end $$;

revoke all on function public.request_site_build() from public, anon, authenticated;
revoke all on function public.run_site_build() from public, anon, authenticated;

select cron.schedule('site-build', '*/2 * * * *', $$select public.run_site_build()$$);

-- UKLJUČIVANJE (jednom, kad dobiješ adresu build hook-a sa Netlify-ja):
--   update public.site_build set hook_url = 'https://api.netlify.com/build_hooks/OVDE_TVOJ_KOD';
-- ISKLJUČIVANJE:
--   update public.site_build set hook_url = null;
-- PROVERA (kada je bila poslednja izmena i poslednji build):
--   select requested_at, triggered_at from public.site_build;
