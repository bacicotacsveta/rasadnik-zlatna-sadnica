-- =====================================================================
-- Rasadnik Zlatna Sadnica — sadnice, deo 1 (1–40 od 219)
-- Generisano: node scripts/import-katalog.mjs (ne menjati ručno).
-- Nalepi CEO fajl u Supabase → SQL Editor → Run. Pokreće se POSLE schema.sql,
-- redom: 1-kategorije, pa 2, 3… (sadnice). Bezbedno je pokrenuti više puta:
-- postojeće sadnice (po slug-u) se ne diraju.
-- =====================================================================
begin;

insert into public.plants (name, slug, description, category_id, price, sale_price, price_on_request, image_url, hover_image_url, gallery_urls, stock_status, is_active)
select v.name, v.slug, v.description, c.id, v.price, v.sale_price, v.price_on_request, v.image_url, v.hover_image_url, v.gallery_urls, v.stock_status::public.stock_status, true
from (values
  ('Sadnice nektarine – Fantazija (Fantasia)', 'sadnice-nektarine-fantazija-fantasia', 'Sadnice nektarine – Fantazija (Fantasia) važi za jednu od najboljih, najkrupnijih i najrasprostranjenijih kasnih sorti nektarine u svetu. Stvorena je u Sjedinjenim Američkim Državama (Kalifornija), a decenijama unazad predstavlja standard kvaliteta za žutomesne nektarine kasnog vremena zrenja. Izuzetno je cenjena među proizvođačima zbog krupnih i atraktivnih plodova, obilne i redovne rodnosti, kao i odlične sposobnosti čuvanja i transporta.

## Karakteristike ploda i ukus sadnice nektarine – Fantazija (Fantasia)

Plodovi nektarine Fantazija su krupni do veoma krupni, ovalno-okruglastog i blago izduženog oblika, sa prosečnom masom od 170 do 220 grama (uz pravilnu rezidbu i proređivanje dostižu i do 250 g). Pokožica je potpuno glatka, sjajna i čvrsta; osnovna boja je zlatnožuta, dok je 60% do 80% površine ploda prekriveno intenzivnim, privlačnim sjajnocrvenim rumenilom.

Meso ploda je zlatnožute boje (sa izraženim crvenilom oko koštice), veoma čvrsto, sočno i fine teksture. Ukus je bogat, pun, harmonično sladak sa prijatnom osvežavajućom kiselinom i prepoznatljivom aromom zrele nektarine. Koštica je srednje veličine i u punoj zrelosti se lako odvaja od mesa (prava cepača / glođuša).

## Stablo, rodnost i otpornost sadnice nektarine – Fantazija (Fantasia)

Stablo je bujno, snažnog porasta, sa širokom, dobro razgranatom i prozračnom krunom koja odlično podnosi oštriju rezidbu. Sorta je 100% samooplodna, cvetovi su krupni i dekorativni, a odlikuje se izuzetno visokom i stabilnom rodnošću iz godine u godinu. Zbog sklonosti ka obilnom zametanju, obavezno je proređivanje plodova kako bi se dobio maksimalan kvalitet i krupnoća. Pokazuje dobru otpornost na zimske mrazeve i kasne prolećne temperature, kao i dobru tolerantnost prema uobičajenim bolestima koštičavog voća.

## Pomološke i agrotehničke karakteristike

• Naziv sorte: Fantazija (Fantasia)
• Poreklo: SAD (Kalifornija)
• Vreme zrenja i berbe: Kraj avgusta – početak septembra (kasna sorta)
• Prosečna masa ploda: 170 – 220 g (uz dobru agrotehniku do 250 g)
• Oblik i boja ploda: Okruglasto-ovalan; zlatnožuta osnova sa 60–80% jarkocrvene boje
• Osobine mesa i ukus: Žuto meso, veoma čvrsto, sočno, slatko-nakiselog i punog ukusa
• Odvajanje koštice: Potpuno se odvaja od mesa (cepača)
• Oplodnja: 100% samooplodna sorta
• Podloga: Vinogradarska breskva (sejanac) / GF 677
• Bujnost stabla: Bujno, snažna i razgranata krošnja
• Početak rodnosti: U 2. ili 3. godini nakon sadnje
• Otpornost: Dobra otpornost na zimske mrazeve i transport

## Prednosti gajenja i upotreba

• Izuzetna krupnoća i atraktivnost: Jedna od najkrupnijih sorti nektarine sa izraženom zlatnožutom i crvenom bojom koja postiže odličnu cenu na tržištu.
• Vrhunska transportabilnost i čuvanje: Zbog čvrstog mesa odlično podnosi berbu, pakovanje, duži transport i skladištenje u hladnjačama.
• Produžetak sezone berbe: Sazreva krajem avgusta i početkom septembra, kada na tržištu opada ponuda ranih i srednjih sorti.
• Univerzalna upotreba: Idealan izbor za svežu potrošnju, ali i za preradu u sokove, džemove, kompote i voćne deserte.

## Preporuka za sadnju i održavanje

• Vreme sadnje: Optimalna sadnja je u jesen (od novembra do pojave jačih mrazeva) ili u rano proleće (do kraja marta), dok su sadnice u stanju mirovanja.
• Priprema i sadnja: Kopaju se sadne jame dimenzija 50×50×50 cm. Koren se pre sadnje osveži skraćivanjem oštećenih delova, postavi u jamu tako da spojno mesto (kalem) bude 3–5 cm iznad nivoa zemlje, zatrpa sitnom zemljom, dobro nagazi i zalije sa 15–20 litara vode.
• Razmak sadnje: Zbog veće bujnosti stabla, za uzgojni oblik vaze (kotlasta kruna) preporučuje se razmak 4,5 × 3 metra ili 4 × 3 metra, dok se za palmetu sadi na 4 × 2,5 metra.
• Rezidba i nega: Zahteva redovnu i nešto oštriju zimsku rezidbu kako bi se održala ravnoteža između rasta i rodnosti, uz obavezno proređivanje plodova u maju i redovno navodnjavanje tokom letnjih meseci radi nalivanja krupnih plodova.', 'sadnice-nektarine', 300::numeric, null::numeric, false, '/sadnice/sadnice-nektarine-fantazija-fantasia.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice nektarine – Kaldezi (Caldesi 2000)', 'sadnice-nektarine-kaldezi-caldesi-2000', 'Sadnice nektarine – Kaldezi (Caldesi 2000) (Caldesi 2000) predstavlja jednu od najpoznatijih i najcenjenijih ranih belomesnih sorti nektarine u svetu i kod nas. Stvorena je u Italiji, a prepoznatljiva je po izuzetno atraktivnom izgledu plodova, visokoj i redovnoj rodnosti, kao i vrhunskom, osvežavajućem ukusu belog mesa. Zbog ranog vremena sazrevanja i odlične transportabilnosti, idealna je kako za komercijalne plantaže, tako i za uzgoj na okućnicama.

## Karakteristike ploda i ukus

Plodovi nektarine Kaldezi su srednje krupni do krupni, pravilnog okruglastog oblika, sa prosečnom masom od 140 do 180 grama (uz dobru agrotehniku i proređivanje dostižu i preko 200 g). Pokožica je glatka, sjajna, kremasto-bele do svetložute osnovne boje, ali je sa 70% do 90% površine prekrivena intenzivnim, atraktivnim jarkocrvenim rumenilom.

Meso ploda je bele boje (sa blagim crvenkastim nijansama oko koštice u punoj zrelosti), čvrsto, hrskavo i izuzetno sočno. Ukus je harmonično slatko-nakiseo, veoma aromatičan i osvežavajući, što je čini jednom od najukusnijih sorti u svojoj grupi zrenja. Koštica je srednje veličine i u punoj zrelosti se lako odvaja od mesa (glođuša / cepača).

## Stablo, rodnost i otpornost

Stablo je srednje bujno do bujno, sa dobro razvijenom, razgranatom i prozračnom krunom koja se lako formira i održava rezidbom. Sorta je 100% samooplodna, rano prorodi i odlikuje se izuzetno visokom i stabilnom rodnošću svake godine. Zbog obilnog zametanja plodova, preporučuje se proređivanje kako bi se postigla maksimalna krupnoća i ujednačenost. Dobro podnosi zimske mrazeve i prilagođava se različitim tipovima zemljišta.

## Pomološke i agrotehničke karakteristike

• Naziv sorte: Kaldezi (Caldesi 2000)
• Poreklo: Italija
• Vreme zrenja i berbe: Kraj juna – početak jula (rana do srednje rana sorta)
• Prosečna masa ploda: 140 – 180 g (uz proređivanje do 200 g)
• Oblik i boja ploda: Okruglast; kremasto-žuta osnova sa 70–90% jarkocrvene boje
• Osobine mesa i ukus: Belo meso, čvrsto, hrskavo, izuzetno sočno, slatko-nakiselog ukusa
• Odvajanje koštice: Odlično se odvaja od mesa u punoj zrelosti
• Oplodnja: 100% samooplodna sorta
• Podloga: Vinogradarska breskva (sejanac) / GF 677
• Bujnost stabla: Srednje bujno do bujno, razgranata krošnja
• Početak rodnosti: Već u 2. ili 3. godini nakon sadnje
• Otpornost: Dobra otpornost na niske zimske temperature

## Prednosti gajenja i upotreba

• Vrhunski tržišni izgled: Intenzivna crvena boja i sjajna pokožica bez malja čine plodove izuzetno privlačnim kupcima.
• Izuzetna sočnost i aroma: Belomesne nektarine su posebno cenjene zbog prefinjenog, osvežavajućeg ukusa i bogate arome.
• Dobra transportabilnost: Čvrstoća mesa omogućava lako rukovanje, pakovanje i transport bez oštećenja.
• Višestruka namena: Najviše se koristi za svežu potrošnju u letnjim mesecima, ali je odlična i za voćne salate, sokove, kompote i džemove.

## Preporuka za sadnju i održavanje

• Vreme sadnje: Sadnice se sade u jesen (nakon opadanja lišća, od novembra) ili u rano proleće (do kraja marta), dok su u fazi mirovanja.
• Priprema i sadnja: Kopaju se sadne jame dimenzija 50×50×50 cm. Koren se skrati i osveži, postavi u jamu tako da spojno mesto (kalem) bude 3–5 cm iznad površine zemlje, zatrpa sitnom zemljom, dobro nagazi i zalije sa 15–20 litara vode.
• Razmak sadnje: Za uzgojni oblik kotlaste krune (vaze) preporučuje se razmak 4 × 3 metra ili 4,5 × 3 metra, dok se za palmetu sadi gušće (4 × 2 metra).
• Rezidba i nega: Zahteva redovnu zimsku rezidbu radi obnavljanja rodnog drveta i osvetljavanja krune, kao i proređivanje plodova u maju radi postizanja vrhunskog kvaliteta i krupnoće.', 'sadnice-nektarine', 300::numeric, null::numeric, false, '/sadnice/sadnice-nektarine-kaldezi-caldesi-2000.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice mušmule – Rojal (Royal)', 'sadnice-musmule-rojal-royal', 'Sadnice mušmule – Rojal (Royal) (Kraljevska mušmula) predstavlja najcenjeniju krupnoplodnu selekciju mušmule, poreklom iz Holandije, koja se izdvaja znatno krupnijim plodovima, izuzetnom rodnošću i vrhunskim kvalitetom mesa u odnosu na klasičnu domaću mušmulu.

Zbog svoje otpornosti, kasnog cvetanja i minimalnih zahteva za hemijskom zaštitom, idealan je izbor kako za okućnice i organsku proizvodnju, tako i za savremene komercijalne zasade.

## Karakteristike ploda i ukus

Plodovi mušmule Rojal su krupni, okruglasto-spljoštenog oblika i ujednačene veličine, sa prosečnom masom od 35 do 50 grama, što ih čini gotovo dvostruko krupnijim od ploda obične mušmule.

Pokožica je u fazi berbe zelenkasto-siva do svetlosmeđa sa karakterističnom rđastom prevlakom i osrednje širokom čašicom, dok nakon ugnjilavanja dobija tamnomrku boju.

Kada plodovi omekšaju (ugnjile), meso postaje izuzetno glatko, kremasto, sočno i bez grubih zrnastih tvorevina.

Ukus je prefinjen, harmonično slatko-kiselkast sa bogatom aromom koja podseća na začinjeni pire od pečenih jabuka. Dodatna prednost ove sorte su znatno sitnije semenke u odnosu na ukupnu masu ploda, zbog čega je procenat iskoristivog jestivog dela daleko veći.

## Stablo, rodnost i otpornost

Stablo je slabe do umerene bujnosti, formira kompaktnu i preglednu krunu laku za održavanje i rezidbu.

Sorta je 100% samooplodna, što znači da joj nije potreban oprašivač da bi redovno i obilno rađala svake godine.

Na rod stupa veoma rano – prvi plodovi se pojavljuju već u drugoj godini nakon sadnje, dok u punoj rodnosti jedno stablo može dati od 25 do 40 kilograma kvalitetnih plodova.

Odlikuje se visokom otpornošću na niske zimske temperature, sušu, kao i na prouzrokovače biljnih bolesti i štetočine.

## Pomološke i agrotehničke karakteristike

• Naziv sorte: Rojal (Royal / Kraljevska mušmula)
• Poreklo: Holandija
• Vreme zrenja i berbe: Kraj oktobra i početak novembra (pre jačih mrazeva)
• Prosečna masa ploda: 35 – 50 g (krupnoplodna selekcija)
• Oblik i boja ploda: Okruglasto-spljošten; svetlosmeđa do zlatno-rđasta (ugnjileo tamnomrk)
• Osobine mesa i ukus: Glatko, kremasto, sočno, slatko-kiselkasto, bogate arome
• Oplodnja: 100% samooplodna sorta
• Podloga: Dunja MA / Dunja BA-29
• Bujnost stabla: Slaba do srednja bujnost, kompaktna krošnja
• Početak rodnosti: Već u 2. godini nakon sadnje
• Prinos u punom rodu: 25 – 40 kg po stablu
• Otpornost: Visoka otpornost na zimske mrazeve, sušu i bolesti

## Prednosti gajenja i upotreba

• Ekstra krupnoća i veći randman: Zbog krupnog ploda i sitnih koštica, dobija se višestruko više kremaste pulpe u odnosu na domaću mušmulu.
• Vrhunski kvalitet bez prskanja: Prirodna otpornost omogućava uzgoj uz minimalnu ili nikakvu upotrebu hemijskih sredstava.
• Široka primena: Plodovi su odlični za svežu zimsku potrošnju nakon stajanja, ali i za pripremu vrhunskih džemova, marmelada, kompota, likera i domaće rakije.

## Preporuka za sadnju i održavanje Sadnice mušmule – Rojal (Royal)

• Vreme sadnje: Optimalno je saditi u jesen (od novembra), ali se uspešno sadi i tokom zime i ranog proleća (do kraja marta) kada zemljište nije smrznuto.
• Priprema i sadnja: Kopaju se sadne jame dimenzija 50×50×50 cm. Koren se ravnomerno rasporedi, a spojno mesto (kalem) obavezno mora ostati 3–5 cm iznad nivoa zemlje. Nakon zatrpavanja zemljom i gaženja, sadnicu je potrebno zaliti sa 15–25 litara vode.
• Razmak sadnje: Za formiranje kotlaste krune (vaze) preporučuje se razmak od 4 × 3 metra u plantažnim zasadima, dok se na okućnicama može saditi pojedinačno na sunčanom ili blago polusenovitom položaju.
• Berba: Plodovi se beru krajem oktobra ili u novembru, dok su još tvrdi, i ostavljaju se u gajbicama na hladnom i prozračnom mestu (podrum ili ostava) 2 do 4 nedelje dok ne ugnjile i postanu spremni za jelo.', 'sadnice-musmule', 300::numeric, null::numeric, false, '/sadnice/sadnice-musmule-rojal-royal.webp', null, '{}'::text[], 'in_stock'),
  ('Kuglasti Bor', 'kuglasti-bor', '', 'cetinari', 4000::numeric, null::numeric, false, '/sadnice/kuglasti-bor.webp', '/sadnice/kuglasti-bor-2.webp', array['/sadnice/kuglasti-bor-2.webp']::text[], 'in_stock'),
  ('Sadnica Smilja', 'sadnica-smilja', '## Sadnica Smilja (Helichrysum italicum) – sadnica

Sadnica Smilja je višegodišnji, aromatični i dekorativni polužbun prepoznatljiv po srebrnkasto-zelenim igličastim listovima i intenzivno žutim cvetnim glavicama prijatnog, karakterističnog mirisa. Odlično uspeva na sunčanim, toplim i dobro dreniranim terenima, podnosi siromašnija zemljišta, sušu i visoke temperature, pa je idealno kako za bašte, kamenjare i mediteranske vrtove, tako i za veće zasade.

## Glavne karakteristike i prednosti

• Otpornost na sušu i sunce: Najbolje napreduje na punom suncu i na propusnom zemljištu gde voda ne leži.
• Niski zahtevi za negom: Ne traži česta zalivanja ni zahtevnu negu, a nakon cvetanja lepo se oblikuje blagim orezivanjem.
• Dekorativan i mirisan izgled: Srebrnasto lišće i zlatno-žuti cvetovi daju poseban kontrast tokom leta, dok cela biljka odiše snažnom aromom.
• Višestruka namena: Često se gaji u ukrasne svrhe, za sušenje cvetnih glavica i izradu prirodnih preparata i eteričnih ulja.

## Saveti za sadnju i održavanje

• Položaj: Izaberi najsunčanije mesto u dvorištu ili na parceli.
• Zemljište: Najviše mu odgovara lakše, peskovito, šljunkovito ili krečnjačko zemljište sa dobrom drenažom; teška i stalno vlažna tla treba izbegavati.
• Razmak sadnje: U zavisnosti od namene i načina obrade, sadnice se obično sade na razmaku od oko 40–60 cm u redu.
• Orezivanje: Lagano orezivanje u proleće ili nakon cvetanja pomaže da biljka ostane kompaktna, zbijena i lepo razgranata.', 'bastensko-cvece', 500::numeric, null::numeric, false, '/sadnice/sadnica-smilja.webp', '/sadnice/sadnica-smilja-2.webp', array['/sadnice/sadnica-smilja-2.webp']::text[], 'in_stock'),
  ('Arizonski Čempres', 'arizonski-cempres', '## Sadnica arizonskog čempresa (Cupressus arizonica) – dekorativni plavo-zeleni četinar otporan na sušu

Arizonski čempres (Cupressus arizonica) je izuzetno atraktivan, brzorastući zimzeleni četinar prepoznatljiv po elegantnoj piramidalnoj krošnji i karakterističnim plavo-zelenim do srebrnastosivim iglicama prijatnog mirisa. Zahvaljujući svom poreklu iz suvih i kamenitih predela, ova vrsta važi za jednog od najotpornijih četinara na letnje vrućine, sušu i siromašnija zemljišta.

Odličan je izbor za formiranje gustih, modernih živih ograda, vetrozaštitnih pojaseva i drvoreda, ali i kao pojedinačno (soliterno) ukrasno drvo koje tokom cele godine daje poseban vizuelni kontrast zelenilu u dvorištu ili parku. Dobro podnosi orezivanje, pa se lako održava u urednoj formi.

## Zašto izabrati arizonski čempres?

• Izuzetna otpornost na sušu i vrućine: Kada se jednom ukoreni, odlično podnosi duge sušne periode bez potrebe za čestim zalivanjem.
• Brz godišnji prirast: Raste oko 40–60 cm godišnje, što omogućava brzo formiranje guste zaštitne ograde.
• Jedinstvena boja iglica: Plavičasto-siva nijansa krošnje izdvaja ga od klasičnih zelenih tuja i čempresa.
• Skromni zahtevi prema zemljištu: Uspeva i na peskovitim, kamenitim i krečnjačkim terenima gde drugi četinari teže napreduju.
• Odlično podnosi orezivanje: Pogodan kako za slobodan rast, tako i za oblikovanje gustih živih ograda i ukrasnih formi.

## Osnovne karakteristike sadnice

• Vrsta biljke: Arizonski čempres (Cupressus arizonica)
• Tip biljke: Zimzeleni četinar (piramidalne do konusne krošnje)
• Visina u punom rastu: 10 – 15 m (uz orezivanje se održava na željenoj visini)
• Brzina rasta: Brzorastuća vrsta (oko 40 – 60 cm godišnje)
• Boja iglica: Plavo-zelena do srebrnastosiva (tokom cele godine)
• Otpornost na mraz: Dobra (podnosi zimske temperature do -20 °C)
• Otpornost na sušu: Izuzetno visoka
• Preporučeni razmak sadnje: 0,8 – 1,2 m za gustu živu ogradu; 3 – 5 m za pojedinačnu sadnju
• Položaj i zemljište: Sunčani položaji (za najintenzivniju plavu boju iglica); rastresita i dobro drenirana zemljišta (bez zadržavanja vode)

## Saveti za sadnju i održavanje

Sadnice arizonskog čempresa sade se u proleće ili u ranu jesen na sunčanim mestima. Rupa za sadnju treba da bude dvostruko šira od korenovog busena, a zemljište dobro propusno jer ova vrsta ne voli zadržavanje vode oko korena. Tokom prve sezone nakon sadnje potrebno je redovno zalivanje dok se biljka dobro ne ukoreni, nakon čega zalivanje zahteva samo tokom ekstremnih letnjih suša. Orezivanje se preporučuje jednom do dva puta godišnje (u proleće i krajem leta) radi održavanja gustine i željenog oblika.', 'cetinari', 700::numeric, null::numeric, false, '/sadnice/arizonski-cempres.webp', '/sadnice/arizonski-cempres-2.webp', array['/sadnice/arizonski-cempres-2.webp']::text[], 'in_stock'),
  ('Lejlandi Čempres', 'lejlandi-cempres', 'Visina sadnice 60cm', 'cetinari', 500::numeric, null::numeric, false, '/sadnice/lejlandi-cempres.webp', '/sadnice/lejlandi-cempres-2.webp', array['/sadnice/lejlandi-cempres-2.webp']::text[], 'in_stock'),
  ('Baštenska Juka', 'bastenska-juka', 'Unesite dašak egzotike u svoj vrt biljkom koja uspeva sama od sebe!

Baštenska Juka je moćna, zimzelena trajnica koja pleni pažnju svojim sabljastim listovima tokom cele godine,

dok leti priređuje spektakl sa gigantskim, krem-belim cvetovima.

Savršen je izbor za moderne vrtove, kamenjare, ali i lenje baštovane jer zahteva nula truda, a daje maksimum lepote.

## Baštenska juka (Yucca filamentosa) – Formirana sadnica ~50 cm

Baštenska juka je jedna od najotpornijih i najdekorativnijih zimzelenih višegodišnjih biljaka na našim prostorima. Sa svojim arhitetskim, mečastim listovima i egzotičnim izgledom, unosi duh Mediterana u svaki vrt, dok bez ikakvih problema podnosi oštre kontinentalne zime.

Gusta rozeta čvrstih listova sa prepoznatljivim beličastim nitima (po kojima je i dobila naziv filamentosa) čine je atraktivnom tokom cele godine — čak i pod snegom.

## Specifikacija i osobine sadnice

• Trenutna visina sadnice: 50 cm (formiran, jak i razvijen žbun)
• Botanički naziv: Yucca filamentosa
• Tip sadnice: Kontejnerski gajena (u saksiji) – moguća sadnja tokom cele godine
• Konačna visina u rozeti: 60–90 cm
• Visina u cvetu: 150–200 cm
• Boja cvetova: Krem-bela, u obliku krupnih zvona na jakoj stabljici
• Period cvetanja: Sredina do kraj leta (jul – avgust)
• Otpornost na mraz: Izuzetna (podnosi do -30°C)
• Osunčanost: Puno sunce (podnosi i blagu polusenku)
• Zahtev za vodom: Minimalan (kserofitna biljka, izuzetno otporna na sušu)
• Zahtev za zemljištem: Rastegljivo, propusno, peskovito ili kamenito tlo

## Zašto izabrati sadnicu visine 50 cm?

• Odmah vidljiv efekat: Sadnica ove veličine nije mlada, nežna biljčica – reč je o već formiranoj rozeti koja odmah daje strukturu i vizuelni pečat u bašti.
• Brže cvetanje: Sadnice ove zrelosti su izuzetno blizu pune zrelosti i cvetanja, pa nećete morati godinama da čekate na njene veličanstvene cvetne drške.
• Odličan prijem: Zahvaljujući jakom i već razvijenom korenovom sistemu u saksiji, biljka ne preživljava šok pri presađivanju i nastavlja brz napredak odmah po sadnji.

## Sadnja i saveti za negu

## 1. Izbor mesta i priprema zemljišta

Juka obožava direktno sunce – što više sunčevih zraka dobije, listovi će biti čvršći, a cvetanje bogatije. Najvažniji uslov za uspeh jeste dobra drenaža. Uspeva u skoro svim tipovima zemljišta, ali nikako ne podnosi zadržavanje vode oko korena. Ako vam je zemlja glinovita ili teška, u rupu za sadnju obavezno pomešajte baštensku zemlju sa peskom ili sitnim šljunkom.

## 2. Sadnja

Postupak je jednostavan:

• Iskopajte rupu duplo širu od saksije u kojoj se sadnica nalazi.
• Na dno rupe stavite tanak sloj šljunka za drenažu.
• Pažljivo izvadite biljku iz saksije čuvajući korenovu balu i posadite je na istu dubinu na kojoj je bila u saksiji.
• Zaišite umereno nakon sadnje da se zemlja slegne.

## 3. Zalivanje i prihrana

Nakon što se ukoreni (prvih nekoliko nedelja po sadnji), juku praktično ne morate zalivati osim tokom ekstremnih, višenedeljnih suša. Prihranjivanje je minimalno – dovoljno je u proleće dodati malo sporootpuštajućeg đubriva ili komposta.

## 4. Održavanje i orezivanje

Baštenska juka ne zahteva klasično orezivanje. Održavanje se svodi na:

• Uklanjanje cvetnog stabla: Kada veličanstveni cvet u kasno leto završi sa cvetanjem i počne da se suši, odsecite cvetnu stabljiku skroz do osnove rozete.
• Čišćenje listova: Povremeno (obično na proleće) makazama uklonite najdonje, starije listove koji su požuteli ili se osušili, kako bi biljka izgledala uredno i sveže.

## Upotreba u pejzažnom uređenju

Zbog svoje robusnosti i skulpturalnog izgleda, juka visine 50 cm se fantastično uklapa u razne stilove bašta:

• Alpinijumi i kamenjari: Savršena centralna figura među stenskim blokovima i ukrasnim šljunkom.
• Moderne i minimalističke bašte: Izgleda impresivno kada se posadi kao pojedinačan akcenat u mulču ili belom oblutku.
• Grupe i leje: Odlična za formiranje niske, neprobojne i stalno zelene žive ograde ili bordure duž staza i ulaza.
• Gajenje u žardinjerama: Zbog otpornosti na sušu, idealna je i za velike saksije na terasama i osunčanim balkonima.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'bastensko-cvece', 1800::numeric, null::numeric, false, '/sadnice/bastenska-juka.webp', '/sadnice/bastenska-juka-2.webp', array['/sadnice/bastenska-juka-2.webp']::text[], 'in_stock'),
  ('Evonimus Zeleni', 'evonimus-zeleni', '## Evonimus Zeleni (Euonymus japonicus) – Gusta zimzelena biljka za živu ogradu i dekoraciju vrta

Evonimus Zeleni je robusna i otporna zimzelena biljka sa sjajnim, tamnozelenim listovima koji unose eleganciju u svaki vrt. Zahvaljujući svojoj gustoj i uspravnoj formi, idealan je za žive ograde, zelene barijere ili kao pojedinačan dekorativni grm. Ova vrsta evonimusa uspeva u raznim uslovima i lako se oblikuje orezivanjem, što je čini veoma popularnom u urbanom i privatnom pejzažnom dizajnu.

## Karakteristike:

• ✅ Visina: do 2–3 m (može se orezivati)
• ✅ Boja lista: tamnozelena, sjajna
• ✅ Raste uspravno i gusto
• ✅ Položaj: sunce do polusenka
• ✅ Otpornost: visoka, podnosi gradske uslove i blagu sušu

## Prednosti sadnje Zelenog evonimusa:

• ✅ Idealan za formiranje gustih živih ograda
• ✅ Otporan na zagađenje, vetar i orezivanje
• ✅ Zimzelena dekoracija tokom cele godine
• ✅ Lako se kombinuje sa drugim vrstama biljaka

Bilo da želite prirodnu ogradu, akcenat u vrtu ili niski zeleni zid, Zeleni evonimus je pouzdan izbor za svaki prostor.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Mogućnost prodaje pravnim licima i plaćanja preko računa.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Pogledajte celi asortiman sadnica Tropskog Voća.', 'bastensko-cvece', 400::numeric, null::numeric, false, '/sadnice/evonimus-zeleni.webp', null, '{}'::text[], 'out_of_stock'),
  ('Tiny Tin (Loptasta tuja)', 'tiny-tin-loptasta-tuja', '## 🌲 Tiny Tin (Loptasta tuja) – Patuljasta zimzelena sadnica za dvorište i saksije

Tiny Tin (Loptasta tuja) (Thuja occidentalis ‘Tiny Tin’) je patuljasta, zimzelena tuja savršena za uređenje dvorišta, kamenjara, terasa i saksija. Ova dekorativna biljka ima gust, kompaktan kuglasti oblik i zadržava svoju sveže zelenu boju tokom cele godine.

Raste sporo, dostiže visinu od 60–80 cm, što je čini idealnom za niske žive ograde i ukrasne grupacije. Tuja Tiny Tin ne zahteva često orezivanje i veoma je otporna na niske temperature i gradske uslove.

🌿 Karakteristike:

Visina: do 80 cm

Širina: do 1 m

Boja: zelena tokom cele godine

Položaj: sunce ili polusenka

Otpornost: visoka, podnosi mraz

Upotreba: kamenjare, saksije, bordure, žive ograde

💧 Saveti za sadnju i negu: Sadite je u propusno i plodno zemljište, zalivajte umereno i izbegavajte stajaću vodu. Održavanje je minimalno, a biljka dugi niz godina zadržava uredan i dekorativan izgled.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Mogućnost prodaje pravnim licima i plaćanja preko računa.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Pogledajte celi asortiman sadnica Tropskog Voća.', 'cetinari', 500::numeric, null::numeric, false, '/sadnice/tiny-tin-loptasta-tuja.webp', null, '{}'::text[], 'out_of_stock'),
  ('Elvudi tuja', 'elvudi', '## Elvudi

## Elvudi tuje – Idealno rešenje za živu ogradu, dekoraciju i privatnost

Elvudi tuje predstavljaju savršen izbor za sve koji žele gustu, elegantnu i postojanu živu ogradu u svom dvorištu. Ova vrsta tuje (Thuja occidentalis ‘Elwoodii’ ili slično – u zavisnosti od varijeteta) poznata je po uspravnom rastu, bogatoj sivo-zelenoj boji i otpornosti na niske temperature, gradsko zagađenje i sušu. Njena gusta struktura čini je odličnim izborom za formiranje prirodne ograde, vetrozaštite ili dekorativnih aleja u vrtu.

Bilo da uređujete novo dvorište ili osvežavate postojeće, Elvudi tuja je zimzeleno rešenje koje ostaje lepo tokom cele godine. Njena sporija stopa rasta omogućava lakše održavanje i manje orezivanja, što je čini idealnim izborom i za privatna domaćinstva i za poslovne prostore.

Nudimo vam zdrave i kvalitetne sadnice Elvudi tuje, uzrasta od [unesi visinu, npr. 40 cm do 150 cm], pažljivo gajene u našem rasadniku. Sadnice su spremne za presađivanje tokom cele godine, osim u periodima jakog mraza ili suše.

## Zašto izabrati naše sadnice Elvudi tuje:

• ✅ Guste, zdrave i ravnomerno razvijene biljke
• ✅ Odlična otpornost na klimatske uslove i bolesti
• ✅ Idealne za živu ogradu – pružaju privatnost tokom cele godine
• ✅ Mogućnost sadnje tokom jeseni, proleća i blagih zimskih dana
• ✅ Povoljna cena i popusti na veće količine
• ✅ Brza dostava širom Srbije / lično preuzimanje

Pored prodaje, po želji vršimo i stručnu sadnju i savetovanje oko održavanja. Naš tim stoji vam na raspolaganju za sva pitanja u vezi sa uzgojem i negom Elvudi tuje.

👉 Poručite svoje sadnice Elvudi tuje danas i pretvorite svoje dvorište u zeleno utočište mira i privatnosti!

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Pogledajte celi asortiman sadnica Tropskog Voća.', 'cetinari', 500::numeric, null::numeric, false, '/sadnice/elvudi.webp', null, '{}'::text[], 'out_of_stock'),
  ('Snežna grudva', 'snezna-grdva', '## 🌸 Snežna grudva (Viburnum opulus ‘Roseum’)

Snežna grudva je prelepi ukrasni žbun poznat po raskošnim, belim kuglastim cvetovima koji podsećaju na grudve snega. Cveta u kasno proleće i rano leto, unoseći eleganciju i svežinu u svako dvorište. Ova biljka je idealna za žive ograde, ukrasne žardinjere i samostalne sadnje u vrtovima.

Snežna grudva raste u obliku bujnog žbuna visine do 3 metra, sa gustim tamnozelenim listovima koji u jesen dobijaju crvenkaste tonove. Veoma je otporna na hladnoću i lako se prilagođava različitim tipovima zemljišta.

✅ Karakteristike:

Latinski naziv: Viburnum opulus ‘Roseum’

Visina: do 2–3 m

Boja cveta: bela (sferični cvetovi)

Period cvetanja: maj – jun

Otpornost: visoka na mraz i gradske uslove

Upotreba: žive ograde, pojedinačna sadnja, ukrasni vrtovi

🌿 Sadnice Snežne grudve idealne su za one koji žele da svom prostoru dodaju dozu romantike i prirodne elegancije.

## 🎯 Gde posaditi Snežnu grudvu?

Snežna grudva je idealna za:

• ✅ Ukrasne leje i centralne pozicije u dvorištu
• ✅ Sadnju u grupama ili kao pojedinačni žbun
• ✅ Kombinovanje sa drugim cvetnicama i četinarima
• ✅ Javne površine i parkove zbog svoje raskošnosti

## ✂️ Održavanje i nega

Ova biljka ne traži posebne uslove – minimalna rezidba nakon cvetanja pomaže u formiranju krošnje. Zahteva umereno zalivanje, posebno leti, i povremeno prihranjivanje organskim đubrivom u proleće.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Mogućnost prodaje pravnim licima i plaćanja preko računa.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Pogledajte celi asortiman sadnica Tropskog Voća.', 'bastensko-cvece', 800::numeric, null::numeric, false, '/sadnice/snezna-grdva.webp', null, '{}'::text[], 'out_of_stock'),
  ('Srebrna Jelka', 'srebrna-jelka', '## Srebrna jelka (Picea pungens ‘Glauca’) – Formirana sadnica 60 cm

Srebrna jelka (srebrna smrča) je jedno od najcenjenijih, najotmenijih i najlepših četinarskih stabala na našim prostorima.

Prepoznatljiva je po svojoj savršenoj piramidalnoj formi, gustim granama i izuzetnoj, intenzivnoj plavičasto-srebrnoj boji četina koja unosi dozu luksuza u svaki vrt.

Ova vrsta je izuzetno otporna na niske temperature, gradske uslove, vetrovere i sušu kada se ukoreni, a tokom zimskih praznika predstavlja najlepšu prirodnu novogodišnju jelku.

## Specifikacija i osobine sadnice

• Trenutna visina sadnice: 60 cm (lepo formirana, gusta i stabilna sadnica)
• Botanički naziv: Picea pungens ‘Glauca’
• Tip sadnice: Kontejnerski gajena (u saksiji) – sigurna sadnja tokom cele godine
• Konačna visina stabla: 10–15 m (u uslovima bašte)
• Širina krošnje u bazi: 3–4.5 m
• Godišnji prirast: 20–30 cm (namenski umeren i stabilan rast)
• Boja četina: Srebrnasto-plava do čelično plava tokom cele godine
• Otpornost na mraz: Izuzetna (podnosi ekstremne hladnoće do -40°C)
• Osunčanost: Puno sunce (neophodno za intenzivnu srebrnu boju)
• Zahtev za vodom: Umeren (nakon ukorenjivanja dobro podnosi sušu)
• Zahtev za zemljištem: Dobro drenažno, blago kiselkasto do neutralno tlo

## Zašto izabrati sadnicu visine srebrne jelke 60 cm?

• Idealna dimenzija za sadnju: Sadnica od 60 cm je dovoljno velika da odmah napravi vizuelni efekat u dvorištu, a dovoljno mlada da se bez ikakvog šoka prilagodi novom zemljištu i nastavi brz rast.
• Garantovan prijem: Pšto je gajena u saksiji (kontejnerska sadnica), njen korenov sistem je 100% očuvan i kompaktan, pa je procenat prijema praktično potpun.
• Formirana estetika: Krošnja već ima definisanu piramidalnu strukturu i izraženu čelično-plavu nijansu na novim izbojcima.

## Sadnja i saveti za negu

## 1. Izbor pozicije i priprema zemljišta

Srebrna jelka zahteva puno sunce. Što više direktne sunčeve svetlosti dobije tokom dana, to će njena plavo-srebrna boja biti intenzivnija i svetlija. U polusenci ili senci četina poprima zeleniju nijansu. Zemljište treba da bude rastresito i dobro drenažno — kao i većina četinara, ne podnosi zadržavanje vode oko korena.

## 2. Sadnja

• Iskopajte rupu koja je duplo šira od saksije u kojoj se sadnica nalazi.
• Na dno rupe stavite sloj drenaže (sitni šljunak ili pesak).
• Izvadite sadnicu iz saksije čuvajući korenovu balu i posadite je na istu dubinu na kojoj je bila u saksiji.
• Popunite rupu kvalitetnom baštenskom zemljom (po mogućstvu blago kiselom) i obilno zalijte.

## 3. Zalivanje i prihrana

• Zalivanje: U prvoj i drugoj godini nakon sadnje redovno zalivajte sadnicu, naročito tokom letnjih meseci. Kada razvije dubok koren, postaje veoma otporna na sušne periode.
• Prihrana: Jednom godišnje, na proleće, dodajte specijalizovano đubrivo za četinare sa većim sadržajem magnezijuma i gvožđa, što dodatno pojačava plavu boju četina.

## 4. Orezivanje i održavanje

Srebrnoj jelki nije potrebno klasično orezivanje jer prirodno formira savršeno simetričnu piramidu. Ukoliko želite još gušću i kompaktniju krošnju, u proleće možete blago skratiti mlade meke izbojke („sveće“) na polovinu dužine.

## Upotreba u pejzažnom uređenju

• Soliterno stablo (centralni detalj): Najbolje izgleda posađena samostalno na sredini travnjaka gde do potpunog izražaja dolazi njena forma i jedinstvena boja.
• U paru na ulazu: Sadnja dve srebrne jelke sa obe strane kapije ili prilaza stvara dostojanstven i svečan ulaz.
• Žive ograde i vetrozaštitni pojasevi: Odličan izbor za visoke, neprobojne i luksuzne zeleno-plave ograde.
• Gajenje u saksiji / Živa novogodišnja jelka: Zbog visine od 60 cm, idealna je i za gajenje u većoj žardinijeri na terasi, pri čemu je zimi možete uneti na par dana u kuću i okititi.
• Srebrna jelka
• Niste sigurni da je srebrna jelka pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

Dostava se vrši kurirskim službama a plaćanje je pouzećem.

• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'cetinari', 500::numeric, null::numeric, false, '/sadnice/srebrna-jelka.webp', '/sadnice/srebrna-jelka-2.webp', array['/sadnice/srebrna-jelka-2.webp']::text[], 'out_of_stock'),
  ('Ukrasna Plava Trava', 'ukrasna-plava-trava', 'Ukrasna Plava Trava (Festuca glauca), poznata i kao plava ukrasna trava, jedna je od najlepših trajnica za uređenje vrtova i balkona.

Njene plave, igličaste listove odlikuje gustina i dekorativni oblik, što je čini idealnom za grupe, kamenjare, cvetne gredice ili saksije. Ova ukrasna trava nije samo estetski atraktivna, već i otporna na sušu i lako se održava, što je čini pogodnom za sve vrste vrtlara, od početnika do iskusnih.

Karakteristike Festuca glauca:

Boja listova: Srebrnoplava do plavozelena

Visina: 20–30 cm

Širina: 25–40 cm

Cvetanje: Sitni, zelenkasto-žuti cvetovi u visini trave

Održavanje: Minimalno, rezanjem starog lišća u proleće

Idealno mesto: Sunčana do polusenovita staništa, dobro drenirano zemljište

Festuca glauca je savršena za moderne i klasične vrtne kompozicije, jer svojim bojama i oblikom stvara kontrast sa drugim biljkama i cvetovima. Uz pravilnu sadnju i negu, ova plava ukrasna trava može trajati godinama, oplemenjujući svaki prostor.

Saveti za sadnju i negu:

Saditi u dobro drenirano zemljište

Zalivati umereno, posebno u letnjim mesecima

Redovno uklanjati osušene listove kako bi trava zadržala dekorativni izgled.

## Ukrasna Plava trava / Plava vlasulja (Festuca glauca) – Sadnice vrhunskog kvaliteta

Unesite dodir savremene elegancije, unikatne teksture i nesvakidašnje boje u vaš eksterijer uz Plavu travu (Festuca glauca), poznatu i pod nazivom plava vlasulja. Ova izuzetno atraktivna, višekratno nagrađivana patuljasta ukrasna trava važi za jedan od najtraženijih elemenata u modernom uređenju bašta, kamenjara i terasa.

Njena najveća vrednost leži u specifičnim, igličastim listovima intenzivne čelično-plave do sivo-srebrne nijanse. Formira guste, pravilne, poluloptaste jastučiće koji zadržavaju svoju atraktivnu formu i boju tokom cele godine – čineći vašu baštu živopisnom čak i usred zime.

## Glavne karakteristike ukrasne plave trave

• Botanički naziv: Festuca glauca
• Tip biljke: Višegodišnja ukrasna trava (perena)
• Visina rasta: 20–30 cm (u cvetu do 40 cm)
• Širina busena: 25–35 cm
• Boja listova: Čelično-plava / Srebrno-plava
• Vreme cvetanja: Kasno proleće – rano leto (maj/jun)
• Otpornost na mraz: Veoma visoka (podnosi i do -25°C)
• Zahtev za svetlošću: Puno sunce (najbolja boja na direktnom suncu)
• Potreba za vodom: Mala do umerena (izuzetno otporna na sušu)

## Zašto je ukrasna plava trava savršen izbor za vašu baštu?

• Jedinstven vizuelni kontrast: Njena prirodno hladna plavičasta tonirana boja stvara neverovatan vizuelni kontrast u kombinaciji sa klasičnim zelenim travnjacima, tamnolisnim ukrasnim žbunjem ili cvetnim perenama jarkih boja (poput lavande, cvetnih ruža ili eho-cveta).
• Zimzeleni ukras (Višegodišnja lepota): Za razliku od mnogih ukrasnih trava koje zimi potpuno potamne ili se osuše, plava vlasulja zadržava svoju boju i strukturu i tokom hladnih zimskih meseci, pružajući strukturu bašti tokom cele godine.
• Minimalno održavanje: Ako tražite biljku koja zahteva „nula stresa“, plava trava je idealno rešenje. Jednom kada se dobro ukoreni, praktično se sama brine o sebi.
• Izuzetna otpornost: Savršeno podnosi letnje žege, sušne periode, jake vetrove i gradske uslove zagađenja.

## Primena u pejzažnoj arhitekturi i uređenju:

• Kamenjari i alpinujumi: Ukrasna plava trava boja savršeno komplementira prirodni kamen, šljunak i mulč, čineći je zvezdom svakog kamenjara.
• Ivične sadnje i staze: Sadnjom u nizu na razmaku od 25–30 cm formira se prelepa, talasasta plava linija koja vizuelno uokviruje baštenske staze ili cvetne leje.
• Sadnja u žardinjerama i saksijama: Zbog svog kompaktnog rasta idealna je za urbane terase i balkone. Prelepo izgleda i u samostalnim saksijama i u kombinovanim aranžmanima.
• Masovna sadnja (Pokrivač tla): Kada se posadi u većim grupama na kosinama ili praznim površinama, stvara fascinantan efekat „plavog tepiha“.

## Uputstvo za sadnju i negu ukrasna plava trava (Vodič za kupce)

## 1. Izbor mesta i svetlosti

Da bi vaša plava trava imala što intenzivniju i jasniju plavu boju, neophodno je posaditi je na mestu sa direktnim suncem (najmanje 6 sati sunca dnevno). Ukoliko je posadite u senci ili polusenci, izgubiće svoju prepoznatljivu boju i postaće obična zelenkasta trava.

## 2. Zemljište i drenaža

Najvažniji faktor za uspeh plave trave jeste dobra drenaža. Uspeva u praktično svim tipovima zemljišta, ali najviše voli peskovito, šljunkovito i siromašno tlo. Najvažnije je da se voda ne zadržava u zoni korena, jer prekomerna vlaga može izazvati truljenje.

## 3. Zalivanje

Nakon sadnje, redovno zalivajte biljku dok se potpuno ne ukoreni (prvih nekoliko nedelja). Nakon toga, zalivanje smanjite na minimum. Plava trava lakše podnosi sušu nego višak vode!

## 4. Orezivanje i održavanje

Održavanje je brzo i jednostavno:

• U rano proleće (februar/mart), nemojte je drastično šišati do zemlje. Umesto toga, korišćenjem baštenskih rukavica ili finih grabuljica nežno „pročešljajte“ busen kako biste uklonili osušene i stare iglice.
• Nakon cvetanja u leto, možete odseći cvetne drške ako želite da biljka zadrži uredan, kompaktan i loptast oblik.
• Na svakih 3–4 godine, preporučuje se deljenje busena u proleće kako bi se biljka podmladila i zadržala bujnost.

## Informacije o isporuci sadnica ukrasna plava trava :

Naše sadnice plave trave gajene su u saksijama, sa razvijenim i zdravim korenovim sistemom. Zahvaljujući kontejnerskom uzgoju, sadnja je moguća tokom cele godine (od proleća do kasne jeseni, sve dok zemlja nije smrznuta).

Svaka sadnica se pažljivo pakuje i obezbeđuje pre slanja brze pošte kako bi stigla u vaš dom sveža, neoštećena i spremna za sadnju.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'bastensko-cvece', 500::numeric, null::numeric, false, '/sadnice/ukrasna-plava-trava.webp', null, '{}'::text[], 'in_stock'),
  ('Judino drvo sadnice', 'judino-drvo-sadnice', '## 🌸 Judino drvo sadnice – ukrasno drvo prelepog cveta i simbola proleća

Judino drvo sadnice (Cercis siliquastrum) predstavljaju pravi dragulj za svaku baštu ili dvorište. Ovo prelepo ukrasno drvo poznato je po raskošnim ružičasto-ljubičastim cvetovima koji se pojavljuju direktno na granama, pa čak i na deblu – i to pre nego što izbiju listovi. Njegov jedinstven izgled čini ga jednim od najlepših prolećnih stabala u ukrasnom pejzažnom uređenju.

Judino drvo sadnice dostiže visinu od 3 do 5 metara i može se oblikovati kao manje drvo ili ukrasni grm. Idealno je za sadnju u dvorištima, parkovima, pored staza ili kao solitarna biljka koja privlači pažnju svojom bojom i formom.

🌿 Osobine i prednosti sadnica Judinog drveta:

Cvetanje u aprilu i maju pre listanja

Prelepi ružičasto-ljubičasti cvetovi koji traju više nedelja

Pogodno za sadnju na sunčanim mestima

Dobro podnosi sušu i gradske uslove

Minimalni zahtevi za negu i održavanje

Može se saditi pojedinačno ili u grupama

Sadnice Judinog drveta najbolje uspevaju na propusnom, sunčanom i toplom terenu. U proleće, kada procveta, ovo drvo stvara neverovatnu dekorativnu sliku i privlači pčele i leptire. Nakon cvetanja, pojavljuju se srcoliki zeleni listovi koji dodatno ukrašavaju drvo tokom leta.

💚 Zašto izabrati naše sadnice Judinog drveta:

Kupovinom zdravih i kvalitetnih sadnica dobijate biljku koja će svake godine ukrašavati vaše dvorište i unositi boje i život u vaš prostor. Naše sadnice su pažljivo uzgajane i spremne za sadnju tokom cele vegetacione sezone.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Mogućnost prodaje pravnim licima i plaćanja preko računa.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Pogledajte celi asortiman sadnica Tropskog Voća.', 'bastensko-cvece', 1500::numeric, null::numeric, false, '/sadnice/judino-drvo-sadnice.webp', null, '{}'::text[], 'in_stock'),
  ('Hrizantema sadnice', 'hrizantema-sadnice', '🌼 Sadnice hrizantema – ukras za svaku baštu

Sadnice hrizantema predstavljaju savršen izbor za sve ljubitelje cveća koji žele da oplemene svoju baštu, dvorište ili terasu jesenjim bojama. Ove otporne i dekorativne biljke poznate su po bogatom i dugotrajnom cvetanju koje traje od kasnog leta do kasne jeseni.

Sadnice hrizantema lako se gaje, otporne su na niže temperature i zahtevaju minimalnu negu. Mogu se saditi direktno u zemlju ili u saksije. Odličan su izbor i za žive ograde, cvetne gredice ili kao samostalna dekoracija u dvorištu.

✅ Prednosti sadnica hrizantema:

Dug period cvetanja (od avgusta do novembra)

Veliki izbor boja i oblika cvetova

Laka i brza sadnja

Otporne na hladnoću

Idealne za dekoraciju okućnice', 'bastensko-cvece', 700::numeric, null::numeric, false, '/sadnice/hrizantema-sadnice.webp', '/sadnice/hrizantema-sadnice-2.webp', array['/sadnice/hrizantema-sadnice-2.webp']::text[], 'in_stock'),
  ('Fotinija na štapu', 'fotinija-na-stapu', '## Fotinija na štapu – ukrasno zimzeleno drvo

Fotinija na štapu je elegantna ukrasna biljka koja se odlikuje zimzelenim listovima i dekorativnom krošnjom u obliku kugle. Idealna je za dvorišta, terase, staze ili kao soliterna sadnica koja odmah privlači pažnju svojim izgledom.

🌿 Osobine:

• Zimzelena biljka, zadržava lišće tokom cele godine
• Listovi tamnozeleni, mladi izbojci crvenkaste boje, što daje poseban kontrast
• Krošnja formirana u kuglu na dekorativnom stablu
• Visoka dekorativna vrednost u svako doba godine

🌱 Sadnja i nega:

• Najbolje uspeva na sunčanom ili polusenovitom mestu
• Pogodna za sadnju u saksijama, žardinjerama i u zemlji
• Ne zahteva posebnu negu, povremeno orezivanje održava oblik i gustinu krošnje
• Otporna na gradske uslove i niže temperature

✨ Zašto odabrati Fotiniju na štapu?Ova biljka donosi luksuzan izgled svakom prostoru. Može se koristiti kao soliterna sadnica u dvorištu, kao naglašeni detalj uz ulaz ili u kombinaciji sa drugim ukrasnim biljkama. Zahvaljujući svom atraktivnom izgledu i lakoj nezi, sve više se koristi u modernom uređenju vrtova i pejzaža

## Fotinija na štapu (Photinia fraseri ‘Red Robin’) – Ukrasno stablo sa crvenim lišćem koje oduzima dah

Fotinija na štapu (Photinia × fraseri ‘Red Robin’) je izuzetno dekorativna, zimzelena biljka formirana kao stablo koje donosi eleganciju i upečatljiv kontrast svakoj bašti, terasi ili urbanom prostoru. Zahvaljujući svom karakterističnom, intenzivno crvenom mladom lišću koje vremenom prelazi u tamnozelenu boju, fotinija je pravi izbor za one koji žele upečatljivu i nisku formu drveta koja ne zahteva previše održavanja.

## Karakteristike biljke:

• Latinski naziv: Photinia x fraseri ‘Red Robin’
• Forma: Stablo formirano na štapu (visina štapa može varirati u rasponu od 80 cm do 160 cm, u zavisnosti od potreba kupca)
• Porodica: Rosaceae
• Poreklo: Hibrid nastao ukrštanjem vrsta iz Azije i Severne Amerike
• Listovi: Sjajni, ovalni, mladi listovi jarko crvene boje koji tokom godine prelaze u tamnozelenu nijansu
• Cveta: U proleće (april–maj) sitnim, belim cvetovima grupisanim u grozdove
• Plod: Sitne, crvene bobice koje su atraktivne, ali ne i jestive

Prednosti fotinije na štapu:

• Zimzelena biljka – dekorativna tokom cele godine
• Idealna za sadnju u saksijama, žardinjerama ili direktno u zemlji
• Savršen izbor za formalne bašte, moderne pejzaže i urbane terase
• Minimalna potreba za održavanjem – redovno orezivanje podstiče još intenzivniju boju mladih izdanaka
• Dobro podnosi gradske uslove i zagađenje
• Otporna na vetar, sunce i umerene zime

Gde i kako saditi fotiniju na štapu?

Fotinija na štapu voli sunčana do polusenovita mesta. Sadi se u dobro drenirano, humusno tlo. Prilikom sadnje u saksije, preporučuje se korišćenje kvalitetnog supstrata i obavezna drenaža. Zalivanje je umereno – važno je da zemlja ne ostane suva duži period, ali i da ne bude natopljena.

Redovnim orezivanjem krošnje u željeni oblik podstiče se rast novih, crvenih listova i održava gustina i forma drveta. Idealan je izbor za ulazne prostore, terase, dvorišta, staze i stambene zone gde se traži ukrasna biljka koja ne raste preveliko.

Otpornost i nega:

• Otpornost na mraz: do -15°C (mlade biljke zaštititi tokom ekstremno hladnih zima)
• Orezivanje: Preporučuje se dva puta godišnje – nakon cvetanja i krajem leta
• Đubrenje: U proleće i kasno leto organskim ili sporootpuštajućim đubrivima

## Zašto izabrati fotiniju na štapu?

Ako tražite biljku koja istovremeno kombinuje praktičnost, dugovečnost i vizuelni efekat, fotinija formirana na štapu je pravi izbor. Njena crvena boja ostavlja snažan utisak, dok gusta krošnja u obliku lopte daje savremen izgled svakom ambijentu.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'ukrasno-drvece', 3500::numeric, null::numeric, false, '/sadnice/fotinija-na-stapu.webp', '/sadnice/fotinija-na-stapu-2.webp', array['/sadnice/fotinija-na-stapu-2.webp', '/sadnice/fotinija-na-stapu-3.webp']::text[], 'in_stock'),
  ('Žuta Mimoza', 'zuta-mimoza', '## Žuta mimoza (Acacia dealbata) je prelepo ukrasno drvo poreklom iz Australije, poznato po raskošnim žutim cvetnim grozdovima koji cvetaju krajem zime i početkom proleća. Njeni mirisni cvetovi unose toplinu i vedrinu u svako dvorište, a sama biljka simbolizuje prijateljstvo, sreću i radost.

🌱 Osobine sadnice:

• Zimzeleno ukrasno drvo koje naraste 3–10 metara visine
• Cveta bogato u februaru i martu, dok druge biljke još miruju
• Listovi su srebrnozeleni, što dodatno daje dekorativnu vrednost
• Otporno na sušu i visoke temperature

## 🌼 Upotreba:Žuta mimoza je pravi izbor za ukrašavanje dvorišta, parkova i terasa. Njeni cvetovi su omiljeni u aranžmanima i buketima, a često se poklanjaju kao simbol pažnje i poštovanja.

🌿 Način sadnje i nege:

• Najbolje uspeva na sunčanim i zaklonjenim mestima
• Ne voli ekstremno niske temperature, pa se u hladnijim krajevima preporučuje zaštita tokom zime
• Zahteva propusno i peskovito zemljište
• Lako se održava i brzo raste

✨ Unesite dašak mediteranskog šarma u svoje dvorište – izaberite sadnice Žute mimoze i uživajte u prelepim zlatnim cvetovima svake godine.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'ukrasno-drvece', 3000::numeric, null::numeric, false, '/sadnice/zuta-mimoza.webp', '/sadnice/zuta-mimoza-2.webp', array['/sadnice/zuta-mimoza-2.webp']::text[], 'in_stock'),
  ('Lampion Drvo', 'lampion-drvo', '## Lampion Drvo – Ukrasna biljka za dvorište i baštu

Lampion drvo (Physalis alkekengi) je dekorativna i jedinstvena biljka poznata po svojim narandžastim „lampionima“ koji ulepšavaju svako dvorište i baštu. Ova biljka daje posebnu toplinu i šarm prostoru, a osim što je estetski privlačna, veoma je i zahvalna za gajenje.

🌱 Osobine sadnice:

• Brzo raste i lako se prilagođava različitim uslovima
• Cveta tokom leta, a od jeseni razvija karakteristične narandžaste lampione
• Otporna na hladnoću i niske temperature
• Može da se gaji i u zemlji i u većim saksijama

🌼 Upotreba:Lampion drvo je idealno kao ukrasna biljka u dvorištima, baštama, ali i u saksijama na terasama. Sušeni lampioni se često koriste u aranžmanima i dekoraciji enterijera.

🌿 Način sadnje i nege:

• Najbolje uspeva na sunčanim i polusenovitim mestima
• Zahteva umereno zalivanje, bez preteranog zadržavanja vode
• Lako se održava i ne traži posebne uslove

✨ Dodajte dašak originalnosti svom dvorištu – izaberite sadnice Lampion drveta i uživajte u njegovoj neobičnoj lepoti

Evo prečišćene liste i opisa koji spaja dekorativnu i medonosnu vrednost ovog drveta, koristeći sve vaše ključne reči na prirodan način.

## Prečišćena lista pojmova:

• Lampion drvo sadnica
• Kelreuterija sadnice
• Kelreuterija medonosno drvo
• Lampion drvo cena
• Koelreuteria paniculata
• Kelreuterija lampion drvo
• Sadnice lampion drvo

## Lampion drvo (Kelreuterija): Egzotična lepota u vašem dvorištu

Ako tražite drvo koje menja svoj izgled kroz sva četiri godišnja doba, Koelreuteria paniculata, u narodu poznatija kao kelreuterija lampion drvo, predstavlja savršen izbor. Ovo drvo je postalo izuzetno popularno u pejzažnoj arhitekturi zbog svoje otpornosti i specifičnih plodova koji podsećaju na papirne lampione.

## Zašto odabrati ovo drvo?

Pre svega, kelreuterija medonosno drvo je visoko cenjena među pčelarima. Cveta u julu i avgustu, kada većina druge paše prolazi, pružajući pčelama dragocen nektar. Ukoliko planirate sadnju, lampion drvo sadnica se brzo prilagođava različitim tipovima zemljišta, a najbolje uspeva na direktnom suncu.

## Nabavka i sadnja

Kada se istražuju sadnice , primetićete da su veoma tražene zbog svoje dekorativne krošnje. Na tržištu se kelreuterija sadnice mogu naći u različitim veličinama, što direktno utiče na to kakva će biti cena. Mlađa stabla su pristupačnija, dok formirana stabla pružaju momentalni hlad i vizuelni efekat.

Bilo da ga sadite kao soliter usred travnjaka ili u drvoredu, ovo drvo će svojom zlatnom bojom cvetova i kasnije bakarnim lampionima privlačiti poglede tokom cele godine.

tokom cele godine.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'ukrasno-drvece', 3000::numeric, null::numeric, false, '/sadnice/lampion-drvo.webp', '/sadnice/lampion-drvo-2.webp', array['/sadnice/lampion-drvo-2.webp']::text[], 'in_stock'),
  ('Oskoruša', 'oskorusa', '## Oskoruša (Sorbus domestica)

Oskoruša je stara, retka i veoma cenjena voćna vrsta koja se sve više vraća na naša domaćinstva zbog svoje dugovečnosti i izuzetne otpornosti. Drvo može da doživi i preko 200 godina, a odlikuje se snažnim rastom i dekorativnom krošnjom.

Oskoruša je prava dragocenost prirode, poznata kao „carica voća“ koja polako ponovo zauzima mesto koje joj pripada u našim vrtovima. Ako tražite nešto što spaja tradiciju, zdravlje i dekorativni izgled, oskoruša sadnica je savršen izbor za vas.

## Oskoruša – Zaboravljeno blago iz prirode

Divlja oskoruša je od davnina poznata kao dugovečno drvo koje može da živi i po nekoliko stotina godina. Često se meša sa drugim vrstama zbog sličnosti ploda, pa se u narodu može čuti i naziv kruška oskoruša, iako je ona potpuno jedinstvena vrsta po svom sastavu i otpornosti.

## Moć oskoruše: Zdravlje i tradicija

Nije tajna da je oskoruša kao lek visoko cenjena u narodnoj medicini. Njeni plodovi su prava riznica vitamina, tanina i organskih kiselina:

• Pomaže kod probavnih tegoba i regulacije šećera.
• Jača imunitet i deluje kao snažan antioksidans.
• Plodovi se jedu tek kada potpuno ugnjile (omekšaju), kada postaju medeno slatki.

## Upotreba i vrednost

Osim ploda, ovo drvo je poznato po najskupljoj i najkvalitetnijoj rakiji na svetu. Zbog specifičnog procesa prerade i retkosti same biljke, rakija oskoruša cena po litru često dostiže astronomske iznose, što je čini pravim tečnim zlatom.

## Ponuda i sadnja

Ako pretražujete internet i gledate oskoruša slike, primetićete njenu prelepu krošnju koja u jesen menja boje, što je čini idealnom i kao ukrasno drvo. Kada se pogleda oskoruša cena na tržištu, jasno je da je kupovina sadnice dugoročno isplativa investicija u sopstveno zdravlje i baštinu.

Napomena: Naše sadnice su pažljivo negovane i spremne za presađivanje, garantujući vam visok procenat prijema i zdrav rast.

Plod oskoruše je žuto-braon do crvenkast, u obliku male jabuke ili kruške. Bere se u jesen, a najukusniji je kada odstoji i omekša, tada postaje sladak i prijatan za jelo. Od plodova se prave rakije vrhunskog kvaliteta, sokovi, džemovi i razni tradicionalni proizvodi.

Oskoruša je pogodna za gajenje na različitim tipovima zemljišta, veoma je otporna na bolesti i sušu, pa je idealna za ekološku i organsku proizvodnju. Osim plodova, veliko drvo oskoruše pruža i dubok hlad, pa se često sadi i kao ukrasno i senovito drvo u dvorištima i voćnjacima.

## Karakteristike:

• ✅ Dugovečno i otporno drvo (životni vek preko 200 godina)
• ✅ Plodovi odlični za svežu potrošnju, rakiju, sokove i prerađevine
• ✅ Minimalni zahtevi za održavanje
• ✅ Dekorativna vrednost i hladovina

Investicija u oskorušu je ulaganje za generacije – jedno stablo može služiti i unucima i praunucima.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'sadnice-jabuke', 1000::numeric, null::numeric, false, '/sadnice/oskorusa.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnica Japanske Mušmule (Nespula)', 'sadnica-japanske-musmule-nespula', '## Sadnica Japanske Mušmule (Nespula) – Egzotično Voće u Vašem Vrtu

Unesite dašak Mediterana u svoj vrt uz sadnicu japanske mušmule (nespule) – voćke koja je sve popularnija zbog svog jedinstvenog ukusa, atraktivnog izgleda i lakoće uzgoja!

## ✅ Opšte informacije:

• Latinski naziv: Eriobotrya japonica
• Starost sadnice|2 godine
• Visina sadnice: 120cm
• Poreklo: Proveren rasadnik, visok kvalitet

## 🍊 Karakteristike ploda:

• Plod je srednje veličine, narandžaste boje
• Ukus: Slatko-kiselkast, osvežavajući (kombinacija kajsije i jabuke)
• Bere se u proleće (april–maj)

## 🌱 Uslovi za uzgoj:

• Položaj: Sunčan, zaklonjen od vetra
• Zemljište: Plodno, dobro drenirano
• Otpornost: Podnosi blage zime (do -5°C); preporučuje se zaštita u hladnijim krajevima
• Održavanje: Minimalno, pogodna i za hobi voćare

## 🏡 Idealna za:

• Dvorišta, voćnjake, plastenike ili uzgoj u saksiji (na terasama i balkonima)
• Dekorativna i korisna – tokom zime ima zimzeleno lišće

## 🎁 Kupovinom dobijate:

• Zdravu, ukorenjenu sadnicu spremnu za sadnju
• Kratko uputstvo za sadnju i negu
• Podršku i savete nakon kupovine (naš tim je tu za vas)

🛒 Poručite svoju sadnicu japanske mušmule danas i obogatite svoj vrt voćkom koja spaja lepotu, ukus i zdravlje!

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala

## Sadnica Japanske Mušmule (Nespula) – Egzotični ukras i vitaminska bomba u vašem dvorištu

Tražite li biljku koja spaja prelep izgled i neverovatne plodove, japanska mušmula drvo (lat. Eriobotrya japonica) je pravi izbor za vas.

Za razliku od onoga što nudi obična mušmula, ova zimzelena lepotica donosi dah egzotike i plodove koji sazrevaju već u kasno proleće.

## Zašto je

## Sadnica Japanske Mušmule (Nespula) pravi hit?

• Japanska mušmula zdravlje: Plodovi su bogati vitaminom A, kalijumom i dijetalnim vlaknima, što ih čini savršenim za jačanje imuniteta i bolju probavu.
• Dekorativnost: Sa svojim krupnim, kožastim listovima, ovo drvo izgleda fantastično tokom cele godine.
• Unikatnost: Dok drugi čekaju jesen, vi ćete uživati u sočnim plodovima dok letnja sezona još nije ni počela.

## Uzgoj i sadnja

## Sadnica Japanske Mušmule (Nespula)

Kada je u pitanju japanska musmula uzgoj, ona nije preterano zahtevna.

Najbolje uspeva na sunčanim pozicijama zaštićenim od jakih vetrova. Pravilna nešpula sadnja podrazumeva dobro drenirano zemljište i redovno zalivanje tokom prvih godina rasta.

Iako je suptropska biljka, starija stabla mogu podneti i niske temperature, ali se u hladnijim krajevima preporučuje zaštita tokom zime.

## Ponuda i prodaja

## Sadnica Japanske Mušmule (Nespula) su pažljivo selektovane, zdrave i spremne za presađivanje u vašu baštu ili veći saksijski kontejner.

Ako vas zanima japanska mušmula cena, trudimo se da budemo najkonkurentniji na tržištu, pružajući najbolji odnos kvaliteta i vrednosti.

U našem rasadniku su dostupne japanska mušmula sadnice prodaja se vrši tokom cele sezone, a zbog velike potražnje savetujemo da svoju sadnicu rezervišete na vreme.

Proverite zašto je cena japanske musmule kod nas najpovoljnija s obzirom na starost i razvijenost korenovog sistema svake sadnice japanske musmule.', 'sadnice-musmule', 3000::numeric, null::numeric, false, '/sadnice/sadnica-japanske-musmule-nespula.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Oraha Šampion', 'sadnice-oraha-sampion', 'Sadnice oraha Šampion je jedna od najkvalitetnijih i najpoznatijih sorti oraha na našim prostorima. Sorta je stvorena selekcijom i odlikuje se visokom rodnošću, krupnim plodovima i izuzetno ukusnim jezgrom. Pogodna je i za profesionalne zasade i za sadnju u dvorištu.

Plodovi su krupni, pravilnog okruglastog oblika, sa glatkom i tanjom ljuskom koja se lako lomi. Jezgro je krupno, svetle boje, prijatnog ukusa i lako se odvaja od ljuske, što je čini veoma traženom na tržištu.

Stablo je snažno, razvija široku i prozračnu krošnju, dugovečno je i stabilno u prinosu. Orah Šampion spada u kasnocvetne sorte, pa uspešno izbegava prolećne mrazeve, što garantuje redovan i siguran rod.

Osobine sorte:

• Vreme cvetanja: kasno (otpornost na prolećne mrazeve)
• Vreme zrenja: septembar – oktobar
• Plod: krupan, okruglast, tanka ljuska, jezgro se lako vadi
• Jezgro: krupno, svetlo, izuzetno ukusno
• Stablo: bujno, dugovečno, visoko rodno

Sadnice oraha Šampion su pravi izbor za one koji žele visok prinos, krupan plod i sigurnu investiciju u dugoročan zasad.

Orah Šampion s pravom nosi svoje ime – reč je o jednoj od najcenjenijih i najtraženijih domaćih sorti oraha na našim prostorima. Nastao u Srbiji (u Novom Sadu), Šampion je prepoznatljiv po izuzetnom kvalitetu jezgre, visokom prinosu i odličnoj otpornosti na bolesti.

Ako tražite sortu koja spaja tradiciju, siguran rod i vrhunsku krupnoću ploda – Šampion je nepogrešiv izbor kako za hobiste i baštovane, tako i za podizanje komercijalnih plantaža.

## Glavne karakteristike sorte Sadnice oraha Šampion :

## :

• Porekle: Domaća sorta (Srbija)
• Vreme zrenja: Druga polovina septembra
• Težina ploda: Krupna do veoma krupna (prosečno 13–14 g)
• Randman (punoća jezgra): Izuzetno visok (oko 58–60%)
• Boja jezgra: Svetla, glatka i izuzetno privlačna
• Ukus: Blag, prijatno sladak, bez gorčine
• Ljuska: Tanko-srednje debljine, lako se lomi i jezgro se lako odvaja celo
• Bujnost stabla: Srednje bujno do bujno drvo
• Otpornost: Visoka otpornost na sivu pegavost (Gnomonia) i pjegavost lista

## Zašto izabrati sadnice oraha Šampion?

• Izuzetan kvalitet i ukus jezgra: Šampion je poznat po svetložutoj, glatkoj i uljanoj jezgri. Zbog svog vrhunskog ukusa i izgleda, ima veoma visoku tržišnu vrednost i lako se prodaje.
• Krupni plodovi i lako čišćenje: Plod je jajastog oblika sa tankom ljuskom koja se lako lomi rukom ili krckalicom, dajući celovitu polovicu jezgre (tzv. „leptir“), što je izuzetno cenjeno u poslastičarstvu.
• Visoka i redovna rodnost: Ova sorta rano prorađa (već u 3. ili 4. godini nakon sadnje) i daje redovne, obilne prinose svake godine.
• Prilagođenost našoj klimi: Stvorena na našim prostorima, ova sorta savršeno podnosi lokalne vremenske uslove, zimske mrazeve i sušne periode u letnjim mesecima.

## Oprašivanje i sadnja

• Tip cvetanja: Šampion je delimično samooplodna sorta. Ipak, za maksimalne prinose i stabilan rod preporučuje se sadnja uz odgovarajuće oprašivače.
• Preporučeni oprašivači: Rasna, Srem, Gajzenhajm 139 ili Gajzenhajm 251.
• Razmak sadnje:

Za klasične voćnjake: 8 x 8 m ili 10 x 10 m

• Za intenzivnije zasade: 8 x 6 m (uz redovno formiranje krunisanja)

## Vodič za sadnju i negu (Saveti za kupce)

## 1. Izbor lokacije

Orah voli osunčana mesta i duboka, plodna, rastresita zemljišta koja ne zadržavaju suvišnu vodu. Izbegavajte niske mikrodepresije u kojima se zadržavaju kasni prolećni mrazevi.

## 2. Sadnja sadnice oraha Šampion:

• Sadnju je najbolje obaviti u jesen (kada je prijem sadnica najbolji) ili u rano proleće pre kretanja vegetacije.
• Sadna rupa treba da bude dimenzija oko 60×60 cm. Na dno se stavlja izmešana zemlja sa pregorelim stajnjakom ili mineralnim đubrivom, pazeći da koren ne dođe u direktan kontakt sa čistim đubrivom.

## 3. Zalivanje i održavanje

U prvim dvema godinama nakon sadnje, redovno zalivanje tokom sušnih letnjih meseci je ključno za brz porast i brzo stupanje na rod. Prolećno đubrenje azotnim đubrivima pomaže bujniji razvoj krošnje.

## Informacije o sadnicama i isporuci:

U ponudi imamo kalemljene sadnice oraha Šampion prve klase, sa dobro razvijenim korenovim sistemom i formiranim nadzemnim delom. Kalemljeni orah garantuje da ćete dobiti identične osobine sorte Šampion, za razliku od sejanaca koji gube rasne karakteristike.

• Klasa: I klasa (kalemljena sadnica)
• Visina sadnice: 1.5 m – 2.0+ m
• Pakovanje: Koren zaštićen vlažnom piljevinom/folijom radi bezbednog transporta.

Svaka sadnica se pažljivo priprema i pakuje kako bi stigla na vašu adresu zdrava, neoštećena i spremna za sadnju.

## Često postavljana pitanja:

• Kada orah Šampion počinje da rađa?

Kalemljeni orah Šampion počinje da daje prve plodove u 3. ili 4. godini, dok pun rod dostiže oko 8. do 10. godine.

• Da li se ljuska lako lomi?

Da, Šampion spada u sorte sa mekanom do srednje tvrdom ljuskom koja se lako čisti, pri čemu se jezgro izvlaci u celosti.

• Koje je najbolje vreme za sadnju?

Jesenja sadnja (od novembra do prvih mrazeva) daje najbolje rezultate jer se koren tokom zime slegne i spremno dočeka proleće.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'sadnice-oraha', 1200::numeric, null::numeric, false, '/sadnice/sadnice-oraha-sampion.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Oraha Rasna', 'sadnice-oraha-rasna', 'Sadnice Oraha Rasna je domaća, visoko rodna sorta koja se odlikuje odličnim prinosom, kvalitetnim plodovima i dobrom otpornošću. Spada u kasnocvetne sorte, što znači da izbegava kasne prolećne mrazeve, pa je pogodna za različite voćarske regione.

Plodovi su krupni, okruglastog oblika, sa tanjom i glatkom ljuskom koja se lako lomi. Jezgro je svetlo, puno, veoma ukusno i cenjeno na tržištu. Orah Rasna se koristi za svežu potrošnju, u konditorskoj industriji, kao i za preradu.

Stablo je bujno, sa razvijenom krošnjom, dugovečno i prilagođeno različitim zemljištima. Ova sorta je poznata po stabilnom i visokom prinosu, što je čini idealnom i za podizanje većih zasada i za pojedinačne zasade u dvorištima.

Osobine sorte:

• Vreme cvetanja: kasno (izbegava prolećne mrazeve)
• Vreme zrenja: septembar – oktobar
• Plod: krupan, okruglast, tanka ljuska, jezgro lako vadi
• Upotreba: sveža potrošnja, konditorska industrija, prerada
• Stablo: bujno, dugovečno, visoko rodno

Sadnice oraha Rasna su odličan izbor za sve koji žele siguran prinos, krupan i kvalitetan plod i sortu proverenu u domaćim uslovima.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'sadnice-oraha', 1200::numeric, null::numeric, false, '/sadnice/sadnice-oraha-rasna.webp', '/sadnice/sadnice-oraha-rasna-2.webp', array['/sadnice/sadnice-oraha-rasna-2.webp']::text[], 'in_stock'),
  ('Jabuka Petrovača', 'jabuka-petrovaca', '## Jabuka Petrovača je stara i cenjena sorta koja važi za jednu od najranijih letnjih jabuka na našim prostorima.

Plodovi sazrevaju već krajem juna i početkom jula, pa je ovo prva prava domaća jabuka koja stiže na trpezu.

Plod je srednje krupan, okruglast, sa tankom i glatkom pokožicom.

U fazi zrelosti preovladava žućkasta do crvenkasta boja, dok je meso belo, sočno i prijatno osvežavajuće, blago kiselkastog ukusa.

Jabuka Petrovača je omiljena za svežu potrošnju, ali se koristi i za pravljenje kompota i drugih domaćih prerađevina.

Stablo je srednje bujno, dobro podnosi različite tipove zemljišta i relativno je otporno na bolesti.

Zbog ranog sazrevanja, plodovi se ne čuvaju dugo, već se konzumiraju sveži.

Osobine sorte:

• Vreme zrenja: kraj juna – početak jula
• Plod: srednje krupan, žuto-crven, osvežavajućeg ukusa
• Upotreba: za svežu potrošnju i preradu
• Stablo: srednje bujno, prilagodljivo različitim uslovima

Jabuka Petrovača su odličan izbor za ljubitelje ranih letnjih sorti i tradicionalnih ukusa.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Pogledajte celi asortiman sadnica Tropskog Voća.', 'sadnice-jabuke', 350::numeric, null::numeric, false, '/sadnice/jabuka-petrovaca.webp', null, '{}'::text[], 'in_stock'),
  ('Mini Kajsija', 'mini-kajsija', '## Mini kajsija (Prunus armeniaca var. nana) – Slatki plodovi na dohvat ruke

Mini (patuljasta) kajsija je kompaktno, voćno stablo posebno uzgojeno za manje prostore, bašte, terase i balkone. Iako naraste svega do 1,5 metara visine, ova patuljasta voćka rađa plodove standardne veličine, punog mirisa, sočnosti i prepoznatljivog slatkog ukusa klasične kajsije.

Osim što daje ukusne plodove, mini kajsija je izuzetno dekorativna — u proleće očarava bujnim, mirisnim roze-belim cvetovima, tokom leta je krasi gusto zeleno lišće sa narandžastim plodovima, dok u jesen njeno lišće poprima tople bakarne tonove.

## Specifikacija i osobine sadnice

• Botanički naziv: Prunus armeniaca (Patuljasta / Mini forma)
• Tip biljke: Patuljasto listopadno voćno stablo
• Konačna visina: 1.2 – 1.5 m (idealno za kontrolisan rast)
• Širina krošnje: 80 – 100 cm
• Vreme cvetanja: Rano proleće (mart – april)
• Vreme zrenja plodova: Sredina do kraj leta (jul – avgust)
• Karakteristike ploda: Sočan, sladak, krupnoće kao kod standardne kajsije
• Oplođenje: Samooplodna vrsta (ne zahteva drugu sadnicu za oprašivanje)
• Otpornost na mraz: Visoka (podnosi zimske mrazeve do -20°C)
• Osunčanost: Puno sunce (najmanje 6 sati direktne svetlosti dnevno)
• Način gajenja: U dvorištu/bašti ili u većoj saksiji/žardinijeri na terasi

## Zašto izabrati mini kajsiju?

• Plodovi standardne veličine na malom stablu: Ne morate imati veliki voćnjak da biste uživali u domaćim kajsijama — rađa sočne i krupne plodove na stablu koje staje na svaki balkon.
• Samooplodnost: Nema potrebe da sadite više stabala. Samo jedna sadnica u saksiji ili dvorištu davaće bogat rod svake godine.
• Jednostavno branje i održavanje: Zbog male visine, rezidba, zaštita i branje plodova obavljaju se lako sa zemlje, bez upotrebe merdevina.
• Trostruka dekorativna uloga: Tokom godine menja izgled — od mirisnog cvetnog žbuna u proleće, preko voćke prepune plodova leti, do zlatno-bakarne dekoracije u jesen.

## Sadnja i saveti za negu mini kajsija

## 1. Izbor mesta i zemljišta

Mini kajsija traži toplo i izuzetno osunčano mesto, zaštićeno od jakih, hladnih vetrova. Zemljište treba da bude plodno, rastresito i sa dobrom drenažom. Zadržavanje vode u zoni korena može oštetiti biljku.

## 2. Sadnja u saksiju ili u baštu

• Sadnja u bašti: Iskopajte rupu dimenzija oko 50×50 cm, na dno stavite sloj drenaže (šljunak), pomešajte baštensku zemlju sa kompostom ili pregorelim stajnjakom i posadite sadnicu na istu dubinu na kojoj je bila u rasadniku.
• Sadnja u saksiju: Izaberite stabilnu saksiju zapremine najmanje 30–40 litara sa rupama na dnu. Koristite kvalitetan supstrat za voće pomešan sa malo peska radi bolje propusnosti.

## 3. Zalivanje i prihrana mini kajsija

• Zalivanje: Ako je gajite u saksiji, zalivanje mora biti redovno tokom leta (kada se gornji sloj zemlje osuši), jer se zemlja u saksijama brže suši. U bašti zahteva umereno zalivanje, naročito u fazi formiranja i zrenja plodova.
• Prihrana: U proleće, pre početka vegetacije, prihranite je organskim đubrivom ili sporootpuštajućim đubrivom za voće. Tokom razvoja plodova korisno je dodati đubrivo sa naglašenim kalijumom.

## 4. Orezivanje i prezimljavanje mini kajsija

• Orezivanje: Minimalno! Uklanjaju se samo oštećene, suve ili grane koje rastu ka unutrašnjosti krošnje u rano proleće ili kasnu jesen.
• Prezimljavanje: Ako se gaji u bašti, stablo je potpuno otporno na mraz. Ako se gaji u saksiji, tokom ekstremno hladnih zimskih dana saksiju je poželjno zaštititi (uviti agrilom ili stiroporom) kako se koren u saksiji ne bi smrzao.
• Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

Dostava se vrši kurirskim službama a plaćanje je pouzećem.

• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'stubasto-i-mini-voce', 500::numeric, 400::numeric, false, '/sadnice/mini-kajsija.webp', null, '{}'::text[], 'in_stock'),
  ('Limun Mesečar sa plodovima', 'limun-mesecar-sa-plodovima', '## Limun Mesečar sa plodovima (poznat i kao četvorosezonski limun) najpopularniji je i najzahvalniji agrum za gajenje u našim klimatskim uslovima. Specifičan je po tome što cveta i rađa tokom cele godine — na istom stablu u isto vreme možete videti mirisne bele cvetove, mlade zelene zametke i zrele, sočne žute plodove.

Sadnica koja dolazi sa već formiranim plodovima pruža trenutno uživanje u estetskoj lepoti tropske voćke, bez višegodišnjeg čekanja na prvi rod.

## Specifikacija i osobine sadnice

• Botanički naziv: Citrus limon (‘Mesečar’ / ‘Quattro Stagioni’)
• Status sadnice: Sa formiranim plodovima i cvetnim pupoljcima
• Tip biljke: Zimzeleni tropski/mediteranski žbun ili malo stablo
• Konačna visina u saksiji: 1.2 – 1.8 m (visina se lako kontroliše orezivanjem)
• Širina krošnje: 80 – 120 cm
• Boja i miris cveta: Snežno-beli cvetovi, izuzetno opojnog i prijatnog mirisa
• Karakteristike ploda: Sočan, krupnog roda, tanke kore i bogat vitaminom C
• Period rađanja: Kontinuirano tokom cele godine (4 sezone)
• Oplođenje: Samooplodna vrsta (sama pčela ili vetar oprašuju cvetove)
• Otpornost na hladnoću: Osetljiv na mraz (podnosi do +3°C; zimi zahteva sklanjanje)
• Osunčanost: Puno sunce (najmanje 6–8 sati direktne svetlosti dnevno)

## Zašto izabrati sadnicu limun mesečar sa plodovima?

• Plodovi odmah na stablu: Kupovinom sadnice sa plodovima dobijate već zrelu, formiranu i plodonosnu biljku koja od prvog dana ukrašava vaš dom ili terasu.
• Neprekidna proizvodnja: Dok berete zrele plodove, biljka već otvara nove mirisne cvetove i zameće nove limunove, osiguravajući vam svež domaći limun tokom cele godine.
• Prirodni osveživač prostora: Intenzivan miris cvetova limuna deluje umirujuće i prirodno osvežava vazduh na terasi ili u prostoriji.
• Izuzetna dekorativnost: Tamnozeleni, sjajni zimzeleni listovi u kombinaciji sa belim cvetovima i žutim plodovima daju vrhunski mediteranski izgled svakom prostoru.

## Sadnja i saveti za negu limun mesečar sa plodovima

## 1. Svetlost i pozicija

Limun mesečar obožava direktno sunce. Od proleća do kasne jeseni (kada prođe opasnost od mrazeva), držite ga na najosunčanijem mestu na terasi, balkonu ili u dvorištu. Što više sunca dobije, plodovi će biti sočniji i brže će zriti.

## 2. Zalivanje i vlažnost

• Tokom leta: Zalivajte redovno, čim se gornji sloj zemlje osuši (obično 2–3 puta nedeljno). Nikada ne dozvolite da voda leži u podlošku saksije jer koren ne podnosi višak vlage.
• Korišćenje vode: Najbolje je koristiti odstajalu vodu ili kišnicu sobne temperature.

## 3. Prihrana

Zbog neprekidnog cvetanja i formiranja plodova, limun mesečar troši dosta hrane. Prihranjujte ga od marta do oktobra specijalizovanim tečnim đubrivom za agrume (bogatim azotom, kalijumom i gvožđem) na svakih 10–14 dana.

## 4. Orezivanje i oblikovanje

Orezivanje se vrši u rano proleće (pre intenzivnog talasa rasta). Skraćuju se predugačke grane radi održavanja kompaktne krošnje i uklanjaju se grane koje rastu ka unutrašnjosti ili su se osušile.

## Zimsko održavanje (Prezimljavanje) limun mesečar sa plodovima

Limun nije otporan na mraz i mora se skloniti pre prvih mrazeva (obično krajem oktobra ili početkom novembra):

• Prostorija za zimovanje: Smetstite ga u svetlu, prohladnu prostoriju gde se temperatura kreće između 5°C i 12°C (zastakljena terasa, svetla ostava, zimski vrt ili hodnik).
• Zalivanje zimi: Zalivanje drastično smanjite — dovoljno je zaliti ga jednom u 2–3 nedelje, tek toliko da se zemlja ne osuši potpuno.
• Važno: Izbegavajte držanje limuna zimi pored radijatora ili izvora toplote, jer suv i topao vazduh uzrokuje opadanje listova i plodova.

## Upotreba u dekoraciji i prostoru limun mesečar sa plodovima

• Sunčane terase i balkoni: Glavni mediteranski akcenat tokom proleća, leta i jeseni.
• Zimski vrtovi i zastakljene terase: Savršeno mesto gde limun može boraviti tokom cele godine i nemetano rađati.
• Ekskluzivni poklon: Sadnica limuna sa formiranim plodovima predstavlja jedan od najlepših i najluksuznijih živih poklona za useljenja, rođendane i posebne prilike.
• Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

Dostava se vrši kurirskim službama a plaćanje je pouzećem.

• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'tropsko-i-egzoticno-voce', 3500::numeric, null::numeric, false, '/sadnice/limun-mesecar-sa-plodovima.webp', null, '{}'::text[], 'in_stock'),
  ('Orah Čendler', 'orah-cendler', 'Orah Čendler je sorta oraha Američkog porekla, a razvio ga je Univerzitet u Kaliforniji 1979. godine i sorta je dobila ime po prof. Williamu Chandleru.

Poslednjih godina Chandler je najtraženija sorta oraha za nove voćnjake zbog svoje produktivnosti i izvrsnog kvaliteta jezgra.

Karakteriše ga i veliki prinos spoljnih grana, zbog toga je Čendler, ekonomski najisplativija sorta oraha za uzgoj. Chandler orah je trenutno jedna od najtraženijih sorti oraha u Evropi. Boja, tanka ljuska i jezgro važne su osobine u određivanju prodajne cene oraha. Plodovi su omiljeni na svetskom tržištu, a posebno u farmaceutskoj industriji zbog činjenice da su bogati Omega-3 masnim kiselinama i proteinima.

Čandler (Chandler) je trenutno najpopularnija i najisplativija sorta oraha na svetu. Poreklom iz Kalifornije, ova sorta je napravila revoluciju u voćarstvu zahvaljujući svojoj lateralnoj rodnosti (rađa duž cele grane, a ne samo na vrhovima), što joj omogućava i do 2–3 puta veće prinose u odnosu na tradicionalne domaće sorte.

Prepoznatljiv je po izuzetno krupnom plodu, tankoj ljusci koja se lako lomi rukom i svetlom, krem-belom jezgru vrhunskog kvaliteta. Zbog kasnog listanja u proleće, izbegava prolećne mrazeve, što ga čini izuzetno pouzdanim izborom za gajenje na našim prostorima.

## Specifikacija i osobine sorte

• Botanički naziv: Juglans regia ‘Chandler’
• Poreklo Sorta: Univerzitet u Kaliforniji (USA)
• Tip rodnosti: Lateralna sortnost (80–90% lateralnih pupoljaka donosi rod)
• Vreme cvetanja i listanja: Kasno proleće (kraj aprila / početak maja – izbegava mraz)
• Vreme zrenja plodova: Kasna jesen (kraj septembra – početak oktobra)
• Karakteristike ploda: Izuzetno krupan (13–15 g), glatke i tanke ljuske
• Kvalitet jezgra: Popunjenost 48–52%, izuzetno svetla (krem-bela) boja, sladak ukus
• Početak rađanja: Rano – prvi plodovi već u 2. ili 3. godini po sadnji
• Pun rod: Od 7. do 8. godine (prinos po stablu 30–50 kg čistog ploda)
• Oplođenje: Delimično samooplodan; preporučuju se oprašivači (Franquette, Meylannaise)
• Bujnost stabla: Srednje bujno stablo (pogodno za gušću sadnju)
• Otpornost na mraz: Visoka (drvo podnosi do -25°C)

## Zašto izabrati orah Čandler za vaš zasad?

• Estronomski prinosi: Zahvaljujući lateralnom rađanju, Čandler donosi znatno veći rod po hektaru u poređenju sa klasičnim sortama.
• Sigurnost od prolećnog mraza: Kasno kreće sa vegetacijom u proleće, čime se rizik od oštećenja cvetova kasnim mrazevima svodi na minimum.
• Laka obrada i visoka tržišna cena: Tanka ljuska se lako krcka, a izuzetno svetla boja jezgra postiže najvišu cenu na tržištu i najtraženija je u konditorskoj industriji.
• Kompaktnija sadnja: Zbog umerenije bujnosti stabla, omogućen je veći broj stabala po jedinici površine.

## Sadnja i saveti za uzgoj

## 1. Izbor lokacije i zemljišta Orah Čendler

Čandler najbolje uspeva na osunčanim terenima do 800 metara nadmorske visine. Zahteva duboka, rastresita i plodna zemljišta (peskovito-ilovasta) sa dobrom propusnošću vode. Optimalna pH vrednost zemljišta je između 6.0 i 7.5.

## 2. Rastoje i šema sadnje

Zbog umerene bujnosti, Čandler se sadi na manjim razmacima u odnosu na stare sorte:

• Klasičan razmak: 8 x 6 m ili 7 x 5 m (oko 200–280 stabala po hektaru).
• Oprašivači: Obavezno je posaditi 5–10% oprašivača (najčešće sorta Franquette) raspoređenih u pravcu dominantnih vetrova radi uspešnog oprašivanja.

## 3. Priprema i sadnja Orah Čendler

• Sadnja se obavlja u periodu mirovanja vegetacije (od kasne jeseni do ranog proleća), pri čemu je jesenja sadnja znatno uspešnija.
• Rupa za sadnju treba da bude dimenzija 60×60 cm. Na dno se stavlja mešavina površinskog sloja zemlje i pregorelog stajnjaka ili komposta (paziti da đubrivo ne dodiruje direktno žilice korena).
• Nakon sadnje, sadnica se obavezno veže za kolac i obilno zalije (20–30 litara vode).

## 4. Zalivanje i prihrana Orah Čendler

Zalivanje: U prvim godinama nakon sadnje, sistem „kap po kap“ ili redovno zalivanje tokom letnjih suša je ključno za brz napredak i rano stupanje na rod.

• Prihrana: U proleće se dodaju azotna đubriva za razvoj krošnje, dok se u jesen dodaju đubriva bogata kalijumom i fosforom radi pripreme za zimu i zametanje cvetnih pupoljaka.

## 5. Rezidba i formiranje krošnje Orah Čendler

Formira se uglavnom uzgojni oblik sa centralnom osom (piramida) ili vaza. U prvim godinama rezidba je usmerena na formiranje skeletnih grana, dok se u kasnijim godinama vrši umereno proređivanje radi bolje osunčanosti unutrašnjosti krošnje.

## Upotreba i namena Orah Čendler

• Komercijalni intenzivni voćnjaci: Zbog visokih i stabilnih prinosa, idealna je sorta za podizanje savremenih, profitabilnih plantaža oraha.
• Porodična imanja i dvorišta: Odličan izbor za sadnju u dvorištima jer brzo stupa na rod, ne raste prekomerno i daje plodove koji se lako čiste i konzumiraju sveži.
• Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

Dostava se vrši kurirskim službama a plaćanje je pouzećem.

• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'sadnice-oraha', 1200::numeric, null::numeric, false, '/sadnice/orah-cendler.webp', '/sadnice/orah-cendler-2.webp', array['/sadnice/orah-cendler-2.webp']::text[], 'in_stock'),
  ('Sadnice Aromatičnog Badema', 'sadnice-aromaticnog-badema', '## Sadnice Aromatičnog Badema – Plemenita Sorta Vrhunskog Ukusa

Pretvorite svoj vrt u mediteransku oazu uz našu sadnicu aromatičnog badema. Ova sorta nije samo izvor zdravih plodova, već i najlepši vesnik proleća koji svojim raskošnim cvetom i opojnim mirisom menja izgled svakog pejzaža.

## 🌟 Zašto odabrati naše sadnice Aromatičnog Badema

Naš aromatični badem se izdvaja po specifičnom balansu prirodnih ulja koja plodu daju intenzivan, gotovo „marcipan“ ukus. Za razliku od komercijalnih sorti, ovaj badem zadržava svoju aromu čak i nakon pečenja ili prerade.

## 📋 Karakteristike sorte sadnice Aromatičnog Badema

• Kvalitet ploda: Jezgro je krupno, puno i izuzetno hrskavo. Ljuska je srednje tvrdoće, što omogućava lako čišćenje bez oštećenja jezgra.
• Vreme cvetanja: Cveta rano, prekrivajući grane hiljadama nežno ružičastih i belih cvetova koji su magnet za pčele.
• Otpornost: Sorta je prilagođena našim klimatskim uslovima. Odlikuje se dobrom otpornošću na sušu i uobičajene bolesti badema.
• Prinos: Već u trećoj godini možete očekivati prve plodove, dok u punu rodnost stupa nakon pete godine.

## 🌳 Tehnički detalji sadnice

• Starost sadnice: 2 godine (formiran korenov sistem)
• Visina sadnice: 200 cm
• Podloga: Gorki badem / Vinogradarska breskva (zavisno od serije)
• Vreme berbe: Kraj avgusta – Septembar
• Samoplodnost: Delimično samoplodna (preporučuje se oprašivač za maksimalan rod)

## 💡 Saveti za sadnju i održavanje sadnice Aromatičnog Badema

• Mesto: Birajte sunčane pozicije zaštićene od jakih severnih vetrova.
• Zemljište: Najbolje uspeva na dubokim, propusnim zemljištima bogatim krečnjakom.
• Zalivanje: Iako podnosi sušu, redovno zalivanje tokom formiranja ploda (jun-jul) značajno povećava kvalitet i veličinu jezgra.
• Rezidba: Obavezna proređujuća rezidba svake godine kako bi unutrašnjost krošnje dobila dovoljno svetlosti.

## 1. Opis sorte Badem Markoni:

• Plodovi: Bademi Markoni imaju srednje do veće plodove s tankom ljuskom, što olakšava njihovu obradu. Meso ploda je slatko i aromatično, s vrlo malo gorkih nijansi. Bademi ove sorte su obično vrlo ukusni.
• Vrsta: Sorta Markoni je slatka, što znači da su njeni plodovi pogodniji za konzumaciju u sirovom stanju, za izradu prerađevina (kao što su bademovo mleko, bademov maslac) ili u kolačima i drugim poslasticama.
• Oblik ploda: Plodovi su pljosnati i imaju čvrstu, ali tanku ljusku. Bademi su obično duguljasti, s glatkom površinom.
• Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

Dostava se vrši kurirskim službama a plaćanje je pouzećem.

• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'sadnice-badema', 400::numeric, null::numeric, false, '/sadnice/sadnice-aromaticnog-badema.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Crne Kajsije', 'sadnice-crne-kajsije', 'Sadnice Crne Kajsije sorta potiče iz Azije, bogata je vitaminom A, vitaminima iz B grupe, vitaminom C, kalcijumom, kalijumom i gvožđem.Crna kajsija je otprilike trostruko slađa od jagode, aJoš izraženiji ukus ima u kolačima i tortama.Plodovi su krupni, tamno plave boje sa sočnim crvenim mezokarpom, slatko nakiselog ukusa. Plodovi sazrijevaju kasnije od obične kajsije. Cveta kasno pa je otporna na pozne prolećne mrazeve.Veoma je ukusna, najviše podseća na ukus kajsije, ali ima i dodatak arome šljive. To je zapravo hibrid između kajsije i šljive (2/3 kajsije prema 1/3 šljive).

• Stablo: Crna kajsija je stablo srednje do veće visine, koje može narasti do 5-7 metara u visinu, s rašireniom krošnjom .
• Plodovi: Plodovi crne kajsije imaju karakterističnu tamnu kožu, a meso je obično sočno, slatko i aromatično. Kajsije ove sorte obično sazrevaju sredinom leta.
• Cvetanje: Cvetovi crne kajsije obično se pojavljuju rano u proleće i bele su do svetlo-ružičaste boje, poput većine sorti kajsija.

## . Sadnja i njega sadnice crne kajsije:

• Tlo: Crna kajsija preferira plodna, dobro drenirana tla, ali je prilično otporna na različite vrste tla, uključujući suva i kamenita zemljista. Takođe voli blago kisela do neutralna tla.
• Položaj: Najbolje raste na sunčanim lokacijama jer je potrebno puno sunčeve svetlosti za pravilno zrenje plodova.
• Razmak: Sadnice crne kajsije treba saditi na udaljenosti od 3 do 5 metara, u zavisnosti o vrsti tla i planu rasta.
• Zalivanje: Crne kajsije su otporne na sušu, ali redovno zalivanje tokom sušnih perioda pomoći će u boljem rastu i većim plodovima.
• Rezidba: Kajsije treba redovito orezivati kako bi se održala forma stabla i podstaknulo bolje plodonošenje. Optimalno je orezivati ih nakon cvetanja, dok su još u fazi rasta.

## . Prednosti sadnice crne kajsije:

• Jedinstveni ukus: Zbog svoje bogate arome, crna kajsija često se koristi za izradu džemova, vina i drugih prerađevina.
• Visok prinos: Crna kajsija daje visoke prinose kada je pravilno odrzavana, s plodovima koji se obično lako beru.
• Estetska privlačnost: Tamni plodovi crne kajsije mogu biti privlačni i za vrtove, jer pružaju neobičnu, egzotičnu boju među ostalim voćnim vrstama.

## . Razlike u odnosu na druge sorte kajsije:

• Boja ploda: Glavna razlika između crne kajsije i drugih sorti kajsija je u tamnijoj koži ploda, dok meso ploda ostaje standardne narančaste boje.
• Ukus: Crna kajsija obično ima bogatiji, slađi i aromatičniji ukus u usporedbi s većinom drugih sorti kajsija, što je čini popularnijom u specijaliziranim proizvodima poput džemova.
• Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

Dostava se vrši kurirskim službama a plaćanje je pouzećem.

• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'sadnice-kajsije', 1000::numeric, null::numeric, false, '/sadnice/sadnice-crne-kajsije.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Domaće Mušmule', 'sadnice-domace-musmule', 'Sadnice Domaće Mušmule je dugogodišnja drvenasta listopadna voćka, koja u prirodi raste kao žbun od 2 do 5 m visine. Kultivirana se češće gaji u obliku stabla koje može dostignuti 4 do 5 m, ponekad i do 8 m.

Plodovi mušmule su ukusni, osvežavajući i zdravi, bogati raznim minineralnim solima, pektinima, ugljenim hidratima i organskim kiselinama, koje blagotvorno deluju na ljudski organizam. Mušmula se od davnina gaji u mnogim zemljama. Potiče s Kavkaza, odakle je rasprostanjena na Krim i Severni Iran, a zatim u sve ostale zemlje Sredozemlja. Može se naći i u toplijim delovima Severne Amerike.

Mušmula (Mespilus germanica) je voćka koja je nekada bila vrlo popularna u srednjoj Europi, ali danas se uobičajeno uzgaja u ograničenim količinama, iako je poznata po svojoj izdržljivosti i povoljnim ljekovitim svojstvima. Evo još nekoliko zanimljivih činjenica o mušmuli:

## 1. Botaničke značajnosti sadnice domaće mušmule:

• Izgled: Mušmula je listopadno stablo koje može narasti do visine od 4 do 5 metara. Ima široke, tamnozelene listove i bijele do ružičaste cvjetove koji se pojavljuju u proljeće.
• Plodovi: Plodovi mušmule su mesnati, okrugli, smeđkasto-žutog ili crvenkastog tona, s tvrdim sjemenkama u središtu. Plodovi obično sazrijevaju u jesen, ali se ne jedu odmah, jer su vrlo kiseli i astringentni dok nisu potpuno zreli. Plodovi moraju „ostati“ ili biti izloženi niskim temperaturama nekoliko tjedana (proces poznat kao „blejanje“) kako bi postali sočni i ukusni.
• ## Uzgoj i njega sadnice domaće mušmule

Tlo: Mušmule preferiraju plodna, dobro drenirana tla i umereno vlažna mesta. Podnose sušu, ali će bolje rasti s redovnim polivanjem.

• Položaj: Za najbolje rezultate, mušmule bi trebale biti posađene na sunčanoj lokaciji, jer im sunčeva svetlost pomaže u zrenju plodova.
• Otpornost: Mušmula je vrlo otporna na hladnoću, što je čini pogodnom za hladnija područja gde druge vrste voća možda ne bi uspevale.
• Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

Dostava se vrši kurirskim službama a plaćanje je pouzećem.

• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'sadnice-musmule', 300::numeric, null::numeric, false, '/sadnice/sadnice-domace-musmule.webp', null, '{}'::text[], 'in_stock'),
  ('Vinova Loza Crna Tamnjanika', 'vinova-loza-crna-tamnjanika', 'Vinova-Loza-Crna-Tamnjanika

Vinova Loza Crna Tamnjanika je specifična muskatna sorta vinove loze, veoma retka u svetu (Srbija, Italija, Portugal) i veoma teška za uzgajanje.

## Vinova Loza Crna Tamjanika

zbog problema sa cvetanjem, ali i sorta koja je u stanju da iznedri jedinstveno vino, neponovljivog mirisa i ukusa, u kojima se prepliću cvetni, voćni i začinski tonovi (ruža, suvo grožđe, bosiljak itd).

Sadržaj šećera u širi dostiže između 25 i 32 procenta, a u izuzetnim godinama kada je i prinos dosta niži – postaje „suvarak“, koji može da sadrži i do 45 procenata šećera.

Vina su jačine 14-17,6 v/vol sa ostatkom neprevrelog šećera, što crnu tamjaniku čini izuzetnim poluslatkim vinom.

Potpun ukus i miris se mogu osetiti tek kad plod u potpunosti uzri i kad dostigne punu slast, a to je negde sredinom oktobra.

Plod je tamno-ljubičaste boje, zrna su skoro pravilne lopte, veličine 10-15mm.

Od ovog grožđa se pravi istoimeno vino.

Od ploda tamjanike uglavnom se na tržištu mogu naći bela vina, ali malo je poznato da postoji i crna tamjanika.

Sadržaj šećera u širi dostiže između 25 i 32 procenta, a u izuzetnim godinama kada je i prinos dosta niži – postaje „suvarak“, koji može da sadrži i do 45 procenata šećera. Vina su jačine 14-17,6 v/vol sa ostatkom neprevrelog šećera, što crnu tamjaniku čini izuzetnim poluslatkim vinom.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Mogućnost prodaje pravnim licima i plaćanja preko računa.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Pogledajte celi asortiman sadnica Tropskog Voća.', 'vinske-sorte-vinove-loze', 200::numeric, null::numeric, false, '/sadnice/vinova-loza-crna-tamnjanika.webp', '/sadnice/vinova-loza-crna-tamnjanika-2.webp', array['/sadnice/vinova-loza-crna-tamnjanika-2.webp', '/sadnice/vinova-loza-crna-tamnjanika-3.webp']::text[], 'in_stock'),
  ('Japanska kruška Kumoi', 'japanska-kruska-kumoi', 'Voćne sadnice kruške (Japanska kruška) sorte ”Kumoi” je poreklom iz Azije.

Japanska kruška Kumoi je drugačijeg oblika od Evropskih sorti, izgleda kao jabuka a ima ukus kruške. Pokožica je zlatnožuta sa tamnijim tačkicama. Meso ploda je sočno,hrskavo i aromatično.

Japanska kruška sorte “Kumoi“ spada u lekovito voće,zato što apsorbuje otrove iz organizma, takođe ublažuje dejstvo alkohola. Dobro uspeva na našem području i obilno rađa. Sazreva početkom septembra.

## Japanska kruška Kumoi

U pitanju je stara sorta voća, koja poreklom dolazi sa dalekog istoka Azije i tamo je autohtona vrsta.Odlično uspva kod nas,kada sazri veoma je slatka i ukusna.

Apsolutno nije varijacija ukrštanja između jabuke i kruške.

Sadnice su visine oko 2 metra i veoma su kvalitetne.U pitanju je originalna sorta.

Oblik joj je jabučast Bere se krajem septembra. Sorta je samooplodna i otporna na niske temperature. Sa orezivanjem se može postići da raste stubasto.

Plod je tamno narandžaste boje, izvanrednog ukusa i mirisa.

Pirus pirifolia ‘Kumoi’ Naši kruška, ove obujne kruške su poznate i kao azijske kruške, po izgledu podsećaju na jabuke crvene boje.

Imaju veoma hrskavo belo meso sa blagim ukusom jagode i odlične su kao desert ili voće za salatu.

Drveće kruške će narasti 2,4-3,6 m u visinu i raširiće se. Izaberite sunčano, zaštićeno mesto od jakog vetra.

Cvetaju dosta rano (uglavnom kineske sorte), stoga im prolećni mrazevi mogu naneti veliku štetu. Sve sorte su rodne do vrlo rodne jer se zameće veliki broj plodova, a junskog opadanja plodova gotovo da i nema.

Stoga je obavezno proređivanje plodića dva puta godišnje: prvi put u cvetanju, a drugi 6 – 8 nedelja nakon cvetanja.

Kožica Kumoi krušaka je vrlo osetljiva i lako se oštećuje, stoga do­sta teško podnosi transport. U zavisnosti od o vrsti hladnjače, plodovi se mogu čuvati 2 – 6 meseci.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

Facebook

Instagram

Pogledajte celi asortiman sadnica Tropskog Voća.', 'sadnice-kruske', 800::numeric, null::numeric, false, '/sadnice/japanska-kruska-kumoi.webp', null, '{}'::text[], 'in_stock'),
  ('Stubasta Šljiva', 'stubasta-sljiva', 'Stubasta šljiva odnosno stubaste sadnice su novonastale voćne vrste koje se odlikuju veoma lepom stubastom formom krune. Plodovi su odličnog ukusa i krupnoće. Ne zahtevaju puno nege u pogledu orezivanja i zaštite. Sade se na rastojanju od 0,5 m u redu.

Mnogi od njih naprave zeleni ogradni zid. Mogu narasti i preko 5m visine ali svako ih može pustiti da narastu do željene visine tako što će ih posle par godina orezati na željenu visinu (obično je to oko 2m). Mogu se saditi na otvorenom (napolju) ili u saksijama. Sadnice zimi ne izmrzavaju.

## Stubasta Šljiva

Stubaste sadnice su veoma tražene zbog velikog prinosa na malim površinama. Gaje se bez naslona. Bočne grane, kada se pojave, krate se na 10cm dužine. Zbog minimalne hemijske zaštite koja im je potrebna skoro da se mogu smatrati organskim proizvodom.

Stubasta šljiva je veoma interesantna voćna vrsta koja se može uspešno gajiti i na balkonima i u saksijama. Njihova glavna prednost je što su zbog svoje visine veoma pogodne za okućnice jer ne zauzimaju mnogo prostora, a veoma su dekorativne.

Sadi se sadnica od sadnice 0,5-1m. Podloga na kojoj se kalemi stubasta šljiva je džanarika.

Vreme zrenja je polovina avgusta meseca.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Mogućnost prodaje pravnim licima i plaćanja preko računa.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca.Hvala srecna kupovina.

Sadnice možete naručiti i na broj telefona

Facebook

Instagram

Pogledajte celi asortiman sadnica Tropskog Voća.

Stubasta-Šljiva', 'sadnice-sljive', 400::numeric, null::numeric, false, '/sadnice/stubasta-sljiva.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnica Kruška Lubeničarka', 'sadnica-kruska-lubenicarka', 'Sadnica Kruška Lubeničarka

## Sadnica Kruška Lubeničarka

Sadnica Kruška Lubeničarka je stara autohtona sorta sadnice kruške. Potiče iz Srbije.

Stablo raste do visine od 3m.Cveta srednje kasno. Plod ove kruške je sitan, slatko-kiselog ukusa, vrlo sočan, a boja mu je zelenkasta ka žutoj sa vrlo malo rumenila.

Meso ploda je crvene boje pa se zato i zove lubeničarka.

Sazreva početkom avgusta meseca.

Sadnica Kruška Lubeničarka imaju plod koji je sitan, slatko-kiselog ukusa, vrlo sočan, a boja mu je zelenkasta ka žutoj sa vrlo malo rumenila.

Meso ploda je crvene boje pa se zato i zove lubeničarka.

Sadnica Kruška Lubeničarka – U Srbiji je gajenje kruške dosta rasprostranjeno. Kruška, posle šljive i jabuke spada u najzastupljeniju voćnu vrstu u Srbiji. Kruška je voćka koja se gaji odmah iza jabuke i šljive.

Ona spada u grupu rentabilnih voćaka. Proizvodnja kruške u našoj zemlji još uvek je deficitarna, pa se redovno postižu dobre cene. Troškovi podizanja zasada kruške, kao i redovna proizvodnja, znatno su niže nego kod jabuke. Uložena sredstva u podizanju zasada kruške, mogu se vratiti za 5-7 godina.

## KAKO POSADITI SADNICE VOĆA?

Sadnju voćaka se obavlja u jesen ili proleće.

Koren sadnice neposredno pred sadnju neophodno je skratiti oštrim makazama na umerenu dužinu (duže žile treba skratiti na dužinu 15-20 cm). Sve povređene, sasušene i polomljene žile treba skratiti do zdravog dela.

Ukoliko je zemljište dobro pripremljeno (orano), kopaju se rupe 40 x 40 cm a ukoliko se vrši đubrenje u rupu kopaju se rupe 60 x 60 cm, dubine oko 60cm. Ako se vrši sadnja na nepripremljenom zemljištu (ledini) kopaju se rupe 80 x 60 cm.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca.

Facebook

Instagram

Tropske sadnice su u prvoj klasi kvaliteta, prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-kruske', 300::numeric, null::numeric, false, '/sadnice/sadnica-kruska-lubenicarka.webp', '/sadnice/sadnica-kruska-lubenicarka-2.webp', array['/sadnice/sadnica-kruska-lubenicarka-2.webp']::text[], 'in_stock'),
  ('Droganova Žuta', 'droganova-zuta', 'Trešnja Droganova žuta poznata i kao bela trešnja, mada su plodovi žute boje. Vreme zrenja je krajem juna meseca. Plod je srednje krupan,okruglasto srcastog oblika, ćilibarno žute boje. Meso je svetlo žute boje, čvrsto,hrskavo,sočno,slatko-nakiselo,sa malo gorčine u ukusu,kvalitetno. Sok je bezbojan. Koristi se za preradu(kompoti,slatko).

Droganova žuta

Vreme sazrevanja: drugom polovinom VI meseca

Plodovi: srednje krupni do krpni (6 g), okruglasto-srcastog oblika, zlatnožute boje. Meso je svetložute boje, čvrsto, hrskavo, sočno, slatko-nakiselo, kvalitetno.

Sorta dobre rodnosti, koristi se za jelo i preradu. Pogodna za okućnice. Sorta dobre rodnosti, koristi se za jelo i preradu. Pogodna za okućnice.

Droganova žuta trešnja potiče iz Nemačke. Plod je krupan teži oko 6 grama, okruglasto srcolika oblika, kožica cilibarno žuta.

Plod se koristi za jelo i preradu, a najbolja osobina je da se od nje pravi odlično slatko. Idealna je za sadnju u dvorištima jer joj nije potrebna velika zaštita.

Meso je čvrsto, sočno, odvaja se od koštice koja je veoma mala. Sazreva početkom sedmog meseca i obilno rodi.

Osetljiva je prema pucanju pokožice pri kišovitom vremenu.Samobesplodna je a oprasuju je: Lambert,Hedelfingerova i Germedovska.

Podloga na kojoj se kalemi tresnja Draganova zuta su:magriva, divlja tresnja.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-tresnje', 300::numeric, null::numeric, false, '/sadnice/droganova-zuta.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Kruške Boškova Bočica', 'sadnice-kruske-boskova-bocica', 'Sadnice Kruške Boškova Bočica sazreva polovinom septembra meseca. Plodovi su krupni, oblikom podsećaju na bocu, po čemu su i dobili ime.

Njihova pokožica je suva, hrapava, sa rđastom prevlakom, koja je isprekidana tačkicama. Meso je belo, topivo, bez kamenih ćelija, izuzetno sočno i odličnog kvaliteta.

Sadnice Kruške Boškova Bočica je srednje bujno i rodno, ali cveta kasno. Sorta je srednje osetljiva na kasne prolećne mrazeve. Takođe je sklona napadima insekata, posebno kruškinoj buvi.

## Pri kalemljenju, nije dobro afinitetna sa dunjom, pa je potreban posrednik, najbolje Kaluđerka.

Boskova Bočica je često zastupljena u našim plantažama zbog kvalitetnih plodova koje pruža. Kada je u pitanju oprašivanje, važno je imati odgovarajuće oprašivače kako bi se postigli optimalni rezultati.

Oprašuju je Vilijamovka, Fetelova i još neke druge sorte koje osiguravaju bogatstvo i kvalitet plodova Boskove Bočice.

Voćne sadnice kruške Boskova Bočica su poreklom iz Francuske. Rađa srednje krupnim do krupnim (230 do 280 g) plodovima karakterističnog kruškolikog oblika poput tikvice/bočice. Ima dugu i elegantnu peteljku.

U vreme berbe ima osnovnu svetlozelenu boju kožice koja kasnije dospevanjem prelazi u svetložutu, a rđa poprimi tipičan cimetastocrveni ton.

Zbog rđe plod je relativno hrapav, ali ipak privlačnog izgleda. Meso ploda je žućkastobele boje, fine teksture, sočno, topivo, kiselkastoslatkastog ukusa, punog ali nedovoljno skladnog zbog pomanjkanja kiselina. Vrlo je specifične i izražene arome.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-kruske', 300::numeric, null::numeric, false, '/sadnice/sadnice-kruske-boskova-bocica.webp', null, '{}'::text[], 'in_stock'),
  ('Kuglasti Bagrem', 'kuglasti-bagrem', 'Kuglasti bagrem je dekorativni lišćar, pravilne okrugle krošnje. Dostiže visinu 2,5 mada to zavisi od visine, gde je biljka kalemljena. Pogodan je za sadnju na svim staništima.

Izuzetno izleda kao drvored pored staza. Možete ga saditi i u sklopu travnjaka kao skulpture.

Kuglasti bagrem je brzorastuće, listopadno drvo. Veoma zanimljivog izgleda a tome doprinosi njegova pravilna forma krošnje koja je upotpunjena zelenim listovima koji u jesen dobijaju žutu boju.

Kuglasti loptasti bagrem – Robinia pseudoacacia umbraculifera je jako otporna i dekorativna sadnica, dobijena kalemljenjem da bi se zadržala željena dendro forma. Ima jako veliku primenu u drvorednim sadnicama kako u grupacijama tako i samostalno.

Krošnja kuglasti bagrem može da izraste prečnika preko 4-5 metara. Poželjno je orezivanje u kasnu jesen ili rano proleće, što intezivnije kako bi se formirala gusta i kompaktna krošnja. Za drvored se sadi na 4-5 metra razmaka, a u samostalnim grupacijama po želji.

Najčešće ga sadimo u grupama ili za formiranje drvoreda. U slučaju da sadite više sadnica u grupi, rastojanje između sadnica bi trebalo da bude 4-5m. Prvih nekoliko godina u jesen ga orezujemo da mesto kalema ojača i da se formira kompaktna krošnja. Veoma je otporan na niske temperature

Sadnice prve klase, odličnog kvaliteta.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'ukrasno-drvece', 4000::numeric, null::numeric, false, '/sadnice/kuglasti-bagrem.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Dunje Vranjska', 'sadnice-dunje-vranjska', 'Sadnice Dunje Vranjska je domaća sorta sadnice dunje. Predstavlja jednu od naših autohtonih sorti voća. U narodu je ova sorta dunje poznata i pod nazivom Dunjac.

Plod ove dunje je krupan do vrlo krupan i dostiže težinu od pola kilograma do kilogram, izduženog je i nepravilnog oblika. Ima veoma izražen miris. Vrlo je prijatne arome. Meso ploda je bledožito, kiselo-slatko.

Sadnice Dunje Vranjska je takođe stara srpska sorta. U narodu je poznato pod imenom dunjac. Manje je raširena od Leskovačke dunje. Osetljivija je na bolesti od Leskovačke dunje.

Kao i druge dunje sadnice Dunje Vranjska najčešće se ne koristi u svežem stanju već služi za preradu. Ova sorta dunje nije pogodna za neko duže čuvanje u svežem stanju.

Samooplodna je sorta dunje, ali se ipak koristi oprašivač Leskovačke Dunje.

Dunja Vranjska je sorta dunje koja se ističe svojim krupnim plodovima i bujnim rastom. Sazreva u oktobru, pružajući vrlo krupne plodove kruškolikog oblika, sa pokožicom maljavom zlatnožute boje.

Meso dunje Vranjska je žute boje, kiselkasto slatko i sunđerasto, mada je kvalitet nešto slabiji u poređenju sa nekim drugim sortama, poput leskovačke dunje. Stablo ove sorte je bujno, sa krupnim lišćem, što je čini i dekorativnom u voćnjaku.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-dunje', 250::numeric, null::numeric, false, '/sadnice/sadnice-dunje-vranjska.webp', null, '{}'::text[], 'in_stock'),
  ('Vinova Loza Vranac', 'vinova-loza-vranac-neprskanac', 'Lozni kalem Vinova Loza Vranac- Neprskanaci

## Vinova Loza Vranac

Vinova Loza Vranac je balkanska sorta poreklom iz Crne Gore. Veoma je bujna sorta.

Grozd je srednje veličine ili veliki, cilindričnog oblika, srednje zbijen, retko rehuljav.

Peteljka je zeljasta, krta i dugačka. Epoha sazrevanja: Grožđe sazreva u III epohi. Pozna je sorta.

Dosta je prinosna sorta.

Vinova Loza Vranac- Neprskanac je prema plamenjači i pepelnici srednje osetljiva. Prema sivoj plesni je osetljiva, naročito pri povećanoj vlazi u fazi sazrevanja grožđa. Sorta je relativno osetljiva prema niskoj temperaturi.

Šira sadrži 18-24% šećera i 5-7 g/l ukupnih kiselina. Vino sadrži 11-14% alkohola i 5-6 g/l ukupnih kiselina.

Vino je prijatnog, harmoničnog i specifičnog sortnog mirisa i ukusa. Prepoznatljivo je po vrlo intenzivno zatvoreno-crvenoj boji. Koristi se i za kupažu sa drugim sortama radi popravke boje vinu.

Vranac je vinska crna sorta poreklom iz Srbije. Sazreva krajem septembra, početkom oktobra.

Bobice su srednje krupnoće, ovalnog oblika, crno-plave boje. Grozd je težine oko 300 grama, srednje rastresit.

Od ove sorte se proizvode suva vina jedinstvenog ukusa i karaktera.

Vinova Loza Vranac- Neprskanac izuzetno dobro podnosi hrast i starenje u boci ,što je često neophodno da bi se ukrotila njegova snažna mešavina tanina i kiselina.

Zahvaljujući svojoj harmoničnoj prirodi dobro se kombinuje sa drugim sortama grožđa, kao što su kaberne sovinjon i merlo.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'vinske-sorte-vinove-loze', 200::numeric, null::numeric, false, '/sadnice/vinova-loza-vranac-neprskanac.webp', '/sadnice/vinova-loza-vranac-neprskanac-2.webp', array['/sadnice/vinova-loza-vranac-neprskanac-2.webp']::text[], 'in_stock'),
  ('Vinova Loza Prokupac', 'vinova-loza-prokupac', '## Vinova Loza Prokupac spada u autohtone sorte crnog grožđa koja je bila zapostavljena ali se ponovo vraća u žižu javnosti. Od nje se pravi skupo i prestižno vino svetskog glasa.

Vinova Loza Prokupac po nekim izvorima, ova sorta gajila se i u vreme Cara Lazara.

## Grozd je srednje krupan, srednje zbijen, valjkast.

## U zavisnosti od varijeteta, dostiže od 150 do 300 grama. Bobica je srednje krupna, okrugla, tamno plave boje pokožice, sa obilnim pepeljkom, sočna, bez izraženog mirisa i prijatnog je ukusa.

Prokupac je najrasprostranjenija autohtona sorta Srbije.

Poznata je još i pod nazivima: Kameničarka, Rskavac, Nikodimka, Crnka, Prokupka, Zarčin, Niševka, Negotinsko crno i dr.

PROKUPAC IZGLED

Veoma je žilav, otporan prema mrazevima i bolestima, a takođe i veoma izdašan.

Takođe je izražena vegetativna snaga čokota. Vrh mladog lastara je povijen, filcasto-maljav I beličastosive boje.

Vinova Loza Prokupac

Zreo lastar je srednje debljine, s ljubičasto-smeđim, srednjedugim internodijama I izraženim kolencima ljubičaste boje.

List je srednje krupan ili krupan, sa plitkim bočnim sinusima, ceo ili trodelan.

Peteljkin sinus je otvoren I ima oblik slova V. Groz je srednje krupan, cilindrično-konusnog oblika i srednje zbijenih bobica.

Liska je tamnozelena, blago naborana I mekana, dok je nervatura lista zelena, ali se na listovima koji su više izloženi Suncu, može pojaviti ljubičasta nijansa.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'vinske-sorte-vinove-loze', 200::numeric, null::numeric, false, '/sadnice/vinova-loza-prokupac.webp', '/sadnice/vinova-loza-prokupac-2.webp', array['/sadnice/vinova-loza-prokupac-2.webp']::text[], 'in_stock')
) as v(name, slug, description, category_slug, price, sale_price, price_on_request, image_url, hover_image_url, gallery_urls, stock_status)
join public.categories c on c.slug = v.category_slug
on conflict (slug) do nothing;

commit;
