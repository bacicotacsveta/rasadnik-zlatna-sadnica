# Duplikati i tanak sadržaj u katalogu

Napravljeno skriptom `scripts/seo-report-data.mjs` iz baze, 2026-12-02. Ponovo pokrenuti posle izmena u adminu.

## 1. Ista sadnica na više adresa (38)

Isti naziv i isti opis. Sajt sada sam stavlja `canonical` na glavnu adresu (najstariju) i sporednu izostavlja iz sitemap-a. Trajno rešenje je u adminu: sadnicu ostaviti u jednoj kategoriji, ili sporednoj napisati drugačiji opis.

| Sporedna adresa (canonical → glavna) | Glavna adresa |
|---|---|
| `/sadnice/sadnice-lesnika/jestivi-kesten-marisol-2` | `/sadnice/sadnice-oraha/jestivi-kesten-marisol` |
| `/sadnice/sadnice-badema/jestivi-kesten-marisol-3` | `/sadnice/sadnice-oraha/jestivi-kesten-marisol` |
| `/sadnice/vinske-sorte/vinova-loza-odeski-biser-ruski-neprskanac-2` | `/sadnice/stare-sorte-vinove-loze/vinova-loza-odeski-biser-ruski-neprskanac` |
| `/sadnice/stare-sorte-sljive/sljiva-ruska-dzanarika-zuta-prunus-cerasifera-2` | `/sadnice/sadnice-sljive/sljiva-ruska-dzanarika-zuta-prunus-cerasifera` |
| `/sadnice/stare-sorte-jabuke/jabuka-kozara-domaca-2` | `/sadnice/sadnice-jabuke/jabuka-kozara-domaca` |
| `/sadnice/stare-sorte-jabuke/jabuka-budimka-domaca-2` | `/sadnice/sadnice-jabuke/jabuka-budimka-domaca` |
| `/sadnice/stare-sorte-jabuke/jabuka-kolacara-domaca-2` | `/sadnice/sadnice-jabuke/jabuka-kolacara-domaca` |
| `/sadnice/stare-sorte-jabuke/jabuka-sumatovka-domaca-2` | `/sadnice/sadnice-jabuke/jabuka-sumatovka-domaca` |
| `/sadnice/stare-sorte-kruske/kruska-viljamovka-2` | `/sadnice/sadnice-kruske/kruska-viljamovka` |
| `/sadnice/stare-sorte-kruske/kruska-kaludjerka-2` | `/sadnice/sadnice-kruske/kruska-kaludjerka` |
| `/sadnice/stare-sorte-kruske/kruska-lubenicarka-2` | `/sadnice/sadnice-kruske/kruska-lubenicarka` |
| `/sadnice/stare-sorte-oraha/orah-sejnovo-2` | `/sadnice/sadnice-oraha/orah-sejnovo` |
| `/sadnice/stare-sorte-oraha/orah-cendler-2` | `/sadnice/sadnice-oraha/orah-cendler` |
| `/sadnice/vinske-sorte/vinova-loza-prima-2` | `/sadnice/stare-sorte-vinove-loze/vinova-loza-prima` |
| `/sadnice/stare-sorte-kestena/jestivi-kesten-marisol-4` | `/sadnice/sadnice-oraha/jestivi-kesten-marisol` |
| `/sadnice/stare-sorte-sljive/sadnuce-sljiva-ranka-2` | `/sadnice/sadnice-sljive/sadnuce-sljiva-ranka` |
| `/sadnice/stare-sorte-oraha/domaci-orah-2` | `/sadnice/sadnice-oraha/domaci-orah` |
| `/sadnice/vinske-sorte/vinova-loza-odeski-drenak-ruski-neprskanac-2` | `/sadnice/stare-sorte-vinove-loze/vinova-loza-odeski-drenak-ruski-neprskanac` |
| `/sadnice/stare-sorte-sljive/ukrasna-crvenolisna-sljiva-2` | `/sadnice/sadnice-sljive/ukrasna-crvenolisna-sljiva` |
| `/sadnice/stare-sorte-oraha/sadnice-orah-tulare-2` | `/sadnice/sadnice-oraha/sadnice-orah-tulare` |
| `/sadnice/stare-sorte-oraha/orah-pieral-lara-lateral-dvogodisnji-2` | `/sadnice/sadnice-oraha/orah-pieral-lara-lateral-dvogodisnji` |
| `/sadnice/vinske-sorte/vinova-loza-odeski-rubin-ruski-neprskanac-2` | `/sadnice/stare-sorte-vinove-loze/vinova-loza-odeski-rubin-ruski-neprskanac` |
| `/sadnice/stare-sorte-sljive/sljiva-crnosljiva-crnac-2` | `/sadnice/sadnice-sljive/sljiva-crnosljiva-crnac` |
| `/sadnice/stare-sorte-sljive/sadnice-sljiva-timocanka-2` | `/sadnice/sadnice-sljive/sadnice-sljiva-timocanka` |
| `/sadnice/stare-sorte-oraha/orah-pieral-lara-lateral-trogodisnji-2` | `/sadnice/sadnice-oraha/orah-pieral-lara-lateral-trogodisnji` |
| `/sadnice/vinske-sorte/vinova-loza-regal-besemena-2` | `/sadnice/stare-sorte-vinove-loze/vinova-loza-regal-besemena` |
| `/sadnice/sadnice-tropskog-voca/sibirski-limun-2` | `/sadnice/stare-sorte-limuna/sibirski-limun` |
| `/sadnice/sadnice-tropskog-voca/sadnice-smokva-petrovaca-2` | `/sadnice/stare-sorte-smokvi/sadnice-smokva-petrovaca` |
| `/sadnice/sadnice-bobicastog-voca/domaci-pitomi-dren-krupnog-ploda-cornus-mas-2` | `/sadnice/stare-sorte-pitoma/domaci-pitomi-dren-krupnog-ploda-cornus-mas` |
| `/sadnice/sadnice-maline/malina-polka-2` | `/sadnice/stare-sorte-maline/malina-polka` |
| `/sadnice/sadnice-ukrasnog-drveca/ukrasna-crvenolisna-sljiva-3` | `/sadnice/sadnice-sljive/ukrasna-crvenolisna-sljiva` |
| `/sadnice/sadnice-ukrasnog-drveca/kalemljeni-limun-2` | `/sadnice/sadnice-tropskog-voca/kalemljeni-limun` |
| `/sadnice/stare-sorte-oraha/orah-cendler-chandler-trogodisnji-2` | `/sadnice/sadnice-oraha/orah-cendler-chandler-trogodisnji` |
| `/sadnice/sadnice-tropskog-voca/kaki-jabuka-vanilija-trogodisnja-diospyros-kaki-vanilla-2` | `/sadnice/sadnice-jabuke/kaki-jabuka-vanilija-trogodisnja-diospyros-kaki-vanilla` |
| `/sadnice/sadnice-ukrasnog-drveca/zacinski-lovor-2` | `/sadnice/stare-sorte-lovora/zacinski-lovor` |
| `/sadnice/sadnice-ukrasnog-drveca/sadnica-pomorandze-2` | `/sadnice/sadnice-tropskog-voca/sadnica-pomorandze` |
| `/sadnice/sadnice-ukrasnog-drveca/japanska-ukrasna-tresnja-prunus-serrulata-kanzan-2` | `/sadnice/sadnice-tresnje/japanska-ukrasna-tresnja-prunus-serrulata-kanzan` |
| `/sadnice/sadnice-ukrasnog-drveca/palma-lepeza-trachycarpus-fortunei-saksija-17cm-2` | `/sadnice/sadnice-tropskog-voca/palma-lepeza-trachycarpus-fortunei-saksija-17cm` |

## 2. Isti naziv, različit opis (5 naziva)

Ove stranice sajt NE spaja (opis se razlikuje), pa imaju isti naslov. Treba im različit naziv (npr. starost ili pakovanje sadnice) ili ih spojiti u adminu.

- **Sadnice Kaki Jabuka (Japanska Jabuka)**: `/sadnice/sadnice-jabuke/sadnice-kaki-jabuka-japanska-jabuka`, `/sadnice/sadnice-tropskog-voca/sadnice-kaki-jabuka-japanska-jabuka-2`
- **Dunja Leskovačka**: `/sadnice/sadnice-dunje/dunja-leskovacka`, `/sadnice/stare-sorte-dunje/dunja-leskovacka-2`
- **Sadnice Krupnolisna Lipa (Tilia platyphyllos)**: `/sadnice/sadnice-ukrasnog-drveca/sadnice-krupnolisna-lipa-tilia-platyphyllos`, `/sadnice/sadnice-ukrasnog-drveca/sadnice-krupnolisna-lipa-tilia-platyphyllos-2`
- **Sadnice Jablan (Populus nigra’ italika’)**: `/sadnice/sadnice-ukrasnog-drveca/sadnice-jablan-populus-nigra-italika`, `/sadnice/sadnice-ukrasnog-drveca/sadnice-jablan-populus-nigra-italika-2`
- **Sadnica Smokve Petrovaca u saksiji**: `/sadnice/sadnice-tropskog-voca/sadnica-smokve-petrovaca-u-saksiji-2`, `/sadnice/stare-sorte-smokvi/sadnica-smokve-petrovaca-u-saksiji`

## 3. Sadnice bez opisa (14)

- Vinova Loza Moldova – Neprskanac — `/sadnice/vinske-sorte/vinova-loza-moldova-neprskanac`
- Vinova Loza Karmen — `/sadnice/vinske-sorte/vinova-loza-karmen`
- Jestivi Kesten Marisol — `/sadnice/sadnice-oraha/jestivi-kesten-marisol`
- Jestivi Kesten Marisol — `/sadnice/sadnice-lesnika/jestivi-kesten-marisol-2`
- Vinova Loza Julski Muskat — `/sadnice/vinske-sorte/vinova-loza-julski-muskat`
- Jestivi Kesten Marisol — `/sadnice/sadnice-badema/jestivi-kesten-marisol-3`
- Crna Kajsija — `/sadnice/sadnice-kajsije/crna-kajsija`
- Vinogradarska Breskva — `/sadnice/sadnice-breskve/vinogradarska-breskva`
- Jestivi Kesten Marisol — `/sadnice/stare-sorte-kestena/jestivi-kesten-marisol-4`
- Vinova Loza Crna Tamjanika — `/sadnice/vinske-sorte/vinova-loza-crna-tamjanika`
- Vinova Loza Smederevka — `/sadnice/vinske-sorte/vinova-loza-smederevka`
- Vinova Loza Lasta – Neprskanac — `/sadnice/vinske-sorte/vinova-loza-lasta-neprskanac`
- Vinova Loza Viktorija — `/sadnice/vinske-sorte/vinova-loza-viktorija`
- Nar Sadnice — `/sadnice/sadnice-tropskog-voca/nar-sadnice`

## 4. Sadnice sa opisom kraćim od 120 znakova (14)

- Vinova Loza Odeski Biser – Ruski Neprskanac — `/sadnice/vinske-sorte/vinova-loza-odeski-biser-ruski-neprskanac-2`
- Vinova Loza Odeski Rubin – Ruski Neprskanac — `/sadnice/stare-sorte-vinove-loze/vinova-loza-odeski-rubin-ruski-neprskanac`
- Vinova Loza Odeski Drenak – Ruski Neprskanac — `/sadnice/stare-sorte-vinove-loze/vinova-loza-odeski-drenak-ruski-neprskanac`
- Vinova Loza Odeski Drenak – Ruski Neprskanac — `/sadnice/vinske-sorte/vinova-loza-odeski-drenak-ruski-neprskanac-2`
- Vinova Loza Odeski Biser – Ruski Neprskanac — `/sadnice/stare-sorte-vinove-loze/vinova-loza-odeski-biser-ruski-neprskanac`
- Vinova Loza Odeski Rubin – Ruski Neprskanac — `/sadnice/vinske-sorte/vinova-loza-odeski-rubin-ruski-neprskanac-2`
- Stablašica Osirija Kuglasta — `/sadnice/ruze-stablasice/stablasica-osirija-kuglasta`
- Stablašica Crveno Bela Kuglasta — `/sadnice/ruze-stablasice/stablasica-crveno-bela-kuglasta`
- Stablašica Skarlet Padajuća — `/sadnice/ruze-stablasice/stablasica-skarlet-padajuca`
- Stablašica Orijent Express Kuglasta — `/sadnice/ruze-stablasice/stablasica-orijent-express-kuglasta`
- Stablašica Nina Vejbul Kuglasta — `/sadnice/ruze-stablasice/stablasica-nina-vejbul-kuglasta`
- Stablašica Laminuet Kuglasta — `/sadnice/ruze-stablasice/stablasica-laminuet-kuglasta`
- Stablašica Perla Kuglasta — `/sadnice/ruze-stablasice/stablasica-perla-kuglasta`
- Sadnice Lipe — `/sadnice/sadnice-ukrasnog-drveca/sadnice-lipe`

## 5. Prazne kategorije (8)

Imaju `noindex` i nisu u sitemap-u dok se ne popune.

- Stone sorte — `/sadnice/stone-sorte`
- Male ruže — `/sadnice/male-ruze`
- Mini ruže — `/sadnice/mini-ruze`
- Ostalo iz porodice ruža — `/sadnice/ostalo-iz-porodice-ruza`
- Ostale stare sorte — `/sadnice/ostale-stare-sorte`
- Sadnice kestena — `/sadnice/sadnice-kestena`
- Sadnice mušmule — `/sadnice/sadnice-musmule`
- Sadnice biljaka iz uvoza — `/sadnice/sadnice-biljaka-iz-uvoza`
