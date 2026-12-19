// Unikatni opisi za ruže stablašice (na starom sajtu imaju isti tekst).
// Pokretanje: node scripts/opisi-ruze-stablasice.mjs → content/opisi/<slug>.md
import fs from "node:fs/promises";
import path from "node:path";

const DIR = path.resolve(import.meta.dirname, "..", "content", "opisi");

const ROSES = [
  ["ruza-stablasica-bela-padajuca", "Bela padajuća", true,
    "Snežnobeli cvetovi na granama koje se spuštaju ka zemlji daju joj izgled malog vodopada od cveća. Uz tamnozelene četinare ili ispred svetle fasade izgleda posebno svečano."],
  ["ruza-stablasica-kajzer", "Kajzer", false,
    "Kajzer je ruža snažnog, uspravnog rasta i krupnih, punih cvetova. Krošnja je pravilna i gusta, pa stablašica izgleda uredno i kad nije u punom cvetu."],
  ["sadnice-ruze-stablasice-landora-zuta", "Landora (žuta)", false,
    "Landora je jedna od najpoznatijih žutih ruža: cvetovi su čiste, jarko žute boje koja ne bledi brzo na suncu. Na stablu deluje kao zlatna kugla usred dvorišta."],
  ["sadnice-ruze-stablasice-skarlet-padajuca", "Skarlet padajuća", true,
    "Skarlet donosi intenzivnu crvenu boju na dugim, savijenim granama. Cvetovi su sitniji, ali ih ima mnogo, pa cela krošnja tokom cvetanja izgleda kao crveni slap."],
  ["ruza-stablasica-rozarijum-padajuca", "Rozarijum padajuća", true,
    "Rozarijum ima nežnoružičaste, gusto punjene cvetove u stilu starih ruža. Padajuće grane joj daju romantičan izgled, idealan za ulaz, stazu ili kao središte leje."],
  ["sadnice-ruze-stablasice-narandzasta", "Narandžasta", false,
    "Toplu narandžastu boju retko koja ruža nosi ovako upečatljivo. Cvetovi se lepo ističu uz zeleni travnjak i kombinuju se sa belim ili žutim cvećem u leji."],
  ["akito-bela", "Akito (bela)", false,
    "Akito ima čiste bele, polupunjene cvetove sa svetložutim prašnicima u sredini. Cveta u talasima od kasnog proleća do jeseni i jedna je od najotpornijih belih sorti."],
  ["crveno-zuta", "Crveno-žuta", false,
    "Dvobojni cvetovi – žuta osnova sa crvenim ivicama latica – menjaju nijansu kako se otvaraju, pa na istoj krošnji istovremeno vidite više tonova."],
  ["osirija", "Osirija", false,
    "Osirija je cenjena zbog neobične dvobojne latice: tamnocrvena spolja i srebrnasto bela sa naličja. Cvet je krupan, pun i prijatnog mirisa – prava kolekcionarska ruža."],
  ["ruza-stablasica-nina-vejbl", "Nina Vejbl", false,
    "Nina Vejbl (Nina Weibull) je provereno otporna sorta tamnocrvenih, baršunastih cvetova u gustim grozdovima. Cveta obilno i dugo, a bolesti je retko napadaju."],
];

const text = ([, name, weeping, lead]) => `**Ruža stablašica ${name}** je ruža kalemljena na visoko stablo, pa cvetovi stoje u visini pogleda, a ne pri zemlji. ${lead}

Stablašica se sadi kao pojedinačan ukras na travnjaku, u paru pored ulaza, u nizu duž staze ili kao centralna biljka leje okružena niskim šimširom, patuljastim ružama ili polijantama. Dobro uspeva i u većoj saksiji na terasi ili ispred lokala.

## Podaci o sadnici

| Osobina | Vrednost |
| Forma | ${weeping ? "Padajuća (grane se spuštaju ka zemlji)" : "Kuglasta (okrugla krošnja)"} |
| Visina kalema | oko 1,2 m |
| Starost sadnice | 2 godine |
| Širina krošnje | oko 70 cm |
| Položaj | Sunčano, zaklonjeno od jakog vetra |

## Kako se sadi

• Sadnicu izvadite iz kese neposredno pred sadnju.
• Iskopajte rupu oko **40 × 40 × 40 cm**.
• Postavite sadnicu na sredinu, raširite koren i zatrpajte zemljom tako da mesto kalemljenja bude **2–3 cm ispod površine**.
• Odmah pored stabla zabijte **čvrst kolac** i vežite stablo – krošnja je teška i vetar je lako lomi.
• Zalivajte često dok se sadnica dobro ne primi.

## Prihrana i nega

Ružama prija **fosforno đubrivo**: jednu šaku (oko supene kašike) rastvorite u 6 litara vode i jednom mesečno zalijte po litar rastvora oko svake ruže. Bar dva puta godišnje dodajte i opšte đubrivo za ruže.

Zemlju oko stabla redovno okopavajte i ne dozvolite da je korov preraste. Tokom sezone uklanjajte precvetale cvetove i po potrebi zaštitite ružu od bolesti i štetočina.

## Orezivanje ${weeping ? "padajuće" : "kuglaste"} stablašice

${weeping
  ? `• Kod padajućih formi ne skraćuju se sve grane – uklanjaju se samo **stare, osušene i oštećene** grane.
• Mladice iz tekuće godine se ne orezuju, jer one sledeće godine nose cvet.
• Precvetale cvetove sklanjajte tokom leta, odmah ispod vršnih listova.
• Posle nekoliko godina postepeno podmladite krošnju uklanjanjem najstarijih grana.`
  : `• Orezivanje počinje već prve godine; precvetale cvetove redovno uklanjajte tokom leta.
• U jesen krošnju skratite kao kod čajevki, da sneg ne bi polomio grane.
• U proleće uklonite izmrzle, suve i oštećene grane, kao i one koje rastu ka sredini krošnje.
• Glavne mladice skratite na **20–25 cm**, a bočne za trećinu.`}

## Zaštita preko zime

Krošnja stablašice je izložena mrazu više nego kod obične ruže. Pred jače zime obmotajte je jutom, papirom ili agrotekstilom, a stablo neka ostane vezano za kolac tokom cele godine.
`;

await fs.mkdir(DIR, { recursive: true });
for (const r of ROSES) await fs.writeFile(path.join(DIR, `${r[0]}.md`), text(r));
console.log(`Ruže stablašice: ${ROSES.length} opisa`);
