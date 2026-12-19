// IndexNow: javlja Bing-u (a preko njega ChatGPT pretrazi i Copilot-u), Yandex-u i drugima da su
// stranice nove ili izmenjene — bez čekanja da ih robot sam pronađe.
//
// Pokretanje POSLE objave sajta (sajt mora biti dostupan na domenu):
//   node scripts/indexnow.mjs            → šalje sve adrese iz objavljenog sitemap-a
//   node scripts/indexnow.mjs /kontakt   → šalje samo navedene putanje
//
// Ključ je javni fajl public/<KEY>.txt (tako IndexNow proverava da je sajt naš); nije tajna.
import { resolveSiteUrl } from "./seo-files.mjs";

const KEY = "1560bf2045bd9a174d1dc87dfa54588f";
const root = new URL("..", import.meta.url).pathname;
const siteUrl = resolveSiteUrl(root);
const host = new URL(siteUrl).host;

async function sitemapUrls() {
  const index = await (await fetch(`${siteUrl}/sitemap.xml`)).text();
  const maps = [...index.matchAll(/<loc>([^<]+)<\/loc>/g)].map((m) => m[1]);
  const urls = [];
  for (const m of maps) {
    const xml = await (await fetch(m)).text();
    urls.push(...[...xml.matchAll(/<loc>([^<]+)<\/loc>/g)].map((x) => x[1]));
  }
  return urls;
}

const args = process.argv.slice(2);
const urls = args.length ? args.map((p) => siteUrl + (p.startsWith("/") ? p : `/${p}`)) : await sitemapUrls();
if (!urls.length) throw new Error("Nema adresa za slanje (sitemap prazan ili sajt nedostupan).");

// Provera da je ključ objavljen — bez njega IndexNow odbija zahtev.
const keyRes = await fetch(`${siteUrl}/${KEY}.txt`);
if (!keyRes.ok || (await keyRes.text()).trim() !== KEY)
  throw new Error(`Ključ nije dostupan na ${siteUrl}/${KEY}.txt — prvo objavite sajt.`);

for (let i = 0; i < urls.length; i += 10000) {
  const res = await fetch("https://api.indexnow.org/indexnow", {
    method: "POST",
    headers: { "Content-Type": "application/json; charset=utf-8" },
    body: JSON.stringify({
      host,
      key: KEY,
      keyLocation: `${siteUrl}/${KEY}.txt`,
      urlList: urls.slice(i, i + 10000),
    }),
  });
  console.log(`IndexNow: ${urls.slice(i, i + 10000).length} adresa → HTTP ${res.status}`);
}
