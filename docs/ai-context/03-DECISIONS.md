# Odluke i razlozi

## Odluke vlasnika
- Koristi se **sopstveni Supabase projekat**, ne Lovable Cloud.
- Postojeće statičke sadnice su bile samo primeri → brišu se (Faza 2).
- Dodatna polja sadnica (latinski naziv, sunce, mraz, visina, nega…) se uklanjaju; sadnica ima samo ono što je u tabeli `plants`.
- „Moj spisak" se uklanja; zamenjuje ga korpa (Faza 4).
- Nema varijanti (veličina/cena) — jedna cena po sadnici.
- Kontakt: telefon ostaje isti; email se može izbaciti sa sajta.
- **Plaćanje je isključivo pouzećem** (nema online plaćanja).

## Tehničke odluke
- **Cena se računa na serveru** (`create_order`): frontend šalje samo `plant_id` i količinu, da kupac ne može da podmetne cenu.
- **Admin = red u tabeli `admins`** + `is_admin()` u RLS politikama. Razlog: korisnik ne može sam sebi da dodeli ulogu (za razliku od `user_metadata`), a tabela nema politiku za upis.
- **Porudžbine samo kroz RPC**: anon nema nikakve privilegije nad `orders`/`order_items`/`customers`.
- **Snapshot** naziva, cene i podataka kupca u porudžbini: kasnije izmene sadnice/kupca ne menjaju stare porudžbine. `order_items.plant_id` je `set null` da brisanje sadnice ne obriše istoriju.
- **Limit 5 porudžbina/sat po email-u** u `create_order` kao osnovna zaštita od spama.
- **Dostava se ne naplaćuje preko sajta** (odluka vlasnika, cena nije fiksna): `v_shipping` u `create_order` je 0, `SHIPPING_COST` je uklonjen sa frontenda; korpa/mejlovi prikazuju napomenu „cenu dostave dogovaramo telefonom". `shipping_cost` kolona ostaje u bazi (stare porudžbine); UI/mejl prikazuju red „Dostava" samo ako je > 0.
- **Korpa čuva snapshot stavke** (naziv, cena, slika) u localStorage radi brzog prikaza, ali ga pri svakom učitavanju/otvaranju prepisuje podacima iz baze. Checkout šalje samo `id` i količinu.
- **Nedostupne stavke se ne brišu same iz korpe** (kupac vidi šta se desilo), samo ne ulaze u zbir ni u porudžbinu.
- Dodavanje u korpu otvara drawer (to je potvrda kupcu da je sadnica dodata).
- **Broj porudžbine na stranici „Hvala" ide kroz URL** (`/hvala?broj=1001`): stranica preživi osvežavanje, a broj sam po sebi ne otkriva ništa.
- Posle uspešne porudžbine prvo se prelazi na `/hvala`, pa se tek onda prazni korpa (da se ne prikaže „korpa je prazna").
- **Admin zaštita je na dva nivoa**: UI (`useAdminSession` u `src/lib/admin-auth.ts` prikazuje panel samo adminu) i baza (RLS + `is_admin()`). Prava zaštita je baza — UI provera se može zaobići, ali bez admin sesije upiti ne vraćaju ništa.
- **Admin se renderuje samo u browseru**: sesija ne postoji na serveru, pa server šalje „Učitavanje…". Admin stranice zato NE koriste loadere ruta za podatke — podatke čitati u komponentama (TanStack Query).
- Prijava je deo `/admin` layouta (nema posebne `/admin/prijava` rute) — svaka `/admin/*` adresa bez sesije prikazuje formu i posle prijave ostaje na istoj adresi.
- U `onAuthStateChange` callback-u se ne zovu Supabase upiti (poznat deadlock); provera admina ide u poseban effect.
- **Slug sadnice se ne menja posle kreiranja**, ni kad se promeni naziv: adresa stranice ostaje ista (linkovi, Google, korpe kupaca).
- **Slike kategorija idu u isti bucket** `plant-images` (folder `categories/`, sadnice u `plants/`) — iste politike, bez novog SQL-a. Imena fajlova su nasumična (`crypto.getRandomValues`, ne `crypto.randomUUID` — on ne postoji na http adresi van localhost-a, npr. kad se sajt otvori preko mrežne IP adrese).
- Brisanje slike iz bucketa je „best effort": ako ne uspe, samo se loguje, da ne obori čuvanje sadnice.
- „Cena na upit" briše upisanu cenu (`price = null`).
- Kategorije se iz admina samo uređuju (opis, slika); dodavanje/brisanje/preimenovanje kategorija nije traženo.
- **Porudžbine se filtriraju u browseru**: učitaju se sve, pa se filter i brojači po statusu računaju lokalno (jednostavno, i brojači su besplatni).
- Status porudžbine se može menjati u bilo kom smeru (nema zabranjenih prelaza) — vlasnik mora moći da ispravi grešku.
- **Kupac se može obrisati iz admina** (zahtev vlasnika); izmena podataka kupca ne postoji. Brisanje kupca briše i SVE njegove porudžbine, jer `orders.customer_id` ima `on delete restrict`. Radi se u dva koraka iz browsera (prvo porudžbine, pa kupac) da ne bi trebao novi SQL; ako drugi korak padne, kupac ostaje bez porudžbina i brisanje se ponavlja. Ako isti email naruči ponovo, nastaje novi kupac.
- Istorija kupca prikazuje porudžbine bez stavki; stavke se gledaju u „Porudžbine".
- Query ključevi u adminu počinju sa `["admin", …]`; istorija kupca je pod `["admin", "orders", "customer", id]` da se osveži kad se promeni ili obriše porudžbina.
- **Brisanje porudžbine je trajno** (zahtev vlasnika): briše red iz `orders`, a `order_items` idu kaskadno. Porudžbina nestaje i iz istorije kupca i iz „ukupno potrošeno". Kupac ostaje u bazi i kad nema više porudžbina.
- **Pri brisanju kupac dobija mejl „porudžbina otkazana"** (zahtev vlasnika), i kod brisanja porudžbine i kod brisanja kupca. Mejl se šalje PRE brisanja, jer posle podaci više ne postoje. Šalje se samo za porudžbine koje još nisu poslate (`new`, `in_preparation`): „Poslata" je kod nas završno stanje uspešne porudžbine, pa bi mejl „otkazana" za staru isporučenu porudžbinu bio pogrešan. Ako brisanje posle mejla ne uspe, kupac je dobio mejl a porudžbina i dalje postoji (retko; vlasnik ponovi brisanje).
- **Mejlove šalje browser preko Edge Function-a, posle uspešne operacije** (ne trigger u bazi): jednostavnije za postavljanje, a mejl nikad ne može da obori porudžbinu. Mana: ako kupac zatvori stranicu u trenutku naručivanja, potvrda se ne pošalje.
- **Mejlove šalje Brevo, ne Resend** (odluka vlasnika): Resend traži sopstveni domen, a vlasnik ga nema i verovatno ga neće kupiti. Brevo dozvoljava pošiljaoca potvrđenog kodom, pa je pošiljalac `rasadniknakic@gmail.com` (`OWNER_EMAIL`; ista adresa je i `reply_to` za kupce). Rizik: mejlovi sa Gmail pošiljaocem preko tuđeg servisa lakše završe u spamu — nije provereno u praksi.
- **Provajder je izolovan u jednoj funkciji** — `sendEmail` u `supabase/functions/send-order-email/index.ts`. Za zamenu provajdera menja se samo ona i ime tajne.
- **Od 1. 12. 2026 mejlove šalje Resend** (novi klijent ima domen `agrokomonline.com`; novi Brevo nalog je čekao ručnu aktivaciju — „SMTP account is not yet activated"). `sendEmail` koristi Resend ako postoji tajna `RESEND_API_KEY`, inače Brevo (`BREVO_API_KEY`) kao rezervu. Pošiljalac `agrokom@agrokomonline.com`; Resend DNS zapisi su na `send.agrokomonline.com` i `resend._domainkey` (ne diraju Zoho MX).
- `service_role` u novom Supabase projektu nema prava na tabele sam od sebe: `schema.sql` dodaje `grant select, update on orders` i `select on order_items, admins` za Edge funkciju.
- Obaveštenje vlasniku ima `reply_to` = email kupca (odgovor ide pravo kupcu).
- **Env varijable imaju prefiks `VITE_`** jer Vite samo takve izlaže browseru.
- `VITE_SUPABASE_ANON_KEY` sadrži Supabase **publishable** ključ (`sb_publishable_...`) — novi format javnog ključa, radi isto kao anon. **Secret ključ (`sb_secret_...`) nikad ne ide u `.env`, repo ni frontend.**
- **Supabase klijent ne čuva sesiju na serveru (SSR)** — javne stranice se čitaju anonimno; admin deo radi samo u browseru.
- Rute ponude su od SEO Faze 2 `/sadnice/...` (stare `/ponuda/...` → 301); vidi `06-SEO-GEO.md`.
- **Katalog se čita u loaderima ruta**, ne u komponentama: stranice se i dalje renderuju na serveru, a live osvežavanje je samo `router.invalidate()`.
- **Kategorije se učitavaju jednom u root ruti** (`staleTime` 60 s). Ako baza nije dostupna, root vraća praznu listu da sajt ne padne; stranice ponude tada prikazuju poruku o grešci.
- **Rezervne slike**: dok kategorija/sadnica nema `image_url`, koristi se lokalna fotografija po slug-u kategorije (`src/lib/catalog.ts`).
- Realtime ne javlja anonimnom korisniku kad sadnica postane neaktivna ili obrisana (RLS je sakrije), zato postoji i osvežavanje pri povratku na karticu.
- `.env` je u `.gitignore`; u repou je samo `.env.example`.

## Hosting i bezbednost
- **Statički HTML pravi sopstvena skripta `scripts/prerender.mjs`**, ne `vite-react-ssg` / `vite-plugin-prerender` / `react-snap` (vlasnik je tražio jedan od ta tri): prvi traži React Router, druga dva pokreću browser nad SPA buildom i ne rade sa TanStack Start SSR-om. Ni ugrađeni prerender TanStack Start-a ne radi sa Netlify izlazom (Lovable shim traži `index.mjs`, Netlify build pravi `main.mjs`). Skripta poziva izgrađenu funkciju i snima njen HTML.
- **Zamka:** ako u folderu postoji stari `.output/` (Cloudflare build od `npm run build`), ugrađeni prerender ga tiho koristi i pravi ZASTAREO HTML. Zato `build:netlify` prvo briše `dist`, `.output` i `.netlify/functions-internal`.
- **Statičke su sve javne stranice** (od SEO Faze 1: osnovne, kategorije, sadnice — `scripts/prerender.mjs`); korpa, plaćanje, hvala i admin ostaju SSR. Stranica koje nema u buildu (nova sadnica) pravi funkcija. Zastareli podaci na statičkim stranicama (cena, stanje, kategorije) osvežavaju se u browseru: root loader vraća `renderedAt`, a `CatalogLive` zove `router.invalidate()` ako je HTML stariji od 60 s.
- **CSP za statičke stranice je u `netlify.toml`** sa ručno upisanom Supabase adresom (duplikat pravila iz `security-headers.ts`); `check:deploy` proverava da se adrese poklapaju.
- **Hosting je Netlify** (odluka vlasnika). Lovable konfiguracija podrazumevano cilja Cloudflare; `NITRO_PRESET=netlify` u `netlify.toml` to menja bez diranja `vite.config.ts`. Stranice renderuje Netlify funkcija, statika ide iz `dist`.
- **`VITE_SUPABASE_URL` i publishable ključ su javni i ostaju u browseru** — vlasnik je tražio da se „sakriju sve env varijable", ali browser bez njih ne može da čita katalog, šalje porudžbine, koristi Realtime ni admin prijavu. Zaštita je RLS. Tajni ključevi (Supabase secret, Brevo) nisu ni u repou ni na Netlify-ju.
- **Zaglavlja se dodaju u kodu servera**, ne samo u `netlify.toml`: Netlify svoja zaglavlja ne primenjuje na odgovore funkcija (SSR stranice).
- **CSP dozvoljava `'unsafe-inline'` za skripte**, jer TanStack Start ubacuje inline skripte za hidrataciju (nonce nije uveden). Svaki novi spoljni servis mora u `src/lib/security-headers.ts`.
- **Ograničenje broja porudžbina je trigger u bazi** (ne na Netlify-ju): `create_order` se zove direktno iz browsera ka Supabase-u, pa ga hosting ne može ograničiti. Granica je globalna, pa napadač može privremeno da blokira naručivanje — manje zlo od neograničenog upisa i trošenja mejlova.

## Poznata ograničenja
- Lista porudžbina učitava najviše 1000 redova (podrazumevano ograničenje Supabase API-ja); preko toga treba straničenje.
- Ako veza pukne posle upisa porudžbine a pre odgovora, kupac vidi grešku i može da naruči ponovo → dupla porudžbina (vlasnik je otkazuje u adminu).
- Upsert kupca po email-u: nova porudžbina sa istim email-om prepisuje ime/telefon/grad kupca (porudžbine čuvaju svoj snapshot).
- Sitemap/prerender putanja kategorija i sadnica više ne postoji (`site-routes.ts` ima samo statičke putanje).


## Redizajn 2026
- Minimalna porudžbina 1200 RSD (klijent `MIN_ORDER_TOTAL` + server `create_order`).
- Dostava se i dalje ne naplaćuje preko sajta; na /informacije-o-dostavi su okvirne cene (≈700 RSD, do ≈1000 RSD za 50+ sadnica).
- Povraćaj ostaje 14 dana (zakonski rok), ne 7.
- Header više nije `fixed`: u toku stranice, lepi se samo red navigacije; stranice ne trebaju veliki `pt-*`.

## Meta Pixel
- ID `2557854641372514` u `src/config/site.ts` (metaPixelId). Učitava ga `src/components/site/Analytics.tsx` samo uz „Prihvatam sve"; PageView pri svakoj promeni stranice.
- Događaji iz `trackCommerce` (`src/lib/analytics.ts`): ViewContent, AddToCart, InitiateCheckout, Purchase (eventID order-<broj>); content_ids = id sadnice = g:id u /meta-feed.xml.
- CSP: connect.facebook.net i www.facebook.com dodati u netlify.toml i security-headers.ts.
