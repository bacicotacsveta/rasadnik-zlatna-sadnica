// Automatska prerada opisa sa starog sajta da tekst ne bude identičan (bez AI-a, bez troška).
// Koristi je scripts/opisi-mango.mjs za sadnice koje NEMAJU ručno pisan content/opisi/<slug>.md.
// Radi: novi uvodni pasus (više varijanti), preimenovani podnaslovi, zamena fraza sinonimima,
// tabela sa novim zaglavljem, završni pasus. Činjenice (brojevi, sorte, rokovi) ostaju iste.

const pick = (arr, seed) => arr[seed % arr.length];
const hash = (s) => [...s].reduce((h, c) => (h * 31 + c.charCodeAt(0)) >>> 0, 7);

// Fraze → zamene (više opcija; bira se po sadnici, da ni opisi među sobom ne budu isti).
const PHRASES = [
  [/\bpredstavlja\b/g, ["je", "važi za", "spada u"]],
  [/\bizuzetno\b/g, ["veoma", "naročito", "posebno"]],
  [/\bIzuzetno\b/g, ["Veoma", "Naročito", "Posebno"]],
  [/\bizuzetn(a|e|i|u|om)\b/g, ["izrazit$1", "odličn$1", "naglašen$1"]],
  [/\bodlikuje se\b/g, ["ističe se", "karakteriše je", "prepoznaje se po tome što ima"]],
  [/\bOdlikuje se\b/g, ["Ističe se", "Karakteriše je", "Prepoznaje se po tome što ima"]],
  [/\bkvalitetn(ih|e|i|a|om)\b/g, ["dobr$1", "vrhunsk$1", "kvalitetn$1"]],
  [/\bsorta\b/g, ["sorta", "ova sorta", "ova voćka"]],
  [/\bplodovi\b/g, ["plodovi", "plodovi ove sorte"]],
  [/\bobilno\b/g, ["bogato", "obilno", "redovno i mnogo"]],
  [/\bidealan\b/g, ["odličan", "pravi", "savršen"]],
  [/\bidealna\b/g, ["odlična", "prava", "savršena"]],
  [/\bidealno\b/g, ["odlično", "pravo", "savršeno"]],
  [/\bveoma\b/g, ["vrlo", "jako", "veoma"]],
  [/\bOdlično\b/g, ["Vrlo dobro", "Odlično", "Sasvim dobro"]],
  [/\bStablo je\b/g, ["Drvo je", "Stablo je"]],
  [/\brodnost\b/g, ["rodnost", "prinos"]],
  [/\bpreporučuje se\b/g, ["savetujemo", "dobro je", "preporuka je"]],
  [/\bPreporučuje se\b/g, ["Savetujemo", "Dobro je", "Preporuka je"]],
  [/\bneophodno je\b/g, ["potrebno je", "obavezno je", "važno je"]],
  [/\bu punoj zrelosti\b/g, ["kad potpuno sazri", "u punoj zrelosti", "kada dozri"]],
  [/\bzbog čega\b/g, ["pa", "zbog čega", "zato"]],
  [/\bcenjena\b/g, ["tražena", "omiljena", "cenjena"]],
  [/\bcenjen\b/g, ["tražen", "omiljen", "cenjen"]],
  [/\bkao i\b/g, ["kao i", "a i", "uz to i"]],
  [/\bmeđutim\b/gi, ["ipak", "ali", "s druge strane"]],
  [/\bTakođe\b/g, ["Pored toga", "Osim toga", "Uz to"]],
  [/\btakođe\b/g, ["i", "pored toga", "uz to"]],
];

// Podnaslovi: početak → nove varijante.
const HEADINGS = [
  [/^Karakteristike ploda.*$/i, ["Kakav je plod", "Plod, izgled i ukus", "Opis ploda"]],
  [/^Stablo, rodnost.*$/i, ["Rast, rod i otpornost", "Kakvo je stablo", "Stablo i prinos"]],
  [/^Pomolo[šs]ke.*$/i, ["Osnovni podaci o sorti", "Sorta u brojevima", "Tabela osobina"]],
  [/^Prednosti.*$/i, ["Zašto je vredi posaditi", "Glavne prednosti", "Šta dobijate"]],
  [/^Preporuka za sadnju.*$/i, ["Sadnja i nega", "Saveti za sadnju", "Kako saditi i negovati"]],
  [/^(Sadnja|Nega|Održavanje).*$/i, ["Sadnja i nega", "Nega posle sadnje", "Održavanje"]],
  [/^Upotreba.*$/i, ["Za šta se koristi", "Upotreba ploda", "Kako se koristi"]],
  [/^Opis.*$/i, ["O sorti", "Ukratko o sorti", "Upoznajte sortu"]],
];

const TABLE_HEAD = ["| Osobina | Vrednost |", "| Podatak | Opis |", "| Svojstvo | Vrednost |"];

const INTROS = [
  (n) => `Ako tražite pouzdanu sadnicu za svoje dvorište ili zasad, **${n}** je izbor koji se godinama pokazao dobro kod naših kupaca.`,
  (n) => `**${n}** spada među sadnice koje kupci najčešće biraju kada žele proverenu sortu i siguran rod.`,
  (n) => `U nastavku je sve što treba da znate o sadnici **${n}** – od izgleda i kvaliteta do sadnje i nege.`,
  (n) => `**${n}** – kratak pregled osobina, uslova gajenja i saveta za sadnju, da lakše odlučite da li je prava za vaš vrt.`,
];

const OUTROS = [
  "Sadnice šaljemo kurirskom službom širom Srbije, a za veće količine odobravamo popust.",
  "Za savet oko izbora sorte, oprašivača ili sadnje slobodno nas pozovite – rado pomažemo.",
  "Sve sadnice su zdrave i spremne za sadnju, sa garancijom na sortu.",
];

function rewriteLine(line, seed) {
  if (line.startsWith("## ")) {
    const h = line.slice(3);
    for (const [re, opts] of HEADINGS) if (re.test(h)) return `## ${pick(opts, seed)}`;
    return line;
  }
  if (line.startsWith("|")) return line;
  let out = line;
  PHRASES.forEach(([re, opts], i) => {
    let k = 0;
    out = out.replace(re, (...m) => {
      const repl = pick(opts, seed + i + k++).replace(/\$(\d)/g, (_, d) => m[+d] ?? "");
      const at = m[m.length - 2];
      const before = out.slice(0, at).trimEnd();
      // početak rečenice → veliko slovo
      return !before || /[.!?:]$/.test(before) ? repl[0].toUpperCase() + repl.slice(1) : repl;
    });
  });
  return out;
}

export function uniquify(text, name, slug) {
  const seed = hash(slug);
  const blocks = text.split("\n\n");
  let tableDone = false;
  const body = blocks.map((b, bi) => {
    if (b.startsWith("|") && !tableDone) {
      tableDone = true;
      const rows = b.split("\n");
      const first = rows[0].toLowerCase();
      if (/parametar|karakteristik|osobin|opis/.test(first)) rows[0] = pick(TABLE_HEAD, seed);
      return rows.join("\n");
    }
    return b
      .split("\n")
      .map((l) => rewriteLine(l, seed + bi))
      .join("\n");
  });
  const clean = name.replace(/\s*\([^)]*\)\s*$/, "").trim();
  return [pick(INTROS, seed)(clean), ...body, pick(OUTROS, seed >> 3)].join("\n\n");
}
