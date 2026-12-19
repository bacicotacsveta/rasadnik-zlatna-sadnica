-- =====================================================================
-- Rasadnik Zlatna Sadnica — sadnice, deo 5 (161–200 od 219)
-- Generisano: node scripts/import-katalog.mjs (ne menjati ručno).
-- Nalepi CEO fajl u Supabase → SQL Editor → Run. Pokreće se POSLE schema.sql,
-- redom: 1-kategorije, pa 2, 3… (sadnice). Bezbedno je pokrenuti više puta:
-- postojeće sadnice (po slug-u) se ne diraju.
-- =====================================================================
begin;

insert into public.plants (name, slug, description, category_id, price, sale_price, price_on_request, image_url, hover_image_url, gallery_urls, stock_status, is_active)
select v.name, v.slug, v.description, c.id, v.price, v.sale_price, v.price_on_request, v.image_url, v.hover_image_url, v.gallery_urls, v.stock_status::public.stock_status, true
from (values
  ('Sadnice Visterije (Plava Kiša)', 'sadnice-visterije-plava-kisa', '## Sadnice Visterije (Plava Kiša) – wisteria sinensis je listopadna penjačica koja može dostići visinu 4-8 m, a širinu 2-4 m. Cveta već početkom maja meseca mirisnim cvetovima ljubičaste boje koji se nalaze u grozdovima. Sadimo je radi pokrivanja ograda ili nekih neuglednih zidnih površina. Orezuje se nakon cvetanja. Možemo da je oblikujemo i u malo stablo tako što ćemo, dok je biljka još mlada, isprepletati grane i vezati ih.

Wisteriji, plavoj kiši kao puzavici je neophodan oslonac za rast i razvoj u vidu ograde, pergole ili neke druge vrste potpore. Interesantno je da se stablo plave kiše uvek obmotava oko oslonca u smeru kazaljke na satu. Kako vrsta ima izuzetno jak i razvijen korenov sistem, vrlo je važno voditi računa da se sadnja ne vrši pored zida stambenih građevina jer u nekom trenutku svog razvoja može oštetiti temelje. Ova dugovečna vrsta koja može da živi i više od 100 godina je poznata kao simbol ljubavi i strpljenja. Iztuzetno je pogodna za ozelenjavanje u gradskim uslovima sredine jer je tolerantna na na visoke i niske temperature, na polusenovite položaje i različite tipove zemljišta kao i na gradske uslove sredine.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'bastensko-cvece', 600::numeric, null::numeric, false, '/sadnice/sadnice-visterije-plava-kisa.webp', '/sadnice/sadnice-visterije-plava-kisa-2.webp', array['/sadnice/sadnice-visterije-plava-kisa-2.webp']::text[], 'in_stock'),
  ('Papaya', 'papaya', 'Biljka je vrlo lagana za uzgoj. Preko zime je poželjno držati u kući. Tokom leta može biti posađena u vrt.

Papaja je tropska voćka poreklom iz Centralne Amerike, njemom ukusu i mirisu divio se još slavni Kristofer Kolumbo koji ju je proglasio “hranom anđela”.

Pored toga što je izuzetno ukusna, papaja je i vrlo zdrava. Enzim iz papaje, poznatiji kao papain, pomaže u razgradnji proteina iz hrane. Bogata je antioksidativnim hranljivim materijama kao što su karoteni, flavonoidi, magnezijum i vitamin C. Poznata je po svom blagotvornom dejstvu na kardiovaskularni i digestivni trakt.

Možete je jesti u svežem stanju poput dinje ili da je zajedno sa drugim voćem koristite za pripremu voćnih salata.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'tropsko-i-egzoticno-voce', 1200::numeric, null::numeric, false, '/sadnice/papaya.webp', null, '{}'::text[], 'out_of_stock'),
  ('Sadnice Marakuje-Passiflora', 'marakuja-passiflora', 'Zimzelena penjačica – marakuja, naravno zahteva mnogo svetlosti, a tokom leta, potrebno je intenzivno zalivanje svakog drugog dana. Zalivanje zimi, tokom mirovanja biljke na oko 5°C, dovoljno je na 7 do 10 dana. Ako biljku oprašuju pčele, očekujte ukusne jestive plodove sa finom aromom.

Ovo egzotično voće se komercijalno uzgaja zbog ploda. Njeno gajenje je moguće u predelima gde nema mrazeva: Najuspešniji uzgoj i najveći prinos, ostvaruju se u sledećim zemljama: Indija, Šri Lanka, Novi Zeland, Kolumbija, Ekvador, Indonezija, Australija, Peru, Kalifornija, Haiti, Havaji, istočna Afrika, Meksiko, Karibi, Brazil, Izrael, Kostarika i Južna Afrika.

## Plod marakuje

Oblik ploda marakuje je okrugao ili ovalan a boja varira od žute pa do tamnoljubičaste kad sazri.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'tropsko-i-egzoticno-voce', 1200::numeric, null::numeric, false, '/sadnice/marakuja-passiflora.webp', null, '{}'::text[], 'out_of_stock'),
  ('Sadnice Urmina palma', 'urmina-palma', 'Iz semenki se mogu dobiti mlade biljčice, koje sporo rastu prve dve-tri godine, ali zato posle daju fenomenalan tropski izgled našim dvorištima i terasama preko leta, kao i prostorijama gde se drže zimi. Nisu zahtevne biljke, preko leta vole direktno sunce i traže mnogo vode, a u toku zime mogu biti u nezagrejanim prostorijama gde temperatura ne ide mnogo u minus.

Mlade biljke su osetljivije na niske temperature od odraslih, koje izdrže i temperaturu od – 4°C. Preporučljivo je svaku semenku posejati u posebnu posudu, može i saksija ili čaša od jogurta, s korenom okrenutim nadole, pazeći da ga ne oštetite. Zemlja u kojoj treba da bude je mešavina peska i obične zemlje ili zemlja za kaktuse.

Mlade palmice su veoma osetljive na presađivanje i ako im se koren i najmanje ošteti – biljčice propadaju. Korenov sistem je kod palmi vrlo veliki i bukvalno ispunjava celu saksiju, pa se seju u manje posude, a presađuju postepeno povećavajući saksije, jer ako se mlada palmica posadi u veliku saksiju, nadzemni deo će mirovati, a razvijaće se samo koren. Iznose se u martu čim prođe opasnost od mraza i napolju budu do prvih mrazeva. Naravno, potrebno im je što više sunca i toplote.

Dok je sunčano i toplo, treba im što više vode, a kada dođe jesen, treba ih uneti negde gde ne mrzne. Preko zime se zalivaju pomalo, tek da im se ne rasuši zemlja (jednom u 15-20 dana). Kada primetite da palma „izlazi” iz saksije, tada je vreme za presađivanje – koren je ispunio kontejner. U stvari, najbolje je presaditi je u proleće. Vodite računa o tome da nije na promaji jer je veoma osetljiva kao mala palma i nemojte da preterujete u zalivanju!

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'bastensko-cvece', 600::numeric, null::numeric, false, '/sadnice/urmina-palma.webp', null, '{}'::text[], 'out_of_stock'),
  ('Sadnice Vodena Palma', 'sadnice-vodena-palma', 'Sadnice Vodena Palma (Cyperus alternifolius) – Egzotični Tropski Pečat za Vaš Dom, Terasu i Vodene Bašte

Sadnice Vodena Palma (ciperus) je jedna od najatraktivnijih i najzahvalnijih dekorativnih biljaka, poznata po svojim karakterističnim lepezastim kišobrančićima na vrhovima dugih, elegantnih stabljika. Ova biljka unosi autentičan tropski ambijent u svaki prostor, a zbog svoje ljubavi prema vodi i vlažnim staništima predstavlja savršen izbor za dekoraciju enterijera, natkrivenih terasa, ali i za obrubljivanje dvorišnih jezera i fontana.

Ako tražite biljku koja brzo napreduje, ne zahteva komplikovanu negu i kojoj je praktično nemoguće sipati „previše vode“, vodena palma je nepogrešiv izbor.

Zašto Odabrati Sadnice Vodena Palma?

• Prepoznatljiv Egzotičan Izgled: Formira guste žbunove sa prelepim lisnatim „rozetama“ koje podsećaju na mini palme.
• Nezahtevna za Zalivanje: Jedna od retkih biljaka kod koje koren može (i treba) stalno da stoji u vodi, što je čini idealnom za one koji često „prezale“ cveće.
• Brz Rast i Bujnost: Izuzetno brzo izbija nove stabljike iz korena i u kratkom roku formira raskošnu zelenu masu.
• Višestruka Primena: Savršeno uspeva kao sobna biljka, ukras za terase i balkone, ali i kao dekorativna vodena biljka za dvorišna jezerca i fontane tokom toplijeg dela godine.
• Prirodni Prečišćivač i Ovlaživač: U enterijeru deluje kao prirodni ovlaživač vazduha jer transpiracijom oslobađa veliku količinu vlage.

Karakteristike Biljke i Uzgoja sadnice vodena Palma

• Visina Rasta: 80 cm – 150 cm
• Položaj: Dosta svetlosti (svetla mesta bez direktnog, pržećeg polednevnog sunca)
• Potreba za Vodom: Izuzetno visoka – Tacna ili podložak saksije uvek moraju imati vodu
• Temperatura: Voli toplotu (preko zime se unosi u zatvoreno gde temperatura ne pada ispod 10°C)
• Presađivanje: Lako se deli i presađuje u proleće kada koren ispuni saksiju

Za uzgoj vodene palme kao sobne biljke, obezbedite joj vlažne, tople uslove. Dobro mesto za gajenje vodene plame je čak i akvarijum. Vodena palma potiče iz močvara Madagaskara. Obalske biljke dobro uspevaju u močvarnim uslovima, ili čak sa korenom potpuno potopljenim u vodu.

U idealnim uslovima, centralni deo ‘kišobrana’ vaše palme, imaće puno malih cvetova.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'bastensko-cvece', 500::numeric, null::numeric, false, '/sadnice/sadnice-vodena-palma.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Pampas trave', 'sadnice-pampas-trave', 'Pampas trava visina sadnica 70cm.

## Karakteristike:

Sadnice Pampas trave, latinski naziv Cortaderia selloana, poreklom je iz Južne Amerike i istočne Azije. Kako raste ova veličanstvena trava pravi visok busen, čija širina iznosi 2,5m. Njeno cvetno stablo završava se metlicom u boji u zavisnosti od vrste. Metlica pampas trave je dužine do 40 do 50 cm. Postoje sorte sa belim metlicama, to su ove pomenute, a sorte sa rozim metlicama su nešto nižeg rasta. Nežno rozim cvetovima cveta sorta pod nazivom Cortaderia selloana rosea. Listovi koji takođe krase ovu biljku su dužine jednog metra, uski su i zelene boje.

Cvetanje egzotične ukrasne trave počinje na jesen. Ona nije zahtevna biljka za uzgoj, kao i svaka trava. Pampas trava je močvarna biljka, što znači da zahteva dosta vode. Sastav zemlje na kojoj raste nije toliko bitan, ali naravno svakako će se bolje razvijati na plodnom zemljištu. Biljka će na proleće krenuti iz korena, tačnije izbiće iz zemlje.

Sadnja pampas trave

Ova ukasna trava sadi se iz semena ili se može razmnožiti njenim deljenjem. Ova radnja sejenja vrši se od kraja zime pa sve do juna. Mnogo je preporučljivije razmnožavanje deljenjem , iz razloga što njeno seme baš brzo gubi na klijavosti. Seme se samo treba utisnuti u zemlju, nema potrebe prekriti ga istom. Isto tako umesto zalivanja potrebno je upotrebiti metodu prskanja. Dok ne niknu prve klice najbolje bi bilo čuvati ih na temperaturi oko 22 stepena.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'bastensko-cvece', 700::numeric, null::numeric, false, '/sadnice/sadnice-pampas-trave.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Grcki Liander', 'sadnice-grcki-liander', 'Sadnice Grcki Liander je višegodišnja biljka iz porodice Asclepiadaceae. Može se uzgajati i u teglama i na otvorenom, s time da naravno na otvorenom puno bolje uspeva radi bolje dostupnosti korenu svih potrebnih hranjivih materija za rast. Voli sunčan položaj i dosta zalivanja. U kontinentalnim krajevima ne može prezimeti napolju, stoga se zimi unosi (npr. podrum) ili se drže u grejanim prostorijama s dovoljno svetlosti.

Grcki lijander je izuzetno dekorativna biljka pogodna za uzgoj u saksiji kao i drugi lijandri.Za razliku od drugih lijandra koji se razmnozavaju reznicama ovaj se razmnozava semenom.Biljka je visegodisnja ako se preko zime cuva u zatvorenoj prostoriji,inace nepodnosi veliku hladnocu,mraz i zimu.Biljka je ista kao sto vidite na slici.Preko zime saksija sa ovom biljkom mora ici u zatvoren prostor. Seje se u aprilu ili martu a već prve godine ceta.

Kolicina 15 semenki – seme prekriti svega par milimetra sa zemljom – uprvo posejati u čaše da se izvede rasad

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'bastensko-cvece', 500::numeric, null::numeric, false, '/sadnice/sadnice-grcki-liander.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Hibiskusa', 'sadnice-hibiskusa', 'Hibiskus je višegodišnja biljka poreklom iz Kine i Indije. Pripada porodici slezova Malvaceae, pa se zato često naziva i kineska ili slezova ruža.

Tačan datum dolaska na evropsko tlo nije poznat. Smatra se da je to bilo tokom 1731. godine. Odnosno, nakon povratka biologa sa istraživačkih radova iz Azije.

Hibiskus je poznat po krupnim cvetovima veličine dlana, sa širokim laticama i istaknutim prašnicima. Iako cvetovi nemaju nikakav miris svojim raskošnim izgledom i jarkim žutim, ružičastim, crvenim, narandžastim, belim, pa i višebojnim nijansama privlače pažnju gde god se nađu.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'bastensko-cvece', 600::numeric, null::numeric, false, '/sadnice/sadnice-hibiskusa.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Lijandera Rozi', 'adnice-lijandera', 'Nerium oleander – lijander je žbun/malo drvo koje je idealno kao ukrasna biljka. Cveta od juna do oktobra i preferira dobro drenirano zemljište. Ne može da raste u senci i može da toleriše blaži oblik suše.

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

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'bastensko-cvece', 500::numeric, null::numeric, false, '/sadnice/adnice-lijandera.webp', '/sadnice/adnice-lijandera-2.webp', array['/sadnice/adnice-lijandera-2.webp']::text[], 'in_stock'),
  ('Jerusalimska tresnja sadnice', 'jerusalimska-tresnja-sadnice', 'Ovo drvce mozemo nabaviti pod najrazlicitijim imenima: japanska ukrasna tresnja, ukrasna mandarina, narandza, papricica, ukrasni paradajz…

Jerusalimska tresnja sadnice pripada porodici solanum zajedno sa paradajzom, patlidzanom, krompirom, pa otuda sigurno i zabuna oko imena.

Zovu ga jos i ‘ Bozicno drvce’ , jer se moze okititi bobicama upravo u vreme Bozicnih praznika. Visegodisnja je biljka, potice iz Juzne Amerike. U Evropu je stigla iz Brazila u 17. veku.

Moze se uzgajati kao drvce, ali i kao grm, ukoliko joj u doba rasta zakidamo vrsne stabljike, ukoliko je kao mladu biljku ‘ pinciramo’ .

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'bastensko-cvece', 500::numeric, null::numeric, false, '/sadnice/jerusalimska-tresnja-sadnice.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Indijski Jorgovan Crveni', 'sadnice-indijski-jorgovan', '## Sadnice Indijski Jorgovan

“Lagerstroemia indica”, ili kako je u narodu još zovu indijski jorgovan, je jedan od najatraktivnijih ukrasa bašte. U pitanju je listopadna žbunasta biljka ili drvo poreklom iz Kine, Japana i severne Australije koja može da izraste do osam metara, a u našim uslovima tri do četiri metra.

Ima veoma dekorativno stablo neobičnih boja. Kora je izuzetno dekorativna, veoma glatka i u osnovi bež boje, po kojoj su razlivene zelenkasta i crvenkasta, i prošarana tamnobraon linijama nepravilnog oblika, pa deluje kao da raste bez kore!

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'ukrasno-drvece', 1800::numeric, 1500::numeric, false, '/sadnice/sadnice-indijski-jorgovan.webp', '/sadnice/sadnice-indijski-jorgovan-2.webp', array['/sadnice/sadnice-indijski-jorgovan-2.webp']::text[], 'in_stock'),
  ('Sadnice Lavande', 'sadnice-lavande', 'Sadnice Lavande

## Sadnice Lavande

## Lavanda je vrlo omiljena ukrasna biljka, a sve se više gaji i plantažno. Nema velikih zahteva u pogledu kvaliteta zemljišta, gajenje joj je vrlo ekonomično, a može poslužiti i kao dobra ispaša za pčele.

## Ime lavanda potiče od latinske reči lavare, što znači kupati se, a objašnjava osnovnu namenu suvog cveta i lavandina, eteričnog ulja.

Eterično ulje prave lavande upotrebljava se za proizvodnju parfema i kolonjske vode.

Za proizvodnju sapuna upotrebljava se jeftinije eterično ulje hibridne lavande. Lekovito svojstvo lavande sastoji se u smanjenju psihičke napetosti pri migreni i neuralgiji. Ublažava grčeve i pomaže u zaceljivanju rana.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'bastensko-cvece', 300::numeric, null::numeric, false, '/sadnice/sadnice-lavande.webp', '/sadnice/sadnice-lavande-2.webp', array['/sadnice/sadnice-lavande-2.webp']::text[], 'in_stock'),
  ('Sadnice Kruške Kaluđerka', 'sadnice-kruske-kaludjerka', 'Plodovi su krupni (250g), izduženo konusnog oblika.

Meso je čvrsto, slatko, sočno. Izuzetno je rodna i delimično otporna na bolesti.

Dozrevanje: Kraj septembra.

Sadnice Kruške Kaluđerka je veoma stara autohtona sorta kruške. Kod nas je ima gotovo svako dvorište.

Sadnice Kruške – U Srbiji je gajenje kruške dosta rasprostranjeno. Kruška, posle šljive i jabuke spada u najzastupljeniju voćnu vrstu u Srbiji. Kruška je voćka koja se gaji odmah iza jabuke i šljive.

Ona spada u grupu rentabilnih voćaka. Proizvodnja kruške u našoj zemlji još uvek je deficitarna, pa se redovno postižu dobre cene. Troškovi podizanja zasada kruške, kao i redovna proizvodnja, znatno su niže nego kod jabuke. Uložena sredstva u podizanju zasada kruške, mogu se vratiti za 5-7 godina.

Voćnjaci pod sadnicama kruške najbolje uspevaju na nadmorskoj visini do 400m, a kruška se uspešno gaji i do 1200m nadmorske visine.

Sadnice voća kruške ne podnose velike hladnoće. Niske zimske temperature (ispod -25°C) mogu da izazovu izmrzavanje.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-kruske', 250::numeric, null::numeric, false, '/sadnice/sadnice-kruske-kaludjerka.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Kruske Viljamova žuta', 'sadnice-kruske-viljamova-zuta', 'Plod krupan (200g) nepravilno izduženog oblika.

Meso slatko, muskatnog mirisa, odličnog kvaliteta.

Dozrevanje: Kraj avgusta.

## Sadnice Kruske Viljamova žuta

Sadnice Kruske Viljamova žuta je poreklom iz Engleske. Ima odličnu adaptivnost, rodnost i odličan kvalitetom ploda, smatra se nezamenjivom sortom. Savremenom tehnologijom skladištenja njena potrošnja se može produžiti i do 5 meseci. Koristi se kao stono voće, a isto tako i za sve vrste prerade, naročito za proizvodnju rakije. Bere se u drugoj polovini avgusta. Plod je srednje krupan do krupan s neravninama na površini, temeljne zelenkaste boje koja s vremenom prelazi u zlatnožutu s laganim crvenilom na osunčanoj strani, meso je vrlo sočno, topi se u ustima, specifične muškatne arome, jako izraženog ugodnog okusa. Za podlogu se koristi Dunja MA + kaludjerka, Dunja BA29 i divlja kruška.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-kruske', 250::numeric, null::numeric, false, '/sadnice/sadnice-kruske-viljamova-zuta.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Kruske -Viljamova crvena', 'sadnice-kruske-viljamova-crvena', 'Krupan plod (200g) crvene boje

Meso slabijeg kvaliteta od žute Viljamovke

Dozrevanje: Kraj avgusta.

Sadnice Kruske -Viljamova Crvena plod je približnog oblika i veličine kao u standardne sorte Vilijamovke s tim što je cela površina pokožice prekrivena lepom crvenom bojom i što ima malo slabiji kvalitet mesa od standardne Vilijamovke. Stiže 2 do 3 dana posle standardne Vilijamovke. Osobine stabla su takodje iste kao kod standardne Vilijamovke. Crvena Vilijamovka je nastala od standardne Vilijamovke spontanom mutacijom pupoljka. Dosta je tražena na tržištu, ali nije za veće zasade, jer joj se često gubi crvena boja ploda. Podloge i oprašivai su isti kao kod standardne Vilijamovke.

Dostupno na podlozi: Divlja kruška, Dunja BA29 (Provansalska) i Dunja MA.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-kruske', 250::numeric, null::numeric, false, '/sadnice/sadnice-kruske-viljamova-crvena.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Kruske-Santa Marija', 'sadnice-kruske-santa-marija', 'Sadnice Kruške-Santa Marija (Santa Maria) – Izuzetno Krupni, Sočni Plodovi i Prvoklasni Letnji Prinos

Sadnice Kruške-Santa Marija je jedna od najcenjenijih i najzastupljenijih letnjih sorti kruške u našim voćnjacima. Prepoznatljiva je po izuzetno krupnim, gladkim plodovima pravilnog kruškastog oblika, sa svetlozelenom do žućkastom pokožicom koja na sunčanoj strani dobija prelepo, nežno crveno rumenilo.

Zbog svog rano-letnjeg dospeda, bogatog prinosa i plodova izuzetne sočnosti, Santa Marija predstavlja nepogrešiv izbor za sveže osveženje u toplim danima, ali i veoma profitabilnu sortu za komercijalni uzgoj i brzu prodaju na tržištu.

Zašto Odabrati Sadnice Kruške Santa Marija?

• Krupni i Atraktivni Plodovi: Formira izuzetno krupne plodove (često od 200 g do 250 g) veoma lepog oblika i privlačne zlatno-crvene boje.
• Sočno i Osvežavajuće Meso: Meso je belo, fino, topljivo, izuzetno sočno i slatko, sa blagim kiselinama koje daju osvežavajući ukus.
• Odlično Vreme Zrevanja: Sazreva u drugoj polovini avgusta, popunjavajući prazninu na tržištu pre glavnog talasa kasnih sorti.
• Rano Stupanje na Rod i Bujnost: Sadnice brzo prorode i donose redovne, stabilne i izuzetno obilne prinose svake godine.
• Dobra Transportabilnost: Plodovi se dobro drže na grani i uspešno podnose berbu, pakovanje i prevoz do prodajnih mesta.

Karakteristike Sorte i Uzgoja

• Vreme Zrevanja: Druga polovina avgusta (oko 10–15 dana pre Viljamovke)
• Težina Ploda: 200 g – 250 g
• Oprašivanje: Zahteva oprašivače (odlični oprašivači su Viljamovka, Karmen, Junsko Zlato, Košija)
• Podloga: Dunja MA / BA29 (za gušću sadnju) ili Divlja kruška (za bujnija stabla i posnija zemljišta)
• Otpornost: Dobro podnosi letnje vrućine; zahteva redovnu zaštitu od uobičajenih bolesti kruške

Plod mase oko 170g limunžute boje sa rumenilom na sunčanoj strani. Meso prijatnog ukusa. Dozrevanje: Polovina avgusta.

Sadnice Kruške Santa Marija poreklom je iz Italije. Stablo je bujno i dobro rađa.Cveta srednje kasno.

Plod ove kruške je srednje krupan, malo je spljoštenog oblika, zelene boje, a sa sunčane strane dobija crvenu boju. Meso ploda je sočno, mirišljavo, ali slabije ukusa zbog manje šećera koga ima ova kruška.

Sadnice Kruške – U Srbiji je gajenje kruške dosta rasprostranjeno. Kruška, posle šljive i jabuke spada u najzastupljeniju voćnu vrstu u Srbiji. Kruška je voćka koja se gaji odmah iza jabuke i šljive.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-kruske', 250::numeric, null::numeric, false, '/sadnice/sadnice-kruske-santa-marija.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Kruske-Butira', 'sadnice-kruske-butira', 'Plod srednje krupan (140g) pravilnog oblika. Meso sočno, slatkonakiselo i ukusno. Dozrevanje: Kraj jula.

Sadnice Kruške Butira (Rana Moretinijeva) su razvijene u Italiji 1956. godine kroz ukrštanje Villiam i Coscia.

Drvo sorte Butira je srednje jako energično i cveta srednje rano.

Plodovi Sadnice Kruške Butira su srednje veličine do veliki sa prosečnom težinom od 140 grama. Koža je glatka, tanka i sjajna, žuto-zelene boje u osnovi, prekrivene svetlo crvenom rumenilom na sunčanoj strani. Iznad toga koža je pokrivena malim i blago različitim tačkama.

Meso ploda Butira kruške je čvrsto, beličasto i sočno, slatko kiselog ukusa i veoma prijatne arome. Butira se smatra visokokvalitetnom desertnom krušom, a pored toga što se konzumira sveža, nalazi se u mnogim kulinarskim receptima.

Može se skladištiti u hladnjači do mesec dana.

Dobar oprašivač za Butiru je Junska Lepotica. Sazreva krajem jula ili početkom avgusta meseca.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-kruske', 250::numeric, null::numeric, false, '/sadnice/sadnice-kruske-butira.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Kruske-Abate Fetel', 'sadnice-kruske-abate-fetel', 'Plodovi krupni (170–220g), izduženo konusnog oblika, u punoj zrelosti žute boje. Meso sočno, meko, srednje topivo, slatkonakiselog ukusa. Dozrevanje: Kraj septembra.

Sadnice Kruske-Abate Fetel – U Srbiji je gajenje kruške dosta rasprostranjeno. Kruška, posle šljive i jabuke spada u najzastupljeniju voćnu vrstu u Srbiji. Kruška je voćka koja se gaji odmah iza jabuke i šljive.

Ona spada u grupu rentabilnih voćaka. Proizvodnja kruške u našoj zemlji još uvek je deficitarna, pa se redovno postižu dobre cene. Troškovi podizanja zasada kruške, kao i redovna proizvodnja, znatno su niže nego kod jabuke. Uložena sredstva u podizanju zasada kruške, mogu se vratiti za 5-7 godina.

Voćnjaci pod sadnicama kruške najbolje uspevaju na nadmorskoj visini do 400m, a kruška se uspešno gaji i do 1200m nadmorske visine.

Sadnice voća kruške ne podnose velike hladnoće. Niske zimske temperature (ispod -25°C) mogu da izazovu izmrzavanje.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-kruske', 250::numeric, null::numeric, false, '/sadnice/sadnice-kruske-abate-fetel.webp', '/sadnice/sadnice-kruske-abate-fetel-2.webp', array['/sadnice/sadnice-kruske-abate-fetel-2.webp']::text[], 'in_stock'),
  ('Sadnice Kruske-Junska lepotica', 'sadnice-kruske-junska-lepotica', 'Plod mase oko 60g, boja sa sunčane strane blago crvena. Meso nedovoljno sočno ali veoma ukusno. Osetljiva na mrazeve u cvetanju. Dozrevanje: Kraj juna.

Sadnice Kruske-Junska lepotica ova sorta kruške potiče iz Italije. Plod joj je malen, sitan, a izduženog oblika. Meso ploda je belo, slatko, ali po mišljenju mnogih nedovoljno sočno. Pokožica je svetlozelena, a pri svetlosti dobija crvenu nijansu. Cveta srednje rano, a sazreva krajem juna. Srednje bujnog je rasta, piramidalnog oblika. Rađa obilno, ali zbog osetljivosti na mrazeve može se desiti da ne rodi u oćekivanim količinama. Podloge za ovu sortu su Dunja MA i dunja BA-29. Njeni dobri oprašivači su Junsko zlato, Julska šarena, Kosija I Morteni.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-kruske', 250::numeric, null::numeric, false, '/sadnice/sadnice-kruske-junska-lepotica.webp', '/sadnice/sadnice-kruske-junska-lepotica-2.webp', array['/sadnice/sadnice-kruske-junska-lepotica-2.webp']::text[], 'in_stock'),
  ('Sadnice Kruske-Karmen', 'sadnice-kruske-karmen', 'Karmen je novija sorta kruške. Jedna je od najtraženijih i najpopularnijih sorti. Plodovi su veoma sočni i ukusni. Imaju izuzetnu otpornost i dobru skladišnu sposobnost.Sazreva polovinom avgusta.

Sadnice Kruške-Karmen (Carmen) – Moderna Rana Sorta Vrhunskog Izgleda i Izuzetne Slasti

Kruška Karmen je jedna od najpopularnijih i najtraženijih novijih italijanskih sorti kruške na našim prostorima. Prepoznatljiva po svojim atraktivnim, krupnim plodovima sa prelepim crvenim rumenilom na sunčanoj strani, ova sorta predstavlja pravu senzaciju u rano leto.

Zbog izuzetno ranog vremena zrevanja, odlične rodnosti i plodova koji dugotrajno zadržavaju svežinu i čvrstinu, Karmen je postala apsolutni favorit kako za porodične voćnjake, tako i za komercijalni uzgoj i brzi plasman na tržištu.

Zašto Odabrati Sadnice Kruške-Karmen?

• Atraktivan i Krupni Plod: Plodovi su krupni (180–220 g), pravilnog kruškastog oblika, žućkasto-zelene boje prekriveni jarkim crvenim rumenilom.
• Vrhunski Ukus i Sočnost: Meso je fino, sočno, topljivo u ustima, sa savršenim odnosom šećera i osvežavajućih kiselina.
• Rano Zrevanje: Sazreva krajem jula i početkom avgusta, popunjavajući prazninu na tržištu pre dolaska kasnijih sorti.
• Odlična Skladišna Svojstva: Za razliku od mnogih ranih sorti, Karmen se izuzetno dobro čuva u hladnjačama i dugo zadržava čvrstinu bez gubljenja kvaliteta.
• Rano Stupanje na Rod: Sadnice brzo prorode, daju redovne i veoma obilne prinose svake godine.

Karakteristike Sorte i Uzgoja

• Vreme Zrevanja: Kraj jula / početak avgusta (oko 15–20 dana pre Viljamovke)
• Težina Ploda: 180 g – 220 g
• Oprašivanje: Zahteva oprašivače (dobri oprašivači su Viljamovka, Santa Marija, Košija)
• Podloga: Dunja MA ili BA29 (za gušću sadnju) ili Divlja kruška (za bujnija stabla i skromnija zemljišta)
• Otpornost: Dobro podnosi transport i rukovanje; umereno otporna na uobičajene bolesti

Karmen je novija sorta kruške i jedna je od najboljih. Stablo je veoma bujno, i odlične rodnosti. Jedna je od najtraženijih i najpopularnijih sorti za sadnju velikih zasada poslednjih godina. Njeni plodovi su veoma sočni i ukusni. Imaju izuzetnu otpornost i dobru skladišnu sposobnost – mogu se čuvati i do 2 meseca u hladnjačama. Sazreva polovinom avgusta. Stablo je veoma bujno, odlične rodnosti. Podloga koju preporučujemo je BA-29.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-kruske', 250::numeric, null::numeric, false, '/sadnice/sadnice-kruske-karmen.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Jabuke-Granny Smith', 'granny-smith', 'Plod krupan (200g), zelene boje. Meso čvrsto, osvežavajuće. Otporna na mrazeve, plamenjaču, udare grada. Osetljiva na viruse. Dozrevanje: Polovina oktobra.

Jabuka Greni Smit sazreva u drugoj polovini oktobra meseca. Plod je krupan, zarubljenokupast, pokožica debela, čvrsta, zelena sa krupnim belim tačkama. Meso je čvrsto, hrskavo, sočno, beličasto, slatko nakiselo, osvežavajuće slabe arome, osrednjeg kvaliteta. Stablo srednje bujno do bujno. Cveta kasno i dugo i ima veoma dug period vegetacije. Otporna sorta na mrazeve. Pogodna za zasnivanje gustih zasada, gde rano prorodi i rađa veoma dobro i redovno. Diploidna je sorta i dobar oprašivač, a nju oprašuju: Crveni i Zlatni delišes, Ajdared.

Dostupno na podlozi: M9, M26 i MM106.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-jabuke', 250::numeric, 200::numeric, false, '/sadnice/granny-smith.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Jabuke-Red chief', 'red-chief', 'Klon crvenog delišesa vrlo lepe boje i arome. Sve se više sadi. Dozrevanje: Kraj septembra.

Karakteristika ploda voćne sadnice jabuke red chief je vrlo iždužen plod, jednake pokrivenosti atraktivnom crvenom bojom. Meso ploda je zelenkasto belo, hrskavo veoma prijatnog ukusa. Bere se sredinom oktobra. Podloga: M-9 M-26 MM-106

Plod ove jabuke je krupan do vrlo krupan. Meso ploda je žuto, pokriveno crvenom bojom koja u punoj zrelosti dostiže tamno crvenu boju. Ukusna je i sočna, slatka i aromatična sorta sadnica jabuke.

Za nju je karakteristično da je plod jabuke vrlo izduženog oblika i jednako pokriven vrlo atraktivnom crvenom bojom.

Kanadski naučnici otkrili su da ova jabuka sardži znatno više antioksidanata nego druge sorte. Cveta srednje rano i kratko.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-jabuke', 250::numeric, null::numeric, false, '/sadnice/red-chief.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Jabuke-Ajdared', 'sadnice-jabuke-ajdared', 'Plod krupan, loptastokolačast. Meso čvrsto, vinastokiselo, odležavanjem dobija na ukusu. Osetljiva na mraz i pepelnicu. Otporna na čađavu krastavost. Dozrevanje: Sredina septembra.

Sadnice Jabuke-Ajdared – Cvet je relativno osetljiv prema poznim mrazevima. Ajdared rano prorodi i rađa obilno i uredno. Vrlo je rodna sorta, svake godine formira veliki broj rodnih elemenata, pa zahteva oštriju rezidbu, tj. uklanjanje starog i odrođenog rodnog drveta.

Pokožica je dosta debela, čvrsta, glatka, elastična, a osnovna bledo zelena boja najvećim delom je prekrivena jarkim crvenilom. Na plodovima koji se nalaze u unutrašnjosti krune, dopunsko je crvenilo slabo izraženo. Meso je beličasto, čvrsto, sočno, nakiselo, osrednjeg kvaliteta.

Otporna je na čađavu krastavost, srednje osetljiva na plamenjaču, a osetljiva na pepelnicu.

Dobro oprašivanje postiže se sortama Ričared, Greni smit, Melroz, Čadel ,Koks, Oranž i Zlatni delišes. Plod dugo može da se čuva.

Sadnice Jabuke-Ajdared je sorta sadnica jabuke veoma pogodna za gajenje u gustim zasadima.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-jabuke', 250::numeric, null::numeric, false, '/sadnice/sadnice-jabuke-ajdared.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Jabuke-Zlatni delišes', 'sadnice-jabuke-zlatni-delises', 'Plod srednje krupan (120-200g) Meso žuto, slatko. Osetljiva na preparate na bazi S i Cu. Cvet otporan na mraz. Dozrevanje: Sredina septembra.

Stara američka sorta. Ima umereno bujno stablo sa velikom sposobnošću grananja. Rano prorodi, a zatim rađa veoma dobro. Može biti sklona alternativnom rađanju, posebno ako stabla imaju prevelik broj plodova, loše su ishranjena i nedovoljno snabdevena vodom. Dobro je oprašuju sorte Crveni Delišes, Ajdared, Greni Smit i Gala.

## Sadnice Jabuke-Zlatni delišes

Plod je veoma kvalitetan, slatkog ukusa. Međutim ima tanku pokožicu pa je osetljiv na uboje i pritiske. Pored toga, kod ove sorte sadnice Jabuke-Zlatni delišes česta je pojava rđaste prevlaka na plodovima, posebno ako se stabla gaje u neadekavtnim agroekološkim uslovima (veća vlažnost vazduha, magle, pojava niskih temperatura tokom porasta plodova i sl.). Zbog toga ovu sortu ne treba gajiti na lokacijama za koje je poznato da na njima plodovi dobijaju pojačano rđastu prevlaku. Rađeno je na klonskoj selekciji, pa su izdvojeni klonovi koji imaju manju pojavu rđaste prevlake na plodovima kao što su klon B ili klon Golden Reinders, koji se smatra najotpornijim na pojavu ovog poremećaja plodova.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-jabuke', 250::numeric, null::numeric, false, '/sadnice/sadnice-jabuke-zlatni-delises.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Jabuke-Crveni delišes', 'sadnice-jabuke-crveni-delises', 'Sadnice Jabuke-Crveni Delišes (Red Delicious) – Slatka Klasika, Intenzivno Crvena Boja i Neprikosnoven Prinos

Sadnice Jabuke-Crveni Delišes je jedna od najpoznatijih, najrasprostranjenijih i najtraženijih svetskih sorti jabuka. Prepoznatljiva po svojim karakterističnim, izduženim plodovima sa pet uočljivih rebara na vrhu i intenzivno crvenoj, sjajnoj pokožici, ova sorta predstavlja pravi simbol slatke i aromatične jabuke.

Zbog svog izuzetno privlačnog izgleda, visoke rodnosti i plodova koji se odlično čuvaju mesecima nakon berbe, Crveni Delišes je nepogrešiv izbor kako za porodične voćnjake, tako i za komercijalni uzgoj i plasman u trgovinama.

Zašto Odabrati Sadnice Jabuke-Crveni Delišes?

• Prepoznatljiv i Sladak Ukus: Plodovi imaju izuzetno slatko, sočno i hrskavo meso sa vrlo niskim sadržajem kiselina i prijatnom aromom.
• Vrhunski Izgled Ploda: Intenzivno crvena do bordo boja prekriva gotovo čitavu površinu ploda, dajući mu premijum izgled koji privlači kupce.
• Izuzetna Skladišna Svojstva: Plodovi se veoma dobro čuvaju u podrumima i hladnjačama, zadržavajući kvalitet i svežinu duboko u zimu i proleće.
• Visoka i Stabilna Rodnost: Redovno i obilno rađa svake godine uz primenu adekvatne pomotehnike i rezidbe.
• Odlična Otpornost na Transport: Čvrsta pokožica i meso omogućavaju lako pakovanje i prevoz bez oštećenja plodova.

Karakteristike Sorte i Uzgoja

• Vreme Zrevanja: Druga polovina septembra / početak oktobra
• Težina Ploda: 180 g – 250 g
• Boja Ploda i Mesa: Tamnocrvena do bordo / Meso žućkasto-belo, hrskavo i slatko
• Oprašivanje: Samosterilna sorta (zahteva oprašivače poput Zlatnog Delišesa, Greni Smita, Idareda ili Gala)
• Podloga: M9 (za intenzivne, gušće zasade) ili MM106 (za umereno bujna stabla i stabilniji koren)

Plodovi su krupni, izduženo – zarubljenokupasti, u potpunosti prekriveni tamnije crvenom bojom. Meso je čvrsto, sočno, slatko prijatnog ukusa. Dozrevanje: Sredina septembra.

Ništa nas ne podseća više na jesen nego slatka, hrskava i sočna jabuka Crveni delišes. Plodovi su vrlo krupni, meso ploda je žuto, pokriveno crvenom bojom koja u punoj zrelosti dostiže tamno crvenu boju.Ukusna je i sočna, slatka i aromatična. Kanadski naučnici otkrili su da ova jabuka sardži znatno više antioksidanata nego druge sorte. Cveta srednje rano i kratko, a sazreva krajem septembra.Podloge koje preporucujemo za ovu sortu su M-9, M-106. Dobri oprasivaci su Jonatan,Melroze,Zlatni delises,Akane I Greni smit. Klon ove sorte,takozvani Red-Cif,stvoren je u zelji da se dobije kvalitetniji I vizuelno lepsi plod

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-jabuke', 250::numeric, null::numeric, false, '/sadnice/sadnice-jabuke-crveni-delises.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Jabuke-Jona gold', 'jona-gold', 'Zimska sorta. Plodovi su krupni do vrlo krupni. Meso ploda srednje čvrsto, sočno, slatko, blago nakiselo. Može se čuvati do jula. Dozrevanje: Sredina septembra.

Sadnice Jabuke Jonagold – Jonagold jabuke po boji variraju od zelenkasto žute do roze narandžaste u zavisnosti od i temperature u kojoj se jabuke rastu. Koža je takođe pokrivena crvenim mrljama i vertikalnim linijama. Plod je veliki, meso je oštrog ukusa, sočno i kremno žuto u boji. Jonagoldova jabuka ima izbalansiran spoj sa ukusima svojih roditelja koji nude ukus sladoleda u Džonatanu i aromatičnom medu poput mirisa Zlatnog Delišesa. Plod je veoma dobrog ukusa,krupan i prugasto crvene boje, a meso vrlo sočno, aromatično, slatkonakiselo i kvalitetno.

Popularne desertne sadnice jabuke Jonagold može da se koriste u raznim slatkim preparatima. Jonagold jabuke su savršene za upotrebu u sosovima, konzervama i džemovima.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-jabuke', 250::numeric, null::numeric, false, '/sadnice/jona-gold.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Jabuke-Prim Ruž', 'sadnice-jabuke-prim-ruz', 'Plod srednje krupan, meso žućkasto, vinasto kiselasto. Otporna na č. krastavost, pepelnicu i plamenjaču. Dozrevanje: Kraj avgusta.

Sadnice Jabuke-Prim Ruž ova sorta je nastala u SAD-u 1958. godine kao rezultat projekta PRI disease resistant apple breeding program, tj projekat za stvaranje sorata otpornih na bolesti. Konkretno se radilo na stvaranju sorata otpornih na Čađavu krastavost (Venturia inaequalis).

Ukrštano je više sorata: Rome beauty, Melba, Golden delicious, Wealthy, kao i Malus floribunda crabapple. U početku je Prima bila veoma otporna na Čađavu krastavost, ali se vremenom ta otpornost smanjila mutacijom same bolesti.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-jabuke', 250::numeric, null::numeric, false, '/sadnice/sadnice-jabuke-prim-ruz.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Joste', 'sadnice-joste', 'U ponudi dvogodišnje sadnice Jošte u saksijama ili strečovanom busenu od 1-2 lit. visine od 40-60 cm.

Sadnice Joste je hibrid dobijen ukrštanjem crne ribizle (Ribes nigrum) i ogrozda (Ribes grossularia). Ova čudnovata voćka je preuzela sve dobre osobine crne ribizle i ogrozda. Sadrži veliku količinu vitamina i minerala, ukusne i zdrave plodove i odličnu otpornost na bolesti i štetočine. Jošta nema posebnih zahteva prema tipu zemljišta. Veoma dobro podnosi niske temperature ( i do – 40 ) ali je preporuka da se sadi na slabije osunčanim položajima. Široki dijapazon lekovitih svojstava jošte (lečenju malokrvnosti, popravljanje krvne slike, jačanju imuniteta…) kao i aromatični, ukusni plodovi svrstavaju joštu u voćke koje je poželjno imati u bašti.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'bobicasto-i-jagodicasto-voce', 300::numeric, null::numeric, false, '/sadnice/sadnice-joste.webp', null, '{}'::text[], 'in_stock'),
  ('Kalemljeni limun Mesečar', 'kalemljeni-limun-mesecar', 'Limun je zimzelena biljka koja osim što je zdrava za ishranu i što svojom dekorativnošću unosi vedrinu, ujedno i dezinfikuje vazduh u prostoriji u kojoj se nalazi. Gajenje limuna, kao i ostalih citrusa u domu nije teško. Cvetovi su beli, mirisni, a plodovi krupni. Zimi se zaliva na 10 dana, a leti svakodnevno, uz orošavanje.

Leti se iznosi napolje na osunčano mesto zaštićeno od promaje. Napolju može da ostane do početka jeseni, a obavezno pre prvih mrazeva treba ga uneti unutra.

Limun Mesečar cveta tri puta u toku godine i može se postići da u isto vreme ima i cvet, mladi plod i zreli plod. Plodovi su izduženi sa srednje debelom korom i izrazito kiseli.Pulpa je svetlije žute boje. Voli orezivanje i moze se formirati u prelepu ukrasnu biljku.

Sadnica je kalemljena, trogodišnja, visine 1.5m u saksiji prečnika 25cm.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'tropsko-i-egzoticno-voce', 3000::numeric, 2500::numeric, false, '/sadnice/kalemljeni-limun-mesecar.webp', '/sadnice/kalemljeni-limun-mesecar-2.webp', array['/sadnice/kalemljeni-limun-mesecar-2.webp', '/sadnice/kalemljeni-limun-mesecar-3.webp']::text[], 'in_stock'),
  ('Sadnice Mandarine', 'mandarina', 'Mandarina (Citrus –reticulata) u saksiji dostiže visinu 1-1.5 m. Bogata je lisnom masom listovi su joj kopljaste forme. Kao i svi citrusi tako i mandarina cveta u prolećnom periodu, nakon toga se formiraju mali zeleni plodovi (dosta dobro zameće plodove), koji u letnjem periodu rastu do jeseni.

Sadnice Mandarine u jesenjem periodu dolazi do sazrevanja plodova koji su narandžaste boje. Plod mandarine je ukusan, u sebi ima visoki procenat šećera i eteričnih ulja, što ukusu daje jednu specifičnu i karakterističnu aromu.

## Mandarina: Mirisna oaza u vašem domu

Ukoliko volite egzotično voće, a nemate prostora za veliki voćnjak, uzgoj mandarine u saksiji je idealno rešenje. Ove biljke nisu samo izvor vitamina, već i prelep estetski dodatak svakom enterijeru ili terasi, donoseći duh Mediterana i toplih krajeva gde uspeva tropsko voće.

## Saveti za kupovinu i cene

Danas su mandarina sadnice dostupnije nego ikada. Kupci se često informišu preko oglasa poput sadnice mandarine kako bi uporedili ponudu različitih rasadnika. Kada se analizira drvo mandarine cena, ona najviše zavisi od starosti biljke i toga da li se radi o standardnoj ili patuljastoj sorti. Na primer, patuljasta mandarina cena može biti nešto viša zbog njene specifične forme, dok je drvo mandarine u saksiji cena koju plaćate za već formiranu dekorativnu biljku.

## Cvetanje i nega

Mnoge hobiste zanima kada cveta mandarina – ovaj proces obično počinje u proleće, ispunjavajući prostor intenzivnim i prijatnim mirisom. Za manje stanove, mini mandarina u saksiji je savršen izbor jer zadržava kompaktan oblik, a pritom redovno rađa. Bez obzira na to koju vrstu odaberete, kvalitetne sadnice mandarine uz pravilnu prihranu i dovoljno svetlosti mogu godinama krasiti vaš dom.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'tropsko-i-egzoticno-voce', 3000::numeric, null::numeric, false, '/sadnice/mandarina.webp', '/sadnice/mandarina-2.webp', array['/sadnice/mandarina-2.webp']::text[], 'in_stock'),
  ('Sadnice Pistaća', 'sadnice-pistaca', '## Sadnice pistaća sorte Kerman. Pistaci sadnice su visine oko 90 cm lepo razvijene i spremne za sadnju.

Kako bi se postigle najbolje gajene osobine Sadnice Pistaća se kao ostale voćne vrste, preporučuje saditi kalemljenjem. Sadnju je najbolje obaviti u jesen, kako bi se do proleća mlada biljka mogla pripremiti i razviti koren.

Budući da se radi o dvopolnoj vrsti, potrebno je obratiti pažnju da se u zasadu stabla sa ženskim cvetovima, nalazi i stablo s muškim cvetovima kako bi se omogućilo oprašivanje.

„Muška“ i „ženska“ stabla mogu se razlikovati oblikom lista – „muški“ su listovi tamnozelene boje s duguljastim listićima, a „ženski“ svetlozeleni s velikim listićima.

• ## Izbor sorte: Prvo, trebate odabrati sortu pistacija koja je pogodna za vašu klimu i tlo. Neke sorte su otpornije na hladnoću, dok druge bolje uspevaju u toplijim klimatskim uslovima.
• ## Takođe, obratite pažnju na različite sorte koje mogu imati različite potrebe u pogledu oprašivanja.
• Izbor lokacije: Pistacija preferira suva i topla područja s dobrim drenažnim sistemom. Odaberite sunčano mesto koje je zaštićeno od jakih vetrova. Obratite pažnju na to da drvo pistacija može postati prilično visoko, pa im obezbedite dovoljno prostora za rast.
• Priprema zemljišta: Pre sadnje, pobrinite se da je zemljište dobro drenirano i bogato organskom materijom. Ako je potrebno, možete dodati kompost ili druga organska đubriva kako biste poboljšali plodnost zemljišta.
• Sadnja: Sadnice Pistaća obično se sade u jesen ili rano proleće. Iskopajte rupu koja je duboka i široka dovoljno da sadnica može komotno da se smesti. Postavite sadnicu u rupu, pažljivo raširite korenje i pokrijte ga zemljom. Pazite da ne pokopate stablo previše duboko.
• Zalivanje: Nakon sadnje, obilno zalijte sadnicu. Nakon toga, redovno zalijevajte u prvim nedeljama kako biste omogućili dobro ukorenjavanje. Kasnije, zalijevajte samo ako dođe do suše, jer pistacija podnosi sušne uslove.
• Nega: Održavajte prostor oko sadnice čistim od korova. Takođe, možete dodati sloj malča oko biljke kako biste zadržali vlagu i sprečili rast korova. Pravilno obrezivanje takođe može biti korisno za formiranje stabla.
• Oprašivanje: U zavisnosti od sorte, možda će vam biti potrebno da posadite više različitih sorti pistacija radi osiguranja adekvatnog oprašivanja i dobijanja plodova.
• Berba: Sadnice Pistaća obično sazreva u jesen. Plodovi će postati zreli i spremni za berbu kada ljuska postane smeđa i počne se odvajati od ploda.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Pogledajte celi asortiman sadnica Tropskog Voća.', 'tropsko-i-egzoticno-voce', 1200::numeric, null::numeric, false, '/sadnice/sadnice-pistaca.webp', '/sadnice/sadnice-pistaca-2.webp', array['/sadnice/sadnice-pistaca-2.webp']::text[], 'in_stock'),
  ('Sadnice Ruže Stablašice – Samba', 'samba', 'Kuglasta Stablašica je svakako kraljica bašte. Svojom specifičnošću, dekorativnošću i izuzetnom lepotom dominiraju svakim prostorom u kom se nađu. Mogu se saditi pojedinačno, u redovima ili u kombinaciji sa poleglim četinarima ili niskim šimširom, patuljastim ružama ili polijantama pri čemu stablašica zauzima centralnu poziciju. Veoma su pogodne za sadnju u vrtovima ali i u urbanim prostorima, u saksijama, na terasama, ispred reprezentativnih ulaza, lokala.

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

Širina krošnje oko 70cm, okrugle krošnje.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'ruze-stablasice', 800::numeric, null::numeric, false, '/sadnice/samba.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Ruže Stablašice -Monika', 'monika', 'Kuglasta Stablašica je svakako kraljica bašte. Svojom specifičnošću, dekorativnošću i izuzetnom lepotom dominiraju svakim prostorom u kom se nađu. Mogu se saditi pojedinačno, u redovima ili u kombinaciji sa poleglim četinarima ili niskim šimširom, patuljastim ružama ili polijantama pri čemu stablašica zauzima centralnu poziciju. Veoma su pogodne za sadnju u vrtovima ali i u urbanim prostorima, u saksijama, na terasama, ispred reprezentativnih ulaza, lokala.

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

Širina krošnje oko 70cm, okrugle krošnje.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice ruža čajevki se lepo uklapaju sa Ukrasnim drvećem u vašem dvoristu kod nas možete napraviti lepu kombinaciju.', 'ruze-stablasice', 800::numeric, null::numeric, false, '/sadnice/monika.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Smokve', 'sadnice-smokve', '## Sadnice Smokve je jedna od najstarijih kultiviranih voćnih vrsta na svetu i pripada porodici dudova (Moraceae). Plodovi smokve izuzetno su hranljivi kako u svežem tako i u sušenom stanju.

Dok su joj stari narodi pripisivali čak i lekovita svojstva. Arheološki nalazi pokazuju upotrebu ovih plodova kod naroda u razdoblju koje seže čak do 4000 godina nazad u istoriju.

Mladi izdanci smokve osetljivi su na niske temperature. Na našim prostorima najbolje uspeva ispod nadstrešnica i terase ili pored kuća koje se greju, zaklonjena od direktnih udara vetrova. Odlično uspeva i u većim saksijama.

Mi u našoj ponudi imamo smokvu sorte Petrovača. Smokva Petrovača spada u krupnije i ranije sorte, rađa dva puta godišnje, krajem juna i početkomseptembra. Plodovi su bele boje, sočnog mesa i kožice koja se lako ljušti. Prvi rod je krupniji i obilniji od drugog.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'bobicasto-i-jagodicasto-voce', 1000::numeric, null::numeric, false, '/sadnice/sadnice-smokve.webp', '/sadnice/sadnice-smokve-2.webp', array['/sadnice/sadnice-smokve-2.webp']::text[], 'in_stock'),
  ('Sadnice Jorgovan kalemljeni ljubičast', 'sadnice-jorgovan-kalemljeni-ljubicast', 'Šareni jorgovan Syringa vulgaris sensation – u ponudi dve godine stare sadnice kalemljenog šarenog jorgovana 80-100cm golog korena

## Opis:

Cvetovi šarenog jorgoavan su krupni, upečatljive tamno ljubičaste boje prošarane belim prugama. Za razliku od klasičnog jorgovana duže cveta i krupnijeg je cveta. Jorgovan može da izraste u manje drvo do 3 metra visine, orezivanjem možemo dobiti robustan žbun do 2 metra. Nije zahtavan za održavanje.

Sadnice Jorgovan kalemljeni ljubičast pripada familiji maslina i predstavlja manje listopadno drvo koje naraste oko 3m u visinu. Vrlo je interesantan i u formi visokih grmova. Šareni jorgovan je vrsta koja se vrlo lako uzgaja jer nema izuzetnih zahteva prema spoljašnjoj sredini. Voli vlažna ali dobro drenirana zemljišta i najbolje uspeva na plodnom, blago kiselom do alkalnom zemljištu. Jorgovan najbogatije cveta na osunčanim položajima mada dobro podnosi i polusenovita mesta.

Kalemljeni Šareni jorgovan se odlikuju produženim cvetanjam koje počinje s proleća i daje elegantnu notu pejzažima. Svojim bogatim belo ljubičastim cvastima daje impozantan izgled i prijatnu aromu savkom vrtu. Šareni jorgovan je vrlo je pogodan za isticanje pojedinih delova vrta ali se kosisti i kao samostalni grm ili u grupacijama sa drugim nižim rastinjem. Vrlo je pogodan za sadnju i u aromatičnim vrtovima zbog svojih mirisnih cvasti. U ponudi su vrlo kvalitetne kalemljene sadnice šarenog jorgovana visine oko 80-100 cm u saksijama od 2-3 litra.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'ukrasno-drvece', 1200::numeric, null::numeric, false, '/sadnice/sadnice-jorgovan-kalemljeni-ljubicast.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Nara (Punica granatum)', 'narpunica-granatum', '## Sadnice Nara – Kvalitetne, Rodne i Otporne Biljke za Vaš Voćnjak

U našoj ponudi nalaze se sadnice nara (Punica granatum) vrhunskog kvaliteta, gajene u kontrolisanim uslovima i prilagođene klimi Srbije. Naše sadnice potiču od zdravih, ispitivanih matičnih stabala, što obezbeđuje visoku rodnost, otpornost i dug vek trajanja.

Bilo da želite da zasadite samo nekoliko stabala u dvorištu ili da podignete ceo zasad, naše sadnice nara pružiće vam obilne prinose i izuzetno dekorativan izgled.

## 🌿 Osobine sadnica nara:

• Sortne i zdrave sadnice, spremne za sadnju
• Odlična prilagođenost kontinentalnoj i južnoj klimi Srbije
• Visoka otpornost na sušu i niske temperature
• Brz rast i bogat prinos
• Mogućnost sadnje u zemlji ili većim saksijama

## 🍎 Plod nara – simbol zdravlja i dugovečnosti

Nar je jedno od najzdravijih voća na svetu. Njegovi plodovi su bogati antioksidansima, vitaminima C i K, kao i polifenolima koji čuvaju srce, krvne sudove i imuni sistem.Zahvaljujući sočnim, slatko-kiselkastim zrnima, nar je idealan za svežu upotrebu, ceđenje soka, pravljenje sirupa, likera i džemova.

## 🌱 Uputstvo za sadnju i negu:

• Najbolje vreme za sadnju: jesen ili rano proleće
• Odaberite sunčano i zaklonjeno mesto
• Tlo treba biti rastresito i propusno, blago alkalno
• Razmak sadnje: 2,5–3 m između sadnica
• Redovno zalivanje u prvoj godini nakon sadnje

Prvi plodovi se očekuju već posle 2–3 godine, a maksimalan rod nar postiže između 5. i 7. godine.

## 💧 Prednosti kupovine naših sadnica nara:

✅ Garantovano zdrave i kvalitetne sadnice✅ Visoka otpornost na bolesti i vremenske uslove✅ Stručno savetovanje o sadnji i uzgoju✅ Mogućnost veleprodaje za veće zasade✅ Brza i sigurna dostava širom Srbije

## 🌸 Nar – ukras i zdravlje vašeg doma

Osim što daje plodove bogate vitaminima, nar je i izuzetno dekorativna biljka. Njegovi jarko crveni cvetovi i plodovi oplemenjuju svaki vrt ili dvorište.

Uložite u sadnice nara i uživajte u plodovima koje ste sami uzgojili – zdravo, isplativo i prirodno!

Nar je jedna od najlekovitijih voćki. Sazreva u kasnu jesen i početkom zime pa je pravo vreme da se sada nađe na našoj trpezi.

Nar (lat. Punica granatum) se naziva još i šipak, mogranj, granat… Smatra se simbolom plodnosti i izobilja. Ovaj grm ili drvo uspeva u toplijim krajevima.

Pored toga što je prijatnog ukusa, nar je i izuzetno zdrav. Intenzivno crvena boja nara potiče od antioksidanta antocijanina. Nar sadrži: vitamin C, fosfor , kalijum, kalcijum, gvožđe, vitamine B-grupe, tanine, pektine, masne kiseline…

Pitomi nar ima krupnije i slađe plodove, a divlji nar sitnije i kiselije.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'tropsko-i-egzoticno-voce', 700::numeric, 500::numeric, false, '/sadnice/narpunica-granatum.webp', '/sadnice/narpunica-granatum-2.webp', array['/sadnice/narpunica-granatum-2.webp']::text[], 'in_stock'),
  ('Sadnice Malina Willamette', 'sadnice-malina-willamette', 'Sadnice Malina Willamette je izuzetno bogata snažnim antioksidansima, koji deluju protivupalno, sprečavaju delovanje štetnih bakterija i gljivica.

Među njima su antocijani koji daju malini crvenu boju, resveratol koji usporava starenje, elagitanin koji ima antikancerogena svojstva.

Sadnice Malina(Willamette) osim vitamina C, tu su vitamini B, E i K. Maline sadrže i kalijum, magnezijum, mangan, bakar.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'bobicasto-i-jagodicasto-voce', 100::numeric, null::numeric, false, '/sadnice/sadnice-malina-willamette.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Godži', 'sadnice-godzi', 'Ukoliko imate osunčano mesto u vrtu, iskoritite ga i posadite godži. Potrebno je da ga tokom godine često zalivate i da mu pravovremeno orezujete grane u toku jeseni. Tako ćete ga pripremiti da u toku sledeće godine na novoformiranim granama da obilje cvetova.

Sadnice Godži

S obzirom na to da cveta u toku maja, juna i jula meseca, plodonosi u toku jula i avgusta. Plodovi su veličine drena, a tako i izgledaju. Ukusni su i blago slatkasti. Koriste se za pripremanje sokova, džemova, pa i za zamrzavanje.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'bobicasto-i-jagodicasto-voce', 300::numeric, null::numeric, false, '/sadnice/sadnice-godzi.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Crvene Ribizle', 'sadnice-crvene-ribizle', 'Crvena ribizla lat. (Ribes rubrum) ima uspravan žbun, dostiže do 2 m visine i može živeti i rađati 20 godina i duže. Razvija jak korenov sistem plitko ispod površine.

Sadnice Crvene Ribizle – iz pupoljka na korenovom vratu izbijaju bujna stabla koja se prve godine ne granaju, a plod se razvija na kratkom rodnom izdanku koji izrasta iz jednogodišnjeg drveta. Plodovi sazrevaju 70-100 dana nakon cvetanja.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'bobicasto-i-jagodicasto-voce', 300::numeric, null::numeric, false, '/sadnice/sadnice-crvene-ribizle.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Crne Ribizle', 'sadnice-crne-ribizle', 'Sadnice Crne Ribizle (Ribes nigrum) – Izvor Zdravlja, Bogatstvo Vitaminom C i Vrhunski Prinos

Crna ribizla je jedna od najcenjenijih jagodastih voćnih vrsta, poznata po svojim tamnim, aromatičnim bobicama koje predstavljaju pravu riznicu zdravlja. Zbog izuzetno visoke koncentracije vitamina C, minerala i moćnih antioksidansa, crna ribizla je nezaobilazan izbor za svaku organsku baštu, ali i za komercijalni uzgoj radi prerade u sokove, džemove, sirupe i likere.

Ova žbunasta voćka je izuzetno zahvalna za gajenje u našim klimatskim uslovima, jer rano stupa na rod, odlično podnosi niske zimske temperature i svake godine nagrađuje bogatim i redovnim prinosima.

Zašto Odabrati Sadnice Crne Ribizle?

• Prava Bombardijera Vitaminom C: Sadrži i do četiri puta više vitamina C od pomorandže, čineći je prirodnim eliksirom za imunitet.
• Intenzivna Aroma i Ukus: Plodovi imaju specifičan, bogat i blago nakiseo ukus koji se savršeno uklapa u sve vrste voćnih preradevina.
• Rano Stupanje na Rod: Sadnice počinju da rađaju već u prvoj ili drugoj godini nakon sadnje, brzo vraćajući uloženi trud.
• Izuzetna Otpornost na Mraz: Bez problema podnosi ekstremno niske zimske temperature (čak i do -30°C), što je čini izuzetno pouzdanom sortom.
• Kompaktan Žbun: Zauzima malo prostora u bašti, pa se lako uklapa duž ograda, na rubovima parcelama ili u mešovitim voćnjacima.

Karakteristike Biljke i Uzgoja

• Vreme Zrevanja: Druga polovina juna / početak jula
• Visina Žbuna: 1 m – 1.5 m
• Orašivanje: Samooplodna vrsta (daje stabilne prinose i kada je posađena pojedinačno)
• Položaj: Sunce do blaga polusenka (u toplijim krajevima prija joj blaga popodnevna senka)
• Zemljište: Najbolje uspeva na hladnijim, umereno vlažnim i rastresitim zemljištima bogatim humusom

Crna ribizla (lat. Ribes nigrum) vrsta je bobičastog voća koja pripada rodu Ribes. Crna ribizla ima plod u obliku grozda i raste na velikom grmu. Posle kupine je najmlađa voćna vrsta u našim proizvodnim zasadima.

Sadnice Crne Ribizle – raste u centralnoj i severnoj Evropi i severnoj Aziji. To je grm srednje veličine koji može da naraste i do 1,5m visine. Ima jednostavne nazubljene listove i male crvenkaste cvetove sa pet latica. Plodovi su vrlo tamne i ljubičaste boje, imaju sjajnu kožicu i sadrže nekoliko semenki. Sazrevaju preko leta.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'bobicasto-i-jagodicasto-voce', 300::numeric, null::numeric, false, '/sadnice/sadnice-crne-ribizle.webp', '/sadnice/sadnice-crne-ribizle-2.webp', array['/sadnice/sadnice-crne-ribizle-2.webp']::text[], 'in_stock')
) as v(name, slug, description, category_slug, price, sale_price, price_on_request, image_url, hover_image_url, gallery_urls, stock_status)
join public.categories c on c.slug = v.category_slug
on conflict (slug) do nothing;

commit;
