// Provera pre postavljanja na Netlify. Pokretanje: npm run check:deploy
//
// 1) Pravi build za Netlify (isto što radi Netlify).
// 2) Poziva izgrađenu serversku funkciju direktno i proverava stranice i bezbednosna zaglavlja.
// 3) Proverava da su statičke stranice napravljene.
// 4) Pretražuje izgrađene fajlove: u njima ne sme biti nijedan tajni ključ.
//
// Stranice se čitaju iz prave baze (samo čitanje, ništa se ne upisuje).
import { execSync } from "node:child_process";
import { readdirSync, readFileSync, statSync } from "node:fs";
import { join } from "node:path";
import { pathToFileURL } from "node:url";

const root = process.cwd();
let failed = false;
const ok = (msg) => console.log(`  ✓ ${msg}`);
const fail = (msg) => {
  failed = true;
  console.log(`  ✗ ${msg}`);
};

console.log("1) Build za Netlify + statički HTML…");
execSync("npm run build:netlify", {
  cwd: root,
  stdio: ["ignore", "ignore", "inherit"],
});
ok("build je prošao");

console.log("2) Stranice i zaglavlja (izgrađena serverska funkcija)…");
const { default: handler } = await import(
  pathToFileURL(join(root, ".netlify/functions-internal/server/main.mjs")).href
);
const get = (path) => handler(new Request(`https://proba.example${path}`), {});

const pages = [
  ["/", 200],
  ["/sadnice", 200],
  ["/korpa", 200],
  ["/placanje", 200],
  ["/hvala?broj=1001", 200],
  ["/kontakt", 200],
  ["/o-nama", 200],
  ["/admin/sadnice", 200],
  ["/sadnice/ova-kategorija-ne-postoji", 404],
  ["/ova-stranica-ne-postoji", 404],
  ["/ponuda/stara-adresa", 301],
  ["/vrste/sadnice-jabuke", 301],
  ["/o-nama/", 301],
];
for (const [path, expected] of pages) {
  const res = await get(path);
  if (res.status === expected) ok(`${path} → ${res.status}`);
  else fail(`${path} → ${res.status} (očekivano ${expected})`);
}

// Stranice koje ne smeju u indeks: greške (zaglavlje) i korpa/plaćanje/pretraga (meta tag).
const missing = await get("/ova-stranica-ne-postoji");
if ((missing.headers.get("x-robots-tag") ?? "").includes("noindex"))
  ok("404 ima zaglavlje X-Robots-Tag: noindex");
else fail("404 nema zaglavlje X-Robots-Tag: noindex");
for (const path of ["/korpa", "/placanje", "/svi-artikli?q=jabuka"]) {
  const page = await (await get(path)).text();
  if (/<meta[^>]+name="robots"[^>]+noindex/.test(page)) ok(`${path} je noindex`);
  else fail(`${path} nije noindex`);
}

const home = await get("/");
const html = await home.text();
const requiredHeaders = [
  "content-security-policy",
  "strict-transport-security",
  "x-content-type-options",
  "x-frame-options",
  "referrer-policy",
  "permissions-policy",
];
for (const name of requiredHeaders) {
  if (home.headers.get(name)) ok(`zaglavlje ${name}`);
  else fail(`nedostaje zaglavlje ${name}`);
}
const csp = home.headers.get("content-security-policy") ?? "";
if (csp.includes(".supabase.co")) ok("CSP dozvoljava Supabase projekat");
else fail("CSP ne sadrži adresu Supabase projekta (da li je VITE_SUPABASE_URL podešen?)");

if (html.includes("/sadnice/")) ok("početna prikazuje kategorije iz baze");
else fail("početna nema kategorije — baza nije dostupna ili env varijable nisu podešene");

const admin = await (await get("/admin/sadnice")).text();
if (!admin.includes("Dodaj sadnicu") && !admin.includes("Odjava"))
  ok("server ne šalje sadržaj admin panela neprijavljenom posetiocu");
else fail("server šalje sadržaj admin panela bez prijave");

console.log("3) Statički HTML (prerender)…");
for (const [path, file, mustContain] of [
  ["/", "dist/index.html", "Rasadnik Zlatna Sadnica"],
  ["/o-nama", "dist/o-nama.html", "Rasadnik Zlatna Sadnica"],
  ["/kontakt", "dist/kontakt.html", "062/1-855-082"],
  ["/sadnice", "dist/sadnice.html", 'rel="canonical" href="https://'],
  ["/svi-artikli", "dist/svi-artikli.html", "/sadnice/"],
  ["/sitemap.xml", "dist/sitemap.xml", "sitemap-products.xml"],
  ["/sitemap-products.xml", "dist/sitemap-products.xml", "/sadnice/"],
  ["/robots.txt", "dist/robots.txt", "Sitemap: https://"],
  ["/llms.txt", "dist/llms.txt", "062/1-855-082"],
]) {
  let page = "";
  try {
    page = readFileSync(join(root, file), "utf8");
  } catch {
    /* fajl ne postoji */
  }
  if (page.includes(mustContain)) ok(`${path} → ${file}`);
  else fail(`${path}: nema statičkog fajla ${file} ili mu nedostaje sadržaj`);
}
const toml = readFileSync(join(root, "netlify.toml"), "utf8");
const supabaseHost = (csp.match(/https:\/\/[a-z0-9]+\.supabase\.co/) ?? [""])[0];
if (supabaseHost && toml.includes(supabaseHost))
  ok("netlify.toml (zaglavlja statičkih stranica) ima istu Supabase adresu kao server");
else fail("netlify.toml nema Supabase adresu koju koristi sajt — ispravi Content-Security-Policy");

console.log("4) Tajni ključevi u izgrađenim fajlovima…");
// Oblik pravog ključa (prefiks + dugačak niz). Sam prefiks postoji u kodu biblioteka i to je u redu.
const secrets = [
  ["Supabase secret ključ", /sb_secret_[A-Za-z0-9_-]{20,}/],
  ["Brevo API ključ", /xkeysib-[A-Za-z0-9-]{20,}/],
  ["Brevo SMTP ključ", /xsmtpsib-[A-Za-z0-9-]{20,}/],
  ["Resend ključ", /\bre_[A-Za-z0-9]{8,}_[A-Za-z0-9]{16,}/],
  ["Supabase service_role JWT", /eyJ[A-Za-z0-9_-]{20,}\.eyJ[A-Za-z0-9_-]{20,}\.[A-Za-z0-9_-]{20,}/],
];
function* files(dir) {
  for (const name of readdirSync(dir)) {
    const path = join(dir, name);
    if (statSync(path).isDirectory()) yield* files(path);
    else yield path;
  }
}
let scanned = 0;
const found = new Set();
for (const dir of ["dist", ".netlify/functions-internal"]) {
  for (const file of files(join(root, dir))) {
    const text = readFileSync(file, "latin1");
    scanned++;
    for (const [label, pattern] of secrets) {
      if (!pattern.test(text)) continue;
      // Stari anon ključ je takođe JWT, ali je javan — prijavljujemo samo service_role.
      if (label.includes("JWT") && !/service_role/.test(text)) continue;
      found.add(`${label} u ${file.replace(root, ".")}`);
    }
  }
}
if (found.size) for (const hit of found) fail(hit);
else ok(`nijedan tajni ključ u ${scanned} fajlova`);

console.log(failed ? "\nPROVERA NIJE PROŠLA — ne postavljaj sajt." : "\nSve provere su prošle.");
process.exit(failed ? 1 : 0);
