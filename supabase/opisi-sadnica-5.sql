-- =====================================================================
-- Rasadnik Zlatna Sadnica — opisi sadnica, deo 5 (sa tabelama i podebljanim tekstom)
-- Generisano: node scripts/opisi-mango.mjs (ne menjati ručno).
-- Nalepi CEO fajl u Supabase → SQL Editor → Run. Menja SAMO opis postojećih sadnica.
-- =====================================================================
begin;

update public.plants p
set description = v.description
from (values
  ('sadnice-japanske-tresnje', '**Japanska trešnja (Prunus serrulata)** je ukrasno drvo poreklom iz **Japana, Koreje i Kine**, iz porodice ruža (Rosaceae). U svetu je poznata i kao azijska ili orijentalna trešnja, a u Japanu je cvetanje sakure praznik koji se slavi svakog proleća.

Drvo naraste **8 do 12 m** u visinu i do 5 m u širinu, **otporno je i dugovečno**. Cveta u aprilu, pre nego što prolista – grane se tada potpuno prekriju ružičastim ili belim cvetovima. Kada cvet počne da opada, latice padaju skoro **sve odjednom** i prave ružičasti tepih ispod krošnje.

## Ukras, a ne voćka

Japanska trešnja se sadi isključivo zbog cveta. Neke sorte posle cvetanja daju sitne, tamne plodove, ali oni **nemaju upotrebnu vrednost** i ne beru se kao pitoma trešnja.

Cvetovi prijatno mirišu i privlače pčele, pa je ovo drvo i dobrodošao „pašnjak” za oprašivače u dvorištu.

## Gde je posaditi

• **Sunce:** na punom suncu cveta ranije i bogatije; u senci se izdužuje i gubi lepu formu.
• **Prostor:** najlepše izgleda kao **pojedinačno drvo** (soliter) na travnjaku, gde ništa ne zaklanja cvetanje.
• **Zemljište:** ne traži mnogo plodnu zemlju, ali mora biti propusno, bez zadržavanja vode.
• **Za male prostore:** postoje i niže, kompaktne forme za manje dvorište ili veću saksiju na terasi.

## Sadnja i nega

• U rupu za sadnju umešajte **treset i sporodelujuće đubrivo**.
• Prve godine redovno zalivajte, kasnije drvo dobro podnosi i letnje suše.
• Orezivanje je minimalno – uklanjaju se samo suve i ukrštene grane, pa je pogodna i za početnike.
• Kasni prolećni mraz može oštetiti pupoljke; na izloženim mestima birajte zaklonjeniji položaj.

## Osnovni podaci

| Osobina | Vrednost |
| Latinski naziv | Prunus serrulata |
| Poreklo | Japan, Koreja, Kina |
| Visina / širina | 8–12 m / do 5 m |
| Cvetanje | April, pre listanja |
| Boja cveta | Ružičasta ili bela |
| Položaj | Puno sunce |
| Otpornost | Otporna na sušu; pupoljci osetljivi na kasni mraz |'),
  ('sadnice-kivija', '**Sadnice kivija – sorte Hayward i Bruno** prodaju se u kompletu: **2 ženske i 1 muška** sadnica. Kivi je dvodoma biljka, pa bez muške biljke ženske ne bi donele rod.

Kivi je brza i snažna puzavica koja uz dobru potporu daje obilan rod plodova bogatih vitaminom C – u 100 g ima oko 98 mg, skoro duplo više nego pomorandža.

## Muška i ženska biljka

• **Ženska biljka** (Hayward, Bruno) daje plodove.
• **Muška biljka** ne rađa, ali oprašuje ženske.
• Jedna muška biljka dovoljna je za **5 do 8 ženskih**.
• Najmanji komplet za sadnju je zato 2 ženske + 1 muška.

## Gde i kada saditi

• **Položaj:** sunčan i zaklonjen od jakog vetra, jer su mladi izdanci krhki.
• **Zemljište:** plodno, blago kiselo (**pH 5,5–6,5**) i propusno. Kivi ne podnosi teško, vlažno zemljište u kome koren truli.
• **Vreme:** najbolje u rano proleće (mart–april), kad prođe opasnost od jakih mrazeva; može i u jesen dok zemlja nije smrznuta.
• **Dubina:** sadnicu posadite na istu dubinu na kojoj je bila u saksiji – nikako dublje.

## Potpora je obavezna

Kivi brzo raste i postaje težak, pa mu treba čvrsta konstrukcija: **T-pergola, špalir ili treljaž** visine oko **2 m**, sa jakim žicama koje drže grane i rod.

## Razmak sadnje

U redu je preporučen razmak **1–2 m** između biljaka. Na manjem prostoru može i 0,5 m, ali tada je potrebna jača rezidba svake godine.

## Nega

• **Zalivanje:** kivi voli vodu – leti zemlja treba da bude stalno vlažna, ali ne natopljena.
• **Đubrenje:** u proleće azotno đubrivo, kasnije tokom sezone izbalansirano; 2–3 puta godišnje i organsko đubrivo.
• **Zimska rezidba:** dok biljka miruje, uklanjaju se grane koje su rodile i proređuju nove.
• **Letnja rezidba:** kontroliše rast i otvara krošnju da sunce dopre do plodova.
• **Mraz:** ako se u proleće najavi mraz, mlade izdanke i dno biljke prekrijte tkaninom.

## Rod i berba

Prvi plodovi stižu u **3. ili 4. godini**, a pun rod oko 8. godine. Bere se krajem oktobra ili u novembru, pre jačih mrazeva, dok je plod još tvrd. Dozreva na sobnoj temperaturi – brže ako ga stavite u kesu sa jabukom.

| Osobina | Vrednost |
| Sorte | Hayward, Bruno (ženske) + muški oprašivač |
| Komplet | 2 ženske + 1 muška sadnica |
| Potpora | Pergola ili špalir, oko 2 m |
| pH zemljišta | 5,5–6,5 |
| Prvi rod | 3.–4. godina |
| Berba | Kraj oktobra – novembar |'),
  ('sibirski-limun', '**Sibirski limun (Poncirus trifoliata)** je citrus koji se ne plaši zime. Dok pravi limun kod nas mora u kuću čim zahladni, sibirski limun izdržava mrazeve do oko **-25 °C** i raste napolju u svim krajevima Srbije.

Potiče iz Azije, raste kao gust žbun ili niže drvo od **2 do 3 m** i ima oštre trnove, pa je odličan i kao **neprolazna živa ograda**.

## Kako izgleda

• Tamnozeleni trodelni listovi i zelene, trnovite grane koje su dekorativne i zimi.
• U proleće beli, mirisni cvetovi.
• U jesen sitni, okrugli, žuti plodovi nalik mandarini.

## Plodovi

Plod je manji od pravog limuna i **gorkog ukusa**, pa se ne jede svež. Bogat je vitaminom C i antioksidansima i tradicionalno se koristi za **čaj, tinkturu, sirup, marmeladu i liker**.

## Sadnja i nega

• **Vreme sadnje:** jesen ili rano proleće.
• **Položaj:** sunčan i zaklonjen.
• **Zemljište:** rastresito i propusno – ne voli da mu koren stoji u vodi.
• **Zalivanje:** umereno.
• **Orezivanje:** podstiče grananje; za živu ogradu orezujte redovno da bude gusta.

## Osnovni podaci

| Osobina | Vrednost |
| Latinski naziv | Poncirus trifoliata |
| Otpornost na mraz | do oko -25 °C |
| Visina | 2–3 m |
| Cvetanje | Proleće, beli mirisni cvetovi |
| Plod | Sitan, žut, gorak; jesen |
| Upotreba | Ukrasna biljka, živa ograda, čaj i sirup od ploda |'),
  ('ruza-stablasica-bela-padajuca', '**Ruža stablašica Bela padajuća** je ruža kalemljena na visoko stablo, pa cvetovi stoje u visini pogleda, a ne pri zemlji. Snežnobeli cvetovi na granama koje se spuštaju ka zemlji daju joj izgled malog vodopada od cveća. Uz tamnozelene četinare ili ispred svetle fasade izgleda posebno svečano.

Stablašica se sadi kao pojedinačan ukras na travnjaku, u paru pored ulaza, u nizu duž staze ili kao centralna biljka leje okružena niskim šimširom, patuljastim ružama ili polijantama. Dobro uspeva i u većoj saksiji na terasi ili ispred lokala.

## Podaci o sadnici

| Osobina | Vrednost |
| Forma | Padajuća (grane se spuštaju ka zemlji) |
| Visina kalema | oko 1,2 m |
| Starost sadnice | 2 godine |
| Širina krošnje | oko 70 cm |
| Položaj | Sunčano, zaklonjeno od jakog vetra |

## Kako se sadi

• Sadnicu izvadite iz kese neposredno pred sadnju.
• Iskopajte rupu oko **40 × 40 × 40 cm**.
• Postavite sadnicu na sredinu, raširite koren i zatrpajte zemljom tako da mesto kalemljenja bude **2–3 cm ispod površine**.
• Odmah pored stabla zabijte **čvrst kolac** i vežite stablo – krošnja je teška i vetar je lako lomi.
• Zalivajte često dok se sadnica dobro ne primi.

## Prihrana i nega

Ružama prija **fosforno đubrivo**: jednu šaku (oko supene kašike) rastvorite u 6 litara vode i jednom mesečno zalijte po litar rastvora oko svake ruže. Bar dva puta godišnje dodajte i opšte đubrivo za ruže.

Zemlju oko stabla redovno okopavajte i ne dozvolite da je korov preraste. Tokom sezone uklanjajte precvetale cvetove i po potrebi zaštitite ružu od bolesti i štetočina.

## Orezivanje padajuće stablašice

• Kod padajućih formi ne skraćuju se sve grane – uklanjaju se samo **stare, osušene i oštećene** grane.
• Mladice iz tekuće godine se ne orezuju, jer one sledeće godine nose cvet.
• Precvetale cvetove sklanjajte tokom leta, odmah ispod vršnih listova.
• Posle nekoliko godina postepeno podmladite krošnju uklanjanjem najstarijih grana.

## Zaštita preko zime

Krošnja stablašice je izložena mrazu više nego kod obične ruže. Pred jače zime obmotajte je jutom, papirom ili agrotekstilom, a stablo neka ostane vezano za kolac tokom cele godine.'),
  ('ruza-stablasica-kajzer', '**Ruža stablašica Kajzer** je ruža kalemljena na visoko stablo, pa cvetovi stoje u visini pogleda, a ne pri zemlji. Kajzer je ruža snažnog, uspravnog rasta i krupnih, punih cvetova. Krošnja je pravilna i gusta, pa stablašica izgleda uredno i kad nije u punom cvetu.

Stablašica se sadi kao pojedinačan ukras na travnjaku, u paru pored ulaza, u nizu duž staze ili kao centralna biljka leje okružena niskim šimširom, patuljastim ružama ili polijantama. Dobro uspeva i u većoj saksiji na terasi ili ispred lokala.

## Podaci o sadnici

| Osobina | Vrednost |
| Forma | Kuglasta (okrugla krošnja) |
| Visina kalema | oko 1,2 m |
| Starost sadnice | 2 godine |
| Širina krošnje | oko 70 cm |
| Položaj | Sunčano, zaklonjeno od jakog vetra |

## Kako se sadi

• Sadnicu izvadite iz kese neposredno pred sadnju.
• Iskopajte rupu oko **40 × 40 × 40 cm**.
• Postavite sadnicu na sredinu, raširite koren i zatrpajte zemljom tako da mesto kalemljenja bude **2–3 cm ispod površine**.
• Odmah pored stabla zabijte **čvrst kolac** i vežite stablo – krošnja je teška i vetar je lako lomi.
• Zalivajte često dok se sadnica dobro ne primi.

## Prihrana i nega

Ružama prija **fosforno đubrivo**: jednu šaku (oko supene kašike) rastvorite u 6 litara vode i jednom mesečno zalijte po litar rastvora oko svake ruže. Bar dva puta godišnje dodajte i opšte đubrivo za ruže.

Zemlju oko stabla redovno okopavajte i ne dozvolite da je korov preraste. Tokom sezone uklanjajte precvetale cvetove i po potrebi zaštitite ružu od bolesti i štetočina.

## Orezivanje kuglaste stablašice

• Orezivanje počinje već prve godine; precvetale cvetove redovno uklanjajte tokom leta.
• U jesen krošnju skratite kao kod čajevki, da sneg ne bi polomio grane.
• U proleće uklonite izmrzle, suve i oštećene grane, kao i one koje rastu ka sredini krošnje.
• Glavne mladice skratite na **20–25 cm**, a bočne za trećinu.

## Zaštita preko zime

Krošnja stablašice je izložena mrazu više nego kod obične ruže. Pred jače zime obmotajte je jutom, papirom ili agrotekstilom, a stablo neka ostane vezano za kolac tokom cele godine.'),
  ('sadnice-ruze-stablasice-landora-zuta', '**Ruža stablašica Landora (žuta)** je ruža kalemljena na visoko stablo, pa cvetovi stoje u visini pogleda, a ne pri zemlji. Landora je jedna od najpoznatijih žutih ruža: cvetovi su čiste, jarko žute boje koja ne bledi brzo na suncu. Na stablu deluje kao zlatna kugla usred dvorišta.

Stablašica se sadi kao pojedinačan ukras na travnjaku, u paru pored ulaza, u nizu duž staze ili kao centralna biljka leje okružena niskim šimširom, patuljastim ružama ili polijantama. Dobro uspeva i u većoj saksiji na terasi ili ispred lokala.

## Podaci o sadnici

| Osobina | Vrednost |
| Forma | Kuglasta (okrugla krošnja) |
| Visina kalema | oko 1,2 m |
| Starost sadnice | 2 godine |
| Širina krošnje | oko 70 cm |
| Položaj | Sunčano, zaklonjeno od jakog vetra |

## Kako se sadi

• Sadnicu izvadite iz kese neposredno pred sadnju.
• Iskopajte rupu oko **40 × 40 × 40 cm**.
• Postavite sadnicu na sredinu, raširite koren i zatrpajte zemljom tako da mesto kalemljenja bude **2–3 cm ispod površine**.
• Odmah pored stabla zabijte **čvrst kolac** i vežite stablo – krošnja je teška i vetar je lako lomi.
• Zalivajte često dok se sadnica dobro ne primi.

## Prihrana i nega

Ružama prija **fosforno đubrivo**: jednu šaku (oko supene kašike) rastvorite u 6 litara vode i jednom mesečno zalijte po litar rastvora oko svake ruže. Bar dva puta godišnje dodajte i opšte đubrivo za ruže.

Zemlju oko stabla redovno okopavajte i ne dozvolite da je korov preraste. Tokom sezone uklanjajte precvetale cvetove i po potrebi zaštitite ružu od bolesti i štetočina.

## Orezivanje kuglaste stablašice

• Orezivanje počinje već prve godine; precvetale cvetove redovno uklanjajte tokom leta.
• U jesen krošnju skratite kao kod čajevki, da sneg ne bi polomio grane.
• U proleće uklonite izmrzle, suve i oštećene grane, kao i one koje rastu ka sredini krošnje.
• Glavne mladice skratite na **20–25 cm**, a bočne za trećinu.

## Zaštita preko zime

Krošnja stablašice je izložena mrazu više nego kod obične ruže. Pred jače zime obmotajte je jutom, papirom ili agrotekstilom, a stablo neka ostane vezano za kolac tokom cele godine.'),
  ('sadnice-ruze-stablasice-skarlet-padajuca', '**Ruža stablašica Skarlet padajuća** je ruža kalemljena na visoko stablo, pa cvetovi stoje u visini pogleda, a ne pri zemlji. Skarlet donosi intenzivnu crvenu boju na dugim, savijenim granama. Cvetovi su sitniji, ali ih ima mnogo, pa cela krošnja tokom cvetanja izgleda kao crveni slap.

Stablašica se sadi kao pojedinačan ukras na travnjaku, u paru pored ulaza, u nizu duž staze ili kao centralna biljka leje okružena niskim šimširom, patuljastim ružama ili polijantama. Dobro uspeva i u većoj saksiji na terasi ili ispred lokala.

## Podaci o sadnici

| Osobina | Vrednost |
| Forma | Padajuća (grane se spuštaju ka zemlji) |
| Visina kalema | oko 1,2 m |
| Starost sadnice | 2 godine |
| Širina krošnje | oko 70 cm |
| Položaj | Sunčano, zaklonjeno od jakog vetra |

## Kako se sadi

• Sadnicu izvadite iz kese neposredno pred sadnju.
• Iskopajte rupu oko **40 × 40 × 40 cm**.
• Postavite sadnicu na sredinu, raširite koren i zatrpajte zemljom tako da mesto kalemljenja bude **2–3 cm ispod površine**.
• Odmah pored stabla zabijte **čvrst kolac** i vežite stablo – krošnja je teška i vetar je lako lomi.
• Zalivajte često dok se sadnica dobro ne primi.

## Prihrana i nega

Ružama prija **fosforno đubrivo**: jednu šaku (oko supene kašike) rastvorite u 6 litara vode i jednom mesečno zalijte po litar rastvora oko svake ruže. Bar dva puta godišnje dodajte i opšte đubrivo za ruže.

Zemlju oko stabla redovno okopavajte i ne dozvolite da je korov preraste. Tokom sezone uklanjajte precvetale cvetove i po potrebi zaštitite ružu od bolesti i štetočina.

## Orezivanje padajuće stablašice

• Kod padajućih formi ne skraćuju se sve grane – uklanjaju se samo **stare, osušene i oštećene** grane.
• Mladice iz tekuće godine se ne orezuju, jer one sledeće godine nose cvet.
• Precvetale cvetove sklanjajte tokom leta, odmah ispod vršnih listova.
• Posle nekoliko godina postepeno podmladite krošnju uklanjanjem najstarijih grana.

## Zaštita preko zime

Krošnja stablašice je izložena mrazu više nego kod obične ruže. Pred jače zime obmotajte je jutom, papirom ili agrotekstilom, a stablo neka ostane vezano za kolac tokom cele godine.'),
  ('ruza-stablasica-rozarijum-padajuca', '**Ruža stablašica Rozarijum padajuća** je ruža kalemljena na visoko stablo, pa cvetovi stoje u visini pogleda, a ne pri zemlji. Rozarijum ima nežnoružičaste, gusto punjene cvetove u stilu starih ruža. Padajuće grane joj daju romantičan izgled, idealan za ulaz, stazu ili kao središte leje.

Stablašica se sadi kao pojedinačan ukras na travnjaku, u paru pored ulaza, u nizu duž staze ili kao centralna biljka leje okružena niskim šimširom, patuljastim ružama ili polijantama. Dobro uspeva i u većoj saksiji na terasi ili ispred lokala.

## Podaci o sadnici

| Osobina | Vrednost |
| Forma | Padajuća (grane se spuštaju ka zemlji) |
| Visina kalema | oko 1,2 m |
| Starost sadnice | 2 godine |
| Širina krošnje | oko 70 cm |
| Položaj | Sunčano, zaklonjeno od jakog vetra |

## Kako se sadi

• Sadnicu izvadite iz kese neposredno pred sadnju.
• Iskopajte rupu oko **40 × 40 × 40 cm**.
• Postavite sadnicu na sredinu, raširite koren i zatrpajte zemljom tako da mesto kalemljenja bude **2–3 cm ispod površine**.
• Odmah pored stabla zabijte **čvrst kolac** i vežite stablo – krošnja je teška i vetar je lako lomi.
• Zalivajte često dok se sadnica dobro ne primi.

## Prihrana i nega

Ružama prija **fosforno đubrivo**: jednu šaku (oko supene kašike) rastvorite u 6 litara vode i jednom mesečno zalijte po litar rastvora oko svake ruže. Bar dva puta godišnje dodajte i opšte đubrivo za ruže.

Zemlju oko stabla redovno okopavajte i ne dozvolite da je korov preraste. Tokom sezone uklanjajte precvetale cvetove i po potrebi zaštitite ružu od bolesti i štetočina.

## Orezivanje padajuće stablašice

• Kod padajućih formi ne skraćuju se sve grane – uklanjaju se samo **stare, osušene i oštećene** grane.
• Mladice iz tekuće godine se ne orezuju, jer one sledeće godine nose cvet.
• Precvetale cvetove sklanjajte tokom leta, odmah ispod vršnih listova.
• Posle nekoliko godina postepeno podmladite krošnju uklanjanjem najstarijih grana.

## Zaštita preko zime

Krošnja stablašice je izložena mrazu više nego kod obične ruže. Pred jače zime obmotajte je jutom, papirom ili agrotekstilom, a stablo neka ostane vezano za kolac tokom cele godine.'),
  ('sadnice-ruze-stablasice-narandzasta', '**Ruža stablašica Narandžasta** je ruža kalemljena na visoko stablo, pa cvetovi stoje u visini pogleda, a ne pri zemlji. Toplu narandžastu boju retko koja ruža nosi ovako upečatljivo. Cvetovi se lepo ističu uz zeleni travnjak i kombinuju se sa belim ili žutim cvećem u leji.

Stablašica se sadi kao pojedinačan ukras na travnjaku, u paru pored ulaza, u nizu duž staze ili kao centralna biljka leje okružena niskim šimširom, patuljastim ružama ili polijantama. Dobro uspeva i u većoj saksiji na terasi ili ispred lokala.

## Podaci o sadnici

| Osobina | Vrednost |
| Forma | Kuglasta (okrugla krošnja) |
| Visina kalema | oko 1,2 m |
| Starost sadnice | 2 godine |
| Širina krošnje | oko 70 cm |
| Položaj | Sunčano, zaklonjeno od jakog vetra |

## Kako se sadi

• Sadnicu izvadite iz kese neposredno pred sadnju.
• Iskopajte rupu oko **40 × 40 × 40 cm**.
• Postavite sadnicu na sredinu, raširite koren i zatrpajte zemljom tako da mesto kalemljenja bude **2–3 cm ispod površine**.
• Odmah pored stabla zabijte **čvrst kolac** i vežite stablo – krošnja je teška i vetar je lako lomi.
• Zalivajte često dok se sadnica dobro ne primi.

## Prihrana i nega

Ružama prija **fosforno đubrivo**: jednu šaku (oko supene kašike) rastvorite u 6 litara vode i jednom mesečno zalijte po litar rastvora oko svake ruže. Bar dva puta godišnje dodajte i opšte đubrivo za ruže.

Zemlju oko stabla redovno okopavajte i ne dozvolite da je korov preraste. Tokom sezone uklanjajte precvetale cvetove i po potrebi zaštitite ružu od bolesti i štetočina.

## Orezivanje kuglaste stablašice

• Orezivanje počinje već prve godine; precvetale cvetove redovno uklanjajte tokom leta.
• U jesen krošnju skratite kao kod čajevki, da sneg ne bi polomio grane.
• U proleće uklonite izmrzle, suve i oštećene grane, kao i one koje rastu ka sredini krošnje.
• Glavne mladice skratite na **20–25 cm**, a bočne za trećinu.

## Zaštita preko zime

Krošnja stablašice je izložena mrazu više nego kod obične ruže. Pred jače zime obmotajte je jutom, papirom ili agrotekstilom, a stablo neka ostane vezano za kolac tokom cele godine.'),
  ('akito-bela', '**Ruža stablašica Akito (bela)** je ruža kalemljena na visoko stablo, pa cvetovi stoje u visini pogleda, a ne pri zemlji. Akito ima čiste bele, polupunjene cvetove sa svetložutim prašnicima u sredini. Cveta u talasima od kasnog proleća do jeseni i jedna je od najotpornijih belih sorti.

Stablašica se sadi kao pojedinačan ukras na travnjaku, u paru pored ulaza, u nizu duž staze ili kao centralna biljka leje okružena niskim šimširom, patuljastim ružama ili polijantama. Dobro uspeva i u većoj saksiji na terasi ili ispred lokala.

## Podaci o sadnici

| Osobina | Vrednost |
| Forma | Kuglasta (okrugla krošnja) |
| Visina kalema | oko 1,2 m |
| Starost sadnice | 2 godine |
| Širina krošnje | oko 70 cm |
| Položaj | Sunčano, zaklonjeno od jakog vetra |

## Kako se sadi

• Sadnicu izvadite iz kese neposredno pred sadnju.
• Iskopajte rupu oko **40 × 40 × 40 cm**.
• Postavite sadnicu na sredinu, raširite koren i zatrpajte zemljom tako da mesto kalemljenja bude **2–3 cm ispod površine**.
• Odmah pored stabla zabijte **čvrst kolac** i vežite stablo – krošnja je teška i vetar je lako lomi.
• Zalivajte često dok se sadnica dobro ne primi.

## Prihrana i nega

Ružama prija **fosforno đubrivo**: jednu šaku (oko supene kašike) rastvorite u 6 litara vode i jednom mesečno zalijte po litar rastvora oko svake ruže. Bar dva puta godišnje dodajte i opšte đubrivo za ruže.

Zemlju oko stabla redovno okopavajte i ne dozvolite da je korov preraste. Tokom sezone uklanjajte precvetale cvetove i po potrebi zaštitite ružu od bolesti i štetočina.

## Orezivanje kuglaste stablašice

• Orezivanje počinje već prve godine; precvetale cvetove redovno uklanjajte tokom leta.
• U jesen krošnju skratite kao kod čajevki, da sneg ne bi polomio grane.
• U proleće uklonite izmrzle, suve i oštećene grane, kao i one koje rastu ka sredini krošnje.
• Glavne mladice skratite na **20–25 cm**, a bočne za trećinu.

## Zaštita preko zime

Krošnja stablašice je izložena mrazu više nego kod obične ruže. Pred jače zime obmotajte je jutom, papirom ili agrotekstilom, a stablo neka ostane vezano za kolac tokom cele godine.'),
  ('crveno-zuta', '**Ruža stablašica Crveno-žuta** je ruža kalemljena na visoko stablo, pa cvetovi stoje u visini pogleda, a ne pri zemlji. Dvobojni cvetovi – žuta osnova sa crvenim ivicama latica – menjaju nijansu kako se otvaraju, pa na istoj krošnji istovremeno vidite više tonova.

Stablašica se sadi kao pojedinačan ukras na travnjaku, u paru pored ulaza, u nizu duž staze ili kao centralna biljka leje okružena niskim šimširom, patuljastim ružama ili polijantama. Dobro uspeva i u većoj saksiji na terasi ili ispred lokala.

## Podaci o sadnici

| Osobina | Vrednost |
| Forma | Kuglasta (okrugla krošnja) |
| Visina kalema | oko 1,2 m |
| Starost sadnice | 2 godine |
| Širina krošnje | oko 70 cm |
| Položaj | Sunčano, zaklonjeno od jakog vetra |

## Kako se sadi

• Sadnicu izvadite iz kese neposredno pred sadnju.
• Iskopajte rupu oko **40 × 40 × 40 cm**.
• Postavite sadnicu na sredinu, raširite koren i zatrpajte zemljom tako da mesto kalemljenja bude **2–3 cm ispod površine**.
• Odmah pored stabla zabijte **čvrst kolac** i vežite stablo – krošnja je teška i vetar je lako lomi.
• Zalivajte često dok se sadnica dobro ne primi.

## Prihrana i nega

Ružama prija **fosforno đubrivo**: jednu šaku (oko supene kašike) rastvorite u 6 litara vode i jednom mesečno zalijte po litar rastvora oko svake ruže. Bar dva puta godišnje dodajte i opšte đubrivo za ruže.

Zemlju oko stabla redovno okopavajte i ne dozvolite da je korov preraste. Tokom sezone uklanjajte precvetale cvetove i po potrebi zaštitite ružu od bolesti i štetočina.

## Orezivanje kuglaste stablašice

• Orezivanje počinje već prve godine; precvetale cvetove redovno uklanjajte tokom leta.
• U jesen krošnju skratite kao kod čajevki, da sneg ne bi polomio grane.
• U proleće uklonite izmrzle, suve i oštećene grane, kao i one koje rastu ka sredini krošnje.
• Glavne mladice skratite na **20–25 cm**, a bočne za trećinu.

## Zaštita preko zime

Krošnja stablašice je izložena mrazu više nego kod obične ruže. Pred jače zime obmotajte je jutom, papirom ili agrotekstilom, a stablo neka ostane vezano za kolac tokom cele godine.'),
  ('osirija', '**Ruža stablašica Osirija** je ruža kalemljena na visoko stablo, pa cvetovi stoje u visini pogleda, a ne pri zemlji. Osirija je cenjena zbog neobične dvobojne latice: tamnocrvena spolja i srebrnasto bela sa naličja. Cvet je krupan, pun i prijatnog mirisa – prava kolekcionarska ruža.

Stablašica se sadi kao pojedinačan ukras na travnjaku, u paru pored ulaza, u nizu duž staze ili kao centralna biljka leje okružena niskim šimširom, patuljastim ružama ili polijantama. Dobro uspeva i u većoj saksiji na terasi ili ispred lokala.

## Podaci o sadnici

| Osobina | Vrednost |
| Forma | Kuglasta (okrugla krošnja) |
| Visina kalema | oko 1,2 m |
| Starost sadnice | 2 godine |
| Širina krošnje | oko 70 cm |
| Položaj | Sunčano, zaklonjeno od jakog vetra |

## Kako se sadi

• Sadnicu izvadite iz kese neposredno pred sadnju.
• Iskopajte rupu oko **40 × 40 × 40 cm**.
• Postavite sadnicu na sredinu, raširite koren i zatrpajte zemljom tako da mesto kalemljenja bude **2–3 cm ispod površine**.
• Odmah pored stabla zabijte **čvrst kolac** i vežite stablo – krošnja je teška i vetar je lako lomi.
• Zalivajte često dok se sadnica dobro ne primi.

## Prihrana i nega

Ružama prija **fosforno đubrivo**: jednu šaku (oko supene kašike) rastvorite u 6 litara vode i jednom mesečno zalijte po litar rastvora oko svake ruže. Bar dva puta godišnje dodajte i opšte đubrivo za ruže.

Zemlju oko stabla redovno okopavajte i ne dozvolite da je korov preraste. Tokom sezone uklanjajte precvetale cvetove i po potrebi zaštitite ružu od bolesti i štetočina.

## Orezivanje kuglaste stablašice

• Orezivanje počinje već prve godine; precvetale cvetove redovno uklanjajte tokom leta.
• U jesen krošnju skratite kao kod čajevki, da sneg ne bi polomio grane.
• U proleće uklonite izmrzle, suve i oštećene grane, kao i one koje rastu ka sredini krošnje.
• Glavne mladice skratite na **20–25 cm**, a bočne za trećinu.

## Zaštita preko zime

Krošnja stablašice je izložena mrazu više nego kod obične ruže. Pred jače zime obmotajte je jutom, papirom ili agrotekstilom, a stablo neka ostane vezano za kolac tokom cele godine.'),
  ('ruza-stablasica-nina-vejbl', '**Ruža stablašica Nina Vejbl** je ruža kalemljena na visoko stablo, pa cvetovi stoje u visini pogleda, a ne pri zemlji. Nina Vejbl (Nina Weibull) je provereno otporna sorta tamnocrvenih, baršunastih cvetova u gustim grozdovima. Cveta obilno i dugo, a bolesti je retko napadaju.

Stablašica se sadi kao pojedinačan ukras na travnjaku, u paru pored ulaza, u nizu duž staze ili kao centralna biljka leje okružena niskim šimširom, patuljastim ružama ili polijantama. Dobro uspeva i u većoj saksiji na terasi ili ispred lokala.

## Podaci o sadnici

| Osobina | Vrednost |
| Forma | Kuglasta (okrugla krošnja) |
| Visina kalema | oko 1,2 m |
| Starost sadnice | 2 godine |
| Širina krošnje | oko 70 cm |
| Položaj | Sunčano, zaklonjeno od jakog vetra |

## Kako se sadi

• Sadnicu izvadite iz kese neposredno pred sadnju.
• Iskopajte rupu oko **40 × 40 × 40 cm**.
• Postavite sadnicu na sredinu, raširite koren i zatrpajte zemljom tako da mesto kalemljenja bude **2–3 cm ispod površine**.
• Odmah pored stabla zabijte **čvrst kolac** i vežite stablo – krošnja je teška i vetar je lako lomi.
• Zalivajte često dok se sadnica dobro ne primi.

## Prihrana i nega

Ružama prija **fosforno đubrivo**: jednu šaku (oko supene kašike) rastvorite u 6 litara vode i jednom mesečno zalijte po litar rastvora oko svake ruže. Bar dva puta godišnje dodajte i opšte đubrivo za ruže.

Zemlju oko stabla redovno okopavajte i ne dozvolite da je korov preraste. Tokom sezone uklanjajte precvetale cvetove i po potrebi zaštitite ružu od bolesti i štetočina.

## Orezivanje kuglaste stablašice

• Orezivanje počinje već prve godine; precvetale cvetove redovno uklanjajte tokom leta.
• U jesen krošnju skratite kao kod čajevki, da sneg ne bi polomio grane.
• U proleće uklonite izmrzle, suve i oštećene grane, kao i one koje rastu ka sredini krošnje.
• Glavne mladice skratite na **20–25 cm**, a bočne za trećinu.

## Zaštita preko zime

Krošnja stablašice je izložena mrazu više nego kod obične ruže. Pred jače zime obmotajte je jutom, papirom ili agrotekstilom, a stablo neka ostane vezano za kolac tokom cele godine.'),
  ('sadnice-lovor-visnje', '**Lovor višnja (Prunus laurocerasus)** je jedna od najzahvalnijih biljaka za živu ogradu: krupni, sjajni, tamnozeleni listovi ostaju na grani i usred zime, pa dvorište ima zaklon od pogleda, vetra, prašine i buke tokom cele godine.

Možete je saditi u gust red za ogradu, kao pojedinačan žbun ili je orezivanjem oblikovati u zelene forme. Brzo raste, malo traži i dobro podnosi uslove u kojima mnoge druge biljke slabe.

## Zašto baš lovor višnja

• **Zelena 365 dana:** list ne opada, pa ograda štiti privatnost i zimi.
• **Brz porast:** uz redovno zalivanje godišnje naraste od 30 do čak 60 cm.
• **Voli makaze:** svako orezivanje je podstiče da se zgusne i razgrana.
• **Otporna:** podnosi zimske minuse, gradski vazduh, pa i kraće suše kada se dobro ukoreni.
• **Ukrasna i u cvetu:** u proleće izbacuje bele, mirisne cvetove u grozdovima, a posle njih tamne bobice.

## Osnovni podaci za sadnju

| Osobina | Vrednost |
| Visina | 2–4 m, lako se drži na željenoj visini orezivanjem |
| Položaj | Sunce, polusenka ili senka |
| Razmak u živoj ogradi | 50–60 cm (2 sadnice po metru) |
| Zemljište | Rastresito, plodno, propusno |
| Orezivanje | Dva puta godišnje – u maju i u septembru |

## Saveti za dobar početak

Proleće je odlično vreme za sadnju: zemlja je vlažna, a temperature umerene, pa sadnica stigne da razvije koren pre letnje žege.

• **Priprema:** iskopajte rov ili rupe dvostruko šire od korena ili saksije; na dno stavite supstrat ili zgoreli stajnjak pomešan sa zemljom.
• **Zalivanje:** odmah po sadnji obilno zalijte, a prve godine – naročito leti – zalivajte redovno.
• **Prihrana:** u proleće dajte azotno đubrivo ili đubrivo sa produženim dejstvom za brz rast novih listova.

Visina sadnice: 40 cm. Starost sadnice: 2 godine.'),
  ('padajuca-vrba-salix-pendula', '**Padajuća vrba (Salix pendula)**, koju zovu i žalosna ili viseća vrba, prepoznaje se po dugim, tankim granama koje padaju sve do zemlje poput zelene zavese. Smirujuća forma čini je omiljenim drvetom za parkove, veća dvorišta i obale jezera i potoka.

## Osobine

• **Porodica:** Salicaceae (vrbe)
• **Visina sadnice:** 130 cm
• **Rast:** brz
• **Krošnja:** široka, viseća
• **List:** uzan, svetlozelen, opada u jesen
• **Cvetanje:** rano proleće, neupadljive rese

## Gde je saditi

• Sunčano ili polusenovito mesto.
• Vlažno, ali propusno zemljište – najbolje uspeva **pored vode** (jezero, potok, ribnjak).
• Krošnja se jako širi, pa joj treba **dosta prostora** i dovoljna udaljenost od kuće i cevi.

## Nega

Kada se jednom ukoreni, skoro da ne traži negu. U sušnim periodima zalivajte je obilno, a orezivanjem uklanjajte suve grane i održavajte lep oblik krošnje.

Padajuća vrba donosi hlad, mir i pomalo bajkovitu atmosferu – jedno stablo je dovoljno da promeni izgled celog dvorišta.'),
  ('sadnice-loptasta-vrba-flamingo-vrba', '**Loptasta vrba Flamingo (Salix integra „Hakuro-Nishiki”)**, poznata i kao japanska šarena vrba, izgleda kao da cveta celog leta – a zapravo je to njeno lišće. Mladi listovi izbijaju **jarko ružičasti**, zatim prelaze u belo-zeleno šarene tonove, pa je krošnja stalno u više boja.

Kalemljena je na stablo, pa dobijate malo, uredno drvo sa okruglom krošnjom – idealno za travnjak, ulaz, kamenjar ili veliku saksiju na terasi.

## Zašto je toliko tražena

• **Boja:** ružičasti izbojci, belo-zeleni stariji listovi i crvenkaste mlade grančice.
• **Okrugla forma:** krošnja je gusta i lako se održava makazama.
• **Za male prostore:** ne raste visoko i ne širi se previše.
• **Sveža boja posle svakog orezivanja:** svaki novi izbojak opet je ružičast.
• **Otporna:** dobro podnosi kontinentalne zime.

## Podaci o sadnici

| Osobina | Vrednost |
| Visina kalema | 120 cm |
| Ukupna visina sadnice | oko 150 cm |
| Prečnik krošnje (odrasla) | 1–1,2 m |
| Položaj | Sunce do blage polusenke (na suncu je ružičasta najjača) |
| Voda | Voli vlažnije zemljište i redovno zalivanje |
| Orezivanje | 2–3 puta godišnje |

## Nega

• Kao i svaka vrba, voli vlagu – u sušnim periodima **obavezno zalivajte**.
• Krošnju orežite pre kretanja vegetacije, a tokom leta još jednom ili dvaput, da ostane okrugla i da izbaci nove ružičaste listove.
• Stablo vežite za kolac dok se dobro ne ukoreni.'),
  ('sadnice-padajuci-dud-morus-alba-pendula', '**Padajući dud (Morus alba Pendula)**, poznat i kao žalosni dud, ima grane koje se savijaju i spuštaju sve do zemlje, pa krošnja izgleda kao veliki zeleni kišobran. Posađen sam na travnjaku, odmah postaje glavni ukras dvorišta.

Pored lepote, daje i gust hlad, a početkom leta i **slatke, sočne dudinje** u kojima uživaju i deca i odrasli.

## Šta dobijate

• **Neobičnu krošnju:** grane rastu nadole i prave prirodni suncobran.
• **Plodove:** u junu i julu bele, ružičaste ili tamnoljubičaste dudinje.
• **Izdržljivo drvo:** podnosi zimske mrazeve, sušu, vetar i gradski vazduh.
• **Lako održavanje:** skroman je prema zemljištu i dobro podnosi orezivanje.

## Podaci o sadnici

| Osobina | Vrednost |
| Visina kalema | najčešće 1,8–2,2 m |
| Širina krošnje (odrasla) | 2–3 m |
| Zrenje ploda | Jun – jul |
| Položaj | Sunce do blage polusenke |
| Zemljište | Skoro svako, i siromašno ili peskovito |
| Orezivanje | Rano proleće, pre listanja |

## Gde i kako ga posaditi

Najlepši je kao **pojedinačno drvo** na sredini travnjaka, pored staze ili terase, gde grane mogu slobodno da padaju. Stablo vežite za čvrst kolac dok se ne ukoreni. U proleće proredite krošnju i skratite grane koje dodiruju zemlju, da forma ostane pravilna.')
) as v(slug, description)
where p.slug = v.slug;

commit;
