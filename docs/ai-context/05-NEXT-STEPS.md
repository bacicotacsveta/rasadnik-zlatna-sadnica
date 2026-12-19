# Sledeći koraci

## Čeka se vlasnik
- **Pravne stranice:** `/uslovi-koriscenja`, `/politika-privatnosti`, `/politika-kolacica` (zajednički izgled `src/components/site/Legal.tsx`), obaveštenje o kolačićima (`CookieBanner.tsx`, izbor u `src/lib/consent.ts`, ključ `nale-kolacici-v1`), Google mapa na Kontaktu se učitava tek uz izbor „Prihvatam sve", na plaćanju obavezna kućica za prihvatanje uslova. **Odluka vlasnika:** prodaje kao fizičko lice (firma nije otvorena), bez online plaćanja — zato su iz Uslova IZBAČENI odustanak 14 dana, rokovi za reklamacije, vansudsko rešavanje sporova, PIB/matični broj/PDV; ostao je kratak odeljak „Ako nešto nije u redu" (poziv telefonom). Vlasnik je upozoren da zakon o zaštiti potrošača gleda da li se neko bavi prodajom, a ne da li ima firmu, i da plaćanje pouzećem ne ukida ta pravila — odluka je njegova; tekstove nije pregledao advokat. U `src/config/legal.ts` opciono: ime i prezime prodavca i email. **Kontakt forma je uklonjena**; stranica Kontakt sada ističe broj telefona.
- **Nova ponuda (6 kategorija, 2 podkategorije, 87 sadnica):** vlasnik treba da nalepi i pokrene ceo `supabase/katalog.sql` u Supabase SQL editoru (bezbedno za ponavljanje; ne dira postojeće sadnice). Dodaje kolone `categories.parent_id` i `sort_order`, preimenuje stare kategorije (menjaju se i adrese), upisuje sadnice sa cenama i kratkim opisima; slike dodaje vlasnik u adminu. Kod za podkategorije (`src/lib/catalog.ts`, stranica kategorije, admin) radi i pre i posle SQL-a; grupisani prikaz podkategorija NIJE viđen sa pravim podacima jer SQL još nije pokrenut. Nazivi sadnica i kategorija su na izričit zahtev vlasnika upisani TAČNO kako ih je napisao (bez š/č/ž gde ih nije kucao, npr. „Sljiva", „VIsnja", „Kaberna", „Subaste ruze", „Listopadno Drvece") — ne ispravljati ih samoinicijativno.
- Ime je promenjeno u „Rasadnik Nale Commerc" svuda u kodu (prezime porodice ostaje Nastić u priči/istorijatu); zip je sada 37245 (Velika Drenova). Dostava se više NE naplaćuje preko sajta (cena nije fiksna — dogovara se telefonom); Viber/WhatsApp/SMS linkovi su uklonjeni, ostaje samo poziv. U adminu se slika sadnice može dodati i nalepljenim URL-om. Provereno tipovima + testom, bez builda.
- **OBAVEZNO u Supabase SQL editoru ponovo pokrenuti funkciju `create_order` iz `supabase/schema.sql`** (v_shipping je sada 0) — dok se to ne uradi, baza i dalje dodaje 600 RSD dostave!
- **OBAVEZNO ponovo nalepiti Edge funkciju** `send-order-email/index.ts` (novo ime u mejlovima + dostava bez cene) i u Brevu promeniti From name u „Rasadnik Nale Commerc".
0. Pogledati nov dizajn lokalno, objaviti (`netlify deploy --prod`). Javiti šta u dizajnu treba doterati.
1. Javiti da li stižu mejlovi kupcu i da li idu u spam → potvrda Faze 10.
2. Pokrenuti SQL za `orders_rate_limit` (u `docs/DEPLOY-NETLIFY.md` i `supabase/schema.sql` 8b).
3. Otvoriti `poetic-lamington-70b64a.netlify.app`, proći ceo tok i javiti rezultat; kad bude spreman, kliknuti „Make public".

## Stanje postavljanja na Netlify
- **Sajt je objavljen** na `https://poetic-lamington-70b64a.netlify.app` komandom `netlify deploy --prod` (nalog `rasadniknakic@gmail.com`, folder povezan preko `netlify link --id`; `--site <ime>` pada sa „Failed retrieving site data", traži ID). Build je spakovao funkciju `server/server.mjs`.
- Sajt je i dalje „Private": spolja sve adrese vraćaju 401, pa stranice, zaglavlja i CSP na pravoj adresi NISU provereni. Vlasnik ga vidi dok je prijavljen na Netlify.
- Svaka sledeća izmena: `netlify deploy --prod` u folderu projekta (nema Git repozitorijuma ni automatskog objavljivanja).
- `npm run build` bez `NITRO_PRESET=netlify` pravi Cloudflare izlaz u `.output/` — beskoristan za Netlify. Ručno prevlačenje foldera ne šalje funkciju.

## Posle postavljanja na Netlify
- Proveriti u browseru da CSP ništa ne blokira (konzola): slike iz Supabase Storage-a, Realtime (WebSocket), mapa na `/kontakt`, admin upload.
- Suziti CORS u Edge funkciji sa `*` na adresu sajta; upisati Site URL u Supabase Auth.
- Kanonske adrese i `og:url` su relativne putanje — kad se zna adresa sajta, uvesti punu adresu (i sitemap).

Gotovo sa strane vlasnika: admin korisnik, SQL za kolone kategorija, rotiran secret ključ, probe svih faza 1–9. Plaćanje je samo pouzećem.

## U toku: Faza 10 — mejlovi preko Brevo-a (funkcija postavljena i radi; Brevo još odbija ključ)
- Stanje posle prve probe vlasnika (porudžbina #1003): funkcija se poziva sa sajta, čita porudžbinu iz baze i zove Brevo → potvrđeno da rade „Verify JWT" isključen, `SUPABASE_SERVICE_ROLE_KEY` i upit. Brevo vraća `401 Key not found` → tajna `BREVO_API_KEY` nije važeći API ključ (verovatno SMTP ključ `xsmtpsib-` umesto `xkeysib-`, ili razmak/navodnici). Vlasnik treba da napravi nov API ključ i ponovo upiše tajnu; kod se ne menja.
- Druga proba (porudžbina #1004): ključ je sada ispravan, ali Brevo vraća `401 unrecognised IP address` → vlasnik treba da isključi blokiranje nepoznatih IP adresa u Brevu (https://app.brevo.com/security/authorised_ips). Dodavanje jedne adrese ne pomaže, jer Supabase funkcije menjaju IP.
- Treća proba (porudžbina #1005): posle isključivanja blokade IP adresa u Brevu **obaveštenje vlasniku je stiglo** (vlasnik poslao sliku mejla). Nije potvrđeno da stižu potvrda kupcu i mejlovi o statusu/otkazivanju, ni da li idu u spam.
- Na zahtev vlasnika mejlovi su **redizajnirani** (zaglavlje sa sloganom, oznaka statusa u boji, tok porudžbine u 3 koraka, kartica sa brojem i iznosom, istaknuto „Ukupno", dugme „Pozovi kupca" u mejlu vlasniku). Mejl za otkazanu/vraćenu porudžbinu više ne prikazuje dostavu i plaćanje. Novi izgled NIJE viđen u mejl klijentu — provereni su samo tipovi. Vlasnik mora ponovo da nalepi fajl u Supabase i klikne Deploy.
- Ako vlasnik javi grešku: prvo logovi funkcije (Supabase → Edge Functions → `send-order-email` → Logs) i konzola browsera („Mejl nije poslat: …").
- Stvari koje nisam mogao da proverim:
  - da li je `SUPABASE_SERVICE_ROLE_KEY` dostupan funkciji na projektu sa novim ključevima (`sb_secret_…`);
  - da li je „Verify JWT" zaista isključen (inače svi pozivi sa sajta dobijaju 401);
  - da li Brevo blokira pozive sa nepoznatih IP adresa (Security → Authorized IPs) — Supabase funkcije nemaju stalnu IP adresu;
  - kako Brevo tretira Gmail pošiljaoca (moguće prepisivanje adrese pošiljaoca na Brevo domen) i isporuku (spam);
  - tačni nazivi opcija u Brevo i Supabase panelu, i dnevno ograničenje besplatnog naloga.
- Za provajdera zna samo `sendEmail` u `supabase/functions/send-order-email/index.ts`. Posle svake izmene tog fajla vlasnik mora ponovo da ga nalepi i postavi.
- Kad mejlovi prorade, na stranici `/hvala` dodati rečenicu da je potvrda poslata na mejl.

## Posle toga: Faza 11 — Završno testiranje
- Ceo tok: sadnica u adminu → katalog → stranica sadnice → korpa → checkout → porudžbina u adminu → promena statusa → mejl.
- Telefon (responzivnost), prazna stanja, greške.
- Otvoreno: kontakt forma samo simulira slanje; `robots.txt` ne zabranjuje `/admin` (stranice imaju `noindex`); 2 stare lint greške u `Blocks.tsx`; `README.md` i tekstovi „O nama" nisu pregledani posle prelaska na prodavnicu.

## Paziti
- Terminal: prva komanda posle pokretanja `npm run dev` u pozadini ode u taj terminal i prekine server (ne izvrši se). Za male izmene proveriti tipove alatom za greške (bez terminala) — tako server ostaje živ. Za veće provere: prvo kratka komanda (`echo ok`) koja „potroši" prekid, pa provere, pa na kraju `npm run dev`. Znak `!` u zsh komandi izaziva „event not found"; za `grep` nad HTML-om koristiti `-a`.
- Edge funkcija je Deno kod: editor za nju prijavljuje „Cannot find name 'Deno'" i grešku za `npm:` uvoz — to je očekivano, nije deo `tsconfig.json`.
- Nova ruta: `routeTree.gen.ts` se regeneriše tek kad radi Vite; `tsc` pre toga prijavljuje grešku za novu putanju.
- `exactOptionalPropertyTypes` je uključen: opcioni prop ne prima `undefined` eksplicitno.
- Admin izmene tipa `update().eq().select("id").single()`: bez `.select().single()` RLS odbijanje prolazi tiho (0 redova, bez greške).
- U browseru ne koristiti API-je koji traže https (`crypto.randomUUID`, clipboard…) — vlasnik otvara sajt i preko mrežne http adrese.
- Lovable blok u `AGENTS.md` ostaviti netaknut; ne praviti `supabase/migrations/`.
- Kad se doda nova `VITE_` varijabla, upisati je u `src/vite-env.d.ts` i `.env.example`.
