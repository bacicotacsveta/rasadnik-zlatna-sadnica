-- =====================================================================
-- Rasadnik Zlatna Sadnica — sadnice, deo 3 (81–120 od 219)
-- Generisano: node scripts/import-katalog.mjs (ne menjati ručno).
-- Nalepi CEO fajl u Supabase → SQL Editor → Run. Pokreće se POSLE schema.sql,
-- redom: 1-kategorije, pa 2, 3… (sadnice). Bezbedno je pokrenuti više puta:
-- postojeće sadnice (po slug-u) se ne diraju.
-- =====================================================================
begin;

insert into public.plants (name, slug, description, category_id, price, sale_price, price_on_request, image_url, hover_image_url, gallery_urls, stock_status, is_active)
select v.name, v.slug, v.description, c.id, v.price, v.sale_price, v.price_on_request, v.image_url, v.hover_image_url, v.gallery_urls, v.stock_status::public.stock_status, true
from (values
  ('Ruža Puzavica Lavinija', 'ruza-puzavica-lavinija', 'Ruža Puzavica Lavinija (Lawinia) – Raskošni Roze Buketi, Opojan Miris i Celosezonska Elegancija

Ruža puzavica Lavinija (Lawinia) predstavlja jednu od najomiljenijih i najpouzdanijih roze puzavica u svetu hortikulture. Prepoznatljiva je po svojim krupnim, prelepo oblikovanim cvetovima jarko ružičaste (ciklama) boje koji ne bledi pod jakim suncem, ostajući sveži i atraktivni tokom celog leta.

Ova bujna i snažna puzavica odlikuje se cvetanjem u bogatim grozdovima, stvarajući impresivne cvetne zidove na ogradama, lukovima, pergolama i fasadama kuća. Pored raskošnog izgleda, Lavinija osvežava svaki baštenski prostor svojim ugodnim, slatkasto-voćnim mirisom.

Zašto Odabrati Sadnice Ruže Puzavice Lavinija?

• Jarka i Postojana Roze Boja: Cvetovi plene intenzivnom, toplom roze nijansom koja pruža fantastičan kontrast u odnosu na tamnozeleno lišće.
• Krupni i Puni Cvetovi: Formira izuzetno krupne cvetove klasične građe čajevki koji izbijaju pojedinačno ili u bogatim buketima.
• Intenzivan Slatkasti Miris: Širi bogat, ugodan miris koji ispunjava čitavo dvorište i prostor oko terase.
• Neprekidno i Obilno Cvetanje: Cveta neumorno u talasima od kasnog proleća pa sve do prvih jesenjih mrazeva (od maja do novembra).
• Izuzetna Otpornost na Vremenske Uslove: Odlično podnosi kišu, mraz i niske zimske temperature, uz visoku otpornost na uobičajene gljivične bolesti.

Karakteristike Sorte i Uzgoja

• Vreme Cvetanja: Od maja do prvih jesenjih mrazeva (stalnocvetajuća)
• Visina / Dužina Rasta: 2.5 m – 3.5 m (uz odgovarajući oslonac)
• Boja Cvetova: Intenzivno jarkoroze / Ciklama-roze
• Položaj: Puno sunce do blaga polusenka
• Zemljište: Plodno, rastresito i dobro drenažno zemljište bogato humusom

Ruža Lavinia pojavila se u Nemačkoj 90-ih godina prošlog veka kao rezultat ukrštanja hibridnih sorti. A već 1999. godine ova sorta je postala poznata svuda i čak je osvojila počasnu nagradu na specijalizovanoj tematskoj izložbi u Sjedinjenim Državama. „Lavinia“ je ruža penjačica, koristi se za ukrašavanje živih ograda, zidova zgrada, lukova, uz pomoć nje stvaraju žive barijere.', 'ruze-puzavice', 300::numeric, null::numeric, false, '/sadnice/ruza-puzavica-lavinija.webp', null, '{}'::text[], 'in_stock'),
  ('Ruža Puzavica Vesterland', 'ruza-puzavica-vesterland', 'Ruža Puzavica Vesterland (Westerland) – Vatreni Narandžasto-Koralni Slapovi, Izuzetan Miris i Vrhunska Otpornost

Ruža puzavica Vesterland (Westerland) je jedna od najpopularnijih, najnagrađivanijih i najizdržljivijih puzavica na svetu. Prepoznatljiva je po svojim nesvakidašnjim cvetovima u prelivima jarko narandžaste, koralne, zlatno-žute i breskvaste boje, koji podsećaju na najlepše nijanse zalaska sunca.

Ova bujna i izuzetno vitalna sorta pleni ne samo svojom dinamikom boja, već i intenzivnim, opojnim mirisom sa notama karanfilića i voća koji puni čitavo dvorište. Zahvaljujući snažnom rastu, može se gajiti kao klasična puzavica za pergole, lukove i ograde, ili kao visoki, samostojeći cvetni grm.

Zašto Odabrati Sadnice Ruže Puzavice Vesterland?

• Neodoljiv Spektar Boja: Cvetovi u bogatim prelivima narandžaste, koralne i kajsijasto-žute boje menjaju nijanse tokom sazrevanja cvetova.
• Izuzetan i Intenzivan Miris: Svrstava se u najmirisnije puzavice – širi bogatu, slatko-začinsku aromu koja osvaja na prvi miris.
• Neprekidno Cvetanje: Cveta neumorno u talasima od kasnog proleća pa sve do prvih jesenjih mrazeva (od maja do novembra).
• Vrhunska Otpornost na Bolesti: Poznata je po izuzetnom zdravlju i otpornosti na gljivične bolesti (crna pegavost i pepelnica), kao i na mraz i kišu.
• Fleksibilna Forma Uzgoja: Može se usmeravati kao puzavica duž rešetki i pergola, ili orezivati kao visok, bujan žbun.

Karakteristike Sorte i Uzgoja

• Vreme Cvetanja: Od maja do prvih jesenjih mrazeva (stalnocvetajuća)
• Visina / Dužina Rasta: 2 m – 3.5 m (visoki grm ili puzavica)
• Boja Cvetova: Narandžasta sa prelivima koralne, žute i breskvaste
• Položaj: Puno sunce do blaga polusenka (na suncu daje najintenzivnije boje)
• Zemljište: Plodno, rastresito i dobro drenažno zemljište bogato humusom

Pogodne su za pokrivanje zidova, ograda, stubova i neuglednih pozadina, kao i za pojedinačno sađenje na istaknutim mestima.

Puzavice-penjacice su pogodne za formiranje cvetnih živih ograda, pergola, hladnjaka, za maskiranje zidova i neuglednih pozadina.To su sorte visokih i jakih izdanaka i za njihovo gajenje je potreban oslonac, mada se mogu gajiti bez oslonca kada padaju dole i u grupi izgledaju vrlo privlačno.', 'ruze-puzavice', 300::numeric, null::numeric, false, '/sadnice/ruza-puzavica-vesterland.webp', null, '{}'::text[], 'in_stock'),
  ('Ruža Puzavica Švaneze', 'ruza-puzavica-svaneze', 'Ruža Puzavica Švaneze (Schneewalzer) – Snežnobeli Cvetni Slapovi, Raskošni Buketi i Elegancija za Pergole

Ruža puzavica Švaneze (Schneewalzer – poznata i kao Snow Waltz) spada u sam vrh najlepših i najotmenijih belih puzavica na svetu. Prepoznatljiva je po svojim izuzetno krupnim, punim cvetovima čisto bele do krem-bele boje sa nežnim, toplim prelivima u samom centru pupoljka, koji podsećaju na najfinije baletske haljine.

Ova bujna i snažna puzavica stvarajući prave cvetne slapove na ogradama, pergolama, lukovima i zidovima kuća. Pored očaravajuće elegancije, odlikuje se i prijatnim, umereno slatkim mirisom, kao i sjajnim tamnozelenim lišćem koje pruža savršen kontrast čistoti njenih belih cvetova.

Zašto Odabrati Sadnice Ruže Puzavice Švaneze?

• Impresivni i Krupni Cvetovi: Formira izuzetno krupne, pune cvetove (prečnika do 12–14 cm) klasične građe čajevki koji se otvaraju u raskošne bukete.
• Snežnobela Elegancija: Cvetovi čistih, osvežavajućih belih tonova daju luksuzan i otmen izgled svakom baštenskom prostoru.
• Neprekidno Cvetanje: Cveta neumorno u talasima od kasnog proleća pa sve do prvih jesenjih mrazeva (od maja do novembra).
• Bujan i Snažan Rast: Izuzetno brzo napreduje i lako prekriva visoke konstrukcije, pergole, kapije i fasade.
• Izuzetna Otpornost: Odlikuje se dobrom otpornošću na mraz, kišu i uobičajene gljivične bolesti ruža.

Karakteristike Sorte i Uzgoja

• Vreme Cvetanja: Od maja do prvih jesenjih mrazeva (stalnocvetajuća)
• Visina / Dužina Rasta: 2.5 m – 4 m (uz odgovarajući oslonac)
• Boja Cvetova: Čisto bela do krem-bela sa nežnim limoniziranim tonovima u centru
• Položaj: Puno sunce do blaga polusenka (na suncu daje najobilnije cvetanje)
• Zemljište: Plodno, rastresito i dobro drenažno zemljište bogato humusom

Gusto razgranata i cvetna vrsta, latice su debele, voštane, izdužene, elegantne i kremasto bele boje. Cvetovi se pojavljuju pojedinačno ili u malim razmacima do 3 komada. Dobro podnosi kišu i ima lepe tamno sjajne listovima. Sorta je otporna na bolesti. Žbun je veoma izdržljiv, jakog rasta do 3 m dužine. Cvetovi su veliki, blago mirisni i ponovi cvetanja tokom leta.', 'ruze-puzavice', 300::numeric, null::numeric, false, '/sadnice/ruza-puzavica-svaneze.webp', null, '{}'::text[], 'in_stock'),
  ('Ruža Puzavica Simpatija', 'ruza-puzavica-simpatija', 'Ruža Puzavica Simpatija je jedna od najlepših crvenih ruža puzavica. Cvetovi su krupni, somotaste,kao krv crvene boje, jakog mirisa.

Izrazito bujnog rasta(2-4m), sa snažnim izbojcima i tamno – zelenim listovima otpornim prema bolestima. Cveta tokom cele godine.

Krupnih,divnih cvetova, rastu od 2-4m. Kod svih sorti cvetanje je neprekidno i produženo tokom cele godine.Vecina sorti je jako mirisnih cvetova.

Na jednoj cvetnoj dršci najcešce imaju više cvetova. Puzavice-penjacice su pogodne za formiranje cvetnih živih ograda,pergola,hladnjaka, za maskiranje zidova i neuglednih pozadina.

To su sorte visokih i jakih izdanaka i za njihovo gajenje je potreban oslonac, mada se mogu gajiti bez oslonca kada padaju dole i u grupi izgledaju vrlo privlacno. Sade se na rastojanju od 1-2 m.', 'ruze-puzavice', 300::numeric, null::numeric, false, '/sadnice/ruza-puzavica-simpatija.webp', null, '{}'::text[], 'in_stock'),
  ('Ruža Puzavica Žuta', 'ruza-puzavica-zuta', 'Ruža puzavica žuta, mnogocvetna puzavica od koje možete dobiti izuzetne cvetne pergole ili zidove.Raste do 4m u visinu.

Cvetanje je dugotrajno, cele sezone. Ruže vole sunčana staništa(5-6 sati sunca dnevno), dobro drenirano zemljište bogato humusom, blago kiselo(PH 5,5).

Najčešće se koristi za formiranje leja i nižih cvetnih ogradica.U nizu se preporučuje 2-3kom po m dužnom. Pre sadnje treba pripremiti zemljište.

Ako je vlažno i zadržava se voda, obavezno napraviti drenažu.

U sadne jame, dodati supstrat za sadnju, voditi računa da kalem ruže bude 2-3cm ispod nivoa zemlje, ruža mora biti skraćena na 15cm od zemlje a takođe i koran.Ako ruže sadite na jesen, poželjno ih je malo nagrnuti zemljom da bi mlade izbojke zaštitili od izmrzavanja.Nakon sadnje biljku obilno zaliti.', 'ruze-puzavice', 300::numeric, null::numeric, false, '/sadnice/ruza-puzavica-zuta.webp', null, '{}'::text[], 'in_stock'),
  ('Ruža puzavica Don Juan', 'ruza-puzavica-don-juan', 'Ruža puzavica Don Juan odlikuje se snažnim rastom i prekrasnim cvetovima bordo boje. Izuzetno rodna sorta koja cveta više puta u toku sezone.

Ruže puzavice su robusne biljke koje za svoj maksimalan rast zahtevaju potporu po kojoj će se širiti.

To može biti bilo koja žičana, metalna ili drvena konstrukcija ili privezivanje kanapom za ogradu, stub, zid. Jako brzo rastu i šire se čak 2-5m u visinu i isto toliko u širinu.

Imaju veliku upotrebnu vrednost u uređivanju eksterijera jer daju značajan estetski pečat u prostoru i maskiraju ružne delove bašte.

Grane ruža puzavica su poluodrvenele, dok su mlade jako su savitljive pa se u ovom periodu mogu modifikovati i usmeravati po želji.

Oltari ovenčani ružama više nisu rezervisani za egzotična mesta, vrlo jednostavno se mogu formirati i u vašoj bašti. Uz malo truda i volje, imaćete božanstveni cvetni detalj u svom vrtu.', 'ruze-puzavice', 300::numeric, null::numeric, false, '/sadnice/ruza-puzavica-don-juan.webp', null, '{}'::text[], 'in_stock'),
  ('Sibirski kivi (Actinidia kolomikta)', 'sibirski-kivi-actinidia-kolomikta', '## Sadnica Sibirskog kivija – Actinidia kolomikta – Otporna minijaturna voćka

Sibirski kivi (Actinidia kolomikta) je izuzetna, dugovečna listopadna puzavica koja spaja vrhunsku dekorativnost i neodoljiv, sladak ukus minijaturnih plodova. Za razliku od klasičnog kivija, sibirski kivi je potpuno otporan na niske temperature (i do -30°C), što ga čini savršenim izborom za gajenje u kontinentalnim krajevima.

Osim bogatog roda vitamina C, ova biljka je poznata i po spektakularnim listovima, koji kod mužjaka i nekih hermafroditnih formi tokom proleća i leta dobijaju bele i ružičaste vrhove, čineći je pravim ukrasom vrta.

## Glavne karakteristike i prednosti:

• Izuzetna otpornost: Uspeva i u najhladnijim predelima, bez oštećenja od mraza.
• Plodovi bogati vitaminima: Sitni, glatki plodovi (veličine krupne grožđa) se jedu celi, bez ljuštenja. Sadrže i do 10 puta više vitamina C od limuna, uz predivan balans slatkoće i kiseline.
• Dekorativni listovi: Trobojni listovi (zeleno-belo-ružičasti) su jedinstveni u svetu voćarstva.
• Lako održavanje: Brzo raste, penje se uz oslonac i zahteva minimalnu rezidbu.

## Saveti za gajenje i sadnju:

• Položaj: Najviše mu odgovara polusenovito mesto ili mesto sa jutarnjim suncem. Iako podnosi puno sunce, u toplijim krajevima može doći do paleži listova. Zaštićeno mesto od jakih vetrova je poželjno.
• Zemljište: Odgovara mu plodno, blago kiselo do neutralno, umereno vlažno i dobro drenirano zemljište. Ne podnosi zabarena tla i stajaću vodu.
• Sadnja: Sadnice se sade uz čvrst oslonac (pergola, ograda, zid). Razmak između biljaka treba da bude 1,5–2 metra.
• Zalivanje: Redovno zalivanje je ključno, naročito tokom prve 1–2 godine nakon sadnje i u sušnim letnjim mesecima, jer ima plitak korenov sistem.
• Oprašivanje: Sibirski kivi je dvopolna biljka (ima odvojene muške i ženske cvetove). Za rodnost je neophodno posaditi jednu mušku biljku na 3–5 ženskih biljaka. Postoje i novije hermafroditne sorte (koje imaju i muške i ženske cvetove na istoj biljci), ali se za siguran i obilan rod uvek preporučuje prisustvo posebnog oprašivača.

Tip sadnice: Dvegodšnja sadnica u saksiji (kontejneru) – spremna za sadnju tokom cele godine

Namena: Dekorativna puzavica, proizvodnja zdravog voća, vertikalno ozelenjavanje', 'tropsko-i-egzoticno-voce', 1000::numeric, null::numeric, false, '/sadnice/sibirski-kivi-actinidia-kolomikta.webp', null, '{}'::text[], 'in_stock'),
  ('Čajevka Elizabet', 'cajevka-elizabet', 'Čajevka Elizabet (Queen Elizabeth) – Kraljevska Elegancija, Nežno-Ružičasti Cvetovi i Vrhunska Otpornost

Ruža Elizabet (poznata i kao Queen Elizabeth) jedna je od najslavnijih, naj nagrađivanijih i najpopularnijih sorti ruža svih vremena. Iako pripada grupi grandiflora / čajevki, odlikuje se izuzetno bujnim, uspravnim rastom i prelepim, krupnim cvetovima nežno-ružičaste boje koji izbijaju pojedinačno ili u malim buketima na dugim, snažnim drškama.

Zbog svoje neverovatne otpornosti, visine i dugotrajnog cvetanja, ruža Elizabet je savršen izbor za zadnji plan cvetnih leja, žive ograde od ruža, ali i kao rezani cvet koji dugo ostaje svež u vazi.

Zašto Odabrati Sadnice Ruže Elizabet?

• Kraljevska Lepota Cvetova: Cvetovi su krupni, puni, prelepo oblikovani u nežnoj, elegantno-ružičastoj nijansi koja ne bledi na suncu.
• Neprekidno i Obilno Cvetanje: Cveta neumorno u talasima od kasnog proleća pa sve do prvih jesenjih mrazeva (od maja do novembra).
• Izuzetna Otpornost i Vitalnost: Važi za jednu od najotpornijih ruža na bolesti (pepelnicu i crnu pegavost) i odlično podnosi lošije vremenske uslove.
• Visok i Elegantan Rast: Formira visok, uspravan grm sa čvrstim granama, idealan za formiranje cvetnih barijera ili pozadina u bašti.
• Savršena za Rezani Cvet: Duge i snažne drške omogućavaju lako sečenje i pravljenje prelepih, dugotrajnih bujeta za enterijer.

Karakteristike Sorte i Uzgoja

• Vreme Cvetanja: Od maja do prvih jesenjih mrazeva (stalnocvetajuća)
• Visina Grma: 100 cm – 150 cm (može porasti i više uz odgovarajuću negu)
• Boja Cvetova: Nežno do umereno roze (ružičasta)
• Položaj: Puno sunce do blaga polusenka
• Zemljište: Plodno, rastresito i dobro drenažno zemljište bogato humusom

Čajevka Elizabet:

Spada u porodicu čajevki. Ruža Elizabeta ima veoma lepe, krupne i elegantne cvetove.

Sadnica ruža Elizabet (Elizabeth®):

-Ruža čajevka Elizabet

-Cvetovi su porcelansko-ružičaste boje i laganog mirisa

-Koristi se za sađenje u slobodnom prostoru a može i kao rezani cvet

-Visina do 1,5m

Ruže čajevke Elizabet su najčešće gajene ruže u vrtovima, parkovima i baštama. Rastu do 1 m visine i obrazuju gust i razgranat grm sa mnoštvom krupnih cvetova. Od davnina su omiljena sorta ruža jer sem što krase baštu, najviše se koriste za bukete i vaze. Ruže čajevke imaju veliki ekonomski značaj jer se nalaze na vrhu liste najprodavanijeg rezanog cveta. Ruža je omiljeni cvet za dekoraciju venčanja, raznih svečanosti.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'ruze-cajevke', 300::numeric, null::numeric, false, '/sadnice/cajevka-elizabet.webp', null, '{}'::text[], 'in_stock'),
  ('Čajevka Osirija', 'cajevka-osirija', 'Čajevka Osirija (Osiria) – Egzotična Dvobojna Ruža, Krupni Cvetovi i Plamenatski Miris

Ruža Osirija (Osiria) je jedna od najspektakularnijih i najtraženijih čajevki na svetu. Prepoznatljiva je po svom nesvakidašnjem, dramatičnom kontrastu: unutrašnja strana latica je baršunasto tamnocvena do bordo, dok je spoljašnja strana čisto bela do srebrnasto-krem boje.

Ova dvobojna lepotica donosi impresivne, krupne cvetove na dugim, snažnim drškama, zbog čega je apsolutni favorit za sve koji žele nesvakidašnju eleganciju u svom vrtu, kao i za sečenje prelepih bujeta za vazu. Pored fascinantnog izgleda, Osirija se odlikuje i izuzetno jskim, opojnim mirisom klasične čajevke.

Zašto Odabrati Sadnice Ruže Osirija?

• Jedinstven Dvobojni Kontrast: Baršunasto crvene latice sa srebrnasto-belom poleđinom stvaraju vizuelni efekat koji privlači poglede u svakom prostoru.
• Intenzivan i Opojan Miris: Cvetovi šire jak, bogat miris koji osvežava čitavo dvorište i prostoriju u kojoj se nalazi rezani cvet.
• Krupni i Elegantni Cvetovi: Formira pune, visoko građene cvetove klasičnog oblika čajevke koji se polako otvaraju i dugo traju.
• Neprekidno Cvetanje: Cveta u talasima od kasnog proleća pa sve do prvih jesenjih mrazeva (od maja do novembra).
• Savršena za Rezani Cvet: Duge, uspravne stabljike čine je idealnom za pravljenje luksuznih bujeta i aranžmana.

Karakteristike Sorte i Uzgoja

• Vreme Cvetanja: Od maja do prvih jesenjih mrazeva (stalnocvetajuća)
• Visina Grma: 80 cm – 100 cm (kompaktan i uspravan rast)
• Boja Cvetova: Baršunasto crvena sa srebrnasto-belom poleđinom latica
• Položaj: Puno sunce do blaga polusenka (na sunčanim mestima daje najizraženiji kontrast)
• Zemljište: Plodno, rastresito i dobro drenažno zemljište bogato humusom

Čajevka Osirija je dvobojna ruža, izuzetno otporna na sve bolesti. Raste bujno, cvetovi su jedinstveni po tome što su somot tamno-ružičaste boje sa lica a sa naličja latica svetlo krem boje. Koristi se često i kao rezani cvet.

Ruža čajevka Osiria – kalemljene sadnice sa slikom i upustvom za sadnju.

## Karakteristike:

Ruža stablašica Osiria je dvobojna ruža, izuzetno otporna na sve bolesti. Raste bujno, cvetovi su jedinstveni po tome što su somot tamno-ružičaste boje sa lica a sa naličja latica svetlo krem boje. Koristi se često i kao rezani cvet.

Ruže čajevke su najčešće gajene ruže u vrtovima, parkovima i baštama. Rastu do 1 m visine i obrazuju gust i razgranat grm sa mnoštvom krupnih cvetova. Od davnina su omiljena sorta ruža jer sem što krase baštu, najviše se koriste za bukete i vaze.

Ruže čajevke imaju veliki ekonomski značaj jer se nalaze na vrhu liste najprodavanijeg rezanog cveta. Ruža je omiljeni cvet za dekoraciju venčanja, raznih svečanosti i luksuznih događaja. Odlično se kombinuje sa drugim cvetnim vrstama kao i dekorativnim sadnicama.

Ruža čajevka Osiria cveta od kraja maja do prvih jačih mrazeva u zimu, a cveta i na štapu. Poželjno je posle precvetavanja orezati je kako bi ponovo formirala cvet. Od pupoljka do cvetanja u proleće potrebno je oko 9 nedelja.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'ruze-cajevke', 300::numeric, null::numeric, false, '/sadnice/cajevka-osirija.webp', null, '{}'::text[], 'in_stock'),
  ('Čajevka Landora', 'cajevka-landora', 'Čajevka Landora – Blistavo Žuti Cvetovi, Neprekidno Cvetanje i Izuzetna Otpornost

Čajevka Landora – (poznata i kao Sunblest) spada u sam vrh najlepših i najtraženijih žutih čajevki na svetu. Prepoznatljiva je po svojim krupnim, elegantnim cvetovima jarke, čisto žute boje koja ne bledi čak ni pod jakim letnjim suncem.

Ova sorta je izuzetno cenjena među ljubiteljima ruža zbog svoje stabilnosti, uspravnog rasta i cvetova koji izbijaju na dugim, snažnim drškama. Idealna je za sadnju u cvetnim lejama, pojedinačnim sadnjama u dvorištu, ali i kao vrhunski rezani cvet za vaze i cvetne aranžmane.

Zašto Odabrati Sadnice Ruže Landora?

• Postojana i Blistava Žuta Boja: Cvetovi zadržavaju svoju jarku, sunčano žutu nijansu od otvaranja pupoljka pa sve do precvetavanja, bez bledenja.
• Krupni i Prelepo Oblikovani Cvetovi: Formira pune, visoko građene cvetove klasičnog oblika čajevke koji se polako otvaraju.
• Neprekidno Cvetanje: Cveta neumorno u talasima od kasnog proleća pa sve do prvih jesenjih mrazeva (od maja do novembra).
• Visoka Otpornost na Bolesti i Nevreme: Odlikuje se izuzetnom otpornošću na crnu pegavost i pepelnicu, kao i na kišu i vetar.
• Odlična za Rezani Cvet: Duge, čvrste stabljike sa tamnozelenim, sjajnim lišćem čine je savršenom za pravljenje dugotrajnih bujeta.

Karakteristike Sorte i Uzgoja

• Vreme Cvetanja: Od maja do prvih jesenjih mrazeva (stalnocvetajuća)
• Visina Grma: 80 cm – 100 cm (kompaktan i uspravan grm)
• Boja Cvetova: Intenzivno, čisto žuta
• Položaj: Puno sunce do blaga polusenka
• Zemljište: Plodno, rastresito i dobro drenažno zemljište bogato humusom

Karakteristike:

Sadnica ruža Landora (Landora®):

-Ruža čajevka

-Cvetovi krupni žute boje

-Cvetovi intenzivnog mirisa

-Pogodna kao rezani cvet

Ruža čajevka krupnih žutih cvetova. Raste od 80-100cm u visinu. Biljka diskretnog mirisa, cvetovi krupni mogu se koristiti i kao rezan cvet. Cvetanje je dugotrajno, cele sezone. Ruže vole sunčana staništa(5-6 sati sunca dnevno), dobro drenirano zemljište bogato humusom, blago kiselo(PH 5,5)

Najčešće se koristi za formiranje leja i cvetnih ogradica. U nizu se preporučuje 2-3kom po m dužnom. Pre sadnje treba pripremiti zemljište. Ako je vlažno i zadržava se voda, obavezno napraviti drenažu. U sadne jame, dodati supstrat za sadnju, voditi računa da kalem ruže bude 2-3cm ispod nivoa zemlje, ruža mora biti skraćena na 15cm od zemlje a takođe i koren.

Ako ruže sadite na jesen, poželjno ih je malo nagrnuti zemljom da bi mlade izbojke zaštitili od izmrzavanja. Nakon sadnje biljku obilno zaliti.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'ruze-cajevke', 300::numeric, null::numeric, false, '/sadnice/cajevka-landora.webp', null, '{}'::text[], 'in_stock'),
  ('Čajevka Ištvan', 'cajevka-istvan', 'Čajevka Ištvan (István) – Elegantni Baršunasto-Crveni Cvetovi, Snažan Rast i Izuzetna Otpornost

Čajevka Ištvan je jedna od najcenjenijih crvenih čajevki na našim prostorima, omiljena zbog svojih izuzetno krupnih cvetova duboke, baršunasto-crvene boje i izražene elegancije. Formira čvrste, visoke stabljike na kojima nosi pojedinačne pupoljke koji se polako otvaraju u pune, raskošne cvetove.

Čajevka Ištvan ova sorta je savršen izbor za sve koji žele klasičnu, otmenu crvenu ružu u svom vrtu. Odlično uspeva u cvetnim lejama, pojedinačnim sadnjama, a zbog dugih i snažnih drški predstavlja vrhunski izbor za rezani cvet i pravljenje bujeta koji dugo ostaju sveži u vazi.

Zašto Odabrati Sadnice Ruže Ištvan?

• Kraljevska Baršunasto-Crvena Boja: Cvetovi su krupni, pune građe i odlikuju se bogatom, tamno-crvenom nijansom koja ne gubi sjaj ni na jakom suncu.
• Neprekidno Cvetanje: Cveta neumorno u talasima od kasnog proleća pa sve do prvih jesenjih mrazeva (od maja do novembra).
• Izuzetna Trajnost i Snažne Stabljike: Duge i čvrste cvetne drške drže krupne cvetove uspravno, čineći je idealnom za sečenje i dekoraciju enterijera.
• Visoka Otpornost: Pokazuje odličnu otpornost na niske zimske temperature i uobičajene gljivične bolesti ruža (pepelnicu i crnu pegavost).
• Kompaktan i Bujam Grm: Formira uspravan, lepo razvijen žbun sa tamnozelenim, sjajnim lišćem koje pruža savršen kontrast crvenim cvetovima.

Karakteristike Sorte i Uzgoja

• Vreme Cvetanja: Od maja do prvih jesenjih mrazeva (stalnocvetajuća)
• Visina Grma: 80 cm – 100 cm (uspravan i stabilan rast)
• Boja Cvetova: Duboko baršunasto-crvena
• Položaj: Puno sunce do blaga polusenka
• Zemljište: Plodno, rastresito i dobro drenažno zemljište bogato humusom

Ištvan čajevka je otporna ruža lepih jarko crvenih cvetova. Raste u visinu od 60-80 cm.

Ištvan je ruža koja ima sitne cvetove koji formiraju bukete na granama. Dostiže visinu od 40-60cm i isto toliku širinu. Pravilnim orezivanjem imaćete i do tri cvetanja godišnje (sredina maja, avgust i kraj oktobra).

Ova vrsta ruža je pogodna za sadnju u saksijama, žardinjerama, mini baštama… Više o ružama čajevkama pročitajte u našem veb sajtu.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'ruze-cajevke', 300::numeric, null::numeric, false, '/sadnice/cajevka-istvan.webp', null, '{}'::text[], 'in_stock'),
  ('Čajevka Big Purple', 'cajevka-big-purple', 'Karakteristike:

Sadnica ruža Big Purple (Big Purple®):

-Ruža čajevka

-Cvetovi su tamno ciklama boje

-Vrsta intenzivnog mirisa

-Koristi se za sađenje u slobodnom prostoru a može i kao rezani cvet

-Visina 0,8-0,9m

Čajevka Big Purple je ruža bogatog cveta. Sadnice ruža „Big Purple“ mogu da narastu u visinu do 1m. Cvetovi su veoma krupni, ciklama boje izuzetno jakog mirisa. Prečnik cveta je oko 10cm. Listovi su tamno zelene boje. Cveta preko cele godine.

Cvetovi su veoma krupni,ispunjeni i postojani,tamno ružicaste,ciklama boje. Obilno cvetanje tokom cele godine. Otporna na bolesti i bujnog porasta do 1m visine.

Najrasprostanjenije i najomiljenije ruže,uglavnom sa pojedinacnim i lepo oblikovanim cvetovima. Uglavnom su mirisnih cvetova i pogodne su za rezanje.

Ovo su plemenite forme sa krupnim i veoma krupnim cvetovima i velikim izborom boja. Snažnog su porasta i rastu do 1m visine,sade se na rastojanju od 30-40 cm ili 5-6 sadnica po m2. Uklapaju se u sve tipove vrtova,sade se u grupama, a mogu i pojedinacno ili vezano sa drugim biljkama.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'ruze-cajevke', 300::numeric, null::numeric, false, '/sadnice/cajevka-big-purple.webp', null, '{}'::text[], 'in_stock'),
  ('Čajevka Akito', 'cajevka-akito', 'Čajevka Akito ima srednje do krupne cvetove u odnosu na druge sorte belih ruža. Cvet ima oko 55 latica i smatra se čisto belim cvetom u cvetnoj industriji. Boje je nežno bele, sa gusto zbijenim laticama u jajasto oblikovanim pupoljcima.

Ruža cisto bele boje,brzo obnavlja cvetanje i obilno cveta,cvetovi postojani tako da je veoma pogodna za proizvodnju rezanog cveta. Visine do 70cm.

Najrasprostanjenije i najomiljenije ruže,uglavnom sa pojedinacnim i lepo oblikovanim cvetovima.

Uglavnom su mirisnih cvetova i pogodne su za rezanje.Ovo su plemenite forme sa krupnim i veoma krupnim cvetovima i velikim izborom boja.Snažnog su porasta i rastu do 1m visine,sade se na rastojanju od 30-40 cm ili 5-6 sadnica po m2.

Uklapaju se u sve tipove vrtova,sade se u grupama, a mogu i pojedinacno ili vezano sa drugim biljkama.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'ruze-cajevke', 300::numeric, null::numeric, false, '/sadnice/cajevka-akito.webp', null, '{}'::text[], 'in_stock'),
  ('Čajevka Bakarola', 'cajevka-bakarola', 'Čajevka Bakarola spada u porodicu čajevki. Cvet je somot tamno crven, pojedinačni. Dobrog je mirisa. Manje otporna na bolesti. Pravi crni dragi kamen, obilno cveta i snažno raste, 80-90 cm.

Cvetovi su somot-tamno crveni,jako prijatnog i snažnog mirisa,u pupoljku cvet je skoro crne boje,pa je po tome ova sorta interesantna. Bogato i neprekidno cveta, otporna je na bolesti. Robusna i bujna,visine je od 80 do 90 cm.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Mogućnost prodaje pravnim licima i plaćanja preko računa.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'ruze-cajevke', 300::numeric, null::numeric, false, '/sadnice/cajevka-bakarola.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnica Jabuke Budimka', 'sadnica-jabuke-budimka', '## Sadnica Jabuke Budimka cveta srednje pozno. Bujna je i dugovečna sa razgranatom krošnjom. Otporna je prema zimskim i kasnim prolećnim mrazevima. Plod Budimke je srednje krupnoće. meso ploda je bele boje, cvrste građe.

## Sadnica Jabuke Budimka je zbog svog genetskog sastava,koji odgovara proizvodnji bez primene agro I pomotehnike,kraljica ove vrste voća. Nekada se sadila na mestima gde je drugo voće teško opstajalo,te je danas u velikim količinama ima u zapadnoj Srbiji. Kao stara sorta,izvor je genetskog materijala I značajan potencijal u daljem stvaranju novih sorti jabuka.

Plod je srednje krupan I krupan,boja kozice je zelena sa sitnim,svetlijim tačkama,a meso sočno I kiselkasto. Idealno vreme da se obere je mesec decembar,obzirom da je izrazito zimska jabuka.Cuva se do proleća,a za konzumaciju je odlična kada odstoji. Podloga koju preporucujemo je MM-106.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-jabuke', 250::numeric, null::numeric, false, '/sadnice/sadnica-jabuke-budimka.webp', '/sadnice/sadnica-jabuke-budimka-2.webp', array['/sadnice/sadnica-jabuke-budimka-2.webp']::text[], 'in_stock'),
  ('Sadnice Masline', 'sadnice-masline', 'Sadnice Masline razvijaju bujna stabla uspravnih grana. List je srednje krupan, uzak i dug te blago uvijen po dužini. Cvet je srednje dug s prosečno 20 cvetova u cvatu. Istarska belica ima srednje krupan plod, prosečne mase oko 4 g, svetlozelene boje u fazi pune zrelosti, a sadržaj ulja se kreće oko 21%. Namenjena je prerada u ulje i konzerviranje.

Istarsku belicu krasi otpornost na niske temperature, daje ulje visoke kvalitete, otporna na napad raka masline i paunovo oko.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Tropske sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'tropsko-i-egzoticno-voce', 4000::numeric, null::numeric, false, '/sadnice/sadnice-masline.webp', '/sadnice/sadnice-masline-2.webp', array['/sadnice/sadnice-masline-2.webp']::text[], 'in_stock'),
  ('Sadnice Pomorandže', 'sadnice-pomorandze', 'Pomorandža je zimzelena biljka koja osim što je zdrava za ishranu kao i drugi citrusi svojom dekorativnošću unosi vedrinu i dezinfikuje vazduh u prostoriji u kojoj se nalazi. Gajenje citrusa u domu nije teško.

Leti se iznosi napolje na osunčano mesto zaštićeno od promaje. Napolju može da ostane do početka jeseni, a obavezno pre prvih mrazeva treba ga uneti unutra.

Pomorandža ima mirisne bele cvetove koje formira u proleće a plodovi sazrevaju do novembra. Voli orezivanje i moze se formirati u prelepu drvenastu ukrasnu biljku.

Sadnica je kalemljena, trogodišnja, visine 1.2m u saksiji prečnika 25cm.

## Agrumi u vašem domu: Odabir i uzgoj

Sve popularniji trend u domaćem vrtlarstvu su agrumi, koji donose miris Mediterana direktno na vaše terase i u dvorišta. Bilo da vas privlači egzotično voće ili provereni klasici, citrusi sadnice su postale lako dostupne i prilagođene za uzgoj u našim klimatskim uslovima, uz adekvatnu zaštitu tokom zime.

## Najpopularnije vrste za saksijski uzgoj

Kada se biraju sadnice pomorandže (često tražene i kao pomorandze sadnice), mnogi se odlučuju za varijante koje mogu uspeti u ograničenom prostoru. Drvo narandze u saksiji ne samo da rađa ukusne plodove, već služi i kao prelepa dekorativna biljka. Za one sa manje prostora, patuljasta pomorandza ili mini pomorandze cena kojih je često vrlo pristupačna, predstavljaju idealno rešenje. Takođe, sadnice kumkvata su apsolutni hit jer se ovaj mali citrus jede sa korom i veoma je otporan.

## Ponuda i dostupnost

Na tržištu se mogu naći raznovrsne egzotično voće sadnice, a pored narandži, kupci se najčešće opredeljuju za sadnice mandarine zbog njihove slatkoće i mirisa. Ukoliko vas brine budžet, drvo pomorandze cena varira u zavisnosti od starosti i veličine stabla, dok se standardne sadnice pomorandze cena kreću u rangu ostalog kvalitetnog sadnog materijala.

Bez obzira na to da li tražite tropsko voce sadnice za svoj staklenik ili samo jedan detalj za sunčani prozor, egzoticno voce poput ovih citrusa uneće potpuno novu energiju u vaš prostor.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Tropske sadnice su u prvoj klasi kvaliteta, prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'tropsko-i-egzoticno-voce', 3000::numeric, null::numeric, false, '/sadnice/sadnice-pomorandze.webp', '/sadnice/sadnice-pomorandze-2.webp', array['/sadnice/sadnice-pomorandze-2.webp']::text[], 'in_stock'),
  ('Sadnice Kumkvata', 'sadnice-kumkvata', '## Karakteristike:

Sadnice Kumkvata je vrsta citrusnog voća, veoma slatkastog ukusa, a ono što ga razlikuje od ostalih citrusnih voćkica je to što se jede zajedno sa korom.

Dostupan je tokom cele godine, prvobitno je uzgajan samo u Kini, a danas je njegova proizvodnja proširena po celom svetu.

Na ostrvu Krf se uzgaja dosta a ima i cuveni liker koji se proizvodi bas na Krfu.

Ovo voće kao i većina citrusa sadrži velike količine vitamina A, C i E kao i fitonutrijenata koji nas štite od lošeg uticaja slobodnih radikala.

Jača imunitet. Kumkvat je fenomenalan izvor vitamina C, i to sadrži čitavih 43,9 miligrama na 100 grama što je 73 odsto od preporučene dnevne doze. Zbog tolike koncentracije vitamina C, odličan je za jačanje imuniteta, a štiti i od prehlade, gripa kao i drugih uobičajenih infekcija.

## Kumkvat: Najzahvalniji citrus za saksijski uzgoj

Kada su u pitanju agrumi koji se mogu uspešno gajiti u stanu ili na terasi, kumkvat je neprikosnoveni favorit. Ovo egzotično voće prepoznatljivo je po sitnim, narandžastim plodovima koji se jedu zajedno sa korom, pružajući savršen spoj slatkog i kiselog ukusa.

Za one koji žele trenutni vizuelni efekat, najbolji izbor je kumkvat sadnica sa plodovima. Ovakav kumkvat sa plodovima ne samo da izgleda dekorativno, već vam omogućava da odmah uživate u njegovim blagodetima.

## Cena i održavanje

Kada se istražuju citrusi, često se poredi kumkvat sadnice cena sa ostalim vrstama poput limuna ili pomorandže. Iako cena može varirati od starosti stabla, investicija u kvalitetne kumkvat sadnice se brzo isplati kroz dugovečnost biljke i obilje plodova svake godine.

Bez obzira na to da li prvi put kupujete kumkvat ili već imate iskustva sa tropskim vrstama, ovaj mali džin među citrusima će sigurno postati glavna zvezda vašeg zelenog kutka.

## Sadnice Kumkvata

## Delotvorna dejstva:

Štiti od kancerogenih obolenja. Kumkvat sadrži velike količine antioksidanata kao što su već navedeni vitamin C, ali i vitamini A i E. Pored vitamina tu su i dobre količine fitonutrijenata flavonoida kao što su karoten, tanin, zeksantin, pektin, … Antioksidanti i fitonutrijenti štite telo od slobodnih radikala koji su zaslužni za nastanak mnogih bolesti.

Poboljšava kardiovaskularno zdravlje. Konzumacijom kumkvata snižavate povišen holesterol i trigliceride u krvi što utiče na dobar protok krvi i smanjenje rizika od moždanog i srčanog udara.

## Medicinska preporuka:

Ova voćka je bogata kalijumom koji održava dobar nivo tečnosti u telu, a to je od velikog značaja za dobar krvni pritisak i otkucaje srca. Pored svega toga tu su i zdrave omega 3 i omega 6 masne kiseline poznate da su od velikog značaja za zdravlje kardiovaskularnog sistema.

Štiti od dijabetesa. Zbog svih antioksidanata koji idu u paru sa zdravim dijetalnim vlaknima i omega 6 i omega 3 masnim kiselinama koji pod kontrolom drže nivo triglicerida, kumkvat je voćka odlična za smanjenje rizika od dijabetesa tipa 2.

Štiti od upala. Fitonutrijenti, antioksidanti i tanini su dokazano snažni borci protiv upalnih stanja u organizmu koje uzrokuju slobodni radikali. Kumkvat se odličnim pokazao u prevenciji artritisa i krutih arterija.

Podiže nivo energije. Neka se ova neobična voćka obavezno nađe u vašim jutarnjim šejkovima jer je odličan izvor riboflavina koji dokazano ubrzava metabolizam i potpomaže probavu ugljikohidrata, proteina i masti. Veoma je efektan za brz nalet energije.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'tropsko-i-egzoticno-voce', 3000::numeric, null::numeric, false, '/sadnice/sadnice-kumkvata.webp', '/sadnice/sadnice-kumkvata-2.webp', array['/sadnice/sadnice-kumkvata-2.webp', '/sadnice/sadnice-kumkvata-3.webp']::text[], 'in_stock'),
  ('Sadnice Ruža Polijanta Laminuet', 'sadnice-ruza-polijanta-laminuet', 'Karakteristike:

Raste u visinu 40-90 cm.

Ima mnogo cvetova jakog mirisa u raznim bojama.

Sadi se na 30 cm razdaljine.

Izuzetno obilno i neprekidno cveta.

Izuzetan efekat se postiže sadnjom u grupi.

Pogodna za sadnju u saksijama i žardinjerama.

Mnogocvetnica. Cveta u buketima pa se naziva jos i buketuša, parkovska, polijanta.

Sadnice Ruža Polijanta Laminuet cvetovi vrlo privlacni,šareni belo-ružicasti sa crvenim obodom.Obilno i neprekidno cvetanje tokom cele godine.Otporna na bolesti,visine od 40-90cm.

Polijante ili floribunde su ruže cija je osnovna karakteristika obilno i neprekidno cvetanje tokom cele godine,brzo obnavljanje cvetanja. Rastu od 40-90 cm visine,u zavisnosti od sorte, mesta sadenja i klime. Cvetovi se najcešce formiraju u buketicima,na jednom izbojku formira se više cvetova,najcešce od 5-9. Zbog obilnog cvetanja sadenjem u grupi postižu se jako obojeni efekti.

Ovo su ruže širokog spektra korišcenja,pogodne kod svih tipova kucnih vrtova,pored staza,u parkovima,kao cvetne žive ograde,leje i bordure. Sade se na rastojanju od 25-35 cm ili 6-8 biljaka po m2.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'ruze-polijante', 300::numeric, null::numeric, false, '/sadnice/sadnice-ruza-polijanta-laminuet.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Ruža Polijanta Mini Yellow', 'sadnice-ruza-polijanta-mini-yellow', 'Karakteristike:

Žute boje

Prijatnog mirisa

Visine do 0,4m

Cveta cele godine

Sadnice Ruža Polijanta Mini Yellow pogodna za sadnju u žardinjerama i pored staza

Polijante su vrsta ruža koje obilno i neprekidno cvetaju tokom cele godine i brzo obnavljaju cvetove. Cvetovi se formiraju u buketićima, najčešće od 5-9 cveta u buketu. Ove sorte ruže su pogodne kod kućnih vrtova, pored staza, u parkovima, kao cvetne žive ogradei leje.

SADNJA: Sade se na rastojanju od 25-35cm ili 6-8 biljaka po m2. Sadnice ruže zahtevaju posebnu pripremu pre sadnje.

Pre sadnje koren se stavi oko jedan sat, u gustu mešavinu zemlje i vode. Ako su oštećeni koren i stabljika prekratite ih do zdravog dela.

Nakon što ste pripremili tlo i označili razmake sadnje iskopajte rupu, širine i dubine 30 cm. Izvađeno zemljište pomešajte sa tresetom ili kompostom.

Na dno jame napravite humku i oko nje pravilno raširite koren. Mesto kalemljenja treba da bude u ravnini površine zemlje. Nakon toga, rupu napola napunite pripremljenom mešavinom i pritisnite.

Zatim napunite do vrha, ponovo pritisnite i obilno zalijte. Ako postoji opasnost od smrzavanja, ružu nagnite do 2/3 visine nadzemnog dela. Kad se ruža „primi“ nagrnuto zemljište uklonite.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'ruze-polijante', 300::numeric, null::numeric, false, '/sadnice/sadnice-ruza-polijanta-mini-yellow.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Ruža Polijanta Porcelina', 'sadnice-ruza-polijanta-porcelina', 'Karakteristike:

Bele boje

Blagog mirisa

Visine do 0,5m

Cveta cele godine

Pogodna za sadnju u žardinjerama i pored staza.

Sadnice Ruža Polijanta Porcelina – hibridi ili mnogocvetnice

Sadnice Ruža Polijante Porcelina – hibridi ili mnogocvetnice ove ruže su dobijene ukrštanjem dalekoistočne ruže R. Multiflora sa evropskim i bliskoistočnim ružama. Zatim su vršena dalja ukrštanja sa čajnim i čajnohibridnim ružama, pri čemu su dobijene poliante – hibridi.

Ove ruže obilno cvetaju u toku cele godine, i to u obliku grozdova ili buketa. One jako lepo deluju na otvorenom prostoru, u parkovima i na travnjacima.

Veoma brzo obnavljaju cvetove, tako da stičemo utisak da ne precvetavaju uopšte. Cvetovi se formiraju u buketima (pet i više).

Visina cveta od tla je na četrdeset do pedeset centimetara pa na više u zavisnosti od vrste. Idealne su za sađenje uz staze, pored delova koje želimo vizuelno da odvojimo (kaskadne žardinjere) rondele.

Ne treba im se rezati cvet.

Otporne su na mraz, a trajnost cveta je oko 20 dana.

Sade se do šest komada po kvadratnom metru u polje.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'ruze-polijante', 300::numeric, null::numeric, false, '/sadnice/sadnice-ruza-polijanta-porcelina.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Polijanta Lili Marlen', 'sadnice-polijanta-lili-marlen', 'Karakteristike:

Pogodna za sadnju u žardinjerama i pored staza.

Krupni plameno crveni cvetovi,cveta neprekidno i obilno i brzo obnavlja cvetanje.Sadenjem u masi njen izuzetan izgled dolazi do izražaja.Naraste do 70 cm visine.

## Sadnice Polijanta Lili Marlen

Polijante ili floribunde su ruže cija je osnovna karakteristika obilno i neprekidno cvetanje tokom cele godine,brzo obnavljanje cvetanja. Rastu od 40-90 cm visine,u zavisnosti od sorte, mesta sadenja i klime. Cvetovi se najcešce formiraju u buketicima,na jednom izbojku formira se više cvetova,najcešce od 5-9.Zbog obilnog cvetanja sadenjem u grupi postižu se jako obojeni efekti.

Ovo su ruže širokog spektra korišcenja,pogodne kod svih tipova kucnih vrtova,pored staza,u parkovima,kao cvetne žive ograde,leje i bordure.Sade se na rastojanju od 25-35 cm ili 6-8 biljaka po m2.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'ruze-polijante', 300::numeric, null::numeric, false, '/sadnice/sadnice-polijanta-lili-marlen.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Polijanta Lambada Narandžasta', 'sadnice-polijanta-lambada-narandzasta', 'Sadnice Polijante Lambada Narandžasta – Raskošni Narandžasto-Koralni Buket, Neprekidno Cvetanje i Lako Održavanje

Polijanta (mnogocvetna) ruža Lambada je jedna od najatraktivnijih i najdinamičnijih sorti ruža u hortikulturi. Prepoznatljiva je po svojoj jarkoj, toplo-narandžastoj boji sa koralnim i bakarnim nijansama, kao i po tome što na jednoj stabljici formira čitave bukete cvetova koji privlače poglede izdaleka.

Kao i sve kvalitetne polijante,Sadnice Polijanta Lambada Narandžasta se odlikuje izuzetno dugim i bogatim periodom cvetanja, kompaktnošću i visokom otpornošću. Idealna je za cvetne leje, bordure duž staza, ali i za gajenje u saksijama i žardinjerama na terasi ili balkonu.

Zašto Odabrati Sadnice Ruže Lambada?

• Jarka i Nesvakidašnja Boja: Cvetovi osvežavaju prostor toplim tonovima narandžaste, koralne i breskvaste boje koji ne blede lako na suncu.
• Mnogocvetna Formacija (Polijanta): Formira bogate grozdaste cvasti sa velikim brojem pupoljaka na svakoj grani.
• Neprekidno Cvetanje: Cveta u talasima od kasnog proleća pa sve do prvih jesenjih mrazeva (od maja do novembra).
• Kompaktan i Gust Grm: Raste u obliku gustog, urednog žbuna koji se lako uklapa u bilo koji deo dvorišta ili bašte.
• Visoka Otpornost: Pokazuje odličnu otpornost na mraz, gradske uslove i uobičajene bolesti ruža (pepelnica i crna pegavost).

Karakteristike Sorte i Uzgoja

• Vreme Cvetanja: Od maja do prvih jesenjih mrazeva (stalnocvetajuća)
• Visina Grma: 50 cm – 70 cm (kompaktan i žbunast rast)
• Boja Cvetova: Intenzivno narandžasta sa koralno-bakarnim prelivima
• Položaj: Puno sunce do blaga polusenka (na suncu daje najintenzivniju boju i najviše cvetova)
• Zemljište: Plodno, rastresito i dobro drenažno zemljište bogato humusom

Karakteristike:

Narandžaste boje

Prijatnog mirisa

Visine do 0,6m

Cveta cele godine

## Sadnice Polijanta Lambada Narandžasta

Pogodna za sadnju u žardinjerama i pored staza.

Ruže polijante ili buketuše obilno i neprekidno cvetaju cele godine. Veoma brzo obnavljaju cvetove, tako da stičemo utisak da ne precvetavaju uopšte. Cvetovi se formiraju u buketima (pet i više).

Visina cveta od tla je na četrdeset do pedeset centimetara pa na više u zavisnosti od vrste. Idealne su za sađenje uz staze, pored delova koje želimo vizuelno da odvojimo (kaskadne žardinjere) rondele. Sade se do šest komada po kvadratnom metru u polje.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'ruze-polijante', 300::numeric, null::numeric, false, '/sadnice/sadnice-polijanta-lambada-narandzasta.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Polijanta ruža Nina Vejbl', 'sadnice-polijanta-ruza-nina-vejbl', 'Karakteristike:

-Ruža polijanta

-Bordo karmin boje

-Prijatnog blagog mirisa

-Visine do 0.5 metara

-Cveta tokom cele godine

-Pogodna za sadnju žardinjera i pored staza

Sadnice Polijanta ruža Nina Vejbl ili floribunde se još nazivaju i mnogocvetnim ružama, to su ruže čija je osnovna karakteristika obilno i neprekidno cvetanje tokom cele godine i brzo obnavljanje cvetanja.

Rastu od 40-90 cm visine,u zavisnosti od sorte, mesta sađenja i klime. Čine mali žbun od ruža 40 do 60cm širine. Cvetovi se najčešće formiraju u buketićima, na jednom izbojku formira se više cvetova, najčešće od 5-9.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'ruze-polijante', 300::numeric, null::numeric, false, '/sadnice/sadnice-polijanta-ruza-nina-vejbl.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Jabuke Kolačara', 'sadnice-jabuke-kolacara', 'Sadnice Jabuke Kolačara je stara sorta koja je zastupljena vekovima kod nas. Obično je prekrivena crvenim prugama i tačkama. Meso je belo, i ima kiseo ukus sa malo šećera, pa je pogodan za dijabetičare.

Sazreva u oktobru, može dugo da ostane i posle mrazeva na stablu. Vrlo je rodna sorta, traži slobodan rast, tako da nije za guste sadnje. Odraslo drvo može da rodi i po 200 kilograma i da doživi 100 godina. Otporna je na sve bolesti.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-jabuke', 300::numeric, null::numeric, false, '/sadnice/sadnice-jabuke-kolacara.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Jabuka Kožara', 'sadnice-jabuka-kozara', 'Odomacena sorta, smatra se da je poreklom iz Francuske. Pocetkom 20. veka bila je jedna od vodecih sorti našeg podrucja, a danas se još može pronaci u našim zasadima i na pijacama.

Sadnice Jabuka Kožara sazreva krajem septembra, pocetkom oktobra. Ovo je veom cenjena sorta posebne arome i ukusa. Ima krupan plod, okruglasto-pljosnatog oblika, sa izraženom rdastom, hrapavom pokožicom. Meso ploda je zelenkasto belo, topljivo, socno, osvežavajuce, vinsko kiselog ukusa.

Plod je otporan na vecinu biljnih bolesti i može da se uzgaja bez zaštite. Plodovi se u obicnim uslovima mogu cuvati do januara. Stablo veoma sporo raste, ali je snažno, dugovecno u povoljnim uslovima i može da dostigne veliku visinu sa ogromnom krošnjom. Ova sorta pogodna je za organsku proizvodnju.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-jabuke', 300::numeric, null::numeric, false, '/sadnice/sadnice-jabuka-kozara.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Lešnika Istarski Dugi', 'sadnice-lesnika-istarski-dugi', 'Sadnice Lešnika Istarski Dugi

## 🍂 Sadnice lešnika istarski dugi

## Opis sorte

Sadnice lešnika istarski dugi je tradicionalna, visokokvalitetna sorta lešnika poreklom iz Istre. Cenjena je zbog izuzetnog ukusa, pouzdanog prinosa i otpornosti na bolesti. Plodovi su izduženi, krupni, sa tankom, lako lomljivom ljuskom i bogatim jezgrima, što ovu sortu čini vrlo traženom na tržištu.

🌰 Karakteristike ploda:

• Izdužen oblik, prosečne dužine 2,2–2,5 cm
• Tanak omotač – lako se lomi
• Jezgro krupno, oko 45–50% mase ploda
• Izuzetno prijatan, sladak ukus
• Pogodno za konzumaciju i preradu

🌿 Karakteristike biljke:

• Raste u obliku žbuna ili manjeg stabla
• Dobra bujnost i rano stupanje u rod
• Cveta rano – muški i ženski cvetovi u isto vreme
• Dobar oprašivač: preporučuje se kombinacija s drugim sortama poput Rimski ili Halle’sche Riesen
• Otporna na niske temperature i većinu bolesti

📅 Vreme sazrevanja:Kraj avgusta do sredine septembra.

📍 Pogodna za uzgoj u:Kontinentalnim, brdsko-planinskim i primorskim predelima. Uspeva u plodnim, dobro dreniranima zemljištima sa sunčanim položajem.

Sadnice lešnika Istarski dugi su dosta bujne i obilne. Cvetaju ranije. Relativno je otporna prema mrazevima i lisnoj grinji. Rađa obilno i redovno svake godine.

Plod je vrlo krupan (oko 3,5g), oduguljast i lep. U grozdu se obično nalaze po 5 ploda. Zreli plodovi teže ispadaju pa se berba ne može mehanizovati. Randman je oko (46%).

Lešnik Istarski dugi je osetljiv na sušu i nije pogodan za mehanizovanu berbu.

Sazrevanje: Krajem avgusta

Ova sorta je dosta osetljiva na sušu.

Sorta lešnika „Istarski dugi“ je poreklom iz istre, Hrvatska. Stablo je vrlo bujno i vrlo rodno. Za ovu sortu lešnika je dobar oprašivač Rimski.

Omotač ploda je veoma razvijen – duži je od ploda i plodovi iz njega teško ispadaju, što se smatra nedostatkom jer se berba ne može vršiti mehanizacijom.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-lesnika', 300::numeric, null::numeric, false, '/sadnice/sadnice-lesnika-istarski-dugi.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Lešnika Rimski', 'sadnice-lesnika-rimski', 'Sadnice lešnika rimski je srednje bujan do bujan. Stvara mnogo izdanaka sto smatraju manom ove sorte. Sadnica lesnika cveta srednje kasno i dobro rađa.

Zemlja porekla : Italija

Sazrevanje : Početkom septembra

Podloga : Izdanak (svoja podloga) ili Mečja leska

Osobine : Sadnice lesnika – Rimski je srednje bujan do bujan. Stvara mnogo izdanaka sto smatraju manom ove sorte. Sadnica lesnika cveta srednje kasno i dobro rađa.

Plod: Plod je krupan (3-3,5g), okruglasto-pljosnatog oblika. Oblik i veličina ploda su dosta neujednačeni, a oblik je često nepravilan ,uglast, sa izraženim šavom. U račvici se obično nalaze po 3-4 ploda. Zreli plodovi lako ispadaju. Randman je srednje visok (40-45%). Jezgro je krupno, slatkog ukusa, slabije izražene arome.

Ocena: Lešnik Rimski sadrži dosta veliki procenat praznih plodova, a oko 5% plodova sadrži dvostruke jezgre. Spada u prateće sorte. Preporučuje se za gajenje kao oprašivač za Istarski dugi i Enis.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-lesnika', 600::numeric, null::numeric, false, '/sadnice/sadnice-lesnika-rimski.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnica Višnje Marela', 'sadnica-visnje-marela', '## Sadnica višnje marela je hibrid trešnje i višnje. Plod je srednje krupan do krupan, crvene boje. Stablo likom na trešnju, a plod na višnju.

## 🍒 Višnja Marela – Opis sorte

Sadnica višnje marela je domaća, priznata i vrlo rodna sorta višnje, cenjena zbog krupnih plodova, odličnog ukusa i višestruke namene. Spada u industrijske i stonosočne sorte, pogodna za sve vidove prerade (sok, džem, kompot) ali i za svežu potrošnju.

🌱 Karakteristike biljke:

• Srednje bujna, redovno i obilno rađa
• Samooplodna – ne zahteva oprašivače
• Otporna na mraz i prilagođena različitim klimatskim uslovima
• Pogodna za uzgoj u voćnjacima i manjim okućnicama

🍒 Karakteristike ploda:

• Plod je krupan, tamnocrven, sjajan
• Sočan i aromatičan, osvežavajućeg, prijatnog ukusa
• Koštica se lako odvaja od mesa
• Sazreva krajem juna – rani letnji period

📍 Napomena:Zbog samoplodnosti i obilnog roda, Marela je čest izbor i za profesionalne zasade, kao i za hobiste. Zahvalna je za održavanje i brzo ulazi u rod.

Meso je crveno, sočno, slatkokiselkastog ukusa. Specifičnost marele je ta da ne sazrevaju odjednom i imaju otpornost prema mohiliji. Marela je pogodna za sadnju oko kuća i na vikendicama.

Kalemi se na svim podlogama kao i trešnja i višnja. Veoma je pogodna za organsku proizvodnju.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-visnje', 300::numeric, null::numeric, false, '/sadnice/sadnica-visnje-marela.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Lešnika Halski Džin', 'sadnice-lesnika-halski-dzin', 'Sadnice lesnika Halski Džin su dosta bujne. Cvetaju kasno. Relativno je otporna prema mrazevima i lisnoj grinji. Osrednje je rodnosti.

Plod je vrlo krupan (oko 3,5g), okruglasto kupastog oblika, pri osnovi je širok, a pri vrhu konusan. U račvici se obično nalaze po 2-3 ploda. Zreli plodovi lako ispadaju. Randman je dosta nizak (38-40%). Jezgra je krupna, slatkog ukusa, osrednje arome.

Zemlja porekla : Nemačka

Sazrevanje : Početkom septembra

Podloga : Izdanak (svoja podloga) ili Mečja leska

Osobine : Sadnice lesnika Halski Džin su dosta bujne. Cvetaju kasno. Relativno je otporna prema mrazevima i lisnoj grinji. Osrednje je rodnosti.

Plod: Plod je vrlo krupan (oko 3,5g), okruglasto kupastog oblika, pri osnovi je širok, a pri vrhu konusan. U račvici se obično nalaze po 2-3 ploda. Zreli plodovi lako ispadaju. Randman je dosta nizak (38-40%). Jezgra je krupna, slatkog ukusa, osrednje arome.

Ocena: Lešnik Halski Džin se pretežno se koristi za stonu potrošnju. Spada u prateće sorte. Formira dosta resa i dobar je oprašivač za sorte Istarski dugi i Enis.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-lesnika', 600::numeric, null::numeric, false, '/sadnice/sadnice-lesnika-halski-dzin.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Enis Lešnika', 'sadnice-enis-lesnika', 'Sadnice Enis Lešnika poreklom je iz SAD. Spada u novije sorte I visoko je kvalitetna sorta. Ima lepe, vrlo krupne plodove (oko 4,7g) loptasto do malo izduzenog oblika, svetle i prugaste ljuske. Kasno cveta. Rese a i zenski gametofiti su zreli najcesce u martu. Kasno cveta i sazreva kasno.

Randman jezgra je oko 49%. Omotac ploda je umereno razvijen, a plodovi pri tresenju lako ispadaju pa se preporucuje za masovno gajenje u plantazama. Nije osetljiv prema niskim temperaturama.

Dobra je i redovna rodnost. Ovo je najkrupnija sorta lesnika. Dobri oprasivaci su mu: Halski dzin, Contorta, Purpurea maxima.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-lesnika', 600::numeric, null::numeric, false, '/sadnice/sadnice-enis-lesnika.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Višnje Šumadinke', 'sadnice-visnje-sumadinke', 'Sadnice Višnje Šumadinke sazreva početkom jula, prva dekada, na stablu srednje bujnosti. Uglavnom se gaji u gustoj sadnji (4×3 m ili 4×2.5 m) na kruni u tipu vaze a pošto se odlikuje dobrom rodnošću i ako se primeni dobra agrotehnika prinosi mogu da idu i na 25 t/ha. Karakteriše se takođe dobrom otpornošću na mraz i sušu kao i odličnom samooplodnošću.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-visnje', 220::numeric, null::numeric, false, '/sadnice/sadnice-visnje-sumadinke.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Višnje Oblačinske', 'sadnice-visnje-oblacinske', 'Sadnice Višnje Oblačinske – Apsolutni Šampion Rodnosti, Najtraženija Sorta za Preradu i Domaće Sokove

Sadnice Višnje Oblačinske je najpoznatija, najzastupljenija i najefikasnija autohtona sorta višnje na našim prostorima. Reč je o industrijskoj i stonom sortu sitnijeg stabla ali enormne rodnosti, koja predstavlja temelj domaće proizvodnje višnje.

Prepoznatljiva je po tamnocrvenim, sočnim plodovima ujednačene veličine, izuzetno pogodnim za mehanizovanu berbu, zamrzavanje, pravljenje sokova, džemova, slatka i čuvene domaće višnjevače. Zbog svoje skromnosti u pogledu zemljišta i izuzetne otpornosti na niske zimske temperature, Oblačinska višnja je prvi izbor kako za velika komercijalna poljoprivredna gazdinstva, tako i za svako seosko ili porodično imanje.

Zašto Odabrati Sadnice Oblačinske Višnje?

• Enormna i Redovna Rodnost: Rađa izuzetno obilno i stabilno svake godine, brzo stupa na rod (često već u drugoj ili trećoj godini).
• Potpuno Samooplodna Sorta: Ne zahteva nikakve oprašivače u blizini – cveta ujednačeno i zametne ogroman broj plodova samostalno.
• Nezaobilazna za Preradu: Plodovi imaju intenzivno crveno meso i crveni sok, bogat kiselinama i šećerima, što je čini br. 1 sortom za industriju i preradu.
• Kompaktno i Skromno Stablo: Formira prirodno manje, žbunasto stablo ili nisku krošnju, što znatno olakšava berbu i održavanje.
• Izuzetna Otpornost na Mraz i Sušu: Odlično podnosi oštre zime, kasne prolećne mrazeve i skromnije, posnije tipove zemljišta.

Karakteristike Sorte i Uzgoja

• Vreme Zrevanja: Druga polovina juna (srednje rana sorta)
• Težina Ploda: 3 g – 4 g (sitniji do srednje krupni, ujednačeni plodovi)
• Boja Ploda i Soka: Tamnocrvena pokožica / Rubinsko crveno meso i sok
• Oprašivanje: Samooplodna
• Razmnožavanje / Podloga: Izdanak (iz sopstvenog korena) ili kalemljena na magrivu/divlju višnju

## Sadnice Višnje Oblačinske

• Razmak Sadnje: Zbog kompaktnog rasta stabla, uspešno se sadi na manjim razmacima (npr. 4 m x 2.5 m ili 4 m x 3 m), čime se dobija izuzetno veliki broj stabala po hektaru ili aru.
• Priprema Zemljišta: Iako uspeva na posnijim terenima, nabolje rezultate daje na dobro propusnim, osunčanim zemljištima gde nema zadržavanja ležeće vode.
• Nega nakon Sadnje: Sadnicu po sadnji obilno zaliti i prekratiti na željenu visinu debla (obično na 50–70 cm) radi formiranja niskog, žbunastog oblika pogodnog za lakšu berbu.

Sadnica Oblačinske visnje je dosta zastupljena i tražena sorta. Samoplodna je i vrlo rodna. Pokožica ploda je tamno-crvena a meso je crveno. Slabe je bujnosti, rađa obilno i redovno. Nema velike zahteve po pitanju uslova gajenja tako da dobro uspeva i na siromašnijim zemljištima.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-visnje', 300::numeric, null::numeric, false, '/sadnice/sadnice-visnje-oblacinske.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Kajsije Roksana', 'sadnice-kajsije-roksana', 'Sadnice Kajsije Roksana (Roxana) – Krupna Italijanska Sorta, Kasno Zrevanje i Vrhunski Prinos

Kajsija Roksana je jedna od najatraktivnijih i najcenjenijih kasnih sorti kajsije na našem tržištu. Potiče iz Italije i prepoznatljiva je po svojim izuzetno krupnim plodovima koji neretko dostižu težinu i preko 100 grama, što je svrstava u sam vrh po veličini među svim sortama kajsija.

Zbog svog kasnog vremena zrevanja (druga polovina avgusta), Roksana dolazi na berbu u trenutku kada je ponuda ostalih sorti na tržištu već pri kraju. To voćarima omogućava postizanje vrhunske prodajne cene, dok u porodičnim voćnjacima produžava uživanje u svežim kajsijama duboko u kasno leto.

Zašto Odabrati Sadnice Kajsije Roksana?

• Izuzetno Krupni Plodovi: Rađa impresivne, krupne do veoma krupne plodove (80 g – 110 g) jajastog oblika koji plene izgledom.
• Privlačan Kolorit: Pokožica je intenzivno narandžasta, a sa sunčane strane prekrivena prelepim jarkocrvenim rumenilom.
• Kasna Berba za Maksimalan Profit: Sazreva u avgustu kada je potražnja za svežom kajsijom velika, a ponuda na pijacama i u marketima znatno manja.
• Sočno i Čvrsto Meso: Meso ploda je narandžasto, čvrsto, sočno i prijatnog slatko-nakiselog ukusa sa lakim odvajanjem od koštice.
• Odlična Transportabilnost: Plodovi su čvrsti i izuzetno dobro podnose berbu, pakovanje, transport i kraće skladištenje bez gubitka kvaliteta.

Karakteristike Sorte i Uzgoja

• Vreme Zrevanja: Druga polovina avgusta (kasna sorta)
• Težina Ploda: 80 g – 110 g
• Boja Ploda i Mesa: Narandžasta sa jarkocrvenim rumenilom / Meso narandžasto i čvrsto
• Oprašivanje: Djelimično samooplodna (za maksimalne i redovne prinose preporučuje se oprašivač u blizini)
• Podloga: Džanarika – obezbeđuje snažan korenov sistem, stabilnost i dugovečnost stabla

Sadnice Kajsije Roksana

• Osunčani i Topli Tereni: Birajte osunčana mesta sa dobrom provetrenošću kako bi plodovi razvili svoju punu veličinu i intenzivno crveno rumenilo.
• Priprema Sadne Rupe: Iskopati prostranu rupu, koren pre sadnje blago osvežiti skraćivanjem žila, pa zemlju pomešati sa kvalitetnim humusom ili dobro pregorelim stajnjakom.
• Rezidba po Sadnji: Nakon sadnje sadnicu skratiti na željenu visinu (obično 70–80 cm) radi pravilnog formiranja provetrene krunice koja će nositi krupne plodove.

Sadnice Kajsije Roksana vode poreklo iz Avganistana. Slabo je bujna sorta sadnice kajsije.

Plodovi su kajsije okruglog oblika i vrlo su krupne. Jarko je narandžaste boje, skoro do crvene. Meso ploda je takođe narandžaste boje, sočno, izuzetno slatkog ukusa, tvrdo i veoma lako se odvaja od koštice.

Delimično je otporna na virus šarke.

Sazreva krajem jula i početkom avgusta meseca.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-kajsije', 350::numeric, null::numeric, false, '/sadnice/sadnice-kajsije-roksana.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Kajsije Mađarska Najbolja', 'sadnice-kajsije-madjarska-najbolja', 'Sadnice Kajsije Mađarska Najbolja – Neprikosnoveni Klasik, Krupni Plodovi i Sam Vrh za Rakiju i Džem

Sadnice Kajsije Mađarska Najbolja (Ungarische Beste) je vodeća, najraširenija i najcenjenija sorta kajsije na našim prostorima. Sa razlogom nosi svoj naziv – decenijama predstavlja zlatni standard po pitanju kvaliteta ploda, rodnosti i prepoznatljivog, punog ukusa prave domaće kajsije.

Ova sorta je nezamenljiva u voćarstvu jer pruža savršen balans između sveže potrošnje i prerade. Zbog izuzetno visokog procenta šećera, suve materije i intenzivne arome, Mađarska Najbolja je prvi izbor voćara za pečenje vrhunske rakije kajsijevače, kao i za pripremu domaćih džemova, pekmeza i sokova.

Zašto Odabrati Sadnice Sorte Mađarska Najbolja?

• Apsolutni Lider za Preradu i Rakiju: Plodovi bogati šećerom i aromatičnim materijama daju rakiju najviše kategorije i džemove prelepe boje i teksture.
• Krupni i Atraktivni Plodovi: Plodovi su krupni (50–60 g), okruglasti, jarko narandžaste boje sa prelepim crvenim rumenilom na sunčanoj strani.
• Samooplodna Sorta: Ne zahteva oprašivače u blizini – daje redovne i obilne prinose i kada se posadi kao pojedinačno stablo u dvorištu.
• Sočno i Aromatično Meso: Meso se lako odvaja od koštice, sočno je, slatko-nakiselo i izuzetno prijatnog mirisa.
• Visoka Rodnost: U punom rodu daje izuzetno bogatu berbu koja opravdava svako ulaganje.

Karakteristike Sorte i Uzgoja sadnice Kajsije Mađarska Najbolja

• Vreme Zrevanja: Druga polovina jula (srednje rana do srednje kasna sorta)
• Težina Ploda: 50 g – 65 g
• Boja Ploda i Mesa: Jarkonarandžasta sa crvenim peghama / Meso narandžasto, čvrsto i sočno
• Oprašivanje: Samooplodna (samoplodna)
• Podloga: Džanarika (sa posrednikom ili bez) – obezbeđuje dobro ukorenjavanje, stabilnost i dugovečnost

Sadnice Kajsije Mađarska Najbolja vode poreklo iz Mađarske. Spada u bujne sorte koje dobro, obilno i redovno rađaju.

Plodovi su kajsije okruglog oblika i srednje veličine do krupni. Narandžaste je boje sa crvenim pegama. Meso ploda je narandžaste boje, sočno, slatkog ukusa, blago nakiselo i dobro se odvaja od koštice.

Sazreva u prvoj polovini jula meseca.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-kajsije', 350::numeric, null::numeric, false, '/sadnice/sadnice-kajsije-madjarska-najbolja.webp', '/sadnice/sadnice-kajsije-madjarska-najbolja-2.webp', array['/sadnice/sadnice-kajsije-madjarska-najbolja-2.webp']::text[], 'in_stock'),
  ('Sadnica Kajsije Kečkemetska Ruža', 'sadnica-kajsije-keckemetska-ruza', 'Sadnice Kajsije Kečkementska Ruža – Proverena Kasna Sorta, Vrhunska Aroma i Otpornost na Mraz

Sadnica Kajsije Kečkemetska Ruža je jedna od najcenjenijih i najpouzdanijih kasnih sorti kajsije na našim prostorima. Potiče iz Mađarske i poznata je po svojoj izuzetnoj otpornosti na niske zimske temperature i prolećne mrazeve. Zbog kasnijeg vremena cvetanja, ova sorta uspešno izbegava rane prolećne mrazeve koji često znaju da skine rod ranijih sorti kajsija.

Prepoznatljiva je po karakterističnim, blago spljoštenim plodovima sa prelepim rumenilom, sočnim mesom i neodoljivom, aromatičnom slasti. Izuzetan je izbor za porodične voćnjake, ali i za komercijalnu proizvodnju i preradu u vrhunsku rakiju kajsijevaču, džemove i sokove.

Zašto Odabrati Sadnica Kajsije Kečkemetska Ruža?

• Izbegava Prolećne Mrazeve: Cveta dosta kasno, što drastično smanjuje rizik od izmrzavanja cvetova i zametnutih plodova tokom ranih prolećnih zahlađenja.
• Prepoznatljiv Ukus i Aroma: Plodovi imaju puno, slatko i aromatično meso sa blagom osvežavajućom kiselinom – idealno za svežu potrošnju i sve vrste prerade.
• Vrhunska Sorta za Rakiju: Zbog visokog sadržaja šećera i izražene arome, spada u sam vrh najtraženijih sorti za pečenje vrhunske voćne rakije.
• Samooplodna Sorta: Ne zahteva oprašivače u blizini – daje redovne i obilne prinose i kada je posađena pojedinačno u dvorištu.
• Lako Odvajanje Koštice: Meso se lako odvaja od koštice, što znatno olakšava pripremu voća za džemove i industrijsku preradu.

Karakteristike Sorte i Uzgoja

• Vreme Zrevanja: Druga polovina jula / početak avgusta (kasna sorta)
• Težina Ploda: 40 g – 50 g (srednje krupni plodovi asymmetricalno spljoštenog oblika)
• Boja Ploda i Mesa: Svetložuta do narandžasta sa prepoznatljivim crvenim rumenilom / Meso narandžasto
• Orašivanje: Samooplodna sorta (ne zahteva oprašivača)
• Podloga: Džanarika (sa posrednikom ili bez) – obezbeđuje dobro ukorenjavanje i otpornost

Sadnica Kajsije Kečkemetska Ruža je kasna sorta kajsije poreklom iz Madjarske. Plodovi su joj srednje krupni,okruglasti,asimetricni (kada se odbaci kostica,dobiju se dve nejednake polovine). Pokozica je zuta ili svetlonarandzasta,sa rumenilom koje dobije osuncana strana ploda.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-kajsije', 350::numeric, null::numeric, false, '/sadnice/sadnica-kajsije-keckemetska-ruza.webp', '/sadnice/sadnica-kajsije-keckemetska-ruza-2.webp', array['/sadnice/sadnica-kajsije-keckemetska-ruza-2.webp']::text[], 'in_stock'),
  ('Sadnice Kajsije Novosadska Rodna', 'sadnice-kajsije-novosadska-rodna', 'Sadnice Kajsije Novosadska Rodna – Bogat Prinos, Krupni Plodovi i Domaći Šampion za Rakiju

Novosadska Rodna je jedna od najcenjenijih i najpouzdanijih domaćih sorti kajsije, stvorena na Poljoprivrednom fakultetu u Novom Sadu. Kao što joj i samo ime kaže, odlikuje se izuzetnom i redovnom rodnošću, zbog čega predstavlja omiljeni izbor voćara širom regiona.

Ova sorta spaja najbolje osobine moderne voćarske proizvodnje: krupne i atraktivne plodove, visoku otpornost i vrhunski kvalitet mesa. Zbog velikog sadržaja šećera i izražene arome, Novosadska Rodna je neprikosnovena za pečenje vrhunske rakije kajsijevače, ali i za pravljenje džemova, kompota i svežu potrošnju.

Zašto Odabrati Sadnice Novosadske Rodne?

• Izuzetna i Redovna Rodnost: Rađa obilno i stabilno svake godine, rano stupa na rod i brzo vraća uloženu investiciju.
• Krupni i Sočni Plodovi: Plodovi su krupni (60–70 g), ovalnog oblika, sa svetlonarandžastom pokožicom i lepim rumenilom na sunčanoj strani.
• Vrhunska Sorta za Rakiju i Preradu: Meso je narandžasto, sočno, slatko-nakiselo i izuzetno aromatično, sa visokim procentom suve materije i šećera.
• Samooplodna Sorta: Ne zahteva oprašivače u blizini – daje vrhunske prinose i kada se posadi kao pojedinačno stablo u dvorištu.
• Lako Odvajanje Koštice: Meso se sa lakoćom odvaja od koštice, dok je jezgra u koštici slatka i upotrebljiva.

Karakteristike Sorte i Uzgoja

• Vreme Zrevanja: Druga polovina jula (srednje kasna sorta)
• Težina Ploda: 60 g – 70 g
• Boja Ploda i Mesa: Narandžasta sa crvenim rumenilom / Meso narandžasto, sočno i čvrsto
• Oprašivanje: Samooplodna (samoplodna)
• Podloga: Džanarika (sa posrednikom ili bez) – obezbeđuje stabilnost, jak koren i dugovečnost

## Sadnice Kajsije Novosadska Rodna

• Osunčani i Ocediti Tereni: Birajte osunčana mesta zaklonjena od jakih vetrova, na zemljištima gde nema zadržavanja ležeće vode.
• Priprema Sadne Rupe: Iskopajte prostranu rupu, koren pre sadnje blago osvežite skraćivanjem žila, pa zemlju pomešajte sa humusom ili dobro pregorelim stajnjakom.
• Rezidba po Sadnji: Nakon sadnje sadnicu skratiti na željenu visinu (obično 70–80 cm) radi formiranja pravilne i provetrene krunice.

Kako samo ime kaze, ova sorta kajsije vodi poreklo iz Madjarske. Plodovi su joj krupni, okruglasti, u nijansi zute, narandzaste i crvene boje, sa pegicama. Meso je slatko nakiselo, socno, izrazite arome, tamnocrvene boje. Cveta kasno, a sazreva tokom jula. Radja obilno i redovno. Stablo je bujno do izrazito bujno. Otporna je na niske temperature i mrazeve,ali osetljiva na apopleksiju (susenje stabla). Kao podlogu preporucujemo Dzanariku.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-kajsije', 350::numeric, null::numeric, false, '/sadnice/sadnice-kajsije-novosadska-rodna.webp', '/sadnice/sadnice-kajsije-novosadska-rodna-2.webp', array['/sadnice/sadnice-kajsije-novosadska-rodna-2.webp']::text[], 'in_stock'),
  ('Sadnice Dunje Hemus', 'sadnice-dunje-hemus', 'Sadnice Dunje Hemus (Hemus) – Bugarska Krupnoplodna Sorta, Vrhunska Aroma i Otpornost na Bolesti

Dunja Hemus je jedna od najcenjenijih i najtraženijih bugarskih sorti dunje, nastala ukrštanjem sorti Pazardžijska i Leskovačka. Prepoznatljiva po izuzetno krupnim plodovima, blagom ukusu i rano-jesenjem zrenju, Hemus predstavlja odličan izbor kako za svežu potroConsumption, tako i za industrijsku preradu u sokove, džemove, kompot i vrhunsku voćnu rakiju dunjevaču.

Zbog svoje visoke otpornosti na nepovoljne vremenske uslove i smanjene osetljivosti na štetočine i bolesti u poređenju sa drugim sortama, Hemus je izuzetno zahvalna za gajenje u našim klimatskim uslovima.

Zašto Odabrati Sadnice Dunje Hemus?

• Izuzetno Krupni Plodovi: Plodovi su krupni do veoma krupni (400–500 g, pa i više), kruškastog do limunastog oblika.
• Blag i Prijatan Ukus: Meso ploda je svetložuto, sočno, krhko, umereno kiselkasto i izuzetno aromatično, sa manje kamenih ćelija.
• Rano Stupanje na Rod: Sadnice brzo prorode i donose redovne, bogate prinose svake godine.
• Odlična Sorta za Preradu i Rakiju: Zbog visoke aromatičnosti i dobrog sadržaja šećera, daje rakiju vrhunskog kvaliteta i intenzivnog mirisa.
• Dobra Otpornost: Pokazuje dobru otpornost na niske zimske temperature i uobičajene patogene dunje.

Karakteristike Sorte i Uzgoja

• Vreme Zrevanja: Druga polovina septembra / početak oktobra (srednje rana sorta)
• Težina Ploda: 400 g – 500 g
• Boja Ploda i Mesa: Limunžuta do zlatnožuta / Meso svetložuto, fino i sočno
• Oprašivanje: Samooplodna (za maksimalan rod preporučuje se oprašivač poput Leskovačke ili Trijumf)
• Podloga: Dunja MA / BA29 (za stabilan rast i ujednačenu bujnost)

Sadnice Dunje Hemus je jedna od najperspektivnijih sorti dunja. Nastala je u Bugarskoj u institutu za voćarstvo u Plovdinu. Široko se gaji u Bugarskoj , Turskoj a sve više osvaja i Srbiju.

Stablo ove dunje je bujno i jako, dostiže i do 5 metara u visinu, koren je jak i čvrst. Letorasti jaki i dugi, krošnja je dobro obrasla listom. List veliki tamno zelen na licu , na naličju srebrnje boje i maljav, pokožica jaka i debela, dobro podnosi žegu i temperature.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-dunje', 250::numeric, null::numeric, false, '/sadnice/sadnice-dunje-hemus.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Dunje Trijumf', 'sadnice-dunje-trijumf', 'Sadnice Dunje Trijumf (Triumph) – Bugarska Krupnoplodna Sorta, Izuzetna Aroma i Siguran Prinos

Dunja Trijumf je vodeća bugarska sorta dunje nastala ukrštanjem sorti Pazardžijska i Čačanska rodna. Prepoznatljiva po svojim izuzetno krupnim, kruškastim plodovima i intenzivnom mirisu, Trijumf predstavlja pravi izbor za sve koji žele visok prinos i vrhunski kvalitet ploda.

Zbog visokog sadržaja šećera, sočnosti i bogate arome, izuzetno je cenjena u preradi za pečenje rakije dunjevače, spremanje slatka, kompota i džemova. Odlično uspeva u našim klimatskim uslovima i pokazuje dobru otpornost na niske zimske temperature.

Zašto Odabrati Sadnice Dunje Trijumf?

• Impresivna Veličina Ploda: Formira izuzetno krupne plodove (400–500 g) pravilnog kruškasto-tupastog oblika sa glatkom pokožicom.
• Intenzivna Aroma i Sočnost: Meso je svetložuto, sočno, krhko i umereno kiselkasto, sa izraženo prijatnim mirisom koji se dugo zadržava.
• Sam Vrh za Rakiju i Preradu: Zbog velikog sadržaja suve materije i aroma, daje vrhunsku voćnu rakiju dunjevaču prepoznatljivog buketa.
• Redovna i Obilna Rodnost: Rano stupa na rod i svake godine stabilno nagrađuje bogatom berbom.
• Odličan Oprašivač: Pored toga što obilno rađa, odličan je oprašivač za druge sorte dunja (poput Leskovačke i Hemus).

Karakteristike Sorte i Uzgoja

• Vreme Zrevanja: Druga polovina oktobra (srednje kasna sorta)
• Težina Ploda: 400 g – 500 g
• Boja Ploda i Mesa: Zlatnožuta pokožica / Meso svetložuto, prhko i sočno
• Oprašivanje: Djelimično samooplodna (preporučuje se sadnja uz sorte Leskovačka, Vranjska ili Hemus radi maksimalnog roda)
• Podloga: Dunja MA / BA29 (obezbeđuje dobro ukorenjavanje i stabilnu bujnost)

Sadnice Dunje Trijumf je novija bugarska sorta, stvorena u Plovdivu, ukrštanjem Pazardžijske sa Češkom dunjom. Sazreva 7-10 dana posle Leskovačke i spade u grupu poznih sorti koji produžavaju sezonu berbe dunje. Plod je krupan, mase oko 300 g.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-dunje', 250::numeric, null::numeric, false, '/sadnice/sadnice-dunje-trijumf.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Dunje Leskovačke', 'sadnice-dunje-leskovacke', 'Sadnice Leskovačke Dunje – Neprikosnoveni Domaći Klasik, Najmirisniji Plodovi i Br. 1 za Rakiju

Leskovačka dunja je najpoznatija, najraširenija i najcenjenija autohtona sorta dunje na našim prostorima. Sa razlogom nosi titulu kraljice domaćih voćnjaka – decenijama predstavlja zlatni standard po pitanju arome, prhkog mesa i neprikosnovenog kvaliteta preradotvina.

Ova sorta je prvi i nezaobilazan izbor svakog voćara za pečenje vrhunske voćne rakije dunjevače, ali i za pripremu domaćeg slatka, kompota, džemova i kitnkeza (ira). Odlikuje se stabilnim prinosima, odličnom adaptabilnošću na naše podneblje i plodovima čiji miris osvežava čitavu prostoriju.

Zašto Odabrati Sadnice Leskovačke Dunje?

• Apsolutni Lider za Rakiju i Preradu: Plodovi bogati šećerom, suvom materijom i specifičnim eteričnim uljima daju rakiju najviše kategorije i čuvene jesenje poslastice.
• Prepoznatljiv Jabukasti Oblik: Plodovi su krupni do srednje krupni (300–400 g), okruglasto-jabukasti, sa ravnom ili blago rebrastom zlatnožutom pokožicom.
• Neprikosnovena Aroma i Meso: Meso je svetložuto, prhko, sočno, umereno kiselkasto i izuzetno mirisno.
• Redovna i Obilna Rodnost: Rano stupa na rod, cveta umereno kasno (čime uglavnom izbegava rane mrazeve) i svake godine obilno rađa.
• Odlična Skladišna Svojstva: Plodovi se dobro čuvaju u hladnim prostorijama i podrumima sve do kasne zime.

Karakteristike Sorte i Uzgoja

• Vreme Zrevanja: Druga polovina oktobra (oktobar)
• Težina Ploda: 300 g – 400 g
• Boja Ploda i Mesa: Zlatnožuta pokožica sa finim maljama / Meso svetložuto, sočno i prhko
• Oprašivanje: Djelimično samooplodna (za maksimalan rod preporučuje se sadnja uz sortu Vranjska ili Hemus)
• Podloga: Dunja MA / BA29 (za stabilan rast, dobru kompatibilnost i bujnost)

Sadnice Dunje Leskovačke je domaca sorta,dominantna u Vojvodini i dolinama Velike,Juzne i Zapadne Morave.U narodu je zovu dunjom,dok vranjsku cesto zovu dunjac.Njeni plodovi su krupni,okruglasti,jabucasti,rebrasti ili ravni,izuzetnog mirisa.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-dunje', 250::numeric, null::numeric, false, '/sadnice/sadnice-dunje-leskovacke.webp', null, '{}'::text[], 'in_stock')
) as v(name, slug, description, category_slug, price, sale_price, price_on_request, image_url, hover_image_url, gallery_urls, stock_status)
join public.categories c on c.slug = v.category_slug
on conflict (slug) do nothing;

commit;
