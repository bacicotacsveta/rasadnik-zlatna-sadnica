# Baza (Supabase)

Izvor istine: `supabase/schema.sql` (može se pokretati više puta). Svaku izmenu šeme upisati tamo i ovde.

## Enumi
- `stock_status`: `in_stock`, `low_stock`, `out_of_stock`
- `order_status`: `new`, `in_preparation`, `shipped`, `cancelled`, `returned`

## Tabele
- **admins**: `user_id` (PK → `auth.users`), `created_at`. Upis samo ručno iz SQL Editora.
- **categories**: `id`, `name`, `slug` (unique), `description` (nullable, max 600), `image_url` (nullable), `parent_id` → categories (nullable; podkategorija), `sort_order` (int, redosled prikaza), `created_at`. Sadnice se vezuju za kategorije bez dece (npr. „Vinske sorte"), glavna kategorija prikazuje i sadnice podkategorija. Kategorije i ponuda se upisuju fajlom `supabase/katalog.sql` (ne više seed-om u `schema.sql`).
- **plants**: `id`, `name`, `slug` (unique), `description`, `category_id` → categories (restrict), `price` numeric(10,2) nullable, `price_on_request` bool, `image_url`, `stock_status`, `is_active`, `created_at`, `updated_at`. Check: `price_on_request OR price IS NOT NULL`.
- **customers**: `id`, `first_name`, `last_name`, `email` (unique, lowercase), `phone`, `city`, `postal_code`, `created_at`
- **orders**: `id`, `order_number` (bigint, sekvenca od 1001), `customer_id` → customers, snapshot kupca (`first_name`, `last_name`, `phone`, `email`, `city`, `postal_code`), `subtotal`, `shipping_cost` (default 600), `total`, `status` (default `new`), `confirmation_email_sent_at` (nullable; upisuje je samo Edge Function), `created_at`, `updated_at`
- **order_items**: `id`, `order_id` → orders (cascade), `plant_id` → plants (set null), `plant_name` i `unit_price` (snapshot), `quantity` (1–99), `line_total`

## View
- **customer_stats** (`security_invoker`): kolone kupca + `orders_count`, `total_spent` (bez `cancelled`/`returned`), `last_order_at`. Vidi ga samo admin.

## Funkcije
- `is_admin()` — security definer; true ako je `auth.uid()` u `admins`.
- `set_updated_at()` — trigger na `plants` i `orders`.
- `limit_order_rate()` — trigger `orders_rate_limit` (before insert na `orders`): odbija porudžbinu ako ih je u poslednjem satu 30 ili u poslednjem danu 120 (ceo sajt).
- `create_order(p_first_name, p_last_name, p_phone, p_email, p_city, p_postal_code, p_items jsonb)` — security definer, execute za `anon` i `authenticated`.
  - `p_items`: `[{"plant_id": uuid, "quantity": int}]` (1–50 stavki, max 99 kom po sadnici; duplikati se sabiraju)
  - Validira polja (email, telefon 6–15 cifara, poštanski broj 5 cifara), odbija neaktivne / `out_of_stock` / „cena na upit" sadnice
  - Cene čita iz `plants`; `total = subtotal + 600`
  - Upsert kupca po email-u; limit 5 porudžbina po email-u na sat
  - Vraća `{order_id, order_number, subtotal, shipping_cost, total}`; greške su `raise exception` sa porukom na srpskom

## RLS (uključen na svim tabelama)
| Tabela | anon | ulogovan ne-admin | admin |
|---|---|---|---|
| categories | select | select | sve |
| plants | select aktivnih | select aktivnih | sve |
| customers, orders, order_items | — | — | select, update, delete |
| admins | — | select svog reda | select svog reda |

Insert u `customers`/`orders`/`order_items` ide samo kroz `create_order`.

## Storage
- Bucket `plant-images`: javan (čitanje preko javnog URL-a), max 5 MB, samo `image/jpeg`, `image/png`, `image/webp`. Upload/izmena/brisanje/listanje samo admin. Folderi: `plants/` (sadnice) i `categories/` (kategorije).

## Realtime
- Publikacija `supabase_realtime`: `plants`, `categories`, `orders`.

## Edge Function `send-order-email`
- Izvor: `supabase/functions/send-order-email/index.ts`. „Verify JWT" mora biti ISKLJUČEN (javni ključ `sb_publishable_…` nije JWT); proveru radi sama funkcija.
- Ulaz: `{ type, order_id }`. Porudžbinu čita iz baze service-role ključem (ne veruje zahtevu).
- `order_confirmation`: sme anonimno; prolazi samo ako je `confirmation_email_sent_at` null i porudžbina mlađa od 15 min (atomski `update … returning`). Šalje kupcu + vlasniku.
- `status_change`, `order_cancelled`: samo admin (token iz `Authorization` → `auth.getUser` → tabela `admins`). `order_cancelled` šalje samo za status `new`/`in_preparation`.
- Tajne: `BREVO_API_KEY`, `OWNER_EMAIL`, `SENDER_EMAIL` (opciono; podrazumevano `OWNER_EMAIL`).

## Seed
- 5 kategorija, 4 primer sadnice (po jedna: na stanju, niska zaliha, nema na stanju, cena na upit).


## Redizajn 2026 (akcije, hover slika, min. porudžbina)
- `plants.sale_price numeric(10,2)` — akcijska cena; `price` je stara cena (precrtana). Check: `sale_price < price`.
- `plants.hover_image_url text` — druga slika (sadnica/kalem) za hover na kartici.
- `plants.gallery_urls text[] not null default '{}'` — dodatne slike za galeriju na stranici sadnice (najviše 8, `GALLERY_MAX`). Kod čita `plants` sa `*` i šalje kolonu samo kad se galerija menja, pa sajt radi i pre nego što se kolona doda.
- `create_order` računa `coalesce(sale_price, price)` i odbija porudžbinu ispod 1200 RSD.
- `get_order_public(p_order_id uuid)` — security definer, execute za `anon` i `authenticated`; vraća jednu porudžbinu sa stavkama po tačnom id-u (bez telefona i emaila kupca), `null` ako ne postoji. Koristi je stranica `/porudzbina/$id` (QR kod za kupca).
- Stablo kategorija: `supabase/agrokom-kategorije.sql` (idempotentno, upsert po slug-u). „Svi proizvodi” (/svi-artikli) i „Proizvodi na akciji” (/akcija) su stranice, ne kategorije.

## Začinsko bilje (dec 2026)
- `supabase/zacinsko-bilje.sql`: kategorija `zacinsko-bilje` + 5 sadnica (nana-mojito, zalfija, origano, bosiljak, santolina), po 350 din, sa opisima. Slike/ikonica se dodaju naknadno (ikonica: `public/ikonice/zacinsko-bilje.webp` + slug u PHOTO listi u `CategoryIcon.tsx`).
- Tekst kategorije (uvod, saveti, FAQ) u `src/data/category-content.ts`.

## plant_extra_categories (2026-12-29)
- (plant_id, category_id) PK; sadnica se prikazuje i u dodatnoj kategoriji, adresa ostaje u glavnoj (plants.category_id).
- Javno čitanje, upis samo admin. Punjenje: `supabase/stare-sorte-dodatna-kategorija.sql` (20 starih sorti sa rasadnikmango.rs → „Stare sorte voća“).
- Čita `src/lib/catalog.ts` (fetchExtraLinks; greška = nema dodatnih), prerender/sitemap preko buildCatalog(extra).
