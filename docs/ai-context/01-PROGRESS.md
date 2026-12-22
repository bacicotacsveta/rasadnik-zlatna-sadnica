# Napredak po fazama

Pravilo: jedna faza po jedna; na sledeću se prelazi tek kad vlasnik potvrdi.

| Faza | Opis | Status |
|---|---|---|
| 0 | Analiza i priprema | ✅ gotovo |
| 1 | Supabase baza (`supabase/schema.sql`) | ✅ gotovo |
| 2 | Katalog povezan sa bazom | ✅ gotovo |
| 3 | Stranica pojedinačne sadnice | ✅ gotovo |
| 4 | Korpa | ✅ gotovo |
| 5 | Checkout | ✅ gotovo |
| 6 | Admin – osnova i prijava | ✅ gotovo |
| 7 | Admin – Sadnice (+ kategorije) | ✅ gotovo |
| 8 | Admin – Porudžbine | ✅ gotovo |
| 9 | Admin – Kupci | ✅ gotovo |
| 10 | Email obaveštenja (Brevo) | 🔄 kod napisan — čeka da vlasnik podesi Brevo, postavi funkciju i proba |
| 11 | Završno testiranje | ⏳ čeka |
| — | Priprema za Netlify + bezbednost (van spiska faza) | ✅ urađeno lokalno — sajt još NIJE postavljen |
| SEO | SEO/GEO u 8 faza — status i audit u `06-SEO-GEO.md` | ✅ faze 0–2 i delovi 3, 4, 6 objavljeni; dodata stranica `/povracaj`; vlasnik je odobrio i zaključio posao (ostatak faza 4, 5, 7, 8 nije rađen — vidi `06-SEO-GEO.md`) |

## Favicon, telefon, dizajn i statički HTML — urađeno (nije objavljeno)
- Favicon (`public/favicon.ico` od vlasnika) + `apple-touch-icon.png`; logo u headeru/footeru/adminu je sada `public/logo.webp` (7 kB umesto 1,3 MB `logonale.png`).
- Telefon svuda `062 144 6246` (`src/config/site.ts`: `phone`, `phoneIntl`, `phoneHref`, Viber, WhatsApp, novi `smsLink`). SMS link dodat u footer, Kontakt i stranicu sadnice. Promenjen i u Edge funkciji za mejlove (**vlasnik mora ponovo da je nalepi u Supabase**).
- Dizajn sajta: čistija pozadina i ivice, tri nivoa senke (`elev-1`, `shadow-soft`, `shadow-lift`), ravna dugmad bez gradijenta, sređena kartica sadnice (cena istaknuta), uklonjene beskonačne animacije ukrasa.
- Dizajn admina: svetao bočni meni sa logom, siva pozadina i bele kartice sa senkom, sans naslovi, sadržaj ograničene širine.
- Statički HTML: `scripts/prerender.mjs` posle builda snima `/`, `/o-nama`, `/kontakt` u `dist/`. Build za Netlify je sada `npm run build:netlify`.
- Provereno: `npm run check:deploy` prolazi (uključujući novi korak za statičke stranice), `tsc`, lint, test; statički HTML sadrži nov broj, sve četiri vrste linkova i obe ikone.
- **Nije provereno:** izgled novog dizajna (nisam ga video u browseru), SMS/Viber linkovi na telefonu, ponašanje statičkih stranica na Netlify-ju.

## Priprema za Netlify i bezbednost — urađeno
- `netlify.toml`: build `npm run build`, publish `dist`, `NITRO_PRESET=netlify` (bez toga build cilja Cloudflare), Node 22, zaglavlja za statičke fajlove.
- `src/lib/security-headers.ts` + `src/server.ts`: CSP, HSTS, X-Frame-Options, nosniff, Referrer-Policy, Permissions-Policy, COOP na svim odgovorima servera, samo u produkciji.
- `supabase/schema.sql` 8b: trigger `orders_rate_limit` (30 porudžbina/sat, 120/dan za ceo sajt). **Vlasnik još treba da pokrene SQL.**
- `src/lib/seo.ts`: JSON-LD više ne može da zatvori `<script>` tag tekstom iz baze. Stranica greške 500 prevedena na srpski. `robots.txt` zabranjuje `/admin`, `/korpa`, `/placanje`, `/hvala`.
- `scripts/check-deploy.mjs` (`npm run check:deploy`): build za Netlify, poziv izgrađene funkcije (9 stranica, 6 zaglavlja, admin bez prijave), pretraga tajnih ključeva u izlazu. Prošlo: sve provere, 0 ključeva u 155 fajlova.
- **Nije provereno:** stvarno postavljanje na Netlify (nema naloga ni Git repozitorijuma), ponašanje CSP-a u pravom browseru (slike iz Storage-a, Realtime, mapa), Netlify-jeva provera tajni.
- **Nije rešeno:** `npm audit` prijavljuje ranjivosti u `vite` 8.1.5 (tiču se dev servera; ispravka je verzija van opsega koji Lovable konfiguracija navodi — nije dirano); CORS Edge funkcije je `*`; kontakt forma samo simulira slanje.

## Faza 0 — urađeno
- Pregledan projekat, napravljen `docs/ai-context/`.
- Instaliran `@supabase/supabase-js`; klijent u `src/lib/supabase.ts`.
- `.env.example` (`VITE_SUPABASE_URL`, `VITE_SUPABASE_ANON_KEY`); `.env` dodat u `.gitignore`.
- Ažurirana pravila u `AGENTS.md`.

## Faza 1 — urađeno
- `supabase/schema.sql`: enumi, tabele, indeksi, `updated_at` trigger, view `customer_stats`, privilegije, RLS, RPC `create_order`, bucket `plant-images`, Realtime, seed, uputstvo za admina.
- Vlasnik je pokrenuo SQL bez greške. `.env` je napravljen (lokalno, nije u repou).
- Provereno javnim ključem: kategorije i sadnice se čitaju (5 + 4 seed reda), anonimno čitanje `orders` je odbijeno.
- **Nije testirano:** `create_order` (testirati u Fazi 5), admin politike i upload slika (Faze 6–7).

## Faza 2 — urađeno
- `src/lib/catalog.ts`: čitanje kategorija i sadnica iz Supabase, pozivano iz loadera ruta (SSR ostaje).
- Root loader učitava kategorije (header, footer, početna, kontakt) — hook `useCategories()`.
- `/ponuda`, `/ponuda/$kategorija`, `/ponuda/$kategorija/$sadnica` i početna čitaju iz baze.
- `ProductCard`: slika, naziv, kategorija, cena ili „Cena na upit", oznaka „Niska zaliha" / „Nema na stanju".
- Live: `CatalogLive` (Realtime na `plants` i `categories` + osvežavanje pri povratku na karticu) zove `router.invalidate()`.
- Obrisano: statički katalog, sadni kalendar, pronalazač sadnica, „Moj spisak" (već sada, jer je zavisio od statičkog kataloga), email sa sajta.
- `categories` dobija kolone `description` i `image_url` (u `schema.sql`; vlasnik treba da pokrene kratak SQL). Kod radi i pre toga.
- Provereno: `tsc` čist, test prolazi, SSR vraća 200 za sve stranice i 404 za nepostojeću kategoriju/sadnicu, cene i oznake stanja su u HTML-u.
- **Nije provereno u browseru:** Realtime osvežavanje (treba promeniti stanje sadnice u bazi dok je sajt otvoren).
- Stranica sadnice je prebačena na bazu, ali **bez dugmeta „Dodaj u korpu"** — to je Faza 3/4.

## Faze 3 i 4 — urađeno (zajedno, po dogovoru sa vlasnikom)
- Stranica sadnice: izbor količine + „Dodaj u korpu"; „Nema na stanju" → dugme onemogućeno; „Cena na upit" → nema dugmeta, samo poziv/Viber.
- Kartica sadnice: dugme „Dodaj u korpu" (isto ponašanje).
- `src/lib/cart.tsx`: korpa u localStorage (`nakic-korpa-v1`); cene i stanje se osvežavaju iz baze pri učitavanju, otvaranju korpe i na `/korpa`. Nedostupne stavke ostaju vidljive ali ne ulaze u zbir.
- Ikonica korpe sa brojem u headeru otvara drawer: stavke (+/−, ukloni), međuzbir, dostava, ukupno, „Idi na plaćanje" / „Pogledaj korpu" / „Nastavi kupovinu".
- Stranica `/korpa` sa rezimeom, „Idi na plaćanje" i „Nastavi kupovinu"; prazno stanje.
- Dostava i najveća količina: `src/config/shop.ts`.
- `/placanje` je **privremena stranica** („u pripremi") — prava forma je Faza 5.
- Tekstovi „Kako do sadnice" (početna) i česta pitanja prepisani: naručivanje preko sajta, plaćanje samo pouzećem.
- Provereno: `tsc` čist, test prolazi, SSR 200 za `/korpa`, `/placanje` i stranice sadnica; dugme postoji / onemogućeno / izostaje prema stanju sadnice.
- **Nije provereno u browseru:** dodavanje u korpu, drawer, +/−, čuvanje posle osvežavanja, izgled na telefonu.
- Vlasnik je testirao korpu u browseru i potvrdio da radi.

## Faza 5 — urađeno
- `/placanje`: forma (Ime, Prezime, Broj telefona, Email, Grad, Poštanski broj) sa zod validacijom istom kao u `create_order`; rezime porudžbine pored forme; napomena „Plaćanje pouzećem".
- Dugme „Naruči" je onemogućeno dok forma nije ispravna i tokom slanja (+ zaštita od duplog klika).
- `src/lib/orders.ts` → `placeOrder()` zove RPC `create_order` (šalje samo `plant_id` i količinu dostupnih stavki).
- Posle uspeha: prelazak na `/hvala?broj=<order_number>`, pa pražnjenje korpe. Greška iz baze se prikazuje kupcu, a korpa se osvežava.
- Prazna/nedostupna korpa na `/placanje` → poruka i link na ponudu.
- Provereno na pravoj bazi: `create_order` odbija loš poštanski broj, sadnicu bez stanja, „cenu na upit", praznu korpu i količinu 0 (poruke na srpskom, ništa nije upisano). `tsc`, lint i test čisti; `/placanje` i `/hvala` vraćaju 200.
- **Nije provereno:** uspešna porudžbina (upis u bazu) i forma u browseru — čeka se probna porudžbina vlasnika.
- Vlasnik je napravio probnu porudžbinu i probao neispravan unos — radi. (U bazi postoji bar jedna prava porudžbina.)

## Faza 6 — urađeno
- `/admin` layout (`src/routes/admin.tsx`): prijava email + lozinka (Supabase Auth); panel se prikazuje samo ako RPC `is_admin()` vrati true. Ne-admin vidi „Nemate pristup" i odjavu.
- Bočni meni (na telefonu traka na vrhu): Sadnice, Porudžbine, Kupci, „Pogledaj sajt", Odjava.
- `/admin` preusmerava na `/admin/sadnice`. Stranice Sadnice / Porudžbine / Kupci su **privremene** („u pripremi") — Faze 7–9.
- Admin stranice nemaju header, footer ni korpu sajta (`__root.tsx`); imaju `noindex, nofollow`.
- Provereno: `tsc`, lint i test čisti; server za `/admin/*` šalje samo stanje „Učitavanje…" (bez sadržaja panela); `is_admin()` vraća false anonimnom korisniku; pogrešna prijava vraća `invalid_credentials`.
- **Nije provereno:** stvarna prijava admin nalogom u browseru (lozinku ima samo vlasnik).
- Vlasnik se prijavio, probao pogrešne podatke i odjavu — radi.

## Faza 7 — urađeno
- `/admin/sadnice`: lista svih sadnica (i neaktivnih) — slika, naziv, kategorija, cena, stanje; „Dodaj sadnicu".
- Forma (dodavanje i izmena, u bočnom panelu): slika (upload u `plant-images`), naziv, kategorija, cena ili „Cena na upit", kratak opis.
- Brza promena stanja iz liste (Na stanju / Niska zaliha / Nema na stanju); Deaktiviraj (uz potvrdu) / Aktiviraj; Obriši (uz potvrdu, briše i sliku).
- Slika: samo JPG/PNG/WebP do 5 MB (provera na frontendu + ograničenje bucketa). Stara slika se briše iz bucketa pri zameni.
- Slug se pravi iz naziva pri dodavanju (jedinstven, sa sufiksom `-2`, `-3`…) i NE menja se pri izmeni naziva.
- Dodato van spiska faza, na zahtev vlasnika: `/admin/kategorije` — izmena opisa i slike kategorije (stavka „Kategorije" u meniju).
- Provereno: `tsc`, lint i test čisti; stranice vraćaju 200; anonimni korisnik ne može da menja ni briše sadnice (`permission denied`) ni da izlista bucket.
- **Nije provereno:** nijedna admin operacija (dodavanje, izmena, upload, stanje, deaktiviranje, brisanje, kategorije) — traže admin prijavu, lozinku ima samo vlasnik.
- Ispravka posle probe vlasnika: `crypto.randomUUID` ne postoji na http adresi van localhost-a → ime slike se pravi preko `crypto.getRandomValues`.
- Vlasnik je sve isprobao i potvrdio da radi.

## Faza 8 — urađeno
- `/admin/porudzbine`: lista (najnovije prvo) — broj, kupac, datum, grad, ukupno, status; filter po statusu sa brojem porudžbina po statusu.
- Klik na porudžbinu otvara bočni panel: podaci kupca (telefon i email su linkovi), stavke (naziv, količina, cena, zbir), međuzbir, dostava, ukupno, datum.
- Promena statusa u panelu: Nova / U pripremi / Poslata / Otkazana / Vraćena.
- Nova porudžbina se pojavljuje sama (Realtime na `orders`); lista se osvežava i pri povratku na karticu.
- Provereno: `tsc`, lint i test čisti; stranica vraća 200; anonimni korisnik ne može da čita stavke ni da menja status (`permission denied`).
- **Nije provereno:** prikaz liste i detalja, promena statusa i pojava nove porudžbine uživo — traže admin prijavu.
- Dodato na zahtev vlasnika: **brisanje porudžbine** (dugme u detaljima, uz potvrdu; `deleteOrder` u `src/lib/admin-orders.ts`). Provereno samo tipovima (`get_errors`), ne u browseru.
- **Otvoreno za Fazu 10:** vlasnik želi da kupac pri brisanju porudžbine dobije mejl da je otkazana. Mejl se još NE šalje.
- Vlasnik je isprobao porudžbine (uključujući brisanje) i potvrdio da radi.

## Faza 9 — urađeno
- `/admin/kupci`: lista iz view-a `customer_stats` — ime i prezime, email, telefon, grad, broj porudžbina, ukupno potrošeno; prvo kupci koji su poslednji naručivali.
- Klik na kupca otvara bočni panel: podaci (telefon i email su linkovi), „kupac od", broj porudžbina, ukupno potrošeno i istorija porudžbina (broj, datum, iznos, status).
- Provereno: `tsc`, lint i test čisti; anonimni korisnik ne može da čita `customer_stats` ni `customers`, ni da briše porudžbine (`permission denied`).
- **Nije provereno:** prikaz liste i detalja kupca u browseru — traži admin prijavu.
- Dodato na zahtev vlasnika: **brisanje kupca** (dugme u detaljima kupca, uz potvrdu; `deleteCustomer` u `src/lib/admin-customers.ts`). Briše i SVE porudžbine tog kupca. Provereno samo tipovima, ne u browseru.
- Vlasnik je isprobao kupce (uključujući brisanje) i potvrdio Fazu 9.

## Faza 10 — kod napisan, NIJE postavljen ni testiran
- Edge Function `supabase/functions/send-order-email/index.ts` (jedan fajl, da može da se nalepi u Dashboard editor). Šalje preko Brevo API-ja (`POST https://api.brevo.com/v3/smtp/email`, zaglavlje `api-key`); ključ je samo Supabase tajna. Za provajdera zna samo funkcija `sendEmail` u tom fajlu.
- Mejlovi (HTML, srpski): potvrda porudžbine kupcu + obaveštenje vlasniku (`order_confirmation`); mejl kupcu za status U pripremi / Poslata / Otkazana / Vraćena (`status_change`); mejl „otkazana" pre brisanja porudžbine (`order_cancelled`).
- Frontend: `src/lib/order-emails.ts` → `sendOrderEmail()` (ne baca grešku, čeka najviše 8 s). Zove se iz `placeOrder`, `setOrderStatus`, `deleteOrder`, `deleteCustomer`.
- Brisanje porudžbine/kupca šalje mejl o otkazivanju samo za porudžbine koje još nisu poslate (`new`, `in_preparation`).
- Nova kolona `orders.confirmation_email_sent_at` (u `schema.sql`; vlasnik treba da pokrene SQL).
- Uputstvo za vlasnika: `docs/EMAIL-UPUTSTVO.md`.
- **Odluke vlasnika:** nema domena i verovatno ga neće ni biti → umesto Resend-a koristi se **Brevo**, sa pošiljaocem `rasadniknakic@gmail.com` (potvrđuje se kodom u Brevu). Na istu adresu stižu obaveštenja o novim porudžbinama i odgovori kupaca. (Prva verzija funkcije bila je za Resend; zamenjena je.)
- Provereno: tipovi, lint i test za frontend deo; oblik Brevo zahteva po njihovoj dokumentaciji. **Nije provereno:** sama funkcija (nije pokrenuta nigde), stvarno slanje preko Brevo-a, isporuka (spam) i izgled mejlova.

## Meta katalog (Data feed)
- `/meta-feed.xml` — XML RSS 2.0 za Meta Commerce Manager, pravi ga `src/lib/meta-feed.ts`, poziva `src/server.ts` (Netlify serverska funkcija). Uvek svež iz baze; sadnice „cena na upit" nisu u feedu. id = `plants.id` (isti kao item_id u analitici).
- Slike za feed: `public/sadnice-jpg/*.jpg` (JPG kopije WebP slika), pravi ih `npm run slike`.
- Meta Pixel trenutno NE postoji na sajtu (samo GA4); ako se doda, content_ids = id sadnice.

## Meta Pixel
- ID `2557854641372514` u `src/config/site.ts` (metaPixelId). Učitava ga `src/components/site/Analytics.tsx` samo uz „Prihvatam sve"; PageView pri svakoj promeni stranice.
- Događaji iz `trackCommerce` (`src/lib/analytics.ts`): ViewContent, AddToCart, InitiateCheckout, Purchase (eventID order-<broj>); content_ids = id sadnice = g:id u /meta-feed.xml.
- CSP: connect.facebook.net i www.facebook.com dodati u netlify.toml i security-headers.ts.

## GA4 e-commerce događaji (dopuna)
- view_item, add_to_cart (i povećanje količine), remove_from_cart (izbacivanje i smanjenje količine), view_cart (bočna korpa i /korpa), begin_checkout, purchase.
- item_id je sada id sadnice iz baze (ranije slug) — isti kao g:id u /meta-feed.xml i Meta content_ids.
- Napuštena korpa se gleda u GA4 (Explore → Funnel: add_to_cart → begin_checkout → purchase), ne šalje se poseban događaj.
