// Jednokratni uvoz kataloga (kategorije + sadnice + slike) iz WooCommerce Store API-ja.
// Pokretanje: node scripts/import-katalog.mjs
// Izlaz:
//   public/sadnice/<slug>[-N].webp                 — slike (optimizovane, max 900px)
//   supabase/katalog-zlatna-sadnica-1-kategorije.sql
//   supabase/katalog-zlatna-sadnica-2..N-sadnice.sql (podeljeno zbog veličine SQL Editora)
import fs from "node:fs/promises";
import path from "node:path";
import sharp from "sharp";

const SOURCE = "https://rasadnikmango.rs/wp-json/wc/store/v1";
const ROOT = path.resolve(import.meta.dirname, "..");
const IMG_DIR = path.join(ROOT, "public", "sadnice");
const UA = { "User-Agent": "Mozilla/5.0 (katalog import)" };
const BRAND = "Rasadnik Zlatna Sadnica";

// ---------------------------------------------------------------------------
// Novo stablo kategorija. `from` = slug(ovi) kategorija na izvoru.
// Redosled u nizu `PRIORITY` određuje u koju (jednu) kategoriju ide sadnica
// koja je na izvoru bila u više kategorija.
// ---------------------------------------------------------------------------
const TREE = [
  {
    slug: "sadnice-voca", name: "Sadnice voća", desc:
      "Kalemljene sadnice jabuke, kruške, šljive, trešnje, višnje, kajsije, breskve, nektarine, dunje, mušmule, badema, lešnika i oraha iz Velike Drenove.",
    children: [
      ["sadnice-jabuke", "Sadnice jabuke", ["jabuke"], "Letnje, jesenje i zimske sorte jabuke — od starih domaćih do savremenih rodnih sorti."],
      ["sadnice-kruske", "Sadnice kruške", ["kruske"], "Rane i kasne sorte kruške za domaćinstvo i zasad."],
      ["sadnice-sljive", "Sadnice šljive", ["sadnice-sljive"], "Šljive za rakiju, sušenje i stonu upotrebu."],
      ["sadnice-tresnje", "Sadnice trešnje", ["sadnice-tresnje"], "Krupnoplodne, čvrste i rodne sorte trešnje."],
      ["sadnice-visnje", "Sadnice višnje", ["sadnice-visnje"], "Rodne sorte višnje za sok, slatko i kolače."],
      ["sadnice-kajsije", "Sadnice kajsije", ["sadnice-kajsije"], "Rane i kasne kajsije otporne na prolećne mrazeve."],
      ["sadnice-breskve", "Sadnice breskve", ["sadnice-breskve"], "Žutomesne i belomesne breskve, rane do kasne."],
      ["sadnice-nektarine", "Sadnice nektarine", ["sadnice-nektarine-sadnice-voca"], "Nektarine krupnog, sočnog i slatkog ploda."],
      ["sadnice-dunje", "Sadnice dunje", ["sadnice-dunje"], "Mirisne dunje za slatko, kompot i rakiju."],
      ["sadnice-musmule", "Sadnice mušmule", ["sadnice-musmule"], "Domaća i krupnoplodna mušmula, skromnih zahteva."],
      ["sadnice-badema", "Sadnice badema", ["sadnice-badema"], "Badem za toplije položaje i domaće dvorište."],
      ["sadnice-lesnika", "Sadnice lešnika", ["sadnice-lesnika"], "Krupnoplodne sorte leske za zasad i okućnicu."],
      ["sadnice-oraha", "Sadnice oraha", ["sadnice-oraha"], "Kalemljeni orasi poznatih, rodnih sorti."],
    ],
  },
  { slug: "stare-sorte-voca", name: "Stare sorte voća", from: ["stare-sorte-voca"], desc:
      "Stare domaće sorte jabuke, kruške, šljive i drugog voća — otporne, mirisne i ukusne kao nekada." },
  { slug: "stubasto-i-mini-voce", name: "Stubasto i mini voće", from: ["mini-i-patuljasto"], desc:
      "Stubaste i patuljaste voćke za male bašte, terase i saksije." },
  { slug: "bobicasto-i-jagodicasto-voce", name: "Bobičasto i jagodičasto voće", from: ["bobicasto-voce", "jagodicasto-voce"], desc:
      "Malina, kupina, borovnica, ribizla, aronija, jagoda i drugo bobičasto voće." },
  { slug: "tropsko-i-egzoticno-voce", name: "Tropsko i egzotično voće", from: ["egzoticno-voce"], desc:
      "Kivi, smokva, nar, kaki, asimina i druge egzotične vrste koje uspevaju kod nas." },
  {
    slug: "sadnice-vinove-loze", name: "Sadnice vinove loze", desc:
      "Lozni kalemovi iz Velike Drenove: stone sorte za jelo i vinske sorte za vino i rakiju.",
    children: [
      ["stone-sorte-vinove-loze", "Stone sorte", ["stone-sorte-vinove-loze"], "Rane i kasne stone sorte grožđa, sa semenkama i besemene."],
      ["vinske-sorte-vinove-loze", "Vinske sorte", ["vinske-sorte-vinove-loze", "sadnice-vinove-loze"], "Bele i crne vinske sorte za kvalitetno vino."],
    ],
  },
  {
    slug: "sadnice-ruza", name: "Sadnice ruža", desc:
      "Ruže stablašice, čajevke, polijante i puzavice — za baštu, ulaz i saksiju.",
    children: [
      ["ruze-stablasice", "Ruže stablašice", ["sadnice-ruze-stablasice"], "Ruže kalemljene na stablo — elegantan ukras svakog dvorišta."],
      ["ruze-cajevke", "Ruže čajevke", ["ruze-cajevke"], "Krupni, mirisni cvetovi na dugim drškama, idealni za rez."],
      ["ruze-polijante", "Ruže polijante", ["ruze-polijante"], "Bogato cvetanje u grozdovima, za leje i bordure."],
      ["ruze-puzavice", "Ruže puzavice", ["ruze-puzavice"], "Penjačice za ograde, lukove i pergole."],
    ],
  },
  { slug: "ukrasno-drvece", name: "Ukrasno drveće i žbunje", from: ["ukrasno-drvece"], desc:
      "Ukrasno drveće i žbunje za hlad, živu ogradu i lepše dvorište." },
  { slug: "cetinari", name: "Četinari", from: ["cetinari"], desc:
      "Jele, smrče, borovi, tuje i drugi četinari zimzelene lepote." },
  { slug: "bastensko-cvece", name: "Baštensko cveće", from: ["sadnice-bastenskog-cveca"], desc:
      "Trajnice i cvetnice za leje, saksije i žardinjere." },
];

// Leaf kategorije: { slug, name, from[], desc, parent? }
const LEAVES = [];
TREE.forEach((t) => {
  if (t.children) t.children.forEach(([slug, name, from, desc]) => LEAVES.push({ slug, name, from, desc, parent: t.slug }));
  else LEAVES.push(t);
});
const PRIORITY = [
  ...LEAVES.filter((l) => l.parent === "sadnice-voca"),
  ...LEAVES.filter((l) => l.parent === "sadnice-ruza"),
  ...LEAVES.filter((l) => l.parent === "sadnice-vinove-loze"),
  ...["stubasto-i-mini-voce", "tropsko-i-egzoticno-voce", "bobicasto-i-jagodicasto-voce", "stare-sorte-voca", "cetinari", "ukrasno-drvece", "bastensko-cvece"].map((s) => LEAVES.find((l) => l.slug === s)),
];
const MANUAL = { "srebrna-jelka": "cetinari" };

// ---------------------------------------------------------------------------
const decode = (s) =>
  s
    .replace(/&nbsp;/g, " ")
    .replace(/&amp;/g, "&")
    .replace(/&quot;/g, '"')
    .replace(/&#0?39;|&#8217;|&rsquo;/g, "’")
    .replace(/&#8216;|&lsquo;/g, "‘")
    .replace(/&#8220;|&ldquo;|&#8222;|&bdquo;/g, "„")
    .replace(/&#8221;|&rdquo;/g, "“")
    .replace(/&#8211;|&ndash;/g, "–")
    .replace(/&#8212;|&mdash;/g, "—")
    .replace(/&#8230;|&hellip;/g, "…")
    .replace(/&lt;/g, "<")
    .replace(/&gt;/g, ">")
    .replace(/&#(\d+);/g, (_, n) => String.fromCodePoint(+n));

const rebrand = (s) =>
  s
    .replace(/(?:www\.)?rasadnikmango\.rs\S*/gi, "")
    .replace(/Rasadnik(?:a|u|om)?\s+[„"“]?Mango[“"”]?/g, BRAND)
    .replace(/rasadnik(?:a|u|om)?\s+[„"“]?Mango[“"”]?/g, "rasadnik Zlatna Sadnica")
    .replace(/\biz Rasadnika Zlatna Sadnica\b/g, `iz rasadnika Zlatna Sadnica`)
    .replace(/(?:\+381|0)6\d[\s/-]?\d{3}[\s-]?\d{3,4}/g, "")
    .replace(/Ostale sadnice mo[zž]ete pogledati na sajtu\s*\.?/gi, "");

/** HTML opis → čist tekst: pasusi, „## Podnaslov”, „• stavka”. */
function toText(html, name) {
  let s = html
    .replace(/<(script|style|figure|img)[\s\S]*?(<\/\1>|\/?>)/gi, "")
    .replace(/<thead[\s\S]*?<\/thead>/gi, "")
    .replace(/<tr[^>]*>([\s\S]*?)<\/tr>/gi, (_, row) => {
      if (!/<td/i.test(row)) return "";
      const cells = [...row.matchAll(/<t[dh][^>]*>([\s\S]*?)<\/t[dh]>/gi)].map((m) => m[1].replace(/<[^>]+>/g, "").trim()).filter(Boolean);
      return cells.length ? `\n• ${cells.join(": ")}\n` : "";
    })
    .replace(/<h[1-6][^>]*>([\s\S]*?)<\/h[1-6]>/gi, (_, t) => `\n\n## ${t.replace(/<[^>]+>/g, "").trim()}\n\n`)
    .replace(/<li[^>]*>([\s\S]*?)<\/li>/gi, (_, t) => `\n• ${t.replace(/<[^>]+>/g, "").trim()}\n`)
    .replace(/<br\s*\/?>/gi, "\n")
    .replace(/<\/(p|div|ul|ol|table|blockquote)>/gi, "\n\n")
    .replace(/<hr[^>]*>/gi, "\n\n")
    .replace(/<[^>]+>/g, "");
  s = rebrand(decode(s));
  const lines = s
    .split("\n")
    .map((l) => l.replace(/[ \t\u00a0]+/g, " ").trim())
    .filter((l) => l && l !== "##" && l !== "•");
  // Prvi podnaslov je obično samo ponovljen naziv sadnice.
  const norm = (x) => x.replace(/^## /, "").toLowerCase().replace(/[^a-z0-9čćšžđ]/g, "");
  if (lines[0] && lines[0].startsWith("## ") && norm(lines[0]) === norm(name)) lines.shift();
  // Spoji u blokove: podnaslov i nabrajanja kao zasebni redovi, pasusi razdvojeni praznim redom.
  const out = [];
  for (const l of lines) {
    const prev = out[out.length - 1];
    if (l.startsWith("• ") && prev && prev.startsWith("• ")) out[out.length - 1] = `${prev}\n${l}`;
    else out.push(l);
  }
  let text = out.join("\n\n").replace(/\n{3,}/g, "\n\n").trim();
  if (text.length > 15000) text = text.slice(0, text.lastIndexOf("\n\n", 15000)).trim();
  return text;
}

const slugify = (s) =>
  s
    .toLowerCase()
    .replace(/đ/g, "dj")
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-+|-+$/g, "")
    .slice(0, 90)
    .replace(/-+$/g, "");

const q = (s) => (s == null ? "null" : `'${String(s).replace(/'/g, "''")}'`);
const arr = (a) => (a.length ? `array[${a.map(q).join(", ")}]::text[]` : `'{}'::text[]`);

async function getJson(url) {
  const r = await fetch(url, { headers: UA });
  if (!r.ok) throw new Error(`${r.status} ${url}`);
  return r.json();
}

async function saveImage(src, file) {
  const dest = path.join(IMG_DIR, file);
  try {
    await fs.access(dest);
    return `/sadnice/${file}`;
  } catch {}
  const r = await fetch(encodeURI(decodeURI(src)), { headers: UA });
  if (!r.ok) throw new Error(`${r.status} ${src}`);
  const buf = Buffer.from(await r.arrayBuffer());
  await sharp(buf).rotate().resize({ width: 900, height: 900, fit: "inside", withoutEnlargement: true }).webp({ quality: 80 }).toFile(dest);
  return `/sadnice/${file}`;
}

async function pool(items, n, fn) {
  const res = new Array(items.length);
  let i = 0;
  await Promise.all(
    Array.from({ length: n }, async () => {
      while (i < items.length) {
        const k = i++;
        res[k] = await fn(items[k], k);
      }
    }),
  );
  return res;
}

// ---------------------------------------------------------------------------
const products = [];
for (let page = 1; ; page++) {
  const batch = await getJson(`${SOURCE}/products?per_page=100&page=${page}`);
  products.push(...batch);
  if (batch.length < 100) break;
}
console.log(`Proizvoda: ${products.length}`);
await fs.mkdir(IMG_DIR, { recursive: true });

const used = new Set();
const plants = (
  await pool(products, 6, async (p) => {
    const name = rebrand(decode(p.name)).replace(/\s+/g, " ").trim().slice(0, 160);
    let slug = slugify(decode(p.slug).replace(/%[0-9a-f]{2}/gi, "")) || slugify(name);
    const srcSlugs = p.categories.map((c) => c.slug);
    let leaf = MANUAL[slug] ?? PRIORITY.find((l) => l.from.some((f) => srcSlugs.includes(f)))?.slug;
    if (!leaf && srcSlugs.includes("sadnice-voca")) leaf = "stare-sorte-voca";
    if (!leaf) {
      console.warn(`! Bez kategorije: ${name} (${srcSlugs.join(",")})`);
      return null;
    }
    while (used.has(slug)) slug = `${slug}-2`;
    used.add(slug);

    const imgs = [];
    for (const [i, im] of p.images.slice(0, 9).entries()) {
      try {
        imgs.push(await saveImage(im.src, `${slug}${i ? `-${i + 1}` : ""}.webp`));
      } catch (e) {
        console.warn(`! Slika: ${e.message}`);
      }
    }
    const regular = Number(p.prices.regular_price) || null;
    const sale = p.on_sale ? Number(p.prices.sale_price) || null : null;
    return {
      name,
      slug,
      leaf,
      description: toText(p.description || p.short_description || "", name),
      price: regular,
      sale_price: sale && regular && sale < regular ? sale : null,
      price_on_request: !regular,
      image_url: imgs[0] ?? null,
      hover_image_url: imgs[1] ?? null,
      gallery_urls: imgs.slice(1),
      stock_status: p.is_in_stock ? "in_stock" : "out_of_stock",
    };
  })
).filter(Boolean);

// Slika kategorije = slika prve sadnice iz nje (ili iz podkategorije).
const catImage = (slug) => {
  const leaves = LEAVES.filter((l) => l.slug === slug || l.parent === slug).map((l) => l.slug);
  return plants.find((p) => leaves.includes(p.leaf) && p.image_url)?.image_url ?? null;
};

// ---------------------------------------------------------------------------
const header = (title) => `-- =====================================================================
-- ${BRAND} — ${title}
-- Generisano: node scripts/import-katalog.mjs (ne menjati ručno).
-- Nalepi CEO fajl u Supabase → SQL Editor → Run. Pokreće se POSLE schema.sql,
-- redom: 1-kategorije, pa 2, 3… (sadnice). Bezbedno je pokrenuti više puta:
-- postojeće sadnice (po slug-u) se ne diraju.
-- =====================================================================
`;

let catSql = header("kategorije i podkategorije") + "begin;\n\n";
catSql += "insert into public.categories as c (name, slug, description, image_url, parent_id, sort_order)\nvalues\n";
catSql += TREE.map((t, i) => `  (${q(t.name)}, ${q(t.slug)}, ${q(t.desc)}, ${q(catImage(t.slug))}, null, ${i + 1})`).join(",\n");
catSql += "\non conflict (slug) do update set name = excluded.name, description = coalesce(c.description, excluded.description),\n  image_url = coalesce(c.image_url, excluded.image_url), parent_id = null, sort_order = excluded.sort_order;\n\n";
const subs = TREE.flatMap((t) => (t.children ?? []).map((ch, i) => ({ parent: t.slug, slug: ch[0], name: ch[1], desc: ch[3], i })));
catSql += "insert into public.categories as c (name, slug, description, image_url, parent_id, sort_order)\nselect v.name, v.slug, v.description, v.image_url, p.id, v.sort_order\nfrom (values\n";
catSql += subs.map((s) => `  (${q(s.name)}, ${q(s.slug)}, ${q(s.desc)}, ${q(catImage(s.slug))}, ${q(s.parent)}, ${s.i + 1})`).join(",\n");
catSql += "\n) as v(name, slug, description, image_url, parent_slug, sort_order)\njoin public.categories p on p.slug = v.parent_slug\n";
catSql += "on conflict (slug) do update set name = excluded.name, description = coalesce(c.description, excluded.description),\n  image_url = coalesce(c.image_url, excluded.image_url), parent_id = excluded.parent_id, sort_order = excluded.sort_order;\n\ncommit;\n";

const sqlFiles = [["katalog-zlatna-sadnica-1-kategorije.sql", catSql]];
const CHUNK = 40;
for (let i = 0; i < plants.length; i += CHUNK) {
  const part = plants.slice(i, i + CHUNK);
  const n = sqlFiles.length + 1;
  let s = header(`sadnice, deo ${n - 1} (${i + 1}–${i + part.length} od ${plants.length})`) + "begin;\n\n";
  s += "insert into public.plants (name, slug, description, category_id, price, sale_price, price_on_request, image_url, hover_image_url, gallery_urls, stock_status, is_active)\n";
  s += "select v.name, v.slug, v.description, c.id, v.price, v.sale_price, v.price_on_request, v.image_url, v.hover_image_url, v.gallery_urls, v.stock_status::public.stock_status, true\nfrom (values\n";
  s += part
    .map(
      (p) =>
        `  (${q(p.name)}, ${q(p.slug)}, ${q(p.description)}, ${q(p.leaf)}, ${p.price ?? "null"}::numeric, ${p.sale_price ?? "null"}::numeric, ${p.price_on_request}, ${q(p.image_url)}, ${q(p.hover_image_url)}, ${arr(p.gallery_urls)}, ${q(p.stock_status)})`,
    )
    .join(",\n");
  s += "\n) as v(name, slug, description, category_slug, price, sale_price, price_on_request, image_url, hover_image_url, gallery_urls, stock_status)\njoin public.categories c on c.slug = v.category_slug\non conflict (slug) do nothing;\n\ncommit;\n";
  sqlFiles.push([`katalog-zlatna-sadnica-${n}-sadnice.sql`, s]);
}
for (const [f, s] of sqlFiles) await fs.writeFile(path.join(ROOT, "supabase", f), s);

const byLeaf = {};
plants.forEach((p) => (byLeaf[p.leaf] = (byLeaf[p.leaf] ?? 0) + 1));
console.log(byLeaf);
console.log(`Sadnica: ${plants.length}, SQL fajlova: ${sqlFiles.length}`);
