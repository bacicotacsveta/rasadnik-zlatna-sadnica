# Mapa fajlova

## Novo (e-commerce)
- `supabase/schema.sql` — kompletna šema baze + uputstvo za admina
- `src/lib/supabase.ts` — Supabase klijent (anon ključ), `isSupabaseConfigured`
- `src/vite-env.d.ts` — tipovi za `import.meta.env` (dodati ovde svaku novu `VITE_` varijablu)
- `src/lib/catalog.ts` — tipovi `Category`/`Plant`, `fetchCategories`, `fetchCategory`, `fetchPlants`, `fetchPlant`, `useCategories`, `formatPrice`, `priceLabel`, `stockLabel`, `categoryImage`, `plantImage`
- `src/components/site/CatalogLive.tsx` — Realtime osvežavanje kataloga
- `src/components/site/ProductCard.tsx` — `ProductCard`, `ProductImage`, `StockBadge`
- `src/config/shop.ts` — `MAX_QTY` (dostava se ne naplaćuje preko sajta)
- `src/config/legal.ts` — podaci o prodavcu (fizičko lice: ime, adresa, email) i datum izmene pravnih tekstova
- `docs/ai-context/06-SEO-GEO.md` — SEO/GEO: status faza, audit, odluke
- `src/routes/povracaj.tsx` — stranica „Povraćaj i reklamacije"; `public/llms.txt` — opis sajta za AI asistente
- `scripts/prerender.mjs` — posle builda pravi statički HTML za sve javne stranice (`dist/<putanja>.html`) i `dist/sitemap.xml`
- `src/routes/sadnice.index.tsx`, `sadnice.$kategorija.index.tsx`, `sadnice.$kategorija.$sadnica.tsx` — ponuda, kategorija, sadnica (ranije `ponuda.*`; stare adrese → 301 u `src/server.ts` i `netlify.toml`)
- `src/config/site.ts` — i `SITE_URL`, `absoluteUrl()`; `src/lib/seo.ts` — `pageHead` (canonical, OG, opis), `clip`, JSON-LD
- `public/og.jpg`, `public/site.webmanifest`, `public/icon-192.png`, `public/icon-512.png`, `public/robots.txt`
- `supabase/seo.sql` — SEO dodaci za bazu (ručno lepljenje); odeljak 1: automatski build preko Netlify build hook-a
- `src/routes/uslovi-koriscenja.tsx`, `politika-privatnosti.tsx`, `politika-kolacica.tsx` — pravne stranice; `src/components/site/Legal.tsx` (izgled), `CookieBanner.tsx` + `src/lib/consent.ts` (izbor o kolačićima)
- `src/lib/cart.tsx` — `CartProvider`, `useCart` (stavke, zbirovi, `add`/`setQty`/`remove`/`clear`/`refresh`, stanje drawera), `cartImage`
- `src/components/site/Cart.tsx` — `CartDrawer`, `CartLine`, `CartSummary`, `QtyStepper`
- `src/components/site/AddToCart.tsx` — dugme „Dodaj u korpu"
- `src/routes/korpa.tsx` — stranica korpe
- `src/lib/orders.ts` — `placeOrder()` (RPC `create_order`, pa traži mejl potvrde)
- `src/lib/order-emails.ts` — `sendOrderEmail(type, orderId)` → Edge Function `send-order-email` (nikad ne baca grešku)
- `supabase/functions/send-order-email/index.ts` — Edge Function: provera prava, čitanje porudžbine, HTML mejlova, `sendEmail` (Brevo)
- `docs/EMAIL-UPUTSTVO.md` — uputstvo vlasniku (Brevo nalog, potvrda pošiljaoca, postavljanje funkcije, tajne)
- `src/routes/placanje.tsx` — checkout forma + rezime
- `src/routes/hvala.tsx` — „Hvala na porudžbini" (`?broj=`); prikazuje QR kod porudžbine (id iz `sessionStorage`, ne iz adrese)
- `src/routes/porudzbina.$id.tsx` — pregled porudžbine za kupca (otvara se QR kodom sa „Hvala” ili iz mejla). Id (uuid) je tajni ključ: RPC `get_order_public`, `noindex`, `robots.txt` Disallow, a `Analytics.tsx` se na toj stranici ne učitava. Pomoćne funkcije su u `src/lib/orders.ts` (`fetchPublicOrder`, `orderPath`, `rememberedOrderId`). QR u mejlu crta `qrBlock` u Edge funkciji (tabela, bez slika); adresa sajta je tajna `SITE_URL` ili Origin zahteva.

## Hosting i bezbednost
- `netlify.toml` — build za Netlify, env za build, zaglavlja statičkih fajlova
- `src/lib/security-headers.ts` — CSP i ostala zaglavlja (poziva ih `src/server.ts`)
- `scripts/check-deploy.mjs` — provera pre postavljanja (`npm run check:deploy`)
- `scripts/prerender.mjs` — statički HTML za `/`, `/o-nama`, `/kontakt` (deo `npm run build:netlify`)
- `public/` — `favicon.ico`, `apple-touch-icon.png`, `logonovi.webp` (koristi se na sajtu — novi BotaniQ logo, 8 kB), `logonovi.png` (original), `logo.webp`/`logonale.png`/`logobotanik.png`/`logobotanik.webp` (stariji logo pokušaji, ne koriste se više)
- `docs/DEPLOY-NETLIFY.md` — uputstvo vlasniku (GitHub, Netlify, env varijable, Supabase podešavanja)

## Admin panel
- `src/lib/admin-auth.ts` — `useAdminSession()` (status: loading / signed_out / not_admin / error / admin), `signInAdmin`, `signOutAdmin`
- `src/routes/admin.tsx` — layout i čuvar svih `/admin/*` stranica
- `src/components/admin/AdminLogin.tsx` — forma za prijavu
- `src/components/admin/AdminShell.tsx` — bočni meni + sadržaj (stavke menija su u nizu `nav`)
- `src/routes/admin.index.tsx` — preusmerenje na `/admin/sadnice`
- `src/lib/admin-catalog.ts` — `listPlants`, `savePlant`, `setPlantStock`, `setPlantActive`, `deletePlant`, `listCategories`, `updateCategory`, `imageError`, `slugify` (upload/brisanje slika je interno)
- `src/routes/admin.sadnice.tsx` — lista sadnica + brze izmene + potvrde
- `src/components/admin/PlantForm.tsx` — forma sadnice (izvozi i `adminField` klasu za polja)
- `src/components/admin/GalleryField.tsx` — dodatne slike sadnice (više fajlova i/ili linkovi, uklanjanje); čuva ih `savePlant` u `plants.gallery_urls`
- `src/components/site/ProductGallery.tsx` — galerija na stranici sadnice (glavna + druga/hover + dodatne slike; CSS scroll-snap, strelice, sličice); spisak slika daje `plantGallery` iz `src/lib/catalog.ts`
- `src/routes/admin.kategorije.tsx`, `src/components/admin/CategoryForm.tsx` — opis i slika kategorije (slika se bira kao fajl ili se nalepi link)
- `src/components/admin/ImageField.tsx` — izbor slike sa pregledom i proverom tipa/veličine
- `src/lib/admin-orders.ts` — `listOrders(customerId?)`, `listOrderItems`, `setOrderStatus` (jedino mesto promene statusa), `deleteOrder`, `ORDER_STATUSES`, `orderStatusLabel`, `formatDateTime`
- `src/routes/admin.porudzbine.tsx` — lista porudžbina, filter, Realtime; pored svake porudžbine QR kod (`qrcode.react`) sa linkom `/admin/porudzbine?p=<broj>` koji na telefonu odmah otvara tu porudžbinu (traži admin prijavu, podaci kupca nisu javni)
- `src/components/admin/OrderDetails.tsx` — `OrderDetails` (kupac, stavke, zbirovi, status, brisanje; prop `onDeleted`), `OrderStatusBadge`
- `src/lib/admin-customers.ts` — `listCustomers()` (view `customer_stats`), `deleteCustomer(id)` (briše i porudžbine kupca)
- `src/routes/admin.kupci.tsx` — lista kupaca + panel sa detaljima, istorijom porudžbina i brisanjem
- `.env.example` — imena env varijabli

## Postojeće — važno
- `src/routes/__root.tsx` — root layout; loader učitava kategorije; za `/admin/*` ne prikazuje header/footer/korpu
- `src/routes/index.tsx` — početna (loader: 4 najnovije sadnice)
- `src/routes/ponuda.index.tsx` — ponuda: kategorije + pretraga svih sadnica
- `src/routes/ponuda.$kategorija.index.tsx` — sadnice u kategoriji (sortiranje, mreža/lista)
- `src/routes/ponuda.$kategorija.$sadnica.tsx` — stranica sadnice (količina + korpa, ili kontakt za „Cena na upit")
- `src/components/site/Header.tsx`, `Footer.tsx`, `Blocks.tsx`, `buttons.ts` — zajednički delovi i stil dugmadi
- `src/config/site.ts` — naziv, telefon, adresa, Viber/WhatsApp linkovi (bez email-a)
- `src/site-routes.ts` — statičke putanje i glavna navigacija
- `src/data/images.ts`, `src/data/faq.ts` — lokalne fotografije i česta pitanja
- `src/lib/seo.ts` — `pageHead`, JSON-LD
- `src/styles.css` — tema (boje, fontovi Fraunces/Manrope, `.reveal`, `.kraft-tag`, `.display-*`)


## Redizajn 2026
- `src/components/site/Header.tsx` — traka pogodnosti, logo + pretraga + kontakt + korpa (iznos), lepljiva navigacija, mobilna fioka sa kategorijama.
- `src/components/site/CategorySidebar.tsx` — meni kategorija sa padajućim podkategorijama; `CategoryIcon.tsx` — SVG ikonice po slug-u.
- `src/components/site/ShopLayout.tsx` — raspored sa levim menijem (početna, kategorija, /svi-artikli, /akcija).
- `src/components/site/AboutStrip.tsx` — tekst o rasadniku na svakoj stranici (`site.about`).
- `src/components/site/ScrollPopup.tsx` — nasumični promo popup pri skrolovanju (max 2 po poseti).
- `src/routes/svi-artikli.tsx`, `akcija.tsx`, `informacije-o-dostavi.tsx` — nove stranice.
- `ProductCard.tsx` — `SaleBadge`, `PriceTag`, hover druga slika.

## Dizajn osveženje (novembar 2026)
- `src/styles.css` — paleta „šljiva i neven"; imena tokena su ostala ista (`spruce` = tamna šljiva, `amber` = neven, `bark` = najtamnija površina), menja se samo vrednost. `.nav-item-in`, `.popup-timer`.
- `CategoryIcon.tsx` — svaka kategorija i podkategorija ima svoju ikonicu, sve u Lucide stilu (jedna boja, `currentColor`): deo iz Lucide seta, deo prepisan iz Lucide Lab (kruška, breskva, jagoda, ruže), a šljiva, dunja, orah, kajsija, nektarina, višnja, kesten, badem, mušmula, malina, kupina, borovnica, stubasta voćka i sobna biljka su nacrtane za sajt. Bira se po slug-u (niz `rules`, redosled je bitan).
- `Header.tsx` — navigacija je tamna traka sa animiranom oznakom aktivne stranice; „Sve kategorije" se ne otvara kad je bočni meni (`[data-shop-sidebar]` u `ShopLayout.tsx`) već vidljiv, nego ga kratko istakne.
- `ScrollPopup.tsx` — jedno obaveštenje po poseti, pauza 3/7 dana (`localStorage`), ne dok je otvoren baner za kolačiće.
- `.github/prompts/ui-ux-pro-max*` — instaliran skill „UI UX Pro Max" (`npx ui-ux-pro-max-cli init --ai copilot`).

## Novi klijent (28. 11. 2026)
- Sajt je sada za **Rasadnik AgrokomByBotaniQ** i treba da zameni stari sajt klijenta `sadniceprodaja.com` („Rasadnik BotaniQ").
- Kontakt podaci su prepisani sa `sadniceprodaja.com/kontakt` u `src/config/site.ts`: telefon 069/8-100-200 (Boban Cilić, menadžer prodaje), drugi broj 063/7-100-200, email `sadniceprodaja.com@gmail.com`, adresa 37245 Velika Drenova, Trstenik, radno vreme 08–21h (stari sajt ne navodi dane; upisano „Svakog dana").
- **Email (1. 12. 2026):** na sajtu je `agrokom@agrokomonline.com` (Zoho Mail, domen `agrokomonline.com` kod GoDaddy-ja; MX/SPF/DKIM verifikovani). Menja se u `site.ts` i `legal.ts`.
- **Domen sajta = `agrokomonline.com`** (`SITE_URL` u `site.ts`, `prerender.mjs`, `.env.example`, `robots.txt`, `llms.txt`, Organization šema na početnoj čita `SITE_URL`). Lokalni `.env` ima `VITE_SITE_URL=http://localhost:3000` — ne praviti produkcioni build lokalno sa tim.
- **Reklamacije:** `site.complaintsEmail` = `reklamacije@agrokomonline.com`, prikazan na `/povracaj` (odeljak „Oštećena ili pogrešna pošiljka") i `/informacije-o-dostavi` (odeljak „Reklamacije"). Adresa (ili alias) mora postojati u Zoho-u.
- **Nije potvrđeno za novog klijenta** (ostalo od prethodnog): godina osnivanja 2000, „Vodi ga Saša Nastić" i „3 generacija Nastića" (`o-nama.tsx`, `site.tagline`), usluge uređenja dvorišta, prodaja kao fizičko lice (`legal.ts`), domen (`SITE_URL`, `robots.txt`, `llms.txt`). Logo je ažuriran — koristi se `public/finallogo.webp` (od 1. 12. 2026; iz njega su i `favicon.ico`, `icon-192/512.png`, `apple-touch-icon.png`). Slajder na početnoj: slajd 1 `public/pocetnastranica1.webp`, slajd 3 `public/pocetnastranica2.webp` (`src/routes/index.tsx`, niz `slides`).
- Edge funkcija `send-order-email/index.ts` ima novo ime i telefon — mora ponovo da se nalepi u Supabase.

## Linkovi ka sadniceprodaja.com (1. 12. 2026)
- Linkovi ka `https://www.sadniceprodaja.com/` su bili dodati pa UKLONJENI istog dana (odluka vlasnika): stari sajt se više ne koristi, vlasnik nema pristup ni njemu ni domenu, a linkovi sa ovog sajta jačaju samo stari sajt. Ne dodavati ih ponovo.
- Ako klijent dobije pristup domenu `sadniceprodaja.com`: usmeriti ga na Netlify i upisati 301 preusmerenja starih adresa na nove u `netlify.toml` — tako novi sajt nasleđuje pozicije starog.
- Potpis autora u footeru čita adresu iz `site.agency` (VelByte, `velbyte.netlify.app`).

## Meta katalog (Data feed)
- `/meta-feed.xml` — XML RSS 2.0 za Meta Commerce Manager, pravi ga `src/lib/meta-feed.ts`, poziva `src/server.ts` (Netlify serverska funkcija). Uvek svež iz baze; sadnice „cena na upit" nisu u feedu. id = `plants.id` (isti kao item_id u analitici).
- Slike za feed: `public/sadnice-jpg/*.jpg` (JPG kopije WebP slika), pravi ih `npm run slike`.
- Meta Pixel trenutno NE postoji na sajtu (samo GA4); ako se doda, content_ids = id sadnice.
