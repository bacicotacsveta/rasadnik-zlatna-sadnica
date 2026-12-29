// Fajlovi za pretraživače i AI asistente koji se prave pri buildu (poziva ih scripts/prerender.mjs):
// robots.txt, llms.txt, llms-full.txt i sitemap indeks sa četiri mape.
//
// Sve adrese se sastavljaju iz JEDNE vrednosti (src/config/site-url.json, ili VITE_SITE_URL ako
// je ispravna javna adresa). Podaci o rasadniku se čitaju iz src/config/site.ts i shop.ts, da
// isti telefon/adresa/pravila stoje na sajtu, u šemi i ovde.
import { execFileSync } from "node:child_process";
import { readFileSync } from "node:fs";
import { join } from "node:path";

// --- Adresa sajta ------------------------------------------------------------

/** Ista provera kao isPublicSiteUrl u src/config/site.ts: nikad localhost, IP ni *.netlify.app. */
export function isPublicSiteUrl(value) {
  if (!value) return false;
  try {
    const u = new URL(value);
    const host = u.hostname;
    return (
      u.protocol === "https:" &&
      host !== "localhost" &&
      !/^[\d.]+$/.test(host) &&
      !host.includes(":") &&
      !host.endsWith(".netlify.app") &&
      !host.endsWith(".local")
    );
  } catch {
    return false;
  }
}

export function resolveSiteUrl(root, envValue = process.env.VITE_SITE_URL) {
  const { siteUrl } = JSON.parse(readFileSync(join(root, "src/config/site-url.json"), "utf8"));
  if (envValue && !isPublicSiteUrl(envValue))
    console.warn(
      `[seo] VITE_SITE_URL="${envValue}" nije javna https adresa — koristi se ${siteUrl} (src/config/site-url.json)`,
    );
  return (isPublicSiteUrl(envValue) ? envValue : siteUrl).replace(/\/+$/, "");
}

// --- Podaci o rasadniku (iz koda sajta) --------------------------------------

/** Vrednost polja `key: "…"` iz izvornog fajla; baca grešku ako ga nema (build tada pada glasno). */
function field(source, key, file) {
  const m = source.match(new RegExp(`\\b${key}:\\s*\\n?\\s*"([^"]*)"`));
  if (!m) throw new Error(`[seo] polje "${key}" nije pronađeno u ${file}`);
  return m[1];
}

export function readSiteFacts(root) {
  const siteTs = readFileSync(join(root, "src/config/site.ts"), "utf8");
  const shopTs = readFileSync(join(root, "src/config/shop.ts"), "utf8");
  const f = (key) => field(siteTs, key, "src/config/site.ts");
  const min = shopTs.match(/MIN_ORDER_TOTAL\s*=\s*(\d+)/);
  if (!min) throw new Error("[seo] MIN_ORDER_TOTAL nije pronađen u src/config/shop.ts");
  return {
    name: f("name"),
    shortName: f("shortName"),
    description: f("description"),
    phone: f("phone"),
    phoneIntl: f("phoneIntl"),
    // Drugi broj nije obavezan (rasadnik trenutno ima jedan).
    phone2: siteTs.match(/\bphone2:\s*"([^"]*)"/)?.[1] ?? "",
    email: f("email"),
    complaintsEmail: f("complaintsEmail"),
    street: f("street"),
    city: f("city"),
    postalCode: f("postalCode"),
    hours:
      [...siteTs.matchAll(/days:\s*"([^"]+)",\s*time:\s*"([^"]+)"/g)]
        .map((m) => `${m[1].toLowerCase()} ${m[2]}`)
        .join(", ") || `${f("days").toLowerCase()} ${f("time")}`,
    minOrder: Number(min[1]),
  };
}

/** Saveti iz src/data/saveti.ts: slug, naslov, datum izmene, opis. */
export function readArticles(root) {
  const src = readFileSync(join(root, "src/data/saveti.ts"), "utf8");
  const re =
    /slug:\s*"([^"]+)",\s*title:\s*"([^"]+)"[\s\S]*?updated:\s*"(\d{4}-\d{2}-\d{2})"[\s\S]*?description:\s*"([^"]+)"/g;
  const out = [...src.matchAll(re)].map((m) => ({
    slug: m[1],
    title: m[2],
    updated: m[3],
    description: m[4],
  }));
  if (!out.length) throw new Error("[seo] nijedan savet nije pročitan iz src/data/saveti.ts");
  return out;
}

/** Datum poslednje izmene fajla u Git-u (GGGG-MM-DD), ili null ako Git nije dostupan. */
export function gitDate(root, ...files) {
  try {
    const out = execFileSync("git", ["log", "-1", "--format=%cs", "--", ...files], {
      cwd: root,
      encoding: "utf8",
      stdio: ["ignore", "pipe", "ignore"],
    }).trim();
    return /^\d{4}-\d{2}-\d{2}$/.test(out) ? out : null;
  } catch {
    return null;
  }
}

const maxDate = (...dates) => dates.filter(Boolean).sort().at(-1) ?? null;
const rsd = (n) => `${String(Math.round(n)).replace(/\B(?=(\d{3})+(?!\d))/g, ".")} RSD`;
const xml = (s) =>
  String(s)
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;");

// --- Katalog -----------------------------------------------------------------

/**
 * Sređuje katalog za sitemap i llms.txt.
 *  - kategorije: broj sadnica zajedno sa podkategorijama, najniža cena, datum poslednje izmene;
 *  - sadnice: `canonical: false` za duplikat (isti naziv i isti opis na drugoj adresi) — glavna
 *    je najstarija, isto pravilo kao fetchCanonicalPlant u src/lib/catalog.ts.
 */
export function buildCatalog(categories, plants, extra = []) {
  const price = (p) => (p.price_on_request || p.price == null ? null : (p.sale_price ?? p.price));
  const byCategory = new Map();
  for (const p of plants) {
    const list = byCategory.get(p.category.slug) ?? [];
    list.push(p);
    byCategory.set(p.category.slug, list);
  }
  // Dodatne kategorije: sadnica se broji i tamo (adresa joj ostaje u glavnoj kategoriji).
  const byId = new Map(plants.filter((p) => p.id).map((p) => [p.id, p]));
  for (const l of extra) {
    const p = byId.get(l.plant_id);
    if (!p || !l.category?.slug) continue;
    const list = byCategory.get(l.category.slug) ?? [];
    list.push(p);
    byCategory.set(l.category.slug, list);
  }
  const sorted = [...categories].sort(
    (a, b) => (a.sort_order ?? 0) - (b.sort_order ?? 0) || a.name.localeCompare(b.name, "sr"),
  );
  const cats = sorted.map((c) => {
    const children = sorted.filter((x) => x.parent_id === c.id);
    const own = [c, ...children].flatMap((x) => byCategory.get(x.slug) ?? []);
    const prices = own.map(price).filter((x) => x != null);
    return {
      slug: c.slug,
      name: c.name,
      parentSlug: sorted.find((x) => x.id === c.parent_id)?.slug ?? null,
      path: `/sadnice/${c.slug}`,
      count: own.length,
      minPrice: prices.length ? Math.min(...prices) : null,
      lastmod: maxDate(...own.map((p) => p.updated_at?.slice(0, 10))),
    };
  });

  const groups = new Map();
  for (const p of plants) {
    const key = `${p.name}\u0000${p.description ?? ""}`;
    const list = groups.get(key) ?? [];
    list.push(p);
    groups.set(key, list);
  }
  const primary = new Map();
  for (const list of groups.values()) {
    const first = [...list].sort(
      (a, b) => a.created_at.localeCompare(b.created_at) || a.slug.localeCompare(b.slug),
    )[0];
    for (const p of list) primary.set(p, first);
  }
  const items = plants.map((p) => ({
    slug: p.slug,
    name: p.name,
    categorySlug: p.category.slug,
    path: `/sadnice/${p.category.slug}/${p.slug}`,
    price: price(p),
    image: p.image_url || null,
    lastmod: p.updated_at?.slice(0, 10) ?? null,
    canonical: primary.get(p) === p,
    canonicalPath: `/sadnice/${primary.get(p).category.slug}/${primary.get(p).slug}`,
  }));
  return { categories: cats, plants: items, lastmod: maxDate(...items.map((p) => p.lastmod)) };
}

// --- robots.txt --------------------------------------------------------------

export function robotsTxt(siteUrl) {
  // Stranice koje ne treba čitati: admin, korpa i tok porudžbine, rezultati interne pretrage.
  const rules = `Allow: /
Disallow: /admin
Disallow: /korpa
Disallow: /placanje
Disallow: /hvala
Disallow: /porudzbina
Disallow: /*?q=
Disallow: /*&q=`;
  return `# robots.txt — ${siteUrl}
# Pravi ga scripts/seo-files.mjs pri svakom buildu. Ne menjati u dist/, menjati u skripti.

# 1) Pretraživači i svi ostali roboti
User-agent: *
${rules}

# ============================================================================
# AI ROBOTI — tri grupe. Da promenite odluku za neku grupu, zamenite njen blok
# pravila sa:   Disallow: /
# Nazivi su provereni u zvaničnoj dokumentaciji proizvođača 2. 12. 2026.
# ============================================================================

# 2) AI PRETRAGA I POSETE NA ZAHTEV KORISNIKA — DOZVOLJENO
#    Ovi roboti čitaju sajt da bi ga naveli kao izvor u odgovoru (ChatGPT pretraga,
#    Claude, Perplexity, Meta AI). Zabrana = sajt se ne pojavljuje u tim odgovorima.
User-agent: OAI-SearchBot
User-agent: ChatGPT-User
User-agent: Claude-SearchBot
User-agent: Claude-User
User-agent: PerplexityBot
User-agent: Perplexity-User
User-agent: Meta-WebIndexer
${rules}

# 3) TRENIRANJE AI MODELA — DOZVOLJENO (odluka vlasnika)
#    Sadržaj sme da se koristi za učenje modela. Google-Extended i Applebot-Extended
#    ne čitaju sajt sami: samo određuju sme li već pročitan sadržaj u treniranje.
User-agent: GPTBot
User-agent: ClaudeBot
User-agent: Google-Extended
User-agent: Applebot-Extended
User-agent: CCBot
User-agent: meta-externalagent
${rules}

# 4) ZABRANJENO — agresivni roboti koji često ne poštuju robots.txt
User-agent: Bytespider
Disallow: /

Sitemap: ${siteUrl}/sitemap.xml
`;
}

// --- llms.txt ----------------------------------------------------------------

const address = (f) => `${f.street}, ${f.postalCode} ${f.city}, Srbija`;

function orderingRules(f) {
  return [
    `Poručivanje: preko sajta (korpa, bez registracije) ili telefonom ${f.phone} (${f.phoneIntl}).`,
    `Plaćanje: isključivo pouzećem — kuriru, pri preuzimanju pošiljke. Nema online plaćanja ni avansa.`,
    `Dostava: kurirskom službom na teritoriji cele Srbije, pošiljke se šalju dva puta nedeljno, isporuka najčešće u roku od 5 radnih dana od potvrde porudžbine (u jeku sezone sadnje može duže).`,
    `Cena dostave: nije uračunata u cenu na sajtu; naplaćuje je kurirska služba, okvirno oko 700 RSD po paketu, do oko 1.000 RSD za više od 50 sadnica. Tačan iznos se potvrđuje telefonom.`,
    `Minimalna porudžbina: ${rsd(f.minOrder)} (bez dostave).`,
    `Cene: u dinarima (RSD). Dostupne su maloprodajne i veleprodajne cene, popust za veće količine i proizvodnja sadnog materijala po dogovoru.`,
    `Reklamacije: oštećenja nastala u transportu prihvataju se 100% (zamena sadnice ili povraćaj novca); ${f.complaintsEmail}.`,
    `Odustanak od kupovine: zakonski rok od 14 dana od preuzimanja.`,
  ];
}

const pagesBlock = (siteUrl) => `## O rasadniku i pravila kupovine

- [O nama](${siteUrl}/o-nama): ko je rasadnik, šta prodaje, kako se poručuje
- [Kontakt](${siteUrl}/kontakt): telefon, email, adresa, radno vreme
- [Informacije o dostavi](${siteUrl}/informacije-o-dostavi): način i rok isporuke, cena dostave, pouzeće, česta pitanja
- [Povraćaj i reklamacije](${siteUrl}/povracaj): odustanak u roku od 14 dana, povraćaj novca, oštećena pošiljka
- [Uslovi korišćenja i kupovine](${siteUrl}/uslovi-koriscenja)
- [Politika privatnosti](${siteUrl}/politika-privatnosti)`;

export function llmsTxt({ siteUrl, facts: f, catalog, articles }) {
  const main = catalog.categories.filter((c) => !c.parentSlug && c.count > 0);
  return `# ${f.name}

> ${f.description}

${f.name} (kraće: ${f.shortName}) je rasadnik sa online prodavnicom. Sajt je na srpskom jeziku (latinica), cene su u dinarima (RSD). Trenutno je u ponudi ${catalog.plants.filter((p) => p.canonical).length} sadnica.

- Adresa: ${address(f)}
- Telefon: ${f.phone} (${f.phoneIntl})${f.phone2 ? `; drugi broj: ${f.phone2}` : ""}
- Email: ${f.email}
- Radno vreme: ${f.hours}

## Kupovina

${orderingRules(f)
  .map((r) => `- ${r}`)
  .join("\n")}

## Kategorije sadnica

- [Sve kategorije](${siteUrl}/sadnice): pregled cele ponude
${main
  .map(
    (c) =>
      `- [${c.name}](${siteUrl}${c.path}): ${c.count} u ponudi${c.minPrice != null ? `, cene od ${rsd(c.minPrice)}` : ""}`,
  )
  .join("\n")}
- [Proizvodi na akciji](${siteUrl}/akcija): sadnice po sniženim cenama

## Saveti za sadnju

${articles.map((a) => `- [${a.title}](${siteUrl}/saveti/${a.slug}): ${a.description}`).join("\n")}

${pagesBlock(siteUrl)}

## Opširnije

- [llms-full.txt](${siteUrl}/llms-full.txt): sve kategorije, podkategorije i sadnice sa cenama
`;
}

export function llmsFullTxt({ siteUrl, facts: f, catalog, articles }) {
  const main = catalog.categories.filter((c) => !c.parentSlug && c.count > 0);
  const section = (c, level) => {
    const own = catalog.plants.filter((p) => p.categorySlug === c.slug && p.canonical);
    const kids = catalog.categories.filter((x) => x.parentSlug === c.slug && x.count > 0);
    return [
      `${"#".repeat(level)} [${c.name}](${siteUrl}${c.path})`,
      "",
      `${c.count} u ponudi${c.minPrice != null ? `, cene od ${rsd(c.minPrice)}` : ""}.`,
      "",
      ...own.map(
        (p) =>
          `- [${p.name}](${siteUrl}${p.path}): ${p.price != null ? rsd(p.price) : "cena na upit"}`,
      ),
      ...(own.length ? [""] : []),
      ...kids.flatMap((k) => section(k, level + 1)),
    ];
  };
  return `# ${f.name} — cela ponuda

> ${f.description}

Ovaj fajl je opširna verzija [llms.txt](${siteUrl}/llms.txt). Cene i stanje se menjaju; merodavna je stranica sadnice na sajtu. Stanje na dan: ${catalog.lastmod ?? "nepoznato"} (poslednja izmena kataloga).

- Adresa: ${address(f)}
- Telefon: ${f.phone} (${f.phoneIntl})${f.phone2 ? `; drugi broj: ${f.phone2}` : ""}
- Email: ${f.email}; reklamacije: ${f.complaintsEmail}
- Radno vreme: ${f.hours}

## Kupovina

${orderingRules(f)
  .map((r) => `- ${r}`)
  .join("\n")}

## Ponuda po kategorijama

${main.flatMap((c) => section(c, 3)).join("\n")}
## Saveti za sadnju

${articles.map((a) => `- [${a.title}](${siteUrl}/saveti/${a.slug}): ${a.description}`).join("\n")}

${pagesBlock(siteUrl)}
`;
}

// --- Sitemap -----------------------------------------------------------------

function urlset(siteUrl, entries, { images = false } = {}) {
  return `<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9"${
    images ? ' xmlns:image="http://www.google.com/schemas/sitemap-image/1.1"' : ""
  }>
${entries
  .map(
    (e) => `  <url>
    <loc>${xml(siteUrl + e.path)}</loc>${
      e.lastmod
        ? `
    <lastmod>${e.lastmod}</lastmod>`
        : ""
    }${
      images && e.image
        ? `
    <image:image><image:loc>${xml(/^https?:\/\//.test(e.image) ? e.image : siteUrl + e.image)}</image:loc></image:image>`
        : ""
    }
  </url>`,
  )
  .join("\n")}
</urlset>
`;
}

/**
 * Sitemap indeks + četiri mape. U mape ulaze SAMO stranice koje su indeksabilne i kanonske:
 * bez praznih kategorija, bez duplikata sadnica, bez korpe/plaćanja/pretrage.
 * `lastmod` je stvaran datum (izmena sadnice u bazi, izmena teksta u Git-u); ako se ne zna,
 * izostavlja se — nikad se ne upisuje datum builda.
 *
 * @param pages [{ path, lastmod }] — statičke stranice
 * @returns { "sitemap.xml": "...", "sitemap-pages.xml": "...", ... }
 */
export function sitemaps({ siteUrl, pages, catalog, articles }) {
  const files = {
    "sitemap-pages.xml": { entries: pages },
    "sitemap-categories.xml": {
      entries: catalog.categories.filter((c) => c.count > 0),
    },
    "sitemap-products.xml": {
      entries: catalog.plants.filter((p) => p.canonical),
      images: true,
    },
    "sitemap-articles.xml": {
      entries: [
        { path: "/saveti", lastmod: maxDate(...articles.map((a) => a.updated)) },
        ...articles.map((a) => ({ path: `/saveti/${a.slug}`, lastmod: a.updated })),
      ],
    },
  };
  const out = {};
  const index = [];
  for (const [name, { entries, images }] of Object.entries(files)) {
    if (!entries.length) continue; // npr. baza nedostupna pri buildu → bez prazne mape
    out[name] = urlset(siteUrl, entries, { images });
    index.push({ name, lastmod: maxDate(...entries.map((e) => e.lastmod)) });
  }
  out["sitemap.xml"] = `<?xml version="1.0" encoding="UTF-8"?>
<sitemapindex xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
${index
  .map(
    (s) => `  <sitemap>
    <loc>${xml(`${siteUrl}/${s.name}`)}</loc>${
      s.lastmod
        ? `
    <lastmod>${s.lastmod}</lastmod>`
        : ""
    }
  </sitemap>`,
  )
  .join("\n")}
</sitemapindex>
`;
  return { files: out, urlCount: Object.values(files).reduce((n, f) => n + f.entries.length, 0) };
}
