# Nacrti tekstova — čekaju pregled vlasnika

**Ništa iz ovog foldera nije objavljeno na sajtu.** Tekstovi sadrže agronomske savete i tvrdnje o rasadniku koje mora da potvrdi neko iz rasadnika pre objave.

## Kako se čita nacrt

- `[PROVERITI: …]` — tvrdnja ili brojka koju treba potvrditi ili ispraviti. Tekst se ne objavljuje dok ijedna takva oznaka stoji u njemu.
- `[DOPUNITI: …]` — podatak koji zna samo rasadnik (npr. kako tačno pakujete sadnice).
- Sve ostalo je napisano oprezno, iz opšteg voćarskog znanja i iz podataka koji već stoje na sajtu. I to slobodno ispravite.

## Kako se objavljuje

Savet se dodaje u `src/data/saveti.ts` (isti oblik kao postojećih šest): `slug`, `title`, `short`, `published`, `updated`, `categories`, `description`, `intro`, `sections`, `faq`. Sitemap, `llms.txt`, linkovi sa kategorija i stranica „Saveti” ga preuzimaju sami pri sledećem buildu.

## Spisak

| # | Fajl | Predložena adresa | Stub (vidi `docs/content-map.md`) |
|---|---|---|---|
| 01 | `01-sadnice-stigle-kurirom.md` | `/saveti/sta-uraditi-kad-sadnice-stignu` | Sadnja voća |
| 02 | `02-goli-koren-ili-saksija.md` | `/saveti/sadnice-golog-korena-ili-u-saksiji` | Sadnja voća |
| 03 | `03-stone-i-vinske-sorte.md` | `/saveti/stone-i-vinske-sorte-vinove-loze` | Vinova loza |
| 04 | `04-velika-drenova-lozni-kalemovi.md` | `/saveti/velika-drenova-lozni-kalemovi` | Vinova loza / lokalno |
| 05 | `05-stare-sorte-voca.md` | `/saveti/stare-sorte-voca` | Stare sorte |
| 06 | `06-kako-posaditi-malinu.md` | `/saveti/kako-posaditi-malinu` | Jagodičasto voće |
| 07 | `07-ruza-stablasica.md` | `/saveti/ruza-stablasica-sadnja` | Ruže |
| 08 | `08-voce-za-malo-dvoriste.md` | `/saveti/voce-za-malo-dvoriste` | Malo dvorište |
| 09 | `09-uredjenje-dvorista.md` | `/uredjenje-dvorista` (nova stranica, ne savet) | Uređenje dvorišta |
| — | `tekstovi-kategorija.md` | uvodi i pitanja za 8 glavnih kategorija | sve |

Napomena o pravopisu: na sajtu trenutno piše „stone sorte” (kategorija „Stone sorte”). Pravopisno je „stolne”/„stone” pitanje koje je otvoreno u `docs/seo-geo-report.md`; nacrti koriste oblik sa sajta dok vlasnik ne odluči.
