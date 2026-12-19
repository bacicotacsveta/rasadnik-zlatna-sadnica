-- =====================================================================
-- Rasadnik Zlatna Sadnica — kategorije i podkategorije
-- Generisano: node scripts/import-katalog.mjs (ne menjati ručno).
-- Nalepi CEO fajl u Supabase → SQL Editor → Run. Pokreće se POSLE schema.sql,
-- redom: 1-kategorije, pa 2, 3… (sadnice). Bezbedno je pokrenuti više puta:
-- postojeće sadnice (po slug-u) se ne diraju.
-- =====================================================================
begin;

insert into public.categories as c (name, slug, description, image_url, parent_id, sort_order)
values
  ('Sadnice voća', 'sadnice-voca', 'Kalemljene sadnice jabuke, kruške, šljive, trešnje, višnje, kajsije, breskve, nektarine, dunje, mušmule, badema, lešnika i oraha iz Velike Drenove.', '/sadnice/sadnice-nektarine-fantazija-fantasia.webp', null, 1),
  ('Stare sorte voća', 'stare-sorte-voca', 'Stare domaće sorte jabuke, kruške, šljive i drugog voća — otporne, mirisne i ukusne kao nekada.', null, null, 2),
  ('Stubasto i mini voće', 'stubasto-i-mini-voce', 'Stubaste i patuljaste voćke za male bašte, terase i saksije.', '/sadnice/mini-kajsija.webp', null, 3),
  ('Bobičasto i jagodičasto voće', 'bobicasto-i-jagodicasto-voce', 'Malina, kupina, borovnica, ribizla, aronija, jagoda i drugo bobičasto voće.', '/sadnice/zacinski-lovor.webp', null, 4),
  ('Tropsko i egzotično voće', 'tropsko-i-egzoticno-voce', 'Kivi, smokva, nar, kaki, asimina i druge egzotične vrste koje uspevaju kod nas.', '/sadnice/limun-mesecar-sa-plodovima.webp', null, 5),
  ('Sadnice vinove loze', 'sadnice-vinove-loze', 'Lozni kalemovi iz Velike Drenove: stone sorte za jelo i vinske sorte za vino i rakiju.', '/sadnice/vinova-loza-crna-tamnjanika.webp', null, 6),
  ('Sadnice ruža', 'sadnice-ruza', 'Ruže stablašice, čajevke, polijante i puzavice — za baštu, ulaz i saksiju.', '/sadnice/ruza-stablasica-crveno-bela.webp', null, 7),
  ('Ukrasno drveće i žbunje', 'ukrasno-drvece', 'Ukrasno drveće i žbunje za hlad, živu ogradu i lepše dvorište.', '/sadnice/fotinija-na-stapu.webp', null, 8),
  ('Četinari', 'cetinari', 'Jele, smrče, borovi, tuje i drugi četinari zimzelene lepote.', '/sadnice/kuglasti-bor.webp', null, 9),
  ('Baštensko cveće', 'bastensko-cvece', 'Trajnice i cvetnice za leje, saksije i žardinjere.', '/sadnice/sadnica-smilja.webp', null, 10)
on conflict (slug) do update set name = excluded.name, description = coalesce(c.description, excluded.description),
  image_url = coalesce(c.image_url, excluded.image_url), parent_id = null, sort_order = excluded.sort_order;

insert into public.categories as c (name, slug, description, image_url, parent_id, sort_order)
select v.name, v.slug, v.description, v.image_url, p.id, v.sort_order
from (values
  ('Sadnice jabuke', 'sadnice-jabuke', 'Letnje, jesenje i zimske sorte jabuke — od starih domaćih do savremenih rodnih sorti.', '/sadnice/oskorusa.webp', 'sadnice-voca', 1),
  ('Sadnice kruške', 'sadnice-kruske', 'Rane i kasne sorte kruške za domaćinstvo i zasad.', '/sadnice/japanska-kruska-kumoi.webp', 'sadnice-voca', 2),
  ('Sadnice šljive', 'sadnice-sljive', 'Šljive za rakiju, sušenje i stonu upotrebu.', '/sadnice/stubasta-sljiva.webp', 'sadnice-voca', 3),
  ('Sadnice trešnje', 'sadnice-tresnje', 'Krupnoplodne, čvrste i rodne sorte trešnje.', '/sadnice/droganova-zuta.webp', 'sadnice-voca', 4),
  ('Sadnice višnje', 'sadnice-visnje', 'Rodne sorte višnje za sok, slatko i kolače.', '/sadnice/sadnica-visnje-marela.webp', 'sadnice-voca', 5),
  ('Sadnice kajsije', 'sadnice-kajsije', 'Rane i kasne kajsije otporne na prolećne mrazeve.', '/sadnice/sadnice-crne-kajsije.webp', 'sadnice-voca', 6),
  ('Sadnice breskve', 'sadnice-breskve', 'Žutomesne i belomesne breskve, rane do kasne.', '/sadnice/sadnice-crvenolisne-mini-breskve.webp', 'sadnice-voca', 7),
  ('Sadnice nektarine', 'sadnice-nektarine', 'Nektarine krupnog, sočnog i slatkog ploda.', '/sadnice/sadnice-nektarine-fantazija-fantasia.webp', 'sadnice-voca', 8),
  ('Sadnice dunje', 'sadnice-dunje', 'Mirisne dunje za slatko, kompot i rakiju.', '/sadnice/sadnice-dunje-vranjska.webp', 'sadnice-voca', 9),
  ('Sadnice mušmule', 'sadnice-musmule', 'Domaća i krupnoplodna mušmula, skromnih zahteva.', '/sadnice/sadnice-musmule-rojal-royal.webp', 'sadnice-voca', 10),
  ('Sadnice badema', 'sadnice-badema', 'Badem za toplije položaje i domaće dvorište.', '/sadnice/sadnice-aromaticnog-badema.webp', 'sadnice-voca', 11),
  ('Sadnice lešnika', 'sadnice-lesnika', 'Krupnoplodne sorte leske za zasad i okućnicu.', '/sadnice/sadnice-lesnika-istarski-dugi.webp', 'sadnice-voca', 12),
  ('Sadnice oraha', 'sadnice-oraha', 'Kalemljeni orasi poznatih, rodnih sorti.', '/sadnice/sadnice-oraha-sampion.webp', 'sadnice-voca', 13),
  ('Stone sorte', 'stone-sorte-vinove-loze', 'Rane i kasne stone sorte grožđa, sa semenkama i besemene.', '/sadnice/vinova-loza-misel-palieri.webp', 'sadnice-vinove-loze', 1),
  ('Vinske sorte', 'vinske-sorte-vinove-loze', 'Bele i crne vinske sorte za kvalitetno vino.', '/sadnice/vinova-loza-crna-tamnjanika.webp', 'sadnice-vinove-loze', 2),
  ('Ruže stablašice', 'ruze-stablasice', 'Ruže kalemljene na stablo — elegantan ukras svakog dvorišta.', '/sadnice/ruza-stablasica-crveno-bela.webp', 'sadnice-ruza', 1),
  ('Ruže čajevke', 'ruze-cajevke', 'Krupni, mirisni cvetovi na dugim drškama, idealni za rez.', '/sadnice/cajevka-monika.webp', 'sadnice-ruza', 2),
  ('Ruže polijante', 'ruze-polijante', 'Bogato cvetanje u grozdovima, za leje i bordure.', '/sadnice/sadnice-ruza-polijanta-laminuet.webp', 'sadnice-ruza', 3),
  ('Ruže puzavice', 'ruze-puzavice', 'Penjačice za ograde, lukove i pergole.', '/sadnice/ruza-puzavica-lavinija.webp', 'sadnice-ruza', 4)
) as v(name, slug, description, image_url, parent_slug, sort_order)
join public.categories p on p.slug = v.parent_slug
on conflict (slug) do update set name = excluded.name, description = coalesce(c.description, excluded.description),
  image_url = coalesce(c.image_url, excluded.image_url), parent_id = excluded.parent_id, sort_order = excluded.sort_order;

commit;
