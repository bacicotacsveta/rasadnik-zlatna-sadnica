// Admin operacije nad katalogom (sadnice, kategorije, slike).
// Rade samo sa admin sesijom — RLS u bazi odbija sve ostale.
import { byCategoryOrder, type StockStatus } from "@/lib/catalog";
import { supabase } from "@/lib/supabase";

export interface AdminCategory {
  id: string;
  name: string;
  slug: string;
  description: string | null;
  image_url: string | null;
  /** nadređena kategorija (podkategorije je imaju); kolona postoji posle supabase/katalog.sql */
  parent_id?: string | null;
  sort_order?: number | null;
}

/** Naziv za prikaz u adminu: „Lozni sadni materijal → Vinske sorte". */
export function categoryLabel(c: AdminCategory, all: AdminCategory[]): string {
  const parent = c.parent_id ? all.find((x) => x.id === c.parent_id) : undefined;
  return parent ? `${parent.name} → ${c.name}` : c.name;
}

/** Kategorije u koje se dodaju sadnice: one koje nemaju podkategorije. */
export function leafCategories(all: AdminCategory[]): AdminCategory[] {
  return all.filter((c) => !all.some((x) => x.parent_id === c.id));
}

export interface AdminPlant {
  id: string;
  name: string;
  slug: string;
  description: string;
  price: number | null;
  sale_price: number | null;
  price_on_request: boolean;
  image_url: string | null;
  hover_image_url: string | null;
  /** dodatne slike (galerija); kolona postoji posle najnovijeg supabase/schema.sql */
  gallery_urls?: string[] | null;
  stock_status: StockStatus;
  is_active: boolean;
  created_at: string;
  category_id: string;
  category: { name: string; slug: string } | null;
}

/** Najviše dodatnih slika po sadnici. */
export const GALLERY_MAX = 8;

export interface PlantInput {
  name: string;
  description: string;
  categoryId: string;
  price: number | null;
  /** akcijska cena (mora biti manja od price); null = nije na akciji */
  salePrice: number | null;
  priceOnRequest: boolean;
  /** nova slika; null = zadrži postojeću */
  file: File | null;
  /** link na sliku (umesto fajla); prazan string / null = ne menjaj */
  imageUrl: string | null;
  /** druga slika (sadnica/kalem) za hover efekat */
  hoverFile: File | null;
  hoverImageUrl: string | null;
  /** dodatne slike koje ostaju (već sačuvane ili nalepljeni linkovi), redom prikaza */
  galleryUrls: string[];
  /** nove dodatne slike; dodaju se na kraj galerije */
  galleryFiles: File[];
}

// --- Greške -------------------------------------------------------------------

function fail(error: { code?: string }, fallback: string): never {
  if (error.code === "23505")
    throw new Error("Sadnica sa tim nazivom već postoji. Izmenite naziv i pokušajte ponovo.");
  if (error.code === "23503") throw new Error("Izabrana kategorija više ne postoji.");
  if (error.code === "42501" || error.code === "PGRST116")
    throw new Error("Izmena nije dozvoljena ili stavka više ne postoji. Osvežite stranicu.");
  throw new Error(fallback);
}

const LOAD_ERROR = "Podaci se nisu učitali. Proverite internet vezu i pokušajte ponovo.";
const SAVE_ERROR = "Čuvanje nije uspelo. Proverite internet vezu i pokušajte ponovo.";

// --- Slike (Supabase Storage, bucket plant-images) ------------------------------

const BUCKET = "plant-images";
const PUBLIC_MARKER = `/storage/v1/object/public/${BUCKET}/`;
const IMAGE_EXT: Record<string, string> = {
  "image/jpeg": "jpg",
  "image/png": "png",
  "image/webp": "webp",
};
export const IMAGE_ACCEPT = Object.keys(IMAGE_EXT).join(",");
export const IMAGE_MAX_MB = 5;

/** Poruka greške ako slika nije dozvoljenog tipa ili veličine (ista pravila važe i u bucketu). */
export function imageError(file: File): string | null {
  if (!IMAGE_EXT[file.type]) return "Slika mora biti u formatu JPG, PNG ili WebP.";
  if (file.size > IMAGE_MAX_MB * 1024 * 1024)
    return `Slika je prevelika. Najveća dozvoljena veličina je ${IMAGE_MAX_MB} MB.`;
  return null;
}

/** Poruka greške ako nalepljeni link slike nije ispravan (mora biti puna https adresa). */
export function imageUrlError(url: string): string | null {
  const v = url.trim();
  if (!v) return null;
  try {
    const u = new URL(v);
    if (u.protocol !== "https:" && u.protocol !== "http:")
      return "Link slike mora da počinje sa https:// (ili http://).";
    return null;
  } catch {
    return "Link slike nije ispravan. Nalepite punu adresu, npr. https://primer.rs/slika.jpg";
  }
}

/** Nasumično ime fajla. crypto.randomUUID ne postoji na http adresi (osim localhost), a ovo radi svuda. */
function randomName(): string {
  const bytes = crypto.getRandomValues(new Uint8Array(16));
  return Array.from(bytes, (b) => b.toString(16).padStart(2, "0")).join("");
}

async function uploadImage(file: File, folder: "plants" | "categories"): Promise<string> {
  const invalid = imageError(file);
  if (invalid) throw new Error(invalid);
  const path = `${folder}/${randomName()}.${IMAGE_EXT[file.type]}`;
  const { error } = await supabase.storage
    .from(BUCKET)
    .upload(path, file, { contentType: file.type, cacheControl: "31536000" });
  if (error) throw new Error("Slika nije poslata. Pokušajte ponovo.");
  return supabase.storage.from(BUCKET).getPublicUrl(path).data.publicUrl;
}

/** Briše fajl iz bucketa. Ako ne uspe, samo se loguje — ne sme da obori čuvanje. */
async function removeImage(url: string | null): Promise<void> {
  const at = url ? url.indexOf(PUBLIC_MARKER) : -1;
  if (!url || at < 0) return;
  const path = decodeURIComponent(url.slice(at + PUBLIC_MARKER.length));
  const { error } = await supabase.storage.from(BUCKET).remove([path]);
  if (error) console.error("Brisanje slike nije uspelo:", error.message);
}

// --- Slug -----------------------------------------------------------------------

export function slugify(text: string): string {
  return text
    .toLowerCase()
    .replace(/đ/g, "dj")
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-+|-+$/g, "");
}

async function uniquePlantSlug(name: string): Promise<string> {
  const base = slugify(name) || "sadnica";
  const { data, error } = await supabase.from("plants").select("slug").like("slug", `${base}%`);
  if (error) fail(error, SAVE_ERROR);
  const taken = new Set((data as { slug: string }[]).map((r) => r.slug));
  if (!taken.has(base)) return base;
  let n = 2;
  while (taken.has(`${base}-${n}`)) n++;
  return `${base}-${n}`;
}

// --- Sadnice --------------------------------------------------------------------

// "*" umesto spiska kolona: gallery_urls postoji tek posle najnovijeg supabase/schema.sql.
const PLANT_COLS = "*,category:categories!plants_category_id_fkey(name,slug)";

/** Sve sadnice, i neaktivne (admin ih vidi zahvaljujući RLS politici). */
export async function listPlants(): Promise<AdminPlant[]> {
  const { data, error } = await supabase
    .from("plants")
    .select(PLANT_COLS)
    .order("created_at", { ascending: false });
  if (error) throw new Error(LOAD_ERROR);
  return data as unknown as AdminPlant[];
}

/** Dodaje novu sadnicu ili menja postojeću. Slug se pravi samo pri dodavanju (adresa ostaje ista). */
export async function savePlant(input: PlantInput, existing: AdminPlant | null): Promise<void> {
  // Sve što se pošalje u ovom čuvanju; briše se ako čuvanje ne uspe (nema slika bez sadnice).
  const fresh: string[] = [];
  const upload = async (file: File) => {
    const url = await uploadImage(file, "plants");
    fresh.push(url);
    return url;
  };
  // Slike koje posle uspešnog čuvanja više nisu u upotrebi.
  const stale: string[] = [];
  try {
    const uploaded = input.file ? await upload(input.file) : null;
    const uploadedHover = input.hoverFile ? await upload(input.hoverFile) : null;
    // Fajl ima prednost; ako fajla nema, koristi se nalepljeni link; inače slika ostaje ista.
    const nextImage = uploaded ?? (input.imageUrl?.trim() || null);
    const nextHover = uploadedHover ?? (input.hoverImageUrl?.trim() || null);
    const prevGallery = existing?.gallery_urls ?? [];
    const gallery = [...input.galleryUrls];
    for (const file of input.galleryFiles) gallery.push(await upload(file));
    if (gallery.length > GALLERY_MAX)
      throw new Error(`Najviše ${GALLERY_MAX} dodatnih slika po sadnici.`);
    // Kolona se šalje samo kad se galerija menja, da čuvanje radi i pre nego što kolona postoji.
    const galleryChanged =
      gallery.length !== prevGallery.length || gallery.some((u, i) => u !== prevGallery[i]);
    const row = {
      name: input.name.trim(),
      description: input.description.trim(),
      category_id: input.categoryId,
      price: input.priceOnRequest ? null : input.price,
      sale_price: input.priceOnRequest ? null : input.salePrice,
      price_on_request: input.priceOnRequest,
      ...(nextImage ? { image_url: nextImage } : {}),
      ...(nextHover ? { hover_image_url: nextHover } : {}),
      ...(galleryChanged ? { gallery_urls: gallery } : {}),
    };
    const { error } = existing
      ? await supabase.from("plants").update(row).eq("id", existing.id).select("id").single()
      : await supabase
          .from("plants")
          .insert({ ...row, slug: await uniquePlantSlug(row.name) })
          .select("id")
          .single();
    if (error) {
      // PGRST204 = kolona ne postoji u bazi
      if (galleryChanged && error.code === "PGRST204")
        throw new Error(
          "Dodatne slike još nisu uključene u bazi. Pokrenite najnoviji supabase/schema.sql u Supabase SQL Editoru, pa pokušajte ponovo.",
        );
      fail(error, SAVE_ERROR);
    }
    if (nextImage && existing?.image_url && existing.image_url !== nextImage)
      stale.push(existing.image_url);
    if (nextHover && existing?.hover_image_url && existing.hover_image_url !== nextHover)
      stale.push(existing.hover_image_url);
    stale.push(...prevGallery.filter((u) => !gallery.includes(u)));
  } catch (e) {
    await Promise.all(fresh.map(removeImage));
    throw e;
  }
  // Zamenjene i izbačene slike (iz našeg bucketa) se brišu.
  await Promise.all(stale.map(removeImage));
}

export async function setPlantStock(id: string, stock_status: StockStatus): Promise<void> {
  const { error } = await supabase
    .from("plants")
    .update({ stock_status })
    .eq("id", id)
    .select("id")
    .single();
  if (error) fail(error, SAVE_ERROR);
}

export async function setPlantActive(id: string, is_active: boolean): Promise<void> {
  const { error } = await supabase
    .from("plants")
    .update({ is_active })
    .eq("id", id)
    .select("id")
    .single();
  if (error) fail(error, SAVE_ERROR);
}

/** Trajno briše sadnicu i njenu sliku. Stare porudžbine zadržavaju naziv i cenu. */
export async function deletePlant(plant: AdminPlant): Promise<void> {
  const { error } = await supabase.from("plants").delete().eq("id", plant.id).select("id").single();
  if (error) fail(error, "Brisanje nije uspelo. Pokušajte ponovo.");
  await removeImage(plant.image_url);
  await Promise.all((plant.gallery_urls ?? []).map(removeImage));
}

// --- Kategorije -----------------------------------------------------------------

/** Sve kategorije: glavne po redosledu, a iza svake njene podkategorije. */
export async function listCategories(): Promise<AdminCategory[]> {
  const { data, error } = await supabase.from("categories").select("*");
  if (error) throw new Error(LOAD_ERROR);
  const rows = [...(data as AdminCategory[])].sort(byCategoryOrder);
  return rows
    .filter((c) => !c.parent_id)
    .flatMap((c) => [c, ...rows.filter((x) => x.parent_id === c.id)]);
}

/**
 * Nova kategorija. Bez roditelja (parent = null) to je glavna kategorija
 * (npr. „Voćni sadni materijal”); sa roditeljem je podkategorija (npr. „Šljiva”).
 */
export async function createSubcategory(
  parent: AdminCategory | null,
  input: { name: string; description: string; file: File | null; imageUrl?: string | null },
): Promise<void> {
  const name = input.name.trim();
  if (!name) throw new Error("Unesite naziv.");
  if (!input.file) {
    const urlInvalid = imageUrlError(input.imageUrl ?? "");
    if (urlInvalid) throw new Error(urlInvalid);
  }
  const base = slugify(name);
  if (!base) throw new Error("Naziv mora sadržati slova ili brojeve.");
  const { data, error: readError } = await supabase
    .from("categories")
    .select("slug")
    .like("slug", `${base}%`);
  if (readError) throw new Error(SAVE_ERROR);
  const taken = new Set((data as { slug: string }[]).map((r) => r.slug));
  let slug = base;
  for (let n = 2; taken.has(slug); n++) slug = `${base}-${n}`;

  const uploaded = input.file ? await uploadImage(input.file, "categories") : null;
  const { error } = await supabase
    .from("categories")
    .insert({
      name,
      slug,
      parent_id: parent?.id ?? null,
      description: input.description.trim() || null,
      image_url: uploaded ?? (input.imageUrl?.trim() || null),
    })
    .select("id")
    .single();
  if (error) {
    if (uploaded) await removeImage(uploaded);
    fail(error, SAVE_ERROR);
  }
}

/** Briše podkategoriju. Ne dozvoljava ako u njoj ima sadnica (prvo ih obriši ili prebaci). */
export async function deleteSubcategory(category: AdminCategory): Promise<void> {
  if (!category.parent_id) {
    const { count: subs, error: subError } = await supabase
      .from("categories")
      .select("id", { count: "exact", head: true })
      .eq("parent_id", category.id);
    if (subError) throw new Error("Brisanje nije uspelo. Pokušajte ponovo.");
    if (subs) {
      throw new Error(
        `Kategorija „${category.name}” ima podkategorije (${subs}). Prvo njih obrišite.`,
      );
    }
  }
  const { count, error: countError } = await supabase
    .from("plants")
    .select("id", { count: "exact", head: true })
    .eq("category_id", category.id);
  if (countError) throw new Error("Brisanje nije uspelo. Pokušajte ponovo.");
  if (count) {
    throw new Error(
      `U podkategoriji „${category.name}” ima sadnica (${count}). Prvo ih obrišite ili prebacite u drugu kategoriju.`,
    );
  }
  const { error } = await supabase
    .from("categories")
    .delete()
    .eq("id", category.id)
    .select("id")
    .single();
  if (error) fail(error, "Brisanje nije uspelo. Pokušajte ponovo.");
  await removeImage(category.image_url);
}

export async function updateCategory(
  category: AdminCategory,
  input: {
    description: string;
    file: File | null;
    imageUrl?: string | null;
    name?: string | undefined;
  },
): Promise<void> {
  const newName = input.name?.trim();
  if (input.name !== undefined && !newName) throw new Error("Unesite naziv.");
  const uploaded = input.file ? await uploadImage(input.file, "categories") : null;
  const nextImage = uploaded ?? (input.imageUrl?.trim() || null);
  const { error } = await supabase
    .from("categories")
    .update({
      ...(newName ? { name: newName } : {}),
      description: input.description.trim() || null,
      ...(nextImage ? { image_url: nextImage } : {}),
    })
    .eq("id", category.id)
    .select("id")
    .single();
  if (error) {
    if (uploaded) await removeImage(uploaded);
    fail(error, SAVE_ERROR);
  }
  if (uploaded) await removeImage(category.image_url);
}
