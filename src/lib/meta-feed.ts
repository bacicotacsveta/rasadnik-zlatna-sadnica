// Meta (Facebook/Instagram) katalog proizvoda: XML RSS 2.0 feed na /meta-feed.xml.
// Pravi se pri svakom zahtevu iz baze (javni anon ključ + RLS → samo aktivne sadnice), pa nove
// sadnice, cene i stanje odmah ulaze u feed. Bez podataka kupaca i bez ključeva.
// ID u feedu = id sadnice iz baze (isti id ide i u merenje: src/lib/analytics.ts → item_id).
import siteUrlConfig from "@/config/site-url.json";
import { supabase } from "@/lib/supabase";
import { plainText } from "@/lib/rich-text";
import { isOnRequest, isOnSale, plantImage, type Plant } from "@/lib/catalog";

export const META_FEED_PATH = "/meta-feed.xml";
const SITE = siteUrlConfig.siteUrl.replace(/\/+$/, "");
const BRAND = "Rasadnik Zlatna Sadnica";
const PAGE = 1000;

type FeedPlant = Pick<
  Plant,
  | "id"
  | "name"
  | "slug"
  | "description"
  | "price"
  | "sale_price"
  | "price_on_request"
  | "image_url"
  | "stock_status"
  | "category"
> & { category: Plant["category"] & { parent?: { name: string } | null } };

export function xmlEscape(s: string): string {
  return (
    s
      // znakovi koji nisu dozvoljeni u XML 1.0
      // eslint-disable-next-line no-control-regex
      .replace(/[\u0000-\u0008\u000B\u000C\u000E-\u001F\uFFFE\uFFFF]/g, "")
      .replace(/&/g, "&amp;")
      .replace(/</g, "&lt;")
      .replace(/>/g, "&gt;")
      .replace(/"/g, "&quot;")
      .replace(/'/g, "&apos;")
  );
}

const money = (n: number) => `${n.toFixed(2)} RSD`;

const absolute = (u: string) =>
  /^https?:\/\//i.test(u)
    ? u.replace(/^http:\/\//i, "https://")
    : `${SITE}/${u.replace(/^\/+/, "")}`;

/**
 * Meta katalog pouzdano prima JPG/PNG. Slike iz public/sadnice su WebP, pa feed koristi njihove
 * JPG kopije iz public/sadnice-jpg (pravi ih `npm run slike`). Ostale adrese ostaju iste.
 */
export const feedImage = (src: string) =>
  absolute(src.replace(/^\/sadnice\/([^/]+)\.webp$/, "/sadnice-jpg/$1.jpg"));

function truncate(s: string, max: number): string {
  if (s.length <= max) return s;
  const cut = s.slice(0, max - 1);
  return `${cut.slice(0, Math.max(cut.lastIndexOf(" "), max - 40))}…`;
}

export function feedItem(p: FeedPlant): string | null {
  // Bez cene (cena na upit) Meta odbija proizvod.
  if (isOnRequest(p)) return null;
  const desc = truncate(plainText(p.description ?? "") || p.name, 5000);
  const type = [p.category.parent?.name, p.category.name].filter(Boolean).join(" > ");
  const fields: [string, string][] = [
    ["g:id", p.id],
    ["g:title", truncate(p.name, 150)],
    ["g:description", desc],
    ["g:availability", p.stock_status === "out_of_stock" ? "out of stock" : "in stock"],
    ["g:condition", "new"],
    ["g:price", money(p.price as number)],
    ...(isOnSale(p)
      ? ([["g:sale_price", money(p.sale_price as number)]] as [string, string][])
      : []),
    ["g:link", `${SITE}/sadnice/${p.category.slug}/${p.slug}`],
    ["g:image_link", feedImage(plantImage(p))],
    ["g:brand", BRAND],
    ["g:product_type", type],
  ];
  return `<item>\n${fields.map(([k, v]) => `  <${k}>${xmlEscape(v)}</${k}>`).join("\n")}\n</item>`;
}

async function fetchFeedPlants(): Promise<FeedPlant[]> {
  const out: FeedPlant[] = [];
  for (let from = 0; ; from += PAGE) {
    const { data, error } = await supabase
      .from("plants")
      .select(
        "id,name,slug,description,price,sale_price,price_on_request,image_url,stock_status,category:categories!plants_category_id_fkey!inner(name,slug,parent:categories!parent_id(name))",
      )
      .order("created_at", { ascending: true })
      .range(from, from + PAGE - 1);
    if (error) throw new Error(error.message);
    const rows = (data ?? []) as unknown as FeedPlant[];
    out.push(...rows);
    if (rows.length < PAGE) return out;
  }
}

export function renderFeed(plants: FeedPlant[]): string {
  const items = plants.map(feedItem).filter((x): x is string => !!x);
  return `<?xml version="1.0" encoding="UTF-8"?>
<rss version="2.0" xmlns:g="http://base.google.com/ns/1.0">
<channel>
<title>${xmlEscape(BRAND)}</title>
<link>${SITE}</link>
<description>${xmlEscape("Katalog sadnica – Rasadnik Zlatna Sadnica")}</description>
${items.join("\n")}
</channel>
</rss>
`;
}

export async function metaFeedResponse(): Promise<Response> {
  try {
    const body = renderFeed(await fetchFeedPlants());
    return new Response(body, {
      status: 200,
      headers: {
        "content-type": "application/xml; charset=utf-8",
        "cache-control": "public, max-age=900",
        "x-robots-tag": "noindex",
      },
    });
  } catch (error) {
    console.error("[meta-feed]", error);
    return new Response("Feed trenutno nije dostupan.", {
      status: 503,
      headers: { "content-type": "text/plain; charset=utf-8", "retry-after": "300" },
    });
  }
}
