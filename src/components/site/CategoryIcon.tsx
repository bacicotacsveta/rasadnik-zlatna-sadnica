// Ikonice kategorija: svaka voćka i biljka ima svoju. Sve su u istom stilu (Lucide: mreža 24×24,
// samo linija, jedna boja), pa izgledaju kao jedan set.
//   - iz Lucide seta: jabuka, trešnja, grožđe, lešnik, ruža, drveće, palma…
//   - iz Lucide Lab seta (ISC licenca, https://github.com/lucide-icons/lucide-lab): kruška,
//     breskva, jagoda i ruže — putanje su prepisane ovde da ne bi trebao dodatni paket
//   - nacrtane za ovaj sajt u istom stilu (Lucide ih nema): šljiva, dunja, orah, kajsija,
//     nektarina, višnja, kesten, badem, mušmula, malina, kupina, borovnica, stubasta voćka,
//     sobna biljka
// Ikonica se bira po ključnoj reči iz slug-a kategorije, pa nova kategorija iz admin panela
// automatski dobija odgovarajuću (ili podrazumevani list).
import type { ComponentProps, ComponentType } from "react";
import { cn } from "@/lib/utils";
import {
  Apple,
  BadgePercent,
  Cherry,
  Citrus,
  Flower2,
  Globe,
  Grape,
  Icon,
  Leaf,
  Nut,
  Rose,
  Shrub,
  Sprout,
  TreeDeciduous,
  TreePalm,
  TreePine,
  Trees,
  Wine,
  type LucideProps,
} from "lucide-react";

const STROKE = 1.75;

type Node = NonNullable<ComponentProps<typeof Icon>["iconNode"]>;
type CatIcon = ComponentType<LucideProps>;

const make = (node: Node): CatIcon =>
  function CategoryGlyph(props: LucideProps) {
    return <Icon iconNode={node} {...props} />;
  };

// ---- Lucide Lab ----
const Pear = make([
  [
    "path",
    {
      d: "M22 7a4.95 4.95 0 0 0-8.6-3.4c-1.5 1.6-1.6 1.8-5 2.6a8 8 0 1 0 9.4 9.5c.7-3.4 1-3.6 2.6-5 1-1 1.6-2.3 1.6-3.7",
      key: "a",
    },
  ],
  ["path", { d: "m19 5 3-3", key: "b" }],
]);
const Peach = make([
  ["path", { d: "M14 2a2 2 0 0 0-2 2v2", key: "a" }],
  [
    "path",
    { d: "M12 6.5A6 6 0 0 1 22 11c0 6.1-4.5 11-10 11S2 17.1 2 11a6 6 0 0 1 12 0", key: "b" },
  ],
]);
const Strawberry = make([
  ["path", { d: "m17 7 3.5-3.5", key: "a" }],
  ["path", { d: "M17 2v5h5", key: "b" }],
  [
    "path",
    {
      d: "M2.1 17.1a4 4 0 0 0 4.8 4.8l9-2.1a6.32 6.32 0 0 0 2.9-10.9L15 5.2A6.5 6.5 0 0 0 4.1 8.3Z",
      key: "c",
    },
  ],
  ["path", { d: "M8.5 9.5h.01", key: "d" }],
  ["path", { d: "M12.5 8.5h.01", key: "e" }],
  ["path", { d: "M7.5 13.5h.01", key: "f" }],
  ["path", { d: "M11.5 12.5h.01", key: "g" }],
  ["path", { d: "M15.5 11.5h.01", key: "h" }],
  ["path", { d: "M6.5 17.5h.01", key: "i" }],
  ["path", { d: "M10.5 16.5h.01", key: "j" }],
  ["path", { d: "M14.5 15.5h.01", key: "k" }],
]);
/** Ruža na stablu, sa listovima (ruže stablašice). */
const RoseStem = make([
  ["path", { d: "M14 6a4 4 0 1 1-2-3.46", key: "a" }],
  ["circle", { cx: "12", cy: "6", r: "2", key: "b" }],
  ["path", { d: "M10 6a4 4 0 0 1 8 0v2A6 6 0 0 1 6 8V6", key: "c" }],
  ["path", { d: "M12 14v8", key: "d" }],
  ["path", { d: "M12 22c-4.2 0-7-1.667-7-5 4.2 0 7 1.667 7 5", key: "e" }],
  ["path", { d: "M12 22c4.2 0 7-1.667 7-5-4.2 0-7 1.667-7 5", key: "f" }],
]);
/** Jedan cvet ruže (male ruže). */
const RoseSingle = make([
  ["path", { d: "M18 9.52a4.04 4.04 0 1 1 2-3.47", key: "a" }],
  ["circle", { cx: "17", cy: "7.8", r: "2", key: "b" }],
  ["path", { d: "m14 2.5-2 1.3a6 6 0 1 0 6 10.4l2-1.2a4 4 0 0 0-4-6.95", key: "c" }],
  ["path", { d: "M9.77 12C4 15 2 22 2 22", key: "d" }],
  ["path", { d: "M13 20s-5 3-9.2-2c0 0 5.2-3 9.2 2", key: "e" }],
]);
/** Cvet u saksiji (mini ruže). */
const FlowerPot = make([
  ["path", { d: "M9 8h1", key: "a" }],
  ["path", { d: "M12 5v1", key: "b" }],
  ["path", { d: "M15 8h-1", key: "c" }],
  ["circle", { cx: "12", cy: "8", r: "2", key: "d" }],
  ["path", { d: "M12 11a3 3 0 1 1-3-3 3 3 0 1 1 3-3 3 3 0 1 1 3 3 3 3 0 1 1-3 3", key: "e" }],
  ["path", { d: "M12 10v8", key: "f" }],
  ["path", { d: "m15 18-1 4h-4l-1-4", key: "g" }],
  ["path", { d: "M8 18h8", key: "h" }],
]);

// ---- Nacrtano za ovaj sajt ----
/** Šljiva: kosi ovalni plod sa peteljkom i listom. */
const Plum = make([
  ["ellipse", { cx: "11", cy: "14", rx: "5.5", ry: "7", transform: "rotate(30 11 14)", key: "a" }],
  ["path", { d: "M14.5 8c.4-1.8 1.4-3.2 3.5-4.5", key: "b" }],
  ["path", { d: "M16 5.2c-1.4-1.9-3.4-2.5-5.5-2 .6 2 2.6 2.8 5.5 2", key: "c" }],
  ["path", { d: "M7.5 13c.2-1.6.9-2.9 2-3.8", key: "d" }],
]);
/** Dunja: širok, kvrgav plod sa kratkim vratom i listom. */
const Quince = make([
  [
    "path",
    {
      d: "M12 7c-1.2 0-2 .6-2.6 1.6C8.6 10 6 10.5 5 14c-1 4 2 7 7 7s8-3 7-7c-1-3.5-3.6-4-4.4-5.4C14 7.6 13.2 7 12 7Z",
      key: "a",
    },
  ],
  ["path", { d: "M12 7V4.5", key: "b" }],
  ["path", { d: "M12 4.8c1.5-2 3.5-2.6 5.5-2-.5 2-2.5 3-5.5 2", key: "c" }],
  ["path", { d: "M10.5 18.5c1 .6 2 .6 3 0", key: "d" }],
]);
/** Orah: ljuska sa šavom i naborima. */
const Walnut = make([
  ["path", { d: "M12 3c5 0 8 4 8 9s-3 9-8 9-8-4-8-9 3-9 8-9Z", key: "a" }],
  ["path", { d: "M12 3v18", key: "b" }],
  ["path", { d: "M8 8c1.5 1 1.5 3 0 4s-1.5 3 0 4", key: "c" }],
  ["path", { d: "M16 8c-1.5 1-1.5 3 0 4s1.5 3 0 4", key: "d" }],
]);
/** Kajsija: okrugao plod sa brazdom i listom. */
const Apricot = make([
  ["circle", { cx: "12", cy: "14", r: "7", key: "a" }],
  ["path", { d: "M12 7c2 2.5 2.5 6 1 9", key: "b" }],
  ["path", { d: "M12 7V5", key: "c" }],
  ["path", { d: "M12 5.4c-2-2-4.5-2.2-6-1.2.8 2 3 2.6 6 1.2", key: "d" }],
]);
/** Nektarina: gladak okrugao plod sa odsjajem i listom. */
const Nectarine = make([
  ["circle", { cx: "12", cy: "14", r: "7", key: "a" }],
  ["path", { d: "M12 7V4.5", key: "b" }],
  ["path", { d: "M12 5.8c1-2.5 3-3.4 6-3-.5 2.5-2.5 3.5-6 3", key: "c" }],
  ["path", { d: "M8 13a4 4 0 0 1 3-3", key: "d" }],
]);
/** Višnja: tri ploda na jednoj grančici (trešnja ima dva). */
const SourCherry = make([
  ["circle", { cx: "5.5", cy: "17", r: "2.75", key: "a" }],
  ["circle", { cx: "12", cy: "18.5", r: "2.75", key: "b" }],
  ["circle", { cx: "18.5", cy: "17", r: "2.75", key: "c" }],
  ["path", { d: "M5.5 14.25C6 9.5 8.5 5.5 12 3", key: "d" }],
  ["path", { d: "M12 15.75V3", key: "e" }],
  ["path", { d: "M18.5 14.25C18 9.5 15.5 5.5 12 3", key: "f" }],
]);
/** Kesten: širok plod sa šiljkom na vrhu i svetlom pegom pri dnu. */
const Chestnut = make([
  [
    "path",
    {
      d: "M12 4c.5 1.5 2 2.5 4.5 3.5C19.5 8.7 21 11 21 14c0 4-4 6-9 6s-9-2-9-6c0-3 1.5-5.3 4.5-6.5C10 6.5 11.5 5.5 12 4Z",
      key: "a",
    },
  ],
  ["path", { d: "M12 4V2", key: "b" }],
  ["path", { d: "M6 15.5c3.5 1.7 8.5 1.7 12 0", key: "c" }],
]);
/** Badem: kosi, zašiljen plod sa brazdom. */
const Almond = make([
  [
    "path",
    {
      d: "M20 4c.8 5.2-1.2 10-4.6 13.4S7.5 21.8 4 20c-1.8-3.5-.8-8 2.6-11.4S14.8 3.2 20 4Z",
      key: "a",
    },
  ],
  ["path", { d: "M15.5 8.5c-3.2 1-6 3.8-7 7", key: "b" }],
]);
/** Mušmula: okrugao plod sa otvorenom čašicom pri dnu. */
const Medlar = make([
  ["path", { d: "M5 11a7 7 0 0 1 14 0c0 4-2.5 7-4.5 7h-5C7.5 18 5 15 5 11Z", key: "a" }],
  ["path", { d: "M12 4V2", key: "b" }],
  ["path", { d: "m9.5 18-1.5 3", key: "c" }],
  ["path", { d: "M12 18v3.5", key: "d" }],
  ["path", { d: "m14.5 18 1.5 3", key: "e" }],
]);
/** Malina: plod od sitnih bobica (redovi lukova), sa čašicom. */
const Raspberry = make([
  ["path", { d: "M12 21c-4 0-7-3.5-7-8 0-3 2.5-5 7-5s7 2 7 5c0 4.5-3 8-7 8Z", key: "a" }],
  ["path", { d: "M9 11.5a1.5 1.5 0 0 0 3 0 1.5 1.5 0 0 0 3 0", key: "b" }],
  ["path", { d: "M7.5 15a1.5 1.5 0 0 0 3 0 1.5 1.5 0 0 0 3 0 1.5 1.5 0 0 0 3 0", key: "c" }],
  ["path", { d: "M10.5 18a1.5 1.5 0 0 0 3 0", key: "d" }],
  ["path", { d: "M12 8V3", key: "e" }],
  ["path", { d: "M8.5 6 12 8l3.5-2", key: "f" }],
]);
/** Kupina: izdužen grozd sitnih bobica. */
const Blackberry = make([
  ["circle", { cx: "10", cy: "9", r: "2", key: "a" }],
  ["circle", { cx: "14", cy: "9", r: "2", key: "b" }],
  ["circle", { cx: "8", cy: "12.5", r: "2", key: "c" }],
  ["circle", { cx: "12", cy: "12.5", r: "2", key: "d" }],
  ["circle", { cx: "16", cy: "12.5", r: "2", key: "e" }],
  ["circle", { cx: "10", cy: "16", r: "2", key: "f" }],
  ["circle", { cx: "14", cy: "16", r: "2", key: "g" }],
  ["circle", { cx: "12", cy: "19.5", r: "2", key: "h" }],
  ["path", { d: "M12 7V3", key: "i" }],
  ["path", { d: "M9 4.5 12 6l3-1.5", key: "j" }],
]);
/** Borovnica (bobičasto voće): dve bobice sa krunicom i list. */
const Blueberry = make([
  ["circle", { cx: "9", cy: "13", r: "5", key: "a" }],
  ["circle", { cx: "17", cy: "8", r: "3.5", key: "b" }],
  ["path", { d: "M7.5 13h3", key: "c" }],
  ["path", { d: "M9 11.5v3", key: "d" }],
  ["path", { d: "M16 8h2", key: "e" }],
  ["path", { d: "M17 7v2", key: "f" }],
  ["path", { d: "M14 18c2-1.2 4.5-.7 6 1.5-2 1.2-4.5.7-6-1.5", key: "g" }],
]);
/** Stubasta voćka: uska, visoka krošnja. */
const ColumnTree = make([
  [
    "path",
    {
      d: "M12 2.5c2.2 0 3.5 3 3.5 7.5s-1.3 7.5-3.5 7.5S8.5 14.5 8.5 10 9.8 2.5 12 2.5Z",
      key: "a",
    },
  ],
  ["path", { d: "M12 17.5V22", key: "b" }],
  ["path", { d: "M9 22h6", key: "c" }],
]);
/** Sobna biljka u saksiji. */
const PottedPlant = make([
  ["path", { d: "M7 14h10l-1.5 7.5h-7Z", key: "a" }],
  ["path", { d: "M12 14V9", key: "b" }],
  ["path", { d: "M12 10c-3 0-5-2-5-5 3 0 5 2 5 5Z", key: "c" }],
  ["path", { d: "M12 11.5c0-3 2-5 5-5 0 3-2 5-5 5Z", key: "d" }],
]);

// Redosled je bitan: specifičnije reči pre opštijih (npr. „stare-sorte-kruske" je kruška,
// a tek „sadnice-starih-sorti-voca" dobija opštu ikonicu za stare sorte).
const rules: [RegExp, CatIcon][] = [
  [/ostalo.*ruz/, Flower2],
  [/stablas/, RoseStem],
  [/mini-ruz/, FlowerPot],
  [/male-ruz/, RoseSingle],
  [/ruz/, Rose],
  [/jagod/, Strawberry],
  [/malin/, Raspberry],
  [/kupin/, Blackberry],
  [/bobic|borovn|aronij|ribizl|goji/, Blueberry],
  [/vinsk/, Wine],
  [/loz|grozd|stone/, Grape],
  [/krusk/, Pear],
  [/sljiv/, Plum],
  [/dunj/, Quince],
  [/orah/, Walnut],
  [/lesnik/, Nut],
  [/kajsij/, Apricot],
  [/bresk/, Peach],
  [/nektarin/, Nectarine],
  [/tresnj/, Cherry],
  [/visnj/, SourCherry],
  [/kesten/, Chestnut],
  [/badem/, Almond],
  [/musmul/, Medlar],
  [/jabuk/, Apple],
  [/star/, Trees],
  [/stubast/, ColumnTree],
  [/patulj|mini-/, Sprout],
  [/tropsk|juzn/, TreePalm],
  [/agrum|limun|pomorandz|mandarin/, Citrus],
  [/zimzelen|cetin/, TreePine],
  [/sobn/, PottedPlant],
  [/siblj/, Shrub],
  [/drvec/, TreeDeciduous],
  [/uvoz/, Globe],
  [/ukrasn|bilj/, Flower2],
  [/voc/, Apple],
];

// Kategorije koje imaju svoju sliku u public/ikonice/<slug>.webp (128x128). Ostale (npr. nova
// kategorija iz admin panela) dobijaju linijsku ikonicu po ključnoj reči iz pravila iznad.
const PHOTO_ICONS = new Set([
  "sadnice-jabuke",
  "stare-sorte-brekinja",
  "stare-sorte-duda",
  "stare-sorte-kestena",
  "stare-sorte-limuna",
  "stare-sorte-lovora",
  "stare-sorte-maline",
  "stare-sorte-musmula",
  "stare-sorte-oraha",
  "stare-sorte-oskorusa",
  "stare-sorte-pitoma",
  "stare-sorte-smokvi",
  "stare-sorte-vinove-loze",
  "male-ruze",
  "mini-ruze",
  "ostale-stare-sorte",
  "ostalo-iz-porodice-ruza",
  "ruze",
  "ruze-stablasice",
  "sadnice-badema",
  "sadnice-biljaka-iz-uvoza",
  "sadnice-bobicastog-voca",
  "sadnice-breskve",
  "sadnice-dunje",
  "sadnice-jagode",
  "sadnice-jagodicastog-voca",
  "sadnice-kajsije",
  "sadnice-kestena",
  "sadnice-kruske",
  "sadnice-kupine",
  "sadnice-lesnika",
  "sadnice-maline",
  "sadnice-mini-patuljastog-voca",
  "sadnice-musmule",
  "sadnice-nektarine",
  "sadnice-oraha",
  "sadnice-sljive",
  "sadnice-starih-sorti-voca",
  "sadnice-stubastog-voca",
  "sadnice-tresnje",
  "sadnice-tropskog-voca",
  "sadnice-ukrasnog-bilja",
  "sadnice-ukrasnog-drveca",
  "sadnice-ukrasnog-siblja",
  "sadnice-ukrasnog-sobnog-bilja",
  "sadnice-ukrasnog-zimzelenog-bilja",
  "sadnice-vinove-loze",
  "sadnice-visnje",
  "sadnice-voca",
  "stare-sorte-dunje",
  "stare-sorte-jabuke",
  "stare-sorte-kruske",
  "stare-sorte-sljive",
  "stone-sorte",
  "svi-proizvodi",
  "vinske-sorte",
  "sadnice-ruza",
  "cetinari",
  "stare-sorte-voca",
  "ruze-puzavice",
  "ruze-cajevke",
  "ruze-polijante",
  "bastensko-cvece",
  "zacinsko-bilje",
  "tropsko-i-egzoticno-voce",
  "stubasto-i-mini-voce",
  "bobicasto-i-jagodicasto-voce",
  "ukrasno-drvece",
  "stone-sorte-vinove-loze",
  "vinske-sorte-vinove-loze",
]);

// Kategorije koje koriste sliku druge kategorije (stare sorte = ista slika kao „Sadnice voća").
const PHOTO_ALIASES: Record<string, string> = {
  "stare-sorte-jabuke": "sadnice-jabuke",
  "stare-sorte-kruske": "sadnice-kruske",
  "stare-sorte-sljive": "sadnice-sljive",
  "stare-sorte-dunje": "sadnice-dunje",
};

// Nove ikonice (dec 2026): original u public/ikonice/zlatna-sadnica-ikonice/ (1024 px), na sajtu
// se koristi smanjena kopija iz public/ikonice/nove/ (256 px). Imaju prednost nad starim.
const NEW_ICONS = new Set([
  "akcija",
  "bastensko-cvece",
  "bobicasto-i-jagodicasto-voce",
  "cetinari",
  "ruze-cajevke",
  "ruze-polijante",
  "ruze-puzavice",
  "ruze-stablasice",
  "sadnice-badema",
  "sadnice-breskve",
  "sadnice-dunje",
  "sadnice-jabuke",
  "sadnice-kajsije",
  "sadnice-kruske",
  "sadnice-lesnika",
  "sadnice-musmule",
  "sadnice-nektarine",
  "sadnice-oraha",
  "sadnice-ruza",
  "sadnice-sljive",
  "sadnice-tresnje",
  "sadnice-vinove-loze",
  "sadnice-visnje",
  "sadnice-voca",
  "stare-sorte-voca",
  "stone-sorte-vinove-loze",
  "stubasto-i-mini-voce",
  "svi-proizvodi",
  "tropsko-i-egzoticno-voce",
  "ukrasno-drvece",
  "vinske-sorte-vinove-loze",
  "zacinsko-bilje",
]);

const iconSrc = (name: string) =>
  NEW_ICONS.has(name) ? `/ikonice/nove/${name}.webp` : `/ikonice/${name}.webp`;

// „sadnice-vinove-loze" → „Sadnice vinove loze" (alt tekst ikonice).
const readable = (name: string) =>
  (name.charAt(0).toUpperCase() + name.slice(1)).replace(/-/g, " ");

function PhotoIcon({ name, className }: { name: string; className?: string | undefined }) {
  return (
    <img
      src={iconSrc(name)}
      alt={readable(name)}
      aria-hidden="true"
      width={128}
      height={128}
      loading="lazy"
      decoding="async"
      className={cn("rounded-full bg-muted object-cover ring-1 ring-border", className)}
    />
  );
}

export function CategoryIcon({ slug, ...props }: LucideProps & { slug: string }) {
  const photo = PHOTO_ALIASES[slug] ?? slug;
  if (PHOTO_ICONS.has(photo)) return <PhotoIcon name={photo} className={props.className} />;
  const Glyph = rules.find(([re]) => re.test(slug))?.[1] ?? Leaf;
  return <Glyph aria-hidden="true" focusable="false" strokeWidth={STROKE} {...props} />;
}

export const AllIcon = ({ className }: { className?: string }) => (
  <PhotoIcon name="svi-proizvodi" className={className} />
);

export const SaleIcon = ({ className }: { className?: string }) => (
  <PhotoIcon name="akcija" className={className} />
);
