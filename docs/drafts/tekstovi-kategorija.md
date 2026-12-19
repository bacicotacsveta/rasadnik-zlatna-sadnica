# Tekstovi kategorija — nacrti za pregled

Na stranicama kategorija je **već objavljeno** (iz podataka, bez agronomskih tvrdnji): broj sadnica, najniža cena, spisak podkategorija ili sorti, kako se poručuje, dostava, pouzeće, minimalna porudžbina. Na 12 kategorija po vrsti stoji i tekst koji je ranije bio na stranicama `/vrste/…` (uvod, „Šta treba znati pre sadnje”, dva pitanja) — taj tekst je već bio javan, samo je premešten; vlasnik treba i njega da pročita (fajl `src/data/category-content.ts`).

Ispod su **novi** uvodi i pitanja za glavne kategorije koje nemaju nikakav tekst o samim biljkama. Objavljuju se tek kad vlasnik potvrdi oznake `[PROVERITI]`. Posle potvrde se upisuju u `src/data/category-content.ts` pod slug kategorije (`lead`, `tips`, `faq`).

Brojevi sadnica i cene se ne pišu u tekst — stranica ih sama ispisuje iz baze.

---

## `sadnice-voca` — Sadnice voća

**Uvod:** Sadnice jabuke, kruške, šljive, dunje, trešnje, višnje, kajsije, breskve, nektarine, oraha, lešnika i badema na jednom mestu. Svaka vrsta ima svoju podkategoriju sa sortama, cenama i stanjem. Ako podižete voćnjak ili vam treba veća količina jedne sorte, pozovite nas zbog veleprodajne cene i proizvodnje po dogovoru.

**Pre sadnje:**
- voćke golog korena sade se u mirovanju, u jesen ili rano proleće *(sa sajta)*
- većina sorti jabuke, kruške i trešnje traži oprašivača *(sa sajta)*
- [PROVERITI: na kojim podlogama su sadnice i da li to piše na deklaraciji]

**Pitanja:**
- *Koje voće je najlakše za početnika?* [PROVERITI: preporuka rasadnika]
- *Da li sadnice imaju deklaraciju?* [PROVERITI: tačna formulacija — vidi pitanje o „sertifikovanim/deklarisanim” sadnicama u izveštaju]
- *Mogu li da rezervišem sadnice za sledeću sezonu?* Na sajtu piše da je moguća rezervacija po promotivnim cenama. [DOPUNITI: kako — telefonom, uz avans ili bez]

## `sadnice-jagodicastog-voca` — Sadnice jagodičastog voća

**Uvod:** Malina, kupina i jagoda daju rod brzo i na malom prostoru, pa su čest izbor i za dvorište i za manji zasad. [PROVERITI: „brzo” — za malinu na sajtu već piše da posle jesenje sadnje rađa sledećeg leta.]

**Pitanja:**
- *Šta su živići jagode?* [DOPUNITI: jedna rečenica; u ponudi je pakovanje od 50 komada]
- *Koja je razlika između jagodičastog i bobičastog voća na sajtu?* Jagodičasto: jagoda, malina, kupina. Bobičasto: ribizla, ogrozd, josta, borovnica, aronija, brusnica, godži, dren, šipurak. *(prema rasporedu u katalogu)*

## `sadnice-bobicastog-voca` — Sadnice bobičastog voća

**Uvod:** Ribizla (crvena, crna, bela), ogrozd, josta, borovnica, aronija, brusnica, godži, pitomi dren i šipurak.

**Pre sadnje:**
- [PROVERITI: borovnica traži kiselo zemljište — tvrdnja je ranije stajala na sajtu, potvrditi i dodati praktičan savet]
- [PROVERITI: razmak sadnje za ribizlu i aroniju]

**Pitanja:**
- *Da li borovnica može u saksiju?* [PROVERITI]
- *Šta je josta?* [PROVERITI: križanac crne ribizle i ogrozda]

## `ruze` — Ruže

**Uvod:** Trenutno su u ponudi ruže stablašice. Podkategorije „Male ruže”, „Mini ruže” i „Ostalo iz porodice ruža” su prazne. [DOPUNITI: da li i kada stižu; ako ne, bolje ih sakriti iz menija.]

**Pitanja:** vidi nacrt `07-ruza-stablasica.md`.

## `sadnice-starih-sorti-voca` — Sadnice starih sorti voća

**Uvod i pitanja:** vidi nacrt `05-stare-sorte-voca.md` (prva dva pasusa mogu na stranicu kategorije).

## `sadnice-tropskog-voca` — Sadnice tropskog voća

**Uvod:** Kaki (japanska jabuka), smokva, nar, kivi, limun, pomorandža, pistać i palma lepeza. [PROVERITI: naziv kategorije — većina ovih vrsta je suptropska/južno voće, a neke prezimljavaju napolju i u Srbiji.]

**Pre sadnje:**
- [PROVERITI za svaku vrstu: može li da zimuje napolju u centralnoj Srbiji ili se gaji u saksiji i unosi]
- „Sibirski limun” [PROVERITI: da li je reč o poncirusu (trolisni limun) i da li su plodovi jestivi — kupci to redovno pitaju]

**Pitanja:**
- *Da li smokva može da prezimi u Srbiji?* [PROVERITI]
- *Kada kaki počinje da rađa?* [PROVERITI]
- *Treba li kiviju muška i ženska biljka?* [PROVERITI: u ponudi je „Hayward 2+1” — objasniti šta znači 2+1]

## `sadnice-ukrasnog-drveca` — Sadnice ukrasnog drveća

**Uvod:** Drveće za hlad, drvored i ukras: lipa, breza, javor, jasen, jablan, hrast, likvidambar, ginko, japanska ukrasna trešnja, albicija, judino drvo, indijski jorgovan i druge vrste.

**Pre sadnje:**
- visina sadnice piše u nazivu ili opisu tamo gde je poznata (npr. „Bela breza 200 cm”, „300 cm”)
- [PROVERITI: kako se šalju sadnice više od 2 m i da li je za njih dostava skuplja]
- [PROVERITI: koliko prostora treba ostaviti od kuće i ograde za lipu, jablan, hrast]

**Pitanja:**
- *Koje drvo brzo raste i pravi hlad?* [PROVERITI: preporuka iz ponude]
- *Šaljete li visoke sadnice kurirom?* [DOPUNITI]

## `sadnice-stubastog-voca` i `sadnice-mini-patuljastog-voca`

**Uvod i pitanja:** vidi nacrt `08-voce-za-malo-dvoriste.md`.
