# SEO + GEO izveštaj — Rasadnik AgrokomByBotaniQ

Datum: 2. 12. 2026. · Grana: `seo-geo-optimization` (nije spojena u `main`, nije objavljena) · Polazno stanje: `docs/seo-audit.md`

## Ukratko

Sajt je tehnički bio dobro postavljen (stranice stižu kao gotov HTML, pravi 404, bezbednosna zaglavlja), ali je objavljena verzija svim pretraživačima govorila da joj je adresa `http://localhost:3000`. To je ispravljeno i više ne može da se ponovi: adresa je na jednom mestu, a build odbija `localhost` i `*.netlify.app`.

Urađeno je sve što se moglo uraditi iz koda. Tri stvari koje najviše utiču na rezultat ostaju na vlasniku: **povezivanje domena**, **slike proizvoda koje se učitavaju sa tuđeg sajta** i **pregled nacrta tekstova**.

Provere na kraju: `tsc` čist, test prolazi, `npm run check:deploy` prolazi (sve provere), `npm run check:seo` prolazi (0 grešaka na 357 stranica). **Nije provereno na pravom domenu** — domen još nije povezan.

## Šta je promenjeno i zašto

### 1. Adresa sajta (kritično)
- Adresa je upisana samo u `src/config/site-url.json`. Čitaju je i sajt (`src/config/site.ts`) i skripta za build. `VITE_SITE_URL` se prihvata samo ako je javna `https` adresa; `localhost`, IP adrese i `*.netlify.app` se ignorišu uz upozorenje u buildu.
- `robots.txt` i `llms.txt` više nisu ručno pisani fajlovi: pravi ih build iz iste adrese i iz podataka sajta.
- Provera: build sa probnom adresom `https://proba-domen.example.org` promenio je svih 357 stranica, sitemap, `robots.txt` i `llms.txt`; stari domen je ostao samo u mejl adresama. Uzrok greške (lokalni `.env` sa `localhost`) i dalje postoji na ovom računaru, ali više nema efekta.

### 2. Indeksabilnost
| Šta | Pre | Posle |
|---|---|---|
| Stranice u sitemap-u | 365, sve na `localhost` | 311, sve na domenu, u indeksu sa 4 mape (stranice, kategorije, proizvodi sa slikama, saveti) |
| Prazne kategorije | 8 indeksabilnih, u sitemap-u | `noindex, follow`, van sitemap-a, ne nabrajaju se na `/sadnice` |
| Ista sadnica na više adresa | 43 kopije, svaka kanonska sama sebi | 38 dobija `canonical` na najstariju adresu i izlazi iz sitemap-a; 5 nije spojeno jer im se opis razlikuje (`docs/seo-duplikati.md`) |
| `/vrste/*` (11 stranica) | takmičile se sa kategorijama za iste upite | 301 na kategoriju; tekst prenet na kategoriju |
| `/svi-artikli`, `/akcija`, `/informacije-o-dostavi` | van sitemap-a, uvek preko funkcije | statički HTML, u sitemap-u |
| Pretraga `/svi-artikli?q=…` | indeksabilna | `noindex` + zabrana u `robots.txt` |
| `lastmod` | datum builda za 81 adresu | stvaran datum (izmena sadnice u bazi ili teksta u Git-u); ako se ne zna, izostavlja se |
| Stranice greške | bez `noindex` | zaglavlje `X-Robots-Tag: noindex` |
| Adresa sa kosom crtom | 301 samo za statičke fajlove | 301 i na serveru |

Slika mape (image sitemap) je deo `sitemap-products.xml`. Posebna mapa samo za slike nije pravljena: slike su na tuđem domenu (tačka „Otvorena pitanja”, 1).

### 3. Šabloni stranica
- **Naslovi:** sufiks je skraćen na „ | AgrokomByBotaniQ”. Kategorije: „Sadnice jabuke – kupite online”. Proizvodi: „Jabuka Gala – sadnica, cena i dostava”. Uklonjeni emodžiji iz naslova (dva naziva u bazi počinju sa 🌸).
- **Opisi:** sastavljaju se od celih rečenica (nema presecanja sa „…”). Kategorija: broj sadnica, najniža cena, dostava, pouzeće, minimalna porudžbina. Proizvod: naziv, cena (i redovna cena ako je akcija), prva rečenica opisa, dostava.
- **Traka na vrhu:** u HTML-u sada piše „Dostava širom Srbije · Plaćanje pouzećem · Minimalna porudžbina 1.200 RSD” (ranije su tekst za telefon i računar bili oba u HTML-u).
- **Alt tekst:** „Jabuka Gala – sadnica”, a za nazive koji već sadrže „sadnice/kalem/saksija” samo naziv. „(kalem)” je uklonjeno. Ukrasne slike imaju prazan `alt`.
- **Mrvice:** vidljive i u šemi su sada iste („Početna → Sadnice → [grupa] → kategorija → sadnica”).
- **Kategorija:** ispod spiska je tekst sastavljen iz podataka (broj sadnica, cene, podkategorije ili sorte, kako se poručuje), za 12 vrsta i tekst prenet sa `/vrste`, linkovi ka savetima i srodnim kategorijama.
- **Proizvod:** opis se prikazuje u pasusima (ranije jedan blok), dodat odeljak „Dostava i plaćanje” sa linkovima, linkovi ka savetima i ka celoj kategoriji.
- **Saveti:** vidljivo „Piše: Rasadnik AgrokomByBotaniQ · Poslednja izmena: datum”, linkovi ka kategorijama sa brojem sadnica. Ispravljene tri greške u kucanju.
- **Dostava:** sedam pitanja i odgovora (cena dostave, pouzeće, minimalna porudžbina, rok, oštećenja, odustanak, veleprodaja) — samo iz podataka koji već stoje na sajtu.
- **O nama:** na vrhu sažetak „Ukratko o rasadniku” (ko, šta, gde, kako se poručuje, veleprodaja).
- **Kontakt:** odeljak „Dođite u rasadnik” sa adresom i radnim vremenom.
- **404:** polje za pretragu (radi i bez JavaScripta), link „Sve kategorije”.
- **Početna:** sezonska poruka se računa iz datuma (`src/config/season.ts`): „Sezona jesenje/prolećne sadnje je u toku” u sezoni, inače „Online prodavnica sadnica”. Danas (2. 12.) prikazuje jesenju.
- `lang="sr-Latn-RS"`. `hreflang` nije dodat (jedan jezik).

### 4. Strukturirani podaci
Jedan povezan graf na svakoj stranici: `Organization` (`#organization`) ← `GardenStore` (`#rasadnik`, preko `parentOrganization`) i `WebSite` (`#website`, preko `publisher`). Zatim po stranici: `BreadcrumbList`, `CollectionPage` + `ItemList` (kategorije), `Product` + `Offer`, `Article`, `AboutPage`, `ContactPage`, `WebPage`.

Odluke koje treba da znate:
- **`priceValidUntil` je uklonjen.** Bio je izmišljen datum; akcije nemaju datum kraja.
- **Precrtana cena** (232 sadnice na akciji) je sada i u šemi (`StrikethroughPrice`), kao što je na stranici.
- **`shippingDetails` bez `shippingRate`.** Cena dostave nije fiksna niti je u ceni sadnice, pa bi svaka brojka bila netačna. Posledica: Google neće prikazati cenu dostave u rezultatima. Rok je upisan kao priprema 0–3 dana + prevoz 1–2 dana — to je moje tumačenje rečenice „najčešće do 5 radnih dana, pošiljke dva puta nedeljno” i **treba ga potvrditi**.
- **Povraćaj:** 14 dana, poštom, trošak vraćanja snosi kupac (tako piše na `/povracaj`), bez iznosa.
- **`FAQPage` je uklonjen** sa početne, kategorija i saveta (Google ga za prodavnice ne prikazuje). Pitanja i odgovori su ostali vidljivi na stranicama. `HowTo` se ne koristi.
- **Bez ocena i recenzija** — na sajtu ih nema.
- **Bez imena osoba** u šemi (menadžer prodaje je naveden samo u vidljivom tekstu, kao i do sada).
- **Uklonjeno iz šeme jer nije potvrđeno:** `foundingDate: 2000` i koordinate `43.6167, 21.0`.
- `sameAs` se pojavljuje tek kad se upišu adrese profila.

Provera: `check:seo` parsira svaki JSON-LD blok na svih 357 stranica i proverava tipove, apsolutne adrese, cenu > 0, valutu. **Google Rich Results Test nije pokrenut** — radi samo nad javnom adresom; u listi za puštanje domena je.

**Google Merchant Center (besplatni prikazi proizvoda):** Srbija i dinar nisu na Google-ovom spisku podržanih zemalja i valuta (proveren 2. 12. 2026), pa fid nije pravljen. Ako Google doda Srbiju, fid se pravi iz iste skripte kao sitemap.

### 5. Brzina
Šta je urađeno: spiskovi više ne šalju pune opise sadnica (HTML početne 476 → 301 kB, „Svi proizvodi” 1.306 → 1.072 kB, „Sadnice voća” 530 → 491 kB iako je na stranicu dodat tekst); druga slika kartice se učitava tek kad miš pređe preko nje (ranije i do 118 slika više po stranici, i na telefonu); slike 2. i 3. slajda se učitavaju sa zadrškom; baner za kolačiće je u HTML-u sa servera; prvih 8 kartica na „Svi proizvodi” ne menja mesto; slika „O nama” 572 → 155 kB; keš od 7 dana za slike iz `public/`; ispravan tip za `site.webmanifest`.

Lighthouse 13, telefon, simulirana spora veza:

| Stranica | Performanse | LCP | CLS | TBT | Težina | Pristupačnost | Best practices |
|---|---|---|---|---|---|---|---|
| Početna | 88 → **100** | 3,7 → 0,9 s | 0 → 0 | 90 → 40 ms | 3.962 → 2.000 kB | 96 → 100 | 92 → 100 |
| Kategorija | 72 → **100** | 6,9 → 0,9 s | 0 → 0 | 110 → 0 ms | 1.987 → 1.270 kB | 99 → 100 | 92 → 100 |
| Proizvod | 84 → **100** | 4,4 → 0,9 s | 0 → 0 | 50 → 0 ms | 854 → 702 kB | 100 → 100 | 92 → 100 |
| Svi proizvodi | 61 → **98** | 7,5 → 1,1 s | 0 → 0 | 410 → 160 ms | 3.832 → 1.896 kB | 99 → 100 | 92 → 100 |
| Savet | 90 → **100** | 3,2 → 0,9 s | 0 → 0 | 200 → 20 ms | 462 → 480 kB | 100 → 100 | 92 → 100 |

**Ova dva merenja nisu rađena pod istim uslovima.** „Pre” je mereno na objavljenom sajtu (Netlify), „posle” na istom buildu služenom sa ovog računara, jer nova verzija nije objavljena. Lokalni server odgovara za desetak milisekundi, pa su vremena „posle” povoljnija nego što će biti na internetu. Težina stranica i TBT se mogu porediti; LCP i ukupnu ocenu treba ponovo izmeriti na domenu. Očekujem da ostanu ispod 2,5 s, ali to nije izmereno.

Dve napomene uz LCP:
- Najveći element pri prvoj poseti je tekst banera za kolačiće. Ranije se pojavljivao tek kad JavaScript proradi (zato 3–7 s); sada je u HTML-u. Posetiocu koji je već birao baner se ne prikazuje i LCP je slika.
- Greška pri hidrataciji (React #418) koja je bila na svakoj objavljenoj stranici **ne javlja se na novom buildu**, ali nisam izolovao koja izmena ju je uklonila. Proveriti konzolu posle objave.

Šta nije urađeno: slike proizvoda nemaju `srcset` ni WebP/AVIF jer su na tuđem serveru; JavaScript paket (`index` 189 kB + `supabase` 55 kB, sažeto) nije smanjivan — Supabase klijent se učitava na svakoj stranici zbog osvežavanja kataloga uživo, a izmena bi dirala korpu i admin.

### 6. AI pretraga (GEO)
- `llms.txt` (sažetak: ko, gde, kontakt, pravila kupovine, kategorije sa brojem sadnica i cenama, saveti) i `llms-full.txt` (cela ponuda sa cenama, 40 kB), oba iz builda. `llms.txt` je predlog standarda koji veliki AI servisi zvanično ne potvrđuju da koriste; trošak je nula, garancije nema.
- `robots.txt` u tri označena bloka: AI pretraga (dozvoljeno), treniranje (dozvoljeno), zabranjeno (`Bytespider`). Dodat `Meta-WebIndexer` (Meta AI pretraga) — nije bio u zadatku, a pripada istoj grupi kao OAI-SearchBot. Nazivi su provereni u dokumentaciji OpenAI, Anthropic, Perplexity, Google, Apple, Meta i Common Crawl. Napomena iz te dokumentacije: `ChatGPT-User`, `Perplexity-User` i `Meta-ExternalFetcher` ne moraju da poštuju `robots.txt` jer rade na zahtev korisnika.
- U kodu nema blokiranja robota. Šta proveriti u Netlify-ju: `docs/go-live-checklist.md`, korak 8.
- Isti naziv, adresa, telefoni, mejl i opis na svim stranicama, u šemi i u `llms.txt` (svi se čitaju iz `src/config/site.ts`).

### 7. Merenje
- Događaji GA4: `view_item`, `add_to_cart`, `begin_checkout`, `purchase`, `phone_click`, `email_click`. Šalju se samo ako je upisan `gaId` i posetilac je prihvatio kolačiće; sa stranice porudžbine (tajni id u adresi) ne šalje se ništa. `contact_form_submit` nije dodat — na sajtu nema kontakt forme.
- **Nije isprobano uživo:** `gaId` je prazan, pa događaji nikad nisu stigli do Google-a. Proveriti u GA4 DebugView kad se ID upiše.
- Mesto za potvrdu vlasništva meta tagom (`site.verification`); preporuka je potvrda preko DNS-a.

### 8. Provere u projektu
- `npm run check:seo` — nova. Čita sirov HTML svih stranica u `dist/` i pada ako nađe `localhost`/`netlify.app`, canonical van domena, više H1, neispravan JSON-LD, `FAQPage`, pokvaren interni link, stranicu bez ulaznog linka ili sitemap sa neindeksabilnom adresom.
- `npm run check:deploy` — dopunjena (404, 301 za `/vrste` i kosu crtu, `noindex` na korpi, plaćanju i pretrazi, novi fajlovi).
- `npm run lint` i dalje prijavljuje oko 220 grešaka formata u fajlovima koje nisam menjao (postojale su i pre). Fajlovi koje sam menjao prolaze.

## Otvorena pitanja — treba mi odgovor vlasnika

1. **Slike proizvoda.** Svih 284 se učitava sa `www.sadniceprodaja.com`, sajta kome po beleškama projekta nemate pristup. Ako se ugasi ili blokira učitavanje, prodavnica ostaje bez slika. Da li da ih prebacim u vaš Supabase Storage (i pretvorim u WebP sa više veličina)? Treba mi potvrda da imate pravo na te fotografije.
2. **Godina osnivanja.** Uklonio sam „2000” iz šeme, footera i `llms.txt` jer je ostala od prethodnog klijenta. Koja je tačna godina (ili da ostane bez nje)? „Višedecenijska tradicija” je i dalje na stranici O nama.
3. **„Sertifikovane” / „deklarisane” / „kontrolisanog porekla”.** Sva tri izraza su na sajtu. Šta je tačno: ko izdaje sertifikat ili deklaraciju i za koje sadnice? Do odgovora nijedan nije ušao u meta opise, šemu ni `llms.txt`.
4. **Cena dostave.** Stranica o dostavi kaže „oko 700 RSD po paketu, do oko 1.000 RSD za više od 50 sadnica”; početna (FAQ), korpa, stranica proizvoda i mejl kažu „dogovara se telefonom”. Nisam menjao postojeće rečenice. Nova pitanja na stranici o dostavi i `llms.txt` koriste brojke sa stranice o dostavi. Koja formulacija važi svuda?
5. **Rok isporuke u šemi** (0–3 dana priprema + 1–2 dana prevoz) — da li odgovara?
6. **Koordinate rasadnika** (tačka na Google mapi) — za šemu i mapu.
7. **Adrese profila:** Google Business Profile, Facebook, Instagram, YouTube.
8. **Opis puta na Kontaktu** („iz Trstenika ka Kruševcu oko 10 km… parking u dvorištu, ima mesta i za prikolicu”) je ostao od ranije — da li važi?
9. **Radni dani.** Na sajtu piše „svakog dana 08–21h”; u beleškama projekta stoji da stari sajt nije navodio dane.
10. **Povraćaj novca „uplatom na tekući račun”** i **troškove vraćanja snosi kupac** — potvrda, jer je to sada i u šemi.
11. **Kategorije** (ništa nije menjano, treba odobrenje, uz 301 gde se menja adresa):
    - „Stone sorte” → „Stolne sorte”? Kategorija je prazna, a stolne sorte su upisane u „Vinske sorte”.
    - „Sadnice Jabuke” → „Sadnice jabuke”.
    - Pampas trava, palma, tuja, berberis, limun i pomorandža su u „ukrasnom drveću”; kaki u „jabukama”; oskoruša u „kruškama”; kesten Marisol u orahu, lešniku i bademu; kivi u „mini patuljastom voću”; lovor višnja u „sobnom bilju”.
    - „Stare sorte” sadrže i sorte koje nisu stare (orah Čendler, malina Polka, Viljamovka).
    - Prazne podkategorije ruža — sakriti iz menija ili se pune?
12. **Nazivi sa greškama u kucanju** („Sadnuce Šljiva Ranka”, „Sadnice Sljiva Timocanka”, „Muskat Habmburg”, „…Trogodisnja”, 🌸 u nazivu): da li da pripremim SQL za ispravku? Adrese (slug) ostaju iste.
13. **Stari sajt sadniceprodaja.com** — ima li izgleda da dobijete pristup domenu? Preusmerenja sa njega bi preneli postojeće pozicije.
14. **Zalihe.** Svih 284 sadnica je „na stanju”. Da li se stanje stvarno vodi u adminu? Šema prenosi ono što je u bazi.

## Šta nije urađeno

- **Spisak konkurenata.** Automatska pretraga je bila blokirana, pa ih nisam tražio niti nagađao. Kolona „Ko je još pomenut” u `docs/ai-visibility-prompts.md` će ga dati iz prvog merenja; alternativa je pet minuta ručne pretrage.
- **Obim pretrage i pozicije** — nema pristupa Search Console-u ni alatu za ključne reči.
- **Novi agronomski tekstovi** — po dogovoru su samo nacrti (`docs/drafts/`, 9 tekstova + tekstovi kategorija), puni oznaka `[PROVERITI]`.
- **Stranice „Uređenje dvorišta” i „Veleprodaja”** — predlog je u nacrtima; trebaju podaci vlasnika.
- **Mapa na Kontaktu** je ostala Google mapa koja se učitava tek uz saglasnost (već je bila takva).
- **Opisi kategorija u bazi** (55 praznih) i **opisi 14 sadnica bez teksta** — unose se u adminu.
- **`srcset`/AVIF za slike proizvoda** — zavisi od pitanja 1.

## Izmene ponašanja koje ćete primetiti

- Adrese `/vrste/…` više ne postoje (vode na kategorije).
- Na „Svi proizvodi” prvih osam kartica je uvek istih (najnovije); ostale se i dalje mešaju.
- Druga slika na kartici se pojavljuje pri prvom prelasku mišem sa malim zakašnjenjem (dok se učita).
- Footer: „© 2026” umesto „© 2000–2026”.
- Podkategorije bez sadnica se ne nabrajaju na stranici `/sadnice` (u bočnom meniju jesu, kao i do sada).

## Plan 30 / 60 / 90 dana

**Prvih 30 dana — temelj**
- Spojiti granu, povezati domen, proći `docs/go-live-checklist.md` (Search Console, Bing, GA4, mejl DNS).
- Odgovoriti na otvorena pitanja 1–10; ja unosim odgovore (šema, footer, tekstovi).
- Google Business Profile: otvoriti ili preuzeti, popuniti (lista ispod).
- Prebaciti slike proizvoda na svoj server.
- Prvo merenje AI vidljivosti i Lighthouse na domenu.

**30–60 dana — sadržaj**
- Pregledati i objaviti nacrte (cilj: svih 9).
- Srediti kategorije i duplikate (pitanja 11 i 12), upisati opise kategorija i 14 sadnica.
- Stranica „Uređenje dvorišta”.
- Početi sa prikupljanjem ocena na Google profilu (poruka posle isporuke).
- Search Console: prvi upiti → dopuna `docs/content-map.md` stvarnim brojkama.

**60–90 dana — autoritet**
- Po dva saveta mesečno prema sezonskom kalendaru (januar: priprema prolećne sadnje).
- Pominjanja van sajta (lista ispod); priča o Velikoj Drenovi za lokalne medije.
- Stranica „Veleprodaja”.
- Ako se ocene prikupljaju na samom sajtu, tek tada `aggregateRating` u šemu.
- Tromesečni pregled: indeksirane stranice, upiti, AI vidljivost, poziva i porudžbina iz pretrage.

## Van sajta — preporuke (ništa od ovoga nije urađeno)

**Google Business Profile (najvažnije za lokalnu pretragu i za AI odgovore)**
- Kategorija: „Rasadnik” (Plant nursery); dodatne: „Baštenski centar”, „Prodavnica voćaka/sadnica”, „Pejzažni arhitekta / uređenje vrta” ako se usluga stvarno pruža.
- Naziv, adresa i telefon **identični** kao na sajtu: Rasadnik AgrokomByBotaniQ · Velika Drenova, 37245 Trstenik · 069/8-100-200.
- Radno vreme, oblast usluge (Srbija za dostavu), link ka sajtu, link „Poruči” → `/svi-artikli`.
- Fotografije: tabla, rasadnik, pakovanje, ljudi — najmanje 10, svoje.
- Proizvodi: 10–20 najtraženijih sa cenom i linkom.
- Pitanja i odgovori: uneti sami pitanja sa stranice o dostavi.
- Objave: jednom u dve nedelje (sezona, akcija, novi savet).
- Ocene: link za ocenu u mejlu „porudžbina poslata” ili na listiću u paketu; odgovarati na svaku.

**Imenici i mesta za pominjanje u Srbiji** (proveriti da li je svaki aktivan; podaci svuda isti):
PlanPlus, Moja firma / Privredni imenik, Navidiku, 011info (ako prima firme van Beograda), Poljoprivrednik/Agroklub (imenik i forum), KupujemProdajem i Halo oglasi (kategorija bašta/sadnice, sa linkom ka sajtu), Facebook grupe voćara i vinogradara (savet, ne oglas), Agromedia i RTS „Znanje imanje” (priča), lokalni portali Trstenika i Kruševca, zemljoradničke zadruge i poljoprivredne savetodavne službe u regionu.

**Sadržaj van sajta:** YouTube/Instagram — kratki snimci „kako se sadi kalem”, „kako pakujemo sadnice”, sa linkom ka odgovarajućem savetu; isti snimci idu i na stranice saveta.

**Bez stranica po gradovima.** Ako se nekad budu pravile, samo sa stvarnim sadržajem (rok dostave za taj kraj, iskustva kupaca) i uz odobrenje.

## Gde je šta u kodu

| Šta | Fajl |
|---|---|
| Adresa sajta | `src/config/site-url.json` |
| Podaci o rasadniku, profili, GA4 ID | `src/config/site.ts` |
| Meta tagovi, naslovi, opisi, sva šema | `src/lib/seo.ts` |
| Tekst kategorija, veza kategorija → saveti | `src/data/category-content.ts` |
| Saveti (datumi, povezane kategorije) | `src/data/saveti.ts` |
| Sezonska poruka | `src/config/season.ts` |
| Preusmerenja | `src/site-routes.ts` + `netlify.toml` (oba mesta) |
| Sitemap, `robots.txt`, `llms.txt` | `scripts/seo-files.mjs` (poziva ga `scripts/prerender.mjs`) |
| Provere | `scripts/check-seo.mjs`, `scripts/check-deploy.mjs` |
| Spisak duplikata iz baze | `scripts/seo-report-data.mjs` → `docs/seo-duplikati.md` |
| Događaji merenja | `src/lib/analytics.ts` |
