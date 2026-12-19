// Saveti za sadnju i izbor sadnica: tekstovi za /saveti. Orijentacione vrednosti, zavise od
// podloge, sorte i zemljišta; za konkretan slučaj pozovite rasadnik.
export interface Savet {
  slug: string;
  title: string;
  /** kratak naslov za kartice */
  short: string;
  /** datum objave i poslednje izmene TEKSTA (GGGG-MM-DD); menjati `updated` samo kad se tekst menja */
  published: string;
  updated: string;
  /** slugovi kategorija iz baze na koje savet upućuje (nepostojeći se preskaču) */
  categories: string[];
  description: string;
  intro: string;
  sections: { h: string; p?: string[]; list?: string[] }[];
  faq: { q: string; a: string }[];
}

const PUBLISHED = "2026-11-28";

export const saveti: Savet[] = [
  {
    slug: "kada-saditi-voce",
    title: "Kada saditi voćke: jesen ili proleće?",
    short: "Kada saditi voćke",
    published: PUBLISHED,
    updated: "2026-12-02",
    categories: [
      "sadnice-voca",
      "sadnice-jagodicastog-voca",
      "sadnice-vinove-loze",
      "sadnice-tropskog-voca",
    ],
    description:
      "Kada saditi voćne sadnice u Srbiji: jesenja sadnja od opadanja lišća do mraza, prolećna do pupljenja. Koje voćke odgovaraju jeseni, a koje proleću.",
    intro:
      "Voćke se sade u periodu mirovanja, kada nemaju lišće. U Srbiji to znači jesen (od opadanja lišća do jačih mrazeva) i rano proleće (čim se zemlja odmrzne, a pre pupljenja).",
    sections: [
      {
        h: "Jesenja sadnja",
        p: [
          "Jesen je najčešći izbor za većinu voćaka. Sadnica se u toplom i vlažnom tlu ukorenjuje pre zime, pa na proleće kreće sa rastom bez zastoja.",
          "Sadi se kada lišće opadne i sokovi se povuku u koren, otprilike od kraja oktobra do sredine decembra, dok zemlja nije smrznuta.",
        ],
        list: [
          "jabuka, kruška, šljiva, dunja, orah, lešnik",
          "malina, kupina, ribizla, ogrozd",
          "vinova loza (kalemovi), ako je tlo dobro ocedno",
        ],
      },
      {
        h: "Prolećna sadnja",
        p: [
          "Prolećna sadnja je bolja za vrste osetljive na mraz i za teška, vlažna zemljišta u kojima se jesenja sadnica može ugušiti.",
          "Sadi se od kraja februara do kraja aprila, čim se tlo odmrzne, a pre nego što pupoljci krenu.",
        ],
        list: [
          "breskva, nektarina, kajsija (osetljive na zimski mraz)",
          "trešnja i višnja na težim zemljištima",
          "južno voće, smokva, kivi i sve u saksijama",
        ],
      },
      {
        h: "Šta je važnije od datuma",
        p: [
          "Važnije od meseca je da sadnica bude u mirovanju, da koren ne bude osušen i da se posle sadnje dobro zalije. Sadnice u saksiji mogu se saditi i van ovog roka, ali ne usred leta.",
        ],
      },
    ],
    faq: [
      {
        q: "Da li je bolje saditi voće u jesen ili u proleće?",
        a: "Za većinu voćaka jesen, jer se koren ukorenjuje pre zime. Breskva, kajsija i južno voće bolje prolaze kad se posade u proleće.",
      },
      {
        q: "Do kada se sade voćke u jesen?",
        a: "Dok zemlja nije smrznuta, najčešće do sredine decembra. Sadnica treba da bude bez lišća.",
      },
    ],
  },
  {
    slug: "kako-posaditi-vocku",
    title: "Kako pravilno posaditi voćku, korak po korak",
    short: "Kako posaditi voćku",
    published: PUBLISHED,
    updated: "2026-12-02",
    categories: ["sadnice-voca", "sadnice-starih-sorti-voca", "sadnice-stubastog-voca"],
    description:
      "Kako se pravilno sadi voćka: veličina jame, mesto kalemljenja, zalivanje i oslonac. Uputstvo za sadnju korenovih sadnica u šest koraka.",
    intro:
      "Dobra sadnja je pola uspeha. Najčešće greške su preduboko zasađena sadnica, osušen koren i zaboravljeno zalivanje odmah posle sadnje.",
    sections: [
      {
        h: "1. Priprema pre sadnje",
        p: [
          "Ako sadnica stigne ranije, koren držite vlažnim i zaklonjenim od vetra i mraza. Pred sadnju koren potopite u vodu nekoliko sati i prikratite oštećene žile.",
        ],
      },
      {
        h: "2. Jama",
        p: [
          "Iskopajte jamu širine oko 60 cm i dubine 40 do 50 cm, tako da se koren razvije bez savijanja. Gornji, plodniji sloj zemlje odvojite posebno, jer se vraća oko korena.",
        ],
      },
      {
        h: "3. Dubina sadnje",
        p: [
          "Mesto kalemljenja (zadebljanje pri dnu stabla) mora ostati 5 do 10 cm iznad zemlje. Ako se zatrpa, kalem može da pusti sopstveni koren i izgubi osobine podloge.",
        ],
      },
      {
        h: "4. Zatrpavanje i oslonac",
        p: [
          "Sadnicu držite uspravno, rasporedite koren i zatrpavajte plodnom zemljom uz lagano potiskivanje. Pobodite kolac sa strane iz koje duva vetar i labavo vežite stablo.",
        ],
      },
      {
        h: "5. Zalivanje",
        p: [
          "Odmah posle sadnje zalijte sa 10 do 20 litara vode, čak i kad je zemlja vlažna, da se zemlja slegne uz koren. Oko stabla napravite plitak tanjir za vodu.",
        ],
      },
      {
        h: "6. Prvo orezivanje",
        p: [
          "Sadnica bez bočnih grana skraćuje se na oko 80 do 100 cm od zemlje. Time se podstiče grananje i uravnotežuje krošnja sa korenom.",
        ],
      },
    ],
    faq: [
      {
        q: "Koliko duboko se sadi voćka?",
        a: "Koren se zatrpa do prirodne visine, a mesto kalemljenja ostaje 5 do 10 cm iznad zemlje.",
      },
      {
        q: "Da li treba zaliti sadnicu odmah posle sadnje?",
        a: "Da. Obilno zalivanje uklanja vazdušne džepove oko korena, čak i kad je zemlja vlažna.",
      },
    ],
  },
  {
    slug: "razmak-sadnje-voca",
    title: "Razmak sadnje voća: koliko prostora treba svakoj voćki",
    short: "Razmak sadnje voća",
    published: PUBLISHED,
    updated: "2026-12-02",
    categories: [
      "sadnice-jabuke",
      "sadnice-kruske",
      "sadnice-sljive",
      "sadnice-tresnje",
      "sadnice-maline",
      "sadnice-stubastog-voca",
      "sadnice-vinove-loze",
    ],
    description:
      "Koliki razmak ostaviti između voćaka: orijentacione vrednosti za jabuku, krušku, šljivu, trešnju, breskvu, malinu i vinovu lozu, u dvorištu i voćnjaku.",
    intro:
      "Razmak zavisi od vrste, podloge i oblika krošnje. Prevelika gustina daje senku, bolesti i slabiji rod, a prevelik razmak troši prostor. Brojevi niže su orijentacione vrednosti za dvorišne zasade i manje voćnjake.",
    sections: [
      {
        h: "Orijentacioni razmaci (red x između redova)",
        list: [
          "jabuka na slaboj podlozi (M9): 1 x 3 m; na srednjoj (MM106): 2 x 4 m",
          "kruška (dunja kao podloga): 2 x 4 m; na jakoj podlozi 4 x 5 m",
          "šljiva: 4 x 5 m",
          "trešnja i višnja: 4 x 5 m (višnja može i gušće, 3 x 4 m)",
          "breskva i nektarina: 3 x 5 m",
          "kajsija: 4 x 5 m",
          "orah: 8 x 8 m, ili više na dubokom zemljištu",
          "malina: 0,5 m u redu, 2,5 m između redova",
          "vinova loza: 1 x 2,5 m (stone sorte često šire)",
          "stubasto voće: 0,5 do 1 m u redu",
        ],
      },
      {
        h: "Kako izračunati broj sadnica",
        p: [
          "Broj sadnica dobijate kad površinu u m² podelite proizvodom razmaka. Na primer, na 1.000 m² sa razmakom 4 x 5 m (20 m² po stablu) staje oko 50 stabala. Računajte i prolaz za mehanizaciju i ivice parcele.",
        ],
      },
      {
        h: "Šta uzeti u obzir",
        list: [
          "jaka podloga daje veće stablo i traži veći razmak",
          "plodno i duboko zemljište dozvoljava bujniji rast",
          "strane sveta: redove postavljajte sever-jug zbog ravnomernog osvetljenja",
        ],
      },
    ],
    faq: [
      {
        q: "Koliko stabala šljive staje na 1 ar?",
        a: "Na 100 m² sa razmakom 4 x 5 m staje oko 5 stabala.",
      },
      {
        q: "Koliko daleko od ograde saditi voćke?",
        a: "Najmanje 2 do 3 m od susedne međe za manje voćke, a za orah i višu krošnju znatno više.",
      },
    ],
  },
  {
    slug: "oprasivanje-voca",
    title: "Oprašivanje voćaka: koje sorte saditi zajedno",
    short: "Oprašivanje voćaka",
    published: PUBLISHED,
    updated: "2026-12-02",
    categories: [
      "sadnice-jabuke",
      "sadnice-kruske",
      "sadnice-tresnje",
      "sadnice-sljive",
      "sadnice-visnje",
      "sadnice-oraha",
    ],
    description:
      "Oprašivanje voćaka: koje vrste su samooplodne, a kojima je potreban oprašivač. Jabuka, kruška, trešnja, šljiva, orah i kajsija, uz savete za izbor sorti.",
    intro:
      "Mnoge voćke ne rađaju dobro same. Ako vam je potrebna druga sorta kao oprašivač, a nemate je, drvo će cvetati, ali rod će biti slab ili ga neće biti.",
    sections: [
      {
        h: "Samooplodne i samobesplodne vrste",
        p: [
          "Samooplodne sorte rađaju i same. Samobesplodnima treba druga sorta iste vrste koja cveta u isto vreme.",
        ],
        list: [
          "uglavnom samooplodne: breskva, nektarina, kajsija (većina sorti), višnja Oblačinska, dunja, malina, kupina",
          "traže oprašivača: većina sorti jabuke, kruške i trešnje; neke sorte šljive (npr. Čačanska rodna daje bolje uz oprašivača)",
          "orah: veći rod uz više stabala, jer se oprašuje vetrom",
        ],
      },
      {
        h: "Kako birati oprašivača",
        list: [
          "ista vrsta, različita sorta",
          "cvetanje u isto vreme (rane sa ranim, kasne sa kasnim)",
          "oprašivač na udaljenosti do 15 do 20 m",
          "u malim dvorištima mogu pomoći sorte kalemljene na isto stablo ili susedovo drvo",
        ],
      },
      {
        h: "Pčele",
        p: [
          "Pčele su glavni prenosioci polena. Cvetanje voćaka je period kada se ne prskaju pesticidi opasni za pčele.",
        ],
      },
    ],
    faq: [
      {
        q: "Da li trešnja rađa sama?",
        a: "Većina sorti trešnje traži oprašivača, pa je bolje posaditi dve kompatibilne sorte.",
      },
      {
        q: "Šta ako nemam prostora za dve sorte iste voćke?",
        a: "Možete uzeti sortu koja je samooplodna ili sadnicu sa više kalemljenih sorti na istom stablu.",
      },
    ],
  },
  {
    slug: "kako-izabrati-sadnicu",
    title: "Kako izabrati kvalitetnu voćnu sadnicu",
    short: "Kako izabrati sadnicu",
    published: PUBLISHED,
    updated: "2026-12-02",
    categories: ["sadnice-voca", "sadnice-starih-sorti-voca", "sadnice-mini-patuljastog-voca"],
    description:
      "Kako prepoznati kvalitetnu voćnu sadnicu: sortna istinitost, podloga, koren, mesto kalemljenja i dokumentacija. Na šta paziti pri kupovini sadnica.",
    intro:
      "Sadnica je ulaganje na 20 do 30 godina. Jeftina sadnica pogrešne sorte ili bolesnog korena košta daleko više od razlike u ceni.",
    sections: [
      {
        h: "Na šta paziti",
        list: [
          "sortna istinitost: kupujte od rasadnika koji garantuje sortu i podlogu",
          "razvijen, vlažan koren sa mnogo sitnih žila, bez truleži i žuljeva",
          "glatko mesto kalemljenja, srasteno, bez pukotina",
          "stablo bez rana, plikova i pega, ravno i bez sušenja",
          "debljina i visina prema kategoriji sadnice, a ne samo po izgledu",
        ],
      },
      {
        h: "Podloga određuje veličinu drveta",
        p: [
          "Podloga utiče na visinu, otpornost i početak roda. Slaba podloga daje manje drvo koje ranije rađa, a jaka veće i dugovečnije drvo. Pitajte rasadnik na kojoj je podlozi sadnica.",
        ],
      },
      {
        h: "Pakovanje i transport",
        p: [
          "Korenov sistem mora biti zaštićen od sušenja i smrzavanja. Sadnice stižu orezane i spremne za sadnju. Po prijemu proverite pošiljku, a ako je oštećena, javite nam odmah.",
        ],
      },
      {
        h: "Prodavac",
        p: [
          "Birajte rasadnik koji je lako dostupan telefonom, daje stručni savet i prima reklamacije. Pogledajte i našu stranicu o povraćaju i reklamacijama.",
        ],
      },
    ],
    faq: [
      {
        q: "Šta je podloga kod voćke?",
        a: "To je korenov deo na koji se kalemi željena sorta. Određuje veličinu stabla, otpornost i početak rađanja.",
      },
      {
        q: "Da li je veća sadnica bolja?",
        a: "Ne nužno. Zdrav koren i pravilno srasao kalem važniji su od visine.",
      },
    ],
  },
  {
    slug: "vinova-loza-sadnja-i-nega",
    title: "Vinova loza: sadnja loznih kalemova i prva godina nege",
    short: "Vinova loza: sadnja i nega",
    published: PUBLISHED,
    updated: "2026-12-02",
    categories: ["sadnice-vinove-loze", "vinske-sorte", "stare-sorte-vinove-loze"],
    description:
      "Kako posaditi lozne kalemove: izbor položaja, priprema zemljišta, dubina sadnje, zalivanje, oslonac i orezivanje u prvoj godini. Stone i vinske sorte.",
    intro:
      "Vinova loza voli sunčan, ocedan položaj i zemljište bez zadržavanja vode. Pravilna sadnja kalema i briga u prvoj godini određuju koliko će loza biti rodna narednih decenija.",
    sections: [
      {
        h: "Položaj i zemljište",
        list: [
          "puno sunce, južna ili jugozapadna ekspozicija",
          "propusno, ocedno zemljište, bez zastajanja vode",
          "bez niskih mrazišta, zbog proleća i kasnih mrazeva",
        ],
      },
      {
        h: "Sadnja kalema",
        p: [
          "Lozni kalem se sadi u jesen ili rano proleće. Jama je duboka oko 40 cm, a kalem se postavlja tako da mesto kalemljenja ostane 5 do 10 cm iznad zemlje. Zasipa se plodnom zemljom i obilno zaliva.",
          "Razmak u redu je oko 1 m, između redova 2 do 2,5 m. Za stone sorte na prostom stubu može i šire.",
        ],
      },
      {
        h: "Prva godina",
        list: [
          "redovno zalivanje u sušnim periodima, ali bez zabarivanja",
          "ostavite jedan najjači izdanak, ostale uklonite",
          "pobodite kolac i vežite mladicu dok raste",
          "ne dozvoljavajte rod u prvoj godini",
          "prve zime prikratite lozu na 2 do 3 pupoljka i, ako je potrebno, zaštitite busen zemljom",
        ],
      },
      {
        h: "Stone i vinske sorte",
        p: [
          "Stone sorte (npr. Hamburg, Kardinal, Afus ali) gaje se za jelo, a vinske (Vranac, Prokupac, Tamjanika, Merlo i dr.) za vino i rakiju. Pregledajte obe ponude u našoj kategoriji loznih kalemova.",
        ],
      },
    ],
    faq: [
      {
        q: "Kada se sade lozni kalemovi?",
        a: "U jesen, posle opadanja lišća, ili rano u proleće, pre kretanja vegetacije.",
      },
      {
        q: "Kada vinova loza počinje da rađa?",
        a: "Obično u drugoj do treće godine posle sadnje, uz pravilnu negu.",
      },
    ],
  },
];

export const savetiBySlug = Object.fromEntries(saveti.map((s) => [s.slug, s]));
