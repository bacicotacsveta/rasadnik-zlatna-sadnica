-- =====================================================================
-- Rasadnik Zlatna Sadnica — opisi sadnica, deo 3 (sa tabelama i podebljanim tekstom)
-- Generisano: node scripts/opisi-mango.mjs (ne menjati ručno).
-- Nalepi CEO fajl u Supabase → SQL Editor → Run. Menja SAMO opis postojećih sadnica.
-- =====================================================================
begin;

update public.plants p
set description = v.description
from (values
  ('sadnice-polijanta-lili-marlen', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Sadnice Polijanta Lili Marlen** je izbor koji se godinama pokazao dobro kod naših kupaca.

Karakteristike:

Pogodna za sadnju u žardinjerama i pored staza.

Krupni plameno crveni cvetovi,cveta neprekidno i obilno i brzo obnavlja cvetanje.Sadenjem u masi njen izuzetan izgled dolazi do izražaja.Naraste do 70 cm visine.

## Sadnice Polijanta Lili Marlen

Polijante ili floribunde su ruže cija je osnovna karakteristika bogato i neprekidno cvetanje tokom cele godine,brzo obnavljanje cvetanja. Rastu od 40-90 cm visine,u zavisnosti od sorte, mesta sadenja i klime. Cvetovi se najcešce formiraju u buketicima,na jednom izbojku formira se više cvetova,najcešce od 5-9.Zbog obilnog cvetanja sadenjem u grupi postižu se jako obojeni efekti.

Ovo su ruže širokog spektra korišcenja,pogodne kod svih tipova kucnih vrtova,pored staza,u parkovima,kao cvetne žive ograde,leje i bordure.Sade se na rastojanju od 25-35 cm ili 6-8 biljaka po m2.

Sadnice ruža čajevki se lepo uklapaju sa **Ukrasnim drvećem** u vašem dvoristu kod nas možete napraviti lepu kombinaciju.

Sadnice šaljemo kurirskom službom širom Srbije, a za veće količine odobravamo popust.'),
  ('sadnice-polijanta-lambada-narandzasta', 'U nastavku je sve što treba da znate o sadnici **Sadnice Polijanta Lambada Narandžasta** – od izgleda i kvaliteta do sadnje i nege.

**Sadnice Polijante Lambada Narandžasta – Raskošni Narandžasto-Koralni Buket, Neprekidno Cvetanje i Lako Održavanje**

Polijanta (mnogocvetna) ruža Lambada je jedna od najatraktivnijih i najdinamičnijih sorti ruža u hortikulturi. Prepoznatljiva je po svojoj jarkoj, toplo-narandžastoj boji sa koralnim i bakarnim nijansama, uz to i po tome što na jednoj stabljici formira čitave bukete cvetova koji privlače poglede izdaleka.

Kao i sve dobre polijante,Sadnice Polijanta Lambada Narandžasta se odlikuje naročito dugim i bogatim periodom cvetanja, kompaktnošću i visokom otpornošću. Idealna je za cvetne leje, bordure duž staza, ali i za gajenje u saksijama i žardinjerama na terasi ili balkonu.

**Zašto Odabrati Sadnice Ruže Lambada?**

• **Jarka i Nesvakidašnja Boja:** Cvetovi osvežavaju prostor toplim tonovima narandžaste, koralne i breskvaste boje koji ne blede lako na suncu.
• **Mnogocvetna Formacija (Polijanta):** Formira bogate grozdaste cvasti sa velikim brojem pupoljaka na svakoj grani.
• **Neprekidno Cvetanje:** Cveta u talasima od kasnog proleća pa sve do prvih jesenjih mrazeva (od maja do novembra).
• **Kompaktan i Gust Grm:** Raste u obliku gustog, urednog žbuna koji se lako uklapa u bilo koji deo dvorišta ili bašte.
• **Visoka Otpornost:** Pokazuje odličnu otpornost na mraz, gradske uslove i uobičajene bolesti ruža (pepelnica i crna pegavost).

**Karakteristike Sorte i Uzgoja**

| Podatak | Opis |
| Vreme Cvetanja | Od maja do prvih jesenjih mrazeva (stalnocvetajuća) |
| Visina Grma | 50 cm – 70 cm (kompaktan i žbunast rast) |
| Boja Cvetova | Intenzivno narandžasta sa koralno-bakarnim prelivima |
| Položaj | Puno sunce do blaga polusenka (na suncu daje najintenzivniju boju i najviše cvetova) |
| Zemljište | Plodno, rastresito i dobro drenažno zemljište bogato humusom |

Karakteristike:

Narandžaste boje

Prijatnog mirisa

Visine do 0,6m

Cveta cele godine

## Sadnice Polijanta Lambada Narandžasta

Pogodna za sadnju u žardinjerama i pored staza.

Ruže polijante ili buketuše bogato i neprekidno cvetaju cele godine. Veoma brzo obnavljaju cvetove, tako da stičemo utisak da ne precvetavaju uopšte. Cvetovi se formiraju u buketima (pet i više).

Visina cveta od tla je na četrdeset do pedeset centimetara pa na više u zavisnosti od vrste. Idealne su za sađenje uz staze, pored delova koje želimo vizuelno da odvojimo (kaskadne žardinjere) rondele. Sade se do šest komada po kvadratnom metru u polje.

Sadnice ruža čajevki se lepo uklapaju sa **Ukrasnim drvećem** u vašem dvoristu kod nas možete napraviti lepu kombinaciju.

'),
  ('sadnice-polijanta-ruza-nina-vejbl', '**Sadnice Polijanta ruža Nina Vejbl** – kratak pregled osobina, uslova gajenja i saveta za sadnju, da lakše odlučite da li je prava za vaš vrt.

Karakteristike:

-Ruža polijanta

-Bordo karmin boje

-Prijatnog blagog mirisa

-Visine do 0.5 metara

-Cveta tokom cele godine

-Pogodna za sadnju žardinjera i pored staza

Sadnice Polijanta ruža Nina Vejbl ili floribunde se još nazivaju i mnogocvetnim ružama, to su ruže čija je osnovna karakteristika redovno i mnogo i neprekidno cvetanje tokom cele godine i brzo obnavljanje cvetanja.

Rastu od 40-90 cm visine,u zavisnosti od sorte, mesta sađenja i klime. Čine mali žbun od ruža 40 do 60cm širine. Cvetovi se najčešće formiraju u buketićima, na jednom izbojku formira se više cvetova, najčešće od 5-9.

Sadnice ruža čajevki se lepo uklapaju sa **Ukrasnim drvećem** u vašem dvoristu kod nas možete napraviti lepu kombinaciju.

Sve sadnice su zdrave i spremne za sadnju, sa garancijom na sortu.'),
  ('sadnice-jabuke-kolacara', 'U nastavku je sve što treba da znate o sadnici **Sadnice Jabuke Kolačara** – od izgleda i kvaliteta do sadnje i nege.

Sadnice Jabuke Kolačara je stara sorta koja je zastupljena vekovima kod nas. Obično je prekrivena crvenim prugama i tačkama. Meso je belo, i ima kiseo ukus sa malo šećera, pa je pogodan za dijabetičare.

Sazreva u oktobru, može dugo da ostane i posle mrazeva na stablu. Vrlo je rodna ova sorta, traži slobodan rast, tako da nije za guste sadnje. Odraslo drvo može da rodi i po 200 kilograma i da doživi 100 godina. Otporna je na sve bolesti.

'),
  ('sadnice-jabuka-kozara', 'U nastavku je sve što treba da znate o sadnici **Sadnice Jabuka Kožara** – od izgleda i kvaliteta do sadnje i nege.

Odomacena ova sorta, smatra se da je poreklom iz Francuske. Pocetkom 20. veka bila je jedna od vodecih sorti našeg podrucja, a danas se još može pronaci u našim zasadima i na pijacama.

**Sadnice Jabuka Kožara** sazreva krajem septembra, pocetkom oktobra. Ovo je veom cenjena ova voćka posebne arome i ukusa. Ima krupan plod, okruglasto-pljosnatog oblika, sa izraženom rdastom, hrapavom pokožicom. Meso ploda je zelenkasto belo, topljivo, socno, osvežavajuce, vinsko kiselog ukusa.

Plod je otporan na vecinu biljnih bolesti i može da se uzgaja bez zaštite. Plodovi se u obicnim uslovima mogu cuvati do januara. Stablo vrlo sporo raste, ali je snažno, dugovecno u povoljnim uslovima i može da dostigne veliku visinu sa ogromnom krošnjom. Ova sorta pogodna je za organsku proizvodnju.

Sadnice šaljemo kurirskom službom širom Srbije, a za veće količine odobravamo popust.'),
  ('sadnice-lesnika-istarski-dugi', '**Sadnice Lešnika Istarski Dugi** – kratak pregled osobina, uslova gajenja i saveta za sadnju, da lakše odlučite da li je prava za vaš vrt.

Sadnice Lešnika Istarski Dugi

## 🍂 Sadnice lešnika istarski dugi

## Ukratko o sorti

**Sadnice lešnika istarski dugi** je tradicionalna, visokokvalitetna sorta lešnika poreklom iz Istre. Cenjena je zbog izuzetnog ukusa, pouzdanog prinosa i otpornosti na bolesti. Plodovi su **izduženi, krupni**, sa tankom, lako lomljivom ljuskom i bogatim jezgrima, što ovu sortu čini vrlo traženom na tržištu.

🌰 **Karakteristike ploda:**

• Izdužen oblik, prosečne dužine 2,2–2,5 cm
• Tanak omotač – lako se lomi
• Jezgro krupno, oko 45–50% mase ploda
• Veoma prijatan, sladak ukus
• Pogodno za konzumaciju i preradu

🌿 **Karakteristike biljke:**

• Raste u obliku žbuna ili manjeg stabla
• Dobra bujnost i rano stupanje u rod
• Cveta rano – muški i ženski cvetovi u isto vreme
• Dobar oprašivač: Preporuka je kombinacija s drugim sortama poput **Rimski** ili **Halle’sche Riesen**
• Otporna na niske temperature i većinu bolesti

📅 **Vreme sazrevanja:**Kraj avgusta do sredine septembra.

📍 **Pogodna za uzgoj u:**Kontinentalnim, brdsko-planinskim i primorskim predelima. Uspeva u plodnim, dobro dreniranima zemljištima sa sunčanim položajem.

**Sadnice lešnika** Istarski dugi su dosta bujne i obilne. Cvetaju ranije. Relativno je otporna prema mrazevima i lisnoj grinji. Rađa bogato i redovno svake godine.

Plod je vrlo krupan (oko 3,5g), oduguljast i lep. U grozdu se obično nalaze po 5 ploda. Zreli plodovi teže ispadaju pa se berba ne može mehanizovati. Randman je oko (46%).

Lešnik Istarski dugi je osetljiv na sušu i nije pogodan za mehanizovanu berbu.

Sazrevanje: Krajem avgusta

Ova ova voćka je dosta osetljiva na sušu.

Sorta lešnika „Istarski dugi“ je poreklom iz istre, Hrvatska. Stablo je vrlo bujno i vrlo rodno. Za ovu sortu lešnika je dobar oprašivač Rimski.

Omotač ploda je jako razvijen – duži je od ploda i plodovi ove sorte iz njega teško ispadaju, što se smatra nedostatkom jer se berba ne može vršiti mehanizacijom.

Sve sadnice su zdrave i spremne za sadnju, sa garancijom na sortu.'),
  ('sadnice-lesnika-rimski', 'U nastavku je sve što treba da znate o sadnici **Sadnice Lešnika Rimski** – od izgleda i kvaliteta do sadnje i nege.

Sadnice lešnika rimski je srednje bujan do bujan. Stvara mnogo izdanaka sto smatraju manom ove sorte. Sadnica lesnika cveta srednje kasno i dobro rađa.

**Zemlja porekla :** Italija

**Sazrevanje :**Početkom septembra

**Podloga :**Izdanak (svoja podloga) ili Mečja leska

**Osobine :**Sadnice lesnika – Rimski je srednje bujan do bujan. Stvara mnogo izdanaka sto smatraju manom ove sorte. Sadnica lesnika cveta srednje kasno i dobro rađa.

**Plod:** Plod je krupan (3-3,5g), okruglasto-pljosnatog oblika. Oblik i veličina ploda su dosta neujednačeni, a oblik je često nepravilan ,uglast, sa izraženim šavom. U račvici se obično nalaze po 3-4 ploda. Zreli plodovi ove sorte lako ispadaju. Randman je srednje visok (40-45%). Jezgro je krupno, slatkog ukusa, slabije izražene arome.

**Ocena:**Lešnik Rimski sadrži dosta veliki procenat praznih plodova, a oko 5% plodova sadrži dvostruke jezgre. Spada u prateće sorte. Preporuka je za gajenje kao oprašivač za Istarski dugi i Enis.

Za savet oko izbora sorte, oprašivača ili sadnje slobodno nas pozovite – rado pomažemo.'),
  ('sadnica-visnje-marela', '**Sadnica Višnje Marela** – kratak pregled osobina, uslova gajenja i saveta za sadnju, da lakše odlučite da li je prava za vaš vrt.

## Sadnica višnje marela je hibrid trešnje i višnje. Plod je srednje krupan do krupan, crvene boje. Stablo likom na trešnju, a plod na višnju.

## 🍒 Višnja Marela – Opis sorte

**Sadnica višnje marela** je domaća, priznata i vrlo rodna ova voćka višnje, cenjena zbog krupnih plodova, odličnog ukusa i višestruke namene. Spada u **industrijske i stonosočne sorte**, pogodna za sve vidove prerade (sok, džem, kompot) ali i za svežu potrošnju.

🌱 **Karakteristike biljke:**

• Srednje bujna, redovno i bogato rađa
• Samooplodna – ne zahteva oprašivače
• Otporna na mraz i prilagođena različitim klimatskim uslovima
• Pogodna za uzgoj u voćnjacima i manjim okućnicama

🍒 **Karakteristike ploda:**

• Plod je **krupan, tamnocrven, sjajan**
• Sočan i aromatičan, osvežavajućeg, prijatnog ukusa
• Koštica se lako odvaja od mesa
• Sazreva krajem juna – rani letnji period

📍 **Napomena:**Zbog samoplodnosti i obilnog roda, Marela je čest izbor i za profesionalne zasade, kao i za hobiste. Zahvalna je za održavanje i brzo ulazi u rod.

Meso je crveno, sočno, slatkokiselkastog ukusa. Specifičnost marele je ta da ne sazrevaju odjednom i imaju otpornost prema mohiliji. Marela je pogodna za sadnju oko kuća i na vikendicama.

Kalemi se na svim podlogama uz to i trešnja i višnja. Veoma je pogodna za organsku proizvodnju.

Za savet oko izbora sorte, oprašivača ili sadnje slobodno nas pozovite – rado pomažemo.'),
  ('sadnice-lesnika-halski-dzin', '**Sadnice Lešnika Halski Džin** – kratak pregled osobina, uslova gajenja i saveta za sadnju, da lakše odlučite da li je prava za vaš vrt.

Sadnice lesnika Halski Džin su dosta bujne. Cvetaju kasno. Relativno je otporna prema mrazevima i lisnoj grinji. Osrednje je rodnosti.

Plod je vrlo krupan (oko 3,5g), okruglasto kupastog oblika, pri osnovi je širok, a pri vrhu konusan. U račvici se obično nalaze po 2-3 ploda. Zreli plodovi lako ispadaju. Randman je dosta nizak (38-40%). Jezgra je krupna, slatkog ukusa, osrednje arome.

**Zemlja porekla :**Nemačka

**Sazrevanje :**Početkom septembra

**Podloga :**Izdanak (svoja podloga) ili Mečja leska

**Osobine :**Sadnice lesnika Halski Džin su dosta bujne. Cvetaju kasno. Relativno je otporna prema mrazevima i lisnoj grinji. Osrednje je rodnosti.

**Plod:**Plod je vrlo krupan (oko 3,5g), okruglasto kupastog oblika, pri osnovi je širok, a pri vrhu konusan. U račvici se obično nalaze po 2-3 ploda. Zreli plodovi ove sorte lako ispadaju. Randman je dosta nizak (38-40%). Jezgra je krupna, slatkog ukusa, osrednje arome.

**Ocena:**Lešnik Halski Džin se pretežno se koristi za stonu potrošnju. Spada u prateće sorte. Formira dosta resa i dobar je oprašivač za sorte Istarski dugi i Enis.

Sadnice šaljemo kurirskom službom širom Srbije, a za veće količine odobravamo popust.'),
  ('sadnice-enis-lesnika', 'U nastavku je sve što treba da znate o sadnici **Sadnice Enis Lešnika** – od izgleda i kvaliteta do sadnje i nege.

Sadnice Enis Lešnika poreklom je iz SAD. Spada u novije sorte I visoko je vrhunska ova voćka. Ima lepe, vrlo krupne plodove (oko 4,7g) loptasto do malo izduzenog oblika, svetle i prugaste ljuske. Kasno cveta. Rese a i zenski gametofiti su zreli najcesce u martu. Kasno cveta i sazreva kasno.

Randman jezgra je oko 49%. Omotac ploda je umereno razvijen, a plodovi ove sorte pri tresenju lako ispadaju pa se preporucuje za masovno gajenje u plantazama. Nije osetljiv prema niskim temperaturama.

Dobra je i redovna rodnost. Ovo je najkrupnija ova sorta lesnika. Dobri oprasivaci su mu: Halski dzin, Contorta, Purpurea maxima.

Za savet oko izbora sorte, oprašivača ili sadnje slobodno nas pozovite – rado pomažemo.'),
  ('sadnice-visnje-sumadinke', 'U nastavku je sve što treba da znate o sadnici **Sadnice Višnje Šumadinke** – od izgleda i kvaliteta do sadnje i nege.

**Sadnice Višnje Šumadinke sazreva početkom jula**, prva dekada, na stablu srednje bujnosti. Uglavnom se gaji u gustoj sadnji (4×3 m ili 4×2.5 m) na kruni u tipu vaze a pošto se odlikuje dobrom rodnošću i ako se primeni **dobra agrotehnika** prinosi mogu da idu i na 25 t/ha. Karakteriše se pored toga dobrom otpornošću na mraz i sušu a i odličnom samooplodnošću.

Za savet oko izbora sorte, oprašivača ili sadnje slobodno nas pozovite – rado pomažemo.'),
  ('sadnice-visnje-oblacinske', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Sadnice Višnje Oblačinske** je izbor koji se godinama pokazao dobro kod naših kupaca.

**Sadnice Višnje Oblačinske – Apsolutni Šampion Rodnosti, Najtraženija Sorta za Preradu i Domaće Sokove**

Sadnice Višnje Oblačinske je najpoznatija, najzastupljenija i najefikasnija autohtona sorta višnje na našim prostorima. Reč je o industrijskoj i stonom sortu sitnijeg stabla ali enormne rodnosti, koja spada u temelj domaće proizvodnje višnje.

Prepoznatljiva je po tamnocrvenim, sočnim plodovima ujednačene veličine, naročito pogodnim za mehanizovanu berbu, zamrzavanje, pravljenje sokova, džemova, slatka i čuvene domaće višnjevače. Zbog svoje skromnosti u pogledu zemljišta i izrazite otpornosti na niske zimske temperature, Oblačinska višnja je prvi izbor kako za velika komercijalna poljoprivredna gazdinstva, tako i za svako seosko ili porodično imanje.

**Zašto Odabrati Sadnice Oblačinske Višnje?**

• **Enormna i Redovna Rodnost:** Rađa vrlo redovno i mnogo i stabilno svake godine, brzo stupa na rod (često već u drugoj ili trećoj godini).
• **Potpuno Samooplodna Sorta:** Ne zahteva nikakve oprašivače u blizini – cveta ujednačeno i zametne ogroman broj plodova samostalno.
• **Nezaobilazna za Preradu:** Plodovi imaju intenzivno crveno meso i crveni sok, bogat kiselinama i šećerima, što je čini br. 1 sortom za industriju i preradu.
• **Kompaktno i Skromno Stablo:** Formira prirodno manje, žbunasto stablo ili nisku krošnju, što znatno olakšava berbu i održavanje.
• **Izuzetna Otpornost na Mraz i Sušu:** Odlično podnosi oštre zime, kasne prolećne mrazeve i skromnije, posnije tipove zemljišta.

**Karakteristike Sorte i Uzgoja**

| Podatak | Opis |
| Vreme Zrevanja | Druga polovina juna (srednje rana sorta) |
| Težina Ploda | 3 g – 4 g (sitniji do srednje krupni, ujednačeni plodovi) |
| Boja Ploda i Soka | Tamnocrvena pokožica / Rubinsko crveno meso i sok |
| Oprašivanje | Samooplodna |
| Razmnožavanje / Podloga | Izdanak (iz sopstvenog korena) ili kalemljena na magrivu/divlju višnju |

## Sadnice Višnje Oblačinske

• **Razmak Sadnje:** Zbog kompaktnog rasta stabla, uspešno se sadi na manjim razmacima (npr. 4 m x 2.5 m ili 4 m x 3 m), čime se dobija naročito veliki broj stabala po hektaru ili aru.
• **Priprema Zemljišta:** Iako uspeva na posnijim terenima, nabolje rezultate daje na dobro propusnim, osunčanim zemljištima gde nema zadržavanja ležeće vode.
• **Nega nakon Sadnje:** Sadnicu po sadnji bogato zaliti i prekratiti na željenu visinu debla (obično na 50–70 cm) radi formiranja niskog, žbunastog oblika pogodnog za lakšu berbu.

Sadnica Oblačinske visnje je dosta zastupljena i tražena ova voćka. Samoplodna je i vrlo rodna. Pokožica ploda je tamno-crvena a meso je crveno. Slabe je bujnosti, rađa obilno i redovno. Nema velike zahteve po pitanju uslova gajenja tako da dobro uspeva i na siromašnijim zemljištima.

Sve sadnice su zdrave i spremne za sadnju, sa garancijom na sortu.'),
  ('sadnice-kajsije-roksana', 'U nastavku je sve što treba da znate o sadnici **Sadnice Kajsije Roksana** – od izgleda i kvaliteta do sadnje i nege.

**Sadnice Kajsije Roksana (Roxana) – Krupna Italijanska Sorta, Kasno Zrevanje i Vrhunski Prinos**

Kajsija Roksana je jedna od najatraktivnijih i najcenjenijih kasnih sorti kajsije na našem tržištu. Potiče iz Italije i prepoznatljiva je po svojim vrlo krupnim plodovima koji neretko dostižu težinu i preko 100 grama, što je svrstava u sam vrh po veličini među svim sortama kajsija.

Zbog svog kasnog vremena zrevanja (druga polovina avgusta), Roksana dolazi na berbu u trenutku kada je ponuda ostalih sorti na tržištu već pri kraju. To voćarima omogućava postizanje vrhunske prodajne cene, dok u porodičnim voćnjacima produžava uživanje u svežim kajsijama duboko u kasno leto.

**Zašto Odabrati Sadnice Kajsije Roksana?**

• **Naročito Krupni Plodovi:** Rađa impresivne, krupne do vrlo krupne plodove (80 g – 110 g) jajastog oblika koji plene izgledom.
• **Privlačan Kolorit:** Pokožica je intenzivno narandžasta, a sa sunčane strane prekrivena prelepim jarkocrvenim rumenilom.
• **Kasna Berba za Maksimalan Profit:** Sazreva u avgustu kada je potražnja za svežom kajsijom velika, a ponuda na pijacama i u marketima znatno manja.
• **Sočno i Čvrsto Meso:** Meso ploda je narandžasto, čvrsto, sočno i prijatnog slatko-nakiselog ukusa sa lakim odvajanjem od koštice.
• **Odlična Transportabilnost:** Plodovi su čvrsti i vrlo dobro podnose berbu, pakovanje, transport i kraće skladištenje bez gubitka kvaliteta.

**Karakteristike Sorte i Uzgoja**

| Podatak | Opis |
| Vreme Zrevanja | Druga polovina avgusta (kasna sorta) |
| Težina Ploda | 80 g – 110 g |
| Boja Ploda i Mesa | Narandžasta sa jarkocrvenim rumenilom / Meso narandžasto i čvrsto |
| Oprašivanje | Djelimično samooplodna (za maksimalne i redovne prinose preporučuje se oprašivač u blizini) |
| Podloga | Džanarika – obezbeđuje snažan korenov sistem, stabilnost i dugovečnost stabla |

**Sadnice Kajsije Roksana**

• **Osunčani i Topli Tereni:** Birajte osunčana mesta sa dobrom provetrenošću kako bi plodovi razvili svoju punu veličinu i intenzivno crveno rumenilo.
• **Priprema Sadne Rupe:** Iskopati prostranu rupu, koren pre sadnje blago osvežiti skraćivanjem žila, pa zemlju pomešati sa kvalitetnim humusom ili dobro pregorelim stajnjakom.
• **Rezidba po Sadnji:** Nakon sadnje sadnicu skratiti na željenu visinu (obično 70–80 cm) radi pravilnog formiranja provetrene krunice koja će nositi krupne plodove.

Sadnice Kajsije Roksana vode poreklo iz Avganistana. Slabo je bujna ova voćka sadnice kajsije.

Plodovi su kajsije okruglog oblika i vrlo su krupne. Jarko je narandžaste boje, skoro do crvene. Meso ploda je uz to narandžaste boje, sočno, vrlo slatkog ukusa, tvrdo i jako lako se odvaja od koštice.

Delimično je otporna na virus šarke.

Sazreva krajem jula i početkom avgusta meseca.

Sve sadnice su zdrave i spremne za sadnju, sa garancijom na sortu.'),
  ('sadnice-kajsije-madjarska-najbolja', '**Sadnice Kajsije Mađarska Najbolja** – kratak pregled osobina, uslova gajenja i saveta za sadnju, da lakše odlučite da li je prava za vaš vrt.

**Sadnice Kajsije Mađarska Najbolja – Neprikosnoveni Klasik, Krupni Plodovi i Sam Vrh za Rakiju i Džem**

Sadnice Kajsije Mađarska Najbolja (Ungarische Beste) je vodeća, najraširenija i najcenjenija ova voćka kajsije na našim prostorima. Sa razlogom nosi svoj naziv – decenijama važi za zlatni standard po pitanju kvaliteta ploda, rodnosti i prepoznatljivog, punog ukusa prave domaće kajsije.

Ova sorta je nezamenljiva u voćarstvu jer pruža savršen balans između sveže potrošnje i prerade. Zbog vrlo visokog procenta šećera, suve materije i intenzivne arome, Mađarska Najbolja je prvi izbor voćara za pečenje vrhunske rakije kajsijevače, uz to i za pripremu domaćih džemova, pekmeza i sokova.

**Zašto Odabrati Sadnice Sorte Mađarska Najbolja?**

• **Apsolutni Lider za Preradu i Rakiju:** Plodovi bogati šećerom i aromatičnim materijama daju rakiju najviše kategorije i džemove prelepe boje i teksture.
• **Krupni i Atraktivni Plodovi:** Plodovi su krupni (50–60 g), okruglasti, jarko narandžaste boje sa prelepim crvenim rumenilom na sunčanoj strani.
• **Samooplodna Sorta:** Ne zahteva oprašivače u blizini – daje redovne i obilne prinose i kada se posadi kao pojedinačno stablo u dvorištu.
• **Sočno i Aromatično Meso:** Meso se lako odvaja od koštice, sočno je, slatko-nakiselo i posebno prijatnog mirisa.
• **Visoka Rodnost:** U punom rodu daje posebno bogatu berbu koja opravdava svako ulaganje.

**Karakteristike Sorte i Uzgoja sadnice Kajsije Mađarska Najbolja**

| Osobina | Vrednost |
| Vreme Zrevanja | Druga polovina jula (srednje rana do srednje kasna sorta) |
| Težina Ploda | 50 g – 65 g |
| Boja Ploda i Mesa | Jarkonarandžasta sa crvenim peghama / Meso narandžasto, čvrsto i sočno |
| Oprašivanje | Samooplodna (samoplodna) |
| Podloga | Džanarika (sa posrednikom ili bez) – obezbeđuje dobro ukorenjavanje, stabilnost i dugovečnost |

Sadnice Kajsije Mađarska Najbolja vode poreklo iz Mađarske. Spada u bujne sorte koje dobro, obilno i redovno rađaju.

Plodovi su kajsije okruglog oblika i srednje veličine do krupni. Narandžaste je boje sa crvenim pegama. Meso ploda je narandžaste boje, sočno, slatkog ukusa, blago nakiselo i dobro se odvaja od koštice.

Sazreva u prvoj polovini jula meseca.

Za savet oko izbora sorte, oprašivača ili sadnje slobodno nas pozovite – rado pomažemo.'),
  ('sadnica-kajsije-keckemetska-ruza', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Sadnica Kajsije Kečkemetska Ruža** je izbor koji se godinama pokazao dobro kod naših kupaca.

**Sadnice Kajsije Kečkementska Ruža – Proverena Kasna Sorta, Vrhunska Aroma i Otpornost na Mraz**

Sadnica Kajsije Kečkemetska Ruža je jedna od najcenjenijih i najpouzdanijih kasnih sorti kajsije na našim prostorima. Potiče iz Mađarske i poznata je po svojoj izuzetnoj otpornosti na niske zimske temperature i prolećne mrazeve. Zbog kasnijeg vremena cvetanja, ova ova sorta uspešno izbegava rane prolećne mrazeve koji često znaju da skine rod ranijih sorti kajsija.

Prepoznatljiva je po karakterističnim, blago spljoštenim plodovima sa prelepim rumenilom, sočnim mesom i neodoljivom, aromatičnom slasti. Izuzetan je izbor za porodične voćnjake, ali i za komercijalnu proizvodnju i preradu u vrhunsku rakiju kajsijevaču, džemove i sokove.

**Zašto Odabrati Sadnica Kajsije Kečkemetska Ruža?**

• **Izbegava Prolećne Mrazeve:** Cveta dosta kasno, što drastično smanjuje rizik od izmrzavanja cvetova i zametnutih plodova tokom ranih prolećnih zahlađenja.
• **Prepoznatljiv Ukus i Aroma:** Plodovi imaju puno, slatko i aromatično meso sa blagom osvežavajućom kiselinom – odlično za svežu potrošnju i sve vrste prerade.
• **Vrhunska Sorta za Rakiju:** Zbog visokog sadržaja šećera i izražene arome, spada u sam vrh najtraženijih sorti za pečenje vrhunske voćne rakije.
• **Samooplodna Sorta:** Ne zahteva oprašivače u blizini – daje redovne i obilne prinose i kada je posađena pojedinačno u dvorištu.
• **Lako Odvajanje Koštice:** Meso se lako odvaja od koštice, što znatno olakšava pripremu voća za džemove i industrijsku preradu.

**Karakteristike Sorte i Uzgoja**

| Svojstvo | Vrednost |
| Vreme Zrevanja | Druga polovina jula / početak avgusta (kasna sorta) |
| Težina Ploda | 40 g – 50 g (srednje krupni plodovi asymmetricalno spljoštenog oblika) |
| Boja Ploda i Mesa | Svetložuta do narandžasta sa prepoznatljivim crvenim rumenilom / Meso narandžasto |
| Orašivanje | Samooplodna sorta (ne zahteva oprašivača) |
| Podloga | Džanarika (sa posrednikom ili bez) – obezbeđuje dobro ukorenjavanje i otpornost |

Sadnica Kajsije Kečkemetska Ruža je kasna ova sorta kajsije poreklom iz Madjarske. Plodovi su joj srednje krupni,okruglasti,asimetricni (kada se odbaci kostica,dobiju se dve nejednake polovine). Pokozica je zuta ili svetlonarandzasta,sa rumenilom koje dobije osuncana strana ploda.

Sve sadnice su zdrave i spremne za sadnju, sa garancijom na sortu.'),
  ('sadnice-kajsije-novosadska-rodna', '**Sadnice Kajsije Novosadska Rodna** – kratak pregled osobina, uslova gajenja i saveta za sadnju, da lakše odlučite da li je prava za vaš vrt.

**Sadnice Kajsije Novosadska Rodna – Bogat Prinos, Krupni Plodovi i Domaći Šampion za Rakiju**

Novosadska Rodna je jedna od najcenjenijih i najpouzdanijih domaćih sorti kajsije, stvorena na Poljoprivrednom fakultetu u Novom Sadu. Kao što joj i samo ime kaže, ističe se naglašenom i redovnom rodnošću, zato spada u omiljeni izbor voćara širom regiona.

Ova ova sorta spaja najbolje osobine moderne voćarske proizvodnje: krupne i atraktivne plodove, visoku otpornost i vrhunski kvalitet mesa. Zbog velikog sadržaja šećera i izražene arome, Novosadska Rodna je neprikosnovena za pečenje vrhunske rakije kajsijevače, ali i za pravljenje džemova, kompota i svežu potrošnju.

**Zašto Odabrati Sadnice Novosadske Rodne?**

• **Izuzetna i Redovna Rodnost:** Rađa redovno i mnogo i stabilno svake godine, rano stupa na rod i brzo vraća uloženu investiciju.
• **Krupni i Sočni Plodovi:** Plodovi su krupni (60–70 g), ovalnog oblika, sa svetlonarandžastom pokožicom i lepim rumenilom na sunčanoj strani.
• **Vrhunska Sorta za Rakiju i Preradu:** Meso je narandžasto, sočno, slatko-nakiselo i vrlo aromatično, sa visokim procentom suve materije i šećera.
• **Samooplodna Sorta:** Ne zahteva oprašivače u blizini – daje vrhunske prinose i kada se posadi kao pojedinačno stablo u dvorištu.
• **Lako Odvajanje Koštice:** Meso se sa lakoćom odvaja od koštice, dok je jezgra u koštici slatka i upotrebljiva.

**Karakteristike Sorte i Uzgoja**

| Podatak | Opis |
| Vreme Zrevanja | Druga polovina jula (srednje kasna sorta) |
| Težina Ploda | 60 g – 70 g |
| Boja Ploda i Mesa | Narandžasta sa crvenim rumenilom / Meso narandžasto, sočno i čvrsto |
| Oprašivanje | Samooplodna (samoplodna) |
| Podloga | Džanarika (sa posrednikom ili bez) – obezbeđuje stabilnost, jak koren i dugovečnost |

## Sadnice Kajsije Novosadska Rodna

• **Osunčani i Ocediti Tereni:** Birajte osunčana mesta zaklonjena od jakih vetrova, na zemljištima gde nema zadržavanja ležeće vode.
• **Priprema Sadne Rupe:** Iskopajte prostranu rupu, koren pre sadnje blago osvežite skraćivanjem žila, pa zemlju pomešajte sa humusom ili dobro pregorelim stajnjakom.
• **Rezidba po Sadnji:** Nakon sadnje sadnicu skratiti na željenu visinu (obično 70–80 cm) radi formiranja pravilne i provetrene krunice.

Kako samo ime kaze, ova ova voćka kajsije vodi poreklo iz Madjarske. Plodovi su joj krupni, okruglasti, u nijansi zute, narandzaste i crvene boje, sa pegicama. Meso je slatko nakiselo, socno, izrazite arome, tamnocrvene boje. Cveta kasno, a sazreva tokom jula. Radja obilno i redovno. Stablo je bujno do izrazito bujno. Otporna je na niske temperature i mrazeve,ali osetljiva na apopleksiju (susenje stabla). Kao podlogu preporucujemo Dzanariku.

Sve sadnice su zdrave i spremne za sadnju, sa garancijom na sortu.'),
  ('sadnice-dunje-hemus', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Sadnice Dunje Hemus** je izbor koji se godinama pokazao dobro kod naših kupaca.

**Sadnice Dunje Hemus (Hemus) – Bugarska Krupnoplodna Sorta, Vrhunska Aroma i Otpornost na Bolesti**

Dunja Hemus je jedna od najcenjenijih i najtraženijih bugarskih sorti dunje, nastala ukrštanjem sorti Pazardžijska i Leskovačka. Prepoznatljiva po vrlo krupnim plodovima, blagom ukusu i rano-jesenjem zrenju, Hemus spada u odličan izbor kako za svežu potroConsumption, tako i za industrijsku preradu u sokove, džemove, kompot i vrhunsku voćnu rakiju dunjevaču.

Zbog svoje visoke otpornosti na nepovoljne vremenske uslove i smanjene osetljivosti na štetočine i bolesti u poređenju sa drugim sortama, Hemus je naročito zahvalna za gajenje u našim klimatskim uslovima.

**Zašto Odabrati Sadnice Dunje Hemus?**

• **Naročito Krupni Plodovi:** Plodovi su krupni do vrlo krupni (400–500 g, pa i više), kruškastog do limunastog oblika.
• **Blag i Prijatan Ukus:** Meso ploda je svetložuto, sočno, krhko, umereno kiselkasto i vrlo aromatično, sa manje kamenih ćelija.
• **Rano Stupanje na Rod:** Sadnice brzo prorode i donose redovne, bogate prinose svake godine.
• **Odlična Sorta za Preradu i Rakiju:** Zbog visoke aromatičnosti i dobrog sadržaja šećera, daje rakiju vrhunskog kvaliteta i intenzivnog mirisa.
• **Dobra Otpornost:** Pokazuje dobru otpornost na niske zimske temperature i uobičajene patogene dunje.

**Karakteristike Sorte i Uzgoja**

| Podatak | Opis |
| Vreme Zrevanja | Druga polovina septembra / početak oktobra (srednje rana sorta) |
| Težina Ploda | 400 g – 500 g |
| Boja Ploda i Mesa | Limunžuta do zlatnožuta / Meso svetložuto, fino i sočno |
| Oprašivanje | Samooplodna (za maksimalan rod preporučuje se oprašivač poput Leskovačke ili Trijumf) |
| Podloga | Dunja MA / BA29 (za stabilan rast i ujednačenu bujnost) |

Sadnice Dunje Hemus je jedna od najperspektivnijih sorti dunja. Nastala je u Bugarskoj u institutu za voćarstvo u Plovdinu. Široko se gaji u Bugarskoj , Turskoj a sve više osvaja i Srbiju.

Stablo ove dunje je bujno i jako, dostiže i do 5 metara u visinu, koren je jak i čvrst. Letorasti jaki i dugi, krošnja je dobro obrasla listom. List veliki tamno zelen na licu , na naličju srebrnje boje i maljav, pokožica jaka i debela, dobro podnosi žegu i temperature.

Sve sadnice su zdrave i spremne za sadnju, sa garancijom na sortu.'),
  ('sadnice-dunje-trijumf', '**Sadnice Dunje Trijumf** spada među sadnice koje kupci najčešće biraju kada žele proverenu sortu i siguran rod.

**Sadnice Dunje Trijumf (Triumph) – Bugarska Krupnoplodna Sorta, Izuzetna Aroma i Siguran Prinos**

Dunja Trijumf je vodeća bugarska ova voćka dunje nastala ukrštanjem sorti Pazardžijska i Čačanska rodna. Prepoznatljiva po svojim posebno krupnim, kruškastim plodovima i intenzivnom mirisu, Trijumf važi za pravi izbor za sve koji žele visok prinos i vrhunski kvalitet ploda.

Zbog visokog sadržaja šećera, sočnosti i bogate arome, vrlo je tražena u preradi za pečenje rakije dunjevače, spremanje slatka, kompota i džemova. Odlično uspeva u našim klimatskim uslovima i pokazuje dobru otpornost na niske zimske temperature.

**Zašto Odabrati Sadnice Dunje Trijumf?**

• **Impresivna Veličina Ploda:** Formira posebno krupne plodove (400–500 g) pravilnog kruškasto-tupastog oblika sa glatkom pokožicom.
• **Intenzivna Aroma i Sočnost:** Meso je svetložuto, sočno, krhko i umereno kiselkasto, sa izraženo prijatnim mirisom koji se dugo zadržava.
• **Sam Vrh za Rakiju i Preradu:** Zbog velikog sadržaja suve materije i aroma, daje vrhunsku voćnu rakiju dunjevaču prepoznatljivog buketa.
• **Redovna i Obilna Rodnost:** Rano stupa na rod i svake godine stabilno nagrađuje bogatom berbom.
• **Odličan Oprašivač:** Pored toga što obilno rađa, odličan je oprašivač za druge sorte dunja (poput Leskovačke i Hemus).

**Karakteristike Sorte i Uzgoja**

| Osobina | Vrednost |
| Vreme Zrevanja | Druga polovina oktobra (srednje kasna sorta) |
| Težina Ploda | 400 g – 500 g |
| Boja Ploda i Mesa | Zlatnožuta pokožica / Meso svetložuto, prhko i sočno |
| Oprašivanje | Djelimično samooplodna (preporučuje se sadnja uz sorte Leskovačka, Vranjska ili Hemus radi maksimalnog roda) |
| Podloga | Dunja MA / BA29 (obezbeđuje dobro ukorenjavanje i stabilnu bujnost) |

**Sadnice Dunje Trijumf je novija bugarska ova voćka, stvorena u Plovdivu, ukrštanjem Pazardžijske sa Češkom dunjom. Sazreva 7-10 dana posle Leskovačke i spade u grupu poznih sorti koji produžavaju sezonu berbe dunje. Plod je krupan, mase oko 300 g.**

'),
  ('sadnice-dunje-leskovacke', 'U nastavku je sve što treba da znate o sadnici **Sadnice Dunje Leskovačke** – od izgleda i kvaliteta do sadnje i nege.

**Sadnice Leskovačke Dunje – Neprikosnoveni Domaći Klasik, Najmirisniji Plodovi i Br. 1 za Rakiju**

Leskovačka dunja je najpoznatija, najraširenija i najcenjenija autohtona ova voćka dunje na našim prostorima. Sa razlogom nosi titulu kraljice domaćih voćnjaka – decenijama važi za zlatni standard po pitanju arome, prhkog mesa i neprikosnovenog kvaliteta preradotvina.

Ova sorta je prvi i nezaobilazan izbor svakog voćara za pečenje vrhunske voćne rakije dunjevače, ali i za pripremu domaćeg slatka, kompota, džemova i kitnkeza (ira). Karakteriše je stabilnim prinosima, odličnom adaptabilnošću na naše podneblje i plodovima čiji miris osvežava čitavu prostoriju.

**Zašto Odabrati Sadnice Leskovačke Dunje?**

• **Apsolutni Lider za Rakiju i Preradu:** Plodovi bogati šećerom, suvom materijom i specifičnim eteričnim uljima daju rakiju najviše kategorije i čuvene jesenje poslastice.
• **Prepoznatljiv Jabukasti Oblik:** Plodovi su krupni do srednje krupni (300–400 g), okruglasto-jabukasti, sa ravnom ili blago rebrastom zlatnožutom pokožicom.
• **Neprikosnovena Aroma i Meso:** Meso je svetložuto, prhko, sočno, umereno kiselkasto i posebno mirisno.
• **Redovna i Obilna Rodnost:** Rano stupa na rod, cveta umereno kasno (čime uglavnom izbegava rane mrazeve) i svake godine obilno rađa.
• **Odlična Skladišna Svojstva:** Plodovi se dobro čuvaju u hladnim prostorijama i podrumima sve do kasne zime.

**Karakteristike Sorte i Uzgoja**

| Osobina | Vrednost |
| Vreme Zrevanja | Druga polovina oktobra (oktobar) |
| Težina Ploda | 300 g – 400 g |
| Boja Ploda i Mesa | Zlatnožuta pokožica sa finim maljama / Meso svetložuto, sočno i prhko |
| Oprašivanje | Djelimično samooplodna (za maksimalan rod preporučuje se sadnja uz sortu Vranjska ili Hemus) |
| Podloga | Dunja MA / BA29 (za stabilan rast, dobru kompatibilnost i bujnost) |

Sadnice Dunje Leskovačke je domaca ova voćka,dominantna u Vojvodini i dolinama Velike,Juzne i Zapadne Morave.U narodu je zovu dunjom,dok vranjsku cesto zovu dunjac.Njeni plodovi ove sorte su krupni,okruglasti,jabucasti,rebrasti ili ravni,izuzetnog mirisa.

Sve sadnice su zdrave i spremne za sadnju, sa garancijom na sortu.'),
  ('sadnice-mini-visnje', 'U nastavku je sve što treba da znate o sadnici **Sadnice Mini Višnje** – od izgleda i kvaliteta do sadnje i nege.

Mini Višnja ili Patuljasta Višnja – Sadnice mini višnje su nezamenljiv ukras naših vrtova i terasa zbog svoje vrlo ukrasne forme. Mogu se saditi i u većim saksijama.

Dostižu visinu od oko 1,5m i širinu krošnje od oko 1m. Lake su za održavanje, rezidbu i oblikovanje.

Plod sadnice mini višnje je krupan, okruglastog oblika, tamno crvene boje. Sok je zatvorene rubin boje. Ništa ne zaostaje po kvalitetu od klasičnih sadnica višnje.

Vreme zrenja je polovina jula.

Podloga sadnica mini sadnica višnje je magriva.

Za savet oko izbora sorte, oprašivača ili sadnje slobodno nas pozovite – rado pomažemo.'),
  ('sadnice-crvenolisne-mini-breskve', 'U nastavku je sve što treba da znate o sadnici **Sadnice Crvenolisne Mini Breskve** – od izgleda i kvaliteta do sadnje i nege.

**Sadnice Crvenolisne Mini Breskve (Prunus persica „Bonfire“ / „Crimson Bonfire“) – Egzotičan Ukras Terasa i Vrtova sa Slatkim Plodovima**

Crvenolisna mini (patuljasta) breskva je jedna od najimpresivnijih i najatraktivnijih ukrasno-voćnih vrsta. Prepoznatljiva je po svojim tamnoljubičastim do bordo-crvenim listovima koji zadržavaju mešavinu jarkih crvenih tonova tokom cele sezone, dajući svakom prostoru egzotičan i luksuzan izgled.

Zbog svog prirodno patuljastog rasta, ova breskva je savršen izbor za sadnju u saksijama i žardinjerama na terasama i balkonima, ali i u malim dvorištima i alpinetumima. Pored neprikosnovene estetske vrednosti i raskošnog prolećnog cvetanja u roze nijansama, na kasno leto donosi i ukusne, sočne plodove breskve.

**Zašto Odabrati Sadnice Crvenolisne Mini Breskve?**

• **Jedinstven Crveni List:** Intenzivno bordo-crveno lišće pravi fantastičan vizuelni kontrast u odnosu na klasično zelenilo u bašti.
• **Patuljasti Rast i Kompaktnost:** Raste do svega 1–1.5 m visine, formirajući prirodno gustu i loptastu krunicu bez potrebe za teškim orezivanjem.
• **Savršena za Saksije i Balkone:** Posebno uspešno napreduje u saksijama na terasama, balkonima, ulaznim prilazima i popločanim dvorištima.
• **Raskošno Prolećno Cvetanje:** U rano proleće stablo je u potpunosti prekriveno gustim, jarkoroze cvetovima koji izgledaju očaravajuće.
• **Slatki Domaći Plodovi:** Sazreva krajem leta i donosi plodove umerene veličine, sočnog mesa i prijatnog slatkog ukusa.

**Karakteristike Biljke i Uzgoja**

| Svojstvo | Vrednost |
| Vreme Zrevanja Ploda | Druga polovina avgusta / septembar |
| Visina Rasta | 1 m – 1.5 m (patuljasto stablo) |
| Boja Lišća i Cvetova | Bordo-crvena do tamnoljubičasta / Cvetovi jarkoroze |
| Oprašivanje | Samooplodna vrsta (ne zahteva drugu biljku u blizini radi roda) |
| Zemljište | Rastresito, hranljivo i dobro drenažno zemljište |

• Sadnice Crvenolisne Mini Breskve
• **Sunčana Pozicija:** Posadite je na najosunčanijem mestu – što više direktnog sunca dobija, to će bordo-crvena boja lista biti intenzivnija i sjajnija.
• **Sadnja u Saksijama:** Birajte dublje saksije (zapremine 15–30 litara) sa obaveznim rupama na dnu i slojem šljunka ili keramzita za dobru drenažu.
• **Nega i Prezimljavanje:** Redovno zalivajte tokom letnjih vrućina (naročito primerke u saksijama). Posebno je otporna na mraz i bez problema prezimljava na otvorenom.

Mini breskva obrazuje ukrasnu biljku jednog metra visine. Pogodna je za sadnju u vrtovima i u većim saksijama na terasama. Plodovi su krupni, 150 g, lepo obojeni, žutog mesa. Vreme zrenja: Prva polovina avgusta.

Za savet oko izbora sorte, oprašivača ili sadnje slobodno nas pozovite – rado pomažemo.'),
  ('sadnice-stubaste-tresnje', 'U nastavku je sve što treba da znate o sadnici **Sadnice Stubaste Trešnje** – od izgleda i kvaliteta do sadnje i nege.

## Karakteristike:

Stubaste trešnje sazrevaju u junu. Pogodne su za obradu jer im visina u punoj rodnosti ne prelazi 2 metra. Plodovi su jarko crvene boje, sočnog ukusa,srednje veličine i rađaju redovno, a kvalitetom i ukusom ništa ne zaostaju za klasičnim voćnim sadnicama, bilo koje sorte klasične trešnje.

Mogu da se gaje u vrtovima pojedinačno, ili u vidu aleje na okućnicama, u saksijama ili manjim dvorištima. Sadnice stubaste trešnje se sade na rastojanju od 0,5 do 1 metar jedna od druge, a između redova prored je od 0,8 do 1,2 metra.

Ovoj sorti ne trebaju oprašivači, samooplodne su sorte trešnje. Stablo raste pravo sa vrlo malim bočnim izdancima. Pre sadnje voćnih sadnica nikako ne bi trbalo skraćivati vrh.

Voćnu sadnicu potopiti u vodu 1-2 sata, da se koren dobro navlazi. Pripremiti rupu veličine 30×30 cm. U nju postaviti sadnicu, tako da kalemljeno mesto bude obavezno 3cm iznad nivoa zemlje. Oko korena dobro nagaziti usitnjenu zemlju. Obavezno bogato zaliti jer je najkritičnije da sadnica ostane bez vode upravo u trenutku sadnje.

'),
  ('sadnice-stubaste-jabuke', '**Sadnice Stubaste Jabuke** – kratak pregled osobina, uslova gajenja i saveta za sadnju, da lakše odlučite da li je prava za vaš vrt.

**Stubasto voće,odnosno stubaste sadnice su novonastale voćne vrste koje se odlikuju vrlo lepe stubaste forme krune. Plodovi su odličnog ukusa i krupnoće. Ne zahtevaju veliko održavanje u pogledu orezivanja i zaštite.**

Sade se na rastojanju od 0,5m u redu pa naviše. Mnogi od njih naprave zeleni zid. Mogu narasti i preko 6m visine ali svako ih može pustiti da narastu do željene visine tako što će ih posle par godina orezati na željenu visinu (obično oko 2m). Mogu se saditi na otvorenom (napolju) ili u saksijama. Sadnice ne izmrzavaju.

Sadnice šaljemo kurirskom službom širom Srbije, a za veće količine odobravamo popust.'),
  ('sadnice-stubaste-kruske', 'U nastavku je sve što treba da znate o sadnici **Sadnice Stubaste Kruške** – od izgleda i kvaliteta do sadnje i nege.

Stubaste kruške se gaje u vrtovima, pojedinačno, ili posađene u saksijama na terasama, žardinjerama ili na skučenim prostorima, dvorištima ili baštama jer se na malom prostoru može posaditi veliki broj sadnica.

Bujnost sadnice ove stubaste voćke je velika pa dostižu visinu od 1.2 do 1.5 metara. Plodovi su srednje krupnoće, žute boje, a kvalitetom i ukusom ništa ne zaostaju za klasičnim voćnim sadnicama, bilo koje sorte klasične kruške. Sadnice se sade na rastojanju od 0,5 do 1 metar jedna od druge, a između redova prored je od 0,8 do 1,2 metra.

Voćnu sadnicu potopiti u vodu 1-2 sata, da se koren dobro navlazi. Pripremiti rupu velicine 30×30 cm. U nju postaviti sadnicu, tako da kalemljeno mesto bude obavezno 3cm iznad nivoa zemlje. Oko korena dobro nagaziti usitnjenu zemlju. Obavezno bogato zaliti jer je najkritičnije da sadnica ostane bez vode upravo u trenutku sadnje.

'),
  ('sadnica-tresnje-stela', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Sadnica Tresnje Stela** je izbor koji se godinama pokazao dobro kod naših kupaca.

## Sadnica Trešnje Stela – Pouzdana Samooplodna Sorta i Univerzalni Oprašivač

**Sadnice trešnje Stela (Stella)** iz **Rasadnik Zlatna Sadnica** predstavljaju jednu od najpoznatijih i najzahvalnijih sorti trešnje u svetu, cenjenu kako u komercijalnim zasadima, tako i u kućnim voćnjacima i na okućnicama. Poreklom iz Kanade, Stela je poznata kao **prva samooplodna ova sorta trešnje** — što znači da joj nije potreban oprašivač da bi redovno i bogato rađala, pa se može saditi i pojedinačno u dvorištu ili u jednosortnim zasadima. Pored toga, zahvaljujući bogatom i dobrom polenu, Stela je ujedno i **univerzalni oprašivač** za brojne druge sorte trešnje (uključujući Kordiju i Reginu).

Stela sazreva srednje kasno — obično **sredinom juna** (oko 17–20 dana posle Burlata). Stablo je srednje bujno do bujno, rano prorodi i rađa redovno i veoma obilno. Plodovi su krupni (prosečne mase oko 7–9 grama), izduženo-srcastog oblika, sa sjajnom tamnocrvenom do zagasitokarmin pokožicom kad potpuno sazri. Meso je tamnocrveno, srednje čvrsto, umereno hrskavo, posebno sočno i prijatnog slatko-nakiselog ukusa, pogodno kako za svežu potrošnju, tako i za preradu.

## Tabela osobina

| Svojstvo | Vrednost |
| Naziv sorte | Stela (Stella) |
| Poreklo | Kanada (Summerland) |
| Vreme zrenja | Sredina juna (srednje kasna sorta) |
| Krupnoća i oblik ploda | Krupan (7–9 g), srcastog do izduženo-srcastog oblika |
| Boja pokožice | Sjajna, tamnocrvena do zagasitokarmin u punoj zrelosti |
| Meso i ukus | Tamnocrveno, srednje čvrsto, umereno hrskavo, veoma sočno, slatko-nakiselo |
| Bujnost i rodnost | Srednje bujno do bujno stablo; rano prorodi i rađa redovno i obilno |
| Oplodnja | Samooplodna (ne zahteva oprašivača) i univerzalni oprašivač za druge sorte |
| Namena | Sveža potrošnja, domaća prerada, komercijalni zasadi i okućnice |

## Preporučeni razmaci sadnje i uzgojni oblici

| Uzgojni oblik | Razmak sadnje | Napomena za zasade |
| Kotlasta kruna (vaza) | 5,00 × 4,00 m | Odlična osvetljenost krošnje i laka berba |
| Poboljšana piramida | 5,00 × 4,50 m | Tradicionalan uzgoj za snažnije podloge (magriva, divlja trešnja) |
| Vitko vreteno | 4,00 × 2,50 m | Intenzivniji zasadi uz redovnu rezidbu radi krupnoće ploda |

Voćne sadnice trešnje,sorte ”Stela”poreklom je iz Kanade. Stela je bujna ova sorta,jako dobre plodnosti. Samooplodna je. Plod je vrlo krupan,srcastog oblika. Pokožica je tanka, sjajna, zagasitokarmin boje. Meso je srednje čvrsto, umereno rskavo, sočno, prijatnog ukusa. Kao ova voćka tresnje Stela spade u odlicne oprasivace. Veliki je broj sorti koje Stela odlično oprasuje pa je zato dosta trazena sorta tresnje. Stela sazreva polovinom juna meseca. Stela je odlična stona ova sorta koja rano prorodi i redovno i bogato rađa. Podloga na kojoj se kalemi Stela su: magriva I divlja trešnja.

Sadnice šaljemo kurirskom službom širom Srbije, a za veće količine odobravamo popust.'),
  ('sadnica-tresnje-kordija', '**Sadnica Trešnje Kordija** spada među sadnice koje kupci najčešće biraju kada žele proverenu sortu i siguran rod.

## Sadnica Trešnje Kordija – Kvalitetna Kasna Sorta Izuzetne Čvrstine i Krupnoće

**Sadnice trešnje Kordija (Kordia)** iz **Rasadnik Zlatna Sadnica** namenjene su voćarima i ljubiteljima voća koji traže vrhunski kvalitet ploda, sigurnu berbu i visok komercijalni potencijal. Poreklom iz Češke, ova sorta se ubraja među najcenjenije kasne sorte trešnje zahvaljujući krupnim, sjajnim plodovima tamnobordo do tamnocrvene boje, izrazito čvrstom i hrskavom mesu, uz to i dobroj otpornosti na pucanje pokožice usled padavina.

Kordija sazreva kasno — obično u drugoj polovini juna i početkom jula (u zavisnosti od lokaliteta i vremenskih uslova). Plodovi su krupni, srcolikog oblika, sa dugačkom peteljkom koja olakšava berbu, dok je meso čvrsto, sočno i slatko-nakiselo, sa odličnim balansom arome. Zbog čvrstine plodova dobro podnosi transport i plasman na tržište, a podjednako je zahvalna i za kućne voćnjake. Pošto je samobesplodna ova sorta, za dobro zametanje plodova potrebno je u zasadu imati odgovarajuće oprašivače, kao što su **Regina**, **Stela** ili **Burlat**.

## Sorta u brojevima

| Podatak | Opis |
| Naziv sorte | Kordija (Kordia) |
| Vreme zrenja | Kasno (druga polovina juna – početak jula, zavisno od lokaliteta) |
| Krupnoća i oblik ploda | Krupan do vrlo krupan, srcolik, na dugoj peteljci |
| Boja pokožice | Tamnocrvena do tamnobordo, sjajna |
| Meso i ukus | Čvrsto, hrskavo, sočno, slatko-nakiselo, prijatne arome |
| Otpornost na pucanje | Vrlo dobra otpornost na pucanje pokožice usled kiše |
| Oprašivanje | Zahteva oprašivače (npr. Regina, Stela, Burlat) |
| Namena | Sveža potrošnja, komercijalni zasadi, transport i okućnice |

## Preporučeni razmaci sadnje i uzgojni oblici

| Uzgojni oblik | Razmak sadnje | Napomena za zasade |
| Kotlasta kruna (vaza) | 5,00 × 4,00 m | Dobra osunčanost i lakša nega krošnje |
| Poboljšana piramida | 5,00 × 4,50 m | Klasičan oblik za stabilno stablo |
| Vitko vreteno | 4,00 × 2,50 m | Gušća sadnja za intenzivnije zasade |

Sadnice Trešnje Kordija je srednjeg do kasnog vremena cvetanja, sa cvetovima blago osetljivim na prolećne mrazeve u odnosu na druge sorte istog vremena cvetanja. Plod je krupan sa vrlo dugačkom peteljkom, tamne burgundsko crvene boje pokožice i sa mesom iste boje, odličnog ukusa i arome. Veoma dobro podnosi niske temperature. Umereno tolerantna prema pucanju plodova.

'),
  ('sadnice-tresnje-burlat', '**Sadnice Trešnje Burlat** spada među sadnice koje kupci najčešće biraju kada žele proverenu sortu i siguran rod.

**Sadnice Trešnje Burlat (Burlat) – Prvi Sladak Zalogaj Proleća i Najtraženija Rana Sorta**

Trešnja Burlat je apsolutni gospodar ranog prolećnog zrenja i najpopularnija rana ova sorta trešnje na našim prostorima. Prepoznatljiva po svojim krupnim, tamno-crvenim plodovima, sočnom mesu i naročito slatkom ukusu, ova ova voćka označava zvaničan početak sezone svežeg voća.

Zbog svog ranog dospeda, Burlat uspešno izbegava napad trešnjine muve (crvljivost plodova), što omogućava dobijanje potpuno zdravih i čistih plodova uz minimalnu upotrebu zaštitnih sredstava. Izuzetan je izbor kako za porodična dvorišta i bašte, tako i za komercijalne voćnjake jer na tržištu uvek postiže najvišu cenu kao prva trešnja u ponudi.

**Zašto Odabrati Sadnice Trešnje Burlat?**

• **Rano Zrevanje bez Crva:** Sazreva u drugoj polovini maja, pre nego što se pojavi trešnjina muva, pa su plodovi ove sorte prirodno zdravi i bez crva.
• **Krupni i Atraktivni Plodovi:** Plodovi su krupni (7–8 g), srcoliki, tamnocrvene do bordo boje, sjajni i jako privlačni na pogled.
• **Izvanredan Sladak Ukus:** Meso ploda je čvrsto, sočno, slatko i naročito aromatično.
• **Visoka i Redovna Rodnost:** Rano stupa na rod, cveta rano i svake godine bogato rađa.
• **Vrhunska Cena na Tržištu:** Kao prva krupna trešnja u sezoni, Burlat uvek ima najbolju prođu i najvišu otkupnu cenu.

**Karakteristike Sorte i Uzgoja**

| Svojstvo | Vrednost |
| Vreme Zrevanja | Druga polovina maja (krajem II nedelje trešanja) |
| Težina Ploda | 7 g – 8.5 g |
| Boja Ploda | Tamnocrvena do bordo-crna u punoj zrelosti |
| Orašivanje | Samosterilna sorta (zahteva oprašivače poput sorte Van, Hedelfingenska, Lambert ili Lapins) |
| Podloga | Divlja trešnja (za bujnija stabla) ili Magriva/Gisela 5 (za gušću sadnju i lakšu berbu) |

Sadnice Trešnje Burlat sazreva u drugoj polovini maja. Plod je srednje krupan do krupan sa prosečnom masom 7gr, okruglasto-srcolikog oblika, čvrsti, sočni, slatko nakiseli. Stablo je srednje bujnosti otporno na mraz, sušu, ranim zrenjem izbegava crvljivost. Rano prorodi i rađa redovno i bogato, omiljena zbog atraktivnih plodova, koji se lako unovčavaju. Jedna od najboljih ranih sorti. Kao kod većine trešanja treba joj oprašivač.

Sve sadnice su zdrave i spremne za sadnju, sa garancijom na sortu.'),
  ('sadnica-tresnje-regina', '**Sadnica Trešnje Regina** spada među sadnice koje kupci najčešće biraju kada žele proverenu sortu i siguran rod.

## Sadnica Trešnje Regina – Pouzdana Kasna Sorta Odlične Čvrstine i Dugog Čuvanja

**Sadnice trešnje Regina** iz **Rasadnik Zlatna Sadnica** namenjene su voćarima i ljubiteljima voća koji traže sigurnu, kasnu sortu trešnje krupnog i čvrstog ploda, naročito pogodnu za duže čuvanje, transport i plasman na tržište, ali i za kućne voćnjake. Poreklom iz Nemačke (Jork/Altenlandes), Regina se u savremenom trešnjarstvu jako ceni jer sazreva kasnije od većine poznatih sorti, produžavajući sezonu berbe i smanjujući rizik od oštećenja usled ranijih letnjih padavina.

Regina sazreva kasno — obično **krajem juna i početkom jula** (često oko 7–10 dana posle Burlata, a u mnogim rejonima i u sličnom ili nešto kasnijem terminu u odnosu na Kordiju, zavisno od lokaliteta i podloge). Drvo je umereno bujno do bujno, dobro razgranato i rodno, sa dobrom otpornošću na pucanje plodova usled kiše. Plodovi su krupni do vrlo krupni (često oko 8–10 g), okruglasto-srcastog oblika, sa sjajnom tamnocrvenom do tamnobordo pokožicom kad potpuno sazri. Meso je čvrsto, hrskavo, sočno i slatko-nakiselo, prijatnog ukusa. Kao samobesplodna ova voćka, za dobro zametanje plodova zahteva odgovarajuće oprašivače u blizini (npr. **Kordija**, **Stela**, **Burlat** ili druge sorte koje se poklapaju u cvetanju).

## Tabela osobina

| Svojstvo | Vrednost |
| Naziv sorte | Regina |
| Poreklo | Nemačka |
| Vreme zrenja | Kasno (kraj juna – početak jula, zavisno od lokaliteta) |
| Krupnoća i oblik ploda | Krupan do vrlo krupan (oko 8–10 g), okruglasto-srcastog oblika |
| Boja pokožice | Sjajna, tamnocrvena do tamnobordo u punoj zrelosti |
| Meso i ukus | Čvrsto, hrskavo, sočno, slatko-nakiselo, dobre arome |
| Otpornost na pucanje | Dobra otpornost na pucanje pokožice usled padavina |
| Oplodnja | Samobesplodna (potrebni oprašivači, npr. Kordija, Stela, Burlat) |
| Namena | Sveža potrošnja, transport, duže čuvanje, komercijalni zasadi i okućnice |

## Preporučeni razmaci sadnje i uzgojni oblici

| Uzgojni oblik | Razmak sadnje | Napomena za zasade |
| Kotlasta kruna (vaza) | 5,00 × 4,00 m | Dobra osunčanost plodova i lakša berba |
| Poboljšana piramida | 5,00 × 4,50 m | Pogodan oblik za klasične zasade i bujnije podloge |
| Vitko vreteno | 4,00 × 2,50 m | Intenzivniji uzgoj uz redovnu rezidbu i dobru osvetljenost |

Vocne sadnice tresnje sorte Regina je poreklom iz Nemacke. Regina je novija ova sorta koja je tržišno sve zastupljenija među komercijalnim sortama tamno-crvene trešnje. Regina dobro podnosi zimske mrazeve i tolerantna je prema hladnijim vremenskim uslovima sa većom količinom padavina. Plod je krupan, čvrst, jako dobrog ukusa i otporan je na pucanje. Sorta je kasnog vremena cvetanja i sazrevanja. Samobesplodna je. Podloga na kojoj se kalemi tresnja Regina su: magriva, divlja tresnja, gizela 6 i kolt.

Sadnice šaljemo kurirskom službom širom Srbije, a za veće količine odobravamo popust.'),
  ('sadnice-tuja-smaragd-1m', 'U nastavku je sve što treba da znate o sadnici **Sadnice Tuja Smaragd 1m** – od izgleda i kvaliteta do sadnje i nege.

Trenutna visina Sadnice Tuja Smaragd 1m plus saksija. Trenutna visina kod isporuke je cca 100 cm

U ponudi trogodišnje Sadnice Tuja Smaragd 1m (kupaste smaragdne tuje) proizvedene i odgajene u saksiji. Visina kod isporuke od 100 cm plus saksija. U pitanju je najkvalitetnija ova sorta tuje za nase podneblje. Odlična kako za samostalnu sadnju tako i u grupacijama, živim ogradama. Sadnice Tuje Smaragd možete odgajati sa istim uspehom i u zemlji, bašti, vrtu kao i u žardinjerama, saksijama, posudama.

**Tuja smaragd- Thuja Smaragd**je piramidalno valjkasti četinar, koji možete uzgajati u većim saksijama, u vidu žive ograde ili u samostalnoj i grupnoj sadnji u okviru vrtova. Uz adekvatnu negu možete očekivati brz porast sadnica. Boja ljuspastih četina je sveže zelena. Može da poraste do 3-5m visine i 1m širine. Dobro podnosi korektivno orezivanje i bez problema, možete da joj održavate željenu visinu, a u uz malo više iskusva i vremena možete napraviti jako lepe i definisane oblike. Ukoliko se sadi za živu ogradu, razdaljina izmedju dve sadnice varira od 70 cm pa do 1,2 metra u zavisnosti, koji efekat želite postići.

'),
  ('sadnice-sljive-stenlej', 'U nastavku je sve što treba da znate o sadnici **Sadnice Šljive Stenlej** – od izgleda i kvaliteta do sadnje i nege.

## Sadnice Šljive Stenlej – Kraljica naših voćnjaka

Ako tražite proveren kvalitet i sigurnost u rodu, **Sadnice Šljive Stenlej** su decenijama prvi izbor domaćih domaćina. Naš R**asadnik Mango** nudi vam vrhunski sadni materijal koji garantuje zdrav i snažan koren, spreman za brz napredak u vašem voćnjaku.

## Zašto odabrati Stenlej?

Kada su u pitanju **stenlej šljive**, njihova popularnost nije slučajna. Glavne **šljiva stenlej karakteristike** uključuju izrazitu otpornost na bolesti (naročito na šarku šljive), redovnu prinos i plodove koji su krupni, tamnoplavi i jako sočni.

Mnogi se pitaju da li je bolja **šljiva stenlej za rakiju** ili za konzumaciju? Odgovor je – za sve! Zbog visokog sadržaja šećera, daje vrhunsku rakiju, ali je nezamenljiva i za sušenje, džemove ili svežu prodaju.

## Saveti za uspešan uzgoj

• **Vreme sadnje:** Stručnjaci se slažu da je **sadnja šljive u jesen** najbolja opcija jer omogućava korenu da se stabilizuje pre prolećne vegetacije.
• **Proces:** Pravilna **šljiva stenlej sadnja** podrazumeva dobro pripremljeno zemljište i adekvatan razmak, čime osiguravate dugovečnost stabla.
• **Iskustva:** Kada se analiziraju **šljiva stenlej iskustva** sa terena, korisnici ističu da ova ova sorta „prašta“ sitne greške u održavanju, što je čini idealnom za početnike.

## Poručite kvalitetne sadnice

Naš **rasadnik Zlatna Sadnica** se trudi da vrhunske **sljive sadnice** budu dostupne svima. Kada se u obzir uzmu kvalitet i prinos koji dobijate, **šljiva stenlej cena** u našoj ponudi spada u jednu od najisplativijih investicija u poljoprivredi danas.

Ova ova sorta, američkog porekla, po mišljenju mnogih, najbolja je ova voćka šljiva koja se uzgaja na našim prostorima, a ipak manje je zastupljena u šljivicima, u odnosu na požegaču i naročito čačanske sorte – rodnu, lepoticu, najbolju i ranu.

Voćne sadnice šljive, sorte “Stenlej” je poreklom iz SAD. Zahteva redovnu i oštru rezidbu. Sazreva krajem avgusta. Plod je krupan, sladunjavog ukusa i osrednjeg kvaliteta. Dobro podnosi transport. Plodovi se mogu koristiti za potrošnju u svežem stanju, smrzavanje sušenje i preradu u rakiju i druge proizvode. U nasoj zemlji ima dosta zasada sa sljivom Stenlej.

Sadnice šaljemo kurirskom službom širom Srbije, a za veće količine odobravamo popust.'),
  ('sadnice-sljive-ruska-dzanarika', '**Sadnice Šljive Ruska Džanarika** – kratak pregled osobina, uslova gajenja i saveta za sadnju, da lakše odlučite da li je prava za vaš vrt.

Ova sorta šljiva spada u najrodnije sorte šljiva. Ima plodove srednje krupnoće, žute boje, a kada su zreli dobijaju blago crvenu boju. Meso je žuto sa dosta soka i šećera. Ima veliku prinos i do 100 kg po stablu, pa se zbog tih osobina koristi se za pripremu rakije i kao sirovina u industiji. Otporna je na bolesi i štetočine. Rano prorodi i svake godine rađa. Dobro podnosi sušu i mrazeve. Rađa podjednako na svim granama i to u grozdovima i pojedinačno.

Sadnice šaljemo kurirskom službom širom Srbije, a za veće količine odobravamo popust.'),
  ('sadnice-sljive-grose-felicija', '**Sadnice Šljive Grose Felicija** spada među sadnice koje kupci najčešće biraju kada žele proverenu sortu i siguran rod.

Sadnice Šljive Grose Felicija je poreklom iz Italije, i kao što i samo ime kaže radja jako krupne plodove. Plod može imati težinu i oko 150g.

Meso ploda je zeleno-žute boje, čvrsto i sočno. Pokožica je tamno plava. Odlična je za upotrebu u svežem stanju, ali i za proizvodnju rakije. Zri polovinom septembra. Tražena je zbog svoje impozantne veličine ali dobre otpornosti na niske temperature i pozne mrazeve.

Sorta italijanskog porekla. Plod je vrlo krupan, spada u sorte sa najkrupnijim plodom. Boja ploda je plavoljubičasta, meso je žute boje, čvrsto i vrlo ukusno. Stona je ova sorta. Sazreva kasno (desetak dana posle Stenleja). Nova ova voćka na našem području.

Postiže veoma visoku cenu. Veoma je privlačnog izgleda. Nešto je osetljivija na moniliju ploda, ali uz redovnu zaštitu nema nikakvih problema. Prednosti ove šljive su visoka rodnost, visoka cena i velika otoprnost na prolećne mrazeve.

Sadnice Šljive Grose Felicija je novija sorta kod nas. Poreklom je iz Italije. Naročito je krupnog ploda ( do 150 grama). Grose Felicija je odlična kao konzumna šljiva a moze da se koristi i za pripremu rakije. Sazreva polovinom Septembra. Postiže vrlo visoku cenu.

Veoma je privlačnog izgleda. Nešto je osetljivija na moniliju ploda, ali uz redovnu zaštitu nema nikakvih problema. Prednosti ove šljive su visoka rodnost, visoka cena i velika otoprnost na prolećne mrazeve.

## Ukratko o sorti

Kada se bira **najkrupnija šljiva** za savremene zasade, Sadnice Šljive Grose Felicija (često tražena i kao **šljiva-grose-felicija**) zauzima visoko mesto na listi prioriteta. Ova italijanska sorta postala je vrlo popularna zbog impresivne veličine ploda, koji neretko dostiže i preko 80–100 grama.

Analizirajući **Grose felicija sljiva karakteristike**, uočava se da je plod ovalan, tamnoplave boje sa izraženim pepeljkom. Iako se na mrežama često pretražuje **Grose felicija sljiva forum** kako bi se čula direktna **Grose felicija sljiva iskustva**, stručnjaci potvrđuju da je meso ploda čvrsto, sočno i slatko-kiselkastog ukusa. Mnogi se pitaju da li je **Grose felicija za rakiju** dobar izbor; iako se primarno sadi kao konzumna (stona) ova sorta zbog svoje krupnoće, njen visok sadržaj soka omogućava i preradu u solidan destilat.

Kvalitetne Sadnice Šljive Grose Felicija su osnova svakog uspešnog voćnjaka, a Sadnice Šljive Grose Felicija na tržištu sadnog materijala obično opravdava kasniji prinos i potražnju na pijacama. U poređenju sa sličnim sortama, gde se često pominju **Sljiva prezident karakteristike**, **Felicija šljiva** se izdvaja nešto kasnijim vremenom zrenja, što je čini odličnom za produžetak sezone prodaje.

Bilo da vas zanima **šljiva** za hobi uzgoj ili komercijalnu proizvodnju, ovaj varijitet je sinonim za vizuelno najatraktivniji plod u voćnjaku.

Za savet oko izbora sorte, oprašivača ili sadnje slobodno nas pozovite – rado pomažemo.'),
  ('sadnice-sljive-crvena-ranka', 'U nastavku je sve što treba da znate o sadnici **Sadnice Šljive Crvena Ranka** – od izgleda i kvaliteta do sadnje i nege.

Sadnice šljive crvena ranka je naša najstarija, najznačajnija i najrasprostranjenija rakijska ova voćka šljive. Spada među najbolje i najrodnije autohtone sorte. U narodu je poznata i kao darosavka, ranovača, šumadinka, crvenjača, drenovka… Ona je Srpska kraljica šljiva. Ukoliko nameravate da podignete voćnjak šljiva i želite budući rod da „pretočite“ u rakiju, za sadnju odaberite „kraljicu“.

Sve sadnice su zdrave i spremne za sadnju, sa garancijom na sortu.'),
  ('sadnice-sljive-cacanska-rodna', '**Sadnice Šljive Čačanska Rodna** spada među sadnice koje kupci najčešće biraju kada žele proverenu sortu i siguran rod.

Drvo je srednjebujno. Krošnja je srednje gustine, piramidalna do široko piramidalna pod teretom plodova.

Skeletne grane, kod nepravilnog formiranja krune, imaju oštar ugao, zato se lako očenjuju, ali su vrlo elastične i retko se lome pod teretom plodova.

Dobro su garnirane rodnim pupoljcima. Rađa na jednogodišnjim grančicama. Zbog velikog potencijala rodnosti obavezna je jaka rezidba.

## Čačanska rodna: Sve što treba da znate o uzgoju

**Čačanska rodna** decenijama važi za jednu od najomiljenijih sorti na našim prostorima, pre svega zbog svoje svestranosti i visokog kvaliteta ploda. Ukoliko planirate podizanje zasada, važno je da se dobro analiziraju sve **Čačanska rodna karakteristike** kako biste izvukli maksimum iz svog voćnjaka.

## Planiranje i Sadnja

Kada se nabave vrhunske **sadnice šljive Čačanska rodna**, prvi korak je pravilna priprema terena. Sama **Cacanska rodna sadnja** zahteva osunčane položaje i dobro drenirano zemljište. Jedna od najčešćih nedoumica uzgajivača je **sadnja sljiva cacanska rodna razmak**; savetujemo standardni razmak od $4 \times 3$ ili $4 \times 4$ metra, zavisno od podloge i mehanizacije koju koristite, kako bi krošnje imale dovoljno svetlosti.

## Prinos i Upotreba

Ova ova sorta nije slučajno dobila ime – naročito je plodna. Kada je u pitanju **Cacanska rodna prinos po stablu**, on u punoj rodnosti može dostići i preko 30–40 kg, pod uslovom da se primenjuju adekvatne agrotehničke mere.

Plod je bogat šećerom, zbog čega je **sljiva cacanska rodna za rakiju** jedan od prvih izbora domaćih proizvođača. Daje aromatičnu i kvalitetnu rakiju, ali je podjednako dobra i za sušenje ili stonu upotrebu.

## Poređenje sa drugim sortama

Iako su **sadnice sljiva cacanska lepotica** i jako tražene (posebno zbog krupnoće ploda i ranijeg zrenja), Čačanska rodna ostaje neprikosnovena kada je u pitanju ukupan sadržaj šećera i pogodnost za preradu.

Sadnice šaljemo kurirskom službom širom Srbije, a za veće količine odobravamo popust.'),
  ('sadnice-sljive-cacanska-lepotica', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Sadnice Šljive Čačanska Lepotica** je izbor koji se godinama pokazao dobro kod naših kupaca.

## Sadnice šljive Čačanska lepotica – rana domaća sorta krupnih plodova

Sadnice Šljive Čačanska Lepotica (Prunus domestica) je jedna od najcenjenijih i najpopularnijih ranih sorti šljive, stvorena u Institutu za voćarstvo u Čačku. Zahvaljujući ranom vremenu zrenja, redovnoj i obilnoj rodnosti i visokom kvalitetu plodova, ova sorta je podjednako tražena za savremene voćnjake i za porodična dvorišta.

Plodovi su krupni (najčešće oko 35–45 g), jajasti do okruglo-jajasti, tamnoplave boje sa izraženim pepeljkom. Meso je žućkastozeleno, čvrsto, sočno i jako ukusno – skladnog slatko-nakiselog odnosa, pri čemu se koštica lako odvaja od mesa. Odlična je za svežu potrošnju, ali i za rakiju, džemove, slatko i sušenje.

## Zašto izabrati šljivu Čačanska lepotica?

• **Rano vreme zrenja:** Stiže za berbu već krajem juna ili početkom jula, kada na tržištu još nema velike ponude šljiva.
• **Samooplodnost i redovan rod:** Potpuno je samooplodna i rađa redovno i mnogo i redovno svake godine (uz odgovarajuću rezidbu i negu).
• **Odličan kvalitet i transportabilnost:** Čvrsti i krupni plodovi dobro podnose berbu, manipulaciju i prevoz.
• **Dobra prilagodljivost:** Uspeva u različitim proizvodnim rejonima i dobro podnosi zimske mrazeve.

## Osnovne karakteristike sadnice

| Podatak | Opis |
| Vrsta i sorta | Šljiva – Čačanska lepotica (Prunus domestica) |
| Vreme zrenja | Kraj juna – prva polovina jula (rana sorta) |
| Prvi rod | 2. – 3. godina nakon sadnje |
| Krupnoća ploda | 35 – 45 g (krupni, tamnoplavi plodovi sa pepeljkom) |
| Odvajanje koštice | Lako se odvaja od mesa ploda |
| Preporučeni razmak sadnje | 2,5 – 3,5 m u redu × 4 – 5 m međuredno (zavisno od podloge i uzgojnog oblika) |
| Položaj i zemljište | Sunčani položaji; plodno, rastresito i dobro drenirano zemljište (bez zadržavanja vode) |
| Oprašivanje | Samooplodna sorta (dodatni oprašivači nisu neophodni, ali mogu poboljšati ujednačenost prinosa) |

## Saveti za sadnju i održavanje

Sadnice šljive Čačanska lepotica najbolje je saditi u jesen (od opadanja lišća do pojave jakih mrazeva) ili u rano proleće. Prilikom sadnje važno je da spojno mesto (kalem) ostane iznad površine zemlje i da sadnica dobije dovoljno vode za dobro ukorenjavanje. Redovna zimska i zelena rezidba pomaže u održavanju prozračne krune, krupnoće plodova i zdravlja stabla, dok preventivna zaštita u ključnim fazama razvoja čuva plodove od truleži i bolesti.

'),
  ('sadnice-kardinal-breskve', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Sadnice Kardinal Breskve** je izbor koji se godinama pokazao dobro kod naših kupaca.

**Sadnice Breskve Kardinal (Cardinal) – Krupni, Sočni Plodovi i Prvoklasna Rana Berba**

Sadnice Kardinal Breskve je jedna od najpoznatijih i najcenjenijih ranih sorti breskve, naročito omiljena među voćarima i ljubiteljima osvežavajućeg letnjeg voća. Prepoznatljiva po atraktivnim, intenzivno crvenim plodovima i sočnom žutom mesu, ova ova sorta pruža savršen spoj lepote, bogatog ukusa i rane berbe.

Sazreva u prvoj polovini jula, u vreme kada je potražnja za svežim voćem na vrhuncu, što je čini posebno profitabilnom za komercijalni uzgoj, ali i dragocenim ukrasom svakog porodičnog voćnjaka.

**Zašto Odabrati Sadnice Breskve Kardinal?**

• **Atraktivan Izgled Ploda:** Plodovi su krupni do srednje krupni (150–200 g), okrugli, sa prelepim rumenilom koje prekriva većinu površine ploda.
• **Izvanredan Osvežavajući Ukus:** Meso je žuto, čvrsto, naročito sočno, slatko sa blagim osvežavajućim kiselinama i prepoznatljivom aromom.
• **Rano Stupanje na Rod:** Sadnice brzo prorode i daju stabilne, obilne prinose svake godine.
• **Visoka Tržišna Vrednost:** Zbog ranog dospeda i odlične transportabilnosti, Kardinal uvek brzo pronalazi put do kupaca.
• **Otpornost na Transport:** Plodovi su dovoljno čvrsti da dobro podnose berbu, pakovanje i prevoz do krajnjeg potrošača.

**Karakteristike Sorte i Uzgoja**

| Svojstvo | Vrednost |
| Vreme Zrevanja | Prva polovina jula (oko mesec dana pre sorte Redhaven) |
| Težina Ploda | 150 g – 200 g |
| Boja Ploda i Mesa | Žuta osnova sa intenzivno crvenim pokrovom / Meso žute boje |
| Orašivanje | Samooplodna sorta (ne zahteva oprašivače u blizini) |
| Podloga | Vinogradska breskva (obezbeđuje odličnu kompatibilnost i bujnost) |

Voćne sadnice breskve,sorte”Kardinal”poreklom je iz SAD.Sorta je nastala u Dzordziji.Kardinal je rana ova sorta i sazreva 19 dana pre sorte Red Heven. Drvo je male bujnosti i cveta srednje rano.Srednje bogato rađa.Koštica se delimično odvaja od mesa i ima tendenciju pucanja.Plod je srednje krupan do krupan sa izrazenom bradavicom,pokožica je žućkasta,obojena crvenom bojom u vidu sitnih i isprekidanih pruga po celom plodu.Stablo je osetljivo na niske zimske temperature I na tafrinu.Zbog osetljivosti na mrazeve gaji se u toplijim krajevima.Ima slabije klijav polen i oscilacije u rodu, pa je treba gajiti u mešovitom zasadu sa drugim sortama.U takvim zasadima ova voćka breskve Kardinal ce imati obilan rod.Podloga na kojoj se kalemi Kardinal je vinogradarska breskva.

'),
  ('sadnice-vinogradarske-breskve', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Sadnice Vinogradarske Breskve** je izbor koji se godinama pokazao dobro kod naših kupaca.

Posebno stara ova sorta breskve,koja se nekalemi,vec se proizvodi iz košturkva(semena).Breskva je ukusna(slatka).

Za razliku od kalemnjenih breskvi,ova breskva ima dost vecu nutritivnu vrednost,jer ima dosta više puta minerala i vitamina od kalemljene.

Takode dale ko je otpornija na bolesti i šugu i nije joj potrebno nikakvo prskanje.Takode od njih može da se pravi vrlo kvalitetan dzem.

## Sadnice Vinogradarske Breskve

'),
  ('sadnice-breskve-red-heven', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Sadnice Breskve Red Heven** je izbor koji se godinama pokazao dobro kod naših kupaca.

Voćne sadnice **Breskve Redheven** potiču iz SAD.

Poznat je širom sveta kao jedna od najboljih sorti breskve.

Red-Haven je najzastupljenija ova sorta svih vremena svuda u svetu.Ukrštanje (Halehaven x Kalhaven) je izvršeno u Mičigenu 1940 godine.Neposredno po uvođenju u proizvodnju postala je standard u pogledu otpornosti na niske temperature i kvalitet ploda.Kod nas na nasem podneblju ova voćka breskve Red Heven se odlicno pokazala i ima je dosta zasadjeno.

Iz godine u godinu sve veca je potraznja za Red Hevenom I ostalim sortama Hevena. Plod je srednje krupan do krupan,okrugao,pokožica srednje maljava, intenzivno žuta,a sa sunčane strane jarko crvene boje.Koštica se odvaja od mesa kad sazri.Vreme zrenja je kraj jula i početak avgusta.Dobro podnosi transport,pogodna je za stonu potrošnju i industrijsku preradu.Drvo je umereno bujno.Osetljiva je na:lisne vaši,breskvinog savijača i tafrinu.Ima obilnu prinos,često prerodi pa je obavezno proredjivanje plodova.Najpogodnija je za gajenje u oblastima sa hladnijom klimom.Dobro podnosi hladnoću tokom zime.Podloga na koju se kalemi je vinogradarska breskva.

Sadnice šaljemo kurirskom službom širom Srbije, a za veće količine odobravamo popust.'),
  ('sadnice-ukrasni-glog', 'U nastavku je sve što treba da znate o sadnici **Sadnice Ukrasnog Gloga** – od izgleda i kvaliteta do sadnje i nege.

Crataegus laevigata paul s scarlet ili crveno cvetni glog je jako atraktivan srednji lišćar u fazi cvetanja do šest metara visine. Reč je o srednjem lišćaru ili listopadnom grmu ovalne, guste krošnje( širine četiri metra i više).

Sadnice Ukrasnog Gloga – Listovi su sitni, rasečeni na tri do pet delova, nejednako nazubljeni, sa donje strane svetlo plavkasto zeleni a sa gornje strane što se tiče tipa zemljišta, ali ne podnosi suvišnu vodu. Dobro podnosi orezivanje i aero zagadjenje.

Sadnice šaljemo kurirskom službom širom Srbije, a za veće količine odobravamo popust.'),
  ('sadnice-pitomi-kesten', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Sadnice Pitomi Kesten** je izbor koji se godinama pokazao dobro kod naših kupaca.

## U novije vreme kultivisanjem dobile su se forme kestena koje se koriste za proizvodnju plodova. Pitomi kesten daje velike plodove, a neke forme mogu dati i plod veličine jajeta. Biljka produkuje obilje lisne mase i veliku koršnju koja može dati čak i nekoliko stotina kilograma ploda.

## Sadnice Pitomi Kesten samoniklo raste u južnoj Evropi, a kod nas se može naći kao šumska biljka. Oblik krošnje, kao i veličina listova dosta podsećaju na hrast, a to je zato što pripada istoj porodici kao hrast i bukva.

Sadnice Pitomi Kesten je acidofilna biljka, odnosno **zahteva kiselo zemljište**, te je za njegov uzgoj brdski predeo u Šumadiji povoljniji od Vojvodine. **Reč je o vrlo otpornoj biljci,**pogodnoj za uzgoj u različitim uslovima.

Sadnice Pitomi Kesten ne napadaju invazivne štetočine koje mogu uzrokovati oštećenja na listovima ili plodovima. Pošto se ova biljka gaji u vrtu sa ciljem da se pored dekorativnosti mogu koristiti i plodovi ove sorte, onda se mere zaštite moraju uskladiti sa organskim principima.**Za zaštitu mogu se koristiti** Vegard i Cerealis ili King bo i Trejner od aprila do septembra. Mogu se primenjivati stimulatori poput Rganika i Ekstrasola ili bakterija od maja do septembra.**Kao prihranu najbolje je koristiti** Slavol ili Unistart, i to u aprilu, maju i julu.

Sadnice šaljemo kurirskom službom širom Srbije, a za veće količine odobravamo popust.'),
  ('sadnice-zlatni-evonimus', 'U nastavku je sve što treba da znate o sadnici **Sadnice Zlatni Evonimus** – od izgleda i kvaliteta do sadnje i nege.

**Sadnice Zlatni Evonimus**

**Sadnice Zlatni Evonimus (Euonymus japonicus „Aureomarginatus“) – Zlatno-Zeleni Sjaj i Zvezda Svake Bašte**

Zlatni evonimus (japanska kurika) je jedan od najdramatičnijih i najzahvalnijih zimzelenih grmova za dekoraciju eksterijera. Prepoznatljiv je po svojim sjajnim, kožastim listovima čije je središte tamnozeleno, a obod obrubljen jarko žutom, zlatnom bojom. Ova biljka unosi svetlost, živost i kolorit u vrt tokom cele godine, ne gubeći svoju lepotu ni pod snegom.

Bilo da ga gajite kao pojedinačni ukrasni grm, u saksijama na terasi, ili od njega formirate upečatljivu nisku živu ogradu i borduru, zlatni evonimus je nenadmašan izbor za stvaranje vizuelnog kontrasta.

**Zašto Odabrati Sadnice Zlatnog Evonimusa?**

• **Zlatno Zelenilo Tokom Cele Godine:** Zimzelena vrsta koja zadržava svoje sjajne, šarene listove i tokom najhladnijih zimskih meseci.
• **Univerzalna Primena:** Savršen za niske žive ograde, bordure pored staza, alpinetume (kamenjare), pa čak i za sadnju u ukrasnim saksijama i žardinjerama.
• **Izuzetna Otpornost:** Vrlo dobro podnosi gradske uslove, zagađen vazduh, oštre zimske mrazeve i skromnije tipove zemljišta.
• **Lako Oblikovanje:** Veoma dobro podnosi orezivanje – možete ga formirati u kugle, kocke ili održavati željenu visinu bordure.
• **Svetlost u Senovitim Uglovima:** Svojom zlatnom bojom efikasno „rozbija“ monotoniju i osvetljava tamnije delove dvorišta.

**Karakteristike Biljke i Uzgoja**

| Svojstvo | Vrednost |
| Visina Rasta | 1 m – 1.5 m (lako se održava na manjoj visini orezivanjem) |
| Položaj | Sunce do polusenka (na sunčanom mestu žuta boja lista je najintenzivnija) |
| Rastojanje za Borduru/Ogradu | 30 cm – 40 cm (3 sadnice po dužnom metru) |
| Zemljište | Skromnih zahteva, uspeva na gotovo svim tipovima dobro drenažnog zemljišta |
| Orezivanje | Po potrebi u proleće i kasno leto radi zgušnjavanja i održavanja forme |

Evonimus fortunei

Zimzeleni polupuzavi grm visine do 40 cm i širine do 80 cm. Gusto pokriva tle. Listovi eliptični, tamnozeleni. Biljka bez posebnih zahteva. Uspeva na suncu i u senci. Dobro podnosi gradske uslove. Može da se orezuje. Pojedinačna sadnja na manjim površinama i u žardinjerama. Sadnja u obliku fleka u perenjacima (cvetnjacima), na grobovima, atrijumima i pod drvećem.

'),
  ('sadnice-mini-nektarine', 'U nastavku je sve što treba da znate o sadnici **Sadnice Mini Nektarine** – od izgleda i kvaliteta do sadnje i nege.

## Sadnice Mini Nektarine sorte Nana ima plod bez dlačica. Raste kao i Bonanca. Plodovi su blistavo crveni i žutog mesa. Prelepog su ukusa i vizuelnog izgleda. Vreme zrenja mini nektarine je sredinom jula meseca. Podloga na kojoj se kalemi mini nektarina je vinogradarska breskva.

'),
  ('sadnice-drena', '**Sadnice Drena** spada među sadnice koje kupci najčešće biraju kada žele proverenu sortu i siguran rod.

Sadnice Drena (Cornus mas), pripada porodici Cornaceae ili drenova. Poznat je i po nazivima drenjina, bila svibovina, crveni drijenak, drenak, drenić, drenjula, drinika, drenovina, rumeni dren, šupaljka.

Vrsta Cornus alba raste u gradskim sredinama. Iako kod nas za sada **ne postoji intenzivno gajenje**drena, na tržištu se nalazi širok spektar različitih proizvoda i prerađevina dobijenih od njegovog ploda.

## Samonikli grm koji raste svuda

Sadnice Drena je listopadni grm ili niže drvo, visine do 6 m, zaobljene i guste krošnje. Mlade grančice su zelenosmeđe boje i blago dlakave. Listovi su jajasti i stoje nasuprot dugim, izvučenim vrhovima. Cvetovi drena su žuti i pojavljuju se **pre listanja**, sabrani u štitaste cvasti. Dren cveta u februaru i martu.

Može da raste **svuda**, ali je najviše zastupljen na suvim, sunčanim i kamenitim stranama svetlih listopadnih šuma u zajednici s drugim grmljem i šibljem. Dren može biti rasprostranjen i na 1.300 m nadmorske visine. Plod je duguljasta koštunica, crvene boje, prijatnog, kiselkastog ukusa, a dozreva početkom jeseni. Beru se zreli plodovi ove sorte i kora drveta, koja se suši na suncu ili umerenoj toploti.

**Prinos**samoniklog drena, u prirodi, je oko **10 kg**po biljci, ali savremenim istraživanjima u oplemenjavanju i selekciji, stvoreni su kultivari drena čiji je prinos 20-50 kg po biljci. Na površini od jednog hektara, uz 750-2.400 biljaka, to iznosi oko 20.000-25.000 t/ha. Vrlo je **otporan**na bolesti i štetočine, pa je odličan za ekološko gajenje.

## Idealan za eko uzgoj i daje obilne prinose

Razmnožavanje je najuspešnije kada se obavi **kalemljenjem**,na spavajući pupoljak, krajem jula i početkom avgusta. Moguće je razmnožavati ga i položenicama kada pupoljci nabubre, što se radi krajem marta i početkom aprila, ali i tokom jeseni.

Dren ima veliku **hortikulturnu ulogu**. Zbog svog zanimljivog izgleda on traje kroz više sezona u godini. Već u kasnu zimu i rano proleće (od februara do aprila), dren počinje da cveta, pre drugih biljaka, pa njegovi zlatnožuti cvetovi pružaju očaravajući prizor. Krajem leta i početkom jeseni, na mesto cvetova dolaze zreli, crveni plodovi ove sorte, koji imaju i estetsku vrednost.

Jesenja boja listova nije naročito zanimljiva. Dren se može saditi samostalno, u grupama, kao zaštita od vetra, živica, za sprečavanje erozije, ali i kao granica između imanja. Zbog izrazite sposobnosti za prilagođavanje i skromnih zahteva za rast, na manjim površinama vrste Cornus mogu da postanu **invazivne**, tako da je potrebno **obratiti pažnju**na njihovo širenje.

## Ulje, zamena za kafu i čaj od drena

Plod i kora se piju kao čaj, kao lek protiv bolesti creva i groznice, protiv proliva. Od zrelih plodova priprema se ukusan pekmez, voćni sok i vino. Od plodova drena peče se rakija. Od semenki se može dobiti vrlo mala količina jestivog ulja. Pržene, a zatim i mlevene semenke mogu da se koriste kao zamena za kafu.

U svetu trenutno pokušavaju da popularizuju upotrebu i konuzmaciju drena zbog njegovog **povoljnog uticaja**na zdravlje i visoke prehrambene vrednosti. Plodovi drena sadrže veliku količinu **antioksidanasa**koji stvaraju zaštitu od štetnih slobodnih radikala. Oni su povezani s nižom učestalošću i nivoom smrtnosti koju uzrokuju tumori i bolesti srca. Antocijani, iz plodova, imaju antioksidaciona i **protivupalna svojstva**. Dren, i, sadrži i šećere, sluz, organske kiseline, pektine. Veoma je bogat izvor **vitamina C**, pa u zavisnosti od genotipa i porekla, može da sadrži i do dva puta veću količinu tog vitamina od npr. ploda narandže.

## Bogat izvor zdravlja

Za pripremu džema je potrebno: 2 kg plodova drena, 0,5 kg šećera. Zrele plodove drena treba oprati, staviti u široku posudu i zagrevati na laganoj vatri dok ne omekšaju i odvoje se od koštice. Dobijenu masu zatim treba ispasirati, a potom pomešati sa šećerom. Kuvati uz neprekidno mešanje do poželjne gustine. Čiste tegle najpre treba zagrejati, pa u njih sipati džem dok je još vruć. Otvorene tegle s džemom ostavimo da odstoje jedan dan, a drugog dana ih zatvaramo dvostrukim celofanom.

**Sok od drena**priprema se od 1 kg plodova, 200 g šećera i 0,5 dcl vode. Plodove drena treba oprati i očistiti, preliti vodom i zagrevati na laganoj vatri. Kuvati još nekoliko minuta, nakon što smesa provri, a onda propasirati, dodati šećer i ponovo nastaviti kuvanje. U zagrejane flaše zatim treba uliti vrući sok, začepiti, umotati u krpe i ostaviti da se ohladi.

**Džem od drena**, kao lek za probavne probleme, priprema se od jednake količine plodova drena i šećera. Smesu je potrebno kuvati uz neprekidno mešanje 2 sata, drvenom kašikom, pa potom sipati u zagrejane tegle.

**Drvo drena**, zbog njegove tvrde i teške strukture, može da posluži za razne namene. Može biti iskorišćeno za izradu merdevina, delove za alat i ostale proizvode načinjene od drveta. Zbog svog ranog cvetanja dren je odlična paša za pčele koje već tada polako počinju da izlaze na otvoreno.

'),
  ('hortenzija', '**Sadnice Hortenzije** – kratak pregled osobina, uslova gajenja i saveta za sadnju, da lakše odlučite da li je prava za vaš vrt.

Sadnice Hortenzije

**Hortenzija je biljka koja se može uzgajati u vrtovima ili zatvorenom prostoru bez mirisa.**Hortenzija je u kući ograničenog trajanja.

Ako dok miruje ostane na hladnom mestu i u saksiji cvetaće i sledeće godine.

Neki smatraju da potiče iz porodice kamenika (Caxifagaceae), a drugi da pripada porodici Hydrangeaceae.

Vrsta Hydrangea macorophylla uzgaja se za ukrašavanje domova.

Potice iz Japana, a donešena je u Evropu 1790.godine.

Cvetovi su pretešno sterilni i ne daju seme, ali stvaraju čarobne razbarušene loptice koje svako obožava.

Vrlo je otporna, ali brzo vene bez vode. Čim se zalije brzo se oporavi ali ne treba je često ostavljati suvu jer je to iscrpljuje i jednom se može desiti da se osuši.

Cvetovi Hortenzije su prirodno ruzičasti, ali ako se biljka zaliva sa aluminijum sulfatom, cvetovi primaju plave tonove. Ali ako se prestane zalivati aluminijum sulfatom cvetovi ponovo dobijaju ružičastu boju.

Postoje i potpuno beli varijeteti.

Najlepši su varijeti “Lace Cap”, skroz beli. Oni imaju spljoštene cvetne grude na kojima su spoljašnji cvetovi otvoreni dok su unutrašnji jos u pupoljku što biljci daje prelep čipkast izgled.

Hortenzije se obično prodaju u pupoljku, ali kad se već naslućuje boja. Biljka se sadu u vrtu, saksiji i koristi za rezan cvet.

'),
  ('sadnice-patuljaste-breskve', '**Sadnice Patuljaste Breskve** – kratak pregled osobina, uslova gajenja i saveta za sadnju, da lakše odlučite da li je prava za vaš vrt.

## Sadnice patuljaste breskve – kompaktno stablo za dvorište, terasu i saksiju

Sadnice Patuljaste Breskve (Prunus persica – patuljasta forma) savršeno je rešenje za sve koji žele ukusne, sočne i aromatične breskve, ali nemaju prostora za klasičan voćnjak. Zahvaljujući prirodno niskom rastu i zbijenoj kruni, ova sadnica odlično uspeva u manjim dvorištima, na terasama, balkonima i u većim saksijama ili žardinjerama.

Pored toga što daje dobre plodove već u **2. do 3. godini** nakon sadnje, patuljasta breskva u proleće privlači pažnju bogatim, dekorativnim cvetanjem, pa istovremeno ima i ukrasnu vrednost. Plodovi su srednje do krupne veličine, privlačne boje, slatkog i osvežavajućeg ukusa, odlični za svežu potrošnju.

## Zašto izabrati sadnice patuljaste breskve?

• **Idealna za ograničen prostor:** Kompaktna visina (najčešće oko 1,2–1,8 m) omogućava uzgoj u saksijama, žardinjerama i malim okućnicama.
• **Lakša berba i nega:** Sve grane i plodovi ove sorte su lako dostupni bez merdevina, što olakšava orezivanje, proređivanje plodova i branje.
• **Brzo stupanje u rod:** Prvi plodovi ove sorte se očekuju već 2–3 godine nakon sadnje uz pravilnu negu.
• **Dekorativan izgled:** Zbijena krošnja i bogato prolećno cvetanje lepo se uklapaju u uređenje dvorišta ili terase.

## Osnovne karakteristike sadnice

| Podatak | Opis |
| Vrsta sadnice | Patuljasta breskva (Prunus persica) |
| Visina biljke | Kompaktna (oko 1,2 – 1,8 m, zavisno od uzgoja i orezivanja) |
| Vreme zrenja | Jul – avgust (zavisno od sorte i mikrolokacije) |
| Prvi rod | 2. – 3. godina nakon sadnje |
| Plod | Srednje krupan do krupan, sočan, aromatičan, slatkog ukusa |
| Uzgoj u saksiji | Da (preporučena saksija/žardinjera zapremine minimum 30–50 l) |
| Razmak sadnje (na otvorenom) | 1,5 – 2 m u redu × 2,5 – 3 m međuredno |
| Položaj i zemljište | Potpuno sunčan položaj; plodno, rastresito i dobro drenirano zemljište |
| Oprašivanje | Uglavnom samooplodna (za ujednačeniji rod poželjno je sunčano i zaštićeno mesto) |

## Saveti za sadnju i održavanje sadnice patuljaste breskve

Patuljasta breskva se može saditi u jesen (nakon opadanja lišća) ili u rano proleće. Ako se sadi u saksiju ili veliku žardinjeru, na dno je obavezno staviti drenažni sloj (šljunak ili glinene granule) i koristiti kvalitetan supstrat sa dobrom propusnošću. Biljka zahteva puno sunca, redovno zalivanje tokom toplih i suvih dana (naročito u posudama, jer se supstrat brže suši), kao i prolećnu zaštitu i umereno orezivanje radi održavanja željenog oblika i krupnoće plodova.

Sadnice šaljemo kurirskom službom širom Srbije, a za veće količine odobravamo popust.'),
  ('crveni-hrast', '**Crveni Hrast** – kratak pregled osobina, uslova gajenja i saveta za sadnju, da lakše odlučite da li je prava za vaš vrt.

## Crveni Hrast (Quercus rubra)

## Crveni hrast (Quercus rubra) je listopadno drvo visine 30 – 45m, široko zaobljene krune i stabla prečnika do 1.5m.

Ova vrsta hrasta je jako otporna na niske temperature, posebno brzo raste, ima jaku izdanički snagu (50 cm godišnje).

Uspeva vrlo dobro i na siromašnim zemljištima, koja mogu biti i kisela, a naročito mu odgovaraju peskovito-ilovačasta.

Dobro podnosi senku i otporan je na aerozagađenja. Dostiže visinu do 45 metara, a prečnik debla i do 1.5 metra pa je pogodan za **pošumljavanje**.

Crveni hrast je ekonomski cenjena vrsta zbog kvalitetnog drveta.

'),
  ('sadnice-stalnoradjajuce-jagode', 'U nastavku je sve što treba da znate o sadnici **Sadnice Stalnorađajuće Jagode** – od izgleda i kvaliteta do sadnje i nege.

Stalnorađajuće (remontantne) jagode su sorte koje rađaju više puta tokom godine – od kasnog proleća pa sve do prvih mrazeva. Odlikuju se dugim periodom cvetanja i stalnim formiranjem plodova, pa su idealne za one koji žele sveže jagode tokom cele sezone.

**Osobine:**

• 🍓 **Period plodonošenja:** od maja do oktobra
• 🌞 **Položaj:** sunčano i polusenovito mesto
• 🌱 **Sadnja:** proleće ili jesen
• 💧 **Zalivanje:** redovno, naročito u sušnim periodima
• 🌾 **Razmak pri sadnji:** 25–30 cm između biljaka, 40–50 cm između redova
• 🌿 **Tip biljke:** višegodišnja, kompaktna, otporna na bolesti
• 🍯 **Plodovi:** krupni, sočni, izrazito aromatični i slatki

**Prednosti:**✅ Više berbi godišnje✅ Pogodne za uzgoj na otvorenom, u plastenicima i saksijama✅ Odlične za svežu potrošnju, kolače, džemove i zamrzavanje

**Napomena:**Za maksimalan prinos savetujemo redovno uklanjanje starog lišća i prihranjivanje tokom vegetacije.

Sigurno ste mnogo puta videli na televiziji kako u razvijenim zamljama uzgajaju jagode koje stižu u jesen i zapitali kako je to moguće.

To je izvodljivo sa stalnoradjajucim jagodama.

## Sadnice Stalnorađajuće Jagode – Slatki plodovi od proleća do prvih mrazeva

Da li želite da uživate u domaćim, mirisnim jagodama tokom celog leta, a ne samo u maju? Naše **Sadnice Stalnorađajuće Jagode** (poznate i kao mesečarke) omogućavaju vam berbu koja traje mesecima. Ove sorte su savršen izbor za bašte, ali i za uzgoj u saksijama na balkonima.

## Zašto odabrati naše sadnice?

Kada se razmatraju **sadnice jagoda cena** je često presudan faktor, ali bitan je i kvalitet korena. U našoj ponudi fokus je na zdravom sadnom materijalu:

• **Kontejnerske sadnice jagoda prodaja:** Naše sadnice dolaze u posebnim kontejnerima (čaurama), što znači da je koren zaštićen i spreman za stopostotni prijem bez obzira na doba godine.
• **Dugovečnost:** Ove jagode rađaju u više talasa, pružajući vam sveže plodove konstantno.

## Dostupnost i lokacije

Ponosni smo što naše proizvode možemo ponuditi kupcima širom zemlje. Ako vas zanima **prodaja sadnica jagoda Kruševac** i okolina su naše primarno područje gde nas možete posetiti i lično se uveriti u kvalitet. Pored toga, pokrivamo i druge regione, pa su naše **sadnice jagoda Čačak** i okolna mesta prepoznala kao pouzdan izbor za profesionalne zasade.

## Kako do sadnica?

Iako se često pretražuje pojam **stalnorađajuće jagode kupujemprodajem**, direktna kupovina iz proverenog rasadnika nudi vam garanciju sorte i stručnu podršku pri sadnji. Naša **sadnice jagoda cena** je prilagođena tržištu, bilo da uzimate par komada za hobi ili veće količine za ozbiljnu proizvodnju.

**Savet plus:** Stalnorađajuće jagode vole redovno prihranjivanje i sunčane pozicije. Uz malo pažnje, vaša prva berba će biti slađa nego ikada!

Jako ukusne i imaju divan miris. Odlične sorte stalnoradjajucih jagoda ako želite da pojedete po koju domaću jagodu kada nema da se kupi. **Stalnorađajuće jagode sazrevaju od sredine maja do prvih jesenjih mrazeva**. Imaju ukusne plodove sa dobro izbalansiranim odnosom šećera i kiselina predivne arome sa sjajnim mirisom. **Otporne na bolesti.** Sadnice stalnoradjajucih jagoda se sade u proleće ili krajem avgusta sve do oktobra. Stalnoradjajuce jagode se sade u baštama, vrtovima. Uspevaju posađene i na druge načine: u saksijama, u žardinjerama, na terasama i na bilo kom mestu gde ima sunca, zemlje i vode. Postupak sadnje stalnoradjajucih jagoda, prehrane i održavanja je isti kao kod uobičajenih sorti.

Sadnice šaljemo kurirskom službom širom Srbije, a za veće količine odobravamo popust.'),
  ('sadnice-sibirskog-bresta', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Sadnice Sibirskog Bresta** je izbor koji se godinama pokazao dobro kod naših kupaca.

**Sadnice Sibirskog Bresta – ulmus pumila** je vrsta drveta koji jako brzo raste i zato se veoma često sadi u vrtovima. Ukoliko želite brzorastuće drvo koje će vam napraviti hlad u vrtu, onda je ovo savršena vrsta za to. Dostiže visinu 10-20 m. Listovi su dugi, asimetrični i tokom jeseni menjaju boju od tamno zelene do žute. U ponudi su mlade sadnice visine 40-50 cm.

Sadnice Sibirskog Bresta

Za savet oko izbora sorte, oprašivača ili sadnje slobodno nas pozovite – rado pomažemo.'),
  ('ukrasna-jabuka-2', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Sadnice Ukrasna Jabuka** je izbor koji se godinama pokazao dobro kod naših kupaca.

**Ukrasna jabuka – malus floribunda** je najlepša u vreme cvetanja. Ima tamno roze cvetove koji ne mogu ostati neprimećeni tokom proleća. Kada ne cveta, ukras ove biljke je crvena boja lista. List bledi tokom letnjih meseci, pa dobija zelenu boju. Dostiže visinu 4-5 m. Plodovi se javljaju u avgustu i prava su atrakcija za ptice. U ponudi su sadnice u kontejneru visine 150-160 cm.

'),
  ('sadnice-kuglasta-katalpa', 'Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **Sadnica Kuglasta Katalpa** je izbor koji se godinama pokazao dobro kod naših kupaca.

Visina sadnice 2 metra, visina kalema 1.80 m

Sadnica Kuglasta Katalpa – Zanimljiva i atraktivna forma, pravilne kuglaste krošnje, raste 3,5-5m. Cveta tokom maja-juna. Cvetovi su trubičasti, belo-ružičasti u uspravnim cvastima, dugi do 20 cm. Listovi su krupni srcoliki. U našim uslovima otporna na niske temperature i mraz. Visina sadnice oko 2-3m.

Sadnica Kuglasta Katalpa – Najviše joj odgovaraju otvoreni položaji, najvećim delom dana izloženi suncu. Nije zahtevna po pitanju zemljišta dovoljno je da bude umereno vlažno do vlažno. U našim uslovima otporna na niske temperature i mraz. Pogodna je i za manje vrtove, kao soliterno stablo.

')
) as v(slug, description)
where p.slug = v.slug;

commit;
