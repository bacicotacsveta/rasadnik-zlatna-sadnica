# SEO + GEO audit — Rasadnik AgrokomByBotaniQ

Datum: 2. 12. 2026. · Grana: `seo-geo-optimization` · Mereno na: `https://peaceful-frangipane-236be4.netlify.app` (privremena adresa) i u kodu.

Audit je napisan **pre bilo kakve izmene**. Šta je od ovoga ispravljeno stoji u `docs/seo-geo-report.md`.

## 1. Šta je sajt (utvrđeno, ne pretpostavljeno)

| Stavka | Stanje |
|---|---|
| Okvir | TanStack Start (React 19, Vite 8), **SSR** preko Netlify funkcije + statički HTML posle builda (`scripts/prerender.mjs`). Nije čist SPA. |
| Podaci | Supabase (Postgres): 55 kategorija (15 glavnih), **284 aktivne sadnice**. Čitaju se u loaderima ruta, pa su u sirovom HTML-u. |
| Meta/šema | `src/lib/seo.ts` (`pageHead`, JSON-LD), adresa sajta u `src/config/site.ts` (`VITE_SITE_URL`). |
| Sitemap/robots | `sitemap.xml` pravi `prerender.mjs`; `public/robots.txt` i `public/llms.txt` su ručno pisani fajlovi. |
| Hosting | Netlify (`netlify.toml`), funkcija za sve što nije statički fajl. |

**Provera bez JavaScripta (`curl`, 22 adrese):** naslov, opis, H1, cene, spisak proizvoda, linkovi i JSON-LD postoje u sirovom HTML-u na svim šablonima (početna, kategorija, podkategorija, proizvod, savet, dostava). Renderovanje **nije** problem — migracija okvira nije potrebna.

**Straničenje:** nema ga. Kategorija ispisuje sve svoje proizvode kao obične linkove (najviše 100 na `/sadnice/sadnice-voca`), `/svi-artikli` svih 284. Sortiranje i prikaz mreža/lista su stanje u browseru, bez parametara u adresi. Svi proizvodi su dostupni robotima.

## 2. Inventar šablona (stanje pre izmena)

| Adresa | Title (znakova) | Opis | H1 | Canonical | Indeks | Reči | Šema |
|---|---|---|---|---|---|---|---|
| `/` | 76 | 147, **presečen „…”** | 1 | `http://localhost:3000/` | da | 778 | GardenStore, WebSite, Organization, FAQPage |
| `/akcija` | 76 | 150 | 1 | localhost | da | 4453 | + BreadcrumbList |
| `/svi-artikli` | 69 | 149, **presečen** | 1 | localhost | da | 5071 | + BreadcrumbList |
| `/sadnice` | **84** | 153 | 1 | localhost | da | 281 | + BreadcrumbList |
| `/sadnice/sadnice-voca` (glavna) | 57 | **92, šablonski** | 1 | localhost | da | 1876 | + CollectionPage |
| `/sadnice/sadnice-jabuke` (pod) | 59 | **94, šablonski** | 1 | localhost | da | 386 | + CollectionPage |
| `/sadnice/sadnice-biljaka-iz-uvoza` (prazna) | 69 | šablonski | 1 | localhost | **da (greška)** | 184 | CollectionPage sa 0 stavki |
| `/sadnice/…/jabuka-gala` | 62 | 146, **presečen** | 1 | localhost | da | 170 | Product, BreadcrumbList |
| `/vrste/sadnice-jabuke` | 65 | 138 | 1 | localhost | da | 545 | ItemList, FAQPage |
| `/saveti` | 63 | 153, **presečen** | 1 | localhost | da | 267 | BreadcrumbList |
| `/saveti/kada-saditi-voce` | 65 | 147 | 1 | localhost | da | 349 | Article (bez datuma i slike), FAQPage |
| `/o-nama` | 64 | 154 | 1 | localhost | da | 479 | BreadcrumbList |
| `/kontakt` | 60 | 124 | 1 | localhost | da | 126 | BreadcrumbList |
| `/informacije-o-dostavi` | 63 | 143 | 1 | localhost | da | 357 | samo zajednička |
| `/povracaj`, `/uslovi-koriscenja`, politike | 45–56 | 99–152 | 1 | localhost | da | 360–650 | samo zajednička |
| `/korpa`, `/placanje`, `/hvala` | — | — | 1 | localhost | `noindex` ✓ | — | — |
| nepostojeća adresa | — | — | 1 | nema | status **404** ✓ | 77 | — |

## 3. Nalazi

### Kritično

1. **Sve adrese pokazuju na `http://localhost:3000`.** `canonical`, `og:url`, `og:image`, `twitter:image`, svi URL-ovi u JSON-LD i svih 365 adresa u `sitemap.xml`. Uzrok: lokalni `.env` ima `VITE_SITE_URL=http://localhost:3000`, a build uzima tu vrednost bez provere. Dok je tako, Google ne može da indeksira nijednu stranicu pod pravom adresom, a deljenje na mrežama nema sliku.
2. **Adresa sajta nije na jednom mestu.** Podrazumevana vrednost postoji u `src/config/site.ts` i ponovo u `scripts/prerender.mjs`; domen je ručno upisan i u `public/robots.txt` i `public/llms.txt`. Promena domena traži izmenu na četiri mesta.
3. **Svih 284 slika proizvoda učitava se sa tuđeg domena `www.sadniceprodaja.com`** (stari sajt, kome vlasnik prema `docs/ai-context/04-FILES-MAP.md` nema pristup). Ako taj sajt nestane ili blokira učitavanje, prodavnica ostaje bez ijedne slike. `og:image` i `Product.image` pokazuju na taj domen. Slike su JPG bez `srcset`. **Ne može se rešiti kodom** — traži prebacivanje slika u Supabase Storage (odluka vlasnika).
4. **React greška pri hidrataciji (#418) na svakoj stranici** (Lighthouse, „errors-in-console”). Stranica radi jer React ponovo iscrta sadržaj, ali to troši vreme na telefonu i obara „Best Practices”.

### Visoko

5. **8 praznih kategorija je indeksabilno i u sitemap-u:** `sadnice-kestena`, `sadnice-musmule`, `stone-sorte`, `male-ruze`, `mini-ruze`, `ostalo-iz-porodice-ruza`, `ostale-stare-sorte`, `sadnice-biljaka-iz-uvoza`.
6. **Tekstovi kategorija se ne prikazuju.** `src/data/category-seo.ts` ima uvode i pitanja za 9 slugova, ali 7 od njih više ne postoji u bazi (`lozni-sadni-materijal`, `vocni-sadni-materijal`…). Rade samo `vinske-sorte` i `stone-sorte`. Nijedna kategorija nema opis u bazi (55 od 55 prazno), pa 47 kategorija ima isti šablonski opis od ~92 znaka.
7. **Zastareli i neproverljivi navodi u tim tekstovima i u kodu** (ostali od prethodnog klijenta): „od 2000. godine” (`site.founded`, `foundingDate` u šemi, `© 2000–2026` u footeru, `llms.txt`), „3 generacija Nastića” (`site.tagline`, ne prikazuje se), koordinate `43.6167, 21.0` u šemi (okvirne), opis puta do rasadnika na `/kontakt` („parking u dvorištu, ima mesta i za prikolicu”).
8. **Kanibalizacija `/vrste/*` i kategorija.** `/vrste/sadnice-jabuke` i `/sadnice/sadnice-jabuke` ciljaju isti upit („sadnice jabuke”) sa istim H1. Stranice `/vrste/*` su nastale dok su kategorije bile široke; sada postoje kategorije po vrsti. Isto važi za kruške, šljive, trešnje, višnje, kajsije, breskve, maline, kupine, orah/lešnik i lozu (11 stranica).
9. **43 duplirane stranice proizvoda.** 40 naziva postoji na 2–4 adrese (ista sadnica u više kategorija, slug sa `-2`, `-3`, `-4`), sa istim naslovom, opisom i tekstom. Svaka ima canonical na samu sebe. Spisak: `docs/seo-geo-report.md`.
10. **`/svi-artikli`, `/akcija` i `/informacije-o-dostavi` nisu u sitemap-u niti se prave kao statički HTML** (nema ih u `STATIC_PAGES`), pa ih uvek renderuje funkcija.
11. **Šema ne odgovara pravilima i sadržaju:** `priceValidUntil` je izmišljen datum (31. 12. naredne godine); `FAQPage` na početnoj, kategorijama, savetima i `/vrste` (Google ga prikazuje samo za državne i zdravstvene sajtove); dva odvojena entiteta za isti rasadnik (`#rasadnik` i `#brand`) bez veze; `Article` bez `datePublished`, `dateModified`, `image` i sa relativnim `mainEntityOfPage`; `shippingDetails` bez roka; nema `AboutPage`/`ContactPage`; precrtana cena (232 proizvoda na akciji) nije u šemi.
12. **`lastmod` u sitemap-u je lažan za 81 adresu** (statičke stranice i kategorije dobijaju datum builda).
13. **Težina stranica.** Početna 3,9 MB, `/svi-artikli` 3,8 MB (Lighthouse, telefon). HTML početne je 476 kB, `/svi-artikli` 1,3 MB: loader šalje **sve** proizvode sa punim opisima (do 1.400 znakova) i tamo gde se opis ne prikazuje. Druga slika proizvoda (hover) se učitava za 118 kartica i na telefonu, gde hover ne postoji.

### Srednje

14. **Opisi presečeni sa „…”** na početnoj, `/saveti`, `/svi-artikli`, `/povracaj` i na svim proizvodima (`clip` seče na 155 znakova usred rečenice).
15. **Naslovi duži od ~60 znakova** zbog sufiksa „ | Rasadnik AgrokomByBotaniQ” (28 znakova): početna 76, `/akcija` 76, `/sadnice` 84.
16. **Traka na vrhu u sirovom HTML-u glasi „Dostava Dostava širom Srbije · Pouzećem Plaćanje pouzećem · Min. Minimalna porudžbina 1.200 RSD”** — tekst za telefon i za računar su oba u HTML-u, jedan je samo sakriven CSS-om.
17. **Alt tekst „X — sadnica (kalem)”** na drugoj slici 118 proizvoda, uključujući pampas travu, palmu, lavandu i ruzmarin (nisu kalemljeni). Glavna slika svake kartice ponavlja „— sadnica iz rasadnika AgrokomByBotaniQ” (284 puta na `/svi-artikli`).
18. **Vidljive mrvice i mrvice u šemi se ne slažu** na kategoriji (vidljivo „Svi proizvodi → /svi-artikli”, u šemi „Naša ponuda → /sadnice”).
19. **Opis proizvoda je jedan pasus**: tekstovi iz baze imaju prazne redove i podnaslove, a stranica ih spaja u jedan blok.
20. **14 proizvoda nema opis**, 28 ima manje od 120 znakova (tanak sadržaj). Spisak u izveštaju.
21. **Stranica 404 nema `noindex`** (status je ispravan, pa je rizik mali) ni polje za pretragu.
22. **Saveti nemaju linkove ka kategorijama** (samo opšti link na `/sadnice`), nemaju datum ni autora. Kategorije i proizvodi nemaju link ka savetima.
23. **`/site.webmanifest` se služi kao `application/octet-stream`.**
24. **Slike u `public/` bez keširanja** (`max-age=0`): logo, ikonice kategorija, slike slajdera. `public/onama.jpeg` ima 572 kB, bez `width`/`height`.
25. **Pristupačnost (Lighthouse):** `aria-label` se ne poklapa sa vidljivim tekstom (logo, link slike na kartici), `h3` kartica odmah posle `h1` na kategoriji (preskočen `h2`), slab kontrast neaktivnih stavki navigacije.
26. **Interna pretraga `/svi-artikli?q=…`** je indeksabilna (canonical je ispravan, ali nema `noindex`) i nije u `robots.txt`.
27. **`robots.txt`:** nema `Meta-WebIndexer` (Meta AI pretraga), nema `Bytespider`, `meta-externalagent`; AI botovi su u jednom bloku pa se pravila ne mogu lako menjati po nameni.

### Nisko

28. `lang="sr-Latn"` → tražen `sr-Latn-RS`.
29. `public/logonale.png` (1,3 MB) i `logonovi.png` (1,2 MB) se objavljuju, a ne koriste.
30. Sitne greške u tekstovima saveta („sadnja lozni kalemova”, „vetroopraš”).
31. `eslint` prijavljuje 226 grešaka formata (prettier) u postojećem kodu — nije SEO, ali otežava proveru. Tipovi (`tsc`) i test su čisti.

## 4. Predloženi problemi iz zadatka — provera

| # | Tvrdnja | Nalaz |
|---|---|---|
| 1 | localhost u canonical/OG | **Potvrđeno** (nalaz 1). `netlify.app` se u kodu pojavljuje samo kao link autora sajta (`velbyte.netlify.app`) i u test skripti. |
| 2 | `/og.jpg` | Postoji, 1200×630, 250 kB, vraća 200. `og:image` trenutno pokazuje na localhost. |
| 3 | presečeni opisi | **Potvrđeno** (nalaz 14). |
| 4 | „Min. Minimalna porudžbina” | **Potvrđeno** — isto važi i za druge dve stavke trake (nalaz 16). |
| 5 | alt „sadnica (kalem)” | **Potvrđeno** (nalaz 17). |
| 6 | prazna kategorija | **Potvrđeno, ima ih 8** (nalaz 5). |
| 7 | taksonomija | **Potvrđeno**, samo predlozi (odeljak 5). |
| 8 | cena dostave | **Potvrđeno**: „dogovaramo telefonom” (početna FAQ, korpa, proizvod, mejl) naspram „oko 700 / do 1.000 RSD” (`/informacije-o-dostavi`). Ne menjam, samo prijavljujem. |
| 9 | tvrdnje | **Potvrđeno**: „sertifikovane” (`/o-nama` ×3), „kontrolisanog porekla” (početna, footer, `site.about`), „deklarisane” (FAQ), „višedecenijska tradicija” (`/o-nama`). |
| 10 | 404 | **Nije problem**: nepostojeće adrese vraćaju pravi status 404 (proverene 4 vrste adresa). |

## 5. Taksonomija — predlozi (ništa se ne menja bez odobrenja)

- **„Stone sorte”** → pravopisno „Stolne sorte” (slug `stone-sorte` → `stolne-sorte` uz 301). Kategorija je prazna, a stolne sorte (Kardinal, Afuz-Ali, Muskat Hamburg, Muskat Italija, Viktorija, Moldova, Karmen…) su upisane u **„Vinske sorte”** (29 proizvoda zajedno sa vinskim).
- **„Sadnice Jabuke”** → „Sadnice jabuke” (jedina kategorija sa velikim slovom usred naziva).
- **Pampas trava, Palma Žumara, Tuja Smaragd, Crvenolisni Berberis, Kalemljeni Limun, Sadnica Pomorandže, Začinski Lovor** su u „Sadnice ukrasnog drveća” (nisu drveće). Predlog: trava i žbunje u „ukrasno šiblje/bilje”, tuja u „zimzeleno”, agrumi samo u „tropsko voće”.
- **Lavanda, ruzmarin** u „ukrasno bilje”, **smilje** u „ukrasno šiblje” — predlog: nova kategorija „Lekovito i začinsko bilje” (ili sve tri u „ukrasno bilje”).
- **„Lovor višnja”** je u „sobno bilje” (to je baštenski zimzeleni žbun).
- **Kaki (japanska jabuka)** je u „Sadnice jabuke” (nije jabuka), **oskoruša** u „Sadnice kruške”, **kesten Marisol** u orahu, lešniku i bademu, **kivi** u „mini patuljasto voće”, **japanska ukrasna trešnja** u „Sadnice trešnje”.
- **„Stare sorte …”**: sadrže i sorte koje nisu stare (orah Čendler, Tulare, Lara; malina Polka; Viljamovka) i gotovo su u celosti kopije proizvoda iz glavnih kategorija → izvor 43 duplikata.
- Nazivi proizvoda sa greškama u kucanju ili emodžijem: „Sadnuce Šljiva Ranka”, „Sadnice Sljiva Timocanka”, „…Trogodisnja”, „Kalemljeni Lesnik”, „Stalnoradjajuca Jagoda”, „Muskat Habmburg”, „🌸 Sadnice …” (2). Naziv je i H1 i title.

## 6. Mapa namera (kratko; cela mapa je u `docs/content-map.md`)

| Stranica | Jedna glavna namera | Problem |
|---|---|---|
| `/` | „rasadnik online / kupi sadnice online” (brend + prodavnica) | — |
| `/sadnice` | pregled kategorija („sadnice — sve kategorije”) | naslov se preklapa sa početnom i `/svi-artikli` |
| `/svi-artikli` | ceo spisak sa pretragom (pomoćna stranica) | preklapa se sa `/sadnice`; pretraga `?q=` indeksabilna |
| `/akcija` | „sadnice na akciji / popust” | 232 od 284 proizvoda je na akciji, pa je skoro kopija `/svi-artikli` |
| `/sadnice/<vrsta>` | „sadnice jabuke / šljive / …” (komercijalna) | bez teksta; kanibalizacija sa `/vrste/*` |
| `/sadnice/<vrsta>/<sorta>` | „<sorta> sadnica cena” | duplikati; 14 bez opisa |
| `/saveti/*` | informativna („kada saditi voćke”) | nema veze ka kategorijama |
| `/informacije-o-dostavi` | „dostava sadnica, pouzećem” | nije u sitemap-u |

**Praznine:** nema sadržaja za ruže, stare sorte, jagodičasto voće, stubasto i patuljasto voće, ukrasno drveće, uređenje dvorišta (usluga postoji samo kao blok u footeru), veleprodaju.

## 7. Brzina — polazno stanje (Lighthouse 13, telefon, simulirana spora veza)

| Stranica | Perf. | Pristup. | Best pr. | SEO | LCP | CLS | TBT | Težina |
|---|---|---|---|---|---|---|---|---|
| Početna | 88 | 96 | 92 | 100 | 3,7 s | 0 | 90 ms | 3.962 kB |
| Kategorija (jabuke) | 72 | 99 | 92 | 100 | 6,9 s | 0 | 110 ms | 1.987 kB |
| Proizvod | 84 | 100 | 92 | 100 | 4,4 s | 0 | 50 ms | 854 kB |
| Svi proizvodi | 61 | 99 | 92 | 100 | 7,5 s | 0 | 410 ms | 3.832 kB |
| Savet | 90 | 100 | 92 | 100 | 3,2 s | 0 | 200 ms | 462 kB |

Lighthouse SEO je 100 iako je canonical na localhost — alat to ne proverava. CLS je 0. Fontovi su lokalni (`@fontsource-variable`), nema spoljnih skripti dok posetilac ne prihvati kolačiće. JS: `index` 187 kB i `supabase` 53 kB (brotli), od toga ~130 kB neiskorišćeno pri prvom učitavanju.

## 8. Šta je već dobro

SSR + statički HTML; pravi 404; 301 sa `/ponuda/*`; adresa sa kosom crtom → 301 na adresu bez nje; `noindex` na korpi, plaćanju, „hvala”, porudžbini i adminu; bezbednosna zaglavlja (CSP, HSTS, nosniff, X-Frame-Options, Referrer-Policy); `/assets/*` sa `immutable`; jedan H1 po stranici; link „Preskoči na sadržaj”; analitika i mapa tek uz saglasnost; `tel:` linkovi svuda; odgovori u FAQ-u postoje u HTML-u i kad je harmonika zatvorena.

## 9. Plan po prioritetu

1. Adresa sajta sa jednog mesta + zaštita od `localhost`/`netlify.app` (nalazi 1, 2).
2. Indeksabilnost: prazne kategorije, duplikati, pretraga, sitemap indeks sa pravim datumima, `robots.txt`/`llms.txt` iz builda (5, 9, 10, 12, 26, 27).
3. Šabloni: naslovi, opisi u celim rečenicama, mrvice, alt tekst, traka na vrhu (14–19).
4. Kategorije: tekst iz stvarnih podataka + spajanje `/vrste/*` u kategorije uz 301 (6, 8).
5. Šema: jedan povezan graf, bez izmišljenih polja (7, 11).
6. Brzina: lakši loaderi, hover slike, hidratacija, keš (4, 13, 24).
7. GEO/lokalno/merenje: FAQ na dostavi, „O nama”, kontakt, događaji analitike.
8. Dokumenti: mapa sadržaja, nacrti, upiti za AI, lista za puštanje domena.

Slike na tuđem domenu (nalaz 3), taksonomija (odeljak 5) i tvrdnje (nalaz 7, tabela #9) čekaju odgovor vlasnika.
