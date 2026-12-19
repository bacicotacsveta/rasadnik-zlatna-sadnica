# Uređenje dvorišta — predlog nove stranice

**Predložena adresa:** `/uredjenje-dvorista` (stranica, ne savet) · u glavnu navigaciju ili footer
**Meta opis (predlog):** Uređenje dvorišta i objekata: idejno rešenje, sadnja, travnjaci, žive ograde, ozelenjavanje poslovnih objekata i održavanje. Zatražite ponudu.

**Zašto stranica:** usluga sada postoji samo kao blok u footeru koji vodi na Kontakt. Za upit „uređenje dvorišta” sajt nema stranicu koja može da se prikaže u pretrazi, niti AI asistent ima šta da navede.

**Šta ne znam, a bez čega stranica ne treba da izađe:** gde radite (koji gradovi), ko izvodi radove, primeri urađenih dvorišta, okvir cena. Sve ispod u uglastim zagradama popunjava vlasnik.

## Kratak odgovor (uvod)

Pored sadnica, Rasadnik AgrokomByBotaniQ nudi usluge uređivanja dvorišta i objekata — od idejnog rešenja i sadnje do održavanja zelenih površina — i materijale i opremu za uređenje. *(Ovo već piše na sajtu.)* Cena zavisi od površine i obima radova, pa se ponuda pravi na upit.

## Usluge *(spisak je sa sajta)*

- projektovanje i uređenje vrtova
- sadnja
- postavljanje travnjaka
- žive ograde
- ozelenjavanje poslovnih objekata
- redovno održavanje

[DOPUNITI uz svaku: šta tačno obuhvata, jedna rečenica.]

## Materijali i oprema *(spisak je sa sajta)*

Supstrati, đubriva, malč i ukrasni kamen, saksije i žardinjere, folije, potpore, sistemi za navodnjavanje i alat.

[DOPUNITI: da li se prodaju i zasebno, da li se šalju kurirom ili samo uz uslugu, i zašto ih nema u online prodavnici.]

## Gde radimo

[DOPUNITI: Trstenik, Kruševac, Vrnjačka Banja, Kraljevo…? Navesti samo mesta u koja zaista izlazite.]

## Kako do ponude

1. Pozovite 069/8-100-200 ili pišite na agrokom@agrokomonline.com.
2. Pošaljite fotografiju prostora i okvirne mere. *(Na sajtu već piše da je savet besplatan i da se može poslati fotografija i mere.)*
3. [DOPUNITI: izlazak na teren — da li se naplaćuje, rok za ponudu.]

## Primeri radova

[DOPUNITI: 3–6 fotografija „pre i posle” sa mestom i kratkim opisom. Bez stvarnih primera ovaj odeljak izostaviti — ne koristiti kupljene fotografije.]

## Česta pitanja

**Koliko košta uređenje dvorišta?** [DOPUNITI: bar okvir ili od čega zavisi.]
**Da li radite i održavanje posle uređenja?** Da, redovno održavanje je među uslugama. [DOPUNITI: učestalost, ugovor.]
**Kada je najbolje vreme za uređenje?** [DOPUNITI.]

## Tehnička napomena

Kad stranica bude odobrena: ruta `src/routes/uredjenje-dvorista.tsx`, šema `Service` sa `provider` → `#organization` i `areaServed` iz odeljka „Gde radimo”, dodati u `STATIC_PAGES` (`scripts/prerender.mjs`) i u footer umesto linka na Kontakt.
