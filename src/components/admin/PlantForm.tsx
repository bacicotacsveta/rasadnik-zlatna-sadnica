import { Loader2 } from "lucide-react";
import { useState, type FormEvent } from "react";
import {
  categoryLabel,
  imageUrlError,
  leafCategories,
  savePlant,
  type AdminCategory,
  type AdminPlant,
  type PlantInput,
} from "@/lib/admin-catalog";
import { btn } from "@/components/site/buttons";
import { GalleryField } from "./GalleryField";
import { ImageField } from "./ImageField";

export const adminField =
  "mt-2 w-full rounded-xl border border-input bg-card px-4 py-3 text-base outline-none focus:border-amber";

const NAME_MAX = 160;
const DESCRIPTION_MAX = 15000;
const PRICE_MAX = 99_999_999;

/** Forma za dodavanje (plant = null) i izmenu sadnice. */
export function PlantForm({
  plant,
  categories,
  defaultCategoryId,
  onSaved,
  onCancel,
}: {
  plant: AdminPlant | null;
  categories: AdminCategory[];
  /** unapred izabrana kategorija pri dodavanju nove sadnice */
  defaultCategoryId?: string;
  onSaved: () => void;
  onCancel: () => void;
}) {
  const [name, setName] = useState(plant?.name ?? "");
  const [description, setDescription] = useState(plant?.description ?? "");
  const [categoryId, setCategoryId] = useState(plant?.category_id ?? defaultCategoryId ?? "");
  const [onRequest, setOnRequest] = useState(plant?.price_on_request ?? false);
  const [priceText, setPriceText] = useState(plant?.price != null ? String(plant.price) : "");
  const [onSale, setOnSale] = useState(plant?.sale_price != null);
  const [saleText, setSaleText] = useState(
    plant?.sale_price != null ? String(plant.sale_price) : "",
  );
  const [file, setFile] = useState<File | null>(null);
  const [imageUrl, setImageUrl] = useState("");
  const [hoverFile, setHoverFile] = useState<File | null>(null);
  const [hoverUrl, setHoverUrl] = useState("");
  const [galleryUrls, setGalleryUrls] = useState<string[]>(plant?.gallery_urls ?? []);
  const [galleryFiles, setGalleryFiles] = useState<File[]>([]);
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);

  const validate = (): PlantInput | string => {
    if (!name.trim()) return "Unesite naziv sadnice.";
    if (!categoryId) return "Izaberite kategoriju.";
    let price: number | null = null;
    let salePrice: number | null = null;
    if (!onRequest) {
      price = Number(priceText.trim().replace(",", "."));
      if (!priceText.trim() || !Number.isFinite(price) || price < 0 || price > PRICE_MAX)
        return "Unesite ispravnu cenu u dinarima ili izaberite „Cena na upit”.";
      price = Math.round(price * 100) / 100;
      if (onSale) {
        salePrice = Number(saleText.trim().replace(",", "."));
        if (!saleText.trim() || !Number.isFinite(salePrice) || salePrice < 0)
          return "Unesite ispravnu akcijsku cenu.";
        salePrice = Math.round(salePrice * 100) / 100;
        if (salePrice >= price) return "Akcijska cena mora biti manja od stare cene.";
      }
    }
    if (!file) {
      const urlInvalid = imageUrlError(imageUrl);
      if (urlInvalid) return urlInvalid;
    }
    if (!hoverFile) {
      const urlInvalid = imageUrlError(hoverUrl);
      if (urlInvalid) return urlInvalid;
    }
    return {
      name,
      description,
      categoryId,
      price,
      salePrice,
      priceOnRequest: onRequest,
      file,
      imageUrl: file ? null : imageUrl.trim() || null,
      hoverFile,
      hoverImageUrl: hoverFile ? null : hoverUrl.trim() || null,
      galleryUrls,
      galleryFiles,
    };
  };

  const submit = async (e: FormEvent<HTMLFormElement>) => {
    e.preventDefault();
    if (busy) return;
    const input = validate();
    if (typeof input === "string") {
      setError(input);
      return;
    }
    setBusy(true);
    setError(null);
    try {
      await savePlant(input, plant);
      onSaved();
    } catch (err) {
      setError(err instanceof Error ? err.message : "Čuvanje nije uspelo.");
      setBusy(false);
    }
  };

  return (
    <form onSubmit={submit} noValidate className="flex flex-col gap-5">
      <ImageField
        id="sadnica-slika"
        currentUrl={plant?.image_url ?? null}
        file={file}
        onFile={setFile}
        url={imageUrl}
        onUrl={setImageUrl}
      />

      <ImageField
        id="sadnica-slika-hover"
        label="Druga slika — sadnica/kalem (prikazuje se kad se pređe mišem preko proizvoda i u galeriji na stranici sadnice)"
        currentUrl={plant?.hover_image_url ?? null}
        file={hoverFile}
        onFile={setHoverFile}
        url={hoverUrl}
        onUrl={setHoverUrl}
      />

      <GalleryField
        id="sadnica-galerija"
        urls={galleryUrls}
        onUrls={setGalleryUrls}
        files={galleryFiles}
        onFiles={setGalleryFiles}
      />

      <div>
        <label htmlFor="sadnica-naziv" className="text-sm font-semibold">
          Naziv
        </label>
        <input
          id="sadnica-naziv"
          value={name}
          maxLength={NAME_MAX}
          onChange={(e) => setName(e.target.value)}
          className={adminField}
        />
      </div>

      <div>
        <label htmlFor="sadnica-kategorija" className="text-sm font-semibold">
          Kategorija
        </label>
        <select
          id="sadnica-kategorija"
          value={categoryId}
          onChange={(e) => setCategoryId(e.target.value)}
          className={adminField}
        >
          <option value="">Izaberite…</option>
          {leafCategories(categories).map((c) => (
            <option key={c.id} value={c.id}>
              {categoryLabel(c, categories)}
            </option>
          ))}
        </select>
      </div>

      <div>
        <label htmlFor="sadnica-cena" className="text-sm font-semibold">
          Cena (RSD)
        </label>
        <input
          id="sadnica-cena"
          inputMode="decimal"
          value={onRequest ? "" : priceText}
          disabled={onRequest}
          placeholder={onRequest ? "Cena na upit" : "npr. 450"}
          onChange={(e) => setPriceText(e.target.value)}
          className={`${adminField} disabled:opacity-60`}
        />
        <label className="mt-3 flex min-h-11 items-center gap-3 text-sm">
          <input
            type="checkbox"
            checked={onRequest}
            onChange={(e) => setOnRequest(e.target.checked)}
            className="h-5 w-5 accent-[var(--spruce)]"
          />
          Cena na upit (sadnica se ne može naručiti preko sajta)
        </label>
        {!onRequest && (
          <div className="mt-2 rounded-xl border border-dashed border-amber/60 bg-amber/5 p-4">
            <label className="flex min-h-11 items-center gap-3 text-sm font-semibold">
              <input
                type="checkbox"
                checked={onSale}
                onChange={(e) => setOnSale(e.target.checked)}
                className="h-5 w-5 accent-[var(--amber)]"
              />
              Akcija (prikazuje se i na stranici „Proizvodi na akciji”)
            </label>
            {onSale && (
              <div className="mt-2">
                <label htmlFor="sadnica-akcija" className="text-sm">
                  Nova akcijska cena (RSD) — cena iznad se prikazuje kao stara, precrtana
                </label>
                <input
                  id="sadnica-akcija"
                  inputMode="decimal"
                  value={saleText}
                  placeholder="npr. 350"
                  onChange={(e) => setSaleText(e.target.value)}
                  className={adminField}
                />
              </div>
            )}
          </div>
        )}
      </div>

      <div>
        <label htmlFor="sadnica-opis" className="text-sm font-semibold">
          Kratak opis
        </label>
        <textarea
          id="sadnica-opis"
          rows={5}
          value={description}
          maxLength={DESCRIPTION_MAX}
          onChange={(e) => setDescription(e.target.value)}
          className={adminField}
        />
      </div>

      {error && (
        <p className="text-sm text-destructive" role="alert">
          {error}
        </p>
      )}

      <div className="flex flex-wrap gap-2">
        <button type="submit" disabled={busy} className={btn({ variant: "spruce" })}>
          {busy && <Loader2 className="h-4 w-4 animate-spin" />}
          {busy ? "Čuvanje…" : plant ? "Sačuvaj izmene" : "Dodaj sadnicu"}
        </button>
        <button
          type="button"
          onClick={onCancel}
          disabled={busy}
          className={btn({ variant: "outline" })}
        >
          Otkaži
        </button>
      </div>
    </form>
  );
}
