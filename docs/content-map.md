# Mapa sadržaja i ključnih reči — Rasadnik AgrokomByBotaniQ

Stanje: 2. 12. 2026. Brojevi sadnica su iz baze na taj dan.

**Šta ovde nije urađeno:** nisu izmereni obimi pretrage ni pozicije (nema pristupa Search Console-u ni alatu za ključne reči), a spisak konkurenata nije sastavljen — automatska pretraga je bila blokirana. Prioriteti ispod su zato postavljeni po ponudi i nameri upita, ne po brojkama. Prvi korak posle povezivanja Search Console-a: zameniti procene stvarnim upitima (odeljak 6).

## 1. Jedna stranica — jedna namera

| Stranica | Glavni upit | Sporedni upiti | Vrsta namere |
|---|---|---|---|
| `/` | sadnice online, rasadnik online prodaja | kupi sadnice online, rasadnik Srbija, sadnice pouzećem | brend + kupovina |
| `/sadnice` | sadnice — sve kategorije | cenovnik sadnica, vrste sadnica | pregled |
| `/svi-artikli` | (pomoćna: pretraga po nazivu sorte) | — | navigacija |
| `/akcija` | sadnice na akciji, sadnice popust | jeftine sadnice | kupovina |
| `/sadnice/sadnice-voca` | sadnice voća, voćne sadnice | voćne sadnice cena, kupovina voćnih sadnica | kupovina |
| `/sadnice/sadnice-<vrsta>` | sadnice jabuke / kruške / šljive / trešnje / višnje / kajsije / breskve / oraha / lešnika / dunje | „<vrsta> sadnice cena”, „sorte <vrste>” | kupovina |
| `/sadnice/sadnice-vinove-loze` | sadnice vinove loze, lozni kalemovi | kalemovi vinove loze cena, loza za pergolu | kupovina |
| `/sadnice/vinske-sorte` | vinske sorte loze kalemovi | vranac, prokupac, tamjanika kalem | kupovina |
| `/sadnice/sadnice-jagodicastog-voca` (+ maline, kupine, jagode) | sadnice maline / kupine / jagode | živići jagode, bestrna kupina sadnice | kupovina |
| `/sadnice/sadnice-bobicastog-voca` | sadnice borovnice, ribizle, aronije | josta, ogrozd, godži sadnice | kupovina |
| `/sadnice/ruze` (+ stablašice) | sadnice ruža, ruže stablašice | ruža stablašica cena | kupovina |
| `/sadnice/sadnice-starih-sorti-voca` (+ podkategorije) | stare sorte voća sadnice | stare sorte jabuke / šljive / kruške, autohtone sorte | kupovina |
| `/sadnice/sadnice-stubastog-voca` | stubasto voće sadnice | stubasta jabuka, voće za malu baštu | kupovina |
| `/sadnice/sadnice-mini-patuljastog-voca` | patuljasto voće sadnice | mini voćke za saksiju | kupovina |
| `/sadnice/sadnice-tropskog-voca` | sadnice tropskog voća | sadnice limuna, smokve, kivija, nara, kaki jabuke | kupovina |
| `/sadnice/sadnice-ukrasnog-drveca` (+ šiblje, bilje, zimzeleno) | ukrasno drveće sadnice | japanska trešnja, breza, lipa, javor, lavanda sadnice | kupovina |
| `/sadnice/<kategorija>/<sorta>` | „<sorta> sadnica”, „<sorta> cena” | latinski naziv | kupovina |
| `/saveti/kada-saditi-voce` | kada saditi voćke | sadnja voća jesen ili proleće | informativna |
| `/saveti/kako-posaditi-vocku` | kako posaditi voćku | dubina sadnje, mesto kalemljenja | informativna |
| `/saveti/razmak-sadnje-voca` | razmak sadnje voća | koliko sadnica po aru | informativna |
| `/saveti/oprasivanje-voca` | oprašivanje voćaka | koje sorte zajedno, samooplodne sorte | informativna |
| `/saveti/kako-izabrati-sadnicu` | kako izabrati sadnicu | kvalitetna sadnica, podloga | informativna |
| `/saveti/vinova-loza-sadnja-i-nega` | sadnja vinove loze | kada saditi lozu, nega u prvoj godini | informativna |
| `/informacije-o-dostavi` | dostava sadnica Srbija, sadnice pouzećem | koliko košta dostava sadnica | transakciona |
| `/o-nama` | rasadnik Velika Drenova, rasadnik Trstenik | AgrokomByBotaniQ, rasadnik BotaniQ | brend / lokalna |
| `/kontakt` | AgrokomByBotaniQ kontakt, telefon | rasadnik Trstenik adresa, radno vreme | lokalna |

**Kanibalizacija — rešeno u kodu:** `/vrste/*` (11 stranica) ciljale su iste upite kao kategorije → 301 na kategorije, a njihov tekst je prenet. `/sadnice` je sada pregled kategorija, `/svi-artikli` spisak sa pretragom; naslovi se više ne preklapaju.

**Kanibalizacija — ostaje (traži odluku):** ista sadnica u „Sadnice <vrste>” i „Stare sorte <vrste>” (spisak: `docs/seo-duplikati.md`); `/akcija` prikazuje 232 od 284 sadnice, pa je skoro kopija celog spiska.

## 2. Stubovi i klasteri

Svaki stub ima jednu glavnu stranicu (kategoriju) kojoj vode saveti, a saveti vode nazad ka kategorijama i sortama. ✅ = objavljeno, 📝 = nacrt u `docs/drafts/`, ○ = predlog.

### A. Sadnja voća → `/sadnice/sadnice-voca`
- ✅ Kada saditi voćke · ✅ Kako posaditi voćku · ✅ Razmak sadnje · ✅ Oprašivanje · ✅ Kako izabrati sadnicu
- 📝 Šta uraditi sa sadnicama kada stignu kurirom (`01`)
- 📝 Sadnica golog korena ili u saksiji (`02`)
- ○ Orezivanje mlade voćke posle sadnje · ○ Zimska rezidba voćaka · ○ Zaštita mladih sadnica od zečeva i mraza
- ○ Po vrsti: „Sorte jabuke po vremenu zrenja”, „Šljiva za rakiju: koje sorte”, „Koja trešnja oprašuje koju” (tabela — obavezno proverava vlasnik)

### B. Vinova loza → `/sadnice/sadnice-vinove-loze`
- ✅ Vinova loza: sadnja i prva godina nege
- 📝 Stone i vinske sorte: u čemu je razlika (`03`)
- 📝 Velika Drenova i lozni kalemovi (`04`) — lokalna priča, ujedno i materijal za medije
- ○ Loza za pergolu u dvorištu · ○ Otporne („neprskane”) sorte loze: šta to znači · ○ Rezidba loze u drugoj i trećoj godini

### C. Stare sorte voća → `/sadnice/sadnice-starih-sorti-voca`
- 📝 Stare sorte voća u ponudi (`05`)
- ○ Stare sorte jabuke: budimka, kolačara, kožara, šumatovka, petrovača (opisi već postoje u bazi)
- ○ Stare sorte šljive: požegača, ranka, crnošljiva · ○ Oskoruša, brekinja, mušmula, dren: zaboravljeno voće

### D. Jagodičasto i bobičasto voće → `/sadnice/sadnice-jagodicastog-voca`, `/sadnice/sadnice-bobicastog-voca`
- 📝 Kako posaditi malinu (`06`)
- ○ Jednorodne i dvorodne sorte maline · ○ Borovnica: zemljište i sadnja · ○ Kupina bez trnja u dvorištu · ○ Živići jagode: kada i kako saditi

### E. Ruže i ukrasno bilje → `/sadnice/ruze`, `/sadnice/sadnice-ukrasnog-drveca`
- 📝 Ruža stablašica: šta je i kako se sadi (`07`)
- ○ Drvo za hlad u dvorištu: lipa, javor, breza · ○ Japanska trešnja u dvorištu · ○ Živa ograda: fotinija, ligustrum, lovor višnja

### F. Malo dvorište i saksije → `/sadnice/sadnice-stubastog-voca`, `/sadnice/sadnice-mini-patuljastog-voca`, `/sadnice/sadnice-tropskog-voca`
- 📝 Stubasto i patuljasto voće za malo dvorište (`08`)
- ○ Limun u saksiji: zimovanje · ○ Smokva, kaki i kivi u Srbiji: gde uspevaju

### G. Uređenje dvorišta → nova stranica (predlog, ne postoji)
- 📝 Uređenje dvorišta: šta radimo i kako do ponude (`09`) — predlog teksta za stranicu `/uredjenje-dvorista`
- Sada usluga postoji samo kao blok u footeru koji vodi na `/kontakt`, pa za „uređenje dvorišta” nema stranice koja može da se rangira. Stranica traži podatke od vlasnika: područje rada, fotografije urađenih dvorišta, okvir cena.

### H. Kupovina (transakcioni upiti) → `/informacije-o-dostavi`
- ✅ Česta pitanja o dostavi, pouzeću, minimalnoj porudžbini, reklamacijama, veleprodaji
- ○ Veleprodaja sadnica i proizvodnja po dogovoru — posebna stranica kad vlasnik da uslove (minimalne količine, kome se obratiti)

## 3. Pitanja po vrsti stranice (dugi i razgovorni upiti)

Odgovor ide u prvu rečenicu ispod pitanja; sve brojke potvrđuje vlasnik.

**Početna / dostava:** gde kupiti sadnice online u Srbiji · da li šaljete sadnice pouzećem · koliko košta dostava sadnica · za koliko dana stižu sadnice · kolika je minimalna porudžbina · šta ako sadnica stigne oštećena · da li prodajete na veliko · mogu li da dođem po sadnice u rasadnik · radite li vikendom.

**Kategorija (po vrsti):** koliko košta sadnica <vrste> · koje sorte <vrste> imate · koliko godina posle sadnje <vrsta> rađa · da li <vrsta> rađa sama · koliki razmak ostaviti · kada se sadi <vrsta> · koja sorta je za rakiju / za jelo / za čuvanje.

**Proizvod (sorta):** kada sazreva <sorta> · da li je <sorta> samooplodna · na kojoj je podlozi · koliko je visoka sadnica · golog korena ili u saksiji.

**Saveti:** koje sorte jabuke zajedno oprašuju · kada saditi vinovu lozu · kako posaditi malinu · do kada se sade voćke u jesen · koliko duboko se sadi voćka · stare sorte šljive u Srbiji · šta saditi u malom dvorištu.

**Lokalno:** rasadnik Trstenik · rasadnik Velika Drenova · lozni kalemovi Velika Drenova · sadnice Kruševac / Kraljevo / Vrnjačka Banja (samo kroz Google profil i stranicu Kontakt — bez posebnih stranica po gradovima).

## 4. Sezonski kalendar

| Period | Tema na početnoj (automatski, `src/config/season.ts`) | Sadržaj za objavu | Kada pripremiti |
|---|---|---|---|
| 20. 10 – 15. 12. | „Sezona jesenje sadnje je u toku” | kada saditi, kako posaditi, sadnice golog korena, šta sa sadnicama kad stignu | septembar |
| 16. 12 – 19. 2. | „Online prodavnica sadnica” | zimska rezidba, planiranje voćnjaka, razmak sadnje, izbor sorti, rezervacija za proleće | novembar |
| 20. 2 – 30. 4. | „Sezona prolećne sadnje je u toku” | prolećna sadnja (breskva, kajsija, loza, agrumi), malina, jagoda, ruže | januar |
| 1. 5 – 19. 10. | „Online prodavnica sadnica” | nega u prvoj godini, zalivanje, sadnice u saksiji, najava jesenje ponude i stare sorte | tokom leta |

Datumi perioda su uzeti iz postojećeg saveta „Kada saditi voćke” i menjaju se na jednom mestu (`SEASONS`). Vlasnik treba da potvrdi da odgovaraju stvarnom slanju sadnica.

## 5. Redosled rada na sadržaju

1. Vlasnik pregleda 9 nacrta i tekstove kategorija u `docs/drafts/` → objava odobrenih.
2. Opisi za 14 sadnica bez opisa i razdvajanje duplikata (`docs/seo-duplikati.md`).
3. Opisi kategorija u adminu (55 od 55 je prazno) — kratko, 1–2 rečenice, prikazuju se u zaglavlju kategorije.
4. Stranica „Uređenje dvorišta” i stranica „Veleprodaja”.
5. Po dva nova saveta mesečno prema kalendaru.

## 6. Kad stignu podaci iz Search Console-a

- Upiti sa prikazima, a pozicijom 8–20: dopuniti stranicu koja se već prikazuje (ne praviti novu).
- Upiti za koje se prikazuje pogrešna stranica: znak kanibalizacije → uskladiti naslove i interne linkove.
- Upiti sa pitanjem („kada”, „kako”, „koliko”) bez odgovarajućeg saveta → nova tema u odgovarajućem klasteru.
