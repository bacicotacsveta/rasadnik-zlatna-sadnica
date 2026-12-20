-- =====================================================================
-- Rasadnik Zlatna Sadnica — kategorija „Začinsko bilje" i 5 sadnica (po 350 din)
-- Nalepi CEO fajl u Supabase → SQL Editor → Run. Pokreće se POSLE schema.sql.
-- Bezbedno je pokrenuti više puta: kategorija i sadnice se upisuju po slug-u.
-- Slike: public/sadnice/<slug>.webp (nana-mojito, zalfija, origano, bosiljak, santolina).
-- =====================================================================
begin;

insert into public.categories as c (name, slug, description, image_url, parent_id, sort_order)
values
  ('Začinsko bilje', 'zacinsko-bilje', 'Sadnice nane, žalfije, origana, bosiljka i santoline — mirisno začinsko i lekovito bilje za baštu, terasu i saksiju.', '/sadnice/zalfija.webp', null, 11)
on conflict (slug) do update set name = excluded.name,
  description = coalesce(c.description, excluded.description),
  image_url = coalesce(c.image_url, excluded.image_url), sort_order = excluded.sort_order;

insert into public.plants as p (name, slug, description, category_id, price, sale_price, price_on_request, image_url, hover_image_url, gallery_urls, stock_status, is_active)
select v.name, v.slug, v.description, c.id, 350, null, false, '/sadnice/' || v.slug || '.webp', null, '{}', 'in_stock'::public.stock_status, true
from (values
  ('Nana Mojito', 'nana-mojito', '**Nana Mojito (Mentha × villosa ''Mojito'')** je sorta nane koja se koristi u čuvenom kubanskom koktelu mojito. Ima **blaži i slađi ukus** od obične pitome nane, bez oštrine mentola, pa je odlična za napitke, limunade, čaj i deserte.

Biljka je višegodišnja, brzo raste i svake godine se obnavlja iz korena. Listovi su krupni, mekani i jako mirisni – dovoljno je protrljati ih prstima da se oseti svež miris.

## Upotreba

• **Napici:** mojito, limunada, ledeni čaj, voda sa voćem.
• **Čaj:** sveži ili osušeni listovi, za smirenje stomaka i osveženje.
• **Kuhinja:** voćne salate, deserti, jogurt sosovi, jela od jagnjetine.

## Gde je posaditi

• **Položaj:** sunce ili polusenka; na jakom podnevnom suncu treba joj više vode.
• **Zemljište:** plodno i vlažno, ali ne natopljeno.
• **Saksija:** odlično uspeva u saksiji na terasi. Nana se jako širi podzemnim izdancima, pa je u bašti dobro posaditi je u ukopanu saksiju ili ograđenu leju.

## Nega

• Zalivajte redovno – nana ne voli da se zemlja potpuno osuši.
• Redovno berite vrhove: biljka se tako grana i daje više mekanih listova.
• Pred cvetanje listovi imaju najviše arome – tada je najbolje vreme za sušenje.
• Zimi nadzemni deo izmrzne, a u proleće biljka ponovo krene iz korena.

## Osnovni podaci

| Osobina | Vrednost |
| Latinski naziv | Mentha × villosa ''Mojito'' |
| Tip biljke | Višegodišnja zeljasta biljka |
| Visina | 40–60 cm |
| Položaj | Sunce do polusenka |
| Zalivanje | Redovno, voli vlagu |
| Otpornost | Otporna na mraz, obnavlja se iz korena |
| Upotreba | Koktel mojito, čaj, limunada, deserti |'),

  ('Žalfija', 'zalfija', '**Žalfija (Salvia officinalis)** je mirisna i lekovita biljka poreklom sa **Mediterana**, a raste i divlje na kamenitim padinama našeg primorja. Poznata je kao jedna od najstarijih lekovitih biljaka – njeno latinsko ime potiče od reči salvare, „spasiti, izlečiti".

Ovo je **višegodišnji polužbun** sivozelenih, baršunastih listova i ljubičastih cvetova koji se pojavljuju u maju i junu i privlače pčele. Jednom posađena, žalfija traje godinama.

## Upotreba

• **Čaj:** za grlo, desni i usnu duplju, kod prehlade i pojačanog znojenja.
• **Kuhinja:** uz meso, ribu, pečenja, paštu sa puterom i jela od pasulja.
• **Ukras:** lepo izgleda u kamenjaru, uz staze i u mediteranskim baštama.

## Gde je posaditi

• **Položaj:** puno sunce – što više sunca, to je aroma jača.
• **Zemljište:** propusno, peskovito ili kamenito, sa malo hranljivih materija. Ne podnosi zemlju u kojoj se zadržava voda.
• **Saksija:** uspeva i u saksiji, uz dobru drenažu na dnu.

## Nega

• Zaliva se umereno – žalfija dobro podnosi sušu, a od prevelike vlage koren truli.
• Ne traži đubrenje; u previše plodnoj zemlji gubi aromu.
• U proleće je prekratite za trećinu da bi ostala gusta i da ne bi odrvenela.
• Listovi se beru pred cvetanje i suše u hladu.

## Osnovni podaci

| Osobina | Vrednost |
| Latinski naziv | Salvia officinalis |
| Tip biljke | Višegodišnji polužbun |
| Visina | 40–70 cm |
| Cvetanje | Maj – jun, ljubičasti cvetovi |
| Položaj | Puno sunce |
| Zalivanje | Umereno, podnosi sušu |
| Otpornost | Otporna na mraz |'),

  ('Origano', 'origano', '**Origano (Origanum vulgare)**, kod nas poznat i kao **vranilova trava**, nezaobilazan je začin italijanske i grčke kuhinje. Bez njega nema prave pice, sosa od paradajza ni grčke salate.

Origano je **višegodišnja biljka** koja formira gust, nizak bokor sa sitnim mirisnim listovima. Leti cveta belim do ružičastim cvetovima koje obožavaju pčele i leptiri. Sveže ubran ima blaži ukus, a osušen postaje još aromatičniji.

## Upotreba

• **Kuhinja:** pica, testenine, paradajz sos, roštilj, pečeni krompir, salate.
• **Čaj:** tradicionalno se pije kod kašlja i prehlade.
• **Bašta:** odličan je pokrivač tla i medonosna biljka.

## Gde je posaditi

• **Položaj:** sunčan i topao.
• **Zemljište:** propusno i siromašnije; ne voli tešku i vlažnu zemlju.
• **Saksija:** odlično uspeva u saksiji ili žardinjeri na terasi.

## Nega

• Zaliva se umereno, tek kada se površina zemlje osuši.
• Ne treba ga đubriti – na siromašnoj zemlji je aroma najjača.
• Za sušenje se bere na početku cvetanja; grančice se vežu u snopiće i suše u hladu.
• Posle cvetanja prekratite bokor da bi se obnovio i ostao gust.

## Osnovni podaci

| Osobina | Vrednost |
| Latinski naziv | Origanum vulgare |
| Narodni naziv | Vranilova trava |
| Tip biljke | Višegodišnja zeljasta biljka |
| Visina | 30–50 cm |
| Cvetanje | Jul – septembar |
| Položaj | Puno sunce |
| Otpornost | Otporan na mraz i sušu |'),

  ('Bosiljak', 'bosiljak', '**Bosiljak (Ocimum basilicum)** je jedan od najomiljenijih začina i biljka sa posebnim mestom u srpskoj tradiciji – nekada se sadio uz svaku kuću, a i danas se koristi u običajima i za osveštanu vodicu.

U kuhinji je bosiljak **kralj mediteranskih jela**: daje svež, sladak i pomalo papreni ukus. Listovi su sjajni i mirisni, a biljka obrazuje lep, gust bokor koji ukrašava baštu i prozore.

## Upotreba

• **Kuhinja:** pesto, paradajz sos, pica, salata sa paradajzom i mocarelom, testenine.
• **Sveži listovi** dodaju se na kraju kuvanja, jer dugim kuvanjem gube aromu.
• **Kod kuće:** miris bosiljka tera komarce i muve, pa je čest u saksijama na prozoru.

## Gde ga posaditi

• **Položaj:** toplo i sunčano mesto, zaklonjeno od vetra.
• **Zemljište:** plodno, rastresito i umereno vlažno.
• **Saksija:** idealan je za saksiju na terasi ili prozoru.
• **Vreme sadnje:** napolje tek kada prođe opasnost od mraza (sredinom maja).

## Nega

• Zalivajte redovno, ujutru, u podnožje biljke – ne po listovima.
• **Otkidajte cvetne vrhove** čim se pojave: tako se biljka grana i daje više listova.
• Berite listove odozgo, iznad para listova, i bokor će biti sve gušći.
• Bosiljak je **jednogodišnja biljka** osetljiva na hladnoću – ne podnosi mraz.

## Osnovni podaci

| Osobina | Vrednost |
| Latinski naziv | Ocimum basilicum |
| Tip biljke | Jednogodišnja zeljasta biljka |
| Visina | 30–50 cm |
| Položaj | Sunčano i toplo |
| Zalivanje | Redovno |
| Otpornost | Ne podnosi mraz |
| Upotreba | Pesto, sosevi, salate, pica |'),

  ('Santolina', 'santolina', '**Santolina (Santolina chamaecyparissus)**, poznata i kao **pamučni zimzelen** ili sivi santolin, mirisni je **zimzeleni polužbun** poreklom sa Mediterana. Ima sitne, srebrnosive listove nalik koralu i jak, aromatičan miris koji podseća na kamilicu i ruzmarin.

Leti se prekrije mnoštvom okruglih, **žutih cvetova u obliku dugmića**, koji traju nedeljama. Zbog lepe boje lišća i skromnih zahteva santolina je jedna od najzahvalnijih biljaka za suve i sunčane delove dvorišta.

## Upotreba

• **Bašta:** niske žive ogradice, ivice staza i leja, kamenjari, mediteranske bašte.
• **Kontrast:** srebrnasto lišće lepo se slaže sa lavandom, žalfijom i ruzmarinom.
• **Kod kuće:** osušene grančice stavljaju se u ormare jer miris tera moljce.

## Gde je posaditi

• **Položaj:** puno sunce.
• **Zemljište:** propusno, peskovito ili kamenito; podnosi i siromašnu zemlju.
• **Saksija:** uspeva i u saksiji ili žardinjeri, uz dobru drenažu.

## Nega

• Zaliva se retko – santolina je **veoma otporna na sušu**, a od viška vode propada.
• Ne treba je đubriti.
• Posle cvetanja ošišajte ocvale cvetove, a u proleće prekratite biljku da ostane zbijena i okrugla.
• Dobro se oblikuje, pa je pogodna za niske ukrasne ogradice.

## Osnovni podaci

| Osobina | Vrednost |
| Latinski naziv | Santolina chamaecyparissus |
| Tip biljke | Zimzeleni polužbun |
| Visina | 30–50 cm |
| Cvetanje | Jun – avgust, žuti cvetovi |
| Položaj | Puno sunce |
| Zalivanje | Retko, otporna na sušu |
| Otpornost | Otporna na mraz |')
) as v(name, slug, description)
join public.categories c on c.slug = 'zacinsko-bilje'
on conflict (slug) do update set name = excluded.name, description = excluded.description,
  category_id = excluded.category_id, price = excluded.price, image_url = excluded.image_url, is_active = true;

commit;
