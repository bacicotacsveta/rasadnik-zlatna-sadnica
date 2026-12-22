// Merenje (Google Analytics 4). Događaji idu u dataLayer; Google ih dobija samo ako je upisan
// site.gaId I posetilac je prihvatio kolačiće (Analytics.tsx tek tada učitava gtag.js).
// Bez toga ove funkcije ne rade ništa — ništa se ne šalje nikome.
import { site } from "@/config/site";

type Item = { id: string; name: string; category?: string; price?: number | null; qty?: number };

function gtag(..._args: unknown[]) {
  // gtag mora da šalje objekat `arguments`, a ne običan niz.
  // eslint-disable-next-line prefer-rest-params
  (window as Window & { dataLayer?: unknown[] }).dataLayer?.push(arguments);
}

/** Šalje GA4 događaj. Bezbedno za poziv bilo gde u browseru (na serveru ne radi ništa). */
export function track(event: string, params: Record<string, unknown> = {}): void {
  if (typeof window === "undefined" || (!site.gaId && !site.gtmIds.length)) return;
  // Stranica porudžbine ima tajni id u adresi — sa nje se ne beleži ništa.
  if (window.location.pathname.startsWith("/porudzbina/")) return;
  try {
    gtag("event", event, params);
  } catch {
    // merenje nikad ne sme da pokvari stranicu
  }
}

const gaItem = (it: Item) => ({
  item_id: it.id,
  item_name: it.name,
  ...(it.category ? { item_category: it.category } : {}),
  ...(it.price != null ? { price: it.price } : {}),
  quantity: it.qty ?? 1,
});

const value = (items: Item[]) =>
  items.reduce((sum, it) => sum + (it.price ?? 0) * (it.qty ?? 1), 0);

/**
 * GA4 e-commerce događaji (preporučena imena, rade i kroz GTM). item_id = id sadnice iz baze
 * (isti kao g:id u /meta-feed.xml i content_ids za Meta Pixel).
 */
export type CommerceEvent =
  "view_item" | "add_to_cart" | "remove_from_cart" | "view_cart" | "begin_checkout" | "purchase";

export function trackCommerce(
  event: CommerceEvent,
  items: Item[],
  extra: Record<string, unknown> = {},
): void {
  track(event, { currency: "RSD", value: value(items), items: items.map(gaItem), ...extra });
  if (event in META_EVENTS) trackMeta(event as keyof typeof META_EVENTS, items, extra);
}

// Meta nema standardne događaje za izbacivanje iz korpe i pregled korpe — ti idu samo u GA4.
const META_EVENTS = {
  view_item: "ViewContent",
  add_to_cart: "AddToCart",
  begin_checkout: "InitiateCheckout",
  purchase: "Purchase",
} as const;

/**
 * Isti događaji za Meta Pixel. fbq postoji samo ako je posetilac prihvatio kolačiće
 * (Analytics.tsx). content_ids = id sadnice = g:id u /meta-feed.xml.
 */
function trackMeta(
  event: keyof typeof META_EVENTS,
  items: Item[],
  extra: Record<string, unknown>,
): void {
  if (typeof window === "undefined" || !site.metaPixelId) return;
  if (window.location.pathname.startsWith("/porudzbina/")) return;
  const fbq = (window as Window & { fbq?: (...a: unknown[]) => void }).fbq;
  if (!fbq) return;
  try {
    const params = {
      content_ids: items.map((it) => it.id),
      content_type: "product",
      contents: items.map((it) => ({
        id: it.id,
        quantity: it.qty ?? 1,
        ...(it.price != null ? { item_price: it.price } : {}),
      })),
      ...(items.length === 1 && items[0] ? { content_name: items[0].name } : {}),
      num_items: items.reduce((s, it) => s + (it.qty ?? 1), 0),
      currency: "RSD",
      value: typeof extra["value"] === "number" ? extra["value"] : value(items),
    };
    const order = extra["transaction_id"];
    const eventID = order ? { eventID: `order-${String(order)}` } : undefined;
    fbq("track", META_EVENTS[event], params, eventID);
  } catch {
    // merenje nikad ne sme da pokvari stranicu
  }
}
