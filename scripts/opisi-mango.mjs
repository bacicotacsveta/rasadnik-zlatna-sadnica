// Osvežavanje OPISA sadnica sa starog sajta (rasadnikmango.rs, WooCommerce Store API),
// sa zadržanim formatiranjem: podnaslovi, podebljan tekst, nabrajanja i tabele.
// Pokretanje: node scripts/opisi-mango.mjs
// Izlaz: supabase/opisi-sadnica.sql — samo UPDATE opisa postojećih sadnica (po slug-u),
// cene, slike i ostalo se ne diraju.
import fs from "node:fs/promises";
import path from "node:path";
import { uniquify } from "./uniquify.mjs";

const SOURCE = "https://rasadnikmango.rs/wp-json/wc/store/v1";
const ROOT = path.resolve(import.meta.dirname, "..");
const UA = { "User-Agent": "Mozilla/5.0 (opisi import)" };
const BRAND = "Rasadnik Zlatna Sadnica";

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
    .replace(/&#215;|&times;/g, "×")
    .replace(/&lt;/g, "<")
    .replace(/&gt;/g, ">")
    .replace(/&#(\d+);/g, (_, n) => String.fromCodePoint(+n));

const rebrand = (s) =>
  s
    .replace(/(?:www\.)?rasadnikmango\.rs\S*/gi, "")
    .replace(/Rasadnik(?:a|u|om)?\s+[„"“]?Mango[“"”]?/g, BRAND)
    .replace(/rasadnik(?:a|u|om)?\s+[„"“]?Mango[“"”]?/g, "rasadnik Zlatna Sadnica")
    .replace(/(?:\+381|0)6\d[\s/-]?\d{3}[\s-]?\d{3,4}/g, "")
    .replace(/Ostale sadnice mo[zž]ete pogledati na sajtu\s*\.?/gi, "");

// Ostaci sa starog sajta koji ovde nemaju smisla (linkovi, mreže, telefon, footer).
const JUNK = [
  /kliknite ovde/i,
  /^(Facebook|Instagram)$/i,
  /društvenim mrežama/i,
  /^Pogledajte cel[ii] asortiman/i,
  /na broju telefona/i,
  /^•?\s*Dostava se vrši kurirskim/i,
  /^•?\s*U slučaju većih porudžbina/i,
  /^•?\s*Garancija na sortu/i,
  /prevoz robe do kupca obezbe/i,
  /koristeći sve vaše ključne reči/i,
];

const strip = (s) => s.replace(/<[^>]+>/g, "").replace(/\*\*/g, "").replace(/\s+/g, " ").trim();
const oneLine = (s) => s.replace(/<br\s*\/?>/gi, " ").replace(/<[^>]+>/g, "").replace(/\s+/g, " ").trim();

/** HTML → tekst sa oznakama iz src/lib/rich-text.ts (##, **, •, | tabela |). */
function toText(html, name) {
  let s = html
    .replace(/<(script|style|figure|img)[\s\S]*?(<\/\1>|\/?>)/gi, "")
    // podebljano → **tekst**
    .replace(/<(strong|b)\b[^>]*>([\s\S]*?)<\/\1>/gi, (_, __, t) => {
      const inner = t.replace(/<[^>]+>/g, "").replace(/\s+/g, " ").trim();
      return inner ? `**${inner}**` : "";
    })
    // tabele → | a | b |
    .replace(/<table[\s\S]*?<\/table>/gi, (tbl) => {
      const rows = [...tbl.matchAll(/<tr[^>]*>([\s\S]*?)<\/tr>/gi)]
        .map((m) =>
          [...m[1].matchAll(/<t[dh][^>]*>([\s\S]*?)<\/t[dh]>/gi)].map((c) =>
            oneLine(c[1]).replace(/\*\*/g, "").replace(/\|/g, "/"),
          ),
        )
        .filter((r) => r.some(Boolean));
      return rows.length ? `\n\n${rows.map((r) => `| ${r.join(" | ")} |`).join("\n")}\n\n` : "";
    })
    .replace(/<h[1-6][^>]*>([\s\S]*?)<\/h[1-6]>/gi, (_, t) => `\n\n## ${strip(t)}\n\n`)
    .replace(/<li[^>]*>([\s\S]*?)<\/li>/gi, (_, t) => `\n• ${oneLine(t)}\n`)
    .replace(/<br\s*\/?>/gi, "\n")
    .replace(/<\/(p|div|ul|ol|blockquote)>/gi, "\n\n")
    .replace(/<hr[^>]*>/gi, "\n\n")
    .replace(/<[^>]+>/g, "");
  s = rebrand(decode(s));
  const lines = s
    .split("\n")
    .map((l) => l.replace(/[ \t\u00a0]+/g, " ").replace(/\*\*\s*\*\*/g, "").trim())
    .filter((l) => l && l !== "##" && l !== "•" && l !== "****")
    .filter((l) => !JUNK.some((re) => re.test(l.replace(/\*\*/g, ""))));
  const norm = (x) => x.replace(/^## /, "").toLowerCase().replace(/[^a-z0-9čćšžđ]/g, "");
  if (lines[0] && lines[0].startsWith("## ") && norm(lines[0]) === norm(name)) lines.shift();
  const out = [];
  for (const l of lines) {
    const prev = out[out.length - 1];
    const same =
      prev &&
      ((l.startsWith("• ") && prev.split("\n").at(-1).startsWith("• ")) ||
        (l.startsWith("|") && prev.split("\n").at(-1).startsWith("|")));
    if (same) out[out.length - 1] = `${prev}\n${l}`;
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

const q = (s) => `'${String(s).replace(/'/g, "''")}'`;

const products = [];
for (let page = 1; ; page++) {
  const r = await fetch(`${SOURCE}/products?per_page=100&page=${page}`, { headers: UA });
  if (!r.ok) throw new Error(`${r.status}`);
  const batch = await r.json();
  products.push(...batch);
  if (batch.length < 100) break;
}

const seen = new Set();
let unique = 0;
const rows = [];
for (const p of products) {
  const name = rebrand(decode(p.name)).replace(/\s+/g, " ").trim().slice(0, 160);
  const slug = slugify(decode(p.slug).replace(/%[0-9a-f]{2}/gi, "")) || slugify(name);
  if (seen.has(slug)) continue; // duplikat slug-a: ne rizikujemo pogrešan opis
  seen.add(slug);
  const text = toText(p.description || p.short_description || "", name);
  // Unikatan (prepisan) opis ima prednost: content/opisi/<slug>.md
  const own = await fs
    .readFile(path.join(ROOT, "content", "opisi", `${slug}.md`), "utf8")
    .then((t) => t.trim())
    .catch(() => "");
  if (own) unique++;
  const auto = !own && text ? uniquify(text, name, slug) : "";
  if (own || auto) rows.push(`  (${q(slug)}, ${q(own || auto)})`);
}

const CHUNK = 50;
const files = [];
for (let i = 0; i < rows.length; i += CHUNK) {
  const n = files.length + 1;
  const sql = `-- =====================================================================
-- ${BRAND} — opisi sadnica, deo ${n} (sa tabelama i podebljanim tekstom)
-- Generisano: node scripts/opisi-mango.mjs (ne menjati ručno).
-- Nalepi CEO fajl u Supabase → SQL Editor → Run. Menja SAMO opis postojećih sadnica.
-- =====================================================================
begin;

update public.plants p
set description = v.description
from (values
${rows.slice(i, i + CHUNK).join(",\n")}
) as v(slug, description)
where p.slug = v.slug;

commit;
`;
  const f = `opisi-sadnica-${n}.sql`;
  await fs.writeFile(path.join(ROOT, "supabase", f), sql);
  files.push(f);
}
console.log(`Proizvoda: ${products.length}, opisa: ${rows.length} (unikatnih: ${unique}), fajlovi: ${files.join(", ")}`);
