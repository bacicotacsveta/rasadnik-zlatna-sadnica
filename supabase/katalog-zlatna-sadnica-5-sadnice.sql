-- =====================================================================
-- Rasadnik Zlatna Sadnica — sadnice, deo 4 (121–160 od 219)
-- Generisano: node scripts/import-katalog.mjs (ne menjati ručno).
-- Nalepi CEO fajl u Supabase → SQL Editor → Run. Pokreće se POSLE schema.sql,
-- redom: 1-kategorije, pa 2, 3… (sadnice). Bezbedno je pokrenuti više puta:
-- postojeće sadnice (po slug-u) se ne diraju.
-- =====================================================================
begin;

insert into public.plants (name, slug, description, category_id, price, sale_price, price_on_request, image_url, hover_image_url, gallery_urls, stock_status, is_active)
select v.name, v.slug, v.description, c.id, v.price, v.sale_price, v.price_on_request, v.image_url, v.hover_image_url, v.gallery_urls, v.stock_status::public.stock_status, true
from (values
  ('Sadnice Mini Višnje', 'sadnice-mini-visnje', 'Mini Višnja ili Patuljasta Višnja – Sadnice mini višnje su nezamenljiv ukras naših vrtova i terasa zbog svoje izuzetno ukrasne forme. Mogu se saditi i u većim saksijama.

Dostižu visinu od oko 1,5m i širinu krošnje od oko 1m. Lake su za održavanje, rezidbu i oblikovanje.

Plod sadnice mini višnje je krupan, okruglastog oblika, tamno crvene boje. Sok je zatvorene rubin boje. Ništa ne zaostaje po kvalitetu od klasičnih sadnica višnje.

Vreme zrenja je polovina jula.

Podloga sadnica mini sadnica višnje je magriva.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'stubasto-i-mini-voce', 500::numeric, null::numeric, false, '/sadnice/sadnice-mini-visnje.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Crvenolisne Mini Breskve', 'sadnice-crvenolisne-mini-breskve', 'Sadnice Crvenolisne Mini Breskve (Prunus persica „Bonfire“ / „Crimson Bonfire“) – Egzotičan Ukras Terasa i Vrtova sa Slatkim Plodovima

Crvenolisna mini (patuljasta) breskva je jedna od najimpresivnijih i najatraktivnijih ukrasno-voćnih vrsta. Prepoznatljiva je po svojim tamnoljubičastim do bordo-crvenim listovima koji zadržavaju mešavinu jarkih crvenih tonova tokom cele sezone, dajući svakom prostoru egzotičan i luksuzan izgled.

Zbog svog prirodno patuljastog rasta, ova breskva je idealan izbor za sadnju u saksijama i žardinjerama na terasama i balkonima, ali i u malim dvorištima i alpinetumima. Pored neprikosnovene estetske vrednosti i raskošnog prolećnog cvetanja u roze nijansama, na kasno leto donosi i ukusne, sočne plodove breskve.

Zašto Odabrati Sadnice Crvenolisne Mini Breskve?

• Jedinstven Crveni List: Intenzivno bordo-crveno lišće pravi fantastičan vizuelni kontrast u odnosu na klasično zelenilo u bašti.
• Patuljasti Rast i Kompaktnost: Raste do svega 1–1.5 m visine, formirajući prirodno gustu i loptastu krunicu bez potrebe za teškim orezivanjem.
• Savršena za Saksije i Balkone: Izuzetno uspešno napreduje u saksijama na terasama, balkonima, ulaznim prilazima i popločanim dvorištima.
• Raskošno Prolećno Cvetanje: U rano proleće stablo je u potpunosti prekriveno gustim, jarkoroze cvetovima koji izgledaju očaravajuće.
• Slatki Domaći Plodovi: Sazreva krajem leta i donosi plodove umerene veličine, sočnog mesa i prijatnog slatkog ukusa.

Karakteristike Biljke i Uzgoja

• Vreme Zrevanja Ploda: Druga polovina avgusta / septembar
• Visina Rasta: 1 m – 1.5 m (patuljasto stablo)
• Boja Lišća i Cvetova: Bordo-crvena do tamnoljubičasta / Cvetovi jarkoroze
• Oprašivanje: Samooplodna vrsta (ne zahteva drugu biljku u blizini radi roda)
• Zemljište: Rastresito, hranljivo i dobro drenažno zemljište
• Sadnice Crvenolisne Mini Breskve
• Sunčana Pozicija: Posadite je na najosunčanijem mestu – što više direktnog sunca dobija, to će bordo-crvena boja lista biti intenzivnija i sjajnija.
• Sadnja u Saksijama: Birajte dublje saksije (zapremine 15–30 litara) sa obaveznim rupama na dnu i slojem šljunka ili keramzita za dobru drenažu.
• Nega i Prezimljavanje: Redovno zalivajte tokom letnjih vrućina (naročito primerke u saksijama). Izuzetno je otporna na mraz i bez problema prezimljava na otvorenom.

Mini breskva obrazuje ukrasnu biljku jednog metra visine. Pogodna je za sadnju u vrtovima i u većim saksijama na terasama. Plodovi su krupni, 150 g, lepo obojeni, žutog mesa. Vreme zrenja: Prva polovina avgusta.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-breskve', 400::numeric, null::numeric, false, '/sadnice/sadnice-crvenolisne-mini-breskve.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Stubaste Trešnje', 'sadnice-stubaste-tresnje', '## Karakteristike:

Stubaste trešnje sazrevaju u junu. Pogodne su za obradu jer im visina u punoj rodnosti ne prelazi 2 metra. Plodovi su jarko crvene boje, sočnog ukusa,srednje veličine i rađaju redovno, a kvalitetom i ukusom ništa ne zaostaju za klasičnim voćnim sadnicama, bilo koje sorte klasične trešnje.

Mogu da se gaje u vrtovima pojedinačno, ili u vidu aleje na okućnicama, u saksijama ili manjim dvorištima. Sadnice stubaste trešnje se sade na rastojanju od 0,5 do 1 metar jedna od druge, a između redova prored je od 0,8 do 1,2 metra.

Ovoj sorti ne trebaju oprašivači, samooplodne su sorte trešnje. Stablo raste pravo sa vrlo malim bočnim izdancima. Pre sadnje voćnih sadnica nikako ne bi trbalo skraćivati vrh.

Voćnu sadnicu potopiti u vodu 1-2 sata, da se koren dobro navlazi. Pripremiti rupu veličine 30×30 cm. U nju postaviti sadnicu, tako da kalemljeno mesto bude obavezno 3cm iznad nivoa zemlje. Oko korena dobro nagaziti usitnjenu zemlju. Obavezno obilno zaliti jer je najkritičnije da sadnica ostane bez vode upravo u trenutku sadnje.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-tresnje', 500::numeric, null::numeric, false, '/sadnice/sadnice-stubaste-tresnje.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Stubaste Jabuke', 'sadnice-stubaste-jabuke', 'Stubasto voće,odnosno stubaste sadnice su novonastale voćne vrste koje se odlikuju veoma lepe stubaste forme krune. Plodovi su odličnog ukusa i krupnoće. Ne zahtevaju veliko održavanje u pogledu orezivanja i zaštite.

Sade se na rastojanju od 0,5m u redu pa naviše. Mnogi od njih naprave zeleni zid. Mogu narasti i preko 6m visine ali svako ih može pustiti da narastu do željene visine tako što će ih posle par godina orezati na željenu visinu (obično oko 2m). Mogu se saditi na otvorenom (napolju) ili u saksijama. Sadnice ne izmrzavaju.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'stubasto-i-mini-voce', 400::numeric, null::numeric, false, '/sadnice/sadnice-stubaste-jabuke.webp', '/sadnice/sadnice-stubaste-jabuke-2.webp', array['/sadnice/sadnice-stubaste-jabuke-2.webp']::text[], 'in_stock'),
  ('Sadnice Stubaste Kruške', 'sadnice-stubaste-kruske', 'Stubaste kruške se gaje u vrtovima, pojedinačno, ili posađene u saksijama na terasama, žardinjerama ili na skučenim prostorima, dvorištima ili baštama jer se na malom prostoru može posaditi veliki broj sadnica.

Bujnost sadnice ove stubaste voćke je velika pa dostižu visinu od 1.2 do 1.5 metara. Plodovi su srednje krupnoće, žute boje, a kvalitetom i ukusom ništa ne zaostaju za klasičnim voćnim sadnicama, bilo koje sorte klasične kruške. Sadnice se sade na rastojanju od 0,5 do 1 metar jedna od druge, a između redova prored je od 0,8 do 1,2 metra.

Voćnu sadnicu potopiti u vodu 1-2 sata, da se koren dobro navlazi. Pripremiti rupu velicine 30×30 cm. U nju postaviti sadnicu, tako da kalemljeno mesto bude obavezno 3cm iznad nivoa zemlje. Oko korena dobro nagaziti usitnjenu zemlju. Obavezno obilno zaliti jer je najkritičnije da sadnica ostane bez vode upravo u trenutku sadnje.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'stubasto-i-mini-voce', 400::numeric, null::numeric, false, '/sadnice/sadnice-stubaste-kruske.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnica Tresnje Stela', 'sadnica-tresnje-stela', '## Sadnica Trešnje Stela – Pouzdana Samooplodna Sorta i Univerzalni Oprašivač

Sadnice trešnje Stela (Stella) iz Rasadnik Zlatna Sadnica predstavljaju jednu od najpoznatijih i najzahvalnijih sorti trešnje u svetu, cenjenu kako u komercijalnim zasadima, tako i u kućnim voćnjacima i na okućnicama. Poreklom iz Kanade, Stela je poznata kao prva samooplodna sorta trešnje — što znači da joj nije potreban oprašivač da bi redovno i obilno rađala, pa se može saditi i pojedinačno u dvorištu ili u jednosortnim zasadima. Pored toga, zahvaljujući bogatom i kvalitetnom polenu, Stela je ujedno i univerzalni oprašivač za brojne druge sorte trešnje (uključujući Kordiju i Reginu).

Stela sazreva srednje kasno — obično sredinom juna (oko 17–20 dana posle Burlata). Stablo je srednje bujno do bujno, rano prorodi i rađa redovno i veoma obilno. Plodovi su krupni (prosečne mase oko 7–9 grama), izduženo-srcastog oblika, sa sjajnom tamnocrvenom do zagasitokarmin pokožicom u punoj zrelosti. Meso je tamnocrveno, srednje čvrsto, umereno hrskavo, izuzetno sočno i prijatnog slatko-nakiselog ukusa, pogodno kako za svežu potrošnju, tako i za preradu.

## Pomološke i agrotehničke karakteristike

• Naziv sorte: Stela (Stella)
• Poreklo: Kanada (Summerland)
• Vreme zrenja: Sredina juna (srednje kasna sorta)
• Krupnoća i oblik ploda: Krupan (7–9 g), srcastog do izduženo-srcastog oblika
• Boja pokožice: Sjajna, tamnocrvena do zagasitokarmin u punoj zrelosti
• Meso i ukus: Tamnocrveno, srednje čvrsto, umereno hrskavo, veoma sočno, slatko-nakiselo
• Bujnost i rodnost: Srednje bujno do bujno stablo; rano prorodi i rađa redovno i obilno
• Oplodnja: Samooplodna (ne zahteva oprašivača) i univerzalni oprašivač za druge sorte
• Namena: Sveža potrošnja, domaća prerada, komercijalni zasadi i okućnice

## Preporučeni razmaci sadnje i uzgojni oblici

• Kotlasta kruna (vaza): 5,00 × 4,00 m: Odlična osvetljenost krošnje i laka berba
• Poboljšana piramida: 5,00 × 4,50 m: Tradicionalan uzgoj za snažnije podloge (magriva, divlja trešnja)
• Vitko vreteno: 4,00 × 2,50 m: Intenzivniji zasadi uz redovnu rezidbu radi krupnoće ploda

Voćne sadnice trešnje,sorte ”Stela”poreklom je iz Kanade. Stela je bujna sorta,veoma dobre plodnosti. Samooplodna je. Plod je vrlo krupan,srcastog oblika. Pokožica je tanka, sjajna, zagasitokarmin boje. Meso je srednje čvrsto, umereno rskavo, sočno, prijatnog ukusa. Kao sorta tresnje Stela spade u odlicne oprasivace. Veliki je broj sorti koje Stela odlično oprasuje pa je zato dosta trazena sorta tresnje. Stela sazreva polovinom juna meseca. Stela je odlična stona sorta koja rano prorodi i redovno i obilno rađa. Podloga na kojoj se kalemi Stela su: magriva I divlja trešnja.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-tresnje', 300::numeric, null::numeric, false, '/sadnice/sadnica-tresnje-stela.webp', '/sadnice/sadnica-tresnje-stela-2.webp', array['/sadnice/sadnica-tresnje-stela-2.webp']::text[], 'in_stock'),
  ('Sadnica Trešnje Kordija', 'sadnica-tresnje-kordija', '## Sadnica Trešnje Kordija – Kvalitetna Kasna Sorta Izuzetne Čvrstine i Krupnoće

Sadnice trešnje Kordija (Kordia) iz Rasadnik Zlatna Sadnica namenjene su voćarima i ljubiteljima voća koji traže vrhunski kvalitet ploda, sigurnu berbu i visok komercijalni potencijal. Poreklom iz Češke, ova sorta se ubraja među najcenjenije kasne sorte trešnje zahvaljujući krupnim, sjajnim plodovima tamnobordo do tamnocrvene boje, izrazito čvrstom i hrskavom mesu, kao i dobroj otpornosti na pucanje pokožice usled padavina.

Kordija sazreva kasno — obično u drugoj polovini juna i početkom jula (u zavisnosti od lokaliteta i vremenskih uslova). Plodovi su krupni, srcolikog oblika, sa dugačkom peteljkom koja olakšava berbu, dok je meso čvrsto, sočno i slatko-nakiselo, sa odličnim balansom arome. Zbog čvrstine plodova dobro podnosi transport i plasman na tržište, a podjednako je zahvalna i za kućne voćnjake. Pošto je samobesplodna sorta, za dobro zametanje plodova potrebno je u zasadu imati odgovarajuće oprašivače, kao što su Regina, Stela ili Burlat.

## Pomološke i agrotehničke karakteristike

• Naziv sorte: Kordija (Kordia)
• Vreme zrenja: Kasno (druga polovina juna – početak jula, zavisno od lokaliteta)
• Krupnoća i oblik ploda: Krupan do vrlo krupan, srcolik, na dugoj peteljci
• Boja pokožice: Tamnocrvena do tamnobordo, sjajna
• Meso i ukus: Čvrsto, hrskavo, sočno, slatko-nakiselo, prijatne arome
• Otpornost na pucanje: Vrlo dobra otpornost na pucanje pokožice usled kiše
• Oprašivanje: Zahteva oprašivače (npr. Regina, Stela, Burlat)
• Namena: Sveža potrošnja, komercijalni zasadi, transport i okućnice

## Preporučeni razmaci sadnje i uzgojni oblici

• Kotlasta kruna (vaza): 5,00 × 4,00 m: Dobra osunčanost i lakša nega krošnje
• Poboljšana piramida: 5,00 × 4,50 m: Klasičan oblik za stabilno stablo
• Vitko vreteno: 4,00 × 2,50 m: Gušća sadnja za intenzivnije zasade

Sadnice Trešnje Kordija je srednjeg do kasnog vremena cvetanja, sa cvetovima blago osetljivim na prolećne mrazeve u odnosu na druge sorte istog vremena cvetanja. Plod je krupan sa veoma dugačkom peteljkom, tamne burgundsko crvene boje pokožice i sa mesom iste boje, odličnog ukusa i arome. Veoma dobro podnosi niske temperature. Umereno tolerantna prema pucanju plodova.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-tresnje', 300::numeric, null::numeric, false, '/sadnice/sadnica-tresnje-kordija.webp', '/sadnice/sadnica-tresnje-kordija-2.webp', array['/sadnice/sadnica-tresnje-kordija-2.webp']::text[], 'in_stock'),
  ('Sadnice Trešnje Burlat', 'sadnice-tresnje-burlat', 'Sadnice Trešnje Burlat (Burlat) – Prvi Sladak Zalogaj Proleća i Najtraženija Rana Sorta

Trešnja Burlat je apsolutni gospodar ranog prolećnog zrenja i najpopularnija rana sorta trešnje na našim prostorima. Prepoznatljiva po svojim krupnim, tamno-crvenim plodovima, sočnom mesu i izuzetno slatkom ukusu, ova sorta označava zvaničan početak sezone svežeg voća.

Zbog svog ranog dospeda, Burlat uspešno izbegava napad trešnjine muve (crvljivost plodova), što omogućava dobijanje potpuno zdravih i čistih plodova uz minimalnu upotrebu zaštitnih sredstava. Izuzetan je izbor kako za porodična dvorišta i bašte, tako i za komercijalne voćnjake jer na tržištu uvek postiže najvišu cenu kao prva trešnja u ponudi.

Zašto Odabrati Sadnice Trešnje Burlat?

• Rano Zrevanje bez Crva: Sazreva u drugoj polovini maja, pre nego što se pojavi trešnjina muva, pa su plodovi prirodno zdravi i bez crva.
• Krupni i Atraktivni Plodovi: Plodovi su krupni (7–8 g), srcoliki, tamnocrvene do bordo boje, sjajni i veoma privlačni na pogled.
• Izvanredan Sladak Ukus: Meso ploda je čvrsto, sočno, slatko i izuzetno aromatično.
• Visoka i Redovna Rodnost: Rano stupa na rod, cveta rano i svake godine obilno rađa.
• Vrhunska Cena na Tržištu: Kao prva krupna trešnja u sezoni, Burlat uvek ima najbolju prođu i najvišu otkupnu cenu.

Karakteristike Sorte i Uzgoja

• Vreme Zrevanja: Druga polovina maja (krajem II nedelje trešanja)
• Težina Ploda: 7 g – 8.5 g
• Boja Ploda: Tamnocrvena do bordo-crna u punoj zrelosti
• Orašivanje: Samosterilna sorta (zahteva oprašivače poput sorte Van, Hedelfingenska, Lambert ili Lapins)
• Podloga: Divlja trešnja (za bujnija stabla) ili Magriva/Gisela 5 (za gušću sadnju i lakšu berbu)

Sadnice Trešnje Burlat sazreva u drugoj polovini maja. Plod je srednje krupan do krupan sa prosečnom masom 7gr, okruglasto-srcolikog oblika, čvrsti, sočni, slatko nakiseli. Stablo je srednje bujnosti otporno na mraz, sušu, ranim zrenjem izbegava crvljivost. Rano prorodi i rađa redovno i obilno, cenjena zbog atraktivnih plodova, koji se lako unovčavaju. Jedna od najboljih ranih sorti. Kao kod većine trešanja treba joj oprašivač.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-tresnje', 250::numeric, null::numeric, false, '/sadnice/sadnice-tresnje-burlat.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnica Trešnje Regina', 'sadnica-tresnje-regina', '## Sadnica Trešnje Regina – Pouzdana Kasna Sorta Odlične Čvrstine i Dugog Čuvanja

Sadnice trešnje Regina iz Rasadnik Zlatna Sadnica namenjene su voćarima i ljubiteljima voća koji traže sigurnu, kasnu sortu trešnje krupnog i čvrstog ploda, izuzetno pogodnu za duže čuvanje, transport i plasman na tržište, ali i za kućne voćnjake. Poreklom iz Nemačke (Jork/Altenlandes), Regina se u savremenom trešnjarstvu veoma ceni jer sazreva kasnije od većine poznatih sorti, produžavajući sezonu berbe i smanjujući rizik od oštećenja usled ranijih letnjih padavina.

Regina sazreva kasno — obično krajem juna i početkom jula (često oko 7–10 dana posle Burlata, a u mnogim rejonima i u sličnom ili nešto kasnijem terminu u odnosu na Kordiju, zavisno od lokaliteta i podloge). Stablo je umereno bujno do bujno, dobro razgranato i rodno, sa dobrom otpornošću na pucanje plodova usled kiše. Plodovi su krupni do vrlo krupni (često oko 8–10 g), okruglasto-srcastog oblika, sa sjajnom tamnocrvenom do tamnobordo pokožicom u punoj zrelosti. Meso je čvrsto, hrskavo, sočno i slatko-nakiselo, prijatnog ukusa. Kao samobesplodna sorta, za dobro zametanje plodova zahteva odgovarajuće oprašivače u blizini (npr. Kordija, Stela, Burlat ili druge sorte koje se poklapaju u cvetanju).

## Pomološke i agrotehničke karakteristike

• Naziv sorte: Regina
• Poreklo: Nemačka
• Vreme zrenja: Kasno (kraj juna – početak jula, zavisno od lokaliteta)
• Krupnoća i oblik ploda: Krupan do vrlo krupan (oko 8–10 g), okruglasto-srcastog oblika
• Boja pokožice: Sjajna, tamnocrvena do tamnobordo u punoj zrelosti
• Meso i ukus: Čvrsto, hrskavo, sočno, slatko-nakiselo, dobre arome
• Otpornost na pucanje: Dobra otpornost na pucanje pokožice usled padavina
• Oplodnja: Samobesplodna (potrebni oprašivači, npr. Kordija, Stela, Burlat)
• Namena: Sveža potrošnja, transport, duže čuvanje, komercijalni zasadi i okućnice

## Preporučeni razmaci sadnje i uzgojni oblici

• Kotlasta kruna (vaza): 5,00 × 4,00 m: Dobra osunčanost plodova i lakša berba
• Poboljšana piramida: 5,00 × 4,50 m: Pogodan oblik za klasične zasade i bujnije podloge
• Vitko vreteno: 4,00 × 2,50 m: Intenzivniji uzgoj uz redovnu rezidbu i dobru osvetljenost

Vocne sadnice tresnje sorte Regina je poreklom iz Nemacke. Regina je novija sorta koja je tržišno sve zastupljenija među komercijalnim sortama tamno-crvene trešnje. Regina dobro podnosi zimske mrazeve i tolerantna je prema hladnijim vremenskim uslovima sa većom količinom padavina. Plod je krupan, čvrst, veoma dobrog ukusa i otporan je na pucanje. Sorta je kasnog vremena cvetanja i sazrevanja. Samobesplodna je. Podloga na kojoj se kalemi tresnja Regina su: magriva, divlja tresnja, gizela 6 i kolt.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-tresnje', 300::numeric, null::numeric, false, '/sadnice/sadnica-tresnje-regina.webp', '/sadnice/sadnica-tresnje-regina-2.webp', array['/sadnice/sadnica-tresnje-regina-2.webp']::text[], 'in_stock'),
  ('Sadnice Tuja Smaragd 1m', 'sadnice-tuja-smaragd-1m', 'Trenutna visina Sadnice Tuja Smaragd 1m plus saksija. Trenutna visina kod isporuke je cca 100 cm

U ponudi trogodišnje Sadnice Tuja Smaragd 1m (kupaste smaragdne tuje) proizvedene i odgajene u saksiji. Visina kod isporuke od 100 cm plus saksija. U pitanju je najkvalitetnija sorta tuje za nase podneblje. Odlična kako za samostalnu sadnju tako i u grupacijama, živim ogradama. Sadnice Tuje Smaragd možete odgajati sa istim uspehom i u zemlji, bašti, vrtu kao i u žardinjerama, saksijama, posudama.

Tuja smaragd- Thuja Smaragd je piramidalno valjkasti četinar, koji možete uzgajati u većim saksijama, u vidu žive ograde ili u samostalnoj i grupnoj sadnji u okviru vrtova. Uz adekvatnu negu možete očekivati brz porast sadnica. Boja ljuspastih četina je sveže zelena. Može da poraste do 3-5m visine i 1m širine. Dobro podnosi korektivno orezivanje i bez problema, možete da joj održavate željenu visinu, a u uz malo više iskusva i vremena možete napraviti jako lepe i definisane oblike. Ukoliko se sadi za živu ogradu, razdaljina izmedju dve sadnice varira od 70 cm pa do 1,2 metra u zavisnosti, koji efekat želite postići.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'cetinari', 700::numeric, null::numeric, false, '/sadnice/sadnice-tuja-smaragd-1m.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Šljive Stenlej', 'sadnice-sljive-stenlej', '## Sadnice Šljive Stenlej – Kraljica naših voćnjaka

Ako tražite proveren kvalitet i sigurnost u rodu, Sadnice Šljive Stenlej su decenijama prvi izbor domaćih domaćina. Naš Rasadnik Zlatna Sadnica nudi vam vrhunski sadni materijal koji garantuje zdrav i snažan koren, spreman za brz napredak u vašem voćnjaku.

## Zašto odabrati Stenlej?

Kada su u pitanju stenlej šljive, njihova popularnost nije slučajna. Glavne šljiva stenlej karakteristike uključuju izuzetnu otpornost na bolesti (naročito na šarku šljive), redovnu rodnost i plodove koji su krupni, tamnoplavi i veoma sočni.

Mnogi se pitaju da li je bolja šljiva stenlej za rakiju ili za konzumaciju? Odgovor je – za sve! Zbog visokog sadržaja šećera, daje vrhunsku rakiju, ali je nezamenljiva i za sušenje, džemove ili svežu prodaju.

## Saveti za uspešan uzgoj

• Vreme sadnje: Stručnjaci se slažu da je sadnja šljive u jesen najbolja opcija jer omogućava korenu da se stabilizuje pre prolećne vegetacije.
• Proces: Pravilna šljiva stenlej sadnja podrazumeva dobro pripremljeno zemljište i adekvatan razmak, čime osiguravate dugovečnost stabla.
• Iskustva: Kada se analiziraju šljiva stenlej iskustva sa terena, korisnici ističu da ova sorta „prašta“ sitne greške u održavanju, što je čini idealnom za početnike.

## Poručite kvalitetne sadnice

Naš rasadnik Zlatna Sadnica se trudi da vrhunske sljive sadnice budu dostupne svima. Kada se u obzir uzmu kvalitet i prinos koji dobijate, šljiva stenlej cena u našoj ponudi predstavlja jednu od najisplativijih investicija u poljoprivredi danas.

Ova sorta, američkog porekla, po mišljenju mnogih, najbolja je sorta šljiva koja se uzgaja na našim prostorima, a ipak manje je zastupljena u šljivicima, u odnosu na požegaču i naročito čačanske sorte – rodnu, lepoticu, najbolju i ranu.

Voćne sadnice šljive, sorte “Stenlej” je poreklom iz SAD. Zahteva redovnu i oštru rezidbu. Sazreva krajem avgusta. Plod je krupan, sladunjavog ukusa i osrednjeg kvaliteta. Dobro podnosi transport. Plodovi se mogu koristiti za potrošnju u svežem stanju, smrzavanje sušenje i preradu u rakiju i druge proizvode. U nasoj zemlji ima dosta zasada sa sljivom Stenlej.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-sljive', 250::numeric, null::numeric, false, '/sadnice/sadnice-sljive-stenlej.webp', '/sadnice/sadnice-sljive-stenlej-2.webp', array['/sadnice/sadnice-sljive-stenlej-2.webp']::text[], 'in_stock'),
  ('Sadnice Šljive Ruska Džanarika', 'sadnice-sljive-ruska-dzanarika', 'Ova sorta šljiva spada u najrodnije sorte šljiva. Ima plodove srednje krupnoće, žute boje, a kada su zreli dobijaju blago crvenu boju. Meso je žuto sa dosta soka i šećera. Ima veliku rodnost i do 100 kg po stablu, pa se zbog tih osobina koristi se za pripremu rakije i kao sirovina u industiji. Otporna je na bolesi i štetočine. Rano prorodi i svake godine rađa. Dobro podnosi sušu i mrazeve. Rađa podjednako na svim granama i to u grozdovima i pojedinačno.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-sljive', 250::numeric, null::numeric, false, '/sadnice/sadnice-sljive-ruska-dzanarika.webp', null, '{}'::text[], 'out_of_stock'),
  ('Sadnice Šljive Grose Felicija', 'sadnice-sljive-grose-felicija', 'Sadnice Šljive Grose Felicija je poreklom iz Italije, i kao što i samo ime kaže radja jako krupne plodove. Plod može imati težinu i oko 150g.

Meso ploda je zeleno-žute boje, čvrsto i sočno. Pokožica je tamno plava. Odlična je za upotrebu u svežem stanju, ali i za proizvodnju rakije. Zri polovinom septembra. Tražena je zbog svoje impozantne veličine ali dobre otpornosti na niske temperature i pozne mrazeve.

Sorta italijanskog porekla. Plod je vrlo krupan, spada u sorte sa najkrupnijim plodom. Boja ploda je plavoljubičasta, meso je žute boje, čvrsto i vrlo ukusno. Stona je sorta. Sazreva kasno (desetak dana posle Stenleja). Nova sorta na našem području.

Postiže veoma visoku cenu. Veoma je privlačnog izgleda. Nešto je osetljivija na moniliju ploda, ali uz redovnu zaštitu nema nikakvih problema. Prednosti ove šljive su visoka rodnost, visoka cena i velika otoprnost na prolećne mrazeve.

Sadnice Šljive Grose Felicija je novija sorta kod nas. Poreklom je iz Italije. Izuzetno je krupnog ploda ( do 150 grama). Grose Felicija je odlična kao konzumna šljiva a moze da se koristi i za pripremu rakije. Sazreva polovinom Septembra. Postiže veoma visoku cenu.

Veoma je privlačnog izgleda. Nešto je osetljivija na moniliju ploda, ali uz redovnu zaštitu nema nikakvih problema. Prednosti ove šljive su visoka rodnost, visoka cena i velika otoprnost na prolećne mrazeve.

## Opis sorte sa integrisanim ključnim rečima:

Kada se bira najkrupnija šljiva za savremene zasade, Sadnice Šljive Grose Felicija (često tražena i kao šljiva-grose-felicija) zauzima visoko mesto na listi prioriteta. Ova italijanska sorta postala je izuzetno popularna zbog impresivne veličine ploda, koji neretko dostiže i preko 80–100 grama.

Analizirajući Grose felicija sljiva karakteristike, uočava se da je plod ovalan, tamnoplave boje sa izraženim pepeljkom. Iako se na mrežama često pretražuje Grose felicija sljiva forum kako bi se čula direktna Grose felicija sljiva iskustva, stručnjaci potvrđuju da je meso ploda čvrsto, sočno i slatko-kiselkastog ukusa. Mnogi se pitaju da li je Grose felicija za rakiju dobar izbor; iako se primarno sadi kao konzumna (stona) sorta zbog svoje krupnoće, njen visok sadržaj soka omogućava i preradu u solidan destilat.

Kvalitetne Sadnice Šljive Grose Felicija su osnova svakog uspešnog voćnjaka, a Sadnice Šljive Grose Felicija na tržištu sadnog materijala obično opravdava kasniji prinos i potražnju na pijacama. U poređenju sa sličnim sortama, gde se često pominju Sljiva prezident karakteristike, Felicija šljiva se izdvaja nešto kasnijim vremenom zrenja, što je čini odličnom za produžetak sezone prodaje.

Bilo da vas zanima šljiva za hobi uzgoj ili komercijalnu proizvodnju, ovaj varijitet je sinonim za vizuelno najatraktivniji plod u voćnjaku.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-sljive', 250::numeric, null::numeric, false, '/sadnice/sadnice-sljive-grose-felicija.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Šljive Crvena Ranka', 'sadnice-sljive-crvena-ranka', 'Sadnice šljive crvena ranka je naša najstarija, najznačajnija i najrasprostranjenija rakijska sorta šljive. Spada među najbolje i najrodnije autohtone sorte. U narodu je poznata i kao darosavka, ranovača, šumadinka, crvenjača, drenovka… Ona je Srpska kraljica šljiva. Ukoliko nameravate da podignete voćnjak šljiva i želite budući rod da „pretočite“ u rakiju, za sadnju odaberite „kraljicu“.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-sljive', 350::numeric, null::numeric, false, '/sadnice/sadnice-sljive-crvena-ranka.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Šljive Čačanska Rodna', 'sadnice-sljive-cacanska-rodna', 'Stablo je srednjebujno. Krošnja je srednje gustine, piramidalna do široko piramidalna pod teretom plodova.

Skeletne grane, kod nepravilnog formiranja krune, imaju oštar ugao, zbog čega se lako očenjuju, ali su vrlo elastične i retko se lome pod teretom plodova.

Dobro su garnirane rodnim pupoljcima. Rađa na jednogodišnjim grančicama. Zbog velikog potencijala rodnosti obavezna je jaka rezidba.

## Čačanska rodna: Sve što treba da znate o uzgoju

Čačanska rodna decenijama važi za jednu od najomiljenijih sorti na našim prostorima, pre svega zbog svoje svestranosti i visokog kvaliteta ploda. Ukoliko planirate podizanje zasada, važno je da se dobro analiziraju sve Čačanska rodna karakteristike kako biste izvukli maksimum iz svog voćnjaka.

## Planiranje i Sadnja

Kada se nabave kvalitetne sadnice šljive Čačanska rodna, prvi korak je pravilna priprema terena. Sama Cacanska rodna sadnja zahteva osunčane položaje i dobro drenirano zemljište. Jedna od najčešćih nedoumica uzgajivača je sadnja sljiva cacanska rodna razmak; preporučuje se standardni razmak od $4 \times 3$ ili $4 \times 4$ metra, zavisno od podloge i mehanizacije koju koristite, kako bi krošnje imale dovoljno svetlosti.

## Prinos i Upotreba

Ova sorta nije slučajno dobila ime – izuzetno je plodna. Kada je u pitanju Cacanska rodna prinos po stablu, on u punoj rodnosti može dostići i preko 30–40 kg, pod uslovom da se primenjuju adekvatne agrotehničke mere.

Plod je bogat šećerom, zbog čega je sljiva cacanska rodna za rakiju jedan od prvih izbora domaćih proizvođača. Daje aromatičnu i kvalitetnu rakiju, ali je podjednako dobra i za sušenje ili stonu upotrebu.

## Poređenje sa drugim sortama

Iako su sadnice sljiva cacanska lepotica takođe veoma tražene (posebno zbog krupnoće ploda i ranijeg zrenja), Čačanska rodna ostaje neprikosnovena kada je u pitanju ukupan sadržaj šećera i pogodnost za preradu.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-sljive', 250::numeric, null::numeric, false, '/sadnice/sadnice-sljive-cacanska-rodna.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Šljive Čačanska Lepotica', 'sadnice-sljive-cacanska-lepotica', '## Sadnice šljive Čačanska lepotica – rana domaća sorta krupnih plodova

Sadnice Šljive Čačanska Lepotica (Prunus domestica) je jedna od najcenjenijih i najpopularnijih ranih sorti šljive, stvorena u Institutu za voćarstvo u Čačku. Zahvaljujući ranom vremenu zrenja, redovnoj i obilnoj rodnosti i visokom kvalitetu plodova, ova sorta je podjednako tražena za savremene voćnjake i za porodična dvorišta.

Plodovi su krupni (najčešće oko 35–45 g), jajasti do okruglo-jajasti, tamnoplave boje sa izraženim pepeljkom. Meso je žućkastozeleno, čvrsto, sočno i veoma ukusno – skladnog slatko-nakiselog odnosa, pri čemu se koštica lako odvaja od mesa. Odlična je za svežu potrošnju, ali i za rakiju, džemove, slatko i sušenje.

## Zašto izabrati šljivu Čačanska lepotica?

• Rano vreme zrenja: Stiže za berbu već krajem juna ili početkom jula, kada na tržištu još nema velike ponude šljiva.
• Samooplodnost i redovan rod: Potpuno je samooplodna i rađa obilno i redovno svake godine (uz odgovarajuću rezidbu i negu).
• Odličan kvalitet i transportabilnost: Čvrsti i krupni plodovi dobro podnose berbu, manipulaciju i prevoz.
• Dobra prilagodljivost: Uspeva u različitim proizvodnim rejonima i dobro podnosi zimske mrazeve.

## Osnovne karakteristike sadnice

• Vrsta i sorta: Šljiva – Čačanska lepotica (Prunus domestica)
• Vreme zrenja: Kraj juna – prva polovina jula (rana sorta)
• Prvi rod: 2. – 3. godina nakon sadnje
• Krupnoća ploda: 35 – 45 g (krupni, tamnoplavi plodovi sa pepeljkom)
• Odvajanje koštice: Lako se odvaja od mesa ploda
• Preporučeni razmak sadnje: 2,5 – 3,5 m u redu × 4 – 5 m međuredno (zavisno od podloge i uzgojnog oblika)
• Položaj i zemljište: Sunčani položaji; plodno, rastresito i dobro drenirano zemljište (bez zadržavanja vode)
• Oprašivanje: Samooplodna sorta (dodatni oprašivači nisu neophodni, ali mogu poboljšati ujednačenost prinosa)

## Saveti za sadnju i održavanje

Sadnice šljive Čačanska lepotica najbolje je saditi u jesen (od opadanja lišća do pojave jakih mrazeva) ili u rano proleće. Prilikom sadnje važno je da spojno mesto (kalem) ostane iznad površine zemlje i da sadnica dobije dovoljno vode za dobro ukorenjavanje. Redovna zimska i zelena rezidba pomaže u održavanju prozračne krune, krupnoće plodova i zdravlja stabla, dok preventivna zaštita u ključnim fazama razvoja čuva plodove od truleži i bolesti.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-sljive', 250::numeric, null::numeric, false, '/sadnice/sadnice-sljive-cacanska-lepotica.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Kardinal Breskve', 'sadnice-kardinal-breskve', 'Sadnice Breskve Kardinal (Cardinal) – Krupni, Sočni Plodovi i Prvoklasna Rana Berba

Sadnice Kardinal Breskve je jedna od najpoznatijih i najcenjenijih ranih sorti breskve, izuzetno omiljena među voćarima i ljubiteljima osvežavajućeg letnjeg voća. Prepoznatljiva po atraktivnim, intenzivno crvenim plodovima i sočnom žutom mesu, ova sorta pruža savršen spoj lepote, bogatog ukusa i rane berbe.

Sazreva u prvoj polovini jula, u vreme kada je potražnja za svežim voćem na vrhuncu, što je čini izuzetno profitabilnom za komercijalni uzgoj, ali i dragocenim ukrasom svakog porodičnog voćnjaka.

Zašto Odabrati Sadnice Breskve Kardinal?

• Atraktivan Izgled Ploda: Plodovi su krupni do srednje krupni (150–200 g), okrugli, sa prelepim rumenilom koje prekriva većinu površine ploda.
• Izvanredan Osvežavajući Ukus: Meso je žuto, čvrsto, izuzetno sočno, slatko sa blagim osvežavajućim kiselinama i prepoznatljivom aromom.
• Rano Stupanje na Rod: Sadnice brzo prorode i daju stabilne, obilne prinose svake godine.
• Visoka Tržišna Vrednost: Zbog ranog dospeda i odlične transportabilnosti, Kardinal uvek brzo pronalazi put do kupaca.
• Otpornost na Transport: Plodovi su dovoljno čvrsti da dobro podnose berbu, pakovanje i prevoz do krajnjeg potrošača.

Karakteristike Sorte i Uzgoja

• Vreme Zrevanja: Prva polovina jula (oko mesec dana pre sorte Redhaven)
• Težina Ploda: 150 g – 200 g
• Boja Ploda i Mesa: Žuta osnova sa intenzivno crvenim pokrovom / Meso žute boje
• Orašivanje: Samooplodna sorta (ne zahteva oprašivače u blizini)
• Podloga: Vinogradska breskva (obezbeđuje odličnu kompatibilnost i bujnost)

Voćne sadnice breskve,sorte”Kardinal”poreklom je iz SAD.Sorta je nastala u Dzordziji.Kardinal je rana sorta i sazreva 19 dana pre sorte Red Heven. Stablo je male bujnosti i cveta srednje rano.Srednje obilno rađa.Koštica se delimično odvaja od mesa i ima tendenciju pucanja.Plod je srednje krupan do krupan sa izrazenom bradavicom,pokožica je žućkasta,obojena crvenom bojom u vidu sitnih i isprekidanih pruga po celom plodu.Stablo je osetljivo na niske zimske temperature I na tafrinu.Zbog osetljivosti na mrazeve gaji se u toplijim krajevima.Ima slabije klijav polen i oscilacije u rodu, pa je treba gajiti u mešovitom zasadu sa drugim sortama.U takvim zasadima sorta breskve Kardinal ce imati obilan rod.Podloga na kojoj se kalemi Kardinal je vinogradarska breskva.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-breskve', 250::numeric, null::numeric, false, '/sadnice/sadnice-kardinal-breskve.webp', '/sadnice/sadnice-kardinal-breskve-2.webp', array['/sadnice/sadnice-kardinal-breskve-2.webp']::text[], 'in_stock'),
  ('Sadnice Vinogradarske Breskve', 'sadnice-vinogradarske-breskve', 'Izuzetno stara sorta breskve,koja se nekalemi,vec se proizvodi iz košturkva(semena).Breskva je ukusna(slatka).

Za razliku od kalemnjenih breskvi,ova breskva ima dost vecu nutritivnu vrednost,jer ima dosta više puta minerala i vitamina od kalemljene.

Takode dale ko je otpornija na bolesti i šugu i nije joj potrebno nikakvo prskanje.Takode od njih može da se pravi izuzetno kvalitetan dzem.

## Sadnice Vinogradarske Breskve

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-breskve', 250::numeric, null::numeric, false, '/sadnice/sadnice-vinogradarske-breskve.webp', '/sadnice/sadnice-vinogradarske-breskve-2.webp', array['/sadnice/sadnice-vinogradarske-breskve-2.webp']::text[], 'in_stock'),
  ('Sadnice Breskve Red Heven', 'sadnice-breskve-red-heven', 'Voćne sadnice Breskve Redheven potiču iz SAD.

Poznat je širom sveta kao jedna od najboljih sorti breskve.

Red-Haven je najzastupljenija sorta svih vremena svuda u svetu.Ukrštanje (Halehaven x Kalhaven) je izvršeno u Mičigenu 1940 godine.Neposredno po uvođenju u proizvodnju postala je standard u pogledu otpornosti na niske temperature i kvalitet ploda.Kod nas na nasem podneblju sorta breskve Red Heven se odlicno pokazala i ima je dosta zasadjeno.

Iz godine u godinu sve veca je potraznja za Red Hevenom I ostalim sortama Hevena. Plod je srednje krupan do krupan,okrugao,pokožica srednje maljava, intenzivno žuta,a sa sunčane strane jarko crvene boje.Koštica se odvaja od mesa kad sazri.Vreme zrenja je kraj jula i početak avgusta.Dobro podnosi transport,pogodna je za stonu potrošnju i industrijsku preradu.Stablo je umereno bujno.Osetljiva je na:lisne vaši,breskvinog savijača i tafrinu.Ima obilnu rodnost,često prerodi pa je obavezno proredjivanje plodova.Najpogodnija je za gajenje u oblastima sa hladnijom klimom.Dobro podnosi hladnoću tokom zime.Podloga na koju se kalemi je vinogradarska breskva.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Voćne sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-breskve', 250::numeric, null::numeric, false, '/sadnice/sadnice-breskve-red-heven.webp', '/sadnice/sadnice-breskve-red-heven-2.webp', array['/sadnice/sadnice-breskve-red-heven-2.webp']::text[], 'in_stock'),
  ('Sadnice Ukrasnog Gloga', 'sadnice-ukrasni-glog', 'Crataegus laevigata paul s scarlet ili crveno cvetni glog je veoma atraktivan srednji lišćar u fazi cvetanja do šest metara visine. Reč je o srednjem lišćaru ili listopadnom grmu ovalne, guste krošnje( širine četiri metra i više).

Sadnice Ukrasnog Gloga – Listovi su sitni, rasečeni na tri do pet delova, nejednako nazubljeni, sa donje strane svetlo plavkasto zeleni a sa gornje strane što se tiče tipa zemljišta, ali ne podnosi suvišnu vodu. Dobro podnosi orezivanje i aero zagadjenje.

Niste sigurni da je ova sorta Sadnice Ukrasnog Gloga pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'ukrasno-drvece', 4000::numeric, null::numeric, false, '/sadnice/sadnice-ukrasni-glog.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Pitomi Kesten', 'sadnice-pitomi-kesten', '## U novije vreme kultivisanjem dobile su se forme kestena koje se koriste za proizvodnju plodova. Pitomi kesten daje velike plodove, a neke forme mogu dati i plod veličine jajeta. Biljka produkuje obilje lisne mase i veliku koršnju koja može dati čak i nekoliko stotina kilograma ploda.

## Sadnice Pitomi Kesten samoniklo raste u južnoj Evropi, a kod nas se može naći kao šumska biljka. Oblik krošnje, kao i veličina listova dosta podsećaju na hrast, a to je zato što pripada istoj porodici kao hrast i bukva.

Sadnice Pitomi Kesten je acidofilna biljka, odnosno zahteva kiselo zemljište, te je za njegov uzgoj brdski predeo u Šumadiji povoljniji od Vojvodine. Reč je o veoma otpornoj biljci, pogodnoj za uzgoj u različitim uslovima.

Sadnice Pitomi Kesten ne napadaju invazivne štetočine koje mogu uzrokovati oštećenja na listovima ili plodovima. Pošto se ova biljka gaji u vrtu sa ciljem da se pored dekorativnosti mogu koristiti i plodovi, onda se mere zaštite moraju uskladiti sa organskim principima. Za zaštitu mogu se koristiti Vegard i Cerealis ili King bo i Trejner od aprila do septembra. Mogu se primenjivati stimulatori poput Rganika i Ekstrasola ili bakterija od maja do septembra. Kao prihranu najbolje je koristiti Slavol ili Unistart, i to u aprilu, maju i julu.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'ukrasno-drvece', 1000::numeric, null::numeric, false, '/sadnice/sadnice-pitomi-kesten.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Zlatni Evonimus', 'sadnice-zlatni-evonimus', 'Sadnice Zlatni Evonimus

Sadnice Zlatni Evonimus (Euonymus japonicus „Aureomarginatus“) – Zlatno-Zeleni Sjaj i Zvezda Svake Bašte

Zlatni evonimus (japanska kurika) je jedan od najdramatičnijih i najzahvalnijih zimzelenih grmova za dekoraciju eksterijera. Prepoznatljiv je po svojim sjajnim, kožastim listovima čije je središte tamnozeleno, a obod obrubljen jarko žutom, zlatnom bojom. Ova biljka unosi svetlost, živost i kolorit u vrt tokom cele godine, ne gubeći svoju lepotu ni pod snegom.

Bilo da ga gajite kao pojedinačni ukrasni grm, u saksijama na terasi, ili od njega formirate upečatljivu nisku živu ogradu i borduru, zlatni evonimus je nenadmašan izbor za stvaranje vizuelnog kontrasta.

Zašto Odabrati Sadnice Zlatnog Evonimusa?

• Zlatno Zelenilo Tokom Cele Godine: Zimzelena vrsta koja zadržava svoje sjajne, šarene listove i tokom najhladnijih zimskih meseci.
• Univerzalna Primena: Savršen za niske žive ograde, bordure pored staza, alpinetume (kamenjare), pa čak i za sadnju u ukrasnim saksijama i žardinjerama.
• Izuzetna Otpornost: Odlično podnosi gradske uslove, zagađen vazduh, oštre zimske mrazeve i skromnije tipove zemljišta.
• Lako Oblikovanje: Izuzetno dobro podnosi orezivanje – možete ga formirati u kugle, kocke ili održavati željenu visinu bordure.
• Svetlost u Senovitim Uglovima: Svojom zlatnom bojom efikasno „rozbija“ monotoniju i osvetljava tamnije delove dvorišta.

Karakteristike Biljke i Uzgoja

• Visina Rasta: 1 m – 1.5 m (lako se održava na manjoj visini orezivanjem)
• Položaj: Sunce do polusenka (na sunčanom mestu žuta boja lista je najintenzivnija)
• Rastojanje za Borduru/Ogradu: 30 cm – 40 cm (3 sadnice po dužnom metru)
• Zemljište: Skromnih zahteva, uspeva na gotovo svim tipovima dobro drenažnog zemljišta
• Orezivanje: Po potrebi u proleće i kasno leto radi zgušnjavanja i održavanja forme

Evonimus fortunei

Zimzeleni polupuzavi grm visine do 40 cm i širine do 80 cm. Gusto pokriva tle. Listovi eliptični, tamnozeleni. Biljka bez posebnih zahteva. Uspeva na suncu i u senci. Dobro podnosi gradske uslove. Može da se orezuje. Pojedinačna sadnja na manjim površinama i u žardinjerama. Sadnja u obliku fleka u perenjacima (cvetnjacima), na grobovima, atrijumima i pod drvećem.', 'bastensko-cvece', 500::numeric, null::numeric, false, '/sadnice/sadnice-zlatni-evonimus.webp', null, '{}'::text[], 'out_of_stock'),
  ('Sadnice Mini Nektarine', 'sadnice-mini-nektarine', '## Sadnice Mini Nektarine sorte Nana ima plod bez dlačica. Raste kao i Bonanca. Plodovi su blistavo crveni i žutog mesa. Prelepog su ukusa i vizuelnog izgleda. Vreme zrenja mini nektarine je sredinom jula meseca. Podloga na kojoj se kalemi mini nektarina je vinogradarska breskva.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'stubasto-i-mini-voce', 500::numeric, null::numeric, false, '/sadnice/sadnice-mini-nektarine.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Drena', 'sadnice-drena', 'Sadnice Drena (Cornus mas), pripada porodici Cornaceae ili drenova. Poznat je i po nazivima drenjina, bila svibovina, crveni drijenak, drenak, drenić, drenjula, drinika, drenovina, rumeni dren, šupaljka.

Vrsta Cornus alba raste u gradskim sredinama. Iako kod nas za sada ne postoji intenzivno gajenje drena, na tržištu se nalazi širok spektar različitih proizvoda i prerađevina dobijenih od njegovog ploda.

## Samonikli grm koji raste svuda

Sadnice Drena je listopadni grm ili niže drvo, visine do 6 m, zaobljene i guste krošnje. Mlade grančice su zelenosmeđe boje i blago dlakave. Listovi su jajasti i stoje nasuprot dugim, izvučenim vrhovima. Cvetovi drena su žuti i pojavljuju se pre listanja, sabrani u štitaste cvasti. Dren cveta u februaru i martu.

Može da raste svuda, ali je najviše zastupljen na suvim, sunčanim i kamenitim stranama svetlih listopadnih šuma u zajednici s drugim grmljem i šibljem. Dren može biti rasprostranjen i na 1.300 m nadmorske visine. Plod je duguljasta koštunica, crvene boje, prijatnog, kiselkastog ukusa, a dozreva početkom jeseni. Beru se zreli plodovi i kora drveta, koja se suši na suncu ili umerenoj toploti.

Prinos samoniklog drena, u prirodi, je oko 10 kg po biljci, ali savremenim istraživanjima u oplemenjavanju i selekciji, stvoreni su kultivari drena čiji je prinos 20-50 kg po biljci. Na površini od jednog hektara, uz 750-2.400 biljaka, to iznosi oko 20.000-25.000 t/ha. Vrlo je otporan na bolesti i štetočine, pa je idealan za ekološko gajenje.

## Idealan za eko uzgoj i daje obilne prinose

Razmnožavanje je najuspešnije kada se obavi kalemljenjem, na spavajući pupoljak, krajem jula i početkom avgusta. Moguće je razmnožavati ga i položenicama kada pupoljci nabubre, što se radi krajem marta i početkom aprila, ali i tokom jeseni.

Dren ima veliku hortikulturnu ulogu. Zbog svog zanimljivog izgleda on traje kroz više sezona u godini. Već u kasnu zimu i rano proleće (od februara do aprila), dren počinje da cveta, pre drugih biljaka, pa njegovi zlatnožuti cvetovi pružaju očaravajući prizor. Krajem leta i početkom jeseni, na mesto cvetova dolaze zreli, crveni plodovi, koji imaju i estetsku vrednost.

Jesenja boja listova nije naročito zanimljiva. Dren se može saditi samostalno, u grupama, kao zaštita od vetra, živica, za sprečavanje erozije, ali i kao granica između imanja. Zbog izuzetne sposobnosti za prilagođavanje i skromnih zahteva za rast, na manjim površinama vrste Cornus mogu da postanu invazivne, tako da je potrebno obratiti pažnju na njihovo širenje.

## Ulje, zamena za kafu i čaj od drena

Plod i kora se piju kao čaj, kao lek protiv bolesti creva i groznice, protiv proliva. Od zrelih plodova priprema se ukusan pekmez, voćni sok i vino. Od plodova drena peče se rakija. Od semenki se može dobiti vrlo mala količina jestivog ulja. Pržene, a zatim i mlevene semenke mogu da se koriste kao zamena za kafu.

U svetu trenutno pokušavaju da popularizuju upotrebu i konuzmaciju drena zbog njegovog povoljnog uticaja na zdravlje i visoke prehrambene vrednosti. Plodovi drena sadrže veliku količinu antioksidanasa koji stvaraju zaštitu od štetnih slobodnih radikala. Oni su povezani s nižom učestalošću i nivoom smrtnosti koju uzrokuju tumori i bolesti srca. Antocijani, iz plodova, imaju antioksidaciona i protivupalna svojstva. Dren, takođe, sadrži i šećere, sluz, organske kiseline, pektine. Veoma je bogat izvor vitamina C, pa u zavisnosti od genotipa i porekla, može da sadrži i do dva puta veću količinu tog vitamina od npr. ploda narandže.

## Bogat izvor zdravlja

Za pripremu džema je potrebno: 2 kg plodova drena, 0,5 kg šećera. Zrele plodove drena treba oprati, staviti u široku posudu i zagrevati na laganoj vatri dok ne omekšaju i odvoje se od koštice. Dobijenu masu zatim treba ispasirati, a potom pomešati sa šećerom. Kuvati uz neprekidno mešanje do poželjne gustine. Čiste tegle najpre treba zagrejati, pa u njih sipati džem dok je još vruć. Otvorene tegle s džemom ostavimo da odstoje jedan dan, a drugog dana ih zatvaramo dvostrukim celofanom.

Sok od drena priprema se od 1 kg plodova, 200 g šećera i 0,5 dcl vode. Plodove drena treba oprati i očistiti, preliti vodom i zagrevati na laganoj vatri. Kuvati još nekoliko minuta, nakon što smesa provri, a onda propasirati, dodati šećer i ponovo nastaviti kuvanje. U zagrejane flaše zatim treba uliti vrući sok, začepiti, umotati u krpe i ostaviti da se ohladi.

Džem od drena, kao lek za probavne probleme, priprema se od jednake količine plodova drena i šećera. Smesu je potrebno kuvati uz neprekidno mešanje 2 sata, drvenom kašikom, pa potom sipati u zagrejane tegle.

Drvo drena, zbog njegove tvrde i teške strukture, može da posluži za razne namene. Može biti iskorišćeno za izradu merdevina, delove za alat i ostale proizvode načinjene od drveta. Zbog svog ranog cvetanja dren je odlična paša za pčele koje već tada polako počinju da izlaze na otvoreno.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'bobicasto-i-jagodicasto-voce', 1000::numeric, 800::numeric, false, '/sadnice/sadnice-drena.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Hortenzije', 'hortenzija', 'Sadnice Hortenzije

Hortenzija je biljka koja se može uzgajati u vrtovima ili zatvorenom prostoru bez mirisa.

Hortenzija je u kući ograničenog trajanja.

Ako dok miruje ostane na hladnom mestu i u saksiji cvetaće i sledeće godine.

Neki smatraju da potiče iz porodice kamenika (Caxifagaceae), a drugi da pripada porodici Hydrangeaceae.

Vrsta Hydrangea macorophylla uzgaja se za ukrašavanje domova.

Potice iz Japana, a donešena je u Evropu 1790.godine.

Cvetovi su pretešno sterilni i ne daju seme, ali stvaraju čarobne razbarušene loptice koje svako obožava.

Vrlo je otporna, ali brzo vene bez vode. Čim se zalije brzo se oporavi ali ne treba je često ostavljati suvu jer je to iscrpljuje i jednom se može desiti da se osuši.

Cvetovi Hortenzije su prirodno ruzičasti, ali ako se biljka zaliva sa aluminijum sulfatom, cvetovi primaju plave tonove. Međutim ako se prestane zalivati aluminijum sulfatom cvetovi ponovo dobijaju ružičastu boju.

Postoje i potpuno beli varijeteti.

Najlepši su varijeti “Lace Cap”, skroz beli. Oni imaju spljoštene cvetne grude na kojima su spoljašnji cvetovi otvoreni dok su unutrašnji jos u pupoljku što biljci daje prelep čipkast izgled.

Hortenzije se obično prodaju u pupoljku, ali kad se već naslućuje boja. Biljka se sadu u vrtu, saksiji i koristi za rezan cvet.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'bastensko-cvece', 600::numeric, null::numeric, false, '/sadnice/hortenzija.webp', '/sadnice/hortenzija-2.webp', array['/sadnice/hortenzija-2.webp']::text[], 'in_stock'),
  ('Sadnice Patuljaste Breskve', 'sadnice-patuljaste-breskve', '## Sadnice patuljaste breskve – kompaktno stablo za dvorište, terasu i saksiju

Sadnice Patuljaste Breskve (Prunus persica – patuljasta forma) idealno je rešenje za sve koji žele ukusne, sočne i aromatične breskve, ali nemaju prostora za klasičan voćnjak. Zahvaljujući prirodno niskom rastu i zbijenoj kruni, ova sadnica odlično uspeva u manjim dvorištima, na terasama, balkonima i u većim saksijama ili žardinjerama.

Pored toga što daje kvalitetne plodove već u 2. do 3. godini nakon sadnje, patuljasta breskva u proleće privlači pažnju bogatim, dekorativnim cvetanjem, pa istovremeno ima i ukrasnu vrednost. Plodovi su srednje do krupne veličine, privlačne boje, slatkog i osvežavajućeg ukusa, odlični za svežu potrošnju.

## Zašto izabrati sadnice patuljaste breskve?

• Idealna za ograničen prostor: Kompaktna visina (najčešće oko 1,2–1,8 m) omogućava uzgoj u saksijama, žardinjerama i malim okućnicama.
• Lakša berba i nega: Sve grane i plodovi su lako dostupni bez merdevina, što olakšava orezivanje, proređivanje plodova i branje.
• Brzo stupanje u rod: Prvi plodovi se očekuju već 2–3 godine nakon sadnje uz pravilnu negu.
• Dekorativan izgled: Zbijena krošnja i bogato prolećno cvetanje lepo se uklapaju u uređenje dvorišta ili terase.

## Osnovne karakteristike sadnice

• Vrsta sadnice: Patuljasta breskva (Prunus persica)
• Visina biljke: Kompaktna (oko 1,2 – 1,8 m, zavisno od uzgoja i orezivanja)
• Vreme zrenja: Jul – avgust (zavisno od sorte i mikrolokacije)
• Prvi rod: 2. – 3. godina nakon sadnje
• Plod: Srednje krupan do krupan, sočan, aromatičan, slatkog ukusa
• Uzgoj u saksiji: Da (preporučena saksija/žardinjera zapremine minimum 30–50 l)
• Razmak sadnje (na otvorenom): 1,5 – 2 m u redu × 2,5 – 3 m međuredno
• Položaj i zemljište: Potpuno sunčan položaj; plodno, rastresito i dobro drenirano zemljište
• Oprašivanje: Uglavnom samooplodna (za ujednačeniji rod poželjno je sunčano i zaštićeno mesto)

## Saveti za sadnju i održavanje sadnice patuljaste breskve

Patuljasta breskva se može saditi u jesen (nakon opadanja lišća) ili u rano proleće. Ako se sadi u saksiju ili veliku žardinjeru, na dno je obavezno staviti drenažni sloj (šljunak ili glinene granule) i koristiti kvalitetan supstrat sa dobrom propusnošću. Biljka zahteva puno sunca, redovno zalivanje tokom toplih i suvih dana (naročito u posudama, jer se supstrat brže suši), kao i prolećnu zaštitu i umereno orezivanje radi održavanja željenog oblika i krupnoće plodova.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'stubasto-i-mini-voce', 500::numeric, null::numeric, false, '/sadnice/sadnice-patuljaste-breskve.webp', null, '{}'::text[], 'in_stock'),
  ('Crveni Hrast', 'crveni-hrast', '## Crveni Hrast (Quercus rubra)

## Crveni hrast (Quercus rubra) je listopadno drvo visine 30 – 45m, široko zaobljene krune i stabla prečnika do 1.5m.

Ova vrsta hrasta je jako otporna na niske temperature, izuzetno brzo raste, ima jaku izdanički snagu (50 cm godišnje).

Uspeva vrlo dobro i na siromašnim zemljištima, koja mogu biti i kisela, a naročito mu odgovaraju peskovito-ilovačasta.

Dobro podnosi senku i otporan je na aerozagađenja. Dostiže visinu do 45 metara, a prečnik debla i do 1.5 metra pa je pogodan za pošumljavanje.

Crveni hrast je ekonomski cenjena vrsta zbog kvalitetnog drveta.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'ukrasno-drvece', 1500::numeric, 1000::numeric, false, '/sadnice/crveni-hrast.webp', '/sadnice/crveni-hrast-2.webp', array['/sadnice/crveni-hrast-2.webp']::text[], 'in_stock'),
  ('Sadnice Stalnorađajuće Jagode', 'sadnice-stalnoradjajuce-jagode', 'Stalnorađajuće (remontantne) jagode su sorte koje rađaju više puta tokom godine – od kasnog proleća pa sve do prvih mrazeva. Odlikuju se dugim periodom cvetanja i stalnim formiranjem plodova, pa su idealne za one koji žele sveže jagode tokom cele sezone.

Osobine:

• 🍓 Period plodonošenja: od maja do oktobra
• 🌞 Položaj: sunčano i polusenovito mesto
• 🌱 Sadnja: proleće ili jesen
• 💧 Zalivanje: redovno, naročito u sušnim periodima
• 🌾 Razmak pri sadnji: 25–30 cm između biljaka, 40–50 cm između redova
• 🌿 Tip biljke: višegodišnja, kompaktna, otporna na bolesti
• 🍯 Plodovi: krupni, sočni, izrazito aromatični i slatki

Prednosti:✅ Više berbi godišnje✅ Pogodne za uzgoj na otvorenom, u plastenicima i saksijama✅ Odlične za svežu potrošnju, kolače, džemove i zamrzavanje

Napomena:Za maksimalan prinos preporučuje se redovno uklanjanje starog lišća i prihranjivanje tokom vegetacije.

Sigurno ste mnogo puta videli na televiziji kako u razvijenim zamljama uzgajaju jagode koje stižu u jesen i zapitali kako je to moguće.

To je izvodljivo sa stalnoradjajucim jagodama.

## Sadnice Stalnorađajuće Jagode – Slatki plodovi od proleća do prvih mrazeva

Da li želite da uživate u domaćim, mirisnim jagodama tokom celog leta, a ne samo u maju? Naše Sadnice Stalnorađajuće Jagode (poznate i kao mesečarke) omogućavaju vam berbu koja traje mesecima. Ove sorte su savršen izbor za bašte, ali i za uzgoj u saksijama na balkonima.

## Zašto odabrati naše sadnice?

Kada se razmatraju sadnice jagoda cena je često presudan faktor, ali bitan je i kvalitet korena. U našoj ponudi fokus je na zdravom sadnom materijalu:

• Kontejnerske sadnice jagoda prodaja: Naše sadnice dolaze u posebnim kontejnerima (čaurama), što znači da je koren zaštićen i spreman za stopostotni prijem bez obzira na doba godine.
• Dugovečnost: Ove jagode rađaju u više talasa, pružajući vam sveže plodove konstantno.

## Dostupnost i lokacije

Ponosni smo što naše proizvode možemo ponuditi kupcima širom zemlje. Ako vas zanima prodaja sadnica jagoda Kruševac i okolina su naše primarno područje gde nas možete posetiti i lično se uveriti u kvalitet. Takođe, pokrivamo i druge regione, pa su naše sadnice jagoda Čačak i okolna mesta prepoznala kao pouzdan izbor za profesionalne zasade.

## Kako do sadnica?

Iako se često pretražuje pojam stalnorađajuće jagode kupujemprodajem, direktna kupovina iz proverenog rasadnika nudi vam garanciju sorte i stručnu podršku pri sadnji. Naša sadnice jagoda cena je prilagođena tržištu, bilo da uzimate par komada za hobi ili veće količine za ozbiljnu proizvodnju.

Savet plus: Stalnorađajuće jagode vole redovno prihranjivanje i sunčane pozicije. Uz malo pažnje, vaša prva berba će biti slađa nego ikada!

Jako ukusne i imaju divan miris. Odlične sorte stalnoradjajucih jagoda ako želite da pojedete po koju domaću jagodu kada nema da se kupi. Stalnorađajuće jagode sazrevaju od sredine maja do prvih jesenjih mrazeva. Imaju ukusne plodove sa dobro izbalansiranim odnosom šećera i kiselina predivne arome sa sjajnim mirisom. Otporne na bolesti. Sadnice stalnoradjajucih jagoda se sade u proleće ili krajem avgusta sve do oktobra. Stalnoradjajuce jagode se sade u baštama, vrtovima. Uspevaju posađene i na druge načine: u saksijama, u žardinjerama, na terasama i na bilo kom mestu gde ima sunca, zemlje i vode. Postupak sadnje stalnoradjajucih jagoda, prehrane i održavanja je isti kao kod uobičajenih sorti.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'bobicasto-i-jagodicasto-voce', 200::numeric, 150::numeric, false, '/sadnice/sadnice-stalnoradjajuce-jagode.webp', '/sadnice/sadnice-stalnoradjajuce-jagode-2.webp', array['/sadnice/sadnice-stalnoradjajuce-jagode-2.webp']::text[], 'in_stock'),
  ('Sadnice Sibirskog Bresta', 'sadnice-sibirskog-bresta', 'Sadnice Sibirskog Bresta – ulmus pumila je vrsta drveta koji veoma brzo raste i zato se veoma često sadi u vrtovima. Ukoliko želite brzorastuće drvo koje će vam napraviti hlad u vrtu, onda je ovo idealna vrsta za to. Dostiže visinu 10-20 m. Listovi su dugi, asimetrični i tokom jeseni menjaju boju od tamno zelene do žute. U ponudi su mlade sadnice visine 40-50 cm.

Sadnice Sibirskog Bresta

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'ukrasno-drvece', 1500::numeric, null::numeric, false, '/sadnice/sadnice-sibirskog-bresta.webp', null, '{}'::text[], 'out_of_stock'),
  ('Sadnice Ukrasna Jabuka', 'ukrasna-jabuka-2', 'Ukrasna jabuka – malus floribunda je najlepša u vreme cvetanja. Ima tamno roze cvetove koji ne mogu ostati neprimećeni tokom proleća. Kada ne cveta, ukras ove biljke je crvena boja lista. List bledi tokom letnjih meseci, pa dobija zelenu boju. Dostiže visinu 4-5 m. Plodovi se javljaju u avgustu i prava su atrakcija za ptice. U ponudi su sadnice u kontejneru visine 150-160 cm.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'ukrasno-drvece', 1500::numeric, null::numeric, false, '/sadnice/ukrasna-jabuka-2.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnica Kuglasta Katalpa', 'sadnice-kuglasta-katalpa', 'Visina sadnice 2 metra, visina kalema 1.80 m

Sadnica Kuglasta Katalpa – Zanimljiva i atraktivna forma, pravilne kuglaste krošnje, raste 3,5-5m. Cveta tokom maja-juna. Cvetovi su trubičasti, belo-ružičasti u uspravnim cvastima, dugi do 20 cm. Listovi su krupni srcoliki. U našim uslovima otporna na niske temperature i mraz. Visina sadnice oko 2-3m.

Sadnica Kuglasta Katalpa – Najviše joj odgovaraju otvoreni položaji, najvećim delom dana izloženi suncu. Nije zahtevna po pitanju zemljišta dovoljno je da bude umereno vlažno do vlažno. U našim uslovima otporna na niske temperature i mraz. Pogodna je i za manje vrtove, kao soliterno stablo.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'ukrasno-drvece', 4000::numeric, null::numeric, false, '/sadnice/sadnice-kuglasta-katalpa.webp', '/sadnice/sadnice-kuglasta-katalpa-2.webp', array['/sadnice/sadnice-kuglasta-katalpa-2.webp']::text[], 'in_stock'),
  ('Sadnice Grandiflora(Zimzelena Magnolija)', 'sadnice-grandiflorazimzelena-magnolija', '## Sadnice Grandiflora(Zimzelena Magnolija) (Magnolia grandiflora) – kraljica dvorišta sa krupnim belim cvetovima

Sadnice Grandiflora(Zimzelena Magnolija) (Magnolia grandiflora) važi za jednu od najlepših i najprestižnijih dekorativnih vrsta za uređenje dvorišta, vrtova i parkova. Za razliku od listopadnih magnolija koje cvetaju u rano proleće pre listanja, Grandiflora zadržava svoje krupne, kožaste, sjajno tamnozelene listove tokom cele godine, dok njeni raskošni cvetovi krase biljku od kraja proleća pa sve do kasnog leta.

Cvetovi su impozantne veličine (prečnika 15 do 25 cm), snežnobele boje, satenskih latica i opojnog, prijatnog mirisa sa notom limuna. Zahvaljujući piramidalnoj, gustoj krošnji i egzotičnom izgledu, ova magnolija predstavlja pravi centralni ukras svakog vrta (soliterno stablo) i daje prostoru luksuzan, mediteranski karakter tokom svih dvanaest meseci.

## Zašto izabrati zimzelenu magnoliju Grandiflora?

• Zimzelena tokom cele godine: Krupni, sjajni tamnozeleni listovi (sa baršunasto rđastom donjom stranom) ne opadaju u jesen, pa dvorište ostaje zeleno i zimi.
• Gigantski mirisni cvetovi: Krupni beli cvetovi prečnika do 25 cm pojavljuju se postepeno od maja/juna do avgusta i šire prijatan miris.
• Kraljevski izgled u dvorištu: Pravilna, gusta krošnja čini je savršenim centralnim drvetom na travnjaku ili ispred kuće.
• Dobra otpornost kada se ukoreni: Odrasla stabla bez problema podnose kontinentalne zime i mrazeve do -18 °C (uz zaštitu od jakih zimskih vetrova u prvim godinama).
• Dugovečna i otporna biljka: Retko je napadaju bolesti i štetočine, a uz minimalno održavanje postaje višedecenijski ukras imanja.

## Osnovne karakteristike sadnice

• Vrsta i sorta: Zimzelena magnolija – Grandiflora (Magnolia grandiflora)
• Tip biljke: Zimzeleno ukrasno drvo (guste, piramidalne krošnje)
• Visina u punom rastu: 6 – 12 m (sporijeg do umerenog rasta)
• Vreme cvetanja: Maj / jun – avgust
• Cvet: Izuzetno krupan (15 – 25 cm), snežnobeo, intenzivnog i prijatnog mirisa
• List: Krupan, čvrst, kožast, sjajno tamnozelen odozgo, rđasto-baršunast odozdo
• Otpornost na mraz: Dobra (do -18 °C; mlade sadnice u prvoj i drugoj zimi zaštititi od jakih mrazeva i vetra)
• Preporučeni razmak sadnje: 4 – 6 m (najbolje dolazi do izražaja kao pojedinačno / soliterno stablo)
• Položaj i zemljište: Sunčani do polusenoviti položaji zaštićeni od hladnog vetra; plodno, humusno, blago kiselo i dobro drenirano zemljište

## Saveti za sadnju i održavanje

Zimzelenu magnoliju najbolje je saditi u proleće (kada prođe opasnost od jakih mrazeva) ili u ranu jesen, kako bi imala dovoljno vremena da se ukoreni pre zime. Odaberite osunčano ili blago zasenčeno mesto koje je zaštićeno od direktnih severnih vetrova. Prilikom sadnje u rupu dodajte kvalitetan humus ili kiseli treset, jer magnolija ne voli teška, zbijena i izrazito krečnjačka zemljišta.

Tokom prvih dve do tri godine nakon sadnje potrebno je redovno zalivanje u sušnim letnjim mesecima i malčiranje korena pred zimu (slojem borove kore ili suvog lišća). Orezivanje gotovo da nije potrebno – uklanjaju se samo eventualno suve ili oštećene grane nakon cvetanja.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'bastensko-cvece', 4000::numeric, null::numeric, false, '/sadnice/sadnice-grandiflorazimzelena-magnolija.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Magnolije(Susan)', 'magnolijasusani', 'Magnolia “Susan” je hibridna sorta nastala ukrštanjem Magnolia liliiflora “Nigra” i Magnolia stellata “Rosea”. Razvija se kao kompaktan listopadni grm okruglastog oblika, maksimalne visine i širine 2,5-4 m. Raste sporo. Cveta u drugoj polovini aprila, krupnim (10 do 15 cm), mirisnim cvetovima sa 6 latica ružičaste boje. Cveta oko 2-4 nedelje kasnije od Magnolia stellata i Magnolia x soulangiana, smanjujući tako rizik od oštećenja cvetova od kasnih prolećnih mrazeva. Može sporadično ponoviti cvetanje sredinom leta. Listovi su dugi od 10 do 15 cm.

Sadnice Magnolije(Susan) – Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'bastensko-cvece', 3500::numeric, null::numeric, false, '/sadnice/magnolijasusani.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Japanski Javor(Acer palmatum)', 'sadnice-japanski-javoracer-palmatum', 'Postoje različite vrste ovog drveća, ali uopšteno pojam japanski javor se odnosi na ACER JAPONICUM i ACER PALMATUM. Japanci su, koristeći prirodnu raznolikost i genetsku varijabilnost, stvorili mnoge kultivare i dali su im poetična imena koja je skoro nemoguće prevesti.

Sadnice Japanski Javor(Acer palmatum) u prirodi japanski javori rastu i do 7 metara, dok baštenske i saksijske sorte najčešće su visine od 60 cm do 3 m. Veoma su cenjeni zbog svojih mladih izdanaka prodorne svetlo zelene boje u proleće, jakog zelenila leti, crvenih i zlatnih nijansi u jesen i zanimljivog spleta grana tokom zime. Kao što i sami vidite, zanimljivi su tokom cele godine. Boja lista i sam njihov izgled su ukras ove biljke. Listovi mogu biti rascepani, sitni, krupni, trakasti, naborani, a zavisno od vrste javljaju se u zlatnoj, zelenoj, belo-zelenoj i crvenoj boji. Crveni javori su najinteresantniji u hortikulturi, jer su odličan kontrast zelenoj boji koja preovladava u vrtovima.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'ukrasno-drvece', 3000::numeric, null::numeric, false, '/sadnice/sadnice-japanski-javoracer-palmatum.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Lipe', 'lipa', 'U ponudi sadnice lipe visina 2 metra

Sadnice lišćara – Lipa – Tilia platyphyllos

Dostize visinu 25-30 m. Krošnja široko piramidalna, prečnika 10-20 m, na suncu zeleno srebrna.Koren snažan.

Listovi na naličju srebrno beli, u jesen žuti. Cveta posle kasne lipe. Otporna na gradske uslove. Vrsta svetlosti. Sadi se kao soliter i u grupama na parkovskim površinama.

Koristi se za drvorede. Može se kombinovati sa krupnolisnom i sitnolisnom lipom, radi produžetka perioda cvetanja. Veoma dekorativna.

## Povezani proizvodi

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'ukrasno-drvece', 1000::numeric, null::numeric, false, '/sadnice/lipa.webp', '/sadnice/lipa-2.webp', array['/sadnice/lipa-2.webp']::text[], 'in_stock'),
  ('Kaki Jabuka', 'kaki-jabuka', '## Sadnice Kaki Jabuka

Kaki jabuka (Japanska jabuka / Diospyros kaki) je drvenasta voćna vrsta poreklom iz Istočne Azije, poznata po svojim ukusnim, dekorativnim plodovima i visokoj otpornosti na bolesti.

## Sorte :

• Tipo
• Vanila

-Kaki ili japanska jabuka je voće iz porodice Diospyros. Kod nas je najzastupljenija vrsta Diospyros kaki i poreklom je iz Kine. Poznata je je kao vrlo lekovita voćka koja pomaže u održavanju imuniteta na visokom nivou. Sadrži dosta tanina pa ima opor ukus koji se prilično gubi kako sazreva.

Kako bi poprimili svoju punu aromu, plodovi moraju biti potpuno zreli, skoro crveni, pa se obično beru kasnije ujesen, nakon prvih mrazeva. Sazrevanjem, plod postaje sočan, sladak, i prijatnog ukusa, i tada može da se jede kašičicom.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'sadnice-jabuke', 1300::numeric, 1200::numeric, false, '/sadnice/kaki-jabuka.webp', '/sadnice/kaki-jabuka-2.webp', array['/sadnice/kaki-jabuka-2.webp']::text[], 'in_stock'),
  ('Sadnice Borovnice (BlueCrop)', 'borovnica-bluecrop', 'Američka borovnica Bluecrop je najpopularnija, srednje rana sorta. Raste od 120-180 cm u visinu i formira bogat i razgranat žbun. Listovi su zeleni, okruglo jajasti u jesen jarko crveni. Velike rodnost, jako ukusnih i čvrstih plodova srednje veličine.

Bluecrop je odlična za svežu konzumaciju kao i dalje prerađivanje. Prilagođena mehanizovanoj berbi. Podnosi orezivanje. Kao i svaka borovnica Bluecrop zahteva kiselo zemljište i obavezno zalivanje. Ukoliko je sadite u saksijama preporuka je staviti zemlju za rododendrone. Radi bolje oplodnje potrebno je imati više sadnica i više sorti.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'bobicasto-i-jagodicasto-voce', 700::numeric, null::numeric, false, '/sadnice/borovnica-bluecrop.webp', null, '{}'::text[], 'in_stock'),
  ('Sadnice Aronije', 'sadnice-aronije', '## Sadnice aronije (Nero) – lekovito bobičasto voće visoke otpornosti

Sadnice Aronije (Aronia melanocarpa), poznata i kao sibirska borovnica, jedna je od najotpornijih i najlekovitijih voćnih vrsta koja se danas gaji. Zbog izuzetno jednostavnog uzgoja i činjenice da ne zahteva hemijsku zaštitu, idealna je kako za komercijalne zasade, tako i za svako dvorište ili okućnicu.

Sadnice brzo stupaju u rod – prvi plodovi se pojavljuju već u 2. godini nakon sadnje, dok pun rod dostiže između 5. i 7. godine, dajući i do 8–10 kg plodova po žbunu. Bobice su tamnoljubičaste do crne boje, trpko-slatkog ukusa, bogate antioksidansima, vitaminima C, E, K i B grupe, kao i gvožđem i jodom.

## Zašto posaditi sadnice aronije?

• Bez prskanja i hemije: Aronija gotovo da nema prirodnih neprijatelja – ne napadaju je bolesti ni štetočine, što je čini 100% organskim voćem.
• Ekstremna otpornost na mraz: Bez problema podnosi zimske temperature i do -35 °C, a kasni prolećni mrazevi joj ne štete jer cveta tek u maju.
• Rano i redovno rađanje: Prvi rod stiže već u drugoj godini, a žbun rađa obilno i stabilno svake godine (životni vek preko 30 godina).
• Široka primena: Plodovi dugo ostaju na grani bez opadanja i kvarenja, a koriste se sveži, zamrznuti, sušeni ili za pravljenje matičnog soka, džema, čaja i likera.

## Osnovne karakteristike sadnice Sadnice Aronije

• Vrsta sadnice: Aronija (Aronia melanocarpa – sorta Nero)
• Vreme zrenja: Druga polovina avgusta – početak septembra
• Prvi rod: 2. godina nakon sadnje
• Prinos u punom rodu: 8 – 10 kg po žbunu
• Plod: Tamnocrne bobice u grozdovima (10–15 bobica u grozdu), prečnika oko 10–12 mm
• Otpornost na mraz: Izuzetno visoka (do -35 °C)
• Otpornost na bolesti: Potpuna (ne zahteva prskanje)
• Preporučeni razmak sadnje: 1,5 – 2 m u redu × 3 – 3,5 m međuredno
• Položaj i zemljište: Sunčani položaji (za maksimalan sadržaj šećera i antioksidanasa); uspeva na svim zemljištima
• Oprašivanje: Potpuno samooplodna vrsta

## Saveti za sadnju i održavanje sadnice aronije

Aronija se sadi u jesen (od oktobra do pojave jakih mrazeva) ili u rano proleće. Nema posebne zahteve prema zemljištu, ali najbolje uspeva na osunčanim mestima sa umereno vlažnim, propusnim tlom. Tokom prve dve godine nakon sadnje preporučuje se redovno zalivanje u sušnim letnjim mesecima kako bi se korenov sistem što bolje razvio. Orezivanje se svodi na proređivanje starijih grana nakon 6–7 godina radi podmlađivanja žbuna.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'bobicasto-i-jagodicasto-voce', 300::numeric, null::numeric, false, '/sadnice/sadnice-aronije.webp', null, '{}'::text[], 'in_stock'),
  ('Albicija (Kineska Mimoza)', 'albicija-kineska-mimoza', '## Albicija (Kineska Mimoza) je listopadno drvo iz porodice mimoza. Otuda i naziv “kineska mimoza” koji se najčešće spominje u priči o ovom drvetu. Zovu ga još i svileni bagrem i kišno drvo. Mnogo naziva za jednu biljku. Sve u svemu reč je o ALBICIJI, o vrlo neobičnom i egzotičnom ukrasnom drvetu.

Sadnice Albicije (Kineska Mimoza) raste od 5-10 m u visinu, ali je možete orezivati i samim tim održavati na visini koja vama odgovara.

Raste izuzetno brzo, skoro 1 m godišnje, pa se preporučuje onima koji žele da imaju visoko drvo za nekoliko godina. Od semena do drveta sa lepo razgranatom krošnjom potrebno je 5-6 godina. Ostale vrste ukrasnog drveća znatno sporije rastu.

Sama krošnja albicije je kišobranastog oblika. Idealno drvo ispod kojeg možete postaviti klupicu, sto, stolice… Krošnja je prozračna (sunčevi zraci prolaze kroz nju), tako da trava može nesmetano da raste ispod drveta. Listovi su zeleni, perasto složeni i imaju jednu neobičnu osobinu: danju su otvoreni – rašireni, a noću ili kada je oblačno vreme oni se skupljaju, kao da spavaju. U jesen dobijaju žutu boju.Sve sadnice su zdreve i spremne za sadnju.

## Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'ukrasno-drvece', 1500::numeric, 1000::numeric, false, '/sadnice/albicija-kineska-mimoza.webp', '/sadnice/albicija-kineska-mimoza-2.webp', array['/sadnice/albicija-kineska-mimoza-2.webp']::text[], 'in_stock'),
  ('Sadnice Tuje Smaragd 50 cm', 'sadnice-tuje-smaragd-50-cm', 'Preporuka za sadnju:

Sadnice Tuje Smaragd 50 cm kada se sade sadnice za živu ogradu, ili samostalno, preporuka za sadnju je da se iskopa veća rupa 40x40x40 cm ili kanal potrebne dužine i širine i dubine 30×30 cm (najpribližnije dimenzije nasadjenog ašova-za živu ogradu). Sadnice vadite iz saksija i postavljate ih u sadnu jamu oko koje je potrebno da bude što bolja i rastresitija zemlja.

Sade se na istu dubinu kao što su bile u saksiji- s tim da se zamlja sa korenom iz saksije ne dira ne treba je istresati, prati, skidati već da ostane što kompaktnija). Rastojanje Tuja Smaragd za živu ogradu je preporučljivo od 50-100 cm jedna od druge. Ukoliko sadite na 50 cm dobijate relativno brzo gustu i kompaktnu vidnu barijeru – živu ogradu jake gustine.

Kada se sadi na 1 metar razmaka sadnice od sadnice dobijate formirane tuje koje prave dekorativnu ogradu kroz koju se moze videti, proći prašina, pas… Po sadnji Tuja Smaragd neophodno je da ih što pre zalijete- natopite sa dosta vode ( pravilo za prvu sadnju je koliko je cm visoka toliko litara vode. npr 50-60 cm visine potrebno je 50-60 lit po sadnici prvi dan, kako bi se oko sadnice zemlja sabila, izbacila vazduh, nadoknadila izgubljenu vlagu prilikom transporta, presadjivanja i akumulirala vodu za naredni period).

Tuja Smaragd može da naraste od 2-3 metra i da zadrži gusto formiranu krošnju. Ukoliko planirate da formirate zimzelenu i gustu živu ogradu, naša preporuka je da se sade na rastojanju od 50 cm.

Niste sigurni da je ova sorta pravi izbor za Vas? Pogledajte i ostale sorte iz ove grupe koje imamo u ponudi, kliknite ovde.

• Dostava se vrši kurirskim službama a plaćanje je pouzećem.
• U slučaju većih porudžbina moguć je popust, pozovite nas za više informacija.
• Garancija na sortu – ono što naručite, to i dobijete. U slučaju da neku sortu nemamo na stanju to će Vam biti naglašeno.

Posetite nas i na društvenim mrežama i pogledajte recenzije zadovoljnih kupaca

Facebook

Instagram

Sadnice su u prvoj klasi kvaliteta,prevoz robe do kupca obezbedjen za veće porudžbine.

Za svako pitanje stojimo na raspolaganju na broju telefona tako da nas možete kontaktirati preko celog dana. Hvala', 'bastensko-cvece', 400::numeric, null::numeric, false, '/sadnice/sadnice-tuje-smaragd-50-cm.webp', null, '{}'::text[], 'in_stock')
) as v(name, slug, description, category_slug, price, sale_price, price_on_request, image_url, hover_image_url, gallery_urls, stock_status)
join public.categories c on c.slug = v.category_slug
on conflict (slug) do nothing;

commit;
