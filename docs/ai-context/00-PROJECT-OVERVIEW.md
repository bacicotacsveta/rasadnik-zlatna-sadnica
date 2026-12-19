# Pregled projekta

**Rasadnik Nastić** (ranije „Nakić"; folder, email `rasadniknakic@gmail.com` i ključ korpe `nakic-korpa-v1` namerno nose staro ime) — sajt za prodaju sadnica (Srbija, srpski/latinica, RSD). Dodaje se e-commerce: korpa, checkout, admin panel, email obaveštenja.

## Tech stack
- TanStack Start (React 19, SSR, file-based rute u `src/routes/`), Vite 8, TypeScript
- Tailwind 4 + shadcn/Radix (`src/components/ui/`), lucide-react, sonner, framer-motion
- react-hook-form + zod (forme), TanStack Query
- Backend: **sopstveni Supabase projekat** (Postgres, Auth, Storage, Realtime, Edge Functions) — NE Lovable Cloud
- Email: Brevo (transakcioni email API) preko Supabase Edge Function
- Build: `@lovable.dev/vite-tanstack-config` (Nitro). Hosting: **Netlify** (`netlify.toml`, `NITRO_PRESET=netlify`). Package manager: **npm**

## Struktura
- `src/routes/` — stranice (`/`, `/ponuda`, `/ponuda/$kategorija`, `/ponuda/$kategorija/$sadnica`, `/korpa`, `/placanje`, `/hvala`, `/kontakt`, `/o-nama`; admin: `/admin/sadnice`, `/admin/kategorije`, `/admin/porudzbine`, `/admin/kupci`)
- `src/components/site/` — komponente sajta; `src/components/admin/` — admin panel; `src/components/ui/` — shadcn
- `src/lib/` — `supabase.ts`, `catalog.ts`, `cart.tsx`, `orders.ts`, `order-emails.ts`, `admin-auth.ts`, `admin-catalog.ts`, `admin-orders.ts`, `admin-customers.ts`, `seo.ts`, `utils.ts`
- `src/data/` — samo `images.ts` i `faq.ts` (katalog je u bazi)
- `src/config/site.ts` — kontakt podaci, naziv
- `supabase/schema.sql` — kompletna šema baze (ručno se lepi u SQL Editor)
- `supabase/functions/send-order-email/index.ts` — Edge Function za mejlove (ručno se lepi u Dashboard editor)
- `docs/EMAIL-UPUTSTVO.md` — uputstvo vlasniku za Brevo i postavljanje funkcije
- `docs/ai-context/` — memorija projekta

## Env varijable (samo imena)
Frontend (`.env`, primer u `.env.example`):
- `VITE_SUPABASE_URL`
- `VITE_SUPABASE_ANON_KEY`

Samo server (Supabase → Edge Functions → Secrets — nikad u repo/frontend):
- `BREVO_API_KEY`
- `OWNER_EMAIL` (adresa vlasnika: prima obaveštenja, na nju idu odgovori kupaca)
- `SENDER_EMAIL` (opciono; pošiljalac potvrđen u Brevu — ako ga nema, pošiljalac je `OWNER_EMAIL`)
- `SUPABASE_URL`, `SUPABASE_SERVICE_ROLE_KEY` (automatski dostupni u Edge Functions)

## Komande
`npm run dev` · `npm run build` · `npm run test` · `npm run lint` · `npm run check:deploy` (provera pre postavljanja)
