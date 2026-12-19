# Rasadnik Nakić

ULOGA
Ti si senior UX/UI dizajner i senior React frontend developer sa 10+ godina iskustva u izradi nagrađivanih sajtova za brendove. Pravi sajt koji svakoga ostavlja bez reči čim ga otvori: autorski dizajn, pažljivi detalji, osećaj premium porodičnog brenda. Sajt NE SME da izgleda kao generički AI-generisan ili "vibe coded" template.

PROJEKAT
Izrađujemo sajt za porodični rasadnik "Rasadnik Nakić".

- Jezik celog sajta: srpski, LATINICA (obavezno ispravna slova: č, ć, š, ž, đ). Sav tekst, alt tekstovi, meta tagovi i placeholderi su na srpskom. Prezime u nazivu uvek piši "Nakić".
- Tip sajta: statički, multipage KATALOG ponude. NEMA korpe, NEMA online plaćanja, NEMA checkout-a, NEMA prijave korisnika. Cilj: posetilac proučava ponudu, sastavlja svoj spisak željenih sadnica i šalje upit (poziv, Viber, WhatsApp, forma) ili dolazi u rasadnik.
- Ton brenda: porodična tradicija, znanje preneseno sa kolena na koleno, iskren i topao glas ("mi ćemo vam reći kad nešto ne treba saditi"). Pisano kao da govori stručnjak, a ne marketinška agencija.

TEHNIČKI STACK I ARHITEKTURA (VAŽNO ZA SEO I PRERENDER)

- React + Vite + TypeScript + Tailwind CSS + React Router (BrowserRouter, čisti URL-ovi, bez hash rutiranja) + Framer Motion.
- Sajt MORA biti spreman za naknadni prerender u statički HTML (dodaću ga kasnije). Zato:
  - Sve rute generiši iz jednog mesta (src/routes.ts), uključujući rute pojedinačnih sadnica izvedene iz data fajlova, da ih prerender skripta lako koristi.
  - Sav sadržaj mora postojati u prvom renderu, bez fetch-a sa servera. Podaci idu u lokalne TypeScript fajlove.
  - Nikakav pristup window, document, localStorage tokom renderovanja; sve to samo u useEffect/hook-ovima sa guard-om, da kod bude SSR/prerender-safe.
  - Sadržaj ne sme biti nevidljiv bez JavaScripta zbog animacija. Animacije su poboljšanje, ne preduslov.
  - react-helmet-async za title, meta description, canonical, Open Graph i Twitter tagove po stranici.
- Na html elementu postavi lang="sr-Latn".

STRUKTURA SAJTA (URL-ovi)

1. Glavna strana: /
2. O nama: /o-nama
3. Naša ponuda: /ponuda (pregled 5 kategorija + pretraga)
   - /ponuda/vocke-i-bobicasto-voce
   - /ponuda/ukrasni-cetinari
   - /ponuda/siblje-i-zivice
   - /ponuda/ruze-i-penjacice
   - /ponuda/lekovito-i-zacinsko-bilje
4. Stranica pojedinačne sadnice: /ponuda/:kategorija/:sadnica (npr. /ponuda/ukrasni-cetinari/kleka-blue-arrow), svaka sa sopstvenim title, meta description i JSON-LD Product (bez cene i bez offers polja ako nema cene)
5. Sadni kalendar: /sadni-kalendar
6. Moj spisak: /moj-spisak
7. Kontakt: /kontakt
8. Prilagođena 404 stranica (u stilu brenda, sa linkovima ka ponudi)

Navigacija: sticky header koji se smanjuje pri skrolu, mega-meni ili dropdown za "Naša ponuda" sa 5 kategorija, mobilni meni preko celog ekrana sa lepom animacijom. U headeru uvek vidljivo dugme "Pozovite nas" i ikonica "Moj spisak" sa brojačem izabranih sadnica. Footer sa kontaktom, radnim vremenom, linkovima i društvenim mrežama.

UNIKATNE FUNKCIJE (ovo sajt čini drugačijim od običnog kataloga)

1. "MOJ SPISAK" (upitna lista, umesto korpe)

- Na svakoj kartici i stranici sadnice dugme "Dodaj na moj spisak" (sa količinom +/−). Spisak se čuva u localStorage (samo unutar useEffect, SSR-safe).
- Stranica /moj-spisak prikazuje izabrane sadnice sa količinama, mogućnošću brisanja i polje za napomenu. Dugmad: "Pošalji spisak na Viber", "Pošalji spisak na WhatsApp", "Pošalji spisak mejlom", "Pozovi nas", "Kopiraj spisak". Spisak se pretvara u pripremljen tekst poruke (npr. "Zdravo, zanimaju me sledeće sadnice: 5 x Tuja Smaragd, 2 x Magnolija…").
- Jasno naglasi: ovo nije narudžbina, već upit; cenu i dostupnost potvrđujemo lično.
- Plutajući mini-widget na mobilnom ("Spisak (3)") koji se pametno prikazuje.

2. "PRONAĐI SVOJU SADNICU" (kratki vodič u 3 pitanja)

- Interaktivni korak-po-korak upitnik na glavnoj strani: 1. Koliko sunca ima vaš prostor (puno sunce / polusenka / senka), 2. Šta želite (hladovinu, živu ogradu, plod, cveće, lekovito bilje), 3. Koliko prostora imate (mala bašta / srednja / veliko imanje / saksija-terasa).
- Rezultat: 3 do 6 preporučenih sadnica iz kataloga (filtrirano po atributima u data modelu) sa dugmetom "Dodaj na spisak". Animiran prelaz između pitanja, bez page reload-a.

3. "SADNI KALENDAR" (/sadni-kalendar)

- Vizuelni kalendar kroz 12 meseci: za svaki mesec šta je sada idealno saditi, šta orezivati, šta prihranjivati. Klik na mesec otkriva preporučene sadnice iz kataloga. Na glavnoj strani mali blok "Šta se sada sadi" automatski prikazuje preporuke za tekući mesec.
- Ovo je i SEO adut (sadržaj koji ljudi traže) i prodajni alat.

OPIS STRANICA

1. GLAVNA STRANA (cilj: wow efekat + zainteresovati za kupovinu)

- Hero: celoekranska vrhunska fotografija (jutarnje svetlo u rasadniku), slojevi sa parallax efektom, snažan serif naslov na srpskom (predloži jaku, emotivnu rečenicu povezanu sa porodičnom tradicijom, npr. "Sadnice koje je odgajila porodica, za vrtove koji ostaju." ili slično), kratak podnaslov, dva CTA: "Pogledaj ponudu" i "Pozovi nas". Elegantna, izrežirana animacija učitavanja (stagger tekst, maska slike).
- Traka poverenja sa animiranim brojačima (godine tradicije, broj vrsta, domaći uzgoj, stručan savet).
- Sekcija "Naša ponuda": 5 kategorija u asimetričnom, editorijalnom rasporedu (različite veličine kartica, organski oblici), svaka sa hover efektom i vodi na svoju stranicu.
- "Pronađi svoju sadnicu" (interaktivni upitnik, vidi gore).
- "Šta se sada sadi" (po tekućem mesecu) + sekcija "Izdvajamo": 4 do 6 sadnica sa oznakama "Najtraženije", "Novo", "Pogodno za jesenju sadnju". Prikazano kao horizontalni slider ili lista, NE kao identična mreža kartica.
- Sekcija "Priča porodice Nakić": kratka, topla, sa fotografijom, citatom i potpisom; vodi na /o-nama.
- Sekcija "Zašto Nakić": editorijalni layout (velike brojke, asimetrija, slika + tekst), bez tri identične kartice sa ikonicama.
- "Kako do vaše sadnice" (3 koraka): 1. Izaberite i sastavite spisak, 2. Pošaljite nam ga (Viber, WhatsApp, poziv, forma), 3. Preuzmite u rasadniku ili dogovorimo isporuku.
- Utisci kupaca (placeholder) i FAQ sa animiranim akordeonom (5 do 6 pitanja).
- Veliki završni CTA baner: "Spremni da zasadite svoj vrt? Javite nam se."

2. O NAMA

- Priča porodice i rasadnika Nakić (uverljiv, topao placeholder tekst: ko smo, kako je počelo, generacije, vrednosti, kako uzgajamo). Timeline kroz decenije, citat osnivača, galerija rasadnika, brojke. CTA ka ponudi i kontaktu.

3. NAŠA PONUDA (/ponuda)

- Uvodna sekcija, 5 velikih kategorija sa kratkim opisom i brojem vrsta, polje za pretragu sadnica po nazivu (client-side, instant rezultati) i brzi filteri (sunce, namena).

4. STRANICE KATEGORIJA

- Hero kategorije, breadcrumbs, uvodni tekst.
- Prikaz cele ponude: prekidač prikaza (mreža / lista), filteri (sunce/hladovina, visina, namena, podkategorija), sortiranje (abecedno, najtraženije) sa animiranom tranzicijom (AnimatePresence / layout).
- Kartica: fotografija, naziv, latinski naziv, kratak opis, ključna svojstva, "Cena na upit" (u data modelu opciono polje price), dugmad "Dodaj na spisak" i "Detalji".
- Na dnu: savet za sadnju i negu, link ka ostalim kategorijama, CTA baner.

5. STRANICA SADNICE (/ponuda/:kategorija/:sadnica)

- Velika galerija, naziv, latinski naziv, opis, tabela svojstava (visina, tip korena/kontejner, sunce, zemljište, mrazootpornost, vreme cvetanja/berbe, rast po godini), uputstvo za sadnju i negu, "Savršeno uz:" (srodne sadnice), dugmad "Dodaj na spisak", "Pitajte za cenu", "Javite se na Viber". Breadcrumbs i JSON-LD.

6. KONTAKT

- Forma (ime, e-mail, telefon, interesovanje, poruka, saglasnost) sa zod + react-hook-form validacijom, stanjima greške/loading/uspeha. Ako postoji spisak, ponudi dugme "Priloži moj spisak u poruku". Front-end only, sa jasnim komentarom gde se povezuje Formspree/EmailJS/Supabase.
- Kartice sa kontaktima (tel:, Viber, WhatsApp, e-mail, adresa, radno vreme), lazy-loaded Google Maps iframe, "Kako do nas", poruka "Odgovaramo u roku od 24h". Svi kontakt podaci u src/config/site.ts.

KATALOG (src/data/products/*.ts sa jasnim tipovima; popuni realističnim primerima, 8 do 14 stavki po kategoriji)

- Voćke i bobičasto voće: jabuka (Ajdared, Idared, Zlatni delišes), kruška (Viljamovka), šljiva (Čačanska rodna, Stenli), trešnja (Regina, Kordija), višnja (Oblačinska), breskva, kajsija (Mađarska najbolja), malina (Polka), kupina (bez trna), borovnica (Duke), ribizla, aronija, vinova loza.
- Ukrasni četinari: kleka Blue Arrow, kleka Skyrocket, smrča Konika, patuljasta smrča, bor Mugo, čempres Lavson, tisa, tuja Smaragd, tuja Brabant, ariš.
- Šiblje i živice: šimšir, forzicija, hortenzija, budleja, ukrasna dunja, kalina, lovorvišnja, ligustrum, spireja, hibiskus.
- Ruže i penjačice: ruža floribunda, ruža grandiflora, penjačica ruža, glicinija, klematis, bršljan, orlovi nokti (loniceri), bugenvilija.
- Lekovito i začinsko bilje: lavanda, ruzmarin, žalfija, nana, matičnjak, kantarion, ehinacea, kadulja, timijan, origano.
- Svaka sadnica ima atribute za filtriranje i upitnik: sunce, namena, veličina prostora, mrazootpornost, mesec sadnje.

DIZAJN SMER

- Atmosfera: prirodno, toplo, premium, porodično. Dominantna duboka smrčeva zelena i maslinasta, tamni "woody" tonovi (orah, kora, hrast), svetla papirna/kostana pozadina, diskretan topao akcent (ćilibar ili suvo zlato) za CTA. Dizajn treba da se vizuelno razlikuje od uobičajenih rasadnik sajtova: više editorijalnog, "porodičnog albuma" osećaja (ručno pisani potpisi, tagovi kao na drvenim etiketama za sadnice, etikete u stilu kraft papira i vezivanja).
- Woody elementi: godovi drveta (SVG), tekstura drvenog zrna/papira, organski zakrivljeni prelazi između sekcija, arch maske za slike, ručno crtani SVG listovi i grančice.
- Tipografija: izražajan serif za naslove (Fraunces, Cormorant Garamond ili Playfair Display) + čist sans-serif za tekst (DM Sans, Inter ili Manrope). Self-hostuj fontove, ograniči težine, font-display: swap.
- Layout: editorijalni, asimetričan, velike slike, dosta vazduha. Izbegavaj monotonu strukturu "naslov na sredini + 3 iste kartice".
- Dizajn sistem: boje, razmaci, radijusi, senke kao CSS varijable / Tailwind tokeni. Podrži i tamnu temu (prefers-color-scheme) sa dobrim kontrastom.

ŠTA SAJT NE SME DA IZGLEDA

- Bez ljubičasto-plavih gradijenata, bez SaaS izgleda, bez emoji ikonica, bez lorem ipsum, bez fraza tipa "Dobrodošli na naš sajt", bez identičnih kartica ponovljenih po celoj stranici, bez prenaglašenih senki i glassmorphism-a svuda.
- Tekst mora zvučati prirodno, konkretno i stručno, na pravom srpskom jeziku.

ANIMACIJE I INTERAKCIJE (ključno, ali sa merom)

- Tranzicije između stranica (AnimatePresence), scroll-to-top pri promeni rute, scroll-reveal sa stagger-om, parallax u hero i storytelling sekcijama, animirani brojači, animirano podvlačenje linkova, magnetic/hover efekti na glavnim CTA, hover zoom na slikama, animirani akordeon i meni, animacija dodavanja na spisak (sadnica "leti" ka ikonici spiska), animirani prelazi upitnika i kalendara.
- Dekorativni pokreti (lagano njihanje lišća, spora rotacija godova).
- Samo transform i opacity, poštuj prefers-reduced-motion, bez ometanja performansi na mobilnom.

RESPONSIVNOST (JAKO VAŽNO)

- Mobile-first, besprekorno od 320px do 1920px+ (telefon, mali i veliki tablet, laptop, ultrawide). Testiraj mentalno na 320, 375, 414, 768, 1024, 1280, 1536 i 1920.
- Nikakvog horizontalnog skrolovanja ni na jednoj širini. Fluidna tipografija i razmaci (clamp()), grid/flex sa pametnim lomovima, slike sa object-fit i fiksiranim aspect-ratio.
- Touch-friendly: dugmad i linkovi najmanje 44x44px, dovoljan razmak između meta, hover efekti imaju alternativu na touch uređajima (bez sadržaja skrivenog iza hover-a).
- Mobilni meni preko celog ekrana, sticky CTA i spisak widget ne smeju da zaklone sadržaj ni formu, poštuj safe-area (notch) i tastaturu pri popunjavanju forme.
- Tabele i filteri na mobilnom prelaze u kompaktne oblike (drawer sa filterima, horizontalni chips). Prikaz mreže se prilagođava: 1 kolona (mobilni), 2 (tablet), 3 do 4 (desktop).

PRODAJNI ASPEKT I CTA

- Konkretni CTA tekstovi: "Dodaj na moj spisak", "Pitajte za cenu i dostupnost", "Pozovite nas", "Javite se na Viber", "Pošalji spisak". Bez generičkog "Saznaj više".
- Sezonska relevantnost ("Sada je idealno vreme za sadnju…"), oznake "Najtraženije", "Novo". Elementi poverenja: porodična tradicija, garancija zdravih sadnica, stručni saveti, utisci kupaca.
- Svaka stranica se završava jasnim CTA blokom, a interno linkovanje povezuje kategorije, sadnice, kalendar i spisak.

SEO I PERFORMANSE (OBAVEZNO)

- Jedan h1 po stranici, logična h2/h3 hijerarhija, semantički HTML.
- Jedinstveni title i meta description za svaku stranicu i svaku sadnicu, ključne reči na srpskom (rasadnik, sadnice, voćne sadnice, ukrasno bilje, četinari, ruže, lavanda, kupovina sadnica, uz lokaciju kao placeholder).
- Canonical, Open Graph i Twitter tagovi, favicon, theme-color.
- JSON-LD: LocalBusiness (Nursery/Store), BreadcrumbList, FAQPage, Product na stranicama sadnica.
- public/sitemap.xml (generisan iz routes.ts) i public/robots.txt.
- Slike: WebP/AVIF, eksplicitni width/height, loading="lazy" ispod preloma, hero sa fetchpriority="high", opisni alt tekstovi na srpskom.
- Code-splitting po rutama (React.lazy + Suspense), minimalan broj biblioteka.
- Cilj: Lighthouse 95+ u svim kategorijama, odličan Core Web Vitals (LCP, CLS, INP).
- Pristupačnost: kontrast, vidljiv focus, tastatura, aria atributi, skip-to-content link.

SLIKE

- Koristi kvalitetne Unsplash/placeholder fotografije ujednačenog toplog tona (rasadnik, sadnice, četinari, ruže, lavanda, voće, ruke u zemlji). Svi putevi i alt tekstovi u jednom fajlu (src/data/images.ts) da ih lako zamenim svojim fotografijama.

REDOSLED RADA

1. Arhitektura, rutiranje (routes.ts), dizajn sistem, site config, data fajlovi, tipovi.
2. Zajedničke komponente (header, footer, dugmad, kartice, reveal wrapper, SEO komponenta, sticky CTA, spisak kontekst/hook).
3. Stranice redom: Glavna, Ponuda + 5 kategorija + stranica sadnice, Sadni kalendar, Moj spisak, O nama, Kontakt, 404.
4. SEO (JSON-LD, sitemap, robots), performanse, pristupačnost i finalna provera responzivnosti.

Pre nego što završiš, proveri: da li sajt izgleda autorski i premium, da li je sav tekst na srpskoj latinici sa ispravnim dijakriticima, da li radi bez greške na 320px i 1920px, da li funkcije "Moj spisak", "Pronađi svoju sadnicu" i "Sadni kalendar" rade, da li svaka stranica ima jasan CTA i da li je kod spreman za prerender.

This project was built with [Lovable](https://lovable.dev).

## Build with Lovable

Continue developing this project in the [Lovable editor](https://lovable.dev/projects/bca8ea81-fd4e-42bb-af72-e7e2b3ab74dd).

- **Ship faster**: describe what you want to build and Lovable handles the code.
- **Stay in sync**: every change made in Lovable is committed straight to this repository.
- **Full ownership**: this code is yours. Push to `main` on GitHub and your changes sync back into Lovable, ready for your next prompt.

## Development

Prefer working locally? You need Node.js and npm — [install with nvm](https://github.com/nvm-sh/nvm#installing-and-updating).

```sh
git clone <this-repository-url>
cd <repository-name>
npm i
npm run dev
```
