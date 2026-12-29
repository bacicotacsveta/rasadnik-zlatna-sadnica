// Pravi docs/seo-duplikati.md: duplikati sadnica, sadnice bez opisa, prazne kategorije.
// Pokretanje: node scripts/seo-report-data.mjs   (samo čita bazu javnim ključem)
import { writeFileSync } from "node:fs";
import { join } from "node:path";
import { buildCatalog } from "./seo-files.mjs";

const root = process.cwd();
process.loadEnvFile(join(root, ".env"));
const url = process.env.VITE_SUPABASE_URL;
const key = process.env.VITE_SUPABASE_ANON_KEY;
const get = async (q) => {
  const res = await fetch(`${url}/rest/v1/${q}`, { headers: { apikey: key } });
  if (!res.ok) throw new Error(`${q}: ${res.status}`);
  return res.json();
};
const categories = await get("categories?select=id,slug,name,parent_id,sort_order");
const plants = await get(
  "plants?select=slug,name,description,price,sale_price,price_on_request,image_url,created_at,updated_at,category:categories!plants_category_id_fkey!inner(slug)&limit=5000",
);
const catalog = buildCatalog(categories, plants);

const dupes = catalog.plants.filter((p) => !p.canonical);
const sameNameDifferentText = new Map();
for (const p of plants) {
  const list = sameNameDifferentText.get(p.name) ?? [];
  list.push(p);
  sameNameDifferentText.set(p.name, list);
}
const nearDupes = [...sameNameDifferentText.values()].filter(
  (g) => g.length > 1 && new Set(g.map((p) => p.description ?? "")).size > 1,
);
const noText = plants.filter((p) => !(p.description ?? "").trim());
const shortText = plants.filter((p) => {
  const n = (p.description ?? "").trim().length;
  return n > 0 && n < 120;
});
const path = (p) => `/sadnice/${p.category.slug}/${p.slug}`;

const md = `# Duplikati i tanak sadržaj u katalogu

Napravljeno skriptom \`scripts/seo-report-data.mjs\` iz baze, ${new Date().toISOString().slice(0, 10)}. Ponovo pokrenuti posle izmena u adminu.

## 1. Ista sadnica na više adresa (${dupes.length})

Isti naziv i isti opis. Sajt sada sam stavlja \`canonical\` na glavnu adresu (najstariju) i sporednu izostavlja iz sitemap-a. Trajno rešenje je u adminu: sadnicu ostaviti u jednoj kategoriji, ili sporednoj napisati drugačiji opis.

| Sporedna adresa (canonical → glavna) | Glavna adresa |
|---|---|
${dupes.map((p) => `| \`${p.path}\` | \`${p.canonicalPath}\` |`).join("\n")}

## 2. Isti naziv, različit opis (${nearDupes.length} naziva)

Ove stranice sajt NE spaja (opis se razlikuje), pa imaju isti naslov. Treba im različit naziv (npr. starost ili pakovanje sadnice) ili ih spojiti u adminu.

${nearDupes.map((g) => `- **${g[0].name}**: ${g.map((p) => `\`${path(p)}\``).join(", ")}`).join("\n")}

## 3. Sadnice bez opisa (${noText.length})

${noText.map((p) => `- ${p.name} — \`${path(p)}\``).join("\n")}

## 4. Sadnice sa opisom kraćim od 120 znakova (${shortText.length})

${shortText.map((p) => `- ${p.name} — \`${path(p)}\``).join("\n")}

## 5. Prazne kategorije (${catalog.categories.filter((c) => c.count === 0).length})

Imaju \`noindex\` i nisu u sitemap-u dok se ne popune.

${catalog.categories
  .filter((c) => c.count === 0)
  .map((c) => `- ${c.name} — \`${c.path}\``)
  .join("\n")}
`;
writeFileSync(join(root, "docs/seo-duplikati.md"), md);
console.log(
  `docs/seo-duplikati.md: ${dupes.length} duplikata, ${nearDupes.length} istih naziva, ${noText.length} bez opisa, ${shortText.length} kratkih`,
);
