-- =====================================================================
-- Rasadnik Zlatna Sadnica — sadnice, deo 6 (201–219 od 219)
-- Generisano: node scripts/import-katalog.mjs (ne menjati ručno).
-- Nalepi CEO fajl u Supabase → SQL Editor → Run. Pokreće se POSLE schema.sql,
-- redom: 1-kategorije, pa 2, 3… (sadnice). Bezbedno je pokrenuti više puta:
-- postojeće sadnice (po slug-u) se ne diraju.
-- =====================================================================
begin;

insert into public.plants (name, slug, description, category_id, price, sale_price, price_on_request, image_url, hover_image_url, gallery_urls, stock_status, is_active)
select v.name, v.slug, v.description, c.id, v.price, v.sale_price, v.price_on_request, v.image_url, v.hover_image_url, v.gallery_urls, v.stock_status::public.stock_status, true
from (values
  ('Sadnice Crvenolisne Šljive', 'sadnice-crvenolisne-sljive', 'Crvenolisna šljiva je dekorativno drvo zbog svoje crvene boje lista. Već krajem marta meseca javljaju se cvetovi ružičaste boje. Tokom maja javljaju se i plodovi prečnika 2 cm. Drvo dostiže visinu 7-8 m.

Sadnice Crvenolisne Šljive – Krošnja je pravilna i gusta širine do 5 m. Prilagodiće se gotovo svakoj vrsti tla, jedino što je važno to je da izbegavate previše vlažan teren. Otporna je na mraz i na niske temperature.

Osim estetske vrednosti, ovo drvo takođe nudi i praktične prednosti. Prinus cerasifera ‘Pissardii’ je prilagodljiva vrsta koja preferira sunčane pozicije i dobro drenirano tlo. Otporna je na sušu i tolerantna na različite vrste zemljišta, što je čini izvrsnim izborom za različite vrste vrtova.

## Prinus cerasifera ‘Pissardii’ je listopadno drvo koje se ističe svojim purpurnim listovima koji pružaju spektakularan izgled tokom proleća i leta. U jesen, lišće prelazi u intenzivnije tonove crvene i narandžaste boje.

Prunus cerasifera „Nigra“ je malo do srednje veliko ukrasno listopadno drvo popularno kako u bašti, tako i često korišćeno u urbanim sadnjama. Počinje rano u proleće sa duboko ružičastim pupoljcima iz kojih izlaze prilično pojedinačni ružičasti cvetovi koji nežno prelaze u belo kada se pojavi njegovo tamno lišće.

Duboki crnoljubičasti listovi ostaju na drvetu do jeseni kada pre padaju u jarko crvenu boju. Izuzetno je čvrst, tolerantan je na širok spektar uslova i tla, ali će uspevati na punom suncu i u zemljištima koja su dobro drenirana.

Narastu oko 20-30 cm godišnje, razvija se od stožastog oblika pretvarajući se u zrelosti u zaobljenu krošnju sa potpuno zrelom visinom od oko 5m sa širinom od 3m.

Sadnice visine prilikom slanja 1.5-1.7m

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-sljive', 1500::numeric, 1000::numeric, false, '/sadnice/sadnice-crvenolisne-sljive.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Japanske Tresnje', 'sadnice-japanske-tresnje', 'Sadnice Japanske Tresnje je listopadno drvo poreklom iz Japana, Koreje i Kine. Pripada familiji Rosacea. U svetu je poznata i po nazivima kao što su Azijska ili Orijentalna trešnja.

Predstavlja drvo široke krošnje, visine od 8 do 12m, širine do 5m, vrlo je otporno i dugo traje. Cveta tokom aprila meseca, pre listanja. Cvetovi su roze ili bele boje. Trešnjin cvet je karakterističan po tome što kada pada, svi cvetovi opadaju odjednom.

Japanska trešnja se koristi samo kao ukrasno drvo, nema prehrambenu vrednost iako neki od varijeteta daju tamne plodove – trešnje.

Samo trešnjino drvo zbog svoje veličine traži dosta prostora, traži sunce i ne mnogo plodnu zemlju, i preporučljivo ju je saditi tako da bude usamljeno, da bi došlo do izražaja pri cvetanju. Pored toga što njeni cvetovi tako lepo izgledaju, oni i veoma prijatno mirišu čime privlače pčelice koje ih oprašuju.

U zemlju obavezno umešajte treset i sporootpuštajuće đubrivo.

Sadite na potpuno osunčanim položajima kako bi cvetanje u proleće bilo što ranije. U većoj senci drvo počinje da raste u visinu što umanjuje lepotu.

Evo prečišćene liste i opisa koji spaja estetiku i praktične savete za uzgoj ove prelepe vrste, koristeći sve vaše ključne reči.

## Japanska trešnja: Simbol proleća u vašem vrtu

Kada se pomene ukrasno drvece, prva asocijacija je gotovo uvek japanska tresnja (Prunus serrulata). Poznata po svojim nestvarnim ružičastim cvetovima koji prekrivaju grane pre listanja, ona je centralna figura svakog modernog pejzažnog uređenja.

## Izbor i nabavka sadnica

Kvalitetne sadnice Japanske tresnje su ključ za bujno cvetanje. U rasadnicima se često mogu pronaći i pod nazivom sadnice ukrasne tresnje, a ponuda je raznovrsna – od klasičnih visokih stabala do varijeteta za manje prostore. Ukoliko imate ograničen eksterijer, mini japanska tresnja cena koje je prilagođena hobistima, može biti idealno rešenje za vašu terasu ili mali vrt. Za kupce na severu zemlje, pretraga japanska tresnja sadnice Novi Sad nudi uvid u lokalnu ponudu aklimatizovanih biljaka.

## Sadnja i karakteristike Sadnice Japanske Tresnje

Pravilna Sadnice Japanske Tresnje podrazumeva sunčano mesto i dobro dreniranu zemlju kako bi koren mogao pravilno da se razvija. Iako se sadi prvenstveno zbog cveta, često se postavlja pitanje kakav je plod japanske tresnje; važno je znati da su ovi plodovi sitni, tamni i, za razliku od pitomih sorti, nemaju upotrebnu vrednost u ishrani već su tu isključivo kao deo prirodnog ciklusa biljke.

Bez obzira na to što Sadnice Japanske Tresnje varira u zavisnosti od starosti i visine stabla, ovo je investicija koja se svakog proleća vraća kroz najlepši prirodni spektakl u dvorištu. Sve sadnice ovog tipa zahtevaju minimalno orezivanje, što ih čini savršenim za početnike u baštovanstvu.

Kasni prolećni mrazevi mogu dovesti do izmrzavanja pupoljaka. Što se tiče letnjih temperatura, dobro podnosi suše.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'ukrasno-drvece', 2000::numeric, null::numeric, false, '/sadnice/sadnice-japanske-tresnje.webp', '/sadnice/sadnice-japanske-tresnje-2.webp', array['/sadnice/sadnice-japanske-tresnje-2.webp']::text[], 'in_stock'),
  ('Sadnice Kivija', 'sadnice-kivija', '## Sadnice Kivija sorta Bruno i Hayward

Kivi sadnice se prodaju u paketu 2 ženske sadnice i 1 muška sadnica.

## 1. Odabir sorti (Muško vs. Žensko)

Kivi je uglavnom dvodoma biljka, što znači da postoje odvojene muške i ženske biljke.

• Ženska biljka: Daje plodove (najpoznatija sorta je Hayward i Bruno).
• Muška biljka: Ne daje plodove, ali je neophodna za oprašivanje.
• Pravilo: Na svakih 5 do 8 ženskih biljaka treba vam jedna muška.
• Minimalno se sadi 2 ženske i 1 muška sadnica.

## 2. Idealni uslovi za sadnju Sadnice Kivija

• Pozicija: Sunčano i zaštićeno od jakog vetra (loza je krhka).
• Zemljište: Voli bogato, blago kiselo (pH 5.5–6.5) i dobro drenirano zemljište. Kivi ne podnosi „teška“ zemljišta u kojima se zadržava voda jer koren lako truli.
• Vreme sadnje: Najbolje u rano proleće, čim prođe opasnost od mraza.

## 3. Postavljanje potpore Sadnice Kivija

Kivi raste izuzetno brzo i postaje veoma težak. Neophodna mu je čvrsta konstrukcija (treljaž, pergola ili „T“ konstrukcija).

• Stalci bi trebali biti visoki oko 2 metra.
• Žice moraju biti jake da izdrže težinu grana i obilnog roda.

## 4. Nega i održavanje Sadnice Kivija

• Zalivanje: Kivi je „žedna“ biljka. Tokom leta zemlja mora biti stalno vlažna, ali ne natopljena.
• Đubrenje: Koristite azotna đubriva u rano proleće, a kasnije tokom sezone pređite na balansirana đubriva.
• Rezidba (Ključ uspeha): * Zimska rezidba: Obavlja se dok biljka miruje. Tada se uklanjaju stare grane koje su rodile i proređuju nove.

Letnja rezidba: Služi za kontrolu rasta i omogućavanje suncu da dopre do plodova.

## 5. Izazovi i berba

• Mraz: Mladi izdanci su veoma osetljivi na kasne prolećne mrazeve. Ako se najavi mraz, zaštitite bazu biljke i mlade grane tkaninom.
• Strpljenje: Većina sadnica počinje da rađa tek u 3. ili 4. godini nakon sadnje, dok pun rod dostižu oko 8. godine.
• Berba: Plodovi se beru u kasnu jesen (obično kraj oktobra ili novembar), pre prvih jačih mrazeva. Kivi se bere dok je još tvrd; sazreće i omekšati na sobnoj temperaturi (trik: stavite ga u kesu sa jabukom da brže sazri).
• Sadnice Kivija koje se šalju
• ## Važni saveti za početak

Sistem potpore: Kivi ne može rasti bez „konstrukcije“. Najčešće se koristi T-pergola ili špalir (kao za vinograd, ali znatno jači). Visina potpore treba biti oko 2 metra.

• Dubina sadnje: Sadnica se sadi na istu dubinu na kojoj je bila u saksiji. Nikako je ne zatrpavajte dublje, jer je koren osetljiv na gušenje i truljenje.
• Vreme sadnje: Najbolje je saditi u rano proleće (mart/april) dok biljka još miruje, a opasnost od jakih mrazeva prođe.

Sadnja kivija zahteva planiranje jer je kivi robusna puzavica koja se brzo širi i zahteva snažnu potporu. Razmak direktno zavisi od toga da li sadite u kućnoj varijanti ili planirate veći zasad.

Evo ključnih pravila za optimalan razmak:

## 1. Razmak između sadnica (u redu)

Za standardne sorte poput Hayward (zeleni kivi), preporučeni razmak je:

1 do 2 metara. * Ako imate manje prostora, možete ići na minimalno 0,5 metra, ali računajte na intenzivnije orezivanje svake godine kako se biljke ne bi „ugušile“.

Antioksidansi i vitamin C su dva najbitnija sastojka kivija. Količina vitamina C na 100g kivija je 98mg, što je skoro duplo više nego što je slučaj sa pomorandžom i limunom. Konzumiranjem jednog parčeta kivija, u organizam unesemo više od 80% dnevne doze vitamina C. Preporučuje se konzumiranje kivija ujutru uz doručak.

Sadnice kivija postaju sve popularnije među baštovanima širom Srbije i regiona, zahvaljujući svojoj egzotičnoj prirodi, dekorativnosti i, naravno, ukusnim plodovima bogatim vitaminom C. U ovom tekstu saznaćete sve što je potrebno o uzgoju kivija – od izbora sadnica, preko sadnje, pa sve do pravilne nege.

## Sadnice Kivija

Sadnice Kivija jačaju imuni sistem, snižava visok krvni pritisak, štiti od kancera i raznih alergija i prehlada. Količina vitamina C u kiviju pomaže organizmu da neutrališe slobodne radikale, i tako se naše telo štiti od mnogih bolesti, posebno od onih koje imaju veze sa starenjem. Konzumiranje kivija podmlađuje ćelije u organizmu i generalno čuva zdravlje celog tela.

Preporučuje se upotreba kivija osobama koje puše i unose dosta alkohola, dijabetičarima, osobama sklonim alergijama i prehladama, trudnicama, starim osobama, ženama u menopauzi, osobama koje boluju od katarakte, i osobama sa bolestima imunodeficijencije.

## Kada i kako saditi sadnice kivija?

📅 Idealno vreme za sadnju: proleće ili jesen, kada zemljište nije smrznuto.

Uputstvo za sadnju:

• Iskopajte rupu 40x40x40 cm.
• Dodajte stajnjak ili kompost.
• Posadite sadnicu i obilno zalijte.
• Obezbedite potporu za rast (žica, pergola, stub).

🧑‍🌾 Napomena: Kivi zahteva sunčanu poziciju, zaštićenu od jakog vetra.

## Održavanje i nega kivija

• 🌿 Zalivanje: redovno tokom sušnih perioda.
• ✂️ Rezidba: važna za formiranje biljke i bolji prinos.
• 🌸 Đubrenje: 2–3 puta godišnje organskim đubrivima.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Pogledajte celi asortiman sadnica Tropskog Voća.', 'tropsko-i-egzoticno-voce', 1500::numeric, 1200::numeric, false, '/sadnice/sadnice-kivija.webp', '/sadnice/sadnice-kivija-2.webp', array['/sadnice/sadnice-kivija-2.webp']::text[], 'in_stock'),
  ('Sibirski Limun', 'sibirski-limun', '## Sibirski Limun (Poncirus trifoliata) – Otporan, Dekorativan i Lekovit!

Sibirski limun (Poncirus trifoliata) je jedinstvena i izuzetno otporna citrusna biljka, poznata po tome što uspeva čak i u hladnijim krajevima Srbije gde obični limun ne može da opstane. Ova biljka potiče iz Azije, a odlikuje se izuzetnom izdržljivošću, dekorativnim izgledom i plodovima koji imaju lekovita svojstva.

Naše sadnice sibirskog limuna su zdrave, dobro razvijene i spremne za sadnju na otvorenom terenu, u saksijama ili kao ukrasne žive ograde.

## 🌿 Osobine sibirskog limuna:

• Iznimno otporan na mraz (do -25°C)
• Pogodan za sadnju u svim delovima Srbije
• Raste kao grm ili manje drvo visine 2–3 metra
• Ima oštre trnje i dekorativne zelene listove
• U proleće daje bele mirisne cvetove, a u jesen male žute plodove

## 🍋 Plodovi – mali, ali moćni

Plod sibirskog limuna je manji od običnog limuna, okrugao i žut. Iako ima gorak ukus, izuzetno je bogat vitaminom C i antioksidansima. Koristi se u narodnoj medicini za:

• jačanje imuniteta
• snižavanje krvnog pritiska
• poboljšanje varenja
• pripremu čajeva, tinktura i prirodnih melema

Od plodova se može praviti i marmelada, liker ili aromatični sirup.

## 🌱 Sadnja i nega:

• Sadnja se obavlja u jesen ili rano proleće
• Najbolje uspeva na sunčanim, zaklonjenim mestima
• Tlo treba biti rastresito, dobro drenirano
• Zalivanje umereno – ne voli previše vlage
• Redovno orezivanje podstiče grananje i oblik grma

Sibirski limun može se gajiti i kao ukrasna živa ograda, jer svojim trnjem pruža prirodnu zaštitu, a pritom izgleda vrlo atraktivno tokom cele godine.

## 💧 Prednosti naših sadnica sibirskog limuna:

✅ Zdrave i kvalitetne sadnice, spremne za sadnju✅ Izuzetna otpornost na mraz i bolesti✅ Mogućnost gajenja na otvorenom u svim krajevima Srbije✅ Dekorativna i korisna biljka✅ Brza dostava i stručni savet uz svaku kupovinu

## 🌸 Prirodna lepota i zdravlje u vašem dvorištu

Sibirski limun je savršen izbor za sve koji žele da ulepšaju svoje dvorište i ujedno uživaju u prirodnim, lekovitim plodovima. Zahvaljujući svojoj otpornosti i jednostavnom održavanju, ovo je biljka koju može da gaji svako – čak i bez mnogo iskustva!

Naručite sadnice sibirskog limuna već danas i oplemenite svoj vrt ovom posebnom, zimootpornom vrstom citrusa! 🍋🌿

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Pogledajte celi asortiman sadnica Tropskog Voća.', 'tropsko-i-egzoticno-voce', 700::numeric, 500::numeric, false, '/sadnice/sibirski-limun.webp', '/sadnice/sibirski-limun-2.webp', array['/sadnice/sibirski-limun-2.webp']::text[], 'in_stock'),
  ('Ruža Stablašica Bela Padajuća', 'ruza-stablasica-bela-padajuca', 'Kuglasta Stablašica je svakako kraljica bašte. Svojom specifičnošću, dekorativnošću i izuzetnom lepotom dominiraju svakim prostorom u kom se nađu. Mogu se saditi pojedinačno, u redovima ili u kombinaciji sa poleglim četinarima ili niskim šimširom, patuljastim ružama ili polijantama pri čemu stablašica zauzima centralnu poziciju. Veoma su pogodne za sadnju u vrtovima ali i u urbanim prostorima, u saksijama, na terasama, ispred reprezentativnih ulaza, lokala.

SADNJA RUŽA STABLAŠICA sadnice Ruža Stablašica Bela Padajuća

Izvaditi ruže iz kese u kojoj su bile zapakovane

Iskopajte rupu 40x40x40cm okvirno.

Tako pripremljenu sadnicu postaviti na sredinu rupe, ravnomemo rasporediti koren i potom vratiti zemlju u rupu, vodeći računa da mesto kalemljenja bude 2-3 cm ispod nivoa zemlje.

ĐUBRENJE RUŽA:

Fosforno đubrivo je dobro za sve ruže pa i ruže stablašice.

Rastvori se jedna šaka (ili jedna supena kašika) na 6L vode i tim rastvorom se ruže zalivaju jednom mesecno. 6L rastvora je dovoljno za 6 ruza. Znači litar po ruži.

Kada ih posadite zalivajte ih često da se ne osuše dok se ne prime lepo.

Nega ruža se sastoji u okopavanju, prihrani, zaštiti od bolesti i štetočina (prskanju) i letnjoj rezidbi.

OREZIVANJE STABLAŠICE Ruža Stablašica Bela Padajuća

Kod kuglastih stablašica već u prvoj godini počinjete sa orezivanjem. Precvetale cvetove tokom sezone redovno uklanjajte.

Da sneg ne bi polomio stablo, u jesen se kuglaste forme orezuju kao čajevke. U proleće se uklanjaju oštećene, izmrzle, osušene grane i grane koje se razvijaju prema sredini bokora. Glavne mladice se skraćuju na 20 do 25 cm, a bočne za trećinu.

Kod padajućih formi ruža samo se uklanjaju stare grane.

Mladice iz te sezone ne bi trebalo orezivati. Grane skratite na pola. U toku leta odstranjuju se precvetali cvetovi, ispod vršnih listova. Nakon nekoliko godina počinje se sa podmlađivanjem i uklanjanjem starih grana.

Kao što i sami vidite, orezivanje je obavezno kod svih vrsta ruža. Pored toga važno je da redovno okopavate zemlju oko njih, a ne da dozvolite da rastu u korovu. Prihranjujte ih bar dva puta godišnje.

Ruže stablašice ne zahtevaju drugačiju negu u odnosu na ostale vrste ruža, osim što je potrebno:

– krošnju ruže stablašice zaštititi preko zime (papirom, najlonom, jutenom vrećom i sl.) kako se ne bi smrznula

– osigurati potporu (štap zabijen u zemlju) kako bi ruže stablašice zaštitili od lomljenja (usled vetra, težine krošnje i sl.).

Kuglasta Stablašica – visina kalema je na 1,2m.

Sadnica je dvogodišnja.

Širina krošnje oko 70cm, okrugle krošnje.', 'ruze-stablasice', 800::numeric, null::numeric, false, '/sadnice/ruza-stablasica-bela-padajuca.webp', null, '{}'::text[], 'in_stock'),
  ('Ruža Stablašica Kajzer', 'ruza-stablasica-kajzer', 'Ruža Stablašica Kajzer je svakako kraljica bašte. Svojom specifičnošću, dekorativnošću i izuzetnom lepotom dominiraju svakim prostorom u kom se nađu. Mogu se saditi pojedinačno, u redovima ili u kombinaciji sa poleglim četinarima ili niskim šimširom, patuljastim ružama ili polijantama pri čemu stablašica zauzima centralnu poziciju. Veoma su pogodne za sadnju u vrtovima ali i u urbanim prostorima, u saksijama, na terasama, ispred reprezentativnih ulaza, lokala.

SADNJA RUŽA STABLAŠICA Ruža Stablašica Kajzer :

Izvaditi ruže iz kese u kojoj su bile zapakovane

Iskopajte rupu 40x40x40cm okvirno.

Tako pripremljenu sadnicu postaviti na sredinu rupe, ravnomemo rasporediti koren i potom vratiti zemlju u rupu, vodeći računa da mesto kalemljenja bude 2-3 cm ispod nivoa zemlje.

ĐUBRENJE RUŽA Ruža Stablašica Kajzer

Fosforno đubrivo je dobro za sve ruže pa i ruže stablašice.

Rastvori se jedna šaka (ili jedna supena kašika) na 6L vode i tim rastvorom se ruže zalivaju jednom mesecno. 6L rastvora je dovoljno za 6 ruza. Znači litar po ruži.

Kada ih posadite zalivajte ih često da se ne osuše dok se ne prime lepo.

Nega ruža se sastoji u okopavanju, prihrani, zaštiti od bolesti i štetočina (prskanju) i letnjoj rezidbi.

OREZIVANJE STABLAŠICA Ruža Stablašica Kajzer

Kod kuglastih stablašica već u prvoj godini počinjete sa orezivanjem. Precvetale cvetove tokom sezone redovno uklanjajte.

Da sneg ne bi polomio stablo, u jesen se kuglaste forme orezuju kao čajevke. U proleće se uklanjaju oštećene, izmrzle, osušene grane i grane koje se razvijaju prema sredini bokora. Glavne mladice se skraćuju na 20 do 25 cm, a bočne za trećinu.

Kod padajućih formi ruža samo se uklanjaju stare grane.

Mladice iz te sezone ne bi trebalo orezivati. Grane skratite na pola. U toku leta odstranjuju se precvetali cvetovi, ispod vršnih listova. Nakon nekoliko godina počinje se sa podmlađivanjem i uklanjanjem starih grana.

Kao što i sami vidite, orezivanje je obavezno kod svih vrsta ruža. Pored toga važno je da redovno okopavate zemlju oko njih, a ne da dozvolite da rastu u korovu. Prihranjujte ih bar dva puta godišnje.

Ruže stablašice ne zahtevaju drugačiju negu u odnosu na ostale vrste ruža, osim što je potrebno:

– krošnju ruže stablašice zaštititi preko zime (papirom, najlonom, jutenom vrećom i sl.) kako se ne bi smrznula

– osigurati potporu (štap zabijen u zemlju) kako bi ruže stablašice zaštitili od lomljenja (usled vetra, težine krošnje i sl.).

Kuglasta Stablašica – visina kalema je na 1,2m.

Sadnica je dvogodišnja.

Širina krošnje oko 70cm, okrugle krošnje.', 'ruze-stablasice', 800::numeric, null::numeric, false, '/sadnice/ruza-stablasica-kajzer.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Ruže Stablašice -Landora-Žuta', 'sadnice-ruze-stablasice-landora-zuta', 'Sadnice Ruže Stablašice -Landora-Žuta je svakako kraljica bašte. Svojom specifičnošću, dekorativnošću i izuzetnom lepotom dominiraju svakim prostorom u kom se nađu. Mogu se saditi pojedinačno, u redovima ili u kombinaciji sa poleglim četinarima ili niskim šimširom, patuljastim ružama ili polijantama pri čemu stablašica zauzima centralnu poziciju. Veoma su pogodne za sadnju u vrtovima ali i u urbanim prostorima, u saksijama, na terasama, ispred reprezentativnih ulaza, lokala.

SADNJA RUŽA STABLAŠICA

## Sadnice Ruže Stablašice -Landora-Žuta

Izvaditi ruže iz kese u kojoj su bile zapakovane

Iskopajte rupu 40x40x40cm okvirno.

Tako pripremljenu sadnicu postaviti na sredinu rupe, ravnomemo rasporediti koren i potom vratiti zemlju u rupu, vodeći računa da mesto kalemljenja bude 2-3 cm ispod nivoa zemlje.

ĐUBRENJE RUŽA:

Fosforno đubrivo je dobro za sve ruže pa i ruže stablašice.

Rastvori se jedna šaka (ili jedna supena kašika) na 6L vode i tim rastvorom se ruže zalivaju jednom mesecno. 6L rastvora je dovoljno za 6 ruza. Znači litar po ruži.

Kada ih posadite zalivajte ih često da se ne osuše dok se ne prime lepo.

Nega ruža se sastoji u okopavanju, prihrani, zaštiti od bolesti i štetočina (prskanju) i letnjoj rezidbi.

OREZIVANJE STABLAŠICA

Kod kuglastih stablašica već u prvoj godini počinjete sa orezivanjem. Precvetale cvetove tokom sezone redovno uklanjajte.

Da sneg ne bi polomio stablo, u jesen se kuglaste forme orezuju kao čajevke. U proleće se uklanjaju oštećene, izmrzle, osušene grane i grane koje se razvijaju prema sredini bokora. Glavne mladice se skraćuju na 20 do 25 cm, a bočne za trećinu.

Kod padajućih formi ruža samo se uklanjaju stare grane.

Mladice iz te sezone ne bi trebalo orezivati. Grane skratite na pola. U toku leta odstranjuju se precvetali cvetovi, ispod vršnih listova. Nakon nekoliko godina počinje se sa podmlađivanjem i uklanjanjem starih grana.

Kao što i sami vidite, orezivanje je obavezno kod svih vrsta ruža. Pored toga važno je da redovno okopavate zemlju oko njih, a ne da dozvolite da rastu u korovu. Prihranjujte ih bar dva puta godišnje.

Ruže stablašice ne zahtevaju drugačiju negu u odnosu na ostale vrste ruža, osim što je potrebno:

– krošnju ruže stablašice zaštititi preko zime (papirom, najlonom, jutenom vrećom i sl.) kako se ne bi smrznula

– osigurati potporu (štap zabijen u zemlju) kako bi ruže stablašice zaštitili od lomljenja (usled vetra, težine krošnje i sl.).

Kuglasta Stablašica – visina kalema je na 1,2m.

Sadnica je dvogodišnja.

Širina krošnje oko 70cm, okrugle krošnje.', 'ruze-stablasice', 800::numeric, null::numeric, false, '/sadnice/sadnice-ruze-stablasice-landora-zuta.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Ruže Stablašice -Skarlet padajuća', 'sadnice-ruze-stablasice-skarlet-padajuca', 'Sadnice Ruže Stablašice -Skarlet padajuća je svakako kraljica bašte. Svojom specifičnošću, dekorativnošću i izuzetnom lepotom dominiraju svakim prostorom u kom se nađu. Mogu se saditi pojedinačno, u redovima ili u kombinaciji sa poleglim četinarima ili niskim šimširom, patuljastim ružama ili polijantama pri čemu stablašica zauzima centralnu poziciju. Veoma su pogodne za sadnju u vrtovima ali i u urbanim prostorima, u saksijama, na terasama, ispred reprezentativnih ulaza, lokala.

SADNJA RUŽA STABLAŠICA:

Izvaditi ruže iz kese u kojoj su bile zapakovane

Iskopajte rupu 40x40x40cm okvirno.

Tako pripremljenu sadnicu postaviti na sredinu rupe, ravnomemo rasporediti koren i potom vratiti zemlju u rupu, vodeći računa da mesto kalemljenja bude 2-3 cm ispod nivoa zemlje.

ĐUBRENJE RUŽA:

Fosforno đubrivo je dobro za sve ruže pa i ruže stablašice.

Rastvori se jedna šaka (ili jedna supena kašika) na 6L vode i tim rastvorom se ruže zalivaju jednom mesecno. 6L rastvora je dovoljno za 6 ruza. Znači litar po ruži.

Kada ih posadite zalivajte ih često da se ne osuše dok se ne prime lepo.

Nega ruža se sastoji u okopavanju, prihrani, zaštiti od bolesti i štetočina (prskanju) i letnjoj rezidbi.

OREZIVANJE STABLAŠICA

Kod kuglastih stablašica već u prvoj godini počinjete sa orezivanjem. Precvetale cvetove tokom sezone redovno uklanjajte.

Da sneg ne bi polomio stablo, u jesen se kuglaste forme orezuju kao čajevke. U proleće se uklanjaju oštećene, izmrzle, osušene grane i grane koje se razvijaju prema sredini bokora. Glavne mladice se skraćuju na 20 do 25 cm, a bočne za trećinu.

Kod padajućih formi ruža samo se uklanjaju stare grane.

Mladice iz te sezone ne bi trebalo orezivati. Grane skratite na pola. U toku leta odstranjuju se precvetali cvetovi, ispod vršnih listova. Nakon nekoliko godina počinje se sa podmlađivanjem i uklanjanjem starih grana.

Kao što i sami vidite, orezivanje je obavezno kod svih vrsta ruža. Pored toga važno je da redovno okopavate zemlju oko njih, a ne da dozvolite da rastu u korovu. Prihranjujte ih bar dva puta godišnje.

Sadnice Ruže Stablašice -Skarlet padajuća

Ruže stablašice ne zahtevaju drugačiju negu u odnosu na ostale vrste ruža, osim što je potrebno:

– krošnju ruže stablašice zaštititi preko zime (papirom, najlonom, jutenom vrećom i sl.) kako se ne bi smrznula

– osigurati potporu (štap zabijen u zemlju) kako bi ruže stablašice zaštitili od lomljenja (usled vetra, težine krošnje i sl.).

Kuglasta Stablašica – visina kalema je na 1,2m.

Sadnica je dvogodišnja.

Širina krošnje oko 70cm, okrugle krošnje.', 'ruze-stablasice', 800::numeric, null::numeric, false, '/sadnice/sadnice-ruze-stablasice-skarlet-padajuca.webp', null, '{}'::text[], 'in_stock'),
  ('Ruža Stablašica -Rozarijum padajuća', 'ruza-stablasica-rozarijum-padajuca', 'Sadnice Ruže Stablašice -Rozarijum padajuća je svakako kraljica bašte. Svojom specifičnošću, dekorativnošću i izuzetnom lepotom dominiraju svakim prostorom u kom se nađu. Mogu se saditi pojedinačno, u redovima ili u kombinaciji sa poleglim četinarima ili niskim šimširom, patuljastim ružama ili polijantama pri čemu stablašica zauzima centralnu poziciju. Veoma su pogodne za sadnju u vrtovima ali i u urbanim prostorima, u saksijama, na terasama, ispred reprezentativnih ulaza, lokala.

SADNJA RUŽA STABLAŠICA:

Izvaditi ruže iz kese u kojoj su bile zapakovane

Iskopajte rupu 40x40x40cm okvirno.

Tako pripremljenu sadnicu postaviti na sredinu rupe, ravnomemo rasporediti koren i potom vratiti zemlju u rupu, vodeći računa da mesto kalemljenja bude 2-3 cm ispod nivoa zemlje.

ĐUBRENJE RUŽA:

Fosforno đubrivo je dobro za sve ruže pa i ruže stablašice.

Rastvori se jedna šaka (ili jedna supena kašika) na 6L vode i tim rastvorom se ruže zalivaju jednom mesecno. 6L rastvora je dovoljno za 6 ruza. Znači litar po ruži.

Kada ih posadite zalivajte ih često da se ne osuše dok se ne prime lepo.

Nega ruža se sastoji u okopavanju, prihrani, zaštiti od bolesti i štetočina (prskanju) i letnjoj rezidbi.

OREZIVANJE STABLAŠICA

Kod kuglastih stablašica već u prvoj godini počinjete sa orezivanjem. Precvetale cvetove tokom sezone redovno uklanjajte.

Da sneg ne bi polomio stablo, u jesen se kuglaste forme orezuju kao čajevke. U proleće se uklanjaju oštećene, izmrzle, osušene grane i grane koje se razvijaju prema sredini bokora. Glavne mladice se skraćuju na 20 do 25 cm, a bočne za trećinu.

Kod padajućih formi ruža samo se uklanjaju stare grane.

Mladice iz te sezone ne bi trebalo orezivati. Grane skratite na pola. U toku leta odstranjuju se precvetali cvetovi, ispod vršnih listova. Nakon nekoliko godina počinje se sa podmlađivanjem i uklanjanjem starih grana.

Kao što i sami vidite, orezivanje je obavezno kod svih vrsta ruža. Pored toga važno je da redovno okopavate zemlju oko njih, a ne da dozvolite da rastu u korovu. Prihranjujte ih bar dva puta godišnje.

Ruža Stablašica -Rozarijum padajuća

Ruža Stablašica -Rozarijum padajuća ne zahtevaju drugačiju negu u odnosu na ostale vrste ruža, osim što je potrebno:

– krošnju ruže stablašice zaštititi preko zime (papirom, najlonom, jutenom vrećom i sl.) kako se ne bi smrznula

– osigurati potporu (štap zabijen u zemlju) kako bi ruže stablašice zaštitili od lomljenja (usled vetra, težine krošnje i sl.).

Kuglasta Stablašica – visina kalema je na 1,2m.

Sadnica je dvogodišnja.

Širina krošnje oko 70cm, okrugle krošnje.', 'ruze-stablasice', 800::numeric, null::numeric, false, '/sadnice/ruza-stablasica-rozarijum-padajuca.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Ruže Stablašice -Narandžasta', 'sadnice-ruze-stablasice-narandzasta', 'Sadnice Ruže Stablašice -Narandžasta je svakako kraljica bašte. Svojom specifičnošću, dekorativnošću i izuzetnom lepotom dominiraju svakim prostorom u kom se nađu. Mogu se saditi pojedinačno, u redovima ili u kombinaciji sa poleglim četinarima ili niskim šimširom, patuljastim ružama ili polijantama pri čemu stablašica zauzima centralnu poziciju. Veoma su pogodne za sadnju u vrtovima ali i u urbanim prostorima, u saksijama, na terasama, ispred reprezentativnih ulaza, lokala.

SADNJA RUŽA STABLAŠICA:

Izvaditi ruže iz kese u kojoj su bile zapakovane

Iskopajte rupu 40x40x40cm okvirno.

Tako pripremljenu sadnicu postaviti na sredinu rupe, ravnomemo rasporediti koren i potom vratiti zemlju u rupu, vodeći računa da mesto kalemljenja bude 2-3 cm ispod nivoa zemlje.

ĐUBRENJE RUŽA:

Fosforno đubrivo je dobro za sve ruže pa i ruže stablašice.

Rastvori se jedna šaka (ili jedna supena kašika) na 6L vode i tim rastvorom se ruže zalivaju jednom mesecno. 6L rastvora je dovoljno za 6 ruza. Znači litar po ruži.

Kada ih posadite zalivajte ih često da se ne osuše dok se ne prime lepo.

Nega ruža se sastoji u okopavanju, prihrani, zaštiti od bolesti i štetočina (prskanju) i letnjoj rezidbi.

OREZIVANJE STABLAŠICA

Kod kuglastih stablašica već u prvoj godini počinjete sa orezivanjem. Precvetale cvetove tokom sezone redovno uklanjajte.

Da sneg ne bi polomio stablo, u jesen se kuglaste forme orezuju kao čajevke. U proleće se uklanjaju oštećene, izmrzle, osušene grane i grane koje se razvijaju prema sredini bokora. Glavne mladice se skraćuju na 20 do 25 cm, a bočne za trećinu.

Kod padajućih formi ruža samo se uklanjaju stare grane.

Mladice iz te sezone ne bi trebalo orezivati. Grane skratite na pola. U toku leta odstranjuju se precvetali cvetovi, ispod vršnih listova. Nakon nekoliko godina počinje se sa podmlađivanjem i uklanjanjem starih grana.

Kao što i sami vidite, orezivanje je obavezno kod svih vrsta ruža. Pored toga važno je da redovno okopavate zemlju oko njih, a ne da dozvolite da rastu u korovu. Prihranjujte ih bar dva puta godišnje.

## Sadnice Ruže Stablašice -Narandžasta

Ruže stablašice ne zahtevaju drugačiju negu u odnosu na ostale vrste ruža, osim što je potrebno:

– krošnju ruže stablašice zaštititi preko zime (papirom, najlonom, jutenom vrećom i sl.) kako se ne bi smrznula

– osigurati potporu (štap zabijen u zemlju) kako bi ruže stablašice zaštitili od lomljenja (usled vetra, težine krošnje i sl.).

Kuglasta Stablašica – visina kalema je na 1,2m.

Sadnica je dvogodišnja.

Širina krošnje oko 70cm, okrugle krošnje.', 'ruze-stablasice', 800::numeric, null::numeric, false, '/sadnice/sadnice-ruze-stablasice-narandzasta.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Ruže Stablašice -Akito Bela', 'akito-bela', 'Kuglasta Stablašica je svakako kraljica bašte. Svojom specifičnošću, dekorativnošću i izuzetnom lepotom dominiraju svakim prostorom u kom se nađu. Mogu se saditi pojedinačno, u redovima ili u kombinaciji sa poleglim četinarima ili niskim šimširom, patuljastim ružama ili polijantama pri čemu stablašica zauzima centralnu poziciju. Veoma su pogodne za sadnju u vrtovima ali i u urbanim prostorima, u saksijama, na terasama, ispred reprezentativnih ulaza, lokala.

SADNJA RUŽA STABLAŠICA:

Izvaditi ruže iz kese u kojoj su bile zapakovane

Iskopajte rupu 40x40x40cm okvirno.

Tako pripremljenu sadnicu postaviti na sredinu rupe, ravnomemo rasporediti koren i potom vratiti zemlju u rupu, vodeći računa da mesto kalemljenja bude 2-3 cm ispod nivoa zemlje.

ĐUBRENJE RUŽA:

Fosforno đubrivo je dobro za sve ruže pa i ruže stablašice.

Rastvori se jedna šaka (ili jedna supena kašika) na 6L vode i tim rastvorom se ruže zalivaju jednom mesecno. 6L rastvora je dovoljno za 6 ruza. Znači litar po ruži.

Kada ih posadite zalivajte ih često da se ne osuše dok se ne prime lepo.

Nega ruža se sastoji u okopavanju, prihrani, zaštiti od bolesti i štetočina (prskanju) i letnjoj rezidbi.

OREZIVANJE STABLAŠICA

Kod kuglastih stablašica već u prvoj godini počinjete sa orezivanjem. Precvetale cvetove tokom sezone redovno uklanjajte.

Da sneg ne bi polomio stablo, u jesen se kuglaste forme orezuju kao čajevke. U proleće se uklanjaju oštećene, izmrzle, osušene grane i grane koje se razvijaju prema sredini bokora. Glavne mladice se skraćuju na 20 do 25 cm, a bočne za trećinu.

Kod padajućih formi ruža samo se uklanjaju stare grane.

Mladice iz te sezone ne bi trebalo orezivati. Grane skratite na pola. U toku leta odstranjuju se precvetali cvetovi, ispod vršnih listova. Nakon nekoliko godina počinje se sa podmlađivanjem i uklanjanjem starih grana.

Kao što i sami vidite, orezivanje je obavezno kod svih vrsta ruža. Pored toga važno je da redovno okopavate zemlju oko njih, a ne da dozvolite da rastu u korovu. Prihranjujte ih bar dva puta godišnje.

Ruže stablašice ne zahtevaju drugačiju negu u odnosu na ostale vrste ruža, osim što je potrebno:

– krošnju ruže stablašice zaštititi preko zime (papirom, najlonom, jutenom vrećom i sl.) kako se ne bi smrznula

– osigurati potporu (štap zabijen u zemlju) kako bi ruže stablašice zaštitili od lomljenja (usled vetra, težine krošnje i sl.).

Kuglasta Stablašica – visina kalema je na 1,2m.

Sadnica je dvogodišnja.

Širina krošnje oko 70cm, okrugle krošnje.', 'ruze-stablasice', 800::numeric, null::numeric, false, '/sadnice/akito-bela.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Ruže Stablašice -Crveno-Zuta', 'crveno-zuta', 'Kuglasta Stablašica je svakako kraljica bašte. Svojom specifičnošću, dekorativnošću i izuzetnom lepotom dominiraju svakim prostorom u kom se nađu. Mogu se saditi pojedinačno, u redovima ili u kombinaciji sa poleglim četinarima ili niskim šimširom, patuljastim ružama ili polijantama pri čemu stablašica zauzima centralnu poziciju. Veoma su pogodne za sadnju u vrtovima ali i u urbanim prostorima, u saksijama, na terasama, ispred reprezentativnih ulaza, lokala.

SADNJA RUŽA STABLAŠICA:

Izvaditi ruže iz kese u kojoj su bile zapakovane

Iskopajte rupu 40x40x40cm okvirno.

Tako pripremljenu sadnicu postaviti na sredinu rupe, ravnomemo rasporediti koren i potom vratiti zemlju u rupu, vodeći računa da mesto kalemljenja bude 2-3 cm ispod nivoa zemlje.

ĐUBRENJE RUŽA:

Fosforno đubrivo je dobro za sve ruže pa i ruže stablašice.

Rastvori se jedna šaka (ili jedna supena kašika) na 6L vode i tim rastvorom se ruže zalivaju jednom mesecno. 6L rastvora je dovoljno za 6 ruza. Znači litar po ruži.

Kada ih posadite zalivajte ih često da se ne osuše dok se ne prime lepo.

Nega ruža se sastoji u okopavanju, prihrani, zaštiti od bolesti i štetočina (prskanju) i letnjoj rezidbi.

OREZIVANJE STABLAŠICA

Kod kuglastih stablašica već u prvoj godini počinjete sa orezivanjem. Precvetale cvetove tokom sezone redovno uklanjajte.

Da sneg ne bi polomio stablo, u jesen se kuglaste forme orezuju kao čajevke. U proleće se uklanjaju oštećene, izmrzle, osušene grane i grane koje se razvijaju prema sredini bokora. Glavne mladice se skraćuju na 20 do 25 cm, a bočne za trećinu.

Kod padajućih formi ruža samo se uklanjaju stare grane.

Mladice iz te sezone ne bi trebalo orezivati. Grane skratite na pola. U toku leta odstranjuju se precvetali cvetovi, ispod vršnih listova. Nakon nekoliko godina počinje se sa podmlađivanjem i uklanjanjem starih grana.

Kao što i sami vidite, orezivanje je obavezno kod svih vrsta ruža. Pored toga važno je da redovno okopavate zemlju oko njih, a ne da dozvolite da rastu u korovu. Prihranjujte ih bar dva puta godišnje.

Ruže stablašice ne zahtevaju drugačiju negu u odnosu na ostale vrste ruža, osim što je potrebno:

– krošnju ruže stablašice zaštititi preko zime (papirom, najlonom, jutenom vrećom i sl.) kako se ne bi smrznula

– osigurati potporu (štap zabijen u zemlju) kako bi ruže stablašice zaštitili od lomljenja (usled vetra, težine krošnje i sl.).

Kuglasta Stablašica – visina kalema je na 1,2m.

Sadnica je dvogodišnja.

Širina krošnje oko 70cm, okrugle krošnje.', 'ruze-stablasice', 800::numeric, null::numeric, false, '/sadnice/crveno-zuta.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Ruže Stablašice -Osirija', 'osirija', 'Kuglasta Stablašica je svakako kraljica bašte. Svojom specifičnošću, dekorativnošću i izuzetnom lepotom dominiraju svakim prostorom u kom se nađu. Mogu se saditi pojedinačno, u redovima ili u kombinaciji sa poleglim četinarima ili niskim šimširom, patuljastim ružama ili polijantama pri čemu stablašica zauzima centralnu poziciju. Veoma su pogodne za sadnju u vrtovima ali i u urbanim prostorima, u saksijama, na terasama, ispred reprezentativnih ulaza, lokala.

SADNJA RUŽA STABLAŠICA:

Izvaditi ruže iz kese u kojoj su bile zapakovane

Iskopajte rupu 40x40x40cm okvirno.

Tako pripremljenu sadnicu postaviti na sredinu rupe, ravnomemo rasporediti koren i potom vratiti zemlju u rupu, vodeći računa da mesto kalemljenja bude 2-3 cm ispod nivoa zemlje.

ĐUBRENJE RUŽA:

Fosforno đubrivo je dobro za sve ruže pa i ruže stablašice.

Rastvori se jedna šaka (ili jedna supena kašika) na 6L vode i tim rastvorom se ruže zalivaju jednom mesecno. 6L rastvora je dovoljno za 6 ruza. Znači litar po ruži.

Kada ih posadite zalivajte ih često da se ne osuše dok se ne prime lepo.

Nega ruža se sastoji u okopavanju, prihrani, zaštiti od bolesti i štetočina (prskanju) i letnjoj rezidbi.

OREZIVANJE STABLAŠICA

Kod kuglastih stablašica već u prvoj godini počinjete sa orezivanjem. Precvetale cvetove tokom sezone redovno uklanjajte.

Da sneg ne bi polomio stablo, u jesen se kuglaste forme orezuju kao čajevke. U proleće se uklanjaju oštećene, izmrzle, osušene grane i grane koje se razvijaju prema sredini bokora. Glavne mladice se skraćuju na 20 do 25 cm, a bočne za trećinu.

Kod padajućih formi ruža samo se uklanjaju stare grane.

Mladice iz te sezone ne bi trebalo orezivati. Grane skratite na pola. U toku leta odstranjuju se precvetali cvetovi, ispod vršnih listova. Nakon nekoliko godina počinje se sa podmlađivanjem i uklanjanjem starih grana.

Kao što i sami vidite, orezivanje je obavezno kod svih vrsta ruža. Pored toga važno je da redovno okopavate zemlju oko njih, a ne da dozvolite da rastu u korovu. Prihranjujte ih bar dva puta godišnje.

Ruže stablašice ne zahtevaju drugačiju negu u odnosu na ostale vrste ruža, osim što je potrebno:

– krošnju ruže stablašice zaštititi preko zime (papirom, najlonom, jutenom vrećom i sl.) kako se ne bi smrznula

– osigurati potporu (štap zabijen u zemlju) kako bi ruže stablašice zaštitili od lomljenja (usled vetra, težine krošnje i sl.).

Kuglasta Stablašica – visina kalema je na 1,2m.

Sadnica je dvogodišnja.

Širina krošnje oko 70cm, okrugle krošnje.', 'ruze-stablasice', 800::numeric, null::numeric, false, '/sadnice/osirija.webp', null, '{}'::text[], 'in_stock'),
  ('Ruža Stablašica Nina Vejbl', 'ruza-stablasica-nina-vejbl', 'Ruža Stablašica Nina Vejbl je svakako kraljica bašte. Svojom specifičnošću, dekorativnošću i izuzetnom lepotom dominiraju svakim prostorom u kom se nađu. Mogu se saditi pojedinačno, u redovima ili u kombinaciji sa poleglim četinarima ili niskim šimširom, patuljastim ružama ili polijantama pri čemu stablašica zauzima centralnu poziciju. Veoma su pogodne za sadnju u vrtovima ali i u urbanim prostorima, u saksijama, na terasama, ispred reprezentativnih ulaza, lokala.

SADNJA RUŽA STABLAŠICA Ruža Stablašica Nina Vejbl

Izvaditi ruže iz kese u kojoj su bile zapakovane

Iskopajte rupu 40x40x40cm okvirno.

Tako pripremljenu sadnicu postaviti na sredinu rupe, ravnomemo rasporediti koren i potom vratiti zemlju u rupu, vodeći računa da mesto kalemljenja bude 2-3 cm ispod nivoa zemlje.

ĐUBRENJE RUŽA:

Fosforno đubrivo je dobro za sve ruže pa i ruže stablašice.

Rastvori se jedna šaka (ili jedna supena kašika) na 6L vode i tim rastvorom se ruže zalivaju jednom mesecno. 6L rastvora je dovoljno za 6 ruza. Znači litar po ruži.

Kada ih posadite zalivajte ih često da se ne osuše dok se ne prime lepo.

Nega ruža se sastoji u okopavanju, prihrani, zaštiti od bolesti i štetočina (prskanju) i letnjoj rezidbi.

OREZIVANJE STABLAŠICA

Kod kuglastih stablašica već u prvoj godini počinjete sa orezivanjem. Precvetale cvetove tokom sezone redovno uklanjajte.

Da sneg ne bi polomio stablo, u jesen se kuglaste forme orezuju kao čajevke. U proleće se uklanjaju oštećene, izmrzle, osušene grane i grane koje se razvijaju prema sredini bokora. Glavne mladice se skraćuju na 20 do 25 cm, a bočne za trećinu.

Kod padajućih formi ruža samo se uklanjaju stare grane.

Mladice iz te sezone ne bi trebalo orezivati. Grane skratite na pola. U toku leta odstranjuju se precvetali cvetovi, ispod vršnih listova. Nakon nekoliko godina počinje se sa podmlađivanjem i uklanjanjem starih grana.

Kao što i sami vidite, orezivanje je obavezno kod svih vrsta ruža. Pored toga važno je da redovno okopavate zemlju oko njih, a ne da dozvolite da rastu u korovu. Prihranjujte ih bar dva puta godišnje.

Ruže stablašice ne zahtevaju drugačiju negu u odnosu na ostale vrste ruža, osim što je potrebno:

– krošnju ruže stablašice zaštititi preko zime (papirom, najlonom, jutenom vrećom i sl.) kako se ne bi smrznula

– osigurati potporu (štap zabijen u zemlju) kako bi ruže stablašice zaštitili od lomljenja (usled vetra, težine krošnje i sl.).

Kuglasta Stablašica – visina kalema je na 1,2m.

Sadnica je dvogodišnja.

Širina krošnje oko 70cm, okrugle krošnje.', 'ruze-stablasice', 800::numeric, null::numeric, false, '/sadnice/ruza-stablasica-nina-vejbl.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Lovor višnje', 'sadnice-lovor-visnje', 'Sadnice Lovor Višnje(Prunus laurocerasus) – Savršena Živa Ograda i Smaragdno Zelenilo Tokom Cele Godine

Lovor višnja je neprikosnoveni favorit moderne hortikulture kada je u pitanju formiranje guste, neprozirne i elegantne žive ograde. Sa svojim krupnim, sjajnim, kožastim listovima koji zadržavaju intenzivnu smaragdno zelenu boju i tokom najhladnijih zimskih dana, ova biljka pruža potpunu privatnost, štiti od vetra, prašine i buke, te svakom dvorištu daje luksuzan izgled.

Bilo da planirate živu ogradu visoke gustine, pojedinačne dekorativne žbunove ili oblikovane zelene forme, lovor višnja je najpouzdaniji izbor zbog svog brzog rasta i izuzetne otpornosti.

Zašto Odabrati Sadnice Lovor Višnje?

• Zimzelena Privatnost 365 Dana: Ne gubi list tokom zime, pružajući vam potpunu zaštitu od neželjenih pogleda tokom cele godine.
• Izuzetno Brz Rast: Uz pravilnu negu i redovno zalivanje, godišnje može porasti od 30 cm do čak 60 cm, brzo formirajući gustu zelenu barijeru.
• Odlična Podnosivost Orezivanja: Izuzetno je zahvalna za oblikovanje – što je češće orezujete, to postaje gušća i bujnija.
• Visoka Otpornost: Odlično podnosi niske zimske temperature, gradske uslove, zagađen vazduh, pa čak i kraće sušne periode kada se dobro ukoreni.
• Dekorativni Cvet i Plod: U proleće cveta sitnim, belim, mirisnim cvetovima sakupljenim u grozdove, nakon kojih se formiraju tamne bobice.

Karakteristike Biljke i Sadnje

• Visokorastuća Visina: 2 m – 4 m (lako se održava na željenoj visini orezivanjem)
• Položaj: Sunce, polusenka ili potpuna senka (izuzetno prilagodljiva)
• Rastojanje za Živu Ogradu: 50 cm – 60 cm (2 sadnice po dužnom metru za gustu ogradu)
• Zemljište: Rastresito, plodno i dobro drenažno zemljište
• Orezivanje: Dva puta godišnje – krajem proleća (maj) i krajem leta (septembar)

Prolećna Sadnja i Saveti Rasadnika za Brz Napredak

Proleće je idealno vreme za sadnju lovor višnje jer umerene temperature i prolećna vlaga daju sadnici najbolji start za razvijanje snažnog korena pre letnjih vrućina.

• Priprema Terena: Iskopati rov ili pojedinačne rupe duplo šire od saksije/korena sadnice. Na dno rupe preporučuje se dodavanje kvalitetnog supstrata ili pregorelog stajnjaka pomešanog sa zemljom.
• Zalivanje nakon Sadnje: Odmah po sadnji obilno zaliti. Tokom prve godine, naročito u letnjim mesecima, redovno zalivanje je ključno za brz porast.
• Prihrana: U proleće prihraniti azotnim đubrivima ili đubrivima sa produženim dejstvom kako bi biljka dobila snažan impuls za izbijanje novih, sjajnih listova.

Visina sadnica : 40cm

Starost sadnice : 2 godine', 'ukrasno-drvece', 500::numeric, null::numeric, false, '/sadnice/sadnice-lovor-visnje.webp', '/sadnice/sadnice-lovor-visnje-2.webp', array['/sadnice/sadnice-lovor-visnje-2.webp']::text[], 'in_stock'),
  ('Sadnice Rhus – ruj', 'rhus-ruj', '', 'ukrasno-drvece', 800::numeric, null::numeric, false, '/sadnice/rhus-ruj.webp', null, '{}'::text[], 'in_stock'),
  ('Padajuca vrba (Salix Pendula)', 'padajuca-vrba-salix-pendula', '## Salix pendula – Viseća vrba

Padajuca vrba (Salix Pendula), poznata i kao viseća ili padajuća vrba, je prelepo dekorativno drvo prepoznatljivo po svojim dugim, elegantnim granama koje se spuštaju ka tlu poput zavese. Njena romantična i smirujuća forma čini je omiljenim izborom u pejzažnom uređenju vrtova, parkova i obala vodenih površina.

## Osnovne karakteristike:

• Porodica: Salicaceae (vrbe)
• Visina: 130 cm
• Rast: brz
• Krošnja: široka, viseća
• Listovi: uski, zeleni, opadaju u jesen
• Cvetanje: rano proleće, neupadljivi rese

## Idealan položaj:

• Sunčano do polusenovito mesto
• Vlažna, ali dobro drenirana zemlja
• Najbolje uspeva pored jezera, potoka ili ribnjaka

## Održavanje:

• Minimalna nega nakon uspostavljanja
• Orezivanje radi oblikovanja i zdravlja stabla
• Pogodna za veće prostore zbog raširene krošnje

Salix pendula nije samo estetski atraktivna – ona donosi osećaj mira, hlada i prirodnog balansa svakom prostoru u kojem se nađe. Savršen je izbor za stvaranje bajkovite atmosfere u vrtu.', 'ukrasno-drvece', 1000::numeric, null::numeric, false, '/sadnice/padajuca-vrba-salix-pendula.webp', '/sadnice/padajuca-vrba-salix-pendula-2.webp', array['/sadnice/padajuca-vrba-salix-pendula-2.webp']::text[], 'in_stock'),
  ('Sadnice Loptasta vrba (Flamingo Vrba)', 'sadnice-loptasta-vrba-flamingo-vrba', 'Sadnice Loptaste Vrbe Flamingo (Salix integra „Hakuro-Nishiki“) – Raskošni Ružičasto-Beli Balkon i Zvezda Svakog Dvorišta

Loptasta vrba Flamingo (poznata i ako Japanska šarena vrba) jedan je od najdekorativnijih i najtraženijih ukrasnih lišćara. Prepoznatljiva po svojoj prirodno kuglastoj krošnji i čarobnoj promeni boja lišća, ova biljka izgleda kao da uvek cveta. U proleće mladi izbojci izbijaju u jarko ružičastim (flamingo) nijansama, koje postepeno prelazep u prošarano belo-zelene tonove.

Najčešće se kalemi na stablo, čime se dobija elegantno patuljasto drvo idealno za travnjake, alpinetume, ali i sadnju u velikim saksijama na terasi.

Zašto Odabrati Sadnice Vrbe Flamingo?

• Neodoljiv Kolorit: Prolećni izbojci pružaju intenzivnu roze boju koja vremenom prelazi u kremasto-belu i smaragdno-zelenu.
• Savršena Loptasta Forma: Formira gustu, kompaktnu krošnju koja se lako održava i oblikuje orezivanjem.
• Idealna za Male Prostore i Saksije: Zbog kontrolisane visine stabla i zbijene krošnje, savršeno odgovara manjim dvorištima, ulazima i balkonskim saksijama.
• Brz Rast i Obnova: Veoma brzo izbija nove grane nakon svake rezidbe, pri čemu svaki nov izbojak donosi sveže, jarko roze listove.
• Otpornost na Mraz: Odlično podnosi niske zimske temperature i kontinentalnu klimu.

Karakteristike Biljke i Uzgoja

• Visina Stabla: Zavisi od visine kalemljenja (najčešće 1 m – 1.5 m); krošnja dostigne prečnik 1 m – 1.2 m
• Položaj: Puno sunce do blaga polusenka (na suncu je ružičasta boja najintenzivnija)
• Potreba za Vodom: Umerena do visoka – voli redovno zalivanje i vlažnije zemljište
• Zemljište: Skromnih zahteva, ali najbolje uspeva na plodnim i vlažnim zemljištima
• Orezivanje: 2–3 puta godišnje (rano proleće i tokom leta) radi održavanja loptaste forme i podsticanja novih roze listova

Mlade su grančice crvenkaste, a starije smeđe. Zbog atraktivnog mladog lišća često se čini da je to drvce koje cveta celog leta. Odgovara mu sunčani i polusenoviti položaj.

Najbolje uspeva na vlažnom tlu, kao i svaka vrbica, pa u sušnom periodu obavezno zalivajte biljku. Orežite krošnju pre kretanja vegetacije. Kalem je na visini 120 cm. Ukupna visina sadnice je 150 cm.', 'ukrasno-drvece', 1200::numeric, 900::numeric, false, '/sadnice/sadnice-loptasta-vrba-flamingo-vrba.webp', '/sadnice/sadnice-loptasta-vrba-flamingo-vrba-2.webp', array['/sadnice/sadnice-loptasta-vrba-flamingo-vrba-2.webp', '/sadnice/sadnice-loptasta-vrba-flamingo-vrba-3.webp']::text[], 'in_stock'),
  ('Sadnice Padajuci dud (Morus Alba Pendula)', 'sadnice-padajuci-dud-morus-alba-pendula', 'Sadnice Padajuci dud (Morus Alba Pendula) – Elegantna Žalosna Forma i Slatki Plodovi za Vaše Dvorište

Sadnice Padajuci dud (Morus Alba Pendula) (žalosni) dud je jedna od najefektnijih i najtraženijih dekorativnih drvenastih vrsta u pejzažnoj arhitekturi. Prepoznatljiv po svojim savijenim granama koje se u raskošnom slapu spuštaju sve do same zemlje, ovaj dud formira živopisnu „zelenu kišobran“ krošnju koja trenutno postaje centralni ukras svakog dvorišta, travnjaka ili prilaza.

Pored neprikosnovene estetske vrednosti, padajući dud je i izuzetno praktičan – na calemljenoj visini formira gustu hladovinu, a tokom leta vas nagrađuje ukusnim, sočnim i slatkim plodovima koji podsećaju na klasične dudinje.

Zašto Odabrati Sadnice Padajućeg Duda?

• Jedinstvena i Atraktivna Krošnja: Grane rastu na dole i prave gust, prirodni suncobran koji donosi duboku hladovinu i bajkovit izgled vrtu.
• Ukusni i Sočni Plodovi: Pored dekoracije, tokom juna i jula rađa slatke, sočne plodove (bele, ružičaste ili tamnoljubičaste) u kojima uživaju sve generacije.
• Izuzetna Otpornost i Dugovečnost: Izuzetno je otporan na niske zimske temperature, sušu, vetar i gradska zagađenja.
• Lako Održavanje: Skromnih je zahteva u pogledu zemljišta i izuzetno dobro podnosi orezivanje i oblikovanje.
• Savršen Detalj za Travnjake: Naj lepše izgleda posađen kao pojedinačno stablo (soliter) na sredini travnjaka ili pored staza i terasnih prostora.

Karakteristike Biljke i Uzgoja

• Visina Stabla: Zavisi od visine kalemljenja (najčešće 1.8 m – 2.2 m); krošnja širi obim do 2–3 m
• Vreme Zrevanja Ploda: Jun – Jul
• Položaj: Puno sunce do blaga polusenka (na suncu daje najviše plodova i najbujniju krošnju)
• Zemljište: Uspeva na gotovo svim tipovima zemljišta, uključujući i posna i peskovita
• Orezivanje: U rano proleće (pre listanja) radi proređivanja i održavanja pravilne padajuće forme', 'ukrasno-drvece', 1600::numeric, null::numeric, false, '/sadnice/sadnice-padajuci-dud-morus-alba-pendula.webp', null, '{}'::text[], 'out_of_stock')
) as v(name, slug, description, category_slug, price, sale_price, price_on_request, image_url, hover_image_url, gallery_urls, stock_status)
join public.categories c on c.slug = v.category_slug
on conflict (slug) do nothing;

commit;
