// Katalog iz Supabase baze: kategorije i sadnice (čitanje javnim ključem, RLS vraća samo aktivne).
import { useLoaderData } from "@tanstack/react-router";
import { images } from "@/data/images";
import { supabase } from "@/lib/supabase";
import { plainText } from "@/lib/rich-text";

export type StockStatus = "in_stock" | "low_stock" | "out_of_stock";

export interface Category {
  id: string;
  name: string;
  slug: string;
  description: string | null;
  image_url: string | null;
  /** broj aktivnih sadnica u kategoriji (zajedno sa podkategorijama) */
  plantCount: number;
  /** nadređena kategorija; null za glavne kategorije */
  parent: { name: string; slug: string } | null;
  /** podkategorije (npr. Vinske i Stone sorte); prazno ako ih nema */
  children: Category[];
}

export interface Plant {
  id: string;
  name: string;
  slug: string;
  description: string;
  price: number | null;
  /** akcijska (nova) cena; null ako sadnica nije na akciji */
  sale_price: number | null;
  price_on_request: boolean;
  image_url: string | null;
  /** druga slika (sadnica/kalem) za hover efekat na kartici */
  hover_image_url: string | null;
  /** dodatne slike za galeriju na stranici sadnice (učitava ih samo fetchPlant) */
  gallery_urls?: string[] | null;
  stock_status: StockStatus;
  created_at: string;
  category: { name: string; slug: string };
}

const CATALOG_ERROR = "Katalog trenutno nije dostupan. Pokušajte ponovo za koji trenutak.";

type CategoryRow = {
  id: string;
  name: string;
  slug: string;
  description?: string | null;
  image_url?: string | null;
  // Kolone parent_id i sort_order postoje tek posle pokretanja supabase/katalog.sql;
  // zato se čita "*" i sve se slaže ovde, da sajt radi i pre toga.
  parent_id?: string | null;
  sort_order?: number | null;
  plants?: { count: number }[];
};

/** Redosled: prvo po sort_order (iz baze), pa po nazivu. */
export function byCategoryOrder(
  a: { sort_order?: number | null; name: string },
  b: { sort_order?: number | null; name: string },
): number {
  return (a.sort_order ?? 0) - (b.sort_order ?? 0) || a.name.localeCompare(b.name, "sr");
}

/**
 * Dodatne kategorije sadnica (tabela plant_extra_categories): ista sadnica se prikazuje i u
 * drugoj kategoriji, a adresa joj ostaje u glavnoj. Greška (npr. tabela još nije napravljena)
 * ne obara sajt — tada jednostavno nema dodatnih kategorija.
 */
async function fetchExtraLinks(): Promise<{ plantId: string; categorySlug: string }[]> {
  const { data, error } = await supabase
    .from("plant_extra_categories")
    .select("plant_id,category:categories!inner(slug),plant:plants!inner(id)");
  if (error || !data) return [];
  return (data as unknown as { plant_id: string; category: { slug: string } }[]).map((r) => ({
    plantId: r.plant_id,
    categorySlug: r.category.slug,
  }));
}

/** Sve kategorije (glavne i podkategorije), svaka sa svojom decom i nadređenom. */
async function fetchAllCategories(): Promise<Category[]> {
  const [{ data, error }, extra] = await Promise.all([
    supabase.from("categories").select("*, plants!plants_category_id_fkey(count)"),
    fetchExtraLinks(),
  ]);
  if (error) throw new Error(CATALOG_ERROR);
  const extraCount = new Map<string, number>();
  for (const l of extra) extraCount.set(l.categorySlug, (extraCount.get(l.categorySlug) ?? 0) + 1);
  const rows = [...(data as unknown as CategoryRow[])].sort(byCategoryOrder);
  const byId = new Map(rows.map((r) => [r.id, r]));
  const build = (r: CategoryRow): Category => {
    const children = rows.filter((x) => x.parent_id === r.id).map(build);
    const parent = r.parent_id ? byId.get(r.parent_id) : undefined;
    return {
      id: r.id,
      name: r.name,
      slug: r.slug,
      description: r.description ?? null,
      image_url: r.image_url ?? null,
      plantCount:
        (r.plants?.[0]?.count ?? 0) +
        (extraCount.get(r.slug) ?? 0) +
        children.reduce((s, c) => s + c.plantCount, 0),
      parent: parent ? { name: parent.name, slug: parent.slug } : null,
      children,
    };
  };
  return rows.map(build);
}

// Kartica sadnice ne prikazuje opis, pa se on za spiskove ne šalje u stranicu (opisi imaju i
// po 1.400 znakova; sa njima je HTML stranice „Svi proizvodi" bio 1,3 MB).
const CARD_SELECT =
  "id,name,slug,price,sale_price,price_on_request,image_url,hover_image_url,stock_status,created_at,category:categories!plants_category_id_fkey!inner(name,slug)";
const PLANT_SELECT = `description,${CARD_SELECT}`;

/** Najveća dužina opisa u spisku (prikaz „lista" na stranici kategorije pokazuje tri reda). */
const EXCERPT_MAX = 240;
function excerpt(text: string | null | undefined): string {
  const t = plainText(text ?? "");
  if (t.length <= EXCERPT_MAX) return t;
  const cut = t.slice(0, EXCERPT_MAX);
  return `${cut.slice(0, Math.max(cut.lastIndexOf(" "), EXCERPT_MAX - 40))}…`;
}

/** Glavne kategorije (podkategorije su u polju children). */
export async function fetchCategories(): Promise<Category[]> {
  return (await fetchAllCategories()).filter((c) => !c.parent);
}

export async function fetchCategory(slug: string): Promise<Category | null> {
  return (await fetchAllCategories()).find((c) => c.slug === slug) ?? null;
}

/**
 * Sadnice za spiskove. `description`: "none" (podrazumevano — kartice ga ne prikazuju) ili
 * "excerpt" (početak opisa, za prikaz „lista"). Pun opis vraća samo fetchPlant.
 */
export async function fetchPlants(
  opts: {
    categorySlug?: string;
    categorySlugs?: string[];
    limit?: number;
    onSale?: boolean;
    description?: "none" | "excerpt";
  } = {},
): Promise<Plant[]> {
  const withExcerpt = opts.description === "excerpt";
  // `string` (ne doslovni tip): supabase-js inače pokušava da izvede tip reda iz obe varijante.
  const columns: string = withExcerpt ? PLANT_SELECT : CARD_SELECT;
  const slugs = [...(opts.categorySlug ? [opts.categorySlug] : []), ...(opts.categorySlugs ?? [])];
  let q = supabase.from("plants").select(columns).order("created_at", { ascending: false });
  if (opts.categorySlug) q = q.eq("category.slug", opts.categorySlug);
  if (opts.categorySlugs?.length) q = q.in("category.slug", opts.categorySlugs);
  if (opts.onSale) q = q.not("sale_price", "is", null);
  if (opts.limit) q = q.limit(opts.limit);
  // Sadnice kojima je ova kategorija DODATNA (glavna im je neka druga).
  const extraIds = slugs.length
    ? (await fetchExtraLinks()).filter((l) => slugs.includes(l.categorySlug)).map((l) => l.plantId)
    : [];
  const [main, more] = await Promise.all([
    q,
    extraIds.length
      ? (() => {
          let e = supabase.from("plants").select(columns).in("id", extraIds);
          if (opts.onSale) e = e.not("sale_price", "is", null);
          return e;
        })()
      : Promise.resolve({ data: [], error: null }),
  ]);
  if (main.error || more.error) throw new Error(CATALOG_ERROR);
  const seen = new Set<string>();
  let rows = [...(main.data as unknown as Plant[]), ...((more.data ?? []) as unknown as Plant[])]
    .filter((p) => !seen.has(p.id) && seen.add(p.id))
    .sort((a, b) => b.created_at.localeCompare(a.created_at));
  if (opts.limit) rows = rows.slice(0, opts.limit);
  return rows.map((p) => ({
    ...p,
    description: withExcerpt ? excerpt(p.description) : "",
  }));
}

/**
 * Glavna adresa za sadnicu koja postoji na više mesta (ista sadnica upisana u dve kategorije:
 * isti naziv i isti opis). Glavna je najstarija; vraća null ako je to baš ova ili nema duplikata.
 * Isto pravilo koristi scripts/prerender.mjs za sitemap.
 */
export async function fetchCanonicalPlant(
  p: Pick<Plant, "name" | "slug" | "description" | "category">,
): Promise<{ slug: string; category: { slug: string } } | null> {
  const { data, error } = await supabase
    .from("plants")
    .select("slug,description,created_at,category:categories!plants_category_id_fkey!inner(slug)")
    .eq("name", p.name);
  if (error || !data) return null;
  const rows = data as unknown as {
    slug: string;
    description: string | null;
    created_at: string;
    category: { slug: string };
  }[];
  const same = rows
    .filter((r) => (r.description ?? "") === (p.description ?? ""))
    .sort((a, b) => a.created_at.localeCompare(b.created_at) || a.slug.localeCompare(b.slug));
  const first = same[0];
  if (!first || (first.slug === p.slug && first.category.slug === p.category.slug)) return null;
  return { slug: first.slug, category: first.category };
}

export async function fetchPlant(categorySlug: string, slug: string): Promise<Plant | null> {
  // "*" umesto spiska kolona: gallery_urls postoji tek posle pokretanja najnovijeg
  // supabase/schema.sql, a stranica sadnice mora da radi i pre toga.
  const { data, error } = await supabase
    .from("plants")
    .select("*,category:categories!plants_category_id_fkey!inner(name,slug)")
    .eq("slug", slug)
    .eq("category.slug", categorySlug)
    .maybeSingle();
  if (error) throw new Error(CATALOG_ERROR);
  return (data as unknown as Plant | null) ?? null;
}

/** Sveži podaci za sadnice iz korpe (cena, stanje). Sadnice koje više nisu aktivne se ne vraćaju. */
export async function fetchPlantsByIds(ids: string[]): Promise<Plant[]> {
  if (!ids.length) return [];
  const { data, error } = await supabase.from("plants").select(PLANT_SELECT).in("id", ids);
  if (error) throw new Error(CATALOG_ERROR);
  return data as unknown as Plant[];
}

/** Kategorije učitane u root ruti (header, footer, početna). Prazna lista ako baza nije dostupna. */
export function useCategories(): Category[] {
  const data = useLoaderData({ from: "__root__" }) as unknown as
    { categories?: Category[] } | undefined;
  return data?.categories ?? [];
}

// --- Prikaz -----------------------------------------------------------------

export function formatPrice(value: number): string {
  const whole = Number.isInteger(value);
  const [int = "0", dec] = (whole ? String(value) : value.toFixed(2)).split(".");
  const grouped = int.replace(/\B(?=(\d{3})+(?!\d))/g, ".");
  return `${dec ? `${grouped},${dec}` : grouped} RSD`;
}

export const isOnRequest = (p: Pick<Plant, "price" | "price_on_request">) =>
  p.price_on_request || p.price == null;

type Priced = Pick<Plant, "price" | "price_on_request"> & { sale_price?: number | null };

/** Na akciji: ima cenu i nižu akcijsku cenu. */
export const isOnSale = (p: Priced) =>
  !isOnRequest(p) && p.sale_price != null && p.sale_price < (p.price as number);

/** Cena po kojoj se kupuje (akcijska ako postoji). */
export const effectivePrice = (p: Priced): number | null =>
  isOnRequest(p) ? null : isOnSale(p) ? (p.sale_price as number) : p.price;

/** Procenat popusta (zaokružen), 0 ako nije na akciji. */
export const discountPercent = (p: Priced): number =>
  isOnSale(p) ? Math.round((1 - (p.sale_price as number) / (p.price as number)) * 100) : 0;

/** Nasumičan redosled (Fisher–Yates), ne menja ulaz. */
export function shuffle<T>(list: T[]): T[] {
  const a = [...list];
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [a[i], a[j]] = [a[j] as T, a[i] as T];
  }
  return a;
}

/** Može u korpu: ima cenu i nije „Nema na stanju". */
export const isPurchasable = (p: Pick<Plant, "price" | "price_on_request" | "stock_status">) =>
  !isOnRequest(p) && p.stock_status !== "out_of_stock";

export const priceLabel = (p: Priced) =>
  isOnRequest(p) ? "Cena na upit" : formatPrice(effectivePrice(p) as number);

export const stockLabel = (s: StockStatus): string | null =>
  s === "out_of_stock" ? "Nema na stanju" : s === "low_stock" ? "Niska zaliha" : null;

// Rezervne fotografije dok kategorija/sadnica nema svoju sliku u bazi.
const fallbackBySlug: Record<string, string> = {
  "vocni-sadni-materijal": images.vocke.src,
  "lozni-sadni-materijal": images.vocke.src,
  "vinske-sorte": images.vocke.src,
  "stone-sorte": images.vocke.src,
  "vocke-i-bobicasto-voce": images.siblje.src,
  "juzno-voce": images.vocke.src,
  "listopadno-drvece": images.siblje.src,
  "ukrasno-drvece": images.cetinari.src,
  "ukrasno-siblje": images.siblje.src,
  ruze: images.ruze.src,
  "cetinarske-vrste": images.cetinari.src,
};
const fallbackImage = (categorySlug: string) => {
  if (fallbackBySlug[categorySlug]) return fallbackBySlug[categorySlug];
  const s = categorySlug;
  if (s.includes("ruz")) return images.ruze.src;
  if (s.includes("zimzelen") || s.includes("drvec") || s.includes("cetinar"))
    return images.cetinari.src;
  if (s.includes("siblj") || s.includes("uvoz")) return images.siblje.src;
  if (s.includes("bilj")) return images.bilje.src;
  return images.vocke.src;
};

export const categoryImage = (c: Pick<Category, "slug" | "image_url">) =>
  c.image_url || fallbackImage(c.slug);

export const plantImage = (p: Pick<Plant, "image_url" | "category">) =>
  p.image_url || fallbackImage(p.category.slug);

/**
 * srcset za slike iz public/sadnice: uz original (1024 px) postoji i manja verzija od 480 px u
 * public/sadnice-480 (pravi je `npm run slike`). Za slike sa druge adrese (Supabase Storage,
 * spoljni link) manja verzija ne postoji → undefined, browser uzima samo `src`.
 */
export const plantSrcSet = (src: string): string | undefined => {
  const m = /^\/sadnice\/([^/]+\.webp)$/.exec(src);
  return m ? `/sadnice-480/${m[1]} 480w, ${src} 1024w` : undefined;
};

/** Manja verzija slike (480 px) za sličice do ~200 px; ostale adrese ostaju iste. */
export const plantThumb = (src: string): string =>
  src.replace(/^\/sadnice\/([^/]+\.webp)$/, "/sadnice-480/$1");

/** Sve slike sadnice za galeriju: glavna, druga (sadnica/kalem), pa dodatne — bez duplikata. */
export const plantGallery = (
  p: Pick<Plant, "image_url" | "hover_image_url" | "gallery_urls" | "category">,
): string[] => [
  ...new Set(
    [plantImage(p), p.hover_image_url, ...(p.gallery_urls ?? [])].filter((u): u is string => !!u),
  ),
];
