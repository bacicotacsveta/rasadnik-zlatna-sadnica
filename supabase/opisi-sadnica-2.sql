-- =====================================================================
-- Rasadnik Zlatna Sadnica — opisi sadnica, deo 2 (sa tabelama i podebljanim tekstom)
-- Generisano: node scripts/opisi-mango.mjs (ne menjati ručno).
-- Nalepi CEO fajl u Supabase → SQL Editor → Run. Menja SAMO opis postojećih sadnica.
-- =====================================================================
begin;

update public.plants p
set description = v.description
from (values
  ('vinova-loza-lasta', '**Vinova Loza Lasta** – kratak pregled osobina, uslova gajenja i saveta za sadnju, da lakše odlučite da li je prava za vaš vrt.

**Vinova Loza Lasta – Domaća Otporna Sorta Vrhunskog Kvaliteta!**

Ako želite vrhunsko stono grožđe bez stalnog prskanja i straha od bolesti, **Lasta** je neprikosnoven izbor. Stvorena na Institutu u Sremskim Karlovcima, ova ova voćka važi za savršen spoj visoke otpornosti i izuzetnog kvaliteta plodova.

**Glavne karakteristike sorte:**

• **Izgled i ukus:** Grozdovi su srednje krupni do krupni (250–400 g), rastresiti i jako atraktivni. Bobice su krupne, ovalne, prelepe žuto-zelene boje. Meso je čvrsto, hrustkavo, sa finom blagom muškatnom aromom koja osvaja na prvi zalogaj.
• **Visoka otpornost:** Izuzetna otpornost na plamenjaču i pepelnicu. Zahteva minimalnu hemijsku zaštitu (svega 1–2 tretmana godišnje), što je čini idealnom za organski uzgoj i dvorišne čardaklije (brajde).
• **Vreme zrenja:** Srednje rana ova sorta (sazreva krajem avgusta i početkom septembra).
• **Odlične osobine:** Grožđe(**Vinova Loza Lasta)** može dugo da stoji na čokotu bez gubitka kvaliteta i pucanja bobica. Vrlo dobro podnosi transport i skladištenje.
• **Bujnost i prinos:** Čokot je bujan, a prinos redovan i obilan.

**Vinova Loza Lasta** – prva jugoslovenska stona ova voćka otporna na plamenjaču. Stvorena je u Sremskim Karlovcima, a priznata 1991. godine. Sazreva približno u isto vreme kad i Muskat Hamburg (II epoha). Dobre je rodnosti, otporna na peronosporu i sivu trulež grožđa, ali osetljiva na oidium. Grozd je srednje krupan, lepe strukture, rastresit, bobice su krupne, ujednačene po veličini, izdužene, belo-žute boje, hrskave konzistencije. Ukus je prijatan, blago muskatan. Zrelo grožđe može da se čuva na čokotu do prvih mrazeva pri čemu zadržava svežinu, a lep je ukras na pergoli ili čardakliji.

'),
  ('vinova-loza-viktorija', '**Vinova Loza Viktorija** spada među sadnice koje kupci najčešće biraju kada žele proverenu sortu i siguran rod.

**Sadnice Vinova Loza Viktorija – Najtraženija Ranozrela Stona Sorta!**

Ako tražite sortu koja donosi prve ozbiljne prihode ili rani užitak u dvorištu, **Vinova Loza Viktorija** je apsolutni šampion tržišta. Zbog svog prelepog izgleda i ranog dospevanja, ovo je jedna od najpopularnijih i najprodavanijih stonih sorti na našim prostorima.

**Glavne karakteristike sorte Vinova Loza Viktorija:**

• **Izgled i ukus:** Grozdovi su vrlo krupni (često od 500 g do preko 800 g), rastresiti i impresivnog izgleda. Bobice su jako krupne, ovalne, prelepe žuto-ćilibarne boje. Meso je čvrsto, hrustkavo, osvežavajućeg i prijatnog slatkog ukusa.
• **Vreme zrenja:** Veoma rana sorta (sazreva već sredinom do kraja avgusta), što joj daje ogromnu prednost i visoku cenu na tržištu.
• **Prinos i bujnost:** Naročito rodna sorta koja redovno i redovno i mnogo rađa. Čokot je umerene do jake bujnosti, odličan i za uzgoj na špaliru ili uz pergole.
• **Transport i skladištenje:** Bobice su čvrsto vezane za peteljku, pa grožđe odlično podnosi transport, manipulaciju i duže stajanje na gajbi bez gubitka svežine.

**Zašto kupiti naše sadnice?**

• Zdrave, sertifikovane i prvoklasne sadnice sa snažnim korenom.
• Visok procenat primanja pri sadnji.
• Stručna podrška i saveti oko sadnje, prihrane i rezidbe.

## Vinova Loza Viktorija

je nastala u Rumuniji ukrštanjem sorata Cardinal i Afus Ali. Grozd je veliki piramidalan srednje zbijen, sa srednjom težinom oko 600-700 gr., zrno je rupno, cilindrično eliptično, boje zelenožute, ukus neutralan. Pokožica je srednje debljine, meso hruskavo sa dve semenke, skladnog i ugodnog ukusa. Victoria je vrlo rodna stona ova sorta grožđa odlično podnosi transport i manipulaciju, stoga je dobra za sve načine proizvodnje.

Sadnice šaljemo kurirskom službom širom Srbije, a za veće količine odobravamo popust.'),
  ('vinova-loza-muskat-italija', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Vinova Loza Muskat Italija** je izbor koji se godinama pokazao dobro kod naših kupaca.

**Vinova Loza Muskat Italija – Vrhunski Kvalitet, Krupni Zlatni Grozdovi i Otmena Aroma**

**Vinova Loza Muskat Italija** je jedna od najcenjenijih i najtraženijih belih stonih sorti grožđa na svetu. Prepoznatljiva je po posebno krupnim, rastresitim grozdovima i zlatno-žutim bobicama koje krasi čvrsto, hrskavo meso i blaga, sofisticirana muskatna aroma.

Ova sorta je sinonim za stono grožđe vrhunske klase – prava je za svežu potrošnju na porodičnoj trpezi, ali i za komercijalni uzgoj, jer zbog svog izvanrednog izgleda i trajnosti uvek brzo pronalazi put do kupaca na tržištu.

**Zašto Odabrati Sadnice Muskat Italije?**

• **Izuzetan Izgled i Krupnoća:** Formira posebno krupne grozdove (često teške od 500 g do čak 1 kg) sa velikim, jajastim bobicama atraktivne zlatne boje.
• **Hrskavo Meso i Fina Aroma:** Bobice imaju čvrstu kožicu, hrskavu teksturu i blag, osvežavajući ukus sa prepoznatljivim muskatnim mirisom.
• **Odlična Transportabilnost:** Grožđe se odlično drži na čokotu, dobro podnosi transport i dugo zadržava svežinu nakon berbe.
• **Visok Prinos:** Uz adekvatnu agrotehniku i rezidbu, daje stabilne, obilne i visokočudne prinose svake godine.
• **Omiljena na Tržištu:** Jedna od najprodavanijih stonih sorti belog grožđa u našim krajevima.

**Karakteristike Sorte i Uzgoja**

| Osobina | Vrednost |
| Vreme Zrevanja | Kraj septembra / početak oktobra (kasna sorta, IV epoha) |
| Težina Grozda | 500 g – 800 g (pojedini grozdovi i preko 1 kg) |
| Boja Bobice | Zlatno-žuta do ćilibarna |
| Rezidba | Zahteva dugačku rezidbu (ostavljanje dužih lukova) radi maksimalne rodnosti |
| Otpornost | Osetljiva na jače zimske mrazeve; zahteva redovnu i blagovremenu zaštitu od plamenjače i pepelnice |

**Prolećna Sadnja i Saveti Rasadnika**

Prolećni period pruža odlične uslove za sadnju ukorenjenih kalemova Muskat Italije, dajući sadnici priliku da se u toploti prolećnog zemljišta brzo ukoreni i snažno razvije u prvoj godini.

• **Sunčani i Topli Tereni:** S obzirom na to da je ovo kasna ova sorta kojoj je potrebno dosta sunca za sazrevanje i nakupljanje šećera, birajte osunčana, južna ili jugoistočna mesta zaklonjena od jakih vetrova.
• **Priprema i Sadnja:** Iskopajte dovoljno duboke sadne rupe, obezbedite dobro drenažno zemljište i pre sadnje osvežite korenov sistem skraćivanjem vrhova žila.
• **Umereno Zalivanje:** Tokom prve sezone nakon sadnje, redovno zalivanje u sušnim periodima omogućiće sadnici neometan rast i formiranje jakog čokota.

**MUSKAT ITALIJA** – grozd je vrlo krupan od 350 do 550 grama, vrlo izdužen. Zrna su mu veoma krupna jajastog oblika,kožica je debela, zelenožute do zlatnožute boje zavisno od zrelosti. Meso je čvrsto, ugodno blagog ukusa. Vodeća je ova voćka u svetu medju stonim sortama. Vrlo je postojana i dobro podnosi transport.

'),
  ('vinova-loza-muskat-hamburg', 'U nastavku je sve što treba da znate o sadnici **Vinova Loza Muskat Hamburg** – od izgleda i kvaliteta do sadnje i nege.

## Vinova Loza Muskat Hamburg – Kralj Svežeg Ukusa i Vrhunskog Vina za Vaš Vinograd

Muskat Hamburg je jedna od najcenjenijih i najpopularnijih stonih sorti grožđa na našim prostorima. Prepoznatljiva po božanstvenoj aromi finog muskata i naročito krupnim, tamnim zrnima, ova ova sorta je savršen spoj za jelo u svežem stanju, ali i za proizvodnju vrhunskih, aromatičnih vina i rakija.

Ako tražite sortu koja nudi stabilan prinos, premium kvalitet i prepoznatljiv ukus koji kupci na pijaci i kupci vina najviše traže, Muskat Hamburg je nesumnjivo izbor broj jedan.

**Zašto Odabrati Sadnice Muskat Hamburga?**

• **Neodoljiv Ukus i Aroma:** Sočno meso sa karakterističnim, blagim i osvežavajućim mirisom muskata koji osvaja na prvi zalogaj.
• **Atraktivan Izgled Grozda:** Grozdovi su rastresiti, krupni (prosečno 300–500 g), sa tamnoljubičastim do skoro crnim bobicama prekrivenim finim pepeljakom.
• **Svestrana Upotreba:** Pored toga što je kralj stonog grožđa na trpezi, pravi je za spravljanje stona i muskatna vina izrazite bukea.
• **Visoka Rodnost:** Uz pravilnu rezidbu dostiže redovne i obilne prinose svake godine.
• **Odlična Potražnja na Tržištu:** Sorta koja se najlakše i najbrže prodaje, bilo kao sveže grožđe ili prerada.

**Karakteristike Sorte i Uzgoja**

| Svojstvo | Vrednost |
| Vreme Zrevanja | Druga polovina septembra (III epoha) |
| Težina Grozda | 300g – 500g |
| Boja Bobice | Tamnoplava / Plavičasto-crna |
| Rezidba | Zahteva mešovitu rezidbu (ostavljanje lukova i kondira) za maksimalan prinos |
| Osetljivost | Srednje osetljiva na plamenjaču i pepelnicu, zahteva redovnu zaštitu |

**Prolećna Sadnja i Preporuke Rasadnika**

Proleće je pravo vreme za sadnju ukorenjenih kalemova Muskat Hamburga. Topla zemlja i prolećne kiše omogućavaju sadnici brzo ukorenjavanje i snažan početni porast u prvoj godini.

• **Izbor Terena:** Najbolje rezultate daje na osunčanim, jugoistočnim ili južnim terenima sa dobrom provetrenošću.
• **Zemljište:** Pogoduju joj rastresita, umereno plodna i propusna zemljišta. Prekomerno đubrenje azotom treba izbegavati kako se ne bi smanjila otpornost na mraz.
• **Priprema Sadnice:** Pre sadnje skratiti korene na 8–10 cm i potopiti ih u smesu vode, zemlje i sveže goveđe baloge radi boljeg prijema.

**MUSKAT HAMBURG** – masa grozda dostiže 400 g. Bobice su krupne, jajolike, plavocrvene,posute obilnim pepeljkom. Kao i u drugim područjima i kod nas je omiljen zbog prijatnog ukusa i jakog muskatnog mirisa. Najbolje rezultate postižemo orezivanjem na kraće lukove.

Za savet oko izbora sorte, oprašivača ili sadnje slobodno nas pozovite – rado pomažemo.'),
  ('vinova-loza-kardinal', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Vinova Loza Kardinal** je izbor koji se godinama pokazao dobro kod naših kupaca.

Vinova Loza Kardinal je jedna od najpoznatijih i najtraženijih ranih stonih sorti grožđa na našim prostorima, prepoznatljiva po vrlo krupnim zrnima i atraktivnom izgledu.

**Glavne karakteristike sorte:**

• **Grozd i zrno:** Grozdovi su veoma krupni, rastresiti, težine od 300 do 600 g (neretko i veći). Zrna su posebno krupna, okruglasta do blago ovalna, ljubičasto-crvene do tamno crvene boje. Meso je hrskavo, sočno i prijatne, blage arome sa finim ukusom muškata.
• **Vreme zrenja:** Rano do srednje rano — sazreva u drugoj polovini avgusta.
• **Bujnost i rodnost:** Čokot je veoma bujan i visoko rodan. Zahteva dobro osvetljena i topla mesta za ravnomerno zrenje i razvoj pune boje.
• **Skladištenje i transport:** Poseduje dobru otpornost na transport i rukovanje, što je čini posebno cenjenom robonom na pijacama i u marketima.

**Preporuka za uzgoj:**

Kardinal je osetljiviji na niske zimske temperature (mrazeve) i gljivične bolesti (posebno pepelnicu i plamenjaču), pa zahteva redovnu i blagovremenu zaštitu, kao i toplije mikro-lokacije. Zahteva umerenu rezidbu kako se čokot ne bi preopteretio rodom.

## 🍇 Kardinal – opis sorte vinove loze

## 📌 Opšte karakteristike:

• **Poreklo:** SAD (Kalifornija), nastala ukrštanjem sorti **Flame Tokay × Ribier**
• **Vrsta:** Stona ova sorta grožđa
• **Upotreba:** Za svežu potrošnju (vrlo atraktivno na pijaci), može i za izvoz

## 🍇 Grozđe i bobice:

• **Grozd:** Srednje veliki do veliki
• Rahliji (proređen), **stožastog** oblika
• Težina: oko **300–500 g**, može i više uz dobru negu
• **Bobice:** Veoma krupne, **okrugle do blago ovalne**
• Boja: **tamnocrvena do ljubičasto-crvena**, sa voštanom prevlakom
• Kožica srednje debela, blago hrskava
• Meso: sočno, **blago muskatnog ukusa**
• Ima semenke (2–3 po bobici)

## 🌿 Osobine čokota:

• **Snaga rasta:** Snažan, bujan čokot
• **Otpornost:** Osetljiv na **plamenjaču i pepelnicu** – zahteva redovno prskanje
• Osetljiv na **pucanje bobica** pri kišama u fazi zrenja
• Srednje osetljiv na sivi trulež
• **Zrenje:Rano zrenje** – u **avgustu**, čak i krajem jula u toplim krajevima
• **Prinos:** Visok – uz dobru rezidbu i negu

## ✅ Prednosti sorte Kardinal:

• **Veoma atraktivne bobice** – odlične za prodaju
• **Rano dospeva** – pogodno za tržište pre glavne sezone
• **Ukusan i sočan plod**, tražen od potrošača
• Dobra cena na tržištu

Sve sadnice su zdrave i spremne za sadnju, sa garancijom na sortu.'),
  ('vinova-loza-afus-ali', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Vinova Loza Afus-Ali** je izbor koji se godinama pokazao dobro kod naših kupaca.

## Vinova Loza Afus-Ali(Afulis) je jedna od najcenjenijih i najpopularnijih stonih sorti grožđa, poznata po svojim izuzetno krupnim, dekorativnim grozdovima i vrhunskom kvalitetu svežih plodova.

**Glavne karakteristike sorte:**

• **Grozd i zrno:** Grozdovi su vrlo krupni, rastresiti i piramidalnog oblika (često teški od 400 do 800 g). Zrna su izdužena, velika, sa čvrstom zlatno-žutom pokožicom i hrskavim, sočnim mesom prijatnog, slatkog ukusa.
• **Vreme zrenja:** Kasna stona ova sorta — sazreva krajem septembra i tokom oktobra.
• **Prinos i bujnost:** Čokot je naročito bujan i visoko produktivan. Zahteva toplije položaje i osunčana mesta kako bi grozdovi dobili karakterističnu zlatnu boju i punu slatkoću.
• **Skladištenje i transport:** Zbog čvrste pokožice, naročito dobro podnosi transport i visoko je omiljena na tržištu. Plodovi se mogu dugo održati svežim nakon berbe.

## 📌 Opšti podaci

• **Poreklo:** Srednja Azija (verovatno Uzbekistan)
• **Vrsta:** Stona sorta (nije za proizvodnju vina)
• **Upotreba:** Za svežu potrošnju, dekoraciju i izvoz

## 🍇 Osobine grozda i bobica

• **Grozd:** Veoma krupan, razgranat
• Težina može biti i preko **800 g – 1,5 kg**
• Lako se transportuje, atraktivnog izgleda
• **Bobice:** Krupne do vrlo krupne, **ovalnog ili jajastog oblika**
• Boja: svetložuta do zlatnožuta
• Kožica je čvrsta, ali tanka
• Meso je sočno, prijatnog, blago muskatnog ukusa
• Može sadržati 1–2 semenke, ali postoje i **klonovi bez semena** (Afus Ali bez semena)

## 🌿 Osobine čokota

• **Snaga rasta:** Snažna loza, bujna
• **List:** Veliki, dlanasto režnjevit
• **Otpornost:** Dobro podnosi sušu
• Osetljiv na plamenjaču i pepelnicu – potrebna redovna zaštita
• Srednje otporan na sivi trulež
• **Zrenje:** Kasna ova sorta – sazreva u **septembru** (u zavisnosti od klime)
• **Prinos:** Obilan, ali zahteva pravilnu rezidbu i negu zbog bujnosti

## ✅ Prednosti

• Naročito atraktivni grozdovi – odlični za tržište
• Dobar ukus i prijatna aroma
• Dobra transportabilnost i dug vek trajanja nakon berbe
• Pogodna za suve i tople klime

Sve sadnice su zdrave i spremne za sadnju, sa garancijom na sortu.'),
  ('kane-crvene', 'U nastavku je sve što treba da znate o sadnici **Kane Crvene** – od izgleda i kvaliteta do sadnje i nege.

## Kane Crvene (Canna indica) – egzotična cvetnica raskošnih vatrenocrvenih cvetova

**Crvena kana** (Canna indica) je naročito dekorativna, robusna višegodišnja biljka tropskog izgleda koja u svako dvorište, baštu ili na terasu unosi dozu egzotike. Prepoznatljiva je po krupnim, širokim listovima (koji mogu biti tamnozeleni ili bronzano-purpurni, zavisno od varijeteta) i raskošnim, vatrenocrvenim cvetovima skupljenim na vrhu snažnih uspravnih stabljika.

Za razliku od mnogih baštenskih biljaka koje cvetaju kratko, kana cveta neprekidno od **sredine leta pa sve do prvih jesenjih mrazeva**. Vrlo dobro izgleda zasađena u grupama na travnjaku, kao centralni ukras u cvetnim lejama, uz ograde, ali i u većim dekorativnim saksijama i žardinjerama.

## Zašto izabrati crvenu kanu?

• **Dug period cvetanja:** Neprekidno izbacuje nove vatrenocrvene cvetove od juna/jula do kasne jeseni.
• **Egzotičan i raskošan izgled:** Krupni tropski listovi i visoke cvetne stabljike odmah privlače pažnju u dvorištu.
• **Sasvim dobro podnosi letnje vrućine:** Idealna je za osunčane položaje i topla leta (uz redovno zalivanje).
• **Lako razmnožavanje:** Podzemni rizomi se tokom sezone brzo šire, pa svake sledeće godine dobijate sve više novih biljaka.

## Osnovne karakteristike biljke

| Svojstvo | Vrednost |
| Vrsta biljke | Kana crvena (Canna indica) |
| Visina biljke | 100 – 150 cm (u zavisnosti od uslova uzgoja i prihrane) |
| Vreme cvetanja | Jun / jul – do prvih jesenjih mrazeva |
| Boja cveta | Intenzivno vatrenocrvena |
| Boja lista | Krupni, dekorativni listovi (tamnozeleni ili crvenkasto-purpurni) |
| Preporučeni razmak sadnje | 40 – 60 cm između biljaka |
| Položaj | Puno sunce ili blaga polusenka (zaštićeno od jakog vetra) |
| Zemljište i zalivanje | Plodno, rastresito i humusno zemljište; zahteva redovno zalivanje tokom leta |
| Otpornost na mraz | Ne podnosi mraz (rizomi se vade u jesen i čuvaju do proleća) |

## Saveti za sadnju, negu i prezimljavanje

Kane se sade na otvorenom u proleće, nakon što prođe opasnost od kasnih prolećnih mrazeva (najčešće krajem aprila ili početkom maja), na dubinu od 10–15 cm. Za bujan rast i obilno cvetanje potrebno im je dosta sunca, redovno zalivanje tokom vrelih letnjih dana i povremena prihrana đubrivom za cvetnice. Redovnim uklanjanjem precvetalih cvetova podstiče se stvaranje novih pupoljaka.

Pošto kana ne podnosi zimske mrazeve, u kasnu jesen (kada prvi mraz ošteti lišće) nadzemni deo se skrati na 15–20 cm, a podzemni rizomi se izvade iz zemlje i čuvaju na suvom, hladnom mestu zaštićenom od smrzavanja (na 10–15 °C, u pesku, tresetu ili piljevini) sve do narednog proleća.

'),
  ('pampas-sadnica-bela', 'U nastavku je sve što treba da znate o sadnici **Pampas Sadnica Bela** – od izgleda i kvaliteta do sadnje i nege.

**Pampas sadnica bela** je ukrasna biljka koja pripada rodu Cortaderia, najčešće vrsta Cortaderia selloana. Prepoznatljiva je po svojim visokim, gustim, paperjastim cvetnim klasovima koji mogu biti bele, krem ili srebrnaste boje.

## Osnovne karakteristike bele pampas trave:

• **Latinski naziv:** Cortaderia selloana ‘White Feather’ (ili slični kultivari bele boje)
• **Izgled:** Dugački, uspravni listovi koji formiraju veliku rozetu; cvetni klasovi dosežu visinu od 2–3 metra i imaju paperjasto-beli izgled.
• **Boja klasova:** Bela ili srebrnasto-bela.
• **Cvetanje:** Kraj leta do jeseni (avgust–oktobar).
• **Poreklo:** Južna Amerika (Argentina, Brazil, Urugvaj).
• **Tlo i položaj:** Voli sunčana mesta i dobro drenirano tlo.
• **Održavanje:** Minimalno – otporna na sušu, vetar i visoke temperature. Potrebno je orezivanje u proleće.

## Dekorativna upotreba:

• Idealna za stvaranje vizuelnog fokusa u vrtu.
• Koristi se kao prirodna ograda, zbog svoje visine i gustine.
• Suvi cvetni klasovi često se koriste u enterijerima, buketima i aranžmanima.

'),
  ('vajgela', '**Vajgela** – kratak pregled osobina, uslova gajenja i saveta za sadnju, da lakše odlučite da li je prava za vaš vrt.

**Vajgela (Weigela florida) – Raskošni Cvetni Vatromet za Vašu Baštu**

Vajgela je jedan od najlepših i najzahvalnijih cvetnih grmova, prepoznatljiv po masovnom i dugotrajnom cvetanju koje dvorište pretvara u pravu cvetnu oazu. U proleće se njene grane doslovno prekrivaju stotinama zvonastih cvetova u nijansama od nežnoružičaste do jarko crvene boje, stvarajući prizor koji oduzima dah i privlači pčele i leptire.

Ako želite ukrasni žbun koji ne zahteva komplikovanu negu, a svake godine nagrađuje bogatim cvetom (i ponovljenim cvetanjem u kasno leto), vajgela je nepogrešiv izbor za svaki vrt.

**Zašto Odabrati Sadnice Vajgele?**

• **Obilno i Raskošno Cvetanje:** Cveta naročito bujno u maju i junu, a uz blagu rezidbu često obraduje i drugim, lakšim cvetanjem krajem leta.
• **Atraktivan Kolorit:** Pored prelepih cvetova, mnoge varijetete krasi i naročito dekorativno lišće – od tamnozelenih do bordo i šarenih (variegiranih) nijansi.
• **Izuzetna Otpornost na Mraz:** Sasvim dobro podnosi niske zimske temperature i kontinentalnu klimu bez potrebe za posebnom zaštitom.
• **Jednostavno Oblikovanje:** Sasvim dobro podnosi orezivanje, pa se lako formira kao pojedinačni grm, cvetna živa ograda ili deo mešovitih cvetnih leja.
• **Lako Održavanje:** Nije izbirljiva po pitanju zemljišta i naročito je otporna na gradska zagađenja i štetočine.

**Karakteristike Biljke i Uzgoja**

| Svojstvo | Vrednost |
| Visina Rasta | 1.5 m – 2.5 m (u zavisnosti od varijeteta i orezivanja) |
| Položaj | Puno sunce do blaga polusenka (na suncu je cvetanje najbujnije) |
| Rastojanje za Cvetnu Ogradu | 60 cm – 80 cm (za formiranje slobodno rastuće cvetne živice) |
| Zemljište | Plodna, umereno vlažna i dobro drenažna zemljišta |
| Orezivanje | Odmah nakon prvog cvetanja (u junu) radi podsticanja novih cvetnih pupoljaka |

**Prolećna Sadnja i Saveti Rasadnika**

Proleće je pravo vreme za sadnju vajgele jer omogućava biljci da brzo razvije koren i pripremi se za bujno prolećno izbijanje listova i cvetova.

• **Izbor Pozicije:** Posadite je na najosunčanijem mestu u bašti kako biste izvukli maksimum iz njenog cvetnog potencijala.
• **Priprema i Zalivanje:** Prilikom sadnje pomešajte prirodnu zemlju sa kvalitetnim humusom. Nakon sadnje redovno i mnogo zalivajte dok se sadnica potpuno ne ukoreni.
• **Rezidba za Bujnost:** Tajna obilnog cvetanja svake godine leži u rezidbi odmah nakon što cvetovi prođu – skraćivanjem grana podstiče se rast novih izbojaka koji nositi cvet sledeće sezone.

'),
  ('beli-jasmin', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Beli Jasmin** je izbor koji se godinama pokazao dobro kod naših kupaca.

**Beli Jasmin (Jasminum officinale) – Očaravajući Miris, Raskošno Cvetanje i Elegantna Puzavica za Svaki Vrt**

Beli jasmin je jedna od najomiljenijih i najpoznatijih ukrasnih puzavica, čuvena po svom intenzivnom, opojnom mirisu i snežnobelim cvetovima koji ukrašavaju dvorišta, terase i balkone tokom celog leta. Njegov miris je najizraženiji u sumrak i rano jutro, stvarajući jedinstvenu, opuštajuću atmosferu u svakom prostoru.

Ova brzorastuća biljka prava je za prekrivanje ograda, pergola, rešetki, zidova i ulaznih kapija, a odlično uspeva i posađena u većim saksijama na balkonima.

**Zašto Odabrati Sadnice Belog Jasmina?**

• **Opojan i Prepoznatljiv Miris:** Otvara bogate, mirisne cvetove koji osvežavaju čitav vrt i terasu.
• **Dugotrajno Cvetanje:** Cveta neprekidno od kasnog proleća pa sve do rane jeseni (od maja do septembra).
• **Brz Rast i Bujan Izgled:** Veoma brzo napreduje i savršeno popunjava vertikalne površine, pergole i ograde.
• **Višenamenska Sadnja:** Jednako dobro uspeva posađen direktno u baštensku zemlju ili u ukrasne saksije i žardinjere.
• **Jednostavno Održavanje:** Skromnih je zahteva u pogledu nege – brzo se prilagođava i lako oblikuje orezivanjem.

**Karakteristike Biljke i Uzgoja**

| Osobina | Vrednost |
| Vreme Cvetanja | Od kasnog proleća do rane jeseni (maj – septembar) |
| Visina / Dužina Rasta | 3 m – 5 m (uz odgovarajući oslonac) |
| Boja Cvetova | Snežnobela (pupoljci mogu imati nežnoružičasti ton) |
| Položaj | Puno sunce do blaga polusenka (na sunčanijim mestima obilnije cveta) |
| Zemljište | Rastresito, dobro drenažno i hranljivo zemljište |

'),
  ('kraljicine-suze', '**Kraljičine suze** spada među sadnice koje kupci najčešće biraju kada žele proverenu sortu i siguran rod.

**Kraljičine suze** (lat. Billbergia nutans) su posebno dekorativna i zahvalna sobna biljka iz porodice bromelija (Bromeliaceae), poreklom iz Južne Amerike.

Poznata je po svom neobičnom i egzotičnom cvetu, uz to i po tome što je vrlo laka za održavanje.

## Izgled biljke

• **Listovi:** Ima uske, dugačke, kožaste i blago savijene listove maslinastozelene ili sivozelene boje, koji rastu u rozeti i podsećaju na listove trave ili aloje. Po ivicama mogu imati sitne, jedva primetne bodljice.
• **Cvet:** Cvetovi se pojavljuju najčešće krajem zime ili u rano proleće i vise na tankim, ružičastim drškama (otuda i naziv „suze“).
• Cvet je posebno živopisan – sastoji se od jarkoružičastih brakteja (priperaka) i samih cvetova koji su zeleno-žuti sa izrazito tamnoplavim ili ljubičastim ivicama, iz kojih vire dugi žuti prašnici.

## Održavanje

• **Svetlost:** Najviše joj prija svetlo mesto sa dosta indirektne sunčeve svetlosti (npr. blizu istočnog ili zapadnog prozora). Direktno jako podnevno sunce može da joj oprži listove.
• **Zalivanje:** Kao i većina bromelija, vodu upija i preko listova. Tokom proleća i leta zaliva se umereno (kada se gornji sloj zemlje prosuši), a povremeno se može sipati malo meke, odstajale vode i u samu rozetu listova. Zimi se zalivanje smanjuje.
• **Vlažnost i temperatura:** Voli umerenu vlažnost vazduha i prija joj povremeno orošavanje. Idealna temperatura je sobna (18–24 °C), a zimi joj prija nešto svežiji prostor (oko 12–15 °C), što podstiče cvetanje.
• **Zemlja i presađivanje:** Zahteva propustan, lagan supstrat (mešavina zemlje za cveće, treseta i malo peska ili kore za orhideje). Ne voli velike saksije i najbolje cveta kada joj je korenje blago zbijeno, pa se presađuje tek svake 2–3 godine.
• **Razmnožavanje:** Veoma lako se razmnožava izdancima (mladicama) koje biljka sama stvara pored matične rozete nakon cvetanja.

Za savet oko izbora sorte, oprašivača ili sadnje slobodno nas pozovite – rado pomažemo.'),
  ('zacinski-lovor', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Začinski Lovor** je izbor koji se godinama pokazao dobro kod naših kupaca.

## Začinski Lovor (Laurus nobilis) – Sadnica

**Začinski lovor (Laurus nobilis)** je plemenita, zimzelena mediteranska biljka poznata širom sveta po svojim tamnozelenim, kožastim i naročito aromatičnim listovima. Pored toga što je nezaobilazan začin u svakoj kuhinji (za supe, variva, pečenja, marinade i zimnicu), lovor je i posebno dekorativna biljka koja se lako oblikuje orezivanjem i daje mediteranski šarm svakom dvorištu, terasi ili balkonu.

Vrlo dobro uspeva u većim saksijama i žardinjerama, što ga čini idealnim izborom za naše podneblje jer se tokom jakih zimskih mrazeva lako može uneti u zaštićen prostor.

## Glavne karakteristike i prednosti:

• **Svež začin nadohvat ruke:** Uvek možete ubrati sveže, organske listove bogate eteričnim uljima – znatno aromatičnije od kupovnih, sušenih listova.
• **Zimzelena dekorativnost:** Gusta krošnja sjajnih, tamnozelenih listova ostaje zelena tokom cele godine.
• **Sasvim dobro podnosi orezivanje:** Lako se oblikuje u dekorativnu kuglu, piramidu, mini-stabalce ili gustu živu ogradu u saksiji.
• **Otpornost na sušu i štetočine:** Posebno je izdržljiva biljka, retko oboljeva i prirodno odbija mnoge insekte svojim mirisom.

## Uslovi za gajenje i saveti za održavanje:

• **Položaj:** Najviše mu prija **sunčano do polusenovito mesto**, zaštićeno od jakih, hladnih vetrova.
• **Zemljište:** Odgovara mu plodno, rastresito i dobro drenirano zemljište (mešavina baštenske zemlje, humusa i malo peska ili perlita). Ne podnosi zadržavanje vode u korenu.
• **Zalivanje:** Umereno. Tokom proleća i leta zalivati kada se gornji sloj zemlje prosuši, dok zimi zalivanje treba svesti na minimum.
• **Zimovanje:** Odrasla biljka podnosi kratkotrajne mrazeve do oko **-8°C do -10°C**. U kontinentalnim krajevima dobro je gajenje u saksiji i unošenje u svetao, negrejan prostor (hodnik, zastakljena terasa, podrum sa prozorom) tokom najhladnijih zimskih meseci.
• **Orezivanje:** Najbolje vreme za oblikovanje krošnje je proleće ili kasno leto.

**Tip sadnice:** Sadnica u saksiji (kontejneru) – spremna za presađivanje ili dalji uzgoj

**Namena:** Začinska, lekovita i dekorativna biljka

'),
  ('crveni-berberis', '**Crveni Berberis** – kratak pregled osobina, uslova gajenja i saveta za sadnju, da lakše odlučite da li je prava za vaš vrt.

**Crveni Berberis (Berberis thunbergii „Atropurpurea“) – Efektan Crveni Kontrast i Neprobojna Živa Ograda**

Crveni berberis (šimširika) je jedan od najpopularnijih i najatraktivnijih ukrasnih grmova u pejzažnoj arhitekturi. Prepoznatljiv po svojim sitnim, gustim listovima intenzivne tamnocrvene do bordo-ljubičaste boje, ovaj ukrasni žbun unosi dramatičan kontrast i dinamiku u svako dvorište, kamenjar ili park.

Pored vrhunske estetike, berberis poseduje gusto razgranate grane sa oštrim trnovima, što ga čini prirodnim i nepremostivim izborom za formiranje gustih, zaštitnih živih ograda.

**Zašto Odabrati Sadnice Crvenog Berberisa?**

• **Neodoljiva Boja:** Tokom celog proleća i leta krasi ga raskošna bordo boja, koja u jesen prelazi u još sjajniju, žarkocrvenu nijansu.
• **Prirodna Zaštita:** Zbog svojih gustih trnova pravi je za niske i srednje žive ograde koje fizički odvraćaju prolaznike i životinje.
• **Izuzetna Otpornost:** Posebno je skroman biljka – odlično podnosi sušu, jak mraz, gradska zagađenja i skromnije tipove zemljišta.
• **Odličan za Oblikovanje:** Sjajno podnosi orezivanje, pa se od njega mogu formirati pravilne geometrijske forme, niske bordure ili slobodno rastući žbunovi.
• **Jesenji i Zimski Ukras:** Nakon opadanja lišća u kasnu jesen, na granama ostaju sitne, sjajno-crvene bobice koje traju tokom zime i privlače ptice.

**Karakteristike Biljke i Uzgoja**

| Svojstvo | Vrednost |
| Visina Rasta | 1 m – 1.5 m (lako se održava na željenoj visini) |
| Položaj | Puno sunce (na suncu boja lista postaje najintenzivnija; u senci preilazi u zelenu) |
| Rastojanje za Ogradu | 30 cm – 40 cm (3 sadnice po dužnom metru) |
| Zemljište | Prilagodljiv svim tipovima, ali preferira dobro drenažna zemljišta |
| Orezivanje | Po potrebi krajem proleća ili u kasno leto radi formiranja željene gustoće |

**Prolećna Sadnja i Preporuke Rasadnika**

Prolećni period pruža idealne uslove za sadnju berberisa, omogućavajući biljci da razvije dubok korenski sistem pre nastupanja letnjih vrućina.

• **Sunčano Mesto za Najlepšu Boju:** Za najintenzivniju crvenu boju lišća, uvek birajte najosunčanije pozicije u dvorištu.
• **Minimalno Održavanje:** Nakon prve godine i stabilizacije korena, berberis zahteva minimalno zalivanje i vrlo malo pažnje, a pruža maksimalan vizuelni efekat.
• **Kombinovanje u Vrtu:** Savršeno se slaže u kombinaciji sa zelenim četinarskim vrstama (šimšir, tuje, kleke), gde njegova crvena boja dolazi do potpunog izražaja.

Berberis je ukrasni baštenski zbun odlican za sađenje pored fontana i jezera u vrtu, pored kamenih basta i alpinetuma.

Od njega se formiraju vrlo lepe zive ograde. Idealan je u kombinaciji sa drugim ukrasnim travama, grmovima, puzavicama i perenama. Berberis zaista izgleda neobično.

Raste od 0,5 do 1,5m visine, listovi su sitni, boja im se smenjuje od zelene do crvene i bordo. Posle precvetavanja javljaju se crvene bobice na mesto cvetova, koje ostaju cele zime i taj kontrast je i cini posebno lepom, zato je ukras svakog vrta.

Veoma je otporna, nije zahtevna za održavanje i ne trazi nikakve dodantne uslove i negu. Ne smrzava. Jednom je posadite i imate dugo jako lep grm. Dekorativna je tokom cele godine. Kupujete u saksiji posađenu sadnicu ove prelepe biljke.

Sve sadnice su zdrave i spremne za sadnju, sa garancijom na sortu.'),
  ('sadnice-ruzmarina', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Sadnice Ruzmarina** je izbor koji se godinama pokazao dobro kod naših kupaca.

## 🌿 Sadnice Ruzmarina (Rosmarinus officinalis)

Unesite miris Mediterana u svoj vrt uz naše vrhunske **sadnice ruzmarina**!Ruzmarin je zimzelena, aromatična biljka poznata po svom prijatnom mirisu, dekorativnom izgledu i brojnim kulinarskim i lekovitim svojstvima.

**Karakteristike sadnica:**

• ✅ Zdrave i ukorenjene sadnice spremne za sadnju
• 🌞 Pogodne za sadnju na otvorenom ili u saksijama
• 💧 Minimalni zahtevi za održavanje – otporan na sušu
• 🌸 Cveta od proleća do kasnog leta, privlači pčele i druge oprašivače

**Upotreba:**

Ruzmarin se koristi kao začin u mnogim jelima – posebno u mediteranskoj kuhinji – ali i kao lekovita biljka u čajevima i uljima.Osim toga, zbog svog dekorativnog izgleda, odličan je za formiranje mirisnih živih ograda i kamenjara.

**Saveti za sadnju i negu:**

• Najbolje uspeva na sunčanom mestu sa dobro dreniranom zemljom
• Zalivanje umereno – izbegavati previše vlage
• Redovno orezivanje podstiče rast i grananje

🌱 **Poruči svoje sadnice ruzmarina danas** i uživaj u mirisu, ukusu i prirodnoj lepoti tokom cele godine!

Sadnice Ruzmarina

Ruzmarin (lat. Rosmarinus officinalis) je višegodišnja žbunasta biljka koja potiče iz porodice usnatica, a vrste koje su mu srodne jesu: majčina dušica,lavanda, nana,žalfija itd. Mediteranskog je porekla ali se danas pored toga uzgaja i u SAD-u, Meksiku i Engleskoj.

Naziv je dobio od latinske reči ros što u prevodu na srpski jezik znači rosa i marinus što znači more.

U direktnom prevodu sa latinskog znači lekovita morska rosa. Naziv je dobio po tome što mu najviše pogoduje vlaga koju vetar donosi sa mora.

Sadnice ruzmarina imaju uspravne, drvenaste i snažno razgranate grane koje mogu da dostignu visinu i do 2 m.

Listovi ruzmarina su položeni u odnosu na granu, imaju dužinu od 2 – 3 cm, a širinu od 2 – 4 mm. Gornja strana lista ima tamno zelenu boju, a naličje je dlakavo i ima sivkasto belu boju.

Ruzmarin i ima i cvetove koji se nalaze na malim peteljkama, pršljenasto su smešteni u rubovima listova. Cvetovi mogu biti svetlo plave ili bele boje. Plod ruzmarina predstavljaju dva mala smeđa oraha.

Ono po čemu je ruzmarin najprepoznatljiviji je svakako njegov aromatičan miris.

Za savet oko izbora sorte, oprašivača ili sadnje slobodno nas pozovite – rado pomažemo.'),
  ('sadnice-lijandera-crveni', '**Sadnice Lijandera Crveni** spada među sadnice koje kupci najčešće biraju kada žele proverenu sortu i siguran rod.

Sadnice Lijandera Crveni – lijander je žbun/malo drvo koje je pravo kao ukrasna biljka. Cveta od juna do oktobra i preferira dobro drenirano zemljište. Ne može da raste u senci i može da toleriše blaži oblik suše.

Lijander je ukrasna biljka žbunastog rasta koju odlikuje cvetanje od početka juna pa do kasne jeseni, što mu je obezbedilo popularnost u mnogim baštama i vrtovima. Prodaja biljaka – sadnica za vaš vrt, baštu ili terasu. Veliki izbor biljaka vrhunskog kvaliteta u firmi Passiflora.

Poreklom sa prostora severne Afrike, Mediterana i jugoistočnog dela Azije, oleander ili lijander (Nerium oleander) je zimzeleni žbun ili niže drvo koje pripada porodici Apocynaceae.

Dostiže visinu dva do tri metra, mada u odgovarajućim klimatskim uslovima može dostići visinu i do šest metara. U našim uslovima uglavnom se gaji kao biljka za velike baštenske saksije u kojim izgleda kao žbun ili malo stablo.

Za savet oko izbora sorte, oprašivača ili sadnje slobodno nas pozovite – rado pomažemo.'),
  ('paw-paw-bananaasimina-triloba', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Paw Paw Banana** je izbor koji se godinama pokazao dobro kod naših kupaca.

Indijska banana – Asimina triloba 100 cm

Mango, ananas i banana u jednoj ‘biljci’ Asimina (Asimina triloba L.) je višegodišnja biljka poreklom iz Severne Amerike. Poznata je i kao indijska banana, Pav-Pav.UzgojAsimina je uopšte retka vrsta. Spada u listodapadne vrste sa velikim listovima. Zahteva bogata humusna zemljišta, ali raste i na drugim tipovima zemljišta (izuzev na kiselim). Poželjno je dodati prilikom sadnje što više organskog đubriva i hraniva kako bi mogla da nesmetano raste..

Prvih par godina Asimina raste sporo, a s vremenom, kako joj raste koren, srazmerno raste i sadnica. U početku je potrebno da ima i neki vid potpore da se ne bi stablo lomilo. Jako je bitno da bude posađena na mestu gde nema popodnevnog sunca. Ukoliko je izložena celodnevnom suncu obavezno dolazi do ožegotina.Oblik uzgoja sami određujete – kao žbun može rasti 2.5-3 metra, a kao drvo čak i do 5 m.Poznato je da je otporna na niske zimske temperature (do -30°C), ali u prvim godinama uz to i kod Shisandre, preporučljivo je da se pred zimu osigura adekvatnim agrotekstilom, malčom, lišćem ili slamom.

Biljka cveta u aprilu, tamnim ljubičastim cvetovima. Rađa minimum tri godine posle sadnje. Nakon oprašivanja rastu grozdaste cvasti pa se razvija plod koje se kreće od 7 do 15 cm. Plodovi su kao kod manga, sa zelenom kožom koja pri zrenju prelazi u žutu boju, obično do kraja semptembra. Plodovi mogu težiti do 0,5 kg. Meso ima sladak ukus i podseća na mešavinu banane, manga i ananasa. Voće može da se bere direktno sa drveta ili možete sačekati da samo padne na zemlju.Lečenje i upotrebaPlodovi su bogati ugljenim hidratima, vitaminima i mineralima.

Asimina za sada ni kod nas ni u regionu nema poznatih štetočina i bolesti. Listovi su poznati kao prirodni insekticid. Natopljeni u vodi deluju protiv krompirove zlatice, nematoda i drugih štetočina. Kako da napravite sprej od lišća asimine?Pokupite lišće u jesen, žute i pred opadanje. Lišće se potpuno osuši – na primer, u kartonskoj kutiji.

Dve pune kašike suvog, smrvljenog lišća sipati u 2 litra tople vode. Sve zajedno ostaviti da se natopi nekoliko dana (savršeno 7-10) kako bi se dobila braon suspenzija.

Procediti i čuvati na tamnom i hladnom mestu do proleća. Na proleće samo sipajte u prskalice i primenite.Tokom natapanja iz listova se izluči asimicin, koji je prirodni insekticid. Čak su i Indijanci to koristili kao zaštitu od krompirove zlatice, da zaštite svoje konje protiv komaraca i slično.

Radi bolje oplodnje potrebno je imati vise sadnica.

Za savet oko izbora sorte, oprašivača ili sadnje slobodno nas pozovite – rado pomažemo.'),
  ('fotinijared-robin', '**Fotinija** – kratak pregled osobina, uslova gajenja i saveta za sadnju, da lakše odlučite da li je prava za vaš vrt.

**Fotinija (Photinia × fraseri ‘Red Robin’)** – opis i karakteristike sadnica:

Fotinija(Red Robin) je zimzeleni ukrasni žbun ili manje drvo iz porodice ruža (Rosaceae), vrlo popularna za formiranje **živih ograda** i dekorativnih zasada.

Prepoznatljiva je po **mladom crvenom lišću** koje s vremenom prelazi u tamnozelenu boju, što joj daje vrlo atraktivan izgled tokom cele godine.

## 🌿 Osnovne karakteristike:

• **Latinski naziv:** Photinia × fraseri ‘Red Robin’
• **Porodica:** Rosaceae
• **Poreklo:** Azija (Kina, Japan)
• **Visina:** 2–4 m (u zavisnosti od orezivanja)
• **Širina:** 1,5–2 m
• **Rast:** Srednje brz
• **Životni vek:** Dugovečna biljka

## 🍃 Opis sadnice:

• Sadnice se najčešće prodaju u **saksijama (kontejnerima)** od 2 do 10 litara, visine **30–100 cm**.
• Imaju **zdrav korenov sistem** i dobro razvijene izdanke.
• Listovi su **kožasti, sjajni, eliptični**, mladi izbojci intenzivno crvene boje.
• Sadnice su **otporne** na niske temperature (do -15 °C) i gradske uslove.

## 🌸 Cvetanje i plod:

• Cvetovi su **beli, sitni, u grozdastim cvastima**, pojavljuju se u **proleće (maj–jun)**.
• Nakon cvetanja formiraju se **sitne crvene bobice**, koje mogu potrajati i do zime.

## 🌞 Uslovi za sadnju:

• **Položaj:** Sunčan ili polusenovit.
• **Zemljište:** Plodno, dobro drenirano, blago kiselo do neutralno.
• **Razmak sadnje (za živu ogradu):** 40–60 cm između sadnica.
• **Zalivanje:** Umereno – ne voli previše vlage.
• **Orezivanje:** 1–2 puta godišnje radi formiranja guste krošnje i podsticanja crvenih izdanaka.

## 🌱 Prednosti fotinije:

• Dekorativna tokom cele godine.
• Brzo formira gustu i visoku živu ogradu.
• Dobro podnosi orezivanje.
• Otporna na gradske uslove i zagađenje.
• Minimalno održavanje nakon ukorenjavanja.

Fotinija(Red Robin) – koristi se za pojedinačnu sadnju ili za formiranje žive ograde.

– Ima dekorativne kožaste listove koji zimi ne opadaju;

– Stari listovi su zelene boje, a mladi listovi (i cele grane) imaju purpurnu boju;

– Vrlo dobro podnosi orezivanje i oblikovanje;

– Sa pravilnom sadnjom i uz dobru negu (prihrana i zalivanje) može imati godišnji prirast od 1m;

– Ukoliko biljke nisu na direktnom suncu nemaju crvenu boju.

Sadnice su visine 100 cm!

'),
  ('sumske-stalnoradjajuce-jagode', '**Šumske Stalnoradjajuće Jagode** spada među sadnice koje kupci najčešće biraju kada žele proverenu sortu i siguran rod.

**Šumske Stalnoradjajuće Jagode (Fragaria vesca) – Neodoljiva Aroma, Celosezonski Rod i Lako Gajenje**

Šumska stalnerađajuća jagoda je omiljeni izbor svih ljubitelja voća koji žele da uživaju u prepoznatljivom, neprikosnovenom mirisu i slasti divljih šumskih jagoda tokom čitave godine. Za razliku od klasičnih jednorodnih sorti, ove jagode rađaju neprekidno – od kasnog proleća pa sve do prvih jesenjih mrazeva.

Gaje se posebno lako jer uglavnom ne puštaju stolone (vrebice), već formiraju uredne, guste bokore koji obilno cvetaju i rađaju. Idealne su za sadnju u baštenskim lejama, obodima staza, ali i u saksijama, žardinjerama i visećim saksijama na terasama i balkonima.

**Zašto Odabrati Sadnice Šumske Stalnerađajuće Jagode?**

• **Neukrotiva Šumska Aroma:** Plodovi imaju intenzivan, prepoznatljiv miris i ukus prave divlje šumske jagode, neuporediv sa krupnim hibridnim sortama.
• **Neprekidna Berba (Stalnerađajuće):** Daju plodove kontinuirano tokom celog leta i jeseni – sveže jagode na vašem stolu od maja do novembra.
• **Ne Formiraju Stolone (Vrebice):** Biljka svu snagu usmerava na formiranje novih cvetova i plodova, zadržavajući kompaktan oblik bokora koji se ne širi nekontrolisano.
• **Savršene za Saksije i Balkone:** Zbog kompaktnog rasta i stalnog cvetanja, fantastično izgledaju u žardinjerama na terasi ili balkonu.
• **Visoka Otpornost:** Posebno su otporne na niske zimske temperature, mraz i uobičajene bolesti jagoda.

**Karakteristike Biljke i Uzgoja**

| Svojstvo | Vrednost |
| Vreme Rađanja | Od maja do prvih jesenjih mrazeva (oktobar/novembar) |
| Veličina i Oblik Ploda | Sitniji do srednje sitni, izduženi ili konusni, jarkocrveni |
| Forma Biljke | Kompaktan žbun/bokor (visine 15–20 cm) |
| Oprašivanje | Samooplodna vrsta |
| Zemljište | Bogato humusom, rastresito i dobro drenažno zemljište umerene vlažnosti |

**Sumske jagode** su samo jedna od 400 do sada poznatih vrsta jagoda u svetu. Svaka od tih jagoda ima svoje lekovite moci ali narodna medicina u lekovite svrhe najradje preporucuje sumske jagode. Iako su plodovi obicne sumske jagode znatno sitniji od domace gajene jagode, treba znati da u sebi ipak sadrze mnogo vecu koncentraciju hranljivih i lekovitih materija. Zbog svog prelepog izgleda, mirisa i ukusa sumska jagoda spada u najomiljenije divlje biljke.

Sumske jagode moguce je brati od maja do avgusta. Ovo voce bogato je C vitaminom u toj meri da jedna saka sumskih jagoda zadovoljava dnevne potrebe organizma za ovim vitaminom. Pored toga sadrzi vitamine B grupe, vitamin E, karoten, flavonoide, gvozdje, kalcijum, kalijum, fosfor, mangan, tanin, triterpen, pentozan… Samo prisustvo mangana u jagodama povoljno utice na kompletan metabolizam, mozak, nervni sistem, krv i kostanu masu.

'),
  ('ruza-stablasica-crveno-bela', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Ruža Stablašica Crveno-Bela** je izbor koji se godinama pokazao dobro kod naših kupaca.

Ruža Stablašica Crveno-Bela je svakako kraljica bašte. Svojom specifičnošću, dekorativnošću i odličnom lepotom dominiraju svakim prostorom u kom se nađu. Mogu se saditi pojedinačno, u redovima ili u kombinaciji sa poleglim četinarima ili niskim šimširom, patuljastim ružama ili polijantama pri čemu stablašica zauzima centralnu poziciju. Veoma su pogodne za sadnju u vrtovima ali i u urbanim prostorima, u saksijama, na terasama, ispred reprezentativnih ulaza, lokala.

**SADNJA RUŽA STABLAŠICA**

## Ruža Stablašica Crveno-Bela

Izvaditi ruže iz kese u kojoj su bile zapakovane

Iskopajte rupu 40x40x40cm okvirno.

Tako pripremljenu sadnicu postaviti na sredinu rupe, ravnomemo rasporediti koren i potom vratiti zemlju u rupu, vodeći računa da mesto kalemljenja bude 2-3 cm ispod nivoa zemlje.

**ĐUBRENJE RUŽA:**

Fosforno đubrivo je dobro za sve ruže pa i ruže stablašice.

Rastvori se jedna šaka (ili jedna supena kašika) na 6L vode i tim rastvorom se ruže zalivaju jednom mesecno. 6L rastvora je dovoljno za 6 ruza. Znači litar po ruži.

Kada ih posadite zalivajte ih često da se ne osuše dok se ne prime lepo.

Nega ruža se sastoji u okopavanju, prihrani, zaštiti od bolesti i štetočina (prskanju) i letnjoj rezidbi.

**OREZIVANJE STABLAŠICA**Ruža Stablašica Crveno-Bela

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

Širina krošnje oko 70cm, okrugle krošnje.

Sve sadnice su zdrave i spremne za sadnju, sa garancijom na sortu.'),
  ('ruza-stablasica-sarl-de-gol', '**Ruža Stablašica Šarl De Gol** – kratak pregled osobina, uslova gajenja i saveta za sadnju, da lakše odlučite da li je prava za vaš vrt.

**Ruža Stablašica Šarl De Gol (Charles de Gaulle) – Luksuzna Ljubičasta Elegancija, Opojan Miris i Kraljevski Izgled**

Ruža stablašica Šarl de Gol (Charles de Gaulle) je sam vrh elegancije u svetu hortikulture. Formirana na snažnom stablu visine 90–100 cm, ova ova sorta pleni prepoznatljivim, naročito retkim cvetovima u lila-ljubičastoj i srebrenkasto-plavoj nijansi, koji izbijaju u obliku bujne, loptaste krunice.

Pored očaravajuće i nesvakidašnje boje, **Ruža Stablašica Šarl De Gol** je svetski poznat po svom intenzivnom, bogatom mirisu sa notama citrusa i verbene. Zbog svoje dominantne forme stablašice, savršen je izbor za centralne pozicije u bašti, cvetne aleje, ali i za gajenje u velikim dekorativnim saksijama na terasama i ulaznim prilazima.

**Zašto Odabrati Sadnicu Ruže Stablašice Šarl de Gol?**

• **Ekskluzivna Lila-Ljubičasta Boja:** Cvetovi su krupni, pune građe i odlikuju se prelepom nijansom jorgovana koja stvara luksuzan vizuelni efekat.
• **Opojan i Intenzivan Miris:** Svrstava se u najmirisnije sorte ruža – širi bogat, osvežavajući miris koji puni čitavo dvorište ili terasu.
• **Atraktivna Forma Stablašice:** Kalemljena na visini pruža efekat „cvetnog bugeta na štapu“, dajući dinamiku i visinu svakom baštenskom aranžmanu.
• **Neprekidno Cvetanje:** Cveta neumorno u talasima od kasnog proleća pa sve do prvih jesenjih mrazeva (od maja do novembra).
• **Idealan Ukras za Saksije i Popločane Delove:** Fantastično napreduje posađena u saksijama na osunčanim balkonima, verandama i popločanim stazama.

**Karakteristike Sorte i Uzgoja**

| Svojstvo | Vrednost |
| Vreme Cvetanja | Od maja do prvih jesenjih mrazeva (stalnocvetajuća) |
| Visina Stabljike / Krunice | Kalemljena na visini oko 90 cm – 100 cm + bujna krunica |
| Boja Cvetova | Srebrnkasto-ljubičasta / Lila (nežna jorgovan nijansa) |
| Položaj | Puno sunce do blaga polusenka (zahteva svetlost za pun intenzitet boje) |
| Zemljište | Plodno, rastresito i dobro drenažno zemljište bogato humusom |

istična ljubičasta ruža izdvojiće se u vašem vrtu svojom upečatljivom bojom i krupnim cvetovima. Specifična po svojim tamno ljubičastim pupoljcima koji kada se potpuno otvore postaju intenzive violet boje. Cvetovi su jako postojani pogodni za rezani cvet, bukete, aranžmane. Ljubičasto cveće je često u upotrebi za dekoraciju venčanja i raznih svečanosti. Sasvim dobro se uklapa sa belom i zelenom bojom.

Sve sadnice su zdrave i spremne za sadnju, sa garancijom na sortu.'),
  ('borovnica-duke', 'U nastavku je sve što treba da znate o sadnici **Borovnica Duke** – od izgleda i kvaliteta do sadnje i nege.

## Sadnice Borovnice – visoka rodnost, otpornost i izvanredan kvalitet ploda Borovnica (lat. Vaccinium myrtillus) spada među najtraženije bobičasto voće današnjice zahvaljujući svom bogatom nutritivnom sastavu, izuzetnom ukusu i lekovitim svojstvima. U poslednjim godinama doživljava pravi uzgojni procvat u domaćim zasadima, kako za ličnu upotrebu, tako i za komercijalnu proizvodnju.

## Borovnica Duke

## 📌 Osnovne karakteristike sorte ‘Duke’:

• **Poreklo:** SAD
• **Tip:** Visokožbunasta američka borovnica
• **Zrenje:** Rana sorta – sazreva krajem juna do sredine jula (u zavisnosti od klime)
• **Plodovi:** Krupni, svetloplavi
• Čvrsti i vrlo ukusni – osvežavajući, sa blagom kiselošću
• Dobro podnose transport i skladištenje
• **Rodnost:** Visoka i redovna, jedna od najrodnijih ranih sorti

## 🌿 Osobine biljke:

• **Rast:** Snažan, uspravan žbun visine do 1,5–2 metra
• **Otpornost:** Dobro podnosi niske temperature (do -25°C); otpornija je i na prolećne mrazeve jer kasnije cveta
• **Oplodnja:** Samooplodna, ali daje bolje prinose uz prisustvo drugih sorti (npr. ‘Bluecrop’, ‘Chandler’)
• **Tlo:** Kiselkasto (pH 4.0–5.5), dobro drenirano, bogato organskom materijom

## ✅ Prednosti sorte ‘Duke’:

• Rano sazrevanje – pogodna za tržište
• Krupan i čvrst plod
• Stabilni i visoki prinosi
• Pogodna za mehanizovanu i ručnu berbu
• Dobra otpornost na mraz i bolesti

Sadnice šaljemo kurirskom službom širom Srbije, a za veće količine odobravamo popust.'),
  ('cajevka-monika', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Čajevka Monika** je izbor koji se godinama pokazao dobro kod naših kupaca.

**Čajevka Monika (Monica) – Vatrena Narandžasta Elegancija, Krupni Cvetovi i Vrhunska Otpornost**

Čajevka Monika (Monica) je jedna od najpopularnijih i najprepoznatljivijih narandžastih čajevki na svetu. Prepoznatljiva je po svojim krupnim, elegantnim cvetovima sa nesvakidašnjom kombinacijom boja: unutrašnjost latica je jarko narandžasta do bakarno-crvena, dok je spoljašnja strana nešto svetlija, sa žućkastim tonovima, što stvara efekat plamena u cvetnoj leji.

Ova sorta je vrlo omiljena zbog svog bujnog i uspravnog rasta, visokih i čvrstih cvetnih drški i cvetova koji dugo traju. Idealna je za sadnju u cvetnim lejama, pojedinačnim sadnjama u bašti, ali i kao vrhunski rezani cvet za saksije i bujete koji osvežavaju svaki enterijer.

**Zašto Odabrati Sadnice Ruže Monika?**

• **Vatrena Narandžasto-Bakarna Boja:** Cvetovi plene jarkim narandžastim nijansama koje ne blede lako na suncu i unose odličnu energiju u vrt.
• **Krupni i Elegantni Cvetovi:** Formira pune, visoko građene pupoljke i cvetove klasičnog oblika čajevke koji se polako otvaraju.
• **Neprekidno Cvetanje:** Cveta neumorno u talasima od kasnog proleća pa sve do prvih jesenjih mrazeva (od maja do novembra).
• **Izuzetna Otpornost i Prilagodljivost:** Pokazuje visoku otpornost na mraz, kišu i uobičajene gljivične bolesti ruža (pepelnicu i crnu pegavost).
• **Savršena za Rezani Cvet:** Duge, snažne i uspravne drške sa sjajnim, tamnozelenim lišćem čine je savršenom za rezanje i pravljenje aranžmana.

**Karakteristike Sorte i Uzgoja**

| Osobina | Vrednost |
| Vreme Cvetanja | Od maja do prvih jesenjih mrazeva (stalnocvetajuća) |
| Visina Grma | 80 cm – 100 cm (uspravan i kompaktan grm) |
| Boja Cvetova | Jarko narandžasta sa bakarno-crvenim i žutim tonovima |
| Položaj | Puno sunce do blaga polusenka |
| Zemljište | Plodno, rastresito i dobro drenažno zemljište bogato humusom |

Ruža Čajevka Narandžasta – Najomiljenije i najmnogobrojnije ruže koje se najčešće gaje svuda u svetu. Odlikuju ih krupni i lepo oblikovanim cvetovi, pogodni za rezanje, rastu u žbunu.

Biljke su visine su od 60cm do 120cm, a najčešće se sade na razmaku između 40 do 50cm, u zavisnosti od sorte, mesta sadnje i klime, što je 5 do 6 sadnica po metru kvadratnom.

Za savet oko izbora sorte, oprašivača ili sadnje slobodno nas pozovite – rado pomažemo.'),
  ('sadnice-kupine-cacanska-beztrna', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Sadnice Kupine Čačanska Beztrna** je izbor koji se godinama pokazao dobro kod naših kupaca.

## Sadnica kupine Čačanska beztrna – visoko rodna domaća sorta bez bodlji

## Sadnice Kupine Čačanska Beztrna (Rubus fruticosus) je jedna od najpoznatijih, najrodnijih i najotpornijih sorti kupine, stvorena u Institutu za voćarstvo u Čačku. Zahvaljujući snažnim izdancima potpuno bez bodlji, rad u zasadu, vezivanje i berba su brzi, lagani i bezbedni – bez ogrebotina, što je čini omiljenim izborom kako za velike plantaže, tako i za porodične bašte.

Ova ova voćka prepoznaje se po tome što ima posebno visokim prinosima (u punom rodu daje i preko **15–20 tona po hektaru**, odnosno 4–6 kg po žbunu) i krupnim, izduženim, sjajno crnim plodovima slatko-nakiselog, osvežavajućeg ukusa. Plodovi su čvrsti, odlično podnose transport i zamrzavanje, a idealni su za svežu upotrebu, sokove, džemove, kupinovo vino i slatko.

## Zašto izabrati sadnice kupine čačanska beztrna

• **Potpuno bez bodlji:** Glatki, snažni izdanci omogućavaju laku i brzu berbu i orezivanje bez povreda.
• **Izuzetna rodnost:** Jedna od najprinosnijih sorti kupine – redovno i bogato rađa svake godine.
• **Krupni i dobri plodovi:** Bobice su krupne (prosečne mase oko 7–9 g), sjajno crne boje, prijatne arome i čvrstog mesa.
• **Dobra otpornost:** Sasvim dobro podnosi niske zimske temperature (do -25 °C) i pokazuje visoku otpornost prema glavnim bolestima kupine (posebno prema rđi i ljubičastoj pegavosti).
• **Dug period berbe:** Zrenje počinje u drugoj polovini jula i traje oko mesec dana, što omogućava postepenu i bogatu berbu.

## Osnovne karakteristike sadnice kupine čačanska beztrna

| Svojstvo | Vrednost |
| Vrsta i sorta | Kupina – Čačanska bez trna (Rubus fruticosus) |
| Vreme zrenja | Druga polovina jula – avgust (srednje rana sorta) |
| Prvi rod | 2. godina nakon sadnje (pun rod u 3. godini) |
| Krupnoća ploda | 7 – 9 g (krupni, izduženi, sjajno crni plodovi) |
| Izdanci | Snažni, poluuspravni, potpuno bez trnja |
| Otpornost na mraz | Dobra (do -25 °C) |
| Preporučeni razmak sadnje | 1,2 – 1,5 m u redu × 2,5 – 3 m međuredno |
| Uzgojni oblik | Špalir sa 2–3 reda žice (visine oko 1,8 – 2 m) |
| Položaj i zemljište | Sunčani položaji (za maksimalnu slast plodova); rastresita, plodna i blago kisela do neutralna zemljišta |
| Oprašivanje | Potpuno samooplodna sorta |

## Saveti za sadnju i održavanje sadnice kupine čačanska beztrna

Sadnice kupine Čačanska bez trna najbolje je saditi u jesen (nakon opadanja lišća) ili u rano proleće pre kretanja vegetacije. Nakon sadnje, sadnicu je potrebno skratiti na 20–30 cm iznad zemlje kako bi se podstakao razvoj snažnih novih izdanaka iz korena. S obzirom na to da formira duge i bujne izdanke, obavezan je oslonac (špalir sa stubovima i žicom). Tokom letnjih vrućina i u fazi nalivanja plodova zahteva redovno zalivanje radi postizanja maksimalne krupnoće i sočnosti bobica.

**Čačanska beztrna kupina** (poznata i kao **Čačanska beztrna**, ponekad označena kao Rubus fruticosus ‘Čačanska beztrna’) je domaća sorta kupine razvijena u Institutu za voćarstvo u Čačku. Ova ova sorta je poznata po tome što **nema trnje**, što olakšava berbu, i po **krupnim, sočnim plodovima** odličnog kvaliteta.

## 📌 Osnovne karakteristike sorte „Sadnice Kupine Čačanska Beztrna“

• **Poreklo:** Srbija – Institut za voćarstvo Čačak
• **Tip:** Kupina bez trnja (triploidna ova voćka)
• **Vreme zrenja:** Srednje rano – kraj jula do sredine avgusta
• **Plod:** Krupan do vrlo krupan (7–10 g)
• Crn, sjajan, izdužen
• Sočan, aromatičan, blag i prijatan ukus
• Pogodan za svežu potrošnju, zamrzavanje i preradu

## 🌿 Osobine biljke:

• **Rast:** Snažan, poluuspravan do poleglast rast, zahteva potporu (armaturu)
• **Prinos:** Veoma visok i redovan – i do 15–20 t/ha u punoj rodnosti
• **Otpornost:** Dobra otpornost na bolesti i štetočine
• Srednje otporna na mraz – preporuka je zaštita mladih izdanaka u hladnijim krajevima

## ✅ Prednosti:

• **Bez trnja** – berba je jednostavna i brža
• **Kvalitetan plod** – dobar za sve namene
• **Visok prinos**
• Domaća sorta – prilagođena uslovima u regionu

## ⚠️ Napomena:

• Iako je ova voćka bez trnja, **zahteva redovno orezivanje** i održavanje zasada radi boljeg prinosa i ventilacije.
• Potrebno je **navodnjavanje** u sušnim periodima za optimalan prinos i kvalitet ploda.

Sve sadnice su zdrave i spremne za sadnju, sa garancijom na sortu.'),
  ('malina-polana', '**Malina Polana** spada među sadnice koje kupci najčešće biraju kada žele proverenu sortu i siguran rod.

## Malina Polana– Kraljica Jesenjih Učina, Vrhunska Rodnost i Lako Održavanje

Malina Polana je jedna od najpopularnijih i najtraženijih remontantnih (stalnorađajućih) sorti maline na svetu. Potiče iz Poljske i prepoznatljiva je po svojoj izuzetnoj rodnosti, krupnim i čvrstim plodovima, kao i činjenici da donosi obilan rod u periodu kada druge maline odavno završavaju sa berbom.

Zbog svog čvrstog, uspravnog rasta koji često ne zahteva složene naslone i mogućnosti jednostavnog orezivanja, Polana važi za savršen izbor kako za porodične bašte, tako i za velike komercijalne zasade sa sigurnim plasmanom na tržištu.

**Zašto Odabrati Sadnice Maline Polana?**

• **Dugotrajan Jesenji Rod:** Rađa neprekidno od avgusta pa sve do prvih ozbiljnih jesenjih mrazeva (oktobar/novembar), produžavajući sezonu svežeg voća.
• **Krupni i Čvrsti Plodovi:** Plodovi su tamnocrvene boje, sjajni, naročito čvrsti i odlično podnose berbu, pakovanje i transport bez gubljenja oblika.
• **Uspravan Izdanci (Bez Teških Naslona):** Formira čvrste i stabilne izdanke koji nose teret roda, pa se često mogu gajiti i uz minimalnu naslonsku žicu.
• **Jednostavna Rezidba „Do Glave“:** Nakon završetka berbe, svi izdanci se jednostavno poseku do zemlje, čime se ujedno eliminišu potencijalne štetočine i bolesti.
• **Izuzetna Otpornost i Prilagodljivost:** Sasvim dobro podnosi niske zimske temperature i uspešno uspeva na različitim tipovima zemljišta.

**Karakteristike Sorte i Uzgoja**

| Svojstvo | Vrednost |
| Vreme Zrevanja | Od avgusta do kasne jeseni (prvi mrazevi) |
| Visina Izdanka | 1.5 m – 1.8 m (čvrsti i uspravni izdanci) |
| Boja i Kvalitet Ploda | Tamnocrvena / Krupni, čvrsti i aromatični plodovi |
| Sistem Uzgoja | Remontantna sorta (daje rod na jednogodišnjim izbojcima) |
| Zemljište | Dobro propusno, rastresito zemljište bogato humusom i umerene vlažnosti |

Plod maline Polana je intenzivno crvene boje, krupan je, čvrst po konzistenciji, bogat i aromatičan. Polana će dati plodove već u prvoj godini rasta, i potpuno je svejedno da li ste je posadili u proleće ili jesen. Prve voćke će se pojaviti na kraju jula i tada će i početi berba. Ova malina se bere sve dok ne počnu mrazevi.

Kada prođu jesenji mrazevi, njeni izdanci će se osušiti. Posle toga morate ih orezati i odstraniti.

Plod Polana maline je vrlo otporan i može se bezbrižno prevoziti jer će zadržati svoju boju, miris, ukus i svežinu.

Ljudi sve više gaje Polana malinu zato što se jako lako gaji i nisu im potrebna velika ulaganja. Za ovu malinu vam ne trebaju stubovi i žice, dakle može se uzgajati bez ikakvog naslona.

Njen rod je dobar i redovan. Na primer ako se zasadi 10 ari placa, rod može biti oko 1.5 t. Dakle na hektar zemlje dobijete 15 tona malina. Već prve godine možete zaraditi tri puta više od onoga što ste uložili. Jedna sadnica, u prvoj godini, daje od pola kilograma do kilogram ploda.

Malini Polana će najviše da odgovara rastresito, propustljivo i plodno zemljište. Trebalo bi da bude ravno i da ima optimalnu pH vrednost od 5.5 do 6,5. Ova sorta maline voli vodu, pa se preporučuje navodnjavanje po sistemu kap po kap.

Sadnice šaljemo kurirskom službom širom Srbije, a za veće količine odobravamo popust.'),
  ('malina-polka', '**Malina Polka** spada među sadnice koje kupci najčešće biraju kada žele proverenu sortu i siguran rod.

Malina Polka

Polka je ova voćka koja se najčešće bere početkom leta u „prvom zrenju“, a zatim i početkom jeseni u „drugom zrenju“, te se smatra dugorodnom vrstom, i bere se praktično tokom cele godine, nakon prolećnih mrazeva, pa sve do prvih zimskih mrazeva (iako se po nekim iskustvima pokazala kao vrlo otporna sorta, koja može da podnese i temperature ispod nule, odnosno vrednosti i do -6 ˚C).

Za savet oko izbora sorte, oprašivača ili sadnje slobodno nas pozovite – rado pomažemo.'),
  ('ruza-stablasica-tzigan', '**Ruža Stablašica Tzigan** – kratak pregled osobina, uslova gajenja i saveta za sadnju, da lakše odlučite da li je prava za vaš vrt.

Ruža Stablašica Tzigan je svakako kraljica bašte. Svojom specifičnošću, dekorativnošću i izrazitom lepotom dominiraju svakim prostorom u kom se nađu. Mogu se saditi pojedinačno, u redovima ili u kombinaciji sa poleglim četinarima ili niskim šimširom, patuljastim ružama ili polijantama pri čemu stablašica zauzima centralnu poziciju. Veoma su pogodne za sadnju u vrtovima ali i u urbanim prostorima, u saksijama, na terasama, ispred reprezentativnih ulaza, lokala.

**SADNJA RUŽA STABLAŠICA:**

Izvaditi ruže iz kese u kojoj su bile zapakovane

Iskopajte rupu 40x40x40cm okvirno.

Tako pripremljenu sadnicu postaviti na sredinu rupe, ravnomemo rasporediti koren i potom vratiti zemlju u rupu, vodeći računa da mesto kalemljenja bude 2-3 cm ispod nivoa zemlje.

**ĐUBRENJE RUŽA:**

Fosforno đubrivo je dobro za sve ruže pa i ruže stablašice.

Rastvori se jedna šaka (ili jedna supena kašika) na 6L vode i tim rastvorom se ruže zalivaju jednom mesecno. 6L rastvora je dovoljno za 6 ruza. Znači litar po ruži.

Kada ih posadite zalivajte ih često da se ne osuše dok se ne prime lepo.

Nega ruža se sastoji u okopavanju, prihrani, zaštiti od bolesti i štetočina (prskanju) i letnjoj rezidbi.

**OREZIVANJE STABLAŠICA**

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

Širina krošnje oko 70cm, okrugle krošnje.

'),
  ('ruza-stablasica-papalion', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Ruža Stablašica Papalion** je izbor koji se godinama pokazao dobro kod naših kupaca.

## Ruža Stablašica Papalion(Papillon / Le Papillon) – Egzotična Šarenolika Elegancija, Raskošna Krunica i Celosezonsko Cvetanje

Ruža stablašica Papalion (Papillon) spada u red najatraktivnijih i najtraženijih dekorativnih ruža. Formirana na snažnom stablu visine 90–100 cm, ova ova sorta osvaja svojim jedinstvenim cvetovima koji kombinuju tople žute, narandžaste, krem i roze tonove, podsećajući na šarena krila leptira po čemu je i dobila ime.

Kao stablašica, Papajon donosi upečatljivu vertikalnu strukturu i dinamiku svakom prostoru. Njena bogata, loptasta krunica prekrivena šarenolikim buketima cvetova odlična je za centralne pozicije u dvorištu, aleje uz staze, ali i za gajenje u velikim dekorativnim saksijama na terasama i balkonima.

**Zašto Odabrati Sadnicu Ruže Stablašice Papajon?**

• **Unikatna Igra Boja:** Cvetovi plene toplim mešavinama žute, roze i bakarno-narandžaste nijanse koje se prelivaju i menjaju tokom sazrevanja cveta.
• **Atraktivna Forma Stablašice:** Kalemljena na visini pruža efekat rascvetanog bujeta na štapu, dajući luksuzan izgled vrtu ili terasi.
• **Neprekidno Cvetanje:** Cveta neumorno u talasima od kasnog proleća pa sve do prvih jesenjih mrazeva (od maja do novembra).
• **Bogata i Gusta Krunica:** Formira pravilnu, razgranatu krunicu sa velikim brojem pupoljaka koji se postepeno otvaraju.
• **Odlična za Saksije i Popločane Terase:** Posebno uspešno napreduje u dubokim saksijama, unoseći živopisne boje na balkone i ulazne prilaze.

**Karakteristike Sorte i Uzgoja**

| Svojstvo | Vrednost |
| Vreme Cvetanja | Od maja do prvih jesenjih mrazeva (stalnocvetajuća) |
| Visina Stabljike / Krunice | Kalemljena na visini oko 90 cm – 100 cm + bujna loptasta krunica |
| Boja Cvetova | Šarena (kombinacija žute, narandžaste i roze-krem tonova) |
| Položaj | Puno sunce do blaga polusenka |
| Zemljište | Plodno, rastresito i dobro drenažno zemljište bogato humusom |

Ruža Stablašica Papalion je svakako kraljica bašte. Svojom specifičnošću, dekorativnošću i izrazitom lepotom dominiraju svakim prostorom u kom se nađu. Mogu se saditi pojedinačno, u redovima ili u kombinaciji sa poleglim četinarima ili niskim šimširom, patuljastim ružama ili polijantama pri čemu stablašica zauzima centralnu poziciju. Veoma su pogodne za sadnju u vrtovima ali i u urbanim prostorima, u saksijama, na terasama, ispred reprezentativnih ulaza, lokala.

**SADNJA RUŽA STABLAŠICA:**

Izvaditi ruže iz kese u kojoj su bile zapakovane

Iskopajte rupu 40x40x40cm okvirno.

Tako pripremljenu sadnicu postaviti na sredinu rupe, ravnomemo rasporediti koren i potom vratiti zemlju u rupu, vodeći računa da mesto kalemljenja bude 2-3 cm ispod nivoa zemlje.

**ĐUBRENJE RUŽA:**

Fosforno đubrivo je dobro za sve ruže pa i ruže stablašice.

Rastvori se jedna šaka (ili jedna supena kašika) na 6L vode i tim rastvorom se ruže zalivaju jednom mesecno. 6L rastvora je dovoljno za 6 ruza. Znači litar po ruži.

Kada ih posadite zalivajte ih često da se ne osuše dok se ne prime lepo.

Nega ruža se sastoji u okopavanju, prihrani, zaštiti od bolesti i štetočina (prskanju) i letnjoj rezidbi.

**OREZIVANJE STABLAŠICA**

Kod kuglastih stablašica već u prvoj godini počinjete sa orezivanjem. Precvetale cvetove tokom sezone redovno uklanjajte.

Da sneg ne bi polomio stablo, u jesen se kuglaste forme orezuju kao čajevke. U proleće se uklanjaju oštećene, izmrzle, osušene grane i grane koje se razvijaju prema sredini bokora. Glavne mladice se skraćuju na 20 do 25 cm, a bočne za trećinu.

Kod padajućih formi ruža samo se uklanjaju stare grane.

Mladice iz te sezone ne bi trebalo orezivati. Grane skratite na pola. U toku leta odstranjuju se precvetali cvetovi, ispod vršnih listova. Nakon nekoliko godina počinje se sa podmlađivanjem i uklanjanjem starih grana.

Kao što i sami vidite, orezivanje je obavezno kod svih vrsta ruža. Pored toga važno je da redovno okopavate zemlju oko njih, a ne da dozvolite da rastu u korovu. Prihranjujte ih bar dva puta godišnje.

## Ruža Stablašica Papalion

## Ruža Stablašica Papalion ne zahtevaju drugačiju negu u odnosu na ostale vrste ruža, osim što je potrebno: – krošnju ruže stablašice zaštititi preko zime (papirom, najlonom, jutenom vrećom i sl.) kako se ne bi smrznula – osigurati potporu (štap zabijen u zemlju) kako bi ruže stablašice zaštitili od lomljenja (usled vetra, težine krošnje i sl.).

Kuglasta Stablašica – visina kalema je na 1,2m.

Sadnica je dvogodišnja.

Širina krošnje oko 70cm, okrugle krošnje.

Sadnice šaljemo kurirskom službom širom Srbije, a za veće količine odobravamo popust.'),
  ('ruza-stablasica-papageno', '**Ruža Stablašica Papageno** – kratak pregled osobina, uslova gajenja i saveta za sadnju, da lakše odlučite da li je prava za vaš vrt.

**Sadnice Ruže Stablašice Papageno (Papageno) – Atraktivne Crveno-Beli Prugasti Cvetovi, Raskošna Krunica i Neprekidno Cvetanje**

Ruža stablašica Papageno (Papageno) spada u sam vrh najtraženijih i najatraktivnijih šarenih ruža. Formirana na snažnom stablu visine 90–100 cm, ova ova sorta pleni jedinstvenim, krupnim cvetovima u jarko crvenoj ili malinasto-roze boji, po kojima su prošarane neujednačene, efektne bele i krem pruge.

Inspirisana čuvenim likom iz Mocartove Čarobne frule, Papageno donosi razigranost, eleganciju i dinamiku u svaki prostor. Njena bogata, loptasta krunica stvara efekat cvetnog bujeta na štapu, čineći je savršenim izborom za centralne pozicije u dvorištu, staze, aleje, a i za gajenje u dekorativnim saksijama na terasi.

**Zašto Odabrati Sadnicu Ruže Stablašice Papageno?**

• **Efektni Prugasti Cvetovi:** Svaki cvet je unikat – kombinacija jarko crvene i bele boje stvara dinamičan vizuelni efekat koji odmah privlači pažnju.
• **Atraktivna Forma Stablašice:** Kalemljena na visini pruža elegantnu vertikalnu strukturu i unosi raskoš u baštenski pejzaž.
• **Neprekidno Cvetanje:** Cveta neumorno u talasima od kasnog proleća pa sve do prvih jesenjih mrazeva (od maja do novembra).
• **Bogata i Gusta Krunica:** Formira razgranatu, pravilnu krunicu sa tamnozelenim lišćem koje pruža odličan kontrast šarenim cvetovima.
• **Odlična za Saksije i Popločane Terase:** Posebno uspešno napreduje u većim posudama, unoseći livenu lepotu na balkone i ulazne prilaze.

**Karakteristike Sorte i Uzgoja**

| Svojstvo | Vrednost |
| Vreme Cvetanja | Od maja do prvih jesenjih mrazeva (stalnocvetajuća) |
| Visina Stabljike / Krunice | Kalemljena na visini oko 90 cm – 100 cm + bujna loptasta krunica |
| Boja Cvetova | Crveno-bela prugasta (šarena) |
| Položaj | Puno sunce do blaga polusenka |
| Zemljište | Plodno, rastresito i dobro drenažno zemljište bogato humusom |

Ruža Stablašica Papageno je svakako kraljica bašte. Svojom specifičnošću, dekorativnošću i izrazitom lepotom dominiraju svakim prostorom u kom se nađu. Mogu se saditi pojedinačno, u redovima ili u kombinaciji sa poleglim četinarima ili niskim šimširom, patuljastim ružama ili polijantama pri čemu stablašica zauzima centralnu poziciju. Veoma su pogodne za sadnju u vrtovima ali i u urbanim prostorima, u saksijama, na terasama, ispred reprezentativnih ulaza, lokala.

**SADNJA RUŽA STABLAŠICA:**

Izvaditi ruže iz kese u kojoj su bile zapakovane

Iskopajte rupu 40x40x40cm okvirno.

Tako pripremljenu sadnicu postaviti na sredinu rupe, ravnomemo rasporediti koren i potom vratiti zemlju u rupu, vodeći računa da mesto kalemljenja bude 2-3 cm ispod nivoa zemlje.

**ĐUBRENJE RUŽA:**

Fosforno đubrivo je dobro za sve ruže pa i ruže stablašice.

Rastvori se jedna šaka (ili jedna supena kašika) na 6L vode i tim rastvorom se ruže zalivaju jednom mesecno. 6L rastvora je dovoljno za 6 ruza. Znači litar po ruži.

Kada ih posadite zalivajte ih često da se ne osuše dok se ne prime lepo.

Nega ruža se sastoji u okopavanju, prihrani, zaštiti od bolesti i štetočina (prskanju) i letnjoj rezidbi.

**OREZIVANJE STABLAŠICA**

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

Širina krošnje oko 70cm, okrugle krošnje.

Sadnice šaljemo kurirskom službom širom Srbije, a za veće količine odobravamo popust.'),
  ('sadnice-ruza-stablasica-lili-marlen', 'U nastavku je sve što treba da znate o sadnici **Sadnice Ruža Stablašica Lili Marlen** – od izgleda i kvaliteta do sadnje i nege.

**Sadnice Ruža Stablašica Lili Marlen (Lili Marlene) – Plameno-Crveni Cvetni Slapovi, Neprekidno Cvetanje i Neprikosnovena Elegancija**

Ruža stablašica Lili Marlen (Lili Marlene) važi za pravu klasiku u svetu ukrasnih ruža. Formirana na snažnom stablu visine 90–100 cm, ova ova voćka pleni svojim bogatim, baršunasto-crvenim cvetovima koji izbijaju u obliku bujne, raskošne loptaste krunice prepune pupoljaka.

Ova sorta je svetski poznata po svojoj izuzetnoj otpornosti, jarkim cvetovima koji ne blede na jakom letnjem suncu i sposobnosti da obezbedi spektakularan vizuelni efekat. Zbog svoje visoke forme stablašice, prava je kao centralni ukras u cvetnim lejama, uz staze i ulazne prilaze, ali i posađena u velikim dekorativnim saksijama na terasama i verandama.

**Zašto Odabrati Sadnicu Ruže Stablašice Lili Marlen?**

• **Intenzivna Baršunasto-Crvena Boja:** Cvetovi plene vatrenom, tamnocrvenom nijansom koja zadržava svoj sjaj i lepitu tokom celog perioda cvetanja.
• **Bogati Grozdasti Cvetni Slapovi:** Formira posebno gustu krunicu sa velikim brojem cvetova na svakoj grani, pružajući efekat živog cvetnog bujeta na štapu.
• **Neprekidno Cvetanje:** Cveta neumorno u talasima od kasnog proleća pa sve do prvih jesenjih mrazeva (od maja do novembra).
• **Visoka Otpornost na Vremenske Uslove:** Ističe se odličnom otpornošću na sunce, kišu, mraz i uobičajene gljivične bolesti ruža.
• **Idealan Ukras za Bašte i Saksije:** Unosi visinu, eleganciju i raskošne crvene tonove u svaki baštenski ili popločani prostor.

**Karakteristike Sorte i Uzgoja**

| Osobina | Vrednost |
| Vreme Cvetanja | Od maja do prvih jesenjih mrazeva (stalnocvetajuća) |
| Visina Stabljike / Krunice | Kalemljena na visini oko 90 cm – 100 cm + bujna loptasta krunica |
| Boja Cvetova | Vatreno baršunasto-crvena |
| Položaj | Puno sunce do blaga polusenka (na suncu daje najintenzivnije cvetanje) |
| Zemljište | Plodno, rastresito i dobro drenažno zemljište bogato humusom |

Cvetanje u periodu od aprila do septembra.

Obavezna zaštita od bolesti, plemenjače, uz to i insekata.

Prskanje svakih 20 dana.

Otporna je na mraz ali se u retkim slučajevima krošnja mora zaštititi, najbolje agrilnom folijom, ako nemate i obična plastična vreća može da posluži.

Sve svetlozelene listove ispod kalemova skidaje makazama.

Rezanje u jesen.

Sve sadnice su zdrave i spremne za sadnju, sa garancijom na sortu.'),
  ('ruza-puzavica-lavinija', 'U nastavku je sve što treba da znate o sadnici **Ruža Puzavica Lavinija** – od izgleda i kvaliteta do sadnje i nege.

**Ruža Puzavica Lavinija (Lawinia) – Raskošni Roze Buketi, Opojan Miris i Celosezonska Elegancija**

Ruža puzavica Lavinija (Lawinia) važi za jednu od najomiljenijih i najpouzdanijih roze puzavica u svetu hortikulture. Prepoznatljiva je po svojim krupnim, prelepo oblikovanim cvetovima jarko ružičaste (ciklama) boje koji ne bledi pod jakim suncem, ostajući sveži i atraktivni tokom celog leta.

Ova bujna i snažna puzavica ističe se cvetanjem u bogatim grozdovima, stvarajući impresivne cvetne zidove na ogradama, lukovima, pergolama i fasadama kuća. Pored raskošnog izgleda, Lavinija osvežava svaki baštenski prostor svojim ugodnim, slatkasto-voćnim mirisom.

**Zašto Odabrati Sadnice Ruže Puzavice Lavinija?**

• **Jarka i Postojana Roze Boja:** Cvetovi plene intenzivnom, toplom roze nijansom koja pruža fantastičan kontrast u odnosu na tamnozeleno lišće.
• **Krupni i Puni Cvetovi:** Formira posebno krupne cvetove klasične građe čajevki koji izbijaju pojedinačno ili u bogatim buketima.
• **Intenzivan Slatkasti Miris:** Širi bogat, ugodan miris koji ispunjava čitavo dvorište i prostor oko terase.
• **Neprekidno i Obilno Cvetanje:** Cveta neumorno u talasima od kasnog proleća pa sve do prvih jesenjih mrazeva (od maja do novembra).
• **Izuzetna Otpornost na Vremenske Uslove:** Vrlo dobro podnosi kišu, mraz i niske zimske temperature, uz visoku otpornost na uobičajene gljivične bolesti.

**Karakteristike Sorte i Uzgoja**

| Osobina | Vrednost |
| Vreme Cvetanja | Od maja do prvih jesenjih mrazeva (stalnocvetajuća) |
| Visina / Dužina Rasta | 2.5 m – 3.5 m (uz odgovarajući oslonac) |
| Boja Cvetova | Intenzivno jarkoroze / Ciklama-roze |
| Položaj | Puno sunce do blaga polusenka |
| Zemljište | Plodno, rastresito i dobro drenažno zemljište bogato humusom |

Ruža Lavinia pojavila se u Nemačkoj 90-ih godina prošlog veka kao rezultat ukrštanja hibridnih sorti. A već 1999. godine ova ova voćka je postala poznata svuda i čak je osvojila počasnu nagradu na specijalizovanoj tematskoj izložbi u Sjedinjenim Državama. „Lavinia“ je ruža penjačica, koristi se za ukrašavanje živih ograda, zidova zgrada, lukova, uz pomoć nje stvaraju žive barijere.

Sadnice šaljemo kurirskom službom širom Srbije, a za veće količine odobravamo popust.'),
  ('ruza-puzavica-vesterland', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Ruža Puzavica Vesterland** je izbor koji se godinama pokazao dobro kod naših kupaca.

**Ruža Puzavica Vesterland (Westerland) – Vatreni Narandžasto-Koralni Slapovi, Izuzetan Miris i Vrhunska Otpornost**

Ruža puzavica Vesterland (Westerland) je jedna od najpopularnijih, najnagrađivanijih i najizdržljivijih puzavica na svetu. Prepoznatljiva je po svojim nesvakidašnjim cvetovima u prelivima jarko narandžaste, koralne, zlatno-žute i breskvaste boje, koji podsećaju na najlepše nijanse zalaska sunca.

Ova bujna i posebno vitalna ova voćka pleni ne samo svojom dinamikom boja, već i intenzivnim, opojnim mirisom sa notama karanfilića i voća koji puni čitavo dvorište. Zahvaljujući snažnom rastu, može se gajiti kao klasična puzavica za pergole, lukove i ograde, ili kao visoki, samostojeći cvetni grm.

**Zašto Odabrati Sadnice Ruže Puzavice Vesterland?**

• **Neodoljiv Spektar Boja:** Cvetovi u bogatim prelivima narandžaste, koralne i kajsijasto-žute boje menjaju nijanse tokom sazrevanja cvetova.
• **Izuzetan i Intenzivan Miris:** Svrstava se u najmirisnije puzavice – širi bogatu, slatko-začinsku aromu koja osvaja na prvi miris.
• **Neprekidno Cvetanje:** Cveta neumorno u talasima od kasnog proleća pa sve do prvih jesenjih mrazeva (od maja do novembra).
• **Vrhunska Otpornost na Bolesti:** Poznata je po izrazitom zdravlju i otpornosti na gljivične bolesti (crna pegavost i pepelnica), kao i na mraz i kišu.
• **Fleksibilna Forma Uzgoja:** Može se usmeravati kao puzavica duž rešetki i pergola, ili orezivati kao visok, bujan žbun.

**Karakteristike Sorte i Uzgoja**

| Svojstvo | Vrednost |
| Vreme Cvetanja | Od maja do prvih jesenjih mrazeva (stalnocvetajuća) |
| Visina / Dužina Rasta | 2 m – 3.5 m (visoki grm ili puzavica) |
| Boja Cvetova | Narandžasta sa prelivima koralne, žute i breskvaste |
| Položaj | Puno sunce do blaga polusenka (na suncu daje najintenzivnije boje) |
| Zemljište | Plodno, rastresito i dobro drenažno zemljište bogato humusom |

Pogodne su za pokrivanje zidova, ograda, stubova i neuglednih pozadina, kao i za pojedinačno sađenje na istaknutim mestima.

Puzavice-penjacice su pogodne za formiranje cvetnih živih ograda, pergola, hladnjaka, za maskiranje zidova i neuglednih pozadina.To su sorte visokih i jakih izdanaka i za njihovo gajenje je potreban oslonac, mada se mogu gajiti bez oslonca kada padaju dole i u grupi izgledaju vrlo privlačno.

Sadnice šaljemo kurirskom službom širom Srbije, a za veće količine odobravamo popust.'),
  ('ruza-puzavica-svaneze', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Ruža Puzavica Švaneze** je izbor koji se godinama pokazao dobro kod naših kupaca.

**Ruža Puzavica Švaneze (Schneewalzer) – Snežnobeli Cvetni Slapovi, Raskošni Buketi i Elegancija za Pergole**

Ruža puzavica Švaneze (Schneewalzer – poznata i kao Snow Waltz) spada u sam vrh najlepših i najotmenijih belih puzavica na svetu. Prepoznatljiva je po svojim vrlo krupnim, punim cvetovima čisto bele do krem-bele boje sa nežnim, toplim prelivima u samom centru pupoljka, koji podsećaju na najfinije baletske haljine.

Ova bujna i snažna puzavica stvarajući prave cvetne slapove na ogradama, pergolama, lukovima i zidovima kuća. Pored očaravajuće elegancije, karakteriše je i prijatnim, umereno slatkim mirisom, kao i sjajnim tamnozelenim lišćem koje pruža savršen kontrast čistoti njenih belih cvetova.

**Zašto Odabrati Sadnice Ruže Puzavice Švaneze?**

• **Impresivni i Krupni Cvetovi:** Formira vrlo krupne, pune cvetove (prečnika do 12–14 cm) klasične građe čajevki koji se otvaraju u raskošne bukete.
• **Snežnobela Elegancija:** Cvetovi čistih, osvežavajućih belih tonova daju luksuzan i otmen izgled svakom baštenskom prostoru.
• **Neprekidno Cvetanje:** Cveta neumorno u talasima od kasnog proleća pa sve do prvih jesenjih mrazeva (od maja do novembra).
• **Bujan i Snažan Rast:** Naročito brzo napreduje i lako prekriva visoke konstrukcije, pergole, kapije i fasade.
• **Izuzetna Otpornost:** Karakteriše je dobrom otpornošću na mraz, kišu i uobičajene gljivične bolesti ruža.

**Karakteristike Sorte i Uzgoja**

| Podatak | Opis |
| Vreme Cvetanja | Od maja do prvih jesenjih mrazeva (stalnocvetajuća) |
| Visina / Dužina Rasta | 2.5 m – 4 m (uz odgovarajući oslonac) |
| Boja Cvetova | Čisto bela do krem-bela sa nežnim limoniziranim tonovima u centru |
| Položaj | Puno sunce do blaga polusenka (na suncu daje najobilnije cvetanje) |
| Zemljište | Plodno, rastresito i dobro drenažno zemljište bogato humusom |

Gusto razgranata i cvetna vrsta, latice su debele, voštane, izdužene, elegantne i kremasto bele boje. Cvetovi se pojavljuju pojedinačno ili u malim razmacima do 3 komada. Dobro podnosi kišu i ima lepe tamno sjajne listovima. Sorta je otporna na bolesti. Žbun je vrlo izdržljiv, jakog rasta do 3 m dužine. Cvetovi su veliki, blago mirisni i ponovi cvetanja tokom leta.

'),
  ('ruza-puzavica-simpatija', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Ruža Puzavica Simpatija** je izbor koji se godinama pokazao dobro kod naših kupaca.

**Ruža Puzavica Simpatija** je jedna od najlepših crvenih ruža puzavica. Cvetovi su krupni, somotaste,kao krv crvene boje, jakog mirisa.

Izrazito bujnog rasta(2-4m), sa snažnim izbojcima i tamno – zelenim listovima otpornim prema bolestima. Cveta tokom cele godine.

Krupnih,divnih cvetova, rastu od 2-4m. Kod svih sorti cvetanje je neprekidno i produženo tokom cele godine.Vecina sorti je jako mirisnih cvetova.

Na jednoj cvetnoj dršci najcešce imaju više cvetova. Puzavice-penjacice su pogodne za formiranje cvetnih živih ograda,pergola,hladnjaka, za maskiranje zidova i neuglednih pozadina.

To su sorte visokih i jakih izdanaka i za njihovo gajenje je potreban oslonac, mada se mogu gajiti bez oslonca kada padaju dole i u grupi izgledaju vrlo privlacno. Sade se na rastojanju od 1-2 m.

'),
  ('ruza-puzavica-zuta', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Ruža Puzavica Žuta** je izbor koji se godinama pokazao dobro kod naših kupaca.

Ruža puzavica žuta, mnogocvetna puzavica od koje možete dobiti izrazite cvetne pergole ili zidove.Raste do 4m u visinu.

Cvetanje je dugotrajno, cele sezone. Ruže vole sunčana staništa(5-6 sati sunca dnevno), dobro drenirano zemljište bogato humusom, blago kiselo(PH 5,5).

Najčešće se koristi za formiranje leja i nižih cvetnih ogradica.U nizu se preporučuje 2-3kom po m dužnom. Pre sadnje treba pripremiti zemljište.

Ako je vlažno i zadržava se voda, obavezno napraviti drenažu.

U sadne jame, dodati supstrat za sadnju, voditi računa da kalem ruže bude 2-3cm ispod nivoa zemlje, ruža mora biti skraćena na 15cm od zemlje a pored toga i koran.Ako ruže sadite na jesen, poželjno ih je malo nagrnuti zemljom da bi mlade izbojke zaštitili od izmrzavanja.Nakon sadnje biljku obilno zaliti.

'),
  ('ruza-puzavica-don-juan', 'U nastavku je sve što treba da znate o sadnici **Ruža puzavica Don Juan** – od izgleda i kvaliteta do sadnje i nege.

Ruža puzavica Don Juan ističe se snažnim rastom i prekrasnim cvetovima bordo boje. Naročito rodna sorta koja cveta više puta u toku sezone.

Ruže puzavice su robusne biljke koje za svoj maksimalan rast zahtevaju potporu po kojoj će se širiti.

To može biti bilo koja žičana, metalna ili drvena konstrukcija ili privezivanje kanapom za ogradu, stub, zid. Jako brzo rastu i šire se čak 2-5m u visinu i isto toliko u širinu.

Imaju veliku upotrebnu vrednost u uređivanju eksterijera jer daju značajan estetski pečat u prostoru i maskiraju ružne delove bašte.

Grane ruža puzavica su poluodrvenele, dok su mlade jako su savitljive pa se u ovom periodu mogu modifikovati i usmeravati po želji.

Oltari ovenčani ružama više nisu rezervisani za egzotična mesta, vrlo jednostavno se mogu formirati i u vašoj bašti. Uz malo truda i volje, imaćete božanstveni cvetni detalj u svom vrtu.

'),
  ('sibirski-kivi-actinidia-kolomikta', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Sibirski kivi** je izbor koji se godinama pokazao dobro kod naših kupaca.

## Sadnica Sibirskog kivija – Actinidia kolomikta – Otporna minijaturna voćka

**Sibirski kivi (Actinidia kolomikta)** je odlična, dugovečna listopadna puzavica koja spaja vrhunsku dekorativnost i neodoljiv, sladak ukus minijaturnih plodova. Za razliku od klasičnog kivija, sibirski kivi je **potpuno otporan na niske temperature** (i do -30°C), što ga čini savršenim izborom za gajenje u kontinentalnim krajevima.

Osim bogatog roda vitamina C, ova biljka je poznata i po spektakularnim listovima, koji kod mužjaka i nekih hermafroditnih formi tokom proleća i leta dobijaju bele i ružičaste vrhove, čineći je pravim ukrasom vrta.

## Glavne karakteristike i prednosti:

• **Izuzetna otpornost:** Uspeva i u najhladnijim predelima, bez oštećenja od mraza.
• **Plodovi bogati vitaminima:** Sitni, glatki plodovi (veličine krupne grožđa) se jedu **celi**, bez ljuštenja. Sadrže i do 10 puta više vitamina C od limuna, uz predivan balans slatkoće i kiseline.
• **Dekorativni listovi:** Trobojni listovi (zeleno-belo-ružičasti) su jedinstveni u svetu voćarstva.
• **Lako održavanje:** Brzo raste, penje se uz oslonac i zahteva minimalnu rezidbu.

## Saveti za gajenje i sadnju:

• **Položaj:** Najviše mu odgovara **polusenovito mesto** ili mesto sa jutarnjim suncem. Iako podnosi puno sunce, u toplijim krajevima može doći do paleži listova. Zaštićeno mesto od jakih vetrova je poželjno.
• **Zemljište:** Odgovara mu plodno, blago kiselo do neutralno, umereno vlažno i dobro drenirano zemljište. **Ne podnosi** zabarena tla i stajaću vodu.
• **Sadnja:** Sadnice se sade uz čvrst oslonac (pergola, ograda, zid). Razmak između biljaka treba da bude 1,5–2 metra.
• **Zalivanje:** Redovno zalivanje je ključno, naročito tokom prve 1–2 godine nakon sadnje i u sušnim letnjim mesecima, jer ima plitak korenov sistem.
• **Oprašivanje:** Sibirski kivi je **dvopolna biljka** (ima odvojene muške i ženske cvetove). Za rodnost je **neophodno** posaditi jednu mušku biljku na 3–5 ženskih biljaka. Postoje i novije hermafroditne sorte (koje imaju i muške i ženske cvetove na istoj biljci), ali se za siguran i obilan rod uvek preporučuje prisustvo posebnog oprašivača.

**Tip sadnice:** Dvegodšnja sadnica u saksiji (kontejneru) – spremna za sadnju tokom cele godine

**Namena:** Dekorativna puzavica, proizvodnja zdravog voća, vertikalno ozelenjavanje

'),
  ('cajevka-elizabet', '**Čajevka Elizabet** spada među sadnice koje kupci najčešće biraju kada žele proverenu sortu i siguran rod.

**Čajevka Elizabet (Queen Elizabeth) – Kraljevska Elegancija, Nežno-Ružičasti Cvetovi i Vrhunska Otpornost**

Ruža Elizabet (poznata i kao Queen Elizabeth) jedna je od najslavnijih, naj nagrađivanijih i najpopularnijih sorti ruža svih vremena. Iako pripada grupi grandiflora / čajevki, karakteriše je naročito bujnim, uspravnim rastom i prelepim, krupnim cvetovima nežno-ružičaste boje koji izbijaju pojedinačno ili u malim buketima na dugim, snažnim drškama.

Zbog svoje neverovatne otpornosti, visine i dugotrajnog cvetanja, ruža Elizabet je savršen izbor za zadnji plan cvetnih leja, žive ograde od ruža, ali i kao rezani cvet koji dugo ostaje svež u vazi.

**Zašto Odabrati Sadnice Ruže Elizabet?**

• **Kraljevska Lepota Cvetova:** Cvetovi su krupni, puni, prelepo oblikovani u nežnoj, elegantno-ružičastoj nijansi koja ne bledi na suncu.
• **Neprekidno i Obilno Cvetanje:** Cveta neumorno u talasima od kasnog proleća pa sve do prvih jesenjih mrazeva (od maja do novembra).
• **Izuzetna Otpornost i Vitalnost:** Važi za jednu od najotpornijih ruža na bolesti (pepelnicu i crnu pegavost) i odlično podnosi lošije vremenske uslove.
• **Visok i Elegantan Rast:** Formira visok, uspravan grm sa čvrstim granama, pravi za formiranje cvetnih barijera ili pozadina u bašti.
• **Savršena za Rezani Cvet:** Duge i snažne drške omogućavaju lako sečenje i pravljenje prelepih, dugotrajnih bujeta za enterijer.

**Karakteristike Sorte i Uzgoja**

| Svojstvo | Vrednost |
| Vreme Cvetanja | Od maja do prvih jesenjih mrazeva (stalnocvetajuća) |
| Visina Grma | 100 cm – 150 cm (može porasti i više uz odgovarajuću negu) |
| Boja Cvetova | Nežno do umereno roze (ružičasta) |
| Položaj | Puno sunce do blaga polusenka |
| Zemljište | Plodno, rastresito i dobro drenažno zemljište bogato humusom |

Čajevka Elizabet:

Spada u porodicu čajevki. Ruža Elizabeta ima veoma lepe, krupne i elegantne cvetove.

Sadnica ruža Elizabet (Elizabeth®):

-Ruža čajevka Elizabet

-Cvetovi su porcelansko-ružičaste boje i laganog mirisa

-Koristi se za sađenje u slobodnom prostoru a može i kao rezani cvet

-Visina do 1,5m

Ruže čajevke Elizabet su najčešće gajene ruže u vrtovima, parkovima i baštama. Rastu do 1 m visine i obrazuju gust i razgranat grm sa mnoštvom krupnih cvetova. Od davnina su omiljena ova voćka ruža jer sem što krase baštu, najviše se koriste za bukete i vaze. Ruže čajevke imaju veliki ekonomski značaj jer se nalaze na vrhu liste najprodavanijeg rezanog cveta. Ruža je omiljeni cvet za dekoraciju venčanja, raznih svečanosti.

Sadnice ruža čajevki se lepo uklapaju sa **Ukrasnim drvećem** u vašem dvoristu kod nas možete napraviti lepu kombinaciju.

Sadnice šaljemo kurirskom službom širom Srbije, a za veće količine odobravamo popust.'),
  ('cajevka-osirija', 'U nastavku je sve što treba da znate o sadnici **Čajevka Osirija** – od izgleda i kvaliteta do sadnje i nege.

**Čajevka Osirija (Osiria) – Egzotična Dvobojna Ruža, Krupni Cvetovi i Plamenatski Miris**

Ruža Osirija (Osiria) je jedna od najspektakularnijih i najtraženijih čajevki na svetu. Prepoznatljiva je po svom nesvakidašnjem, dramatičnom kontrastu: unutrašnja strana latica je baršunasto tamnocvena do bordo, dok je spoljašnja strana čisto bela do srebrnasto-krem boje.

Ova dvobojna lepotica donosi impresivne, krupne cvetove na dugim, snažnim drškama, zato je apsolutni favorit za sve koji žele nesvakidašnju eleganciju u svom vrtu, uz to i za sečenje prelepih bujeta za vazu. Pored fascinantnog izgleda, Osirija se odlikuje i vrlo jskim, opojnim mirisom klasične čajevke.

**Zašto Odabrati Sadnice Ruže Osirija?**

• **Jedinstven Dvobojni Kontrast:** Baršunasto crvene latice sa srebrnasto-belom poleđinom stvaraju vizuelni efekat koji privlači poglede u svakom prostoru.
• **Intenzivan i Opojan Miris:** Cvetovi šire jak, bogat miris koji osvežava čitavo dvorište i prostoriju u kojoj se nalazi rezani cvet.
• **Krupni i Elegantni Cvetovi:** Formira pune, visoko građene cvetove klasičnog oblika čajevke koji se polako otvaraju i dugo traju.
• **Neprekidno Cvetanje:** Cveta u talasima od kasnog proleća pa sve do prvih jesenjih mrazeva (od maja do novembra).
• **Savršena za Rezani Cvet:** Duge, uspravne stabljike čine je idealnom za pravljenje luksuznih bujeta i aranžmana.

**Karakteristike Sorte i Uzgoja**

| Osobina | Vrednost |
| Vreme Cvetanja | Od maja do prvih jesenjih mrazeva (stalnocvetajuća) |
| Visina Grma | 80 cm – 100 cm (kompaktan i uspravan rast) |
| Boja Cvetova | Baršunasto crvena sa srebrnasto-belom poleđinom latica |
| Položaj | Puno sunce do blaga polusenka (na sunčanim mestima daje najizraženiji kontrast) |
| Zemljište | Plodno, rastresito i dobro drenažno zemljište bogato humusom |

Čajevka Osirija je dvobojna ruža, posebno otporna na sve bolesti. Raste bujno, cvetovi su jedinstveni po tome što su somot tamno-ružičaste boje sa lica a sa naličja latica svetlo krem boje. Koristi se često i kao rezani cvet.

Ruža čajevka Osiria – kalemljene sadnice sa slikom i upustvom za sadnju.

## Karakteristike:

Ruža stablašica Osiria je dvobojna ruža, posebno otporna na sve bolesti. Raste bujno, cvetovi su jedinstveni po tome što su somot tamno-ružičaste boje sa lica a sa naličja latica svetlo krem boje. Koristi se često i kao rezani cvet.

Ruže čajevke su najčešće gajene ruže u vrtovima, parkovima i baštama. Rastu do 1 m visine i obrazuju gust i razgranat grm sa mnoštvom krupnih cvetova. Od davnina su omiljena sorta ruža jer sem što krase baštu, najviše se koriste za bukete i vaze.

Ruže čajevke imaju veliki ekonomski značaj jer se nalaze na vrhu liste najprodavanijeg rezanog cveta. Ruža je omiljeni cvet za dekoraciju venčanja, raznih svečanosti i luksuznih događaja. Sasvim dobro se kombinuje sa drugim cvetnim vrstama kao i dekorativnim sadnicama.

Ruža čajevka Osiria cveta od kraja maja do prvih jačih mrazeva u zimu, a cveta i na štapu. Poželjno je posle precvetavanja orezati je kako bi ponovo formirala cvet. Od pupoljka do cvetanja u proleće potrebno je oko 9 nedelja.

Sadnice ruža čajevki se lepo uklapaju sa **Ukrasnim drvećem** u vašem dvoristu kod nas možete napraviti lepu kombinaciju.

Sve sadnice su zdrave i spremne za sadnju, sa garancijom na sortu.'),
  ('cajevka-landora', 'U nastavku je sve što treba da znate o sadnici **Čajevka Landora** – od izgleda i kvaliteta do sadnje i nege.

**Čajevka Landora – Blistavo Žuti Cvetovi, Neprekidno Cvetanje i Izuzetna Otpornost**

**Čajevka Landora –** (poznata i kao Sunblest) spada u sam vrh najlepših i najtraženijih žutih čajevki na svetu. Prepoznatljiva je po svojim krupnim, elegantnim cvetovima jarke, čisto žute boje koja ne bledi čak ni pod jakim letnjim suncem.

Ova sorta je vrlo tražena među ljubiteljima ruža zbog svoje stabilnosti, uspravnog rasta i cvetova koji izbijaju na dugim, snažnim drškama. Idealna je za sadnju u cvetnim lejama, pojedinačnim sadnjama u dvorištu, ali i kao vrhunski rezani cvet za vaze i cvetne aranžmane.

**Zašto Odabrati Sadnice Ruže Landora?**

• **Postojana i Blistava Žuta Boja:** Cvetovi zadržavaju svoju jarku, sunčano žutu nijansu od otvaranja pupoljka pa sve do precvetavanja, bez bledenja.
• **Krupni i Prelepo Oblikovani Cvetovi:** Formira pune, visoko građene cvetove klasičnog oblika čajevke koji se polako otvaraju.
• **Neprekidno Cvetanje:** Cveta neumorno u talasima od kasnog proleća pa sve do prvih jesenjih mrazeva (od maja do novembra).
• **Visoka Otpornost na Bolesti i Nevreme:** Ističe se odličnom otpornošću na crnu pegavost i pepelnicu, a i na kišu i vetar.
• **Odlična za Rezani Cvet:** Duge, čvrste stabljike sa tamnozelenim, sjajnim lišćem čine je savršenom za pravljenje dugotrajnih bujeta.

**Karakteristike Sorte i Uzgoja**

| Osobina | Vrednost |
| Vreme Cvetanja | Od maja do prvih jesenjih mrazeva (stalnocvetajuća) |
| Visina Grma | 80 cm – 100 cm (kompaktan i uspravan grm) |
| Boja Cvetova | Intenzivno, čisto žuta |
| Položaj | Puno sunce do blaga polusenka |
| Zemljište | Plodno, rastresito i dobro drenažno zemljište bogato humusom |

Karakteristike:

Sadnica ruža Landora (Landora®):

-Ruža čajevka

-Cvetovi krupni žute boje

-Cvetovi intenzivnog mirisa

-Pogodna kao rezani cvet

Ruža čajevka krupnih žutih cvetova. Raste od 80-100cm u visinu. Biljka diskretnog mirisa, cvetovi krupni mogu se koristiti i kao rezan cvet. Cvetanje je dugotrajno, cele sezone. Ruže vole sunčana staništa(5-6 sati sunca dnevno), dobro drenirano zemljište bogato humusom, blago kiselo(PH 5,5)

Najčešće se koristi za formiranje leja i cvetnih ogradica. U nizu se preporučuje 2-3kom po m dužnom. Pre sadnje treba pripremiti zemljište. Ako je vlažno i zadržava se voda, obavezno napraviti drenažu. U sadne jame, dodati supstrat za sadnju, voditi računa da kalem ruže bude 2-3cm ispod nivoa zemlje, ruža mora biti skraćena na 15cm od zemlje a uz to i koren.

Ako ruže sadite na jesen, poželjno ih je malo nagrnuti zemljom da bi mlade izbojke zaštitili od izmrzavanja. Nakon sadnje biljku bogato zaliti.

Sadnice ruža čajevki se lepo uklapaju sa **Ukrasnim drvećem** u vašem dvoristu kod nas možete napraviti lepu kombinaciju.

Sve sadnice su zdrave i spremne za sadnju, sa garancijom na sortu.'),
  ('cajevka-istvan', 'U nastavku je sve što treba da znate o sadnici **Čajevka Ištvan** – od izgleda i kvaliteta do sadnje i nege.

**Čajevka Ištvan (István) – Elegantni Baršunasto-Crveni Cvetovi, Snažan Rast i Izuzetna Otpornost**

Čajevka Ištvan je jedna od najcenjenijih crvenih čajevki na našim prostorima, omiljena zbog svojih vrlo krupnih cvetova duboke, baršunasto-crvene boje i izražene elegancije. Formira čvrste, visoke stabljike na kojima nosi pojedinačne pupoljke koji se polako otvaraju u pune, raskošne cvetove.

Čajevka Ištvan ova ova sorta je savršen izbor za sve koji žele klasičnu, otmenu crvenu ružu u svom vrtu. Sasvim dobro uspeva u cvetnim lejama, pojedinačnim sadnjama, a zbog dugih i snažnih drški je vrhunski izbor za rezani cvet i pravljenje bujeta koji dugo ostaju sveži u vazi.

**Zašto Odabrati Sadnice Ruže Ištvan?**

• **Kraljevska Baršunasto-Crvena Boja:** Cvetovi su krupni, pune građe i odlikuju se bogatom, tamno-crvenom nijansom koja ne gubi sjaj ni na jakom suncu.
• **Neprekidno Cvetanje:** Cveta neumorno u talasima od kasnog proleća pa sve do prvih jesenjih mrazeva (od maja do novembra).
• **Izuzetna Trajnost i Snažne Stabljike:** Duge i čvrste cvetne drške drže krupne cvetove uspravno, čineći je idealnom za sečenje i dekoraciju enterijera.
• **Visoka Otpornost:** Pokazuje odličnu otpornost na niske zimske temperature i uobičajene gljivične bolesti ruža (pepelnicu i crnu pegavost).
• **Kompaktan i Bujam Grm:** Formira uspravan, lepo razvijen žbun sa tamnozelenim, sjajnim lišćem koje pruža savršen kontrast crvenim cvetovima.

**Karakteristike Sorte i Uzgoja**

| Podatak | Opis |
| Vreme Cvetanja | Od maja do prvih jesenjih mrazeva (stalnocvetajuća) |
| Visina Grma | 80 cm – 100 cm (uspravan i stabilan rast) |
| Boja Cvetova | Duboko baršunasto-crvena |
| Položaj | Puno sunce do blaga polusenka |
| Zemljište | Plodno, rastresito i dobro drenažno zemljište bogato humusom |

Ištvan čajevka je otporna ruža lepih jarko crvenih cvetova. Raste u visinu od 60-80 cm.

**Ištvan** je ruža koja ima sitne cvetove koji formiraju bukete na granama. Dostiže visinu od 40-60cm i isto toliku širinu. Pravilnim orezivanjem imaćete i do tri cvetanja godišnje (sredina maja, avgust i kraj oktobra).

Ova vrsta ruža je pogodna za sadnju u saksijama, žardinjerama, mini baštama… Više o ružama čajevkama pročitajte u našem veb sajtu.

Sadnice ruža čajevki se lepo uklapaju sa **Ukrasnim drvećem** u vašem dvoristu kod nas možete napraviti lepu kombinaciju.

Za savet oko izbora sorte, oprašivača ili sadnje slobodno nas pozovite – rado pomažemo.'),
  ('cajevka-big-purple', 'U nastavku je sve što treba da znate o sadnici **Čajevka Big Purple** – od izgleda i kvaliteta do sadnje i nege.

**Karakteristike:**

Sadnica ruža Big Purple (Big Purple®):

-Ruža čajevka

-Cvetovi su tamno ciklama boje

-Vrsta intenzivnog mirisa

-Koristi se za sađenje u slobodnom prostoru a može i kao rezani cvet

-Visina 0,8-0,9m

Čajevka Big Purple je ruža bogatog cveta. Sadnice ruža „Big Purple“ mogu da narastu u visinu do 1m. Cvetovi su jako krupni, ciklama boje naročito jakog mirisa. Prečnik cveta je oko 10cm. Listovi su tamno zelene boje. Cveta preko cele godine.

Cvetovi su veoma krupni,ispunjeni i postojani,tamno ružicaste,ciklama boje. Obilno cvetanje tokom cele godine. Otporna na bolesti i bujnog porasta do 1m visine.

Najrasprostanjenije i najomiljenije ruže,uglavnom sa pojedinacnim i lepo oblikovanim cvetovima. Uglavnom su mirisnih cvetova i pogodne su za rezanje.

Ovo su plemenite forme sa krupnim i jako krupnim cvetovima i velikim izborom boja. Snažnog su porasta i rastu do 1m visine,sade se na rastojanju od 30-40 cm ili 5-6 sadnica po m2. Uklapaju se u sve tipove vrtova,sade se u grupama, a mogu i pojedinacno ili vezano sa drugim biljkama.

Sadnice ruža čajevki se lepo uklapaju sa **Ukrasnim drvećem** u vašem dvoristu kod nas možete napraviti lepu kombinaciju.

Sadnice šaljemo kurirskom službom širom Srbije, a za veće količine odobravamo popust.'),
  ('cajevka-akito', '**Čajevka Akito** spada među sadnice koje kupci najčešće biraju kada žele proverenu sortu i siguran rod.

Čajevka Akito ima srednje do krupne cvetove u odnosu na druge sorte belih ruža. Cvet ima oko 55 latica i smatra se čisto belim cvetom u cvetnoj industriji. Boje je nežno bele, sa gusto zbijenim laticama u jajasto oblikovanim pupoljcima.

Ruža cisto bele boje,brzo obnavlja cvetanje i bogato cveta,cvetovi postojani tako da je jako pogodna za proizvodnju rezanog cveta. Visine do 70cm.

Najrasprostanjenije i najomiljenije ruže,uglavnom sa pojedinacnim i lepo oblikovanim cvetovima.

Uglavnom su mirisnih cvetova i pogodne su za rezanje.Ovo su plemenite forme sa krupnim i vrlo krupnim cvetovima i velikim izborom boja.Snažnog su porasta i rastu do 1m visine,sade se na rastojanju od 30-40 cm ili 5-6 sadnica po m2.

Uklapaju se u sve tipove vrtova,sade se u grupama, a mogu i pojedinacno ili vezano sa drugim biljkama.

Sadnice ruža čajevki se lepo uklapaju sa **Ukrasnim drvećem** u vašem dvoristu kod nas možete napraviti lepu kombinaciju.

Sve sadnice su zdrave i spremne za sadnju, sa garancijom na sortu.'),
  ('cajevka-bakarola', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Čajevka Bakarola** je izbor koji se godinama pokazao dobro kod naših kupaca.

Čajevka Bakarola spada u porodicu čajevki. Cvet je somot tamno crven, pojedinačni**. Dobrog je mirisa. Manje otporna na bolesti.**Pravi crni dragi kamen, obilno cveta i snažno raste, 80-90 cm.

Cvetovi su somot-tamno crveni,jako prijatnog i snažnog mirisa,u pupoljku cvet je skoro crne boje,pa je po tome ova sorta interesantna. Bogato i neprekidno cveta, otporna je na bolesti. Robusna i bujna,visine je od 80 do 90 cm.

• **Mogućnost prodaje pravnim licima i plaćanja preko računa.**

Sadnice ruža čajevki se lepo uklapaju sa **Ukrasnim drvećem** u vašem dvoristu kod nas možete napraviti lepu kombinaciju.

Sve sadnice su zdrave i spremne za sadnju, sa garancijom na sortu.'),
  ('sadnica-jabuke-budimka', '**Sadnica Jabuke Budimka** – kratak pregled osobina, uslova gajenja i saveta za sadnju, da lakše odlučite da li je prava za vaš vrt.

## Sadnica Jabuke Budimka cveta srednje pozno. Bujna je i dugovečna sa razgranatom krošnjom. Otporna je prema zimskim i kasnim prolećnim mrazevima. Plod Budimke je srednje krupnoće. meso ploda je bele boje, cvrste građe.

## Sadnica Jabuke Budimka je zbog svog genetskog sastava,koji odgovara proizvodnji bez primene agro I pomotehnike,kraljica ove vrste voća. Nekada se sadila na mestima gde je drugo voće teško opstajalo,te je danas u velikim količinama ima u zapadnoj Srbiji. Kao stara sorta,izvor je genetskog materijala I značajan potencijal u daljem stvaranju novih sorti jabuka.

Plod je srednje krupan I krupan,boja kozice je zelena sa sitnim,svetlijim tačkama,a meso sočno I kiselkasto. Idealno vreme da se obere je mesec decembar,obzirom da je izrazito zimska jabuka.Cuva se do proleća,a za konzumaciju je odlična kada odstoji. Podloga koju preporucujemo je MM-106.

'),
  ('sadnice-masline', 'U nastavku je sve što treba da znate o sadnici **Sadnice Masline** – od izgleda i kvaliteta do sadnje i nege.

Sadnice Masline razvijaju bujna stabla uspravnih grana. List je srednje krupan, uzak i dug te blago uvijen po dužini. Cvet je srednje dug s prosečno 20 cvetova u cvatu. Istarska belica ima srednje krupan plod, prosečne mase oko 4 g, svetlozelene boje u fazi pune zrelosti, a sadržaj ulja se kreće oko 21%. Namenjena je prerada u ulje i konzerviranje.

Istarsku belicu krasi otpornost na niske temperature, daje ulje visoke kvalitete, otporna na napad raka masline i paunovo oko.

Za savet oko izbora sorte, oprašivača ili sadnje slobodno nas pozovite – rado pomažemo.'),
  ('sadnice-pomorandze', 'U nastavku je sve što treba da znate o sadnici **Sadnice Pomorandže** – od izgleda i kvaliteta do sadnje i nege.

Pomorandža je zimzelena biljka koja osim što je zdrava za ishranu kao i drugi citrusi svojom dekorativnošću unosi vedrinu i dezinfikuje vazduh u prostoriji u kojoj se nalazi. Gajenje citrusa u domu nije teško.

Leti se iznosi napolje na osunčano mesto zaštićeno od promaje. Napolju može da ostane do početka jeseni, a obavezno pre prvih mrazeva treba ga uneti unutra.

Pomorandža ima mirisne bele cvetove koje formira u proleće a plodovi sazrevaju do novembra. Voli orezivanje i moze se formirati u prelepu drvenastu ukrasnu biljku.

Sadnica je kalemljena, trogodišnja, visine 1.2m u saksiji prečnika 25cm.

## Agrumi u vašem domu: Odabir i uzgoj

Sve popularniji trend u domaćem vrtlarstvu su **agrumi**, koji donose miris Mediterana direktno na vaše terase i u dvorišta. Bilo da vas privlači **egzotično voće** ili provereni klasici, **citrusi sadnice** su postale lako dostupne i prilagođene za uzgoj u našim klimatskim uslovima, uz adekvatnu zaštitu tokom zime.

## Najpopularnije vrste za saksijski uzgoj

Kada se biraju **sadnice pomorandže** (često tražene i kao **pomorandze sadnice**), mnogi se odlučuju za varijante koje mogu uspeti u ograničenom prostoru. **Drvo narandze u saksiji** ne samo da rađa ukusne plodove, već služi i kao prelepa dekorativna biljka. Za one sa manje prostora, **patuljasta pomorandza** ili **mini pomorandze cena** kojih je često vrlo pristupačna, predstavljaju pravo rešenje. Pored toga, **sadnice kumkvata** su apsolutni hit jer se ovaj mali citrus jede sa korom i veoma je otporan.

## Ponuda i dostupnost

Na tržištu se mogu naći raznovrsne **egzotično voće sadnice**, a pored narandži, kupci se najčešće opredeljuju za **sadnice mandarine** zbog njihove slatkoće i mirisa. Ukoliko vas brine budžet, **drvo pomorandze cena** varira u zavisnosti od starosti i veličine stabla, dok se standardne **sadnice pomorandze cena** kreću u rangu ostalog kvalitetnog sadnog materijala.

Bez obzira na to da li tražite **tropsko voce sadnice** za svoj staklenik ili samo jedan detalj za sunčani prozor, **egzoticno voce** poput ovih citrusa uneće potpuno novu energiju u vaš prostor.

Sve sadnice su zdrave i spremne za sadnju, sa garancijom na sortu.'),
  ('sadnice-kumkvata', '**Sadnice Kumkvata** spada među sadnice koje kupci najčešće biraju kada žele proverenu sortu i siguran rod.

## Karakteristike:

Sadnice Kumkvata je vrsta citrusnog voća, jako slatkastog ukusa, a ono što ga razlikuje od ostalih citrusnih voćkica je to što se jede zajedno sa korom.

Dostupan je tokom cele godine, prvobitno je uzgajan samo u Kini, a danas je njegova proizvodnja proširena po celom svetu.

Na ostrvu Krf se uzgaja dosta a ima i cuveni liker koji se proizvodi bas na Krfu.

Ovo voće kao i većina citrusa sadrži velike količine vitamina A, C i E a i fitonutrijenata koji nas štite od lošeg uticaja slobodnih radikala.

Jača imunitet. Kumkvat je fenomenalan izvor vitamina C, i to sadrži čitavih 43,9 miligrama na 100 grama što je 73 odsto od preporučene dnevne doze. Zbog tolike koncentracije vitamina C, odličan je za jačanje imuniteta, a štiti i od prehlade, gripa a i drugih uobičajenih infekcija.

## Kumkvat: Najzahvalniji citrus za saksijski uzgoj

Kada su u pitanju **agrumi** koji se mogu uspešno gajiti u stanu ili na terasi, **kumkvat** je neprikosnoveni favorit. Ovo **egzotično voće** prepoznatljivo je po sitnim, narandžastim plodovima koji se jedu zajedno sa korom, pružajući savršen spoj slatkog i kiselog ukusa.

Za one koji žele trenutni vizuelni efekat, najbolji izbor je **kumkvat sadnica sa plodovima**. Ovakav **kumkvat sa plodovima** ne samo da izgleda dekorativno, već vam omogućava da odmah uživate u njegovim blagodetima.

## Cena i održavanje

Kada se istražuju **citrusi**, često se poredi **kumkvat sadnice cena** sa ostalim vrstama poput limuna ili pomorandže. Iako cena može varirati od starosti stabla, investicija u dobre **kumkvat sadnice** se brzo isplati kroz dugovečnost biljke i obilje plodova svake godine.

Bez obzira na to da li prvi put kupujete **kumkvat** ili već imate iskustva sa tropskim vrstama, ovaj mali džin među citrusima će sigurno postati glavna zvezda vašeg zelenog kutka.

## Sadnice Kumkvata

## Delotvorna dejstva:

Štiti od kancerogenih obolenja. Kumkvat sadrži velike količine antioksidanata kao što su već navedeni vitamin C, ali i vitamini A i E. Pored vitamina tu su i dobre količine fitonutrijenata flavonoida kao što su karoten, tanin, zeksantin, pektin, … Antioksidanti i fitonutrijenti štite telo od slobodnih radikala koji su zaslužni za nastanak mnogih bolesti.

Poboljšava kardiovaskularno zdravlje. Konzumacijom kumkvata snižavate povišen holesterol i trigliceride u krvi što utiče na dobar protok krvi i smanjenje rizika od moždanog i srčanog udara.

## Medicinska preporuka:

Ova voćka je bogata kalijumom koji održava dobar nivo tečnosti u telu, a to je od velikog značaja za dobar krvni pritisak i otkucaje srca. Pored svega toga tu su i zdrave omega 3 i omega 6 masne kiseline poznate da su od velikog značaja za zdravlje kardiovaskularnog sistema.

Štiti od dijabetesa. Zbog svih antioksidanata koji idu u paru sa zdravim dijetalnim vlaknima i omega 6 i omega 3 masnim kiselinama koji pod kontrolom drže nivo triglicerida, kumkvat je voćka odlična za smanjenje rizika od dijabetesa tipa 2.

Štiti od upala. Fitonutrijenti, antioksidanti i tanini su dokazano snažni borci protiv upalnih stanja u organizmu koje uzrokuju slobodni radikali. Kumkvat se odličnim pokazao u prevenciji artritisa i krutih arterija.

Podiže nivo energije. Neka se ova neobična voćka obavezno nađe u vašim jutarnjim šejkovima jer je odličan izvor riboflavina koji dokazano ubrzava metabolizam i potpomaže probavu ugljikohidrata, proteina i masti. Veoma je efektan za brz nalet energije.

Sadnice šaljemo kurirskom službom širom Srbije, a za veće količine odobravamo popust.'),
  ('sadnice-ruza-polijanta-laminuet', 'U nastavku je sve što treba da znate o sadnici **Sadnice Ruža Polijanta Laminuet** – od izgleda i kvaliteta do sadnje i nege.

Karakteristike:

Raste u visinu 40-90 cm.

Ima mnogo cvetova jakog mirisa u raznim bojama.

Sadi se na 30 cm razdaljine.

Posebno bogato i neprekidno cveta.

Izuzetan efekat se postiže sadnjom u grupi.

Pogodna za sadnju u saksijama i žardinjerama.

Mnogocvetnica. Cveta u buketima pa se naziva jos i buketuša, parkovska, polijanta.

Sadnice Ruža Polijanta Laminuet cvetovi vrlo privlacni,šareni belo-ružicasti sa crvenim obodom.Obilno i neprekidno cvetanje tokom cele godine.Otporna na bolesti,visine od 40-90cm.

Polijante ili floribunde su ruže cija je osnovna karakteristika redovno i mnogo i neprekidno cvetanje tokom cele godine,brzo obnavljanje cvetanja. Rastu od 40-90 cm visine,u zavisnosti od sorte, mesta sadenja i klime. Cvetovi se najcešce formiraju u buketicima,na jednom izbojku formira se više cvetova,najcešce od 5-9. Zbog obilnog cvetanja sadenjem u grupi postižu se jako obojeni efekti.

Ovo su ruže širokog spektra korišcenja,pogodne kod svih tipova kucnih vrtova,pored staza,u parkovima,kao cvetne žive ograde,leje i bordure. Sade se na rastojanju od 25-35 cm ili 6-8 biljaka po m2.

Sadnice ruža čajevki se lepo uklapaju sa **Ukrasnim drvećem** u vašem dvoristu kod nas možete napraviti lepu kombinaciju.

Za savet oko izbora sorte, oprašivača ili sadnje slobodno nas pozovite – rado pomažemo.'),
  ('sadnice-ruza-polijanta-mini-yellow', '**Sadnice Ruža Polijanta Mini Yellow** – kratak pregled osobina, uslova gajenja i saveta za sadnju, da lakše odlučite da li je prava za vaš vrt.

Karakteristike:

Žute boje

Prijatnog mirisa

Visine do 0,4m

Cveta cele godine

Sadnice Ruža Polijanta Mini Yellow pogodna za sadnju u žardinjerama i pored staza

Polijante su vrsta ruža koje redovno i mnogo i neprekidno cvetaju tokom cele godine i brzo obnavljaju cvetove. Cvetovi se formiraju u buketićima, najčešće od 5-9 cveta u buketu. Ove sorte ruže su pogodne kod kućnih vrtova, pored staza, u parkovima, kao cvetne žive ogradei leje.

SADNJA: Sade se na rastojanju od 25-35cm ili 6-8 biljaka po m2. Sadnice ruže zahtevaju posebnu pripremu pre sadnje.

Pre sadnje koren se stavi oko jedan sat, u gustu mešavinu zemlje i vode. Ako su oštećeni koren i stabljika prekratite ih do zdravog dela.

Nakon što ste pripremili tlo i označili razmake sadnje iskopajte rupu, širine i dubine 30 cm. Izvađeno zemljište pomešajte sa tresetom ili kompostom.

Na dno jame napravite humku i oko nje pravilno raširite koren. Mesto kalemljenja treba da bude u ravnini površine zemlje. Nakon toga, rupu napola napunite pripremljenom mešavinom i pritisnite.

Zatim napunite do vrha, ponovo pritisnite i obilno zalijte. Ako postoji opasnost od smrzavanja, ružu nagnite do 2/3 visine nadzemnog dela. Kad se ruža „primi“ nagrnuto zemljište uklonite.

Sadnice ruža čajevki se lepo uklapaju sa **Ukrasnim drvećem** u vašem dvoristu kod nas možete napraviti lepu kombinaciju.

Za savet oko izbora sorte, oprašivača ili sadnje slobodno nas pozovite – rado pomažemo.'),
  ('sadnice-ruza-polijanta-porcelina', 'U nastavku je sve što treba da znate o sadnici **Sadnice Ruža Polijanta Porcelina** – od izgleda i kvaliteta do sadnje i nege.

**Karakteristike:**

Bele boje

Blagog mirisa

Visine do 0,5m

Cveta cele godine

Pogodna za sadnju u žardinjerama i pored staza.

Sadnice Ruža Polijanta Porcelina – hibridi ili mnogocvetnice

Sadnice Ruža Polijante Porcelina – hibridi ili mnogocvetnice ove ruže su dobijene ukrštanjem dalekoistočne ruže R. Multiflora sa evropskim i bliskoistočnim ružama. Zatim su vršena dalja ukrštanja sa čajnim i čajnohibridnim ružama, pri čemu su dobijene poliante – hibridi.

Ove ruže redovno i mnogo cvetaju u toku cele godine, i to u obliku grozdova ili buketa. One jako lepo deluju na otvorenom prostoru, u parkovima i na travnjacima.

Veoma brzo obnavljaju cvetove, tako da stičemo utisak da ne precvetavaju uopšte. Cvetovi se formiraju u buketima (pet i više).

Visina cveta od tla je na četrdeset do pedeset centimetara pa na više u zavisnosti od vrste. Idealne su za sađenje uz staze, pored delova koje želimo vizuelno da odvojimo (kaskadne žardinjere) rondele.

Ne treba im se rezati cvet.

Otporne su na mraz, a trajnost cveta je oko 20 dana.

Sade se do šest komada po kvadratnom metru u polje.

Sadnice ruža čajevki se lepo uklapaju sa **Ukrasnim drvećem** u vašem dvoristu kod nas možete napraviti lepu kombinaciju.

Sadnice šaljemo kurirskom službom širom Srbije, a za veće količine odobravamo popust.')
) as v(slug, description)
where p.slug = v.slug;

commit;
