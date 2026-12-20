/**
 * Sadržaj stranica kategorija (ključ je slug kategorije iz baze).
 *
 * `lead`, `tips` i `faq` su tekstovi koji su već bili objavljeni na stranicama „/vrste/…"
 * (sada preusmerene na kategorije). Novi agronomski tekstovi se NE dodaju ovde dok ih vlasnik
 * ne pregleda — nacrti su u docs/drafts/.
 * Uvodni pasus sa brojem sadnica i cenama pravi se iz podataka (categoryIntro).
 */
import { site } from "@/config/site";
import { MIN_ORDER_TOTAL } from "@/config/shop";
import { formatPrice, type Category, type Plant } from "@/lib/catalog";
import { lowestPrice, plantCountLabel } from "@/lib/seo";

export interface CategoryContent {
  /** kratak uvod o vrsti */
  lead?: string;
  /** „Šta treba znati pre sadnje" */
  tips?: string[];
  faq?: { q: string; a: string }[];
}

const SOWING = "sadnja u jesen, posle opadanja lišća, ili rano u proleće";

export const categoryContent: Record<string, CategoryContent> = {
  "sadnice-jabuke": {
    lead: "Jabuka je najrasprostranjenija voćka u Srbiji i dobro uspeva u većini zemljišta. Sorte se razlikuju po vremenu zrenja, trajnosti ploda i otpornosti na bolesti, a veličinu drveta određuje podloga.",
    tips: [
      "većini sorti treba oprašivač, druga sorta jabuke koja cveta u isto vreme",
      SOWING,
      "orijentacioni razmak: 1 x 3 m na slaboj podlozi, 2 x 4 m na srednjoj",
      "prvo orezivanje odmah posle sadnje podstiče grananje",
    ],
    faq: [
      {
        q: "Koliko godina posle sadnje jabuka rađa?",
        a: "Na slabijim podlogama već u drugoj do trećoj godini, a na jačim u četvrtoj do šestoj.",
      },
      {
        q: "Da li jabuka rađa sama?",
        a: "Većina sorti traži oprašivača, pa je bolje posaditi dve sorte koje cvetaju u isto vreme.",
      },
    ],
  },
  "sadnice-kruske": {
    lead: "Kruška je dugovečna voćka koja voli duboko, plodno i dovoljno vlažno zemljište. Kalemi se na dunju ili na sejanac kruške, a podloga utiče na veličinu stabla i početak rađanja.",
    tips: [
      "na dunji ranije rađa, ali traži plodnije zemljište",
      "većini sorti potreban je oprašivač",
      "razmak: oko 2 x 4 m na dunji, 4 x 5 m na jačoj podlozi",
      "osetljiva je na kasne prolećne mrazeve u vreme cvetanja",
    ],
    faq: [
      {
        q: "Kada se sade sadnice kruške?",
        a: "U jesen posle opadanja lišća ili rano u proleće, dok je biljka u mirovanju.",
      },
      {
        q: "Šta je bolja podloga za krušku?",
        a: "Dunja daje manje drvo koje ranije rađa, a sejanac kruške jače i dugovečnije.",
      },
    ],
  },
  "sadnice-sljive": {
    lead: "Šljiva je tradicionalna srpska voćka za jelo, sušenje i rakiju. Sorte kao što su Čačanska rodna, Čačanska lepotica i Stenlej nastale su u Srbiji ili se tu dobro prilagođavaju.",
    tips: [
      "dobro uspeva i na težim zemljištima, ali ne trpi stajaću vodu",
      "neke sorte su samooplodne, a druge daju bolji rod uz oprašivača",
      "razmak oko 4 x 5 m",
      "sadnja u jesen ili rano u proleće",
    ],
    faq: [
      {
        q: "Koja sorta šljive je najbolja za rakiju?",
        a: "Požegača, Stenlej i Čačanska rodna se često biraju zbog sadržaja šećera i prinosa.",
      },
      {
        q: "Da li šljiva rađa sama?",
        a: "Neke sorte jesu samooplodne, ali većina daje stabilniji rod uz oprašivača.",
      },
    ],
  },
  "sadnice-tresnje": {
    lead: "Trešnja traži toplo, propusno zemljište i sunčan položaj. Najčešće joj je potreban oprašivač, pa se sade dve sorte koje istovremeno cvetaju.",
    tips: [
      "ne podnosi vlažna, teška zemljišta",
      "većina sorti traži oprašivača",
      "razmak oko 4 x 5 m",
      "plodovi pucaju pri jakim kišama pred berbu, što zavisi od sorte",
    ],
    faq: [
      {
        q: "Da li trešnja rađa sama?",
        a: "Većina sorti ne. Posadite dve kompatibilne sorte iste vrste koje cvetaju u isto vreme.",
      },
      {
        q: "Kada trešnja počinje da rađa?",
        a: "Obično u trećoj do petoj godini, zavisno od sorte i podloge.",
      },
    ],
  },
  "sadnice-visnje": {
    lead: "Višnja je skromna i otporna voćka, a sorte kao što je Oblačinska su samooplodne i pogodne za dvorište. Plodovi se koriste sveži, za sokove, slatka i rakiju.",
    tips: [
      "Oblačinska je samooplodna",
      "podnosi i slabija zemljišta, ali bolje rađa na plodnom",
      "razmak oko 3 x 4 m",
      "redovno orezivanje održava rod",
    ],
    faq: [
      {
        q: "Da li je višnja samooplodna?",
        a: "Mnoge sorte, uključujući Oblačinsku, jesu. Za druge je bolje imati oprašivača.",
      },
      {
        q: "Koliko prostora treba višnji?",
        a: "Oko 3 x 4 m, što je manje nego trešnji.",
      },
    ],
  },
  "sadnice-kajsije": {
    lead: "Kajsija voli toplo, sunčano i zaklonjeno mesto. Rano cveta, pa je izložena kasnim prolećnim mrazevima, zbog čega je položaj presudan za rod.",
    tips: [
      "većina sorti je samooplodna",
      "izbegavajte mrazišta i vlažna zemljišta",
      "često se sadi u proleće",
      "razmak oko 4 x 5 m",
    ],
    faq: [
      {
        q: "Kada saditi kajsiju?",
        a: "Najbolje rano u proleće, jer je osetljiva na zimske mrazeve u prvoj godini.",
      },
      {
        q: "Zašto kajsija ne rađa?",
        a: "Najčešći uzrok je mraz u vreme cvetanja, ali i senka, previše azota ili vlažno zemljište.",
      },
    ],
  },
  "sadnice-breskve": {
    lead: "Breskva i nektarina traže toplo i sunčano mesto i propusno zemljište. Većina sorti je samooplodna, ali se bolje rađa uz redovno orezivanje i zaštitu od bolesti.",
    tips: [
      "samooplodna, ali traži orezivanje svake godine",
      "osetljiva na stajaću vodu",
      "proleće je često bolje za sadnju",
      "razmak oko 3 x 5 m",
    ],
    faq: [
      {
        q: "Koliko dugo rađa breskva?",
        a: "Najčešće 12 do 15 godina, uz redovno orezivanje i negu.",
      },
      {
        q: "Šta je razlika između breskve i nektarine?",
        a: "Nektarina ima glatku koru bez maljica, a breskva je maljava; obe se gaje slično.",
      },
    ],
  },
  "sadnice-maline": {
    lead: "Malina brzo ulazi u rod i pogodna je za manje površine. Sade se jednorodne i dvorodne (remontantne) sorte, a obe traže vodu, oslonac i redovno uklanjanje starih izdanaka.",
    tips: [
      "sadi se u jesen ili rano u proleće",
      "razmak oko 0,5 m u redu i 2,5 m između redova",
      "potreban je špalir ili žica za oslonac",
      "dvorodne sorte rađaju i u jesen",
    ],
    faq: [
      {
        q: "Kada malina počinje da rađa?",
        a: "Posle sadnje u jesen, već sledećeg leta daje prve plodove.",
      },
      {
        q: "Kada se seče malina?",
        a: "Izdanci koji su rodili skraćuju se posle berbe, a nerodni se skraćuju krajem zime.",
      },
    ],
  },
  "sadnice-kupine": {
    lead: "Kupina je otporna i rodna voćka. Bestrne sorte, kao Čačanska bestrna, lakše se beru i pogodne su za dvorište.",
    tips: [
      "bestrne sorte se lakše održavaju",
      "potreban je oslonac na žici",
      "razmak oko 1 x 3 m",
      "podnosi i slabija zemljišta uz zalivanje",
    ],
    faq: [
      {
        q: "Da li kupina traži oprašivača?",
        a: "Ne, većina sorti kupine je samooplodna.",
      },
      {
        q: "Kada se sade sadnice kupine?",
        a: "U jesen ili u rano proleće, dok biljka miruje.",
      },
    ],
  },
  "sadnice-oraha": {
    lead: "Orah je višegodišnja orašasta kultura koja traži dosta prostora.",
    tips: [
      "oprašuje se vetrom, pa više stabala daje bolji rod",
      "razmak 8 x 8 m i više",
      "traži duboko i propusno zemljište",
    ],
    faq: [
      {
        q: "Kada orah počinje da rađa?",
        a: "Kalemljene sorte od četvrte do šeste godine, sejanci tek kasnije.",
      },
    ],
  },
  "sadnice-lesnika": {
    lead: "Lešnik je višegodišnja orašasta kultura. Gaji se kao žbun ili stablo i daje rod ranije od oraha.",
    tips: ["razmak oko 3 x 5 m", "traži duboko i propusno zemljište"],
    faq: [
      {
        q: "Da li je lešniku potreban oprašivač?",
        a: "Da, više sorti zajedno daje bolji rod jer se oprašuje vetrom.",
      },
    ],
  },
  "sadnice-vinove-loze": {
    lead: "Lozni kalemovi su osnova vinograda i pergole. Stone sorte se gaje za jelo, vinske za vino i rakiju. Kalemljena loza je otpornija na filokseru nego loza na sopstvenom korenu. Velika Drenova, gde je naš rasadnik, kraj je poznat po proizvodnji loznih kalemova.",
    tips: [
      "sadnja u jesen ili rano u proleće",
      "mesto kalemljenja ostaje iznad zemlje",
      "razmak oko 1 x 2,5 m u vinogradu",
      "u prvoj godini ne dozvoljava se rod",
    ],
    faq: [
      {
        q: "Šta je lozni kalem?",
        a: "To je kalemljena sadnica, gde se željena sorta spaja sa otpornom podlogom.",
      },
      {
        q: "Koje su stone, a koje vinske sorte?",
        a: "Stone su za jelo (npr. Hamburg, Kardinal), a vinske za vino i rakiju (npr. Vranac, Prokupac).",
      },
    ],
  },
  "zacinsko-bilje": {
    lead: "Začinsko bilje se gaji zbog mirisnih listova za kuhinju, čaj i napitke, a mnoge vrste su i lekovite i medonosne. Nana, žalfija, origano, bosiljak i santolina uspevaju u bašti, ali i u saksiji na terasi ili prozoru.",
    tips: [
      "većina začinskog bilja voli sunčan i topao položaj",
      "zemljište treba da bude propusno, bez zadržavanja vode",
      "žalfija, origano i santolina podnose sušu, a nana i bosiljak traže redovno zalivanje",
      "bosiljak ne podnosi mraz, pa se napolje sadi tek sredinom maja",
      "redovno branje vrhova čini biljku gušćom",
    ],
    faq: [
      {
        q: "Može li začinsko bilje da se gaji u saksiji?",
        a: "Može. Sve ove vrste dobro uspevaju u saksiji ili žardinjeri, uz dobru drenažu na dnu.",
      },
      {
        q: "Koje začinsko bilje traje više godina?",
        a: "Nana, žalfija, origano i santolina su višegodišnje biljke, a bosiljak je jednogodišnji.",
      },
      {
        q: "Kada se bere začinsko bilje za sušenje?",
        a: "Najbolje pred cvetanje ili na početku cvetanja, kada listovi imaju najviše arome. Suši se u hladu.",
      },
    ],
  },
};

const FRUIT_ADVICE = ["kada-saditi-voce", "kako-posaditi-vocku", "oprasivanje-voca"];
const VINE_ADVICE = ["vinova-loza-sadnja-i-nega", "kada-saditi-voce"];
const BERRY_ADVICE = ["kada-saditi-voce", "razmak-sadnje-voca"];

/** Saveti (slugovi iz src/data/saveti.ts) na koje upućuje kategorija; prazno za ukrasno bilje. */
export function adviceFor(slug: string, parentSlug?: string | null): string[] {
  const s = `${parentSlug ?? ""} ${slug}`;
  if (/vinove-loze|vinske-sorte|stone-sorte/.test(s)) return VINE_ADVICE;
  if (/jagodicast|bobicast|jagode|maline|kupine/.test(s)) return BERRY_ADVICE;
  if (/ukrasn|ruze|uvoz|zacinsk/.test(s)) return [];
  return FRUIT_ADVICE;
}

/** Naziv bez latinskog imena u zagradi: „Kruška Abate Fetel (Pyrus…)" → „Kruška Abate Fetel". */
const shortName = (name: string) =>
  name
    .replace(/\s*\([^)]*\)/g, "")
    .replace(/[\u{1F000}-\u{1FAFF}\u{2600}-\u{27BF}]|\u{FE0F}/gu, "")
    .trim();

/** Isto na svim kategorijama: kako se poručuje, dostava, plaćanje, veće količine. */
export const ORDERING_NOTE = `Poručujete preko sajta, bez registracije, ili telefonom na ${site.phone}. Sadnice šaljemo kurirskom službom u celu Srbiju, najčešće u roku od 5 radnih dana, a plaćate pouzećem — kuriru pri preuzimanju. Minimalna porudžbina je ${formatPrice(MIN_ORDER_TOTAL)}; cena dostave nije uračunata u cenu sadnica. Za veće količine odobravamo popust, a dostupne su i veleprodajne cene.`;

/**
 * Uvodni tekst kategorije sastavljen iz stvarnih podataka: broj sadnica, najniža cena,
 * podkategorije ili nazivi sadnica. Bez agronomskih tvrdnji.
 */
export function categoryIntro(c: Category, plants: Plant[]): string[] {
  if (!plants.length) return [];
  const min = lowestPrice(plants);
  const head = `U ponudi: ${plantCountLabel(plants.length)}${min != null ? `, cene od ${formatPrice(min)}` : ""}.`;
  const subs = c.children.filter((x) => x.plantCount > 0);
  let detail: string;
  if (subs.length) {
    detail = `Podeljene su u podkategorije: ${subs
      .map((x) => `${x.name.replace(/^Sadnice /i, "").toLowerCase()} (${x.plantCount})`)
      .join(", ")}.`;
  } else {
    const names = [...new Set(plants.map((p) => shortName(p.name)))];
    const shown = names.slice(0, 6);
    detail = `${names.length > shown.length ? "Među njima su" : "To su"}: ${shown.join(", ")}${
      names.length > shown.length ? " i druge" : ""
    }.`;
  }
  return [
    `${head} ${detail} Uz svaku sadnicu stoje cena i podatak da li je ima na stanju.`,
    ORDERING_NOTE,
  ];
}
