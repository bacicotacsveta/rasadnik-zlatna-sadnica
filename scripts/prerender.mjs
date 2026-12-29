// Statički HTML posle builda za Netlify. Pokreće se automatski: npm run build:netlify
//
// Poziva izgrađenu serversku funkciju (istu koja inače pravi stranice) i njen HTML snima u dist/,
// pa Netlify te stranice služi kao obične fajlove — bez čekanja na funkciju.
//
// Prave se SVE javne stranice: početna, ponuda, sve kategorije, sve sadnice, saveti, O nama,
// Kontakt, dostava i pravne stranice. Spisak kategorija i sadnica čita se iz baze javnim ključem
// (RLS vraća samo aktivne sadnice). Korpa, plaćanje, „hvala" i admin se NE prave — njih uvek
// renderuje server.
//
// Ovde nastaju i fajlovi za pretraživače i AI asistente (scripts/seo-files.mjs):
// sitemap.xml (indeks) + četiri mape, robots.txt, llms.txt i llms-full.txt.
//
// Stranica koja ovde ne postoji (npr. sadnica dodata posle builda) i dalje radi: pravi je server.
// Zastareli podaci na statičkim stranicama (cena, stanje) osvežavaju se u browseru odmah po
// otvaranju (src/components/site/CatalogLive.tsx).
import { appendFileSync, mkdirSync, readdirSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { pathToFileURL } from "node:url";
import {
  buildCatalog,
  gitDate,
  llmsFullTxt,
  llmsTxt,
  readArticles,
  readSiteFacts,
  resolveSiteUrl,
  robotsTxt,
  sitemaps,
} from "./seo-files.mjs";

// Statičke stranice. `files`: izvor teksta (po njemu se iz Git-a čita datum poslednje izmene).
// `catalog: true`: sadržaj stranice dolazi iz kataloga, pa je datum izmene = poslednja izmena sadnice.
const STATIC_PAGES = [
  { path: "/", files: ["src/routes/index.tsx", "src/data/faq.ts"], catalog: true },
  { path: "/sadnice", files: ["src/routes/sadnice.index.tsx"], catalog: true },
  { path: "/svi-artikli", files: ["src/routes/svi-artikli.tsx"], catalog: true },
  { path: "/akcija", files: ["src/routes/akcija.tsx"], catalog: true },
  { path: "/informacije-o-dostavi", files: ["src/routes/informacije-o-dostavi.tsx"] },
  { path: "/o-nama", files: ["src/routes/o-nama.tsx"] },
  { path: "/kontakt", files: ["src/routes/kontakt.tsx"] },
  { path: "/povracaj", files: ["src/routes/povracaj.tsx"] },
  { path: "/uslovi-koriscenja", files: ["src/routes/uslovi-koriscenja.tsx"] },
  { path: "/politika-privatnosti", files: ["src/routes/politika-privatnosti.tsx"] },
  { path: "/politika-kolacica", files: ["src/routes/politika-kolacica.tsx"] },
];
const CONCURRENCY = 6;

const root = process.cwd();
try {
  process.loadEnvFile(join(root, ".env")); // lokalno; na Netlify-ju vrednosti su već u okruženju
} catch {
  // nema .env fajla
}
const SITE_URL = resolveSiteUrl(root);
const facts = readSiteFacts(root);
const articles = readArticles(root);

/** Katalog iz baze (kategorije i aktivne sadnice), ili null ako baza nije dostupna. */
async function fetchCatalog() {
  const url = process.env.VITE_SUPABASE_URL;
  const key = process.env.VITE_SUPABASE_ANON_KEY;
  if (!url || !key) {
    console.warn(
      "[prerender] nema VITE_SUPABASE_URL / VITE_SUPABASE_ANON_KEY — samo osnovne stranice",
    );
    return null;
  }
  const get = async (query) => {
    const res = await fetch(`${url}/rest/v1/${query}`, { headers: { apikey: key } });
    if (!res.ok) throw new Error(`${query}: ${res.status}`);
    return res.json();
  };
  try {
    const [categories, plants, extra] = await Promise.all([
      get("categories?select=id,slug,name,parent_id,sort_order"),
      get(
        "plants?select=id,slug,name,description,price,sale_price,price_on_request,image_url,created_at,updated_at,category:categories!plants_category_id_fkey!inner(slug)&limit=5000",
      ),
      // Dodatne kategorije (npr. „Stare sorte voća“); bez tabele → prazno.
      get("plant_extra_categories?select=plant_id,category:categories!inner(slug)").catch(() => []),
    ]);
    return buildCatalog(categories, plants, extra);
  } catch (e) {
    console.warn(`[prerender] katalog nije učitan (${e.message}) — samo osnovne stranice`);
    return null;
  }
}

const { default: handler } = await import(
  pathToFileURL(join(root, ".netlify/functions-internal/server/main.mjs")).href
);

const catalog = (await fetchCatalog()) ?? { categories: [], plants: [], lastmod: null };
const pages = [
  ...STATIC_PAGES.map((p) => p.path),
  "/saveti",
  ...articles.map((a) => `/saveti/${a.slug}`),
  // Prave se i prazne kategorije i duplikati sadnica (stranice postoje, samo nisu u sitemap-u).
  ...catalog.categories.map((c) => c.path),
  ...catalog.plants.map((p) => p.path),
];
let written = 0;
const skipped = [];

async function render(path) {
  const res = await handler(new Request(`https://prerender.local${path}`), {});
  const html = await res.text();
  // Ako baza nije bila dostupna, stranica nema linkove ka ponudi — tada je bolje da je pravi server.
  const complete = res.status === 200 && html.includes("</html>") && html.includes("/sadnice/");
  if (!complete) {
    skipped.push(`${path} (status ${res.status})`);
    return;
  }
  // "/o-nama" → dist/o-nama.html: Netlify takav fajl služi na adresi bez kose crte na kraju
  // (dist/o-nama/index.html bi svaku posetu preusmeravao na "/o-nama/").
  const file = join(root, "dist", path === "/" ? "index.html" : `${path.slice(1)}.html`);
  mkdirSync(dirname(file), { recursive: true });
  writeFileSync(file, html);
  written++;
}

const queue = [...pages];
await Promise.all(
  Array.from({ length: CONCURRENCY }, async () => {
    for (let path = queue.shift(); path !== undefined; path = queue.shift()) {
      try {
        await render(path);
      } catch (e) {
        skipped.push(`${path} (${e.message})`);
      }
    }
  }),
);

for (const s of skipped) console.warn(`[prerender] preskačem ${s} — ostaje na serveru`);
console.log(`[prerender] statičkih stranica: ${written} od ${pages.length}`);

// --- Fajlovi za pretraživače i AI asistente ---------------------------------
const latest = (...dates) => dates.filter(Boolean).sort().at(-1) ?? null;
const sitemapPages = STATIC_PAGES.map((p) => ({
  path: p.path,
  // Stvaran datum: izmena teksta stranice (Git) ili sadnica koje prikazuje. Nikad datum builda.
  lastmod: latest(gitDate(root, ...p.files), p.catalog ? catalog.lastmod : null),
}));
const maps = sitemaps({ siteUrl: SITE_URL, pages: sitemapPages, catalog, articles });
for (const [name, body] of Object.entries(maps.files))
  writeFileSync(join(root, "dist", name), body);
writeFileSync(join(root, "dist", "robots.txt"), robotsTxt(SITE_URL));
const llmsInput = { siteUrl: SITE_URL, facts, catalog, articles };
writeFileSync(join(root, "dist", "llms.txt"), llmsTxt(llmsInput));
writeFileSync(join(root, "dist", "llms-full.txt"), llmsFullTxt(llmsInput));

const emptyCategories = catalog.categories.filter((c) => c.count === 0).length;
const duplicates = catalog.plants.filter((p) => !p.canonical).length;
console.log(
  `[prerender] sitemap: ${maps.urlCount} adresa u ${Object.keys(maps.files).length - 1} mape (${SITE_URL}); ` +
    `van mape: ${emptyCategories} praznih kategorija, ${duplicates} duplikata sadnica`,
);
console.log("[prerender] robots.txt, llms.txt, llms-full.txt napravljeni");

// --- Keš za slike iz public/ ---------------------------------------------------
// Netlify ne podržava džoker po ekstenziji („/sadnice/*.webp"), a „/sadnice/*" bi keširao i HTML
// stranice kategorija i sadnica. Zato pravilo ide za svaki fajl slike posebno, u dist/_headers.
const IMAGE_RE = /\.(webp|avif|png|jpe?g|svg|gif)$/i;
const imageRules = [];
for (const dir of ["", "sadnice", "sadnice-480"]) {
  for (const f of readdirSync(join(root, "public", dir))) {
    if (IMAGE_RE.test(f)) imageRules.push(`/${dir ? `${dir}/` : ""}${f}`);
  }
}
appendFileSync(
  join(root, "dist", "_headers"),
  "\n" +
    imageRules
      .map((p) => `${p}\n  Cache-Control: public, max-age=604800, stale-while-revalidate=86400\n`)
      .join(""),
);
console.log(`[prerender] _headers: keš za ${imageRules.length} slika`);

// Svaka slika u public/sadnice mora imati manju verziju u public/sadnice-480 (srcset na sajtu
// je pretpostavlja). Bez nje bi telefon prikazao praznu sliku → build se zaustavlja.
const small = new Set(readdirSync(join(root, "public", "sadnice-480")));
const missingSmall = readdirSync(join(root, "public", "sadnice")).filter(
  (f) => f.endsWith(".webp") && !small.has(f),
);
if (missingSmall.length) {
  console.error(
    `[prerender] GREŠKA: ${missingSmall.length} slika nema manju verziju (npr. ${missingSmall[0]}). ` +
      "Pokrenite: npm run slike — pa commit-ujte public/sadnice-480.",
  );
  process.exit(1);
}

// Supabase klijent drži otvorenu vezu, pa proces ne bi sam završio.
process.exit(0);
