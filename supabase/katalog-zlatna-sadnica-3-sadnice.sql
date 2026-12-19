-- =====================================================================
-- Rasadnik Zlatna Sadnica — sadnice, deo 2 (41–80 od 219)
-- Generisano: node scripts/import-katalog.mjs (ne menjati ručno).
-- Nalepi CEO fajl u Supabase → SQL Editor → Run. Pokreće se POSLE schema.sql,
-- redom: 1-kategorije, pa 2, 3… (sadnice). Bezbedno je pokrenuti više puta:
-- postojeće sadnice (po slug-u) se ne diraju.
-- =====================================================================
begin;

insert into public.plants (name, slug, description, category_id, price, sale_price, price_on_request, image_url, hover_image_url, gallery_urls, stock_status, is_active)
select v.name, v.slug, v.description, c.id, v.price, v.sale_price, v.price_on_request, v.image_url, v.hover_image_url, v.gallery_urls, v.stock_status::public.stock_status, true
from (values
  ('Vinova Loza Bela Tamnjanika', 'vinova-loza-bela-tamnjanika', 'Vinova Loza Bela Tamnjanika razvija čokot velike vegetativne snage. Vrh mladog lastara je svetlozelene boje, sa bronzastom nijansom. Zreli lastar je srednje debljine i srednje-dugih internodija. List je trodelan ili petodelan, srednje krupan. Cvet je samooplodan – oplodnja je dobra i redovna. Grozd je srednje krupan, mase od 120 do 150 grama, cilindričan, zbijen. Bobice su okrugle, srednje veličine, žuto-zelene boje, sa rđastom nijansom na osunčanoj strani. Pokožica je debela, sok bezbojan i ima jak muskatni miris.

Vinova Loza Bela Tamnjanika je sorta nepotznatog porekla. Tvrdnja da je Tamjanika autohtona sorta naših prostora se zasnivaju na razlici u cvetu između Tamjanike i Muscat Frontinjana. Tamjanika je sorta koja ima izuzetno jaku i karakterističnu muskatnu aromu.

Sadnice vinove loze, visnke sorte ”Vinova Loza Bela Tamnjanika“ počinje da zri sredinom septembra, a na zrelim zrnima pokožica puca Ima poseban ukus i miris (oseća se na nekoliko metara kada je zrelo), odakle i naziv. Potpun ukus i miris se mogu osetiti tek kad plod u potpunosti uzri i kad dostigne punu slast, a to je negde sredinom oktobra.

Zrna su skoro pravilne lopte, veličine 10-15 mm, a ponekad čak i do 20. Od ovog grožđa se pravi istoimeno vino. Od ploda tamjanike uglavnom se na tržištu mogu naći bela vina, ali malo je poznato da postoji i crna tamjanika. Postoje razne tamjanike, ali najčešće su: bela i crna tamjanika.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'vinske-sorte-vinove-loze', 200::numeric, null::numeric, false, '/sadnice/vinova-loza-bela-tamnjanika.webp', '/sadnice/vinova-loza-bela-tamnjanika-2.webp', array['/sadnice/vinova-loza-bela-tamnjanika-2.webp']::text[], 'in_stock'),
  ('Vinova Loza Smederevka', 'vinova-loza-smederevka', '## Vinova Loza Smederevka se smatra autohtonom sortom Srbije. Vrlo je rodna sorta. Grozd je srednje krupan do krupan težine 150-300g, kupast, poluzbijen.

Bobica je krupna, okrugla ili blago izdužena, svetlozeleno žute boje na ukusu je malo nakisela. Srednje je otporna na bolesti i dosta osetljiva na niske temperature.

Nije posebno zahtevna u smislu zemljišta. Dozrevanje: Početak oktobra.

Vinova Loza Smederevka vinske sorte se smatra autohtonom sortom Srbije, mada je često nazivaju i balkanskom sortom zbog njenog rasprostranjenog uzgoja širom Balkana.

Ova sorta ima nekoliko sinonima kao što su Belina, Dimjat, Semendra i Dartanija, što svedoči o njenoj širokoj rasprostranjenosti i istorijskom značaju u različitim regijama.

Čokot Smederevke karakteriše srednja do jaka vegetativna snaga, što znači da vinova loza može da raste snažno i da proizvede značajne prinose.

Njeni cvetovi su hermafroditni, što znači da imaju i muške i ženske reproduktivne organe, omogućavajući dobru i redovnu oplodnju bez potrebe za dodatnim oprašivačima.

Ovo je velika prednost u vinogradarstvu, jer garantuje stabilne prinose iz godine u godinu.

Grozdovi Vinova Loza Smederevka su krupni, ponekad čak i veoma krupni, sa težinom koja se kreće od 150 do 350 grama.

Ovi grozdovi su srednje zbijeni, a često i rastresiti, što omogućava bolji protok vazduha među bobicama i smanjuje rizik od razvoja bolesti poput plamenjače i pepelnice.

Ova otpornost na bolesti čini Smederevku atraktivnom za vinogradare koji teže održivom uzgoju.

Zrna grožđa su krupna, ovalna i žuto-zelene boje, dok na osunčanoj strani poprimaju ćilibar boju. Sok od grožđa je bezbojan i ima neutralan miris, što omogućava široku primenu u vinogradarstvu.

Vinova Loza Smederevka sazreva veoma kasno, u četvrtoj epohi sazrevanja grožđa, što znači da se berba odvija kasno u sezoni.

Ova kasna berba može biti korisna za razvoj kompleksnijih aroma u vinu, jer grožđe ima više vremena da razvije šećere i druge komponente.

Ova sorta spada u grupu veoma rodnih sorti, što znači da daje obilne prinose. Može se uzgajati na svim uzgojnim oblicima i može se rezati kratko, što je čini fleksibilnom za različite metode uzgoja. Međutim,

Smederevka je osetljiva na plamenjaču i pepelnicu, dve uobičajene bolesti vinove loze, dok je na botritis otpornija. Nije naročito otporna na zimske mrazeve, pa zahteva pažnju tokom hladnijih meseci. Ovo može predstavljati izazov za vinogradare u područjima sa oštrijim zimama.

Šećerni sadržaj zrna varira od 16% do 20%, dok ukupne kiseline iznose od 5 do 7 g/l. Vina proizvedena od Smederevke su sveža, laka i prijatnog ukusa, često se koriste za kupažu, što znači da se mešaju sa drugim vinima radi poboljšanja svežine i balansa.

## Vinova Loza Smederevka se koristi za proizvodnju mladih, laganih vina koja su idealna za konzumaciju tokom toplijih meseci, ali se može koristiti i za proizvodnju baznih vina za penušavce.

Zbog svojih karakteristika, Smederevka je važna sorta za vinogradare i vinare na Balkanu, pružajući osnovu za raznovrsne stilove vina.

Njena otpornost na određene bolesti, kombinovana sa visokom produktivnošću i fleksibilnošću u uzgoju, čini je nezaobilaznom sortom u mnogim vinogradima.

Njeni neutralni aromatski profili omogućavaju vinarima kreativnu slobodu u mešanju i prilagođavanju vina različitim tržištima i ukusima.

## Smederevka je takođe važna za očuvanje vinogradarske tradicije na Balkanu, doprinoseći regionalnoj autentičnosti i bogatstvu vinske kulture.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

Facebook

Instagram

Pogledajte celi asortiman sadnica Tropskog Voća.', 'vinske-sorte-vinove-loze', 200::numeric, null::numeric, false, '/sadnice/vinova-loza-smederevka.webp', '/sadnice/vinova-loza-smederevka-2.webp', array['/sadnice/vinova-loza-smederevka-2.webp']::text[], 'in_stock'),
  ('Vinova Loza Merlo', 'vinova-loza-merlo', '## Sadnice Vinova Loza Merlo (Merlot) – Kralj crnih vina i vrhunski rod

Merlo (Merlot) je jedna od najpoznatijih, najrasprostranjenijih i najcenjenijih vinskih sorti grožđa na svetu. Potiče iz Francuske (regija Bordo), a na našim prostorima daje izvanredne rezultate i grožđe vrhunskog kvaliteta.

Poznat po svojoj prilagodljivosti, redovnoj rodnosti i bogatom ukusu, Merlo je nepogrešiv izbor kako za registrovane vinare i podizanje komercijalnih vinograda, tako i za ljubitelje domaćeg vina koji žele nekoliko čokota u svom dvorištu.

## Glavne karakteristike sorte:

• Tip sorte: Vinska crna sorta
• Poreklo: Francuska (Bordo)
• Vreme zrenja: Srednje kasna sorta (kraj septembra – početak oktobra)
• Grozd: Srednje veličine (100–150 g), valjkast ili kupast, umereno zbijen
• Bobica: Srednje krupna, okrugla, sa čvrstom pokožicom tamnoplave do crne boje i obilnim pepeljkom
• Ukus i sok: Sok je bezbojan, ukus sočan, sladak i izuzetno aromatičan
• Šećer i kiseline: Visok sadržaj šećera (20–24%) uz umerene i izbalansirane kiseline
• Bujnost čokota: Srednje bujna do bujna loza
• Oplodnja: Samooplodna (samooplodna sorta sa činskim cvetom)

## Osobine vina od sorte Vinova Loza Merlo:

Vino Merlo je nadaleko čuveno po svojoj punoći, mekoći i harmoniji. Odlikuje ga prelepa rubin-crvena boja i bogata aroma u kojoj se prepoznaju note zrele višnje, kupine, šljive, a odležavanjem u drvenim buradima razvija tonove čokolade, vanile i duvana. Za razliku od Kaberne Sovinjona, Merlo ima mekše tanine, pa je vino pitkije i brže sazreva.

## Zašto izabrati sadnice Vinova Loza Merlo:

• Garantovan kvalitet i prilagodljivost: Odlično uspijeva na različitim tipovima zemljišta i lako se prilagođava našoj klimi.
• Redovan i obilan rod: Merlo važi za veoma pouzdanu sortu koja redovno rađa i daje stabilne prinose iz godine u godinu.
• Idealna za kupažu (mešanje): Pored toga što daje vrhunsko čisto vino, Merlo je nezamenljiv u kombinaciji sa Kaberne Sovinjonom i Frankovkom, kojima daje mekoću i aromatičnost.
• Visoka otpornost: Srednje je otporan na niske zimske temperature (podnosi do -20°C) i dobro podnosi prolećne mrazeve jer nešto kasnije kreće sa vegetacijom.

## Vodič za sadnju i negu Vinova Loza Merlo

## 1. Izbor terena i svetlosti

Za najbolje nakupljanje šećera i bojenih materija, vinovu lozu sadite na osunčanim, jugoistočnim ili južnim padinama koje imaju dobro strujanje vazduha.

## 2. Sadnja

• Razmak sadnje: Preporučeni razmak u vinogradu je 2,5–3 m između redova i 0,8–1 m između čokota u redu.
• Zemljište: Najviše mu odgovaraju umereno plodna, rastresita i prosušna zemljišta (peskovito-glinovita ili krečnjačka). Ne voli preterano vlažna i teška tla.

## 3. Rezidba i održavanje

Merlo zahteva umerenu do kratku rezidbu (kombinacija kondira i luka) kako se čokot ne bi preopteretio rodom, čime se zadržava vrhunski kvalitet grožđa i visok procenat šećera.

## 4. Zaštita

Zahteva standardnu preventivnu zaštitu protiv plamenjače i pepelnice, dok je na sivu trulež (Botrytis) umereno otporan zahvaljujući čvršćoj pokožici bobice.

## Informacije o sadnicama i isporuci:

U ponudi imamo sertifikovane, kalemljene sadnice vinove loze Merlo prve klase na odgovarajućim loznim podlogama (Kober 5BB ili SO4), što garantuje dugovečnost čokota i otpornost na korensku filokseru.

• Klasa: I klasa (sertifikovan lozni kalem)
• Pakovanje: Koren zaštićen i spreman za jesenju ili prolećnu sadnju
• Dostava: Sadnice se bezbedno pakuju radi očuvanja svežine korena i šalju brzom poštom na vašu adresu.

## Često postavljana pitanja

• Kada Merlo počinje da rađa?

Prve grozdove možete očekivati u 2. ili 3. godini nakon sadnje, dok punu rodnost dostiže od 4. ili 5. godine.

• Kada je najbolje vreme za sadnju?

Jesenja sadnja (novembar–decembar) je najpreporučljivija jer se koren bolje slegne, ali je uspešna i prolećna sadnja (mart–april).

• Da li je Merlou potreban oprašivač?

Ne, Merlo je samooplodna sorta i možete posaditi samo jedan čokot ili ceo red bez potrebe za drugim sortama radi oprašivanja.

Vinova Loza Merlo razvija čokot veoma jake vegetativne snage. Vrh mladog lastara je svetlo-zelene boje, sa vunastim maljama i rumenim prelivom na vrhu. Zreli lastar ima srednje duge internodije, crvenkasto-smeđe boje. List je petodelan, srednje veličine. Cvet je samooplodan – oplodnja je dobra i redovna. Grozd je mali do srednje krupan. U zavisnosti od klona, konusnog ili konusno-cilindričnog oblika, masa grozda varira od 40 do 150 grama. Bobice su okrugle, male ili srednje veličine sa potkožicom tamnoplave boje na kojoj je izražen pepeljak.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

Facebook

Instagram

Pogledajte celi asortiman sadnica Tropskog Voća.', 'vinske-sorte-vinove-loze', 200::numeric, null::numeric, false, '/sadnice/vinova-loza-merlo.webp', '/sadnice/vinova-loza-merlo-2.webp', array['/sadnice/vinova-loza-merlo-2.webp']::text[], 'in_stock'),
  ('Sadnice Kalistemona', 'sadnice-kalistemona', '## Sadnice Kalistemona (Callistemon) – Egzotični zimzeleni žbun atraktivnih cvetova

Unesite tropski šarm i ekskluzivnost u svoju baštu ili na terasu uz Kalistemon (Callistemon), u narodu poznat i kao „četka za flaše“ ili četkovac. Ova nesvakidašnja egzotična biljka potiče iz Australije i važi za jednu od najdekorativnijih vrsta u pejzažnoj arhitekturi zahvaljujući svojim jedinstvenim cvetovima jarko crvene boje koji oblikom neodoljivo podsećaju na četke za čišćenje flaša.

Osim fascinantnog izgleda, kalistemon očarava i svojim uzanim, kožastim zimzelenim listovima koji na blagi pritisak oslobađaju prijatne, osvežavajuće aromatične mirise sa notama citrusa i eukaliptusa.

## Glavne karakteristike Sadnice Kalistemona

• Botanički naziv: Callistemon citrinus / Callistemon laevis
• Narodni naziv: Kalistemon, četkovac, četka za flaše
• Tip biljke: Zimzeleni egzotični žbun / manje drvo
• Visina rasta: 1,5 – 2,5 m (u saksiji obično do 1,5 m)
• Boja cveta: Intenzivno crvena
• Vreme cvetanja: Od kasnog proleća do kasne jeseni (srazmerno više puta tokom sezone)
• Zahtev za svetlošću: Puno sunce (neophodno za bogato cvetanje)
• Potreba za vodom: Umerena (otporan na sušu kada se ukoreni)
• Otpornost na mraz: Srednja (podnosi kratkotrajne mrazeve do -5°C do -8°C)

## Zašto izabrati Sadnice Kalistemona?

• Unikatan i upečatljiv cvet: Njegove vatrene, jarko crvene „četke“ ne prolaze neprimećeno i čine ga pravom atrakcijom u svakom dvorištu ili na balkonu.
• Dug period cvetanja: Cvetanje počinje u maju/junu i, uz redovno uklanjanje precvetalih delova, često se ponavlja tokom celog leta i jeseni.
• Aromatično lišće: Listovi su zimzeleni, čvrsti i sadrže eterična ulja koja osvežavaju vazduh i prirodno odbijaju komarce i druge insekte.
• Idealna biljka za saksije i žardinjere: Zbog osetljivosti na jače zimske mrazeve u kontinentalnim uslovima, fantastično uspeva gajen u većim saksijama koje se zimi lako sklanjaju.

## Vodič za sadnju i negu Sadnice Kalistemona (Saveti za kupce)

## 1. Izbor mesta i svetlosti

Kalistemon obožava sunce! Da bi obilno i neumorno cvetao, posadite ga ili postavite saksiju na najosunčanije mesto u bašti ili na terasi. U hladovini će slabije cvetati i krošnja će postati retka.

## 2. Sadnja i zemljište

• Zemljište: Odgovara mu dobro drenirano, blago kiselo do neutralno zemljište. Ne voli teška i krečnjačka tla u kojima se zadržava voda.
• Gajenje u saksiji: Koristite kvalitetan supstrat za mediteranske biljke pomešan sa malo peska ili perlita i obavezno obezbedite rupe na dnu saksije za oticanje vode.

## 3. Zalivanje i prihrana Sadnice Kalistemona

• Zalivanje: Tokom leta i toplih meseci zalivajte ga redovno, ali uvek pustite da se gornji sloj zemlje blago prosuši između dva zalivanja. Prekomerno zalivanje može uzrokovati truljenje korena.
• Prihrana: Od proleća do kraja leta prihranjujte ga jednom u dve nedelje tečnim đubritom za cvetnice ili mediteranske biljke.

## 4. Orezivanje i prezimljavanje

• Orezivanje: Nakon svakog talasa cvetanja, prekratite grane odmah ispod precvetalog cveta. Ovo podstiče grananje i stvaranje novih cvetnih pupoljaka za naredni talas.
• Prezimljavanje: U toplijim, mediteranskim krajevima može zimovati napolju. U kontinentalnim delovima, u kasnu jesen (pre prvih jačih mrazeva) saksiju sa kalistemonom unesite u svetlu, prohladnu prostoriju gde se temperatura kreće od 5°C do 10°C i proredite zalivanje.

## Informacije o sadnicama i isporuci:

U ponudi imamo zdrave, kontejnerske sadnice kalistemona sa odlično razvijenim korenovim sistemom, spremne za presađivanje u veće saksije ili baštu.

• Klasa: I klasa (kontejnerska sadnica)
• Pakovanje: Sadnica u saksiji
• Dostava: Svaka sadnica se pažljivo pakuje i obezbeđuje kako bi stigla na vašu adresu sveža, neoštećena i spremna za rast.

## Često postavljana pitanja

• Zašto moj kalistemon ne cveta?

Najčešći razlozi su nedostatak direktne sunčeve svetlosti, nedovoljna prihrana tokom vegetacije ili drastično orezivanje u pogrešno vreme pri čemu su odsečeni cvetni pupoljci.

• Da li kalistemon može da ostane napolju tokom zime?

Ako živite u umerenijim krajevima gde se temperatura ne spušta ispod -5°C, može ostati napolju uz zaštitu pri dnu. U hladnijim krajevima preporučuje se gajenje u saksiji i unošenje u prohladnu prostoriju tokom zime.

## Sadnice Kalistemona

(Callistemon citrinus), poznata još i kao četkovac, u divljini se nalazi samo na australijskom kontinentu, ali spada među najpoznatije australijske biljke gajene u drugim zemljama, u kojima je polu-izdržljiva vrsta koja se široko gaji i prilagodljiva je na baštenski tretman.

Kalistemon spada u žbunaste, zimzelene vrste. Cvet kalistemon je veoma raskošan, što potiče od masovnih prašnika, a ne latica. Zavisno od vrste, može biti crvene, bele, ljubičaste ili žute boje.

Kada je kalistemon cveće u pitanju, njegova posebna atrakcija jeste cvet u obliku četke za flaše i njegova navika cvetanja dva puta godišnje, ako se dobro zalije. U periodu ekstremne toplote i hladnoće, ako nedostaje voda, cvetanje je oskudno. Glavna sezona cvetanja traje od početka novembra, ali je njegovo jesenje cveće dobrodošlo od kraja marta.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

Facebook

Instagram

Pogledajte celi asortiman sadnica Tropskog Voća.', 'ukrasno-drvece', 1800::numeric, null::numeric, false, '/sadnice/sadnice-kalistemona.webp', '/sadnice/sadnice-kalistemona-2.webp', array['/sadnice/sadnice-kalistemona-2.webp']::text[], 'in_stock'),
  ('Sadnice Tekome', 'sadnice-tekome', '## Sadnice Tekome (Campsis radicans) – Bujna puzavica vatrenih trubačkih cvetova

Unesite tropsku energiju, raskošne boje i živost u vaše dvorište uz Tekomu (Campsis radicans), u narodu poznatu i pod nazivom trubački cvet ili američki jasmin. Ova izuzetno bujna, drvenasta višegodišnja puzavica poznata je po svojim fascinantnim cvetovima u obliku trubica jarko narandžaste, crvene ili žute boje koji neumorno cvetaju tokom celog leta.

Zbog svog brznog rasta i snažnih vazdušnih korenova kojima se sama hvata za podlogu, tekoma je savršen izbor za prekrivanje ograda, zidova, pergola, balkona i starih pomoćnih objekata koje želite da pretvorite u cvetne oaze.

## Glavne karakteristike Sadnice Tekome:

• Botanički naziv: Campsis radicans
• Narodni naziv: Tekoma, trubački cvet, američki jasmin
• Tip biljke: Listopadna drvenasta puzavica (lijana)
• Visina/Dužina rasta: Od 5 do 10 metara (izuzetno brz rast)
• Boja cveta: Vatreno narandžasta, crvena ili žuta (u zavisnosti od varijeteta)
• Oblik cveta: Trubački, dužine 6–9 cm, skupljeni u bujne grozdove
• Vreme cvetanja: Od jula do kraja septembra (ili do prvih mrazeva)
• Zahtev za svetlošću: Puno sunce do blaga polusenka
• Otpornost na mraz: Izuzetno visoka (podnosi mrazeve i do -20°C)

## Zašto posaditi Sadnice Tekome:

• Neumorno letnje cvetanje: Dok mnoge biljke posustaju na letnjim vrućinama, tekoma tada doživljava svoj vrhunac. Njene cvetne trube neprekidno se otvaraju tokom najtoplijih meseci.
• Izuzetno brz rast i bujnost: Idealan je izbor ako želite da u kratkom roku napravite gustu zelenu zavesu, sakrijete neugledne zidove ili napravite prirodan hlad na pergoli.
• Privlači oprašivače: Nektar iz njenih cvetova omiljena je poslastica za pčele, leptire i druge korisne oprašivače, čime unosi život u svaku baštu.
• Izuzetno otporna i skromna: Kada se jednom ukoreni, praktično je neumoljiva – odlično podnosi sušu, gradsko zagađenje, siromašna zemljišta i jake zimske mrazeve.

## Vodič za sadnju i negu Sadnice Tekome (Saveti za kupce)

## 1. Izbor mesta i oslonca

Tekoma obožava sunce! Za najbujnije cvetanje posadite je na osunčano mesto. Zahteva čvrstu potporu – stabilne ograde, pergole, rešetke ili zidove od cigle/kamena.

## 2. Zemljište i sadnja

Nije izbirljiva po pitanju zemljišta. Uspeva u gotovo svim tipovima tla (od peskovitih do glinovitih), pod uslovom da je teren dobro dreniran i da se voda ne zadržava u zoni korena.

## 3. Zalivanje i prihrana

• Zalivanje: Mlade sadnice zahtevaju redovno zalivanje u prvoj godini dok se ne ukorene. Odrasle biljke su izuzetno otporne na sušu i zalivaju se samo tokom dugotrajnih letnjih žega.
• Prihrana: Ne preterujte sa azotnim đubrivima jer će biljka razviti previše lišća na račun cvetova. U proleće je dovoljno dodati malo komposta ili đubriva sa većim sadržajem fosfora i kalijuma.

## 4. Orezivanje (Ključ za bogato cvetanje!)

Pošto tekoma cveta na novim, ovogodišnjim izdancima, orezivanje je veoma jednostavno i poželjno:

• U rano proleće (februar/mart), pre kretanja vegetacije, slobodno orežite bočne grane na 2–3 pupoljka od glavnog stabla.
• Jaka prolećna rezidba podstiče izbijanje novih, snažnih izbojaka koji će nositi obilje novih cvetnih pupoljaka.

## Informacije o sadnicama i isporuci:

U ponudi imamo zdrave, kontejnerske sadnice tekome prve klase sa razvijenim korenovim sistemom. Gajenje u saksijama omogućava sadnju tokom cele godine (od proleća do kasne jeseni).

• Klasa: I klasa (kontejnerska sadnica)
• Pakovanje: Sadnica u saksiji
• Dostava: Sadnice se bezbedno pakuju i štite tokom transporta kako bi na vašu adresu stigle sveže, neoštećene i spremne za sadnju.

## Često postavljana pitanja (FAQ):

• Kada tekoma počinje da rađa cvetove?

Kalemljene i kontejnerske sadnice obično počinju sa cvetanjem već u 1. ili 2. godini nakon sadnje.

• Da li tekoma može oštetiti zid?

Tekoma se pripija uz podlogu vazdušnim korenčićima. Preporučuje se sadnja uz čvrste zidove, ogrde ili namenske drvene/metalne rešetke.

• Zašto moja tekoma slabo cveta?

Najčešći razlozi su nedostatak direktnog sunca, prekomerno đubrenje azotom ili izostanak prolećnog orezivanja.

• Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

Dostava se vrši kurirskim službama a plaćanje je pouzećem.

• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'bastensko-cvece', 600::numeric, null::numeric, false, '/sadnice/sadnice-tekome.webp', null, '{}'::text[], 'out_of_stock'),
  ('Zlatni Kivi(Kiwi Gold)', 'zlatni-kivikiwi-gold', '## Zlatni Kivi(Kiwi Gold) (Actinidia chinensis) – Egzotično voće premium ukusa

Unesite dašak tropske egzotike u svoj vrt uz Zlatni kivi! Za razliku od klasičnog zelenog kivija na koji smo navikli, zlatni kivi osvaja na prvi zalogaj svojom glatkom kožicom bez dlačica i predivnim, sočnim mesom zlatno-žute boje.

Njegov ukus je znatno slađi, manje kiseo i podseća na mešavinu manga, dinje i jagode. Pored fantastičnog ukusa, zlatni kivi važi za pravu vitaminiziranu bombu – sadrži dvostruko više vitamina C od pomorandže i izuzetno je bogat antioksidansima.

## Key Features / Glavne karakteristike:

• Botanički naziv: Actinidia chinensis
• Tip biljke: Višegodišnja drvenasta puzavica (lijana)
• Vreme zrenja: Kasna jesen (oktobar – novembar)
• Boja i izgled ploda: Zlatno-žuto meso, glatka braonkasta kožica bez oštrih dlačica
• Ukus: Izuzetno sladak, tropski, osvežavajući i bez izražene kiseline
• Visina/Dužina rasta: Od 3 do 5 metara (zahteva oslonac/špalir)
• Tip oplodnje: Dvodoma biljka (potrebne su muška i ženska sadnica za zametanje plodova)*
• Otpornost na mraz: Visoka (odrasle biljke podnose i do -15°C do -18°C)

## Zašto posaditi Zlatni kivi?

• Vrhunski, sladak ukus: Omiljen među decom i odraslima jer nema oporost i kiselost zelenog kivija. Plod se može jesti direktno kašičicom ili čak sa kožicom jer nema oštre dlačice.
• Kralj vitamina C: Samo jedan plod zlatnog kivija zadovoljava celokupne dnevne potrebe odraslog čoveka za vitaminom C.
• Izuzetna dekorativnost: Kao bujna puzavica, zlatni kivi sa svojim krupnim, tamnozelenim listovima i mirisnim belo-žutim cvetovima u proleće stvara prelepu prirodnu hladovinu na pergolama i terasama.
• Uspeva u našim uslovima: Uz pravilnu sadnju i zaštitu od jakih mrazeva u prvoj godini, zlatni kivi odlično napreduje u našoj klimi.

## Vodič za sadnju i negu (Saveti za kupce)

## 1. Izbor mesta i oslonca

Zlatni kivi je puzavica i neophodna mu je čvrsta potpora – konstrukcija za špalir, pergola, brajda ili ograda. Voli sunčane do polusenovite položaje, zaštićene od jakih i hladnih vetrova.

## 2. Sadnja i oprašivanje

• Oprašivanje: Zlatni kivi je dvodoma biljka. Za zametanje plodova neophodno je posaditi žensku sadnicu (koja rađa) i mušku sadnicu (koja služi kao oprašivač). Jedna muška biljka može oprašiti do 4–5 ženskih biljaka.
• Zemljište: Odgovara mu plodno, rastresito i humusno zemljište, blago kisele do neutralne reakcije. Najvažnije je da je tlo dobro drenirano.

## 3. Zalivanje i prihrana

Kivi ima plitak korenov sistem i krupno lišće preko koga isparava dosta vode. Tokom letnjih meseci i sušnih perioda zahteva redovno i obilno zalivanje. U proleće ga nagradite pregorelim stajnjakom ili đubrivom bogatim azotom i kalijumom.

## 4. Orezivanje i prezimljavanje

Orezivanje se vrši u rano proleće (pre kretanja sokova) ili u kasnu zimu, gde se uklanjaju stare grane i usmeravaju novi rodni izbojci. Mlade sadnice (u prvoj i drugoj godini) tokom zime preporučljivo je pri dnu zaštititi agro-tekstilom ili slamom.

Sorta Kivija Lushanxiang

Zlatni kivi je autohtona sorta iz Kine, ima žuto meso i ukusnija je od zelenog kivija. Nije je potrebno kalemiti kao zeleni kivi. Podnosi -20 stepeni celzijusa. Potrebno je imati i muške i ženske biljke da bi se plodovi zametnuli. Jedna muška biljka je dovoljna za 5 ženskih biljaka. Biljke se sade u rastresito i propustivo zemljište na razmak od 1 do 1.5 metara. Potrebno je biljku zalivati obilno tokom letljih meseci. Smanjiti zalivanje na jesen ili skroz prestati kako bi se biljka udrvenila. Biljka rađa obilno I može roditi I preko 25kg plodova po jednoj biljci. Razlika od zelenog kivija je što je meso žuto I plod slađji I ukusnji.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram', 'tropsko-i-egzoticno-voce', 1200::numeric, null::numeric, false, '/sadnice/zlatni-kivikiwi-gold.webp', null, '{}'::text[], 'in_stock'),
  ('Indijski Jorgovan Ljubicasti', 'indijski-jorgovan-ljubicasti', 'Indijski jorgovan ljubicasti (lat. Lagerstroemia indica) je ukrasna biljka poznata po svojoj raskošnoj i dugotrajnoj cvatnji.

## Indijski jorgovan – Ljubičasta sorta

Latinski naziv: Lagerstroemia indica

Porodica: Lythraceae (vrbovke)

Poreklo: Kina, Indija, Koreja

Indijski jorgovan (Lagerstroemia indica) je izuzetno dekorativna ukrasna biljka koja svojim raskošnim cvetovima i atraktivnim listovima unosi dašak egzotike u svako dvorište ili vrt.

Poznat i kao letnji jorgovan, ova biljka cveta tokom najtoplijeg dela godine, od juna pa sve do kasne jeseni, pružajući obilje boje i lepote kada većina drugih biljaka prestaje da cveta.

Sadnica indijskog jorgovana brzo se razvija u prelepi žbun ili malo drvo visine od 2 do 5 metara, u zavisnosti od sorte i uslova uzgoja.

Cvetovi se javljaju u grozdovima i mogu biti ružičasti, ljubičasti, crveni ili beli, u zavisnosti od vrste.

Pored raskošnog cveta, ova biljka ima i dekorativnu koru koja se ljušti u tankim slojevima, otkrivajući glatku površinu raznih nijansi – što joj daje atraktivan izgled i tokom zime.

Indijski jorgovan voli sunčane položaje i dobro drenirano zemljište.

Otporan je na sušu i visoke temperature, što ga čini idealnim izborom za mediteranske i kontinentalne krajeve.

Biljka se lako održava – potrebno je samo povremeno orezivanje u rano proleće kako bi se podstaklo bogatije cvetanje i lep oblik krošnje.

ndijski jorgovan raste kao grm ili malo drvo, u proseku od 2 do 5 metara visine, sa lepom zaobljenom krošnjom.

Idealan je kao soliter u vrtu, ali i kao ukrasna živica, drvo za uređenje parkova, dvorišta i javnih površina, kao i za sadnju u saksijama na terasama i balkonima.

Zahvaljujući svom elegantnom izgledu i dugom periodu cvetanja, indijski jorgovan se često koristi kao soliter u vrtu, drvo za ulice i parkove, ili u kombinaciji sa drugim ukrasnim biljkama u pejzažnom uređenju.

Osnovne karakteristike:

• Latinski naziv: Lagerstroemia indica
• Visina: 2–5 m
• Period cvetanja: jun–oktobar
• Boja cveta: ružičasta, ljubičasta, crvena ili bela
• Položaj: sunčano mesto
• Otpornost: dobra otpornost na sušu i toplotu

Unesite dašak egzotike u svoje dvorište uz prelepi indijski jorgovan – biljku koja oduševljava raskošnim cvetovima i jednostavnim održavanjem tokom cele godine.

Opis biljke:

• Visina i oblik:Grm ili manje stablo, visine od 2 do 5 metara, često sa više stabala iz korena. Krošnja je zaobljena i gusta.
• Kora:Glatka, siva ili svetlosmeđa, često se ljušti u tankim slojevima, što joj daje dekorativan izgled.
• Listovi:Zeleni, jajasti, naspramno raspoređeni, dugi oko 5–8 cm. U jesen dobijaju narandžaste do crvene nijanse.
• Cvetovi:Ljubičaste boje, skupljeni u velike grozdaste cvasti (do 20–30 cm duge), naborani poput krep-papira. Cveta obilno od jula do septembra, ponekad i duže.
• Plod:Suva, drvenasta kapsula koja se otvara i otpušta seme.

## Uslovi gajenja:

• Položaj: Sunčano i toplo mesto – više sunca znači bogatije cvetanje.
• Zemljište: Dobro drenirano, neutralno do blago kiselo. Ne podnosi previše vlage.
• Otpornost: Umerenootporna na mraz – mlađe biljke zaštititi tokom jakih zima (u zonama gde temperatura ide ispod -10 °C).

## Upotreba:

• Ukrasni grm u vrtovima, drvoredima, živim ogradama.
• Pogodna i za sadnju u velikim saksijama ili kao bonsai.
• Često se koristi u mediteranskim i suptropskim krajevima.
• Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

Dostava se vrši kurirskim službama a plaćanje je pouzećem.

• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Pogledajte celi asortiman sadnica Tropskog Voća.', 'ukrasno-drvece', 1500::numeric, null::numeric, false, '/sadnice/indijski-jorgovan-ljubicasti.webp', null, '{}'::text[], 'in_stock'),
  ('Indijski Jorgovan Rozi', 'indijski-jorgovan-rozi', '## Indijski jorgovan – Rozi

Latinski naziv: Lagerstroemia indica

Porodica: Lythraceae (vrbovke)

Poreklo: Kina, Indija, Koreja

Indijski jorgovan (Lagerstroemia indica) je izuzetno dekorativna ukrasna biljka koja svojim raskošnim cvetovima i atraktivnim listovima unosi dašak egzotike u svako dvorište ili vrt.

Poznat i kao letnji jorgovan, ova biljka cveta tokom najtoplijeg dela godine, od juna pa sve do kasne jeseni, pružajući obilje boje i lepote kada većina drugih biljaka prestaje da cveta.

Sadnica indijskog jorgovana brzo se razvija u prelepi žbun ili malo drvo visine od 2 do 5 metara, u zavisnosti od sorte i uslova uzgoja.

Cvetovi se javljaju u grozdovima i mogu biti ružičasti, ljubičasti, crveni ili beli, u zavisnosti od vrste.

Pored raskošnog cveta, ova biljka ima i dekorativnu koru koja se ljušti u tankim slojevima, otkrivajući glatku površinu raznih nijansi – što joj daje atraktivan izgled i tokom zime.

Indijski jorgovan voli sunčane položaje i dobro drenirano zemljište.

Otporan je na sušu i visoke temperature, što ga čini idealnim izborom za mediteranske i kontinentalne krajeve.

Biljka se lako održava – potrebno je samo povremeno orezivanje u rano proleće kako bi se podstaklo bogatije cvetanje i lep oblik krošnje.

ndijski jorgovan raste kao grm ili malo drvo, u proseku od 2 do 5 metara visine, sa lepom zaobljenom krošnjom.

Idealan je kao soliter u vrtu, ali i kao ukrasna živica, drvo za uređenje parkova, dvorišta i javnih površina, kao i za sadnju u saksijama na terasama i balkonima.

Zahvaljujući svom elegantnom izgledu i dugom periodu cvetanja, indijski jorgovan se često koristi kao soliter u vrtu, drvo za ulice i parkove, ili u kombinaciji sa drugim ukrasnim biljkama u pejzažnom uređenju.

Osnovne karakteristike:

• Latinski naziv: Lagerstroemia indica
• Visina: 2–5 m
• Period cvetanja: jun–oktobar
• Boja cveta: ružičasta, ljubičasta, crvena ili bela
• Položaj: sunčano mesto
• Otpornost: dobra otpornost na sušu i toplotu

Unesite dašak egzotike u svoje dvorište uz prelepi indijski jorgovan – biljku koja oduševljava raskošnim cvetovima i jednostavnim održavanjem tokom cele godine.

Opis biljke:

• Visina i oblik:Grm ili manje stablo, visine od 2 do 5 metara, često sa više stabala iz korena. Krošnja je zaobljena i gusta.
• Kora:Glatka, siva ili svetlosmeđa, često se ljušti u tankim slojevima, što joj daje dekorativan izgled.
• Listovi:Zeleni, jajasti, naspramno raspoređeni, dugi oko 5–8 cm. U jesen dobijaju narandžaste do crvene nijanse.
• Cvetovi:Ljubičaste boje, skupljeni u velike grozdaste cvasti (do 20–30 cm duge), naborani poput krep-papira. Cveta obilno od jula do septembra, ponekad i duže.
• Plod:Suva, drvenasta kapsula koja se otvara i otpušta seme.

## Uslovi gajenja:

• Položaj: Sunčano i toplo mesto – više sunca znači bogatije cvetanje.
• Zemljište: Dobro drenirano, neutralno do blago kiselo. Ne podnosi previše vlage.
• Otpornost: Umerenootporna na mraz – mlađe biljke zaštititi tokom jakih zima (u zonama gde temperatura ide ispod -10 °C).

## Upotreba:

• Ukrasni grm u vrtovima, drvoredima, živim ogradama.
• Pogodna i za sadnju u velikim saksijama ili kao bonsai.
• Često se koristi u mediteranskim i suptropskim krajevima.
• Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

Dostava se vrši kurirskim službama a plaćanje je pouzećem.

• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Pogledajte celi asortiman sadnica Tropskog Voća.', 'ukrasno-drvece', 1500::numeric, null::numeric, false, '/sadnice/indijski-jorgovan-rozi.webp', null, '{}'::text[], 'in_stock'),
  ('Indijski Jorgovan Beli', 'indijski-jorgovan-beli', '## Sadnice Indijski Jorgovan Beli (Lagerstroemia indica „White“) – Elegancija i snežno-beli cvetni spektakl

Unesite prefinjenu eleganciju i mediteranski šarm u svoj eksterijer uz Beli Indijski Jorgovan (Lagerstroemia indica). Poznat i kao „kralj letnjeg cvetanja“, ovaj izuzetno dekorativni ukrasni žbun ili manje drvo prepoznatljiv je po svojim raskošnim, bujnim cvetnim skupinama čisto bele boje koje podsećaju na finu, izgužvanu svilu ili čipku.

Za razliku od klasičnog prolećnog jorgovana, indijski jorgovan doživljava svoj vrhunac onda kada većina biljaka posustaje – tokom najtoplijih letnjih meseci, unoseći osveženje i unikatnu estetiku u svaku baštu, dvorište ili terasu.

## Glavne karakteristike za Indijski Jorgovan Beli:

• Botanički naziv: Lagerstroemia indica „White“
• Narodni naziv: Beli indijski jorgovan, lagestrmija
• Tip biljke: Listopadni ukrasni žbun ili manje drvo
• Visina rasta: 2 – 4 metra (može se formirati kao žbun ili elegantno stabalce)
• Boja cveta: Čisto bela
• Vreme cvetanja: Od jula do oktobra (izuzetno dug period cvetanja)
• Kora i stablo: Glatka, ukrasna kora u nijansama krem i cimet-smeđe boje koja se ljušti u trake
• Jesenja boja lista: Listovi u jesen menjaju boju u atraktivne narandžaste i crvenkaste tonove
• Zahtev za svetlošću: Puno sunce (neophodno za obilno cvetanje)
• Otpornost na mraz: Visoka (odrasle biljke podnose mrazeve do -15°C do -18°C)

## Zašto izabrati Indijski Jorgovan Beli?

• Dugotrajno letnje cvetanje: Njegove snežno-bele cvetne metlice traju i do 90 dana, pružajući neprekidnu lepotu tokom celog leta i rane jeseni.
• Četiri sezone lepote:

Proleće: Sveže, sjajno zeleno lišće.

• Leto: Bogat i raskošan beli cvet.
• Jesen: Vatrena, narandžasto-crvena boja lišća.
• Zima: Glatko, skulpturalno stablo sa unikatnom šarom na kori.
• Izuzetna svestranost u sadnji: Može se gajiti kao samostalni detalj na travnjaku (soliter), u grupi kao cvetna živa ograda, ili u velikim saksijama i žardinjerama na terasi.
• Otpornost na gradske uslove: Odlično podnosi sušu, letnje vrućine i gradsko zagađenje.

## Vodič za sadnju i negu Indijski Jorgovan Beli (Saveti za kupce)

## 1. Izbor mesta i svetlosti

Indijski jorgovan obožava toplinu i sunce! Da bi dao svoj maksimum u cvetanju, posadite ga na najosunčanijem mestu u bašti (najmanje 6 sati direktnog sunca dnevno). U hladovini će slabije cvetati i biće podložniji bolestima.

## 2. Sadnja i zemljište Indijski Jorgovan Beli

• Zemljište: Traži dobro drenirano, humusno i umereno plodno zemljište. Ne voli teška tla u kojima se zadržava voda.
• Gajenje u saksiji: Ako ga gajite u saksiji na terasi, obezbedite dobru drenažu na dnu i koristite kvalitetan supstrat.

## 3. Zalivanje i prihrana Indijski Jorgovan Beli

• Zalivanje: Mlade sadnice zalivajte redovno tokom prve dve godine dok se koren ne razvije. Kasnije, biljka postaje veoma otporna na sušu i zaliva se samo tokom dugotrajnih tropskih vrućina.
• Prihrana: U proleće, na početku vegetacije, prihranite ga sporootpustajućim đubrivom za cvetnice.

## 4. Orezivanje i prezimljavanje Indijski Jorgovan Beli

• Orezivanje (U rano proleće): Indijski jorgovan cveta na novim, ovogodišnjim granama. U rano proleće (februar/mart) skratite prošlogodišnje grane i uklonite tanke, slabe izbojke. Jaka prolećna rezidba podstiče rast snažnih grana koje nosiće krupne cvetne metlice.
• Prezimljavanje: Mlade sadnice u prvoj ili drugoj godini nakon sadnje preporučljivo je pri dnu zaštititi malčem, slamom ili agrotekstilom tokom najhladnijih zimskih dana.

## Informacije o sadnicama i isporuci:

U ponudi imamo zdrave, kontejnerske sadnice belog indijskog jorgovana sa razvijenim korenovim sistemom. Zahvaljujući gajenju u saksijama, sadnja je moguća tokom cele godine.

• Klasa: I klasa (kontejnerska sadnica)
• Pakovanje: Sadnica u saksiji
• Dostava: Sadnice se pažljivo i bezbedno pakuju radi očuvanja svežine i šalju brzom poštom na vašu adresu.

## Često postavljana pitanja

• Zašto moj Indijski Jorgovan Beli ne cveta?

Najčešći razlozi su sadnja u hladovini, pretjerano zalivanje ili izostanak prolećnog orezivanja.

• Kada Indijski Jorgovan Beli počinje da listi u proleće?

Indijski jorgovan je biljka koja u proleće nešto kasnije kreće sa vegetacijom (kraj aprila ili maj), pa nemojte brinuti ako deluje uspavano dok su ostale biljke već ozelenele.

• Da li može da se gaji u saksiji?

Da, beli indijski jorgovan fantastično uspeva u većim saksijama na osunčanim terasama i balkonima uz redovnije zalivanje i orezivanje.

• Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

Dostava se vrši kurirskim službama a plaćanje je pouzećem.

• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'ukrasno-drvece', 1500::numeric, null::numeric, false, '/sadnice/indijski-jorgovan-beli.webp', null, '{}'::text[], 'in_stock'),
  ('Vinova Loza Mišel Palieri', 'vinova-loza-misel-palieri', '## Vinova Loza Mišel Palieri: Crni Dragulj Među Stonim Sortama

Ako tražite sortu grožđa koja spaja impozantan izgled, vrhunski kvalitet i stabilan rod, Mišel Palijeri (Michele Palieri) je neprikosnoveni vladar vinograda.

Stvorena u sunčanoj Italiji (ukrštanjem sorti Alphonse Lavallée i Red Malaga), ova plemenita stona sorta donosi mediteranski raskoš direktno na vašu trpezu, ostavljajući bez daha već na prvi pogled.

## Izgled koji Oduzima Dah

Ono što Mišel Palijeri izdvaja od drugih jeste njena neverovatna vizuelna privlačnost. Grozdovi su krupni, rastresiti ili srednje zbijeni, u obliku piramide, i neretko dostižu težinu od 700 do čak 1000 grama.

Same bobice su pravo remek-delo prirode:

• Oblik: Krupne, ovalne i savršeno uniformne.
• Boja: Intenzivna, duboka crno-ljubičasta nijansa koja na suncu dobija somotni sjaj zahvaljujući bogatom pepeljku (pruinu) koji je štiti.
• Tekstura: Meso je Izuzetno čvrsto, hrskavo (hrskavost je njen zaštitni znak) i mesnato.

## Profil Ukusa: Harmonija Slast i Svežine

Mišel Palijeri nije samo ukras u vinogradu – njen ukus je priča za sebe. Odlikuje je neutralan, ali izuzetno harmoničan i osvežavajući ukus.

Nivo šećera je odlično izbalansiran sa blagim kiselinama, pružajući čisto uživanje bez osećaja težine. Kožica je čvrsta, ali se lako žvaće, dok semenke ne dominiraju, što je čini omiljenom poslasticom za sve generacije, a naročito za decu.

## Agronomske Karakteristike i Uzgoj Vinova Loza Mišel Palieri

Ova sorta je stvorena za vinogradare koji cene pouzdanost i visok komercijalni potencijal.

• Vreme zrenja: Spada u grupu ranih do srednje ranih sorti. Na našim prostorima sazreva krajem avgusta i početkom septembra, popunjavajući savršen prozor na tržištu.
• Prinos i bujnost: Čokot je izuzetno bujan i vitalan. Odlikuje se redovnom i obilnom rodnošću.
• Otpornost i transport: Zbog svoje čvrste strukture i žilave kožice, Vinova Loza Mišel Palieri je šampion u transportu.
• Bobice se ne krune, ne pucaju lako nakon kiše i imaju fantastičnu sposobnost čuvanja na čokotu (može dugo da stoji neubrano bez gubljenja kvaliteta) kao i u hladnjačama.

## Zašto odabrati Vinova Loza Mišel Palieri?

Bilo da ste profesionalni vinogradar koji traži sortu visoke tržišne vrednosti koja lako pronalazi put do kupaca, ili hobista koji želi da u svom dvorištu ima pergolu sa koje se spuštaju najlepši crni grozdovi u kraju – Vinova Loza Mišel Palieri je nepogrešiv izbor.

To je grožđe koje pleni izgledom, osvaja hrskavošću i garantuje bogatu berbu svake godine.

Stona sorta vinove loze Mišel poreklom je iz centralne Italije, grada Velletri. Grozd je veliki, cilindričan piramidalan, dosta rastresit, srednje težine 700 gr, zrno dosta veliko, ovalno ili pljosnato, crno–ljubičaste boje.

Meso je sočno, ukus je sladak i neutralan.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'stone-sorte-vinove-loze', 200::numeric, 150::numeric, false, '/sadnice/vinova-loza-misel-palieri.webp', '/sadnice/vinova-loza-misel-palieri-2.webp', array['/sadnice/vinova-loza-misel-palieri-2.webp']::text[], 'in_stock'),
  ('Vinova loza Moldava', 'vinova-loza-moldava', 'Sadnice Vinova Loza Moldava – Otporna, Izdašna i Izuzetno Ukusna Sorta!

Tražite zahvalnu stoniju sortu koja daje krupne, sočne grozdove bez preteranog truda i stalnog prskanja? Moldava je neprikosnoveni kralj otpornosti i prinosa u svakom vinogradu i dvorištu!

Glavne karakteristike sorte Sadnice Vinova Loza Moldava:

• Izgled i ukus: Grozdovi su krupni (300–500 g), rastresiti i atraktivnog izgleda. Bobice su ovalne, tamnoljubičaste do gotovo crne, sa čvrstom pokožicom i hrustkavim, slatkim mesom osvežavajućeg ukusa.
• Visoka otpornost: Izuzetno je otporna na gljivične bolesti (plamenjaču i pepelnicu) i sivu plesan. Zahteva minimalnu hemijsku zaštitu, što je čini idealnom za organski ili hobi uzgoj.
• Vreme zrenja: Kasna sorta (sazreva krajem septembra i početkom oktobra).
• Odlična skladišnost: Bobice se čvrsto drže za peteljku, pa grožđe može dugo da stoji na čokotu, a u hladnjači ili podrumu sveže traje i po nekoliko meseci!
• Bujnost i prinos: Čokot je izuzetno bujan, redovno i obilno rađa. Odlično uspeva kao špalir, ali i kao čardaklija (brajda) za pravljenje prirodne hladovine u dvorištu.

Sadnice Vinova Loza Moldava ili Moldova je vrlo uspešna moldavska selekcija. Ovo je vrlo bujna sorta velike i redovne rodnosti.

Otporna je na najvažnije gljivične bolesti. Ima krupne grozdove i krupne, izdužene, tamno-plave bobice, debelu pokožicu bogatu antocijanima i neutralan ukus. Grožđe se dobro transportuje i dugo čuva. Veoma je pogodna za razvijenije uzgojne oblike tipa pergola ili čardaklija. Može da se gaji bez hemijske zaštite protiv peronospore, oidiuma i sive plesni grožđa, ili s nekoliko tretiranja u vlažnim godinama.

Niste sigurni da je ova sorta Sadnice Vinova Loza Moldava pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'stone-sorte-vinove-loze', 200::numeric, null::numeric, false, '/sadnice/vinova-loza-moldava.webp', '/sadnice/vinova-loza-moldava-2.webp', array['/sadnice/vinova-loza-moldava-2.webp']::text[], 'in_stock'),
  ('Vinova Loza Lasta', 'vinova-loza-lasta', 'Vinova Loza Lasta – Domaća Otporna Sorta Vrhunskog Kvaliteta!

Ako želite vrhunsko stono grožđe bez stalnog prskanja i straha od bolesti, Lasta je neprikosnoven izbor. Stvorena na Institutu u Sremskim Karlovcima, ova sorta predstavlja savršen spoj visoke otpornosti i izuzetnog kvaliteta plodova.

Glavne karakteristike sorte:

• Izgled i ukus: Grozdovi su srednje krupni do krupni (250–400 g), rastresiti i veoma atraktivni. Bobice su krupne, ovalne, prelepe žuto-zelene boje. Meso je čvrsto, hrustkavo, sa finom blagom muškatnom aromom koja osvaja na prvi zalogaj.
• Visoka otpornost: Izuzetna otpornost na plamenjaču i pepelnicu. Zahteva minimalnu hemijsku zaštitu (svega 1–2 tretmana godišnje), što je čini idealnom za organski uzgoj i dvorišne čardaklije (brajde).
• Vreme zrenja: Srednje rana sorta (sazreva krajem avgusta i početkom septembra).
• Odlične osobine: Grožđe(Vinova Loza Lasta) može dugo da stoji na čokotu bez gubitka kvaliteta i pucanja bobica. Vrlo dobro podnosi transport i skladištenje.
• Bujnost i prinos: Čokot je bujan, a prinos redovan i obilan.

Vinova Loza Lasta – prva jugoslovenska stona sorta otporna na plamenjaču. Stvorena je u Sremskim Karlovcima, a priznata 1991. godine. Sazreva približno u isto vreme kad i Muskat Hamburg (II epoha). Dobre je rodnosti, otporna na peronosporu i sivu trulež grožđa, ali osetljiva na oidium. Grozd je srednje krupan, lepe strukture, rastresit, bobice su krupne, ujednačene po veličini, izdužene, belo-žute boje, hrskave konzistencije. Ukus je prijatan, blago muskatan. Zrelo grožđe može da se čuva na čokotu do prvih mrazeva pri čemu zadržava svežinu, a lep je ukras na pergoli ili čardakliji.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'stone-sorte-vinove-loze', 200::numeric, null::numeric, false, '/sadnice/vinova-loza-lasta.webp', null, '{}'::text[], 'in_stock'),
  ('Vinova Loza Viktorija', 'vinova-loza-viktorija', 'Sadnice Vinova Loza Viktorija – Najtraženija Ranozrela Stona Sorta!

Ako tražite sortu koja donosi prve ozbiljne prihode ili rani užitak u dvorištu, Vinova Loza Viktorija je apsolutni šampion tržišta. Zbog svog prelepog izgleda i ranog dospevanja, ovo je jedna od najpopularnijih i najprodavanijih stonih sorti na našim prostorima.

Glavne karakteristike sorte Vinova Loza Viktorija:

• Izgled i ukus: Grozdovi su izuzetno krupni (često od 500 g do preko 800 g), rastresiti i impresivnog izgleda. Bobice su veoma krupne, ovalne, prelepe žuto-ćilibarne boje. Meso je čvrsto, hrustkavo, osvežavajućeg i prijatnog slatkog ukusa.
• Vreme zrenja: Veoma rana sorta (sazreva već sredinom do kraja avgusta), što joj daje ogromnu prednost i visoku cenu na tržištu.
• Prinos i bujnost: Izuzetno rodna sorta koja redovno i obilno rađa. Čokot je umerene do jake bujnosti, odličan i za uzgoj na špaliru ili uz pergole.
• Transport i skladištenje: Bobice su čvrsto vezane za peteljku, pa grožđe odlično podnosi transport, manipulaciju i duže stajanje na gajbi bez gubitka svežine.

Zašto kupiti naše sadnice?

• Zdrave, sertifikovane i prvoklasne sadnice sa snažnim korenom.
• Visok procenat primanja pri sadnji.
• Stručna podrška i saveti oko sadnje, prihrane i rezidbe.

## Vinova Loza Viktorija

je nastala u Rumuniji ukrštanjem sorata Cardinal i Afus Ali. Grozd je veliki piramidalan srednje zbijen, sa srednjom težinom oko 600-700 gr., zrno je rupno, cilindrično eliptično, boje zelenožute, ukus neutralan. Pokožica je srednje debljine, meso hruskavo sa dve semenke, skladnog i ugodnog ukusa. Victoria je vrlo rodna stona sorta grožđa odlično podnosi transport i manipulaciju, stoga je dobra za sve načine proizvodnje.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'stone-sorte-vinove-loze', 200::numeric, null::numeric, false, '/sadnice/vinova-loza-viktorija.webp', null, '{}'::text[], 'in_stock'),
  ('Vinova Loza Muskat Italija', 'vinova-loza-muskat-italija', 'Vinova Loza Muskat Italija – Vrhunski Kvalitet, Krupni Zlatni Grozdovi i Otmena Aroma

Vinova Loza Muskat Italija je jedna od najcenjenijih i najtraženijih belih stonih sorti grožđa na svetu. Prepoznatljiva je po izuzetno krupnim, rastresitim grozdovima i zlatno-žutim bobicama koje krasi čvrsto, hrskavo meso i blaga, sofisticirana muskatna aroma.

Ova sorta je sinonim za stono grožđe vrhunske klase – idealna je za svežu potrošnju na porodičnoj trpezi, ali i za komercijalni uzgoj, jer zbog svog izvanrednog izgleda i trajnosti uvek brzo pronalazi put do kupaca na tržištu.

Zašto Odabrati Sadnice Muskat Italije?

• Izuzetan Izgled i Krupnoća: Formira izuzetno krupne grozdove (često teške od 500 g do čak 1 kg) sa velikim, jajastim bobicama atraktivne zlatne boje.
• Hrskavo Meso i Fina Aroma: Bobice imaju čvrstu kožicu, hrskavu teksturu i blag, osvežavajući ukus sa prepoznatljivim muskatnim mirisom.
• Odlična Transportabilnost: Grožđe se odlično drži na čokotu, dobro podnosi transport i dugo zadržava svežinu nakon berbe.
• Visok Prinos: Uz adekvatnu agrotehniku i rezidbu, daje stabilne, obilne i visokočudne prinose svake godine.
• Omiljena na Tržištu: Jedna od najprodavanijih stonih sorti belog grožđa u našim krajevima.

Karakteristike Sorte i Uzgoja

• Vreme Zrevanja: Kraj septembra / početak oktobra (kasna sorta, IV epoha)
• Težina Grozda: 500 g – 800 g (pojedini grozdovi i preko 1 kg)
• Boja Bobice: Zlatno-žuta do ćilibarna
• Rezidba: Zahteva dugačku rezidbu (ostavljanje dužih lukova) radi maksimalne rodnosti
• Otpornost: Osetljiva na jače zimske mrazeve; zahteva redovnu i blagovremenu zaštitu od plamenjače i pepelnice

Prolećna Sadnja i Saveti Rasadnika

Prolećni period pruža odlične uslove za sadnju ukorenjenih kalemova Muskat Italije, dajući sadnici priliku da se u toploti prolećnog zemljišta brzo ukoreni i snažno razvije u prvoj godini.

• Sunčani i Topli Tereni: S obzirom na to da je ovo kasna sorta kojoj je potrebno dosta sunca za sazrevanje i nakupljanje šećera, birajte osunčana, južna ili jugoistočna mesta zaklonjena od jakih vetrova.
• Priprema i Sadnja: Iskopajte dovoljno duboke sadne rupe, obezbedite dobro drenažno zemljište i pre sadnje osvežite korenov sistem skraćivanjem vrhova žila.
• Umereno Zalivanje: Tokom prve sezone nakon sadnje, redovno zalivanje u sušnim periodima omogućiće sadnici neometan rast i formiranje jakog čokota.

MUSKAT ITALIJA – grozd je vrlo krupan od 350 do 550 grama, vrlo izdužen. Zrna su mu veoma krupna jajastog oblika,kožica je debela, zelenožute do zlatnožute boje zavisno od zrelosti. Meso je čvrsto, ugodno blagog ukusa. Vodeća je sorta u svetu medju stonim sortama. Vrlo je postojana i dobro podnosi transport.', 'stone-sorte-vinove-loze', 200::numeric, null::numeric, false, '/sadnice/vinova-loza-muskat-italija.webp', null, '{}'::text[], 'in_stock'),
  ('Vinova Loza Muskat Hamburg', 'vinova-loza-muskat-hamburg', '## Vinova Loza Muskat Hamburg – Kralj Svežeg Ukusa i Vrhunskog Vina za Vaš Vinograd

Muskat Hamburg je jedna od najcenjenijih i najpopularnijih stonih sorti grožđa na našim prostorima. Prepoznatljiva po božanstvenoj aromi finog muskata i izuzetno krupnim, tamnim zrnima, ova sorta predstavlja savršen spoj za jelo u svežem stanju, ali i za proizvodnju vrhunskih, aromatičnih vina i rakija.

Ako tražite sortu koja nudi stabilan prinos, premium kvalitet i prepoznatljiv ukus koji kupci na pijaci i kupci vina najviše traže, Muskat Hamburg je nesumnjivo izbor broj jedan.

Zašto Odabrati Sadnice Muskat Hamburga?

• Neodoljiv Ukus i Aroma: Sočno meso sa karakterističnim, blagim i osvežavajućim mirisom muskata koji osvaja na prvi zalogaj.
• Atraktivan Izgled Grozda: Grozdovi su rastresiti, krupni (prosečno 300–500 g), sa tamnoljubičastim do skoro crnim bobicama prekrivenim finim pepeljakom.
• Svestrana Upotreba: Pored toga što je kralj stonog grožđa na trpezi, idealan je za spravljanje stona i muskatna vina izuzetne bukea.
• Visoka Rodnost: Uz pravilnu rezidbu dostiže redovne i obilne prinose svake godine.
• Odlična Potražnja na Tržištu: Sorta koja se najlakše i najbrže prodaje, bilo kao sveže grožđe ili prerada.

Karakteristike Sorte i Uzgoja

• Vreme Zrevanja: Druga polovina septembra (III epoha)
• Težina Grozda: 300g – 500g
• Boja Bobice: Tamnoplava / Plavičasto-crna
• Rezidba: Zahteva mešovitu rezidbu (ostavljanje lukova i kondira) za maksimalan prinos
• Osetljivost: Srednje osetljiva na plamenjaču i pepelnicu, zahteva redovnu zaštitu

Prolećna Sadnja i Preporuke Rasadnika

Proleće je idealno vreme za sadnju ukorenjenih kalemova Muskat Hamburga. Topla zemlja i prolećne kiše omogućavaju sadnici brzo ukorenjavanje i snažan početni porast u prvoj godini.

• Izbor Terena: Najbolje rezultate daje na osunčanim, jugoistočnim ili južnim terenima sa dobrom provetrenošću.
• Zemljište: Pogoduju joj rastresita, umereno plodna i propusna zemljišta. Prekomerno đubrenje azotom treba izbegavati kako se ne bi smanjila otpornost na mraz.
• Priprema Sadnice: Pre sadnje skratiti korene na 8–10 cm i potopiti ih u smesu vode, zemlje i sveže goveđe baloge radi boljeg prijema.

MUSKAT HAMBURG – masa grozda dostiže 400 g. Bobice su krupne, jajolike, plavocrvene,posute obilnim pepeljkom. Kao i u drugim područjima i kod nas je omiljen zbog prijatnog ukusa i jakog muskatnog mirisa. Najbolje rezultate postižemo orezivanjem na kraće lukove.', 'stone-sorte-vinove-loze', 200::numeric, null::numeric, false, '/sadnice/vinova-loza-muskat-hamburg.webp', null, '{}'::text[], 'in_stock'),
  ('Vinova Loza Kardinal', 'vinova-loza-kardinal', 'Vinova Loza Kardinal je jedna od najpoznatijih i najtraženijih ranih stonih sorti grožđa na našim prostorima, prepoznatljiva po izuzetno krupnim zrnima i atraktivnom izgledu.

Glavne karakteristike sorte:

• Grozd i zrno: Grozdovi su veoma krupni, rastresiti, težine od 300 do 600 g (neretko i veći). Zrna su izuzetno krupna, okruglasta do blago ovalna, ljubičasto-crvene do tamno crvene boje. Meso je hrskavo, sočno i prijatne, blage arome sa finim ukusom muškata.
• Vreme zrenja: Rano do srednje rano — sazreva u drugoj polovini avgusta.
• Bujnost i rodnost: Čokot je veoma bujan i visoko rodan. Zahteva dobro osvetljena i topla mesta za ravnomerno zrenje i razvoj pune boje.
• Skladištenje i transport: Poseduje dobru otpornost na transport i rukovanje, što je čini izuzetno cenjenom robonom na pijacama i u marketima.

Preporuka za uzgoj:

Kardinal je osetljiviji na niske zimske temperature (mrazeve) i gljivične bolesti (posebno pepelnicu i plamenjaču), pa zahteva redovnu i blagovremenu zaštitu, kao i toplije mikro-lokacije. Zahteva umerenu rezidbu kako se čokot ne bi preopteretio rodom.

## 🍇 Kardinal – opis sorte vinove loze

## 📌 Opšte karakteristike:

• Poreklo: SAD (Kalifornija), nastala ukrštanjem sorti Flame Tokay × Ribier
• Vrsta: Stona sorta grožđa
• Upotreba: Za svežu potrošnju (vrlo atraktivno na pijaci), može i za izvoz

## 🍇 Grozđe i bobice:

• Grozd:

Srednje veliki do veliki

• Rahliji (proređen), stožastog oblika
• Težina: oko 300–500 g, može i više uz dobru negu
• Bobice:

Veoma krupne, okrugle do blago ovalne

• Boja: tamnocrvena do ljubičasto-crvena, sa voštanom prevlakom
• Kožica srednje debela, blago hrskava
• Meso: sočno, blago muskatnog ukusa
• Ima semenke (2–3 po bobici)

## 🌿 Osobine čokota:

• Snaga rasta: Snažan, bujan čokot
• Otpornost:

Osetljiv na plamenjaču i pepelnicu – zahteva redovno prskanje

• Osetljiv na pucanje bobica pri kišama u fazi zrenja
• Srednje osetljiv na sivi trulež
• Zrenje: Rano zrenje – u avgustu, čak i krajem jula u toplim krajevima
• Prinos: Visok – uz dobru rezidbu i negu

## ✅ Prednosti sorte Kardinal:

• Veoma atraktivne bobice – odlične za prodaju
• Rano dospeva – pogodno za tržište pre glavne sezone
• Ukusan i sočan plod, tražen od potrošača
• Dobra cena na tržištu', 'stone-sorte-vinove-loze', 200::numeric, null::numeric, false, '/sadnice/vinova-loza-kardinal.webp', null, '{}'::text[], 'in_stock'),
  ('Vinova Loza Afus-Ali', 'vinova-loza-afus-ali', '## Vinova Loza Afus-Ali(Afulis) je jedna od najcenjenijih i najpopularnijih stonih sorti grožđa, poznata po svojim izuzetno krupnim, dekorativnim grozdovima i vrhunskom kvalitetu svežih plodova.

Glavne karakteristike sorte:

• Grozd i zrno: Grozdovi su vrlo krupni, rastresiti i piramidalnog oblika (često teški od 400 do 800 g). Zrna su izdužena, velika, sa čvrstom zlatno-žutom pokožicom i hrskavim, sočnim mesom prijatnog, slatkog ukusa.
• Vreme zrenja: Kasna stona sorta — sazreva krajem septembra i tokom oktobra.
• Prinos i bujnost: Čokot je izuzetno bujan i visoko produktivan. Zahteva toplije položaje i osunčana mesta kako bi grozdovi dobili karakterističnu zlatnu boju i punu slatkoću.
• Skladištenje i transport: Zbog čvrste pokožice, izuzetno dobro podnosi transport i visoko je cenjena na tržištu. Plodovi se mogu dugo održati svežim nakon berbe.

## 📌 Opšti podaci

• Poreklo: Srednja Azija (verovatno Uzbekistan)
• Vrsta: Stona sorta (nije za proizvodnju vina)
• Upotreba: Za svežu potrošnju, dekoraciju i izvoz

## 🍇 Osobine grozda i bobica

• Grozd:

Veoma krupan, razgranat

• Težina može biti i preko 800 g – 1,5 kg
• Lako se transportuje, atraktivnog izgleda
• Bobice:

Krupne do vrlo krupne, ovalnog ili jajastog oblika

• Boja: svetložuta do zlatnožuta
• Kožica je čvrsta, ali tanka
• Meso je sočno, prijatnog, blago muskatnog ukusa
• Može sadržati 1–2 semenke, ali postoje i klonovi bez semena (Afus Ali bez semena)

## 🌿 Osobine čokota

• Snaga rasta: Snažna loza, bujna
• List: Veliki, dlanasto režnjevit
• Otpornost:

Dobro podnosi sušu

• Osetljiv na plamenjaču i pepelnicu – potrebna redovna zaštita
• Srednje otporan na sivi trulež
• Zrenje: Kasna sorta – sazreva u septembru (u zavisnosti od klime)
• Prinos: Obilan, ali zahteva pravilnu rezidbu i negu zbog bujnosti

## ✅ Prednosti

• Izuzetno atraktivni grozdovi – odlični za tržište
• Dobar ukus i prijatna aroma
• Dobra transportabilnost i dug vek trajanja nakon berbe
• Pogodna za suve i tople klime
• Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

Dostava se vrši kurirskim službama a plaćanje je pouzećem.

• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'stone-sorte-vinove-loze', 200::numeric, null::numeric, false, '/sadnice/vinova-loza-afus-ali.webp', null, '{}'::text[], 'in_stock'),
  ('Kane Crvene', 'kane-crvene', '## Kane Crvene (Canna indica) – egzotična cvetnica raskošnih vatrenocrvenih cvetova

Crvena kana (Canna indica) je izuzetno dekorativna, robusna višegodišnja biljka tropskog izgleda koja u svako dvorište, baštu ili na terasu unosi dozu egzotike. Prepoznatljiva je po krupnim, širokim listovima (koji mogu biti tamnozeleni ili bronzano-purpurni, zavisno od varijeteta) i raskošnim, vatrenocrvenim cvetovima skupljenim na vrhu snažnih uspravnih stabljika.

Za razliku od mnogih baštenskih biljaka koje cvetaju kratko, kana cveta neprekidno od sredine leta pa sve do prvih jesenjih mrazeva. Odlično izgleda zasađena u grupama na travnjaku, kao centralni ukras u cvetnim lejama, uz ograde, ali i u većim dekorativnim saksijama i žardinjerama.

## Zašto izabrati crvenu kanu?

• Dug period cvetanja: Neprekidno izbacuje nove vatrenocrvene cvetove od juna/jula do kasne jeseni.
• Egzotičan i raskošan izgled: Krupni tropski listovi i visoke cvetne stabljike odmah privlače pažnju u dvorištu.
• Odlično podnosi letnje vrućine: Idealna je za osunčane položaje i topla leta (uz redovno zalivanje).
• Lako razmnožavanje: Podzemni rizomi se tokom sezone brzo šire, pa svake sledeće godine dobijate sve više novih biljaka.

## Osnovne karakteristike biljke

• Vrsta biljke: Kana crvena (Canna indica)
• Visina biljke: 100 – 150 cm (u zavisnosti od uslova uzgoja i prihrane)
• Vreme cvetanja: Jun / jul – do prvih jesenjih mrazeva
• Boja cveta: Intenzivno vatrenocrvena
• Boja lista: Krupni, dekorativni listovi (tamnozeleni ili crvenkasto-purpurni)
• Preporučeni razmak sadnje: 40 – 60 cm između biljaka
• Položaj: Puno sunce ili blaga polusenka (zaštićeno od jakog vetra)
• Zemljište i zalivanje: Plodno, rastresito i humusno zemljište; zahteva redovno zalivanje tokom leta
• Otpornost na mraz: Ne podnosi mraz (rizomi se vade u jesen i čuvaju do proleća)

## Saveti za sadnju, negu i prezimljavanje

Kane se sade na otvorenom u proleće, nakon što prođe opasnost od kasnih prolećnih mrazeva (najčešće krajem aprila ili početkom maja), na dubinu od 10–15 cm. Za bujan rast i obilno cvetanje potrebno im je dosta sunca, redovno zalivanje tokom vrelih letnjih dana i povremena prihrana đubrivom za cvetnice. Redovnim uklanjanjem precvetalih cvetova podstiče se stvaranje novih pupoljaka.

Pošto kana ne podnosi zimske mrazeve, u kasnu jesen (kada prvi mraz ošteti lišće) nadzemni deo se skrati na 15–20 cm, a podzemni rizomi se izvade iz zemlje i čuvaju na suvom, hladnom mestu zaštićenom od smrzavanja (na 10–15 °C, u pesku, tresetu ili piljevini) sve do narednog proleća.', 'bastensko-cvece', 400::numeric, 300::numeric, false, '/sadnice/kane-crvene.webp', null, '{}'::text[], 'out_of_stock'),
  ('Pampas Sadnica Bela', 'pampas-sadnica-bela', 'Pampas sadnica bela je ukrasna biljka koja pripada rodu Cortaderia, najčešće vrsta Cortaderia selloana. Prepoznatljiva je po svojim visokim, gustim, paperjastim cvetnim klasovima koji mogu biti bele, krem ili srebrnaste boje.

## Osnovne karakteristike bele pampas trave:

• Latinski naziv: Cortaderia selloana ‘White Feather’ (ili slični kultivari bele boje)
• Izgled: Dugački, uspravni listovi koji formiraju veliku rozetu; cvetni klasovi dosežu visinu od 2–3 metra i imaju paperjasto-beli izgled.
• Boja klasova: Bela ili srebrnasto-bela.
• Cvetanje: Kraj leta do jeseni (avgust–oktobar).
• Poreklo: Južna Amerika (Argentina, Brazil, Urugvaj).
• Tlo i položaj: Voli sunčana mesta i dobro drenirano tlo.
• Održavanje: Minimalno – otporna na sušu, vetar i visoke temperature. Potrebno je orezivanje u proleće.

## Dekorativna upotreba:

• Idealna za stvaranje vizuelnog fokusa u vrtu.
• Koristi se kao prirodna ograda, zbog svoje visine i gustine.
• Suvi cvetni klasovi često se koriste u enterijerima, buketima i aranžmanima.', 'bastensko-cvece', 700::numeric, null::numeric, false, '/sadnice/pampas-sadnica-bela.webp', null, '{}'::text[], 'in_stock'),
  ('Vajgela', 'vajgela', 'Vajgela (Weigela florida) – Raskošni Cvetni Vatromet za Vašu Baštu

Vajgela je jedan od najlepših i najzahvalnijih cvetnih grmova, prepoznatljiv po masovnom i dugotrajnom cvetanju koje dvorište pretvara u pravu cvetnu oazu. U proleće se njene grane doslovno prekrivaju stotinama zvonastih cvetova u nijansama od nežnoružičaste do jarko crvene boje, stvarajući prizor koji oduzima dah i privlači pčele i leptire.

Ako želite ukrasni žbun koji ne zahteva komplikovanu negu, a svake godine nagrađuje bogatim cvetom (i ponovljenim cvetanjem u kasno leto), vajgela je nepogrešiv izbor za svaki vrt.

Zašto Odabrati Sadnice Vajgele?

• Obilno i Raskošno Cvetanje: Cveta izuzetno bujno u maju i junu, a uz blagu rezidbu često obraduje i drugim, lakšim cvetanjem krajem leta.
• Atraktivan Kolorit: Pored prelepih cvetova, mnoge varijetete krasi i izuzetno dekorativno lišće – od tamnozelenih do bordo i šarenih (variegiranih) nijansi.
• Izuzetna Otpornost na Mraz: Odlično podnosi niske zimske temperature i kontinentalnu klimu bez potrebe za posebnom zaštitom.
• Jednostavno Oblikovanje: Odlično podnosi orezivanje, pa se lako formira kao pojedinačni grm, cvetna živa ograda ili deo mešovitih cvetnih leja.
• Lako Održavanje: Nije izbirljiva po pitanju zemljišta i izuzetno je otporna na gradska zagađenja i štetočine.

Karakteristike Biljke i Uzgoja

• Visina Rasta: 1.5 m – 2.5 m (u zavisnosti od varijeteta i orezivanja)
• Položaj: Puno sunce do blaga polusenka (na suncu je cvetanje najbujnije)
• Rastojanje za Cvetnu Ogradu: 60 cm – 80 cm (za formiranje slobodno rastuće cvetne živice)
• Zemljište: Plodna, umereno vlažna i dobro drenažna zemljišta
• Orezivanje: Odmah nakon prvog cvetanja (u junu) radi podsticanja novih cvetnih pupoljaka

Prolećna Sadnja i Saveti Rasadnika

Proleće je idealno vreme za sadnju vajgele jer omogućava biljci da brzo razvije koren i pripremi se za bujno prolećno izbijanje listova i cvetova.

• Izbor Pozicije: Posadite je na najosunčanijem mestu u bašti kako biste izvukli maksimum iz njenog cvetnog potencijala.
• Priprema i Zalivanje: Prilikom sadnje pomešajte prirodnu zemlju sa kvalitetnim humusom. Nakon sadnje obilno zalivajte dok se sadnica potpuno ne ukoreni.
• Rezidba za Bujnost: Tajna obilnog cvetanja svake godine leži u rezidbi odmah nakon što cvetovi prođu – skraćivanjem grana podstiče se rast novih izbojaka koji nositi cvet sledeće sezone.', 'bastensko-cvece', 600::numeric, null::numeric, false, '/sadnice/vajgela.webp', '/sadnice/vajgela-2.webp', array['/sadnice/vajgela-2.webp']::text[], 'in_stock'),
  ('Beli Jasmin', 'beli-jasmin', 'Beli Jasmin (Jasminum officinale) – Očaravajući Miris, Raskošno Cvetanje i Elegantna Puzavica za Svaki Vrt

Beli jasmin je jedna od najomiljenijih i najpoznatijih ukrasnih puzavica, čuvena po svom intenzivnom, opojnom mirisu i snežnobelim cvetovima koji ukrašavaju dvorišta, terase i balkone tokom celog leta. Njegov miris je najizraženiji u sumrak i rano jutro, stvarajući jedinstvenu, opuštajuću atmosferu u svakom prostoru.

Ova brzorastuća biljka idealna je za prekrivanje ograda, pergola, rešetki, zidova i ulaznih kapija, a odlično uspeva i posađena u većim saksijama na balkonima.

Zašto Odabrati Sadnice Belog Jasmina?

• Opojan i Prepoznatljiv Miris: Otvara bogate, mirisne cvetove koji osvežavaju čitav vrt i terasu.
• Dugotrajno Cvetanje: Cveta neprekidno od kasnog proleća pa sve do rane jeseni (od maja do septembra).
• Brz Rast i Bujan Izgled: Izuzetno brzo napreduje i savršeno popunjava vertikalne površine, pergole i ograde.
• Višenamenska Sadnja: Jednako dobro uspeva posađen direktno u baštensku zemlju ili u ukrasne saksije i žardinjere.
• Jednostavno Održavanje: Skromnih je zahteva u pogledu nege – brzo se prilagođava i lako oblikuje orezivanjem.

Karakteristike Biljke i Uzgoja

• Vreme Cvetanja: Od kasnog proleća do rane jeseni (maj – septembar)
• Visina / Dužina Rasta: 3 m – 5 m (uz odgovarajući oslonac)
• Boja Cvetova: Snežnobela (pupoljci mogu imati nežnoružičasti ton)
• Položaj: Puno sunce do blaga polusenka (na sunčanijim mestima obilnije cveta)
• Zemljište: Rastresito, dobro drenažno i hranljivo zemljište', 'bastensko-cvece', 700::numeric, null::numeric, false, '/sadnice/beli-jasmin.webp', '/sadnice/beli-jasmin-2.webp', array['/sadnice/beli-jasmin-2.webp']::text[], 'in_stock'),
  ('Kraljičine suze', 'kraljicine-suze', 'Kraljičine suze (lat. Billbergia nutans) su izuzetno dekorativna i zahvalna sobna biljka iz porodice bromelija (Bromeliaceae), poreklom iz Južne Amerike.

Poznata je po svom neobičnom i egzotičnom cvetu, kao i po tome što je veoma laka za održavanje.

## Izgled biljke

• Listovi: Ima uske, dugačke, kožaste i blago savijene listove maslinastozelene ili sivozelene boje, koji rastu u rozeti i podsećaju na listove trave ili aloje. Po ivicama mogu imati sitne, jedva primetne bodljice.
• Cvet: Cvetovi se pojavljuju najčešće krajem zime ili u rano proleće i vise na tankim, ružičastim drškama (otuda i naziv „suze“).
• Cvet je izuzetno živopisan – sastoji se od jarkoružičastih brakteja (priperaka) i samih cvetova koji su zeleno-žuti sa izrazito tamnoplavim ili ljubičastim ivicama, iz kojih vire dugi žuti prašnici.

## Nega i održavanje

• Svetlost: Najviše joj prija svetlo mesto sa dosta indirektne sunčeve svetlosti (npr. blizu istočnog ili zapadnog prozora). Direktno jako podnevno sunce može da joj oprži listove.
• Zalivanje: Kao i većina bromelija, vodu upija i preko listova. Tokom proleća i leta zaliva se umereno (kada se gornji sloj zemlje prosuši), a povremeno se može sipati malo meke, odstajale vode i u samu rozetu listova. Zimi se zalivanje smanjuje.
• Vlažnost i temperatura: Voli umerenu vlažnost vazduha i prija joj povremeno orošavanje. Idealna temperatura je sobna (18–24 °C), a zimi joj prija nešto svežiji prostor (oko 12–15 °C), što podstiče cvetanje.
• Zemlja i presađivanje: Zahteva propustan, lagan supstrat (mešavina zemlje za cveće, treseta i malo peska ili kore za orhideje). Ne voli velike saksije i najbolje cveta kada joj je korenje blago zbijeno, pa se presađuje tek svake 2–3 godine.
• Razmnožavanje: Veoma lako se razmnožava izdancima (mladicama) koje biljka sama stvara pored matične rozete nakon cvetanja.', 'bastensko-cvece', 400::numeric, null::numeric, false, '/sadnice/kraljicine-suze.webp', null, '{}'::text[], 'out_of_stock'),
  ('Začinski Lovor', 'zacinski-lovor', '## Začinski Lovor (Laurus nobilis) – Sadnica

Začinski lovor (Laurus nobilis) je plemenita, zimzelena mediteranska biljka poznata širom sveta po svojim tamnozelenim, kožastim i izuzetno aromatičnim listovima. Pored toga što je nezaobilazan začin u svakoj kuhinji (za supe, variva, pečenja, marinade i zimnicu), lovor je i izuzetno dekorativna biljka koja se lako oblikuje orezivanjem i daje mediteranski šarm svakom dvorištu, terasi ili balkonu.

Odlično uspeva u većim saksijama i žardinjerama, što ga čini idealnim izborom za naše podneblje jer se tokom jakih zimskih mrazeva lako može uneti u zaštićen prostor.

## Glavne karakteristike i prednosti:

• Svež začin nadohvat ruke: Uvek možete ubrati sveže, organske listove bogate eteričnim uljima – znatno aromatičnije od kupovnih, sušenih listova.
• Zimzelena dekorativnost: Gusta krošnja sjajnih, tamnozelenih listova ostaje zelena tokom cele godine.
• Odlično podnosi orezivanje: Lako se oblikuje u dekorativnu kuglu, piramidu, mini-stabalce ili gustu živu ogradu u saksiji.
• Otpornost na sušu i štetočine: Izuzetno je izdržljiva biljka, retko oboljeva i prirodno odbija mnoge insekte svojim mirisom.

## Uslovi za gajenje i saveti za održavanje:

• Položaj: Najviše mu prija sunčano do polusenovito mesto, zaštićeno od jakih, hladnih vetrova.
• Zemljište: Odgovara mu plodno, rastresito i dobro drenirano zemljište (mešavina baštenske zemlje, humusa i malo peska ili perlita). Ne podnosi zadržavanje vode u korenu.
• Zalivanje: Umereno. Tokom proleća i leta zalivati kada se gornji sloj zemlje prosuši, dok zimi zalivanje treba svesti na minimum.
• Zimovanje: Odrasla biljka podnosi kratkotrajne mrazeve do oko -8°C do -10°C. U kontinentalnim krajevima preporučuje se gajenje u saksiji i unošenje u svetao, negrejan prostor (hodnik, zastakljena terasa, podrum sa prozorom) tokom najhladnijih zimskih meseci.
• Orezivanje: Najbolje vreme za oblikovanje krošnje je proleće ili kasno leto.

Tip sadnice: Sadnica u saksiji (kontejneru) – spremna za presađivanje ili dalji uzgoj

Namena: Začinska, lekovita i dekorativna biljka', 'bobicasto-i-jagodicasto-voce', 1500::numeric, null::numeric, false, '/sadnice/zacinski-lovor.webp', null, '{}'::text[], 'in_stock'),
  ('Crveni Berberis', 'crveni-berberis', 'Crveni Berberis (Berberis thunbergii „Atropurpurea“) – Efektan Crveni Kontrast i Neprobojna Živa Ograda

Crveni berberis (šimširika) je jedan od najpopularnijih i najatraktivnijih ukrasnih grmova u pejzažnoj arhitekturi. Prepoznatljiv po svojim sitnim, gustim listovima intenzivne tamnocrvene do bordo-ljubičaste boje, ovaj ukrasni žbun unosi dramatičan kontrast i dinamiku u svako dvorište, kamenjar ili park.

Pored vrhunske estetike, berberis poseduje gusto razgranate grane sa oštrim trnovima, što ga čini prirodnim i nepremostivim izborom za formiranje gustih, zaštitnih živih ograda.

Zašto Odabrati Sadnice Crvenog Berberisa?

• Neodoljiva Boja: Tokom celog proleća i leta krasi ga raskošna bordo boja, koja u jesen prelazi u još sjajniju, žarkocrvenu nijansu.
• Prirodna Zaštita: Zbog svojih gustih trnova idealan je za niske i srednje žive ograde koje fizički odvraćaju prolaznike i životinje.
• Izuzetna Otpornost: Izuzetno je skroman biljka – odlično podnosi sušu, jak mraz, gradska zagađenja i skromnije tipove zemljišta.
• Odličan za Oblikovanje: Sjajno podnosi orezivanje, pa se od njega mogu formirati pravilne geometrijske forme, niske bordure ili slobodno rastući žbunovi.
• Jesenji i Zimski Ukras: Nakon opadanja lišća u kasnu jesen, na granama ostaju sitne, sjajno-crvene bobice koje traju tokom zime i privlače ptice.

Karakteristike Biljke i Uzgoja

• Visina Rasta: 1 m – 1.5 m (lako se održava na željenoj visini)
• Položaj: Puno sunce (na suncu boja lista postaje najintenzivnija; u senci preilazi u zelenu)
• Rastojanje za Ogradu: 30 cm – 40 cm (3 sadnice po dužnom metru)
• Zemljište: Prilagodljiv svim tipovima, ali preferira dobro drenažna zemljišta
• Orezivanje: Po potrebi krajem proleća ili u kasno leto radi formiranja željene gustoće

Prolećna Sadnja i Preporuke Rasadnika

Prolećni period pruža idealne uslove za sadnju berberisa, omogućavajući biljci da razvije dubok korenski sistem pre nastupanja letnjih vrućina.

• Sunčano Mesto za Najlepšu Boju: Za najintenzivniju crvenu boju lišća, uvek birajte najosunčanije pozicije u dvorištu.
• Minimalno Održavanje: Nakon prve godine i stabilizacije korena, berberis zahteva minimalno zalivanje i veoma malo pažnje, a pruža maksimalan vizuelni efekat.
• Kombinovanje u Vrtu: Savršeno se slaže u kombinaciji sa zelenim četinarskim vrstama (šimšir, tuje, kleke), gde njegova crvena boja dolazi do potpunog izražaja.

Berberis je ukrasni baštenski zbun odlican za sađenje pored fontana i jezera u vrtu, pored kamenih basta i alpinetuma.

Od njega se formiraju vrlo lepe zive ograde. Idealan je u kombinaciji sa drugim ukrasnim travama, grmovima, puzavicama i perenama. Berberis zaista izgleda neobično.

Raste od 0,5 do 1,5m visine, listovi su sitni, boja im se smenjuje od zelene do crvene i bordo. Posle precvetavanja javljaju se crvene bobice na mesto cvetova, koje ostaju cele zime i taj kontrast je i cini posebno lepom, zato je ukras svakog vrta.

Veoma je otporna, nije zahtevna za održavanje i ne trazi nikakve dodantne uslove i negu. Ne smrzava. Jednom je posadite i imate dugo veoma lep grm. Dekorativna je tokom cele godine. Kupujete u saksiji posađenu sadnicu ove prelepe biljke.', 'bastensko-cvece', 400::numeric, null::numeric, false, '/sadnice/crveni-berberis.webp', null, '{}'::text[], 'out_of_stock'),
  ('Sadnice Ruzmarina', 'sadnice-ruzmarina', '## 🌿 Sadnice Ruzmarina (Rosmarinus officinalis)

Unesite miris Mediterana u svoj vrt uz naše kvalitetne sadnice ruzmarina!Ruzmarin je zimzelena, aromatična biljka poznata po svom prijatnom mirisu, dekorativnom izgledu i brojnim kulinarskim i lekovitim svojstvima.

Karakteristike sadnica:

• ✅ Zdrave i ukorenjene sadnice spremne za sadnju
• 🌞 Pogodne za sadnju na otvorenom ili u saksijama
• 💧 Minimalni zahtevi za održavanje – otporan na sušu
• 🌸 Cveta od proleća do kasnog leta, privlači pčele i druge oprašivače

Upotreba:

Ruzmarin se koristi kao začin u mnogim jelima – posebno u mediteranskoj kuhinji – ali i kao lekovita biljka u čajevima i uljima.Osim toga, zbog svog dekorativnog izgleda, idealan je za formiranje mirisnih živih ograda i kamenjara.

Saveti za sadnju i negu:

• Najbolje uspeva na sunčanom mestu sa dobro dreniranom zemljom
• Zalivanje umereno – izbegavati previše vlage
• Redovno orezivanje podstiče rast i grananje

🌱 Poruči svoje sadnice ruzmarina danas i uživaj u mirisu, ukusu i prirodnoj lepoti tokom cele godine!

Sadnice Ruzmarina

Ruzmarin (lat. Rosmarinus officinalis) je višegodišnja žbunasta biljka koja potiče iz porodice usnatica, a vrste koje su mu srodne jesu: majčina dušica,lavanda, nana,žalfija itd. Mediteranskog je porekla ali se danas takođe uzgaja i u SAD-u, Meksiku i Engleskoj.

Naziv je dobio od latinske reči ros što u prevodu na srpski jezik znači rosa i marinus što znači more.

U direktnom prevodu sa latinskog znači lekovita morska rosa. Naziv je dobio po tome što mu najviše pogoduje vlaga koju vetar donosi sa mora.

Sadnice ruzmarina imaju uspravne, drvenaste i snažno razgranate grane koje mogu da dostignu visinu i do 2 m.

Listovi ruzmarina su položeni u odnosu na granu, imaju dužinu od 2 – 3 cm, a širinu od 2 – 4 mm. Gornja strana lista ima tamno zelenu boju, a naličje je dlakavo i ima sivkasto belu boju.

Ruzmarin takođe ima i cvetove koji se nalaze na malim peteljkama, pršljenasto su smešteni u rubovima listova. Cvetovi mogu biti svetlo plave ili bele boje. Plod ruzmarina predstavljaju dva mala smeđa oraha.

Ono po čemu je ruzmarin najprepoznatljiviji je svakako njegov aromatičan miris.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Pogledajte celi asortiman sadnica Tropskog Voća.', 'bastensko-cvece', 300::numeric, null::numeric, false, '/sadnice/sadnice-ruzmarina.webp', '/sadnice/sadnice-ruzmarina-2.webp', array['/sadnice/sadnice-ruzmarina-2.webp']::text[], 'in_stock'),
  ('Sadnice Lijandera Crveni', 'sadnice-lijandera-crveni', 'Sadnice Lijandera Crveni – lijander je žbun/malo drvo koje je idealno kao ukrasna biljka. Cveta od juna do oktobra i preferira dobro drenirano zemljište. Ne može da raste u senci i može da toleriše blaži oblik suše.

Lijander je ukrasna biljka žbunastog rasta koju odlikuje cvetanje od početka juna pa do kasne jeseni, što mu je obezbedilo popularnost u mnogim baštama i vrtovima. Prodaja biljaka – sadnica za vaš vrt, baštu ili terasu. Veliki izbor biljaka vrhunskog kvaliteta u firmi Passiflora.

Poreklom sa prostora severne Afrike, Mediterana i jugoistočnog dela Azije, oleander ili lijander (Nerium oleander) je zimzeleni žbun ili niže drvo koje pripada porodici Apocynaceae.

Dostiže visinu dva do tri metra, mada u odgovarajućim klimatskim uslovima može dostići visinu i do šest metara. U našim uslovima uglavnom se gaji kao biljka za velike baštenske saksije u kojim izgleda kao žbun ili malo stablo.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'bastensko-cvece', 500::numeric, null::numeric, false, '/sadnice/sadnice-lijandera-crveni.webp', '/sadnice/sadnice-lijandera-crveni-2.webp', array['/sadnice/sadnice-lijandera-crveni-2.webp']::text[], 'in_stock'),
  ('Paw Paw Banana(Asimina triloba)', 'paw-paw-bananaasimina-triloba', 'Indijska banana – Asimina triloba 100 cm

Mango, ananas i banana u jednoj ‘biljci’ Asimina (Asimina triloba L.) je višegodišnja biljka poreklom iz Severne Amerike. Poznata je i kao indijska banana, Pav-Pav.UzgojAsimina je uopšte retka vrsta. Spada u listodapadne vrste sa velikim listovima. Zahteva bogata humusna zemljišta, ali raste i na drugim tipovima zemljišta (izuzev na kiselim). Poželjno je dodati prilikom sadnje što više organskog đubriva i hraniva kako bi mogla da nesmetano raste..

Prvih par godina Asimina raste sporo, a s vremenom, kako joj raste koren, srazmerno raste i sadnica. U početku je potrebno da ima i neki vid potpore da se ne bi stablo lomilo. Jako je bitno da bude posađena na mestu gde nema popodnevnog sunca. Ukoliko je izložena celodnevnom suncu obavezno dolazi do ožegotina.Oblik uzgoja sami određujete – kao žbun može rasti 2.5-3 metra, a kao drvo čak i do 5 m.Poznato je da je otporna na niske zimske temperature (do -30°C), ali u prvim godinama kao i kod Shisandre, preporučljivo je da se pred zimu osigura adekvatnim agrotekstilom, malčom, lišćem ili slamom.

Biljka cveta u aprilu, tamnim ljubičastim cvetovima. Rađa minimum tri godine posle sadnje. Nakon oprašivanja rastu grozdaste cvasti pa se razvija plod koje se kreće od 7 do 15 cm. Plodovi su kao kod manga, sa zelenom kožom koja pri zrenju prelazi u žutu boju, obično do kraja semptembra. Plodovi mogu težiti do 0,5 kg. Meso ima sladak ukus i podseća na mešavinu banane, manga i ananasa. Voće može da se bere direktno sa drveta ili možete sačekati da samo padne na zemlju.Lečenje i upotrebaPlodovi su bogati ugljenim hidratima, vitaminima i mineralima.

Asimina za sada ni kod nas ni u regionu nema poznatih štetočina i bolesti. Listovi su poznati kao prirodni insekticid. Natopljeni u vodi deluju protiv krompirove zlatice, nematoda i drugih štetočina. Kako da napravite sprej od lišća asimine?Pokupite lišće u jesen, žute i pred opadanje. Lišće se potpuno osuši – na primer, u kartonskoj kutiji.

Dve pune kašike suvog, smrvljenog lišća sipati u 2 litra tople vode. Sve zajedno ostaviti da se natopi nekoliko dana (idealno 7-10) kako bi se dobila braon suspenzija.

Procediti i čuvati na tamnom i hladnom mestu do proleća. Na proleće samo sipajte u prskalice i primenite.Tokom natapanja iz listova se izluči asimicin, koji je prirodni insekticid. Čak su i Indijanci to koristili kao zaštitu od krompirove zlatice, da zaštite svoje konje protiv komaraca i slično.

Radi bolje oplodnje potrebno je imati vise sadnica.', 'tropsko-i-egzoticno-voce', 2000::numeric, null::numeric, false, '/sadnice/paw-paw-bananaasimina-triloba.webp', null, '{}'::text[], 'out_of_stock'),
  ('Fotinija(Red Robin)', 'fotinijared-robin', 'Fotinija (Photinia × fraseri ‘Red Robin’) – opis i karakteristike sadnica:

Fotinija(Red Robin) je zimzeleni ukrasni žbun ili manje drvo iz porodice ruža (Rosaceae), vrlo popularna za formiranje živih ograda i dekorativnih zasada.

Prepoznatljiva je po mladom crvenom lišću koje s vremenom prelazi u tamnozelenu boju, što joj daje izuzetno atraktivan izgled tokom cele godine.

## 🌿 Osnovne karakteristike:

• Latinski naziv: Photinia × fraseri ‘Red Robin’
• Porodica: Rosaceae
• Poreklo: Azija (Kina, Japan)
• Visina: 2–4 m (u zavisnosti od orezivanja)
• Širina: 1,5–2 m
• Rast: Srednje brz
• Životni vek: Dugovečna biljka

## 🍃 Opis sadnice:

• Sadnice se najčešće prodaju u saksijama (kontejnerima) od 2 do 10 litara, visine 30–100 cm.
• Imaju zdrav korenov sistem i dobro razvijene izdanke.
• Listovi su kožasti, sjajni, eliptični, mladi izbojci intenzivno crvene boje.
• Sadnice su otporne na niske temperature (do -15 °C) i gradske uslove.

## 🌸 Cvetanje i plod:

• Cvetovi su beli, sitni, u grozdastim cvastima, pojavljuju se u proleće (maj–jun).
• Nakon cvetanja formiraju se sitne crvene bobice, koje mogu potrajati i do zime.

## 🌞 Uslovi za sadnju:

• Položaj: Sunčan ili polusenovit.
• Zemljište: Plodno, dobro drenirano, blago kiselo do neutralno.
• Razmak sadnje (za živu ogradu): 40–60 cm između sadnica.
• Zalivanje: Umereno – ne voli previše vlage.
• Orezivanje: 1–2 puta godišnje radi formiranja guste krošnje i podsticanja crvenih izdanaka.

## 🌱 Prednosti fotinije:

• Dekorativna tokom cele godine.
• Brzo formira gustu i visoku živu ogradu.
• Dobro podnosi orezivanje.
• Otporna na gradske uslove i zagađenje.
• Minimalno održavanje nakon ukorenjavanja.

Fotinija(Red Robin) – koristi se za pojedinačnu sadnju ili za formiranje žive ograde.

– Ima dekorativne kožaste listove koji zimi ne opadaju;

– Stari listovi su zelene boje, a mladi listovi (i cele grane) imaju purpurnu boju;

– Odlično podnosi orezivanje i oblikovanje;

– Sa pravilnom sadnjom i uz dobru negu (prihrana i zalivanje) može imati godišnji prirast od 1m;

– Ukoliko biljke nisu na direktnom suncu nemaju crvenu boju.

Sadnice su visine 100 cm!

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Pogledajte celi asortiman sadnica Tropskog Voća.', 'ukrasno-drvece', 900::numeric, 600::numeric, false, '/sadnice/fotinijared-robin.webp', null, '{}'::text[], 'in_stock'),
  ('Šumske Stalnoradjajuće Jagode', 'sumske-stalnoradjajuce-jagode', 'Šumske Stalnoradjajuće Jagode (Fragaria vesca) – Neodoljiva Aroma, Celosezonski Rod i Lako Gajenje

Šumska stalnerađajuća jagoda je omiljeni izbor svih ljubitelja voća koji žele da uživaju u prepoznatljivom, neprikosnovenom mirisu i slasti divljih šumskih jagoda tokom čitave godine. Za razliku od klasičnih jednorodnih sorti, ove jagode rađaju neprekidno – od kasnog proleća pa sve do prvih jesenjih mrazeva.

Gaje se izuzetno lako jer uglavnom ne puštaju stolone (vrebice), već formiraju uredne, guste bokore koji obilno cvetaju i rađaju. Idealne su za sadnju u baštenskim lejama, obodima staza, ali i u saksijama, žardinjerama i visećim saksijama na terasama i balkonima.

Zašto Odabrati Sadnice Šumske Stalnerađajuće Jagode?

• Neukrotiva Šumska Aroma: Plodovi imaju intenzivan, prepoznatljiv miris i ukus prave divlje šumske jagode, neuporediv sa krupnim hibridnim sortama.
• Neprekidna Berba (Stalnerađajuće): Daju plodove kontinuirano tokom celog leta i jeseni – sveže jagode na vašem stolu od maja do novembra.
• Ne Formiraju Stolone (Vrebice): Biljka svu snagu usmerava na formiranje novih cvetova i plodova, zadržavajući kompaktan oblik bokora koji se ne širi nekontrolisano.
• Savršene za Saksije i Balkone: Zbog kompaktnog rasta i stalnog cvetanja, fantastično izgledaju u žardinjerama na terasi ili balkonu.
• Visoka Otpornost: Izuzetno su otporne na niske zimske temperature, mraz i uobičajene bolesti jagoda.

Karakteristike Biljke i Uzgoja

• Vreme Rađanja: Od maja do prvih jesenjih mrazeva (oktobar/novembar)
• Veličina i Oblik Ploda: Sitniji do srednje sitni, izduženi ili konusni, jarkocrveni
• Forma Biljke: Kompaktan žbun/bokor (visine 15–20 cm)
• Oprašivanje: Samooplodna vrsta
• Zemljište: Bogato humusom, rastresito i dobro drenažno zemljište umerene vlažnosti

Sumske jagode su samo jedna od 400 do sada poznatih vrsta jagoda u svetu. Svaka od tih jagoda ima svoje lekovite moci ali narodna medicina u lekovite svrhe najradje preporucuje sumske jagode. Iako su plodovi obicne sumske jagode znatno sitniji od domace gajene jagode, treba znati da u sebi ipak sadrze mnogo vecu koncentraciju hranljivih i lekovitih materija. Zbog svog prelepog izgleda, mirisa i ukusa sumska jagoda spada u najomiljenije divlje biljke.

Sumske jagode moguce je brati od maja do avgusta. Ovo voce bogato je C vitaminom u toj meri da jedna saka sumskih jagoda zadovoljava dnevne potrebe organizma za ovim vitaminom. Pored toga sadrzi vitamine B grupe, vitamin E, karoten, flavonoide, gvozdje, kalcijum, kalijum, fosfor, mangan, tanin, triterpen, pentozan… Samo prisustvo mangana u jagodama povoljno utice na kompletan metabolizam, mozak, nervni sistem, krv i kostanu masu.', 'bobicasto-i-jagodicasto-voce', 150::numeric, null::numeric, false, '/sadnice/sumske-stalnoradjajuce-jagode.webp', null, '{}'::text[], 'in_stock'),
  ('Ruža Stablašica Crveno-Bela', 'ruza-stablasica-crveno-bela', 'Ruža Stablašica Crveno-Bela je svakako kraljica bašte. Svojom specifičnošću, dekorativnošću i izuzetnom lepotom dominiraju svakim prostorom u kom se nađu. Mogu se saditi pojedinačno, u redovima ili u kombinaciji sa poleglim četinarima ili niskim šimširom, patuljastim ružama ili polijantama pri čemu stablašica zauzima centralnu poziciju. Veoma su pogodne za sadnju u vrtovima ali i u urbanim prostorima, u saksijama, na terasama, ispred reprezentativnih ulaza, lokala.

SADNJA RUŽA STABLAŠICA

## Ruža Stablašica Crveno-Bela

Izvaditi ruže iz kese u kojoj su bile zapakovane

Iskopajte rupu 40x40x40cm okvirno.

Tako pripremljenu sadnicu postaviti na sredinu rupe, ravnomemo rasporediti koren i potom vratiti zemlju u rupu, vodeći računa da mesto kalemljenja bude 2-3 cm ispod nivoa zemlje.

ĐUBRENJE RUŽA:

Fosforno đubrivo je dobro za sve ruže pa i ruže stablašice.

Rastvori se jedna šaka (ili jedna supena kašika) na 6L vode i tim rastvorom se ruže zalivaju jednom mesecno. 6L rastvora je dovoljno za 6 ruza. Znači litar po ruži.

Kada ih posadite zalivajte ih često da se ne osuše dok se ne prime lepo.

Nega ruža se sastoji u okopavanju, prihrani, zaštiti od bolesti i štetočina (prskanju) i letnjoj rezidbi.

OREZIVANJE STABLAŠICA Ruža Stablašica Crveno-Bela

Kod kuglastih stablašica već u prvoj godini počinjete sa orezivanjem. Precvetale cvetove tokom sezone redovno uklanjajte.

Da sneg ne bi polomio stablo, u jesen se kuglaste forme orezuju kao čajevke. U proleće se uklanjaju oštećene, izmrzle, osušene grane i grane koje se razvijaju prema sredini bokora. Glavne mladice se skraćuju na 20 do 25 cm, a bočne za trećinu.

Kod padajućih formi ruža samo se uklanjaju stare grane.

Mladice iz te sezone ne bi trebalo orezivati. Grane skratite na pola. U toku leta odstranjuju se precvetali cvetovi, ispod vršnih listova. Nakon nekoliko godina počinje se sa podmlađivanjem i uklanjanjem starih grana.

Kao što i sami vidite, orezivanje je obavezno kod svih vrsta ruža. Pored toga važno je da redovno okopavate zemlju oko njih, a ne da dozvolite da rastu u korovu. Prihranjujte ih bar dva puta godišnje.

Ruža Stablašica Crveno-Bela ne zahtevaju drugačiju negu u odnosu na ostale vrste ruža, osim što je potrebno:

– krošnju ruže stablašice zaštititi preko zime (papirom, najlonom, jutenom vrećom i sl.) kako se ne bi smrznula

– osigurati potporu (štap zabijen u zemlju) kako bi ruže stablašice zaštitili od lomljenja (usled vetra, težine krošnje i sl.).

Kuglasta Stablašica – visina kalema je na 1,2m.

Sadnica je dvogodišnja.

Širina krošnje oko 70cm, okrugle krošnje.', 'ruze-stablasice', 800::numeric, null::numeric, false, '/sadnice/ruza-stablasica-crveno-bela.webp', null, '{}'::text[], 'in_stock'),
  ('Ruža Stablašica Šarl De Gol', 'ruza-stablasica-sarl-de-gol', 'Ruža Stablašica Šarl De Gol (Charles de Gaulle) – Luksuzna Ljubičasta Elegancija, Opojan Miris i Kraljevski Izgled

Ruža stablašica Šarl de Gol (Charles de Gaulle) predstavlja sam vrh elegancije u svetu hortikulture. Formirana na snažnom stablu visine 90–100 cm, ova sorta pleni prepoznatljivim, izuzetno retkim cvetovima u lila-ljubičastoj i srebrenkasto-plavoj nijansi, koji izbijaju u obliku bujne, loptaste krunice.

Pored očaravajuće i nesvakidašnje boje, Ruža Stablašica Šarl De Gol je svetski poznat po svom intenzivnom, bogatom mirisu sa notama citrusa i verbene. Zbog svoje dominantne forme stablašice, savršen je izbor za centralne pozicije u bašti, cvetne aleje, ali i za gajenje u velikim dekorativnim saksijama na terasama i ulaznim prilazima.

Zašto Odabrati Sadnicu Ruže Stablašice Šarl de Gol?

• Ekskluzivna Lila-Ljubičasta Boja: Cvetovi su krupni, pune građe i odlikuju se prelepom nijansom jorgovana koja stvara luksuzan vizuelni efekat.
• Opojan i Intenzivan Miris: Svrstava se u najmirisnije sorte ruža – širi bogat, osvežavajući miris koji puni čitavo dvorište ili terasu.
• Atraktivna Forma Stablašice: Kalemljena na visini pruža efekat „cvetnog bugeta na štapu“, dajući dinamiku i visinu svakom baštenskom aranžmanu.
• Neprekidno Cvetanje: Cveta neumorno u talasima od kasnog proleća pa sve do prvih jesenjih mrazeva (od maja do novembra).
• Idealan Ukras za Saksije i Popločane Delove: Fantastično napreduje posađena u saksijama na osunčanim balkonima, verandama i popločanim stazama.

Karakteristike Sorte i Uzgoja

• Vreme Cvetanja: Od maja do prvih jesenjih mrazeva (stalnocvetajuća)
• Visina Stabljike / Krunice: Kalemljena na visini oko 90 cm – 100 cm + bujna krunica
• Boja Cvetova: Srebrnkasto-ljubičasta / Lila (nežna jorgovan nijansa)
• Položaj: Puno sunce do blaga polusenka (zahteva svetlost za pun intenzitet boje)
• Zemljište: Plodno, rastresito i dobro drenažno zemljište bogato humusom

istična ljubičasta ruža izdvojiće se u vašem vrtu svojom upečatljivom bojom i krupnim cvetovima. Specifična po svojim tamno ljubičastim pupoljcima koji kada se potpuno otvore postaju intenzive violet boje. Cvetovi su jako postojani pogodni za rezani cvet, bukete, aranžmane. Ljubičasto cveće je često u upotrebi za dekoraciju venčanja i raznih svečanosti. Odlično se uklapa sa belom i zelenom bojom.', 'ruze-stablasice', 800::numeric, null::numeric, false, '/sadnice/ruza-stablasica-sarl-de-gol.webp', null, '{}'::text[], 'in_stock'),
  ('Borovnica Duke', 'borovnica-duke', '## Sadnice Borovnice – visoka rodnost, otpornost i izvanredan kvalitet ploda

Borovnica (lat. Vaccinium myrtillus) spada među najtraženije bobičasto voće današnjice zahvaljujući svom bogatom nutritivnom sastavu, izuzetnom ukusu i lekovitim svojstvima. U poslednjim godinama doživljava pravi uzgojni procvat u domaćim zasadima, kako za ličnu upotrebu, tako i za komercijalnu proizvodnju.

## Borovnica Duke

## 📌 Osnovne karakteristike sorte ‘Duke’:

• Poreklo: SAD
• Tip: Visokožbunasta američka borovnica
• Zrenje: Rana sorta – sazreva krajem juna do sredine jula (u zavisnosti od klime)
• Plodovi:

Krupni, svetloplavi

• Čvrsti i veoma ukusni – osvežavajući, sa blagom kiselošću
• Dobro podnose transport i skladištenje
• Rodnost: Visoka i redovna, jedna od najrodnijih ranih sorti

## 🌿 Osobine biljke:

• Rast: Snažan, uspravan žbun visine do 1,5–2 metra
• Otpornost: Dobro podnosi niske temperature (do -25°C); otpornija je i na prolećne mrazeve jer kasnije cveta
• Oplodnja: Samooplodna, ali daje bolje prinose uz prisustvo drugih sorti (npr. ‘Bluecrop’, ‘Chandler’)
• Tlo: Kiselkasto (pH 4.0–5.5), dobro drenirano, bogato organskom materijom

## ✅ Prednosti sorte ‘Duke’:

• Rano sazrevanje – pogodna za tržište
• Krupan i čvrst plod
• Stabilni i visoki prinosi
• Pogodna za mehanizovanu i ručnu berbu
• Dobra otpornost na mraz i bolesti', 'tropsko-i-egzoticno-voce', 700::numeric, null::numeric, false, '/sadnice/borovnica-duke.webp', '/sadnice/borovnica-duke-2.webp', array['/sadnice/borovnica-duke-2.webp']::text[], 'in_stock'),
  ('Čajevka Monika', 'cajevka-monika', 'Čajevka Monika (Monica) – Vatrena Narandžasta Elegancija, Krupni Cvetovi i Vrhunska Otpornost

Čajevka Monika (Monica) je jedna od najpopularnijih i najprepoznatljivijih narandžastih čajevki na svetu. Prepoznatljiva je po svojim krupnim, elegantnim cvetovima sa nesvakidašnjom kombinacijom boja: unutrašnjost latica je jarko narandžasta do bakarno-crvena, dok je spoljašnja strana nešto svetlija, sa žućkastim tonovima, što stvara efekat plamena u cvetnoj leji.

Ova sorta je izuzetno omiljena zbog svog bujnog i uspravnog rasta, visokih i čvrstih cvetnih drški i cvetova koji dugo traju. Idealna je za sadnju u cvetnim lejama, pojedinačnim sadnjama u bašti, ali i kao vrhunski rezani cvet za saksije i bujete koji osvežavaju svaki enterijer.

Zašto Odabrati Sadnice Ruže Monika?

• Vatrena Narandžasto-Bakarna Boja: Cvetovi plene jarkim narandžastim nijansama koje ne blede lako na suncu i unose izuzetnu energiju u vrt.
• Krupni i Elegantni Cvetovi: Formira pune, visoko građene pupoljke i cvetove klasičnog oblika čajevke koji se polako otvaraju.
• Neprekidno Cvetanje: Cveta neumorno u talasima od kasnog proleća pa sve do prvih jesenjih mrazeva (od maja do novembra).
• Izuzetna Otpornost i Prilagodljivost: Pokazuje visoku otpornost na mraz, kišu i uobičajene gljivične bolesti ruža (pepelnicu i crnu pegavost).
• Savršena za Rezani Cvet: Duge, snažne i uspravne drške sa sjajnim, tamnozelenim lišćem čine je savršenom za rezanje i pravljenje aranžmana.

Karakteristike Sorte i Uzgoja

• Vreme Cvetanja: Od maja do prvih jesenjih mrazeva (stalnocvetajuća)
• Visina Grma: 80 cm – 100 cm (uspravan i kompaktan grm)
• Boja Cvetova: Jarko narandžasta sa bakarno-crvenim i žutim tonovima
• Položaj: Puno sunce do blaga polusenka
• Zemljište: Plodno, rastresito i dobro drenažno zemljište bogato humusom

Ruža Čajevka Narandžasta – Najomiljenije i najmnogobrojnije ruže koje se najčešće gaje svuda u svetu. Odlikuju ih krupni i lepo oblikovanim cvetovi, pogodni za rezanje, rastu u žbunu.

Biljke su visine su od 60cm do 120cm, a najčešće se sade na razmaku između 40 do 50cm, u zavisnosti od sorte, mesta sadnje i klime, što je 5 do 6 sadnica po metru kvadratnom.', 'ruze-cajevke', 300::numeric, null::numeric, false, '/sadnice/cajevka-monika.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Kupine Čačanska Beztrna', 'sadnice-kupine-cacanska-beztrna', '## Sadnica kupine Čačanska beztrna – visoko rodna domaća sorta bez bodlji

## Sadnice Kupine Čačanska Beztrna (Rubus fruticosus) je jedna od najpoznatijih, najrodnijih i najotpornijih sorti kupine, stvorena u Institutu za voćarstvo u Čačku. Zahvaljujući snažnim izdancima potpuno bez bodlji, rad u zasadu, vezivanje i berba su brzi, lagani i bezbedni – bez ogrebotina, što je čini omiljenim izborom kako za velike plantaže, tako i za porodične bašte.

Ova sorta odlikuje se izuzetno visokim prinosima (u punom rodu daje i preko 15–20 tona po hektaru, odnosno 4–6 kg po žbunu) i krupnim, izduženim, sjajno crnim plodovima slatko-nakiselog, osvežavajućeg ukusa. Plodovi su čvrsti, odlično podnose transport i zamrzavanje, a idealni su za svežu upotrebu, sokove, džemove, kupinovo vino i slatko.

## Zašto izabrati sadnice kupine čačanska beztrna

• Potpuno bez bodlji: Glatki, snažni izdanci omogućavaju laku i brzu berbu i orezivanje bez povreda.
• Izuzetna rodnost: Jedna od najprinosnijih sorti kupine – redovno i obilno rađa svake godine.
• Krupni i kvalitetni plodovi: Bobice su krupne (prosečne mase oko 7–9 g), sjajno crne boje, prijatne arome i čvrstog mesa.
• Dobra otpornost: Odlično podnosi niske zimske temperature (do -25 °C) i pokazuje visoku otpornost prema glavnim bolestima kupine (posebno prema rđi i ljubičastoj pegavosti).
• Dug period berbe: Zrenje počinje u drugoj polovini jula i traje oko mesec dana, što omogućava postepenu i bogatu berbu.

## Osnovne karakteristike sadnice kupine čačanska beztrna

• Vrsta i sorta: Kupina – Čačanska bez trna (Rubus fruticosus)
• Vreme zrenja: Druga polovina jula – avgust (srednje rana sorta)
• Prvi rod: 2. godina nakon sadnje (pun rod u 3. godini)
• Krupnoća ploda: 7 – 9 g (krupni, izduženi, sjajno crni plodovi)
• Izdanci: Snažni, poluuspravni, potpuno bez trnja
• Otpornost na mraz: Dobra (do -25 °C)
• Preporučeni razmak sadnje: 1,2 – 1,5 m u redu × 2,5 – 3 m međuredno
• Uzgojni oblik: Špalir sa 2–3 reda žice (visine oko 1,8 – 2 m)
• Položaj i zemljište: Sunčani položaji (za maksimalnu slast plodova); rastresita, plodna i blago kisela do neutralna zemljišta
• Oprašivanje: Potpuno samooplodna sorta

## Saveti za sadnju i održavanje sadnice kupine čačanska beztrna

Sadnice kupine Čačanska bez trna najbolje je saditi u jesen (nakon opadanja lišća) ili u rano proleće pre kretanja vegetacije. Nakon sadnje, sadnicu je potrebno skratiti na 20–30 cm iznad zemlje kako bi se podstakao razvoj snažnih novih izdanaka iz korena. S obzirom na to da formira duge i bujne izdanke, obavezan je oslonac (špalir sa stubovima i žicom). Tokom letnjih vrućina i u fazi nalivanja plodova zahteva redovno zalivanje radi postizanja maksimalne krupnoće i sočnosti bobica.

Čačanska beztrna kupina (poznata i kao Čačanska beztrna, ponekad označena kao Rubus fruticosus ‘Čačanska beztrna’) je domaća sorta kupine razvijena u Institutu za voćarstvo u Čačku. Ova sorta je poznata po tome što nema trnje, što olakšava berbu, i po krupnim, sočnim plodovima odličnog kvaliteta.

## 📌 Osnovne karakteristike sorte „Sadnice Kupine Čačanska Beztrna“

• Poreklo: Srbija – Institut za voćarstvo Čačak
• Tip: Kupina bez trnja (triploidna sorta)
• Vreme zrenja: Srednje rano – kraj jula do sredine avgusta
• Plod:

Krupan do vrlo krupan (7–10 g)

• Crn, sjajan, izdužen
• Sočan, aromatičan, blag i prijatan ukus
• Pogodan za svežu potrošnju, zamrzavanje i preradu

## 🌿 Osobine biljke:

• Rast: Snažan, poluuspravan do poleglast rast, zahteva potporu (armaturu)
• Prinos: Veoma visok i redovan – i do 15–20 t/ha u punoj rodnosti
• Otpornost:

Dobra otpornost na bolesti i štetočine

• Srednje otporna na mraz – preporučuje se zaštita mladih izdanaka u hladnijim krajevima

## ✅ Prednosti:

• Bez trnja – berba je jednostavna i brža
• Kvalitetan plod – dobar za sve namene
• Visok prinos
• Domaća sorta – prilagođena uslovima u regionu

## ⚠️ Napomena:

• Iako je sorta bez trnja, zahteva redovno orezivanje i održavanje zasada radi boljeg prinosa i ventilacije.
• Potrebno je navodnjavanje u sušnim periodima za optimalan prinos i kvalitet ploda.', 'bobicasto-i-jagodicasto-voce', 100::numeric, null::numeric, false, '/sadnice/sadnice-kupine-cacanska-beztrna.webp', null, '{}'::text[], 'in_stock'),
  ('Malina Polana', 'malina-polana', '## Malina Polana – Kraljica Jesenjih Učina, Vrhunska Rodnost i Lako Održavanje

Malina Polana je jedna od najpopularnijih i najtraženijih remontantnih (stalnorađajućih) sorti maline na svetu. Potiče iz Poljske i prepoznatljiva je po svojoj izuzetnoj rodnosti, krupnim i čvrstim plodovima, kao i činjenici da donosi obilan rod u periodu kada druge maline odavno završavaju sa berbom.

Zbog svog čvrstog, uspravnog rasta koji često ne zahteva složene naslone i mogućnosti jednostavnog orezivanja, Polana predstavlja savršen izbor kako za porodične bašte, tako i za velike komercijalne zasade sa sigurnim plasmanom na tržištu.

Zašto Odabrati Sadnice Maline Polana?

• Dugotrajan Jesenji Rod: Rađa neprekidno od avgusta pa sve do prvih ozbiljnih jesenjih mrazeva (oktobar/novembar), produžavajući sezonu svežeg voća.
• Krupni i Čvrsti Plodovi: Plodovi su tamnocrvene boje, sjajni, izuzetno čvrsti i odlično podnose berbu, pakovanje i transport bez gubljenja oblika.
• Uspravan Izdanci (Bez Teških Naslona): Formira čvrste i stabilne izdanke koji nose teret roda, pa se često mogu gajiti i uz minimalnu naslonsku žicu.
• Jednostavna Rezidba „Do Glave“: Nakon završetka berbe, svi izdanci se jednostavno poseku do zemlje, čime se ujedno eliminišu potencijalne štetočine i bolesti.
• Izuzetna Otpornost i Prilagodljivost: Odlično podnosi niske zimske temperature i uspešno uspeva na različitim tipovima zemljišta.

Karakteristike Sorte i Uzgoja

• Vreme Zrevanja: Od avgusta do kasne jeseni (prvi mrazevi)
• Visina Izdanka: 1.5 m – 1.8 m (čvrsti i uspravni izdanci)
• Boja i Kvalitet Ploda: Tamnocrvena / Krupni, čvrsti i aromatični plodovi
• Sistem Uzgoja: Remontantna sorta (daje rod na jednogodišnjim izbojcima)
• Zemljište: Dobro propusno, rastresito zemljište bogato humusom i umerene vlažnosti

Plod maline Polana je intenzivno crvene boje, krupan je, čvrst po konzistenciji, bogat i aromatičan. Polana će dati plodove već u prvoj godini rasta, i potpuno je svejedno da li ste je posadili u proleće ili jesen. Prve voćke će se pojaviti na kraju jula i tada će i početi berba. Ova malina se bere sve dok ne počnu mrazevi.

Kada prođu jesenji mrazevi, njeni izdanci će se osušiti. Posle toga morate ih orezati i odstraniti.

Plod Polana maline je veoma otporan i može se bezbrižno prevoziti jer će zadržati svoju boju, miris, ukus i svežinu.

Ljudi sve više gaje Polana malinu zato što se veoma lako gaji i nisu im potrebna velika ulaganja. Za ovu malinu vam ne trebaju stubovi i žice, dakle može se uzgajati bez ikakvog naslona.

Njen rod je dobar i redovan. Na primer ako se zasadi 10 ari placa, rod može biti oko 1.5 t. Dakle na hektar zemlje dobijete 15 tona malina. Već prve godine možete zaraditi tri puta više od onoga što ste uložili. Jedna sadnica, u prvoj godini, daje od pola kilograma do kilogram ploda.

Malini Polana će najviše da odgovara rastresito, propustljivo i plodno zemljište. Trebalo bi da bude ravno i da ima optimalnu pH vrednost od 5.5 do 6,5. Ova sorta maline voli vodu, pa se preporučuje navodnjavanje po sistemu kap po kap.', 'bobicasto-i-jagodicasto-voce', 100::numeric, null::numeric, false, '/sadnice/malina-polana.webp', null, '{}'::text[], 'in_stock'),
  ('Malina Polka', 'malina-polka', 'Malina Polka

Polka je sorta koja se najčešće bere početkom leta u „prvom zrenju“, a zatim i početkom jeseni u „drugom zrenju“, te se smatra dugorodnom vrstom, i bere se praktično tokom cele godine, nakon prolećnih mrazeva, pa sve do prvih zimskih mrazeva (iako se po nekim iskustvima pokazala kao vrlo otporna sorta, koja može da podnese i temperature ispod nule, odnosno vrednosti i do -6 ˚C).', 'bobicasto-i-jagodicasto-voce', 100::numeric, null::numeric, false, '/sadnice/malina-polka.webp', null, '{}'::text[], 'in_stock'),
  ('Ruža Stablašica Tzigan', 'ruza-stablasica-tzigan', 'Ruža Stablašica Tzigan je svakako kraljica bašte. Svojom specifičnošću, dekorativnošću i izuzetnom lepotom dominiraju svakim prostorom u kom se nađu. Mogu se saditi pojedinačno, u redovima ili u kombinaciji sa poleglim četinarima ili niskim šimširom, patuljastim ružama ili polijantama pri čemu stablašica zauzima centralnu poziciju. Veoma su pogodne za sadnju u vrtovima ali i u urbanim prostorima, u saksijama, na terasama, ispred reprezentativnih ulaza, lokala.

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

Ruža Stablašica Tzigan

Ruže stablašice ne zahtevaju drugačiju negu u odnosu na ostale vrste ruža, osim što je potrebno:

– krošnju ruže stablašice zaštititi preko zime (papirom, najlonom, jutenom vrećom i sl.) kako se ne bi smrznula

– osigurati potporu (štap zabijen u zemlju) kako bi ruže stablašice zaštitili od lomljenja (usled vetra, težine krošnje i sl.).

Kuglasta Stablašica Ruža Stablašica Tzigan – visina kalema je na 1,2m.

Sadnica je dvogodišnja.

Širina krošnje oko 70cm, okrugle krošnje.', 'ruze-stablasice', 800::numeric, null::numeric, false, '/sadnice/ruza-stablasica-tzigan.webp', null, '{}'::text[], 'in_stock'),
  ('Ruža Stablašica Papalion', 'ruza-stablasica-papalion', '## Ruža Stablašica Papalion (Papillon / Le Papillon) – Egzotična Šarenolika Elegancija, Raskošna Krunica i Celosezonsko Cvetanje

Ruža stablašica Papalion (Papillon) spada u red najatraktivnijih i najtraženijih dekorativnih ruža. Formirana na snažnom stablu visine 90–100 cm, ova sorta osvaja svojim jedinstvenim cvetovima koji kombinuju tople žute, narandžaste, krem i roze tonove, podsećajući na šarena krila leptira po čemu je i dobila ime.

Kao stablašica, Papajon donosi upečatljivu vertikalnu strukturu i dinamiku svakom prostoru. Njena bogata, loptasta krunica prekrivena šarenolikim buketima cvetova idealna je za centralne pozicije u dvorištu, aleje uz staze, ali i za gajenje u velikim dekorativnim saksijama na terasama i balkonima.

Zašto Odabrati Sadnicu Ruže Stablašice Papajon?

• Unikatna Igra Boja: Cvetovi plene toplim mešavinama žute, roze i bakarno-narandžaste nijanse koje se prelivaju i menjaju tokom sazrevanja cveta.
• Atraktivna Forma Stablašice: Kalemljena na visini pruža efekat rascvetanog bujeta na štapu, dajući luksuzan izgled vrtu ili terasi.
• Neprekidno Cvetanje: Cveta neumorno u talasima od kasnog proleća pa sve do prvih jesenjih mrazeva (od maja do novembra).
• Bogata i Gusta Krunica: Formira pravilnu, razgranatu krunicu sa velikim brojem pupoljaka koji se postepeno otvaraju.
• Odlična za Saksije i Popločane Terase: Izuzetno uspešno napreduje u dubokim saksijama, unoseći živopisne boje na balkone i ulazne prilaze.

Karakteristike Sorte i Uzgoja

• Vreme Cvetanja: Od maja do prvih jesenjih mrazeva (stalnocvetajuća)
• Visina Stabljike / Krunice: Kalemljena na visini oko 90 cm – 100 cm + bujna loptasta krunica
• Boja Cvetova: Šarena (kombinacija žute, narandžaste i roze-krem tonova)
• Položaj: Puno sunce do blaga polusenka
• Zemljište: Plodno, rastresito i dobro drenažno zemljište bogato humusom

Ruža Stablašica Papalion je svakako kraljica bašte. Svojom specifičnošću, dekorativnošću i izuzetnom lepotom dominiraju svakim prostorom u kom se nađu. Mogu se saditi pojedinačno, u redovima ili u kombinaciji sa poleglim četinarima ili niskim šimširom, patuljastim ružama ili polijantama pri čemu stablašica zauzima centralnu poziciju. Veoma su pogodne za sadnju u vrtovima ali i u urbanim prostorima, u saksijama, na terasama, ispred reprezentativnih ulaza, lokala.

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

## Ruža Stablašica Papalion

## Ruža Stablašica Papalion ne zahtevaju drugačiju negu u odnosu na ostale vrste ruža, osim što je potrebno:

– krošnju ruže stablašice zaštititi preko zime (papirom, najlonom, jutenom vrećom i sl.) kako se ne bi smrznula

– osigurati potporu (štap zabijen u zemlju) kako bi ruže stablašice zaštitili od lomljenja (usled vetra, težine krošnje i sl.).

Kuglasta Stablašica – visina kalema je na 1,2m.

Sadnica je dvogodišnja.

Širina krošnje oko 70cm, okrugle krošnje.', 'ruze-stablasice', 800::numeric, null::numeric, false, '/sadnice/ruza-stablasica-papalion.webp', null, '{}'::text[], 'in_stock'),
  ('Ruža Stablašica Papageno', 'ruza-stablasica-papageno', 'Sadnice Ruže Stablašice Papageno (Papageno) – Atraktivne Crveno-Beli Prugasti Cvetovi, Raskošna Krunica i Neprekidno Cvetanje

Ruža stablašica Papageno (Papageno) spada u sam vrh najtraženijih i najatraktivnijih šarenih ruža. Formirana na snažnom stablu visine 90–100 cm, ova sorta pleni jedinstvenim, krupnim cvetovima u jarko crvenoj ili malinasto-roze boji, po kojima su prošarane neujednačene, efektne bele i krem pruge.

Inspirisana čuvenim likom iz Mocartove Čarobne frule, Papageno donosi razigranost, eleganciju i dinamiku u svaki prostor. Njena bogata, loptasta krunica stvara efekat cvetnog bujeta na štapu, čineći je savršenim izborom za centralne pozicije u dvorištu, staze, aleje, kao i za gajenje u dekorativnim saksijama na terasi.

Zašto Odabrati Sadnicu Ruže Stablašice Papageno?

• Efektni Prugasti Cvetovi: Svaki cvet je unikat – kombinacija jarko crvene i bele boje stvara dinamičan vizuelni efekat koji odmah privlači pažnju.
• Atraktivna Forma Stablašice: Kalemljena na visini pruža elegantnu vertikalnu strukturu i unosi raskoš u baštenski pejzaž.
• Neprekidno Cvetanje: Cveta neumorno u talasima od kasnog proleća pa sve do prvih jesenjih mrazeva (od maja do novembra).
• Bogata i Gusta Krunica: Formira razgranatu, pravilnu krunicu sa tamnozelenim lišćem koje pruža odličan kontrast šarenim cvetovima.
• Odlična za Saksije i Popločane Terase: Izuzetno uspešno napreduje u većim posudama, unoseći livenu lepotu na balkone i ulazne prilaze.

Karakteristike Sorte i Uzgoja

• Vreme Cvetanja: Od maja do prvih jesenjih mrazeva (stalnocvetajuća)
• Visina Stabljike / Krunice: Kalemljena na visini oko 90 cm – 100 cm + bujna loptasta krunica
• Boja Cvetova: Crveno-bela prugasta (šarena)
• Položaj: Puno sunce do blaga polusenka
• Zemljište: Plodno, rastresito i dobro drenažno zemljište bogato humusom

Ruža Stablašica Papageno je svakako kraljica bašte. Svojom specifičnošću, dekorativnošću i izuzetnom lepotom dominiraju svakim prostorom u kom se nađu. Mogu se saditi pojedinačno, u redovima ili u kombinaciji sa poleglim četinarima ili niskim šimširom, patuljastim ružama ili polijantama pri čemu stablašica zauzima centralnu poziciju. Veoma su pogodne za sadnju u vrtovima ali i u urbanim prostorima, u saksijama, na terasama, ispred reprezentativnih ulaza, lokala.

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

## Ruža stablašica Papageno

Ruža stablašica Papageno ne zahtevaju drugačiju negu u odnosu na ostale vrste ruža, osim što je potrebno:

– krošnju ruže stablašice zaštititi preko zime (papirom, najlonom, jutenom vrećom i sl.) kako se ne bi smrznula

– osigurati potporu (štap zabijen u zemlju) kako bi ruže stablašice zaštitili od lomljenja (usled vetra, težine krošnje i sl.).

Kuglasta Stablašica – visina kalema je na 1,2m.

Sadnica je dvogodišnja.

Širina krošnje oko 70cm, okrugle krošnje.', 'ruze-stablasice', 800::numeric, null::numeric, false, '/sadnice/ruza-stablasica-papageno.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Ruža Stablašica Lili Marlen', 'sadnice-ruza-stablasica-lili-marlen', 'Sadnice Ruža Stablašica Lili Marlen (Lili Marlene) – Plameno-Crveni Cvetni Slapovi, Neprekidno Cvetanje i Neprikosnovena Elegancija

Ruža stablašica Lili Marlen (Lili Marlene) predstavlja pravu klasiku u svetu ukrasnih ruža. Formirana na snažnom stablu visine 90–100 cm, ova sorta pleni svojim bogatim, baršunasto-crvenim cvetovima koji izbijaju u obliku bujne, raskošne loptaste krunice prepune pupoljaka.

Ova sorta je svetski poznata po svojoj izuzetnoj otpornosti, jarkim cvetovima koji ne blede na jakom letnjem suncu i sposobnosti da obezbedi spektakularan vizuelni efekat. Zbog svoje visoke forme stablašice, idealna je kao centralni ukras u cvetnim lejama, uz staze i ulazne prilaze, ali i posađena u velikim dekorativnim saksijama na terasama i verandama.

Zašto Odabrati Sadnicu Ruže Stablašice Lili Marlen?

• Intenzivna Baršunasto-Crvena Boja: Cvetovi plene vatrenom, tamnocrvenom nijansom koja zadržava svoj sjaj i lepitu tokom celog perioda cvetanja.
• Bogati Grozdasti Cvetni Slapovi: Formira izuzetno gustu krunicu sa velikim brojem cvetova na svakoj grani, pružajući efekat živog cvetnog bujeta na štapu.
• Neprekidno Cvetanje: Cveta neumorno u talasima od kasnog proleća pa sve do prvih jesenjih mrazeva (od maja do novembra).
• Visoka Otpornost na Vremenske Uslove: Odlikuje se izuzetnom otpornošću na sunce, kišu, mraz i uobičajene gljivične bolesti ruža.
• Idealan Ukras za Bašte i Saksije: Unosi visinu, eleganciju i raskošne crvene tonove u svaki baštenski ili popločani prostor.

Karakteristike Sorte i Uzgoja

• Vreme Cvetanja: Od maja do prvih jesenjih mrazeva (stalnocvetajuća)
• Visina Stabljike / Krunice: Kalemljena na visini oko 90 cm – 100 cm + bujna loptasta krunica
• Boja Cvetova: Vatreno baršunasto-crvena
• Položaj: Puno sunce do blaga polusenka (na suncu daje najintenzivnije cvetanje)
• Zemljište: Plodno, rastresito i dobro drenažno zemljište bogato humusom

Cvetanje u periodu od aprila do septembra.

Obavezna zaštita od bolesti, plemenjače, kao i insekata.

Prskanje svakih 20 dana.

Otporna je na mraz ali se u retkim slučajevima krošnja mora zaštititi, najbolje agrilnom folijom, ako nemate i obična plastična vreća može da posluži.

Sve svetlozelene listove ispod kalemova skidaje makazama.

Rezanje u jesen.', 'ruze-stablasice', 800::numeric, null::numeric, false, '/sadnice/sadnice-ruza-stablasica-lili-marlen.webp', null, '{}'::text[], 'in_stock')
) as v(name, slug, description, category_slug, price, sale_price, price_on_request, image_url, hover_image_url, gallery_urls, stock_status)
join public.categories c on c.slug = v.category_slug
on conflict (slug) do nothing;

commit;
