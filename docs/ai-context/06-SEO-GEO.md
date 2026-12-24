# SEO i GEO

Domen: `https://agrokomonline.com` (bez www; od 1. 12. 2026, kupljen na GoDaddy-ju). Raniji domeni `rasadniknalecommerc.com` i `agrokom.com` u tekstu ispod su istorija. Pravilo: jedna faza po jedna, dalje tek kad vlasnik napiše „potvrđeno, idi dalje".

## Status faza
| Faza | Opis | Status |
|---|---|---|
| 0 | Audit i pitanja | ✅ gotovo |
| 1 | Statični HTML za sve stranice + automatski build | ✅ gotovo, potvrdio vlasnik (11. 11. 2026) |
| 2 | URL struktura i tehnički SEO | ✅ kod gotov i proveren lokalno — NIJE objavljeno (čeka `git push`), čeka potvrdu vlasnika |
| 3 | Strukturirani podaci | ⏳ |
| 4 | Sadržaj i ključne reči | ⏳ |
| 5 | Brzina | ⏳ |
| 6 | GEO | ⏳ |
| 7 | Lokalni SEO i praćenje | ⏳ |
| 8 | Uputstvo za vlasnika | ⏳ |

## Faza 0 — audit (11. 11. 2026, mereno na `poetic-lamington-70b64a.netlify.app`)
**Šta već postoji**
- TanStack Start SSR na Netlify-ju: svaka javna stranica već stiže kao pun HTML sa servera (naslov, cena, opis su u izvornom kodu). Statički fajlovi su samo `/`, `/o-nama`, `/kontakt` (`scripts/prerender.mjs`).
- `lang="sr-Latn"`, jedan `h1` po stranici, vidljive breadcrumbs + `BreadcrumbList`, `Product` (bez cene za „Cena na upit"), `LocalBusiness` u root-u, `noindex` na korpi, plaćanju, hvala i adminu, `robots.txt` blokira iste.
- Baza: 8 kategorija (6 glavnih + 2 podkategorije), 87 sadnica, sve imaju sliku.

**Šta ne valja**
- Domen `rasadniknalecommerc.com` ne postoji u DNS-u (nema odgovora). Sajt je dostupan samo na netlify.app adresi.
- Objavljena verzija je stara: naslov „Rasadnik Nastić", pravne stranice vraćaju 404.
- `canonical`, `og:url` i URL-ovi u JSON-LD su relativni (`/ponuda/...`) — moraju biti puni. Nema `VITE_SITE_URL`.
- Nema `sitemap.xml`, `og:image`, manifesta, `llms.txt`. `robots.txt` ne navodi sitemap.
- **Svih 87 slika sadnica su linkovi na tuđe sajtove** (drugi rasadnici, Google sličice, Wikipedia…): autorska prava, slike mogu nestati ili biti blokirane, sporo učitavanje, `image` u `Product` pokazuje na konkurenciju.
- Nazivi sadnica su bez š/č/ž i sa greškama u kucanju (odluka vlasnika): „Sljiva", „Tresnja", „Bursnica", „Kumvat"… To je i `title`/`h1`.
- Opisi sadnica su 1–2 rečenice; kategorije imaju jednu rečenicu. Nema vodiča.
- `/o-nama` sadrži izmišljenu priču (imena, godine), `site.ts` ima probne linke društvenih mreža (`facebook.com/`), približne koordinate i radno vreme koje vlasnik nije potvrdio — sve to ide u JSON-LD.
- `Product`: nema `sku`, `url`, `LimitedAvailability`; nema `WebSite`, `ItemList`, `FAQPage`.
- Brzina: `/` 0,4 s (statično), `/ponuda` 2,7 s, kategorija i sadnica ~1,4 s (funkcija). Lokalne slike 100–300 kB bez `srcset`. `public/logonale.png` 1,3 MB se ne koristi. Lighthouse nije meren.

## Odstupanja od zadatka koja treba potvrditi
- Stack nije čist Vite + React SPA nego TanStack Start SSR → `vite-react-ssg` ne dolazi u obzir (već utvrđeno u `03-DECISIONS.md`); plan je proširenje `scripts/prerender.mjs` na sve kategorije i sadnice, a SSR funkcija ostaje rezerva (nova sadnica radi odmah, bez 404).
- Automatski build traži Git repozitorijum povezan sa Netlify-jem (build hook ne radi uz ručni `netlify deploy`). Folder trenutno nije Git repozitorijum.
- Dostava više nije 600 RSD (dogovara se telefonom) → `shippingDetails` sa cenom se ne može navesti.
- Stranica „Povraćaj": vlasnik je tražio da se povrati izbace iz Uslova.
- `AGENTS.md` zabranjuje `supabase/migrations/`; šema se lepi ručno → predlog: novi fajl `supabase/seo.sql` (kao `katalog.sql`).
- Ranija odluka „sadnica nema dodatna polja" se menja Fazom 4.

## Odluke vlasnika (11. 11. 2026)
- Domen još nije kupljen; raditi kao da postoji. Gleda se LOKALNA verzija, ne ona na netlify.app (vlasnik ne objavljuje često da ne troši Netlify kredite).
- Slike sadnica ostaju linkovi na tuđe sajtove: vlasnik kaže da ima dozvolu vlasnika tih rasadnika. Zameniće ih kad slika svoje.
- Nazivi sadnica/kategorija: ispraviti SAMO pravopis (š/č/ž, greške u kucanju), ništa drugo. Adrese ostaju. (Faza 4)
- Opisi sadnica: napisati kratke, korisne za SEO/GEO. (Faza 4)
- O nama: osnovan 2000. kao porodični posao, vodi ga Saša Nastić. Vlasnik je tražio „napravi priču za ostalo" — ne izmišljati imena, godine ni događaje; pisati samo iz ovih činjenica. (Faza 4/6)
- NAP: naziv „Rasadnik Nale Commerc" (bez imena prodavca u podacima o prodavcu), adresa „Velika Drenova" (selo, nema ulicu i broj), 37245, telefon 062 144 6246, bez email-a. Dostava: cela Srbija. Radno vreme: NIJE potvrđeno.
- Društvene mreže: samo Facebook `https://www.facebook.com/p/Rasadnik-NALE-komerc-100064249744739/`; Instagram ukloniti. (Faza 2/3)
- URL-ovi: prelazak na `/sadnice/...` uz 301 sa `/ponuda/...` — odobreno. (Faza 2)
- AI botovi koji treniraju modele (GPTBot, ClaudeBot): dozvoliti. (Faza 6)
- SQL izmene: `supabase/seo.sql` (ručno lepljenje), ne `supabase/migrations/`.
- Stranica „Povraćaj": vlasnik je traži skrivenu od posetilaca, samo „da je Google prepozna". NIJE urađeno i ne treba tako: to je skriven sadržaj (zabranjeno i po njegovom spisku), a Merchant Center traži politiku povraćaja vidljivu kupcima i tačnu. Čeka odluku: vidljiva stranica sa pravilima koja se stvarno poštuju, ili bez Merchant Centra. (Faza 6)
- Bez odgovora: radno vreme.

## Faza 1 — urađeno
- `scripts/prerender.mjs` sada pravi SVE javne stranice: 7 osnovnih (`/`, `/ponuda`, `/o-nama`, `/kontakt`, tri pravne) + sve kategorije + sve aktivne sadnice. Spisak čita iz Supabase javnim ključem (lokalno iz `.env`, na Netlify-ju iz okruženja). Izbor alata: proširena postojeća skripta, jer `vite-react-ssg` ne radi sa TanStack Start SSR-om.
- Provereno lokalno (`npm run build:netlify`, `npm run check:deploy`): 102 od 102 stranice (7 + 8 + 87), `dist` 10 MB; korpa, plaćanje, hvala i admin nisu statički; stranica sadnice ima cenu, opis, 1 `h1`, JSON-LD; kategorija sa podkategorijama ima sadnice obe grupe.
- Nova sadnica bez builda: pravi je server (funkcija, `preferStatic: true` — statički fajl ima prednost, ostalo ide na funkciju), nema 404.
- Zastarela cena/stanje u statičkom HTML-u: browser osvežava po otvaranju (`CatalogLive`, postojeće). Roboti vide stanje iz poslednjeg builda.
- Obrisana/deaktivirana sadnica: statički fajl ostaje do sledećeg builda (browser tada prikaže „nismo pronašli"); posle builda server vraća 404 sa linkom ka ponudi. 301 na kategoriju nije rađen.
- Automatski build: `supabase/seo.sql` odeljak 1 — trigeri na `plants` i `categories` beleže izmenu, `pg_cron` na 2 min zove Netlify build hook kad prođu 3 min bez izmena (jedan build za više izmena). Neaktivno dok se ne upiše `hook_url`. **SQL NIJE pokrenut ni testiran** (nemam pristup bazi za upis).
- **Nije provereno:** ponašanje na pravom Netlify-ju (da li dodaje kosu crtu na kraj adrese — bitno za canonical u Fazi 2), hidratacija u browseru na statičkim stranicama sadnica, trajanje builda na Netlify-ju.
- Uslov za automatski build: sajt na Netlify-ju mora biti povezan sa Git repozitorijumom (build hook ne radi uz ručni `netlify deploy`). Svaki build troši Netlify kredite.
- **Git (11. 11. 2026):** folder je git repozitorijum, kod je poslat u PRIVATNI `github.com/VeljkoBacic-ai/rasadnik-nale-commerc` (grana `main`; `gh` instaliran i prijavljen kao VeljkoBacic-ai; `.env` nije u repou). Nije Lovable repozitorijum. - **Netlify povezan sa repozitorijumom (11. 11. 2026):** prvi build iz Git-a (`076e746`) je prošao i nova verzija je javna na netlify.app adresi; svaki `git push` na `main` pokreće build. Statičke stranice Netlify služi SA kosom crtom na kraju: `/ponuda/x/y` → 301 → `/ponuda/x/y/` (bitno za canonical, interne linkove i sitemap u Fazi 2). Vlasnik je pokrenuo `supabase/seo.sql` i napravio build hook, ali je u `site_build.hook_url` prvo upisao tekst `ADRESA_IZ_KORAKA_2` — dobio je tačan SQL za ispravku; automatski build NIJE potvrđen probom. Adresa hook-a je tajna i ne upisuje se u repo.

## Faza 2 — urađeno (lokalno, nije objavljeno)
- **URL struktura:** `/sadnice` (cela ponuda), `/sadnice/<kategorija>`, `/sadnice/<kategorija>/<sadnica>`; bez kose crte na kraju. Fajlovi ruta: `src/routes/sadnice.*.tsx`. Stare `/ponuda…` adrese → 301 na `/sadnice…` na dva mesta: `src/server.ts` (funkcija) i `netlify.toml` (`[[redirects]]`, `force`). Vidljiv tekst „Naša ponuda" nije menjan.
- **Adresa sajta:** `SITE_URL` i `absoluteUrl()` u `src/config/site.ts` (iz `VITE_SITE_URL`, podrazumevano `https://rasadniknalecommerc.com`; ista podrazumevana vrednost u `scripts/prerender.mjs`). `VITE_SITE_URL` NIJE upisan na Netlify (nije potreban dok važi podrazumevana vrednost).
- **`pageHead` (`src/lib/seo.ts`):** pun `canonical` i `og:url`, `og:image` + `twitter:image` (podrazumevano `/og.jpg` 1200×630 iz hero slike; kategorija i sadnica šalju svoju sliku), opis se skraćuje na 155 znakova (`clip`). `BreadcrumbList`, `Product.url/image` i `LocalBusiness.url/@id/image` imaju pune adrese; `sameAs` = samo Facebook.
- **Naslovi:** početna „Voćne i lozne sadnice — Rasadnik Nale Commerc, Trstenik"; `/sadnice` „Sadnice — cela ponuda sa cenama"; kategorija „<naziv> — sadnice i cene"; sadnica „<naziv> sadnica — cena <cena>" (ili „cena na upit"); svi dobijaju „ | Rasadnik Nale Commerc" ako ga nemaju. Provereno na 8 stranica: 52–62 znaka, opis ≤155, jedan `h1`.
- **`lang="sr-Latn"`** ostaje: to je ispravna oznaka za srpski pisan latinicom (`sr` bez dodatka pretraživači mogu shvatiti kao ćirilicu); `og:locale=sr_RS`.
- **Statički fajlovi su sada `dist/<putanja>.html`** (ne `<putanja>/index.html`), da Netlify ne preusmerava na kosu crtu. **Nije provereno na Netlify-ju** — ako Netlify takav fajl ne posluži, stranicu pravi funkcija (radi, samo sporije).
- **`sitemap.xml`** pravi `scripts/prerender.mjs` u `dist/`: 102 adrese, `lastmod` (sadnice: `updated_at`; ostale: dan builda), slika za svaku sadnicu. `robots.txt` navodi sitemap (domen upisan ručno).
- **Manifest:** `public/site.webmanifest` + `icon-192.png`, `icon-512.png` (iz `logonale.png`).
- Footer: Facebook link vlasnika, Instagram uklonjen. U opisu Kontakta ispravljeno ćirilično „о" u reči „Selo".
- Sortiranje i prikaz mreža/lista su stanje u browseru (bez parametara u adresi) → nema duplikata.
- Provereno: `tsc`, test, `npm run check:deploy` (dodato: `/ponuda/…` → 301, `dist/sadnice.html` ima pun canonical, `dist/sitemap.xml` postoji).
- **Nije urađeno / ostaje:** nazivi bez š/č/ž u naslovima (Faza 4); opis „O nama" još pominje „tri generacije" (Faza 4/6); `og:image` sadnica pokazuje na tuđe sajtove (dok vlasnik ne postavi svoje slike); preusmeravanje sa `*.netlify.app` na domen (kad domen proradi).
- **Domen (radi vlasnik kad ga kupi):** Netlify → Domain management → Add a domain → `rasadniknalecommerc.com`; kod registra ili prebaciti DNS na Netlify (nameserveri koje Netlify prikaže) ili upisati zapise koje Netlify prikaže (A za `@`, CNAME za `www` → `poetic-lamington-70b64a.netlify.app`); postaviti domen BEZ www kao „Primary". Netlify tada sam radi `www` → bez www i `http` → `https` (301) i izdaje sertifikat.

## Faze 3, 4 i 6 — urađen deo (11. 11. 2026, na zahtev vlasnika „što više, uz malo troška")
- **Faza 3:** `WebSite` u root-u; `LocalBusiness` dobio `areaServed` (Srbija); `Product` dobio `sku` (slug), `url`, `offers.url/itemCondition/seller` i `LimitedAvailability` za nisku zalihu; „Cena na upit" i dalje bez `offers`. Kategorija: `CollectionPage` + `ItemList`. Bez `shippingDetails` (cena dostave nije fiksna) i bez ocena/recenzija.
- **Faza 4 (deo):** `supabase/seo.sql` odeljak 2 ispravlja pravopis 17 naziva sadnica i 2 kategorije (samo ako naziv nije menjan u adminu; vlasnik je 23 naziva već sam ispravio), odeljak 3 upisuje duže opise za svih 87 sadnica (samo gde je opis ≤110 znakova). **Vlasnik treba ponovo da nalepi `seo.sql`.** Opisi za „Rubel", „Japanska jabuka/kruška" i „Subaste ruže" su namerno opšti (nepoznata sorta/vrsta).
- **O nama** napisana iznova samo iz potvrđenih činjenica (osnovan 2000, porodični posao, vodi Saša Nastić, Velika Drenova, dostava cela Srbija) + tabela podataka; izbačena izmišljena imena, hronologija, citat i „3 hektara". **Početna:** izbačeni izmišljeni utisci kupaca i izmišljen citat; priča zamenjena činjenicama. Ostalo „3 generacije Nastića" (tekst vlasnika).
- **Faza 6 (deo):** `public/llms.txt`; `robots.txt` izričito dozvoljava AI botove za pretragu i treniranje.
- **Nije urađeno:** nova polja u bazi i admin formi (latinski naziv, sadnja, berba…), FAQ po sadnici, tekstovi i FAQ kategorija, vodiči, Faza 5 (brzina, Lighthouse), Faza 7 (Search Console, analitika, SEO provera pri buildu), Faza 8 (uputstvo za vlasnika), stranica „Povraćaj" (čeka odluku), radno vreme (nepotvrđeno).

- **Objava 11. 11. 2026:** build iz GitHub-a za `80467fd` je ODBIJEN („Unrecognized Git contributor" — Netlify nalog `rasadniknakic@gmail.com` ne prepoznaje autora izmena VeljkoBacic-ai). Objavljeno ručno: `netlify deploy --prod`. Provereno na netlify.app: `/sadnice…` 200 bez preusmeravanja (statički `.html` fajlovi rade bez kose crte; adresa sa kosom crtom → 301 na bez nje), `/ponuda…` → 301, `sitemap.xml` 102 adrese, `llms.txt`, manifest, canonical sa domenom. Dok vlasnik ne poveže GitHub nalog u Netlify-ju (User settings → Connected accounts) ili ne objavi iz Netlify-ja, `git push` NE objavljuje sajt; da li build hook iz Supabase prolazi — nije provereno.

## Završne odluke vlasnika (11. 11. 2026) — vlasnik smatra SEO posao završenim
- **Stranica „Povraćaj" odobrena kao vidljiva:** `src/routes/povracaj.tsx` (`/povracaj`, u footeru, pravnim stranicama, sitemap-u, `llms.txt`, link iz Uslova). Sadržaj: odustanak 14 dana od preuzimanja, vraćanje o trošku kupca, povraćaj novca u roku od 14 dana na tekući račun, reklamacija (odgovor u 8 dana), besplatno otkazivanje pre slanja. Način povraćaja novca (tekući račun) je moja pretpostavka — vlasnik treba da potvrdi. Ovo je suprotno ranijoj odluci da se povrati izbace iz Uslova; Uslovi sada samo upućuju na ovu stranicu.
- **Odustao od:** novih polja za sadnice (latinski naziv, vreme sadnje, berba…), pa nema izmene baze ni admin forme za to. Search Console i Google Business Profile radi sam.
- **Nije rađeno i nije traženo dalje:** Faza 5 (brzina, Lighthouse), FAQ i tekstovi po kategorijama, vodiči, analitika, SEO provera pri buildu, uputstvo iz Faze 8. Radno vreme na sajtu vlasnik nije potvrdio.

## Odluke
(tehničke odluke po fazama upisuju se iznad, uz fazu)

## Tekstovi i FAQ po kategorijama (12. 11. 2026, Rampify Category Visibility)
- Rampify je pokazao da brend nije pomenut ni u jednom od 5 pitanja kupaca (0%); konkurenti su citirani zbog stranica sa jasnim naslovom, uvodom i FAQ.
- `src/data/category-seo.ts`: naslov, opis, uvodni tekst i FAQ za 9 kategorija (ključ je slug). `sadnice.$kategorija.index.tsx` ih koristi za `title`/opis, prikazuje tekst i „Česta pitanja" ispod ponude i dodaje `FAQPage` šemu. Tekst koristi samo potvrđene činjenice sa sajta (bez izmišljenih detalja). Kategorija bez unosa radi kao ranije.
- Naslov i opis početne i `/sadnice` prepisani oko „voćne sadnice / lozni kalemovi".
- Ostaje ručno: traženje indeksiranja u Search Console-u i spominjanje rasadnika na spoljnim sajtovima.

## SEO + GEO optimizacija za AgrokomByBotaniQ (2. 12. 2026) — grana `seo-geo-optimization`, NIJE spojena ni objavljena
Sve iznad ovog odeljka je istorija prethodnog klijenta. Važeći dokumenti: `docs/seo-audit.md` (stanje pre), `docs/seo-geo-report.md` (šta je urađeno, otvorena pitanja, plan), `docs/content-map.md`, `docs/drafts/` (nacrti, NISU objavljeni), `docs/ai-visibility-prompts.md`, `docs/go-live-checklist.md`, `docs/seo-duplikati.md` (pravi ga `scripts/seo-report-data.mjs`).
- **Adresa sajta je samo u `src/config/site-url.json`.** `VITE_SITE_URL` se prihvata samo ako je javna https adresa (localhost, IP i `*.netlify.app` se ignorišu). Razlog: objavljena verzija je imala canonical/sitemap na `http://localhost:3000` iz lokalnog `.env`.
- **`public/robots.txt` i `public/llms.txt` više ne postoje**: `robots.txt`, `llms.txt`, `llms-full.txt` i sitemap (indeks + 4 mape) pravi `scripts/seo-files.mjs` pri buildu. Menjati skriptu, ne `dist/`.
- **Sitemap = samo kanonske, indeksabilne stranice.** Prazne kategorije su `noindex` i van mape. Ista sadnica u više kategorija (isti naziv + isti opis): canonical na najstariju (`fetchCanonicalPlant` u `catalog.ts`, isto pravilo u `buildCatalog` u `seo-files.mjs` — menjati oba).
- **`/vrste/*` je ukinuto** (301 na kategorije; `src/site-routes.ts` + `netlify.toml`, oba mesta). Tekst je u `src/data/category-content.ts`. `src/data/vrste.ts` i `category-seo.ts` su obrisani.
- **Šema** (`src/lib/seo.ts`): `Organization #organization` ← `GardenStore #rasadnik`, `WebSite #website`; `Product` bez `priceValidUntil`, bez ocena, bez `shippingRate`; nema `FAQPage`/`HowTo` (pitanja su samo vidljiva). `check:seo` pada ako se neko od toga vrati.
- **Uklonjeno jer nije potvrđeno za ovog klijenta:** godina osnivanja 2000 (`site.founded`, footer, šema), koordinate, „3 generacija Nastića”. Ne vraćati bez potvrde vlasnika. `site.geo` je `null`, `site.social.*` prazno.
- **`fetchPlants()` više ne vraća opis** (opcija `description: "excerpt"` za prikaz liste u kategoriji). Pun opis vraća samo `fetchPlant`.
- **Baner za kolačiće je u HTML-u sa servera**; posetiocu koji je birao sakriva ga klasa `kolacici-izabrani` (skripta u `<head>` u `__root.tsx`).
- **Sezonska poruka** na početnoj: `src/config/season.ts`, računa se u loaderu.
- **Merenje:** `src/lib/analytics.ts` (`track`, `trackCommerce`); radi samo uz `site.gaId` + saglasnost. Nije isprobano uživo (`gaId` prazan).
- **Nove komande:** `npm run check:seo` (posle `build:netlify`), `node scripts/seo-report-data.mjs`.
- **Nije provereno:** ništa na pravom domenu (nije povezan); Lighthouse „posle” je meren lokalno; Rich Results Test nije pokrenut; React greška #418 se ne javlja na novom buildu, uzrok nije izolovan.
- **Čeka vlasnika:** 14 pitanja u `docs/seo-geo-report.md` (slike na tuđem domenu `sadniceprodaja.com`, godina osnivanja, sertifikati, cena dostave, koordinate, profili, taksonomija, nazivi).
- Merchant Center: Srbija/RSD nisu podržani (provereno 2. 12. 2026) → fid nije pravljen.

## Zlatna Sadnica — SEO/GEO pregled (19. 12. 2026)
- **Build je padao** (`seo-files.mjs` tražio `phone2`, koji je uklonjen iz `site.ts`) → Netlify ne bi objavio sajt. `phone2` je sada opciono.
- **Sitemap slika:** ranije su ulazile samo slike sa punom adresom (http…); posle prelaska na lokalne `/sadnice/*.webp` mapa nije imala nijednu sliku. Sada 219.
- **`priceValidUntil` uklonjen** iz `Product` (izmišljen rok važenja cene/akcije; `check:seo` ga zabranjuje).
- **Galerije:** 67 sadnica je u `gallery_urls` imalo 72 stare slike (`*-2.webp`) koje više ne postoje → `supabase/nove-slike.sql` odeljak 2 ih briše (samo te adrese). **Vlasnik mora da pokrene SQL**, pa ponovo build.
- `alt` na glavnoj slici kategorije i na 3 slike na početnoj.
- Naslovi: „ | Zlatna Sadnica" se dodaje samo ako naslov ostaje ≤65 znakova.
- `Organization`: dodati `slogan` i `knowsAbout` (samo kategorije koje se stvarno prodaju).
- `llms.txt`: radno vreme sa subotom.
- Slike sadnica rekompresovane (q80) gde su bile >200 kB: 40 → 36 MB. Originali: `Desktop/zlatna-sadnica-stare-slike/nove-originali/`.
- **IndexNow:** ključ `public/1560bf2045bd9a174d1dc87dfa54588f.txt`, komanda `npm run indexnow` (posle objave, šalje sve adrese iz sitemap-a Bing-u/Yandex-u; Bing napaja ChatGPT pretragu i Copilot).
- **Domen potvrđen (19. 12. 2026):** `https://rasadnikzlatnasadnica.com` (upisan u `src/config/site-url.json`). Ime sajta je „Rasadnik Zlatna Sadnica"; „zaltna" u imenu foldera projekta je samo greška u kucanju.
- **Otvoreno:** koordinate (`site.geo`), profili (`site.social`), GA ID, Google Business Profile.

## Runda 2 — popravke po SEO alatima (seositecheckup, seobility, backlinko)
- React greška #418 na produkciji: Netlify (besplatni plan) ubacuje komentar u `<head>`; inline skripta u `__root.tsx` ga uklanja pre hidratacije.
- Sve slike imaju alt; logo je `logo-mark.webp`; nekorišćene slike uklonjene iz `public/`.
- Manje slike: `public/sadnice-480/` (480px WebP) + `srcSet` (`plantSrcSet`, `plantThumb` u `catalog.ts`). **Posle dodavanja novih slika u `public/sadnice/` obavezno `npm run slike`** — build pada ako fali 480 verzija.
- Keš zaglavlja za slike generiše `scripts/prerender.mjs` u `dist/_headers`.
- Meta opis početne 144 znaka, reči iz H1 u tekstu, uklonjen duplikat teksta u footeru, nazivi u karticama `<p>` umesto `<h3>`.
- Ostaje vlasniku: domen (non-www kao primarni), GA ID u `site.gaId`, Search Console/Bing, backlinkovi, `npm run indexnow` kad domen proradi.

## Structured data – Search Console (dec 2026)

- `shippingRate` (700 RSD, standardni paket) + `businessDays`/`cutoffTime` dodati u `shippingDetailsLd`; `priceValidUntil` = kraj sledeće godine.
- `review`/`aggregateRating` NAMERNO nema (nema stvarnih recenzija; lažne ocene = ručna kazna). Upozorenje je „manje kritično“ i ignoriše se.
- `validFrom` (datum `created_at`) dodat u Offer (dec 2026).
- „Popisano – trenutno nije indeksirano“ (74 str.) posle pokretanja sajta: tehnički sve OK (index, canonical, sitemap). Ne menjati kod zbog toga — rešava vreme + linkovi spolja.
- `/sadnice/stare-sorte-voca` je prazna kategorija → noindex NAMERNO; nestaje kad se dodaju sadnice.
