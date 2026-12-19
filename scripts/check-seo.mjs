// SEO provera izgrađenog sajta (dist/). Pokretanje: npm run check:seo  (posle npm run build:netlify)
//
// Čita SIROV HTML iz dist/ — isto ono što dobijaju pretraživači i AI roboti bez JavaScripta — i
// proverava: adresu sajta (nikad localhost / netlify.app), title, opis, canonical, jedan H1,
// ispravan JSON-LD, sitemap (samo kanonske, indeksabilne stranice), interne linkove (nema
// pokvarenih, nema linkova na preusmerenja), stranice bez ijednog linka ka njima.
//
// GREŠKA zaustavlja (izlaz 1); UPOZORENJE se samo ispisuje.
import { existsSync, readdirSync, readFileSync, statSync } from "node:fs";
import { join, relative } from "node:path";
import { resolveSiteUrl } from "./seo-files.mjs";

const root = process.cwd();
const dist = join(root, "dist");
try {
  process.loadEnvFile(join(root, ".env"));
} catch {
  // nema .env fajla
}
const SITE_URL = resolveSiteUrl(root);
const verbose = process.argv.includes("--verbose");

const errors = [];
const warnings = [];
const err = (msg) => errors.push(msg);
const warn = (msg) => warnings.push(msg);

function* walk(dir) {
  for (const name of readdirSync(dir)) {
    const path = join(dir, name);
    if (statSync(path).isDirectory()) yield* walk(path);
    else yield path;
  }
}

if (!existsSync(join(dist, "index.html"))) {
  console.error("dist/index.html ne postoji — prvo pokreni: npm run build:netlify");
  process.exit(1);
}

const decode = (s) =>
  s
    .replace(/&amp;/g, "&")
    .replace(/&quot;/g, '"')
    .replace(/&#x27;/g, "'")
    .replace(/&lt;/g, "<")
    .replace(/&gt;/g, ">");
const pick = (html, re) => decode((html.match(re) ?? [])[1] ?? "");

// --- 1) Stranice --------------------------------------------------------------
const pages = new Map(); // putanja → podaci
for (const file of walk(dist)) {
  if (!file.endsWith(".html")) continue;
  const rel = relative(dist, file).replace(/\\/g, "/");
  if (/^google[0-9a-f]+\.html$/.test(rel)) continue; // fajl za potvrdu Search Console-a
  const path = rel === "index.html" ? "/" : `/${rel.replace(/\.html$/, "")}`;
  const html = readFileSync(file, "utf8");
  const robots = [...html.matchAll(/<meta[^>]+name="robots"[^>]+content="([^"]*)"/gi)].map(
    (m) => m[1],
  );
  const body = html.replace(/<script[\s\S]*?<\/script>/gi, " ");
  const main = (body.match(/<main[\s\S]*?<\/main>/i) ?? [""])[0];
  pages.set(path, {
    path,
    html,
    title: pick(html, /<title[^>]*>([^<]*)<\/title>/i),
    description: pick(html, /<meta[^>]+name="description"[^>]+content="([^"]*)"/i),
    canonical: pick(html, /<link[^>]+rel="canonical"[^>]+href="([^"]*)"/i),
    ogUrl: pick(html, /property="og:url"[^>]+content="([^"]*)"/i),
    ogImage: pick(html, /property="og:image"[^>]+content="([^"]*)"/i),
    lang: pick(html, /<html[^>]+lang="([^"]*)"/i),
    noindex: robots.some((r) => /noindex/i.test(r)),
    h1: [...body.matchAll(/<h1[\s>]/gi)].length,
    words: main
      .replace(/<[^>]+>/g, " ")
      .split(/\s+/)
      .filter(Boolean).length,
    links: [...new Set([...body.matchAll(/<a\b[^>]*\bhref="(\/[^"#?]*)/gi)].map((m) => m[1]))],
    images: [...main.matchAll(/<img\b[^>]*>/gi)].map((m) => m[0]),
    jsonLd: [...html.matchAll(/<script[^>]+application\/ld\+json[^>]*>([\s\S]*?)<\/script>/gi)].map(
      (m) => m[1],
    ),
  });
}

const isSelfCanonical = (p) => p.canonical === SITE_URL + (p.path === "/" ? "/" : p.path);
const indexable = [...pages.values()].filter((p) => !p.noindex && isSelfCanonical(p));

for (const p of pages.values()) {
  const at = `${p.path}:`;
  // Zabranjene adrese. Jedini dozvoljen *.netlify.app je link ka autoru sajta u footeru.
  const bad = [...p.html.matchAll(/localhost(?::\d+)?|[a-z0-9-]+\.netlify\.app|prerender\.local/gi)]
    .map((m) => m[0])
    .filter((h) => h !== "velbyte.netlify.app");
  if (bad.length) err(`${at} zabranjena adresa u HTML-u: ${[...new Set(bad)].join(", ")}`);

  if (!p.title) err(`${at} nema <title>`);
  else if (p.title.length > 75) warn(`${at} title ima ${p.title.length} znakova: ${p.title}`);
  if (!p.description) err(`${at} nema meta opis`);
  else {
    if (p.description.length > 160) err(`${at} opis ima ${p.description.length} znakova`);
    if (/…$|\.\.\.$/.test(p.description)) warn(`${at} opis je presečen: ${p.description}`);
    if (p.description.length < 50 && !p.noindex)
      warn(`${at} opis je kratak (${p.description.length})`);
  }
  if (!p.canonical.startsWith(`${SITE_URL}/`))
    err(`${at} canonical nije na ${SITE_URL}: "${p.canonical}"`);
  if (p.ogUrl !== p.canonical) err(`${at} og:url (${p.ogUrl}) ≠ canonical (${p.canonical})`);
  if (!/^https:\/\//.test(p.ogImage)) err(`${at} og:image nije puna https adresa: "${p.ogImage}"`);
  if (p.lang !== "sr-Latn-RS") err(`${at} lang="${p.lang}" (očekivano sr-Latn-RS)`);
  if (p.h1 !== 1) err(`${at} broj <h1> je ${p.h1} (mora biti 1)`);

  const types = [];
  for (const raw of p.jsonLd) {
    try {
      const json = JSON.parse(raw);
      types.push(...[].concat(json["@type"] ?? []));
      const text = JSON.stringify(json);
      if (/"(url|item|@id|image|mainEntityOfPage|merchantReturnLink)":"\/[^"]*"/.test(text))
        err(`${at} JSON-LD (${json["@type"]}) ima relativnu adresu`);
      if (json["@type"] === "Product") {
        const o = json.offers;
        if (o && !(Number(o.price) > 0)) err(`${at} Product.offers.price nije > 0`);
        if (o && o.priceCurrency !== "RSD") err(`${at} Product.offers.priceCurrency nije RSD`);
        if (o?.priceValidUntil)
          err(`${at} Product ima priceValidUntil (akcije nemaju datum kraja)`);
        if (json.aggregateRating || json.review) err(`${at} Product ima ocene (na sajtu ih nema)`);
        if (!json.image?.length) warn(`${at} Product bez slike`);
      }
    } catch {
      err(`${at} neispravan JSON-LD`);
    }
  }
  if (types.includes("FAQPage") || types.includes("HowTo"))
    err(`${at} FAQPage/HowTo šema (ne koristi se)`);
  for (const t of ["Organization", "GardenStore", "WebSite"])
    if (!types.includes(t)) err(`${at} nedostaje šema ${t}`);
  if (p.path.split("/").length > 2 || p.path.length > 1)
    if (
      !types.includes("BreadcrumbList") &&
      !p.noindex &&
      !/^\/(politika|uslovi|povracaj)/.test(p.path)
    )
      warn(`${at} nema BreadcrumbList`);
  if (/^\/sadnice\/[^/]+\/[^/]+$/.test(p.path) && !types.includes("Product"))
    err(`${at} stranica proizvoda bez Product šeme`);
  if (/^\/saveti\/.+/.test(p.path) && !types.includes("Article"))
    err(`${at} savet bez Article šeme`);

  const noAlt = p.images.filter((i) => !/\balt="/.test(i)).length;
  if (noAlt) err(`${at} ${noAlt} slika bez alt atributa`);
  const noSize = p.images.filter((i) => !/\bwidth="/.test(i) || !/\bheight="/.test(i)).length;
  if (noSize) warn(`${at} ${noSize} slika bez width/height`);
  if (/\(kalem\)"/.test(p.html)) err(`${at} alt tekst „(kalem)”`);
  if (/Min\.\s*Minimalna/.test(p.html.replace(/<[^>]+>/g, "")))
    err(`${at} „Min. Minimalna” u tekstu`);
}

// --- 2) Duplirani naslovi i opisi među indeksabilnim stranicama ---------------
for (const key of ["title", "description"]) {
  const groups = new Map();
  for (const p of indexable) groups.set(p[key], [...(groups.get(p[key]) ?? []), p.path]);
  for (const [value, paths] of groups)
    if (paths.length > 1)
      warn(`isti ${key} na ${paths.length} stranice: "${value}" → ${paths.join(", ")}`);
}

// --- 3) Sitemap ---------------------------------------------------------------
const readLocs = (file) =>
  [...readFileSync(join(dist, file), "utf8").matchAll(/<loc>([^<]+)<\/loc>/g)].map((m) =>
    decode(m[1]),
  );
const sitemapUrls = [];
if (!existsSync(join(dist, "sitemap.xml"))) err("nema dist/sitemap.xml");
else
  for (const loc of readLocs("sitemap.xml")) {
    if (!loc.startsWith(`${SITE_URL}/`)) err(`sitemap.xml: mapa nije na ${SITE_URL}: ${loc}`);
    const file = loc.slice(SITE_URL.length + 1);
    if (!existsSync(join(dist, file))) err(`sitemap.xml: nema fajla ${file}`);
    else sitemapUrls.push(...readLocs(file));
  }
const sitemapPaths = new Set();
for (const url of sitemapUrls) {
  if (!url.startsWith(SITE_URL)) {
    err(`sitemap: adresa nije na ${SITE_URL}: ${url}`);
    continue;
  }
  const path = url.slice(SITE_URL.length) || "/";
  sitemapPaths.add(path);
  const p = pages.get(path);
  if (!p) err(`sitemap: ${path} nema statičku stranicu`);
  else if (p.noindex) err(`sitemap: ${path} je noindex`);
  else if (!isSelfCanonical(p))
    err(`sitemap: ${path} ima canonical na drugu adresu (${p.canonical})`);
}
for (const p of indexable)
  if (!sitemapPaths.has(p.path)) err(`${p.path}: indeksabilna stranica nije u sitemap-u`);
const lastmods = sitemapUrls.length
  ? [...readFileSync(join(dist, "sitemap-products.xml"), "utf8").matchAll(/<lastmod>([^<]+)/g)].map(
      (m) => m[1],
    )
  : [];
const today = new Date().toISOString().slice(0, 10);
if (lastmods.length && lastmods.every((d) => d === today))
  warn("sitemap-products.xml: svi lastmod datumi su današnji (sumnjivo — proveri izvor datuma)");

// --- 4) Interni linkovi -------------------------------------------------------
const DYNAMIC = /^\/(korpa|placanje|hvala|admin|porudzbina)(\/|$)/; // renderuje ih server
const inbound = new Map();
for (const p of pages.values())
  for (const link of p.links) {
    if (link.length > 1 && link.endsWith("/"))
      err(`${p.path}: link sa kosom crtom na kraju: ${link}`);
    if (/^\/(vrste|ponuda)(\/|$)/.test(link)) err(`${p.path}: link na preusmerenu adresu ${link}`);
    if (pages.has(link)) {
      if (link !== p.path) inbound.set(link, (inbound.get(link) ?? 0) + 1);
      continue;
    }
    if (DYNAMIC.test(link)) continue;
    if (existsSync(join(dist, decodeURIComponent(link)))) continue; // slika, ikonica, manifest…
    err(`${p.path}: pokvaren interni link ${link}`);
  }
for (const path of sitemapPaths)
  if (path !== "/" && !inbound.get(path))
    err(`${path}: nijedna druga stranica ne linkuje ka ovoj (siroče)`);

// --- 5) robots.txt i llms.txt -------------------------------------------------
for (const file of ["robots.txt", "llms.txt", "llms-full.txt"]) {
  if (!existsSync(join(dist, file))) {
    err(`nema dist/${file}`);
    continue;
  }
  const text = readFileSync(join(dist, file), "utf8");
  if (/localhost|netlify\.app/.test(text)) err(`${file}: sadrži localhost ili netlify.app`);
  if (file === "robots.txt") {
    if (!text.includes(`Sitemap: ${SITE_URL}/sitemap.xml`))
      err("robots.txt: nema ispravan red Sitemap");
    for (const rule of [
      "Disallow: /korpa",
      "Disallow: /placanje",
      "Disallow: /admin",
      "Disallow: /*?q=",
    ])
      if (!text.includes(rule)) err(`robots.txt: nedostaje "${rule}"`);
    for (const bot of [
      "OAI-SearchBot",
      "ChatGPT-User",
      "Claude-SearchBot",
      "Claude-User",
      "PerplexityBot",
      "Perplexity-User",
      "GPTBot",
      "ClaudeBot",
      "Google-Extended",
      "Applebot-Extended",
      "CCBot",
      "meta-externalagent",
      "Bytespider",
    ])
      if (!text.includes(`User-agent: ${bot}`)) err(`robots.txt: nema pravila za ${bot}`);
    if (/\/assets|\.css|\.js/.test(text.replace(/#.*$/gm, "")))
      err("robots.txt: zabranjuje CSS/JS/slike");
  } else if (!text.includes(SITE_URL)) err(`${file}: nema adresu sajta`);
}

// --- Izveštaj -----------------------------------------------------------------
const noindexCount = [...pages.values()].filter((p) => p.noindex).length;
const duplicateCount = [...pages.values()].filter((p) => !p.noindex && !isSelfCanonical(p)).length;
const thin = indexable.filter((p) => p.words < 150).map((p) => `${p.path} (${p.words})`);
console.log(`Adresa sajta: ${SITE_URL}`);
console.log(
  `Stranica u dist/: ${pages.size} | indeksabilnih: ${indexable.length} | noindex: ${noindexCount} | canonical na drugu adresu: ${duplicateCount} | u sitemap-u: ${sitemapPaths.size}`,
);
if (thin.length)
  console.log(
    `Stranice sa manje od 150 reči u <main>: ${thin.length}${verbose ? `\n  ${thin.join("\n  ")}` : " (--verbose za spisak)"}`,
  );
const show = (label, list) => {
  if (!list.length) return;
  console.log(`\n${label}: ${list.length}`);
  for (const m of verbose ? list : list.slice(0, 40)) console.log(`  - ${m}`);
  if (!verbose && list.length > 40) console.log(`  … još ${list.length - 40} (--verbose za sve)`);
};
show("UPOZORENJA", warnings);
show("GREŠKE", errors);
console.log(errors.length ? "\nSEO PROVERA NIJE PROŠLA." : "\nSEO provera je prošla.");
process.exit(errors.length ? 1 : 0);
