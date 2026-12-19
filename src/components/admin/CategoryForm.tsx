import { Loader2 } from "lucide-react";
import { useState, type FormEvent } from "react";
import { imageUrlError, updateCategory, type AdminCategory } from "@/lib/admin-catalog";
import { btn } from "@/components/site/buttons";
import { ImageField } from "./ImageField";
import { adminField } from "./PlantForm";

const DESCRIPTION_MAX = 600;

/** Izmena opisa i slike kategorije. */
export function CategoryForm({
  category,
  onSaved,
  onCancel,
}: {
  category: AdminCategory;
  onSaved: () => void;
  onCancel: () => void;
}) {
  const [name, setName] = useState(category.name);
  const [description, setDescription] = useState(category.description ?? "");
  const [file, setFile] = useState<File | null>(null);
  const [imageUrl, setImageUrl] = useState("");
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);

  const submit = async (e: FormEvent<HTMLFormElement>) => {
    e.preventDefault();
    if (busy) return;
    const urlInvalid = file ? null : imageUrlError(imageUrl);
    if (urlInvalid) {
      setError(urlInvalid);
      return;
    }
    setBusy(true);
    setError(null);
    try {
      await updateCategory(category, {
        description,
        file,
        imageUrl,
        // preimenuje se samo podkategorija; adresa stranice (slug) ostaje ista
        name: category.parent_id ? name : undefined,
      });
      onSaved();
    } catch (err) {
      setError(err instanceof Error ? err.message : "Čuvanje nije uspelo.");
      setBusy(false);
    }
  };

  return (
    <form onSubmit={submit} noValidate className="flex flex-col gap-5">
      <ImageField
        id="kategorija-slika"
        currentUrl={category.image_url}
        file={file}
        onFile={setFile}
        url={imageUrl}
        onUrl={setImageUrl}
      />
      {category.parent_id && (
        <div>
          <label htmlFor="kategorija-naziv" className="text-sm font-semibold">
            Naziv
          </label>
          <input
            id="kategorija-naziv"
            value={name}
            maxLength={120}
            onChange={(e) => setName(e.target.value)}
            className={adminField}
          />
          <p className="mt-1 text-xs text-muted-foreground">
            Adresa stranice ostaje ista i posle preimenovanja.
          </p>
        </div>
      )}
      <div>
        <label htmlFor="kategorija-opis" className="text-sm font-semibold">
          Opis
        </label>
        <textarea
          id="kategorija-opis"
          rows={5}
          value={description}
          maxLength={DESCRIPTION_MAX}
          onChange={(e) => setDescription(e.target.value)}
          className={adminField}
        />
        <p className="mt-1 text-xs text-muted-foreground">
          {description.length} / {DESCRIPTION_MAX} znakova
        </p>
      </div>
      {error && (
        <p className="text-sm text-destructive" role="alert">
          {error}
        </p>
      )}
      <div className="flex flex-wrap gap-2">
        <button type="submit" disabled={busy} className={btn({ variant: "spruce" })}>
          {busy && <Loader2 className="h-4 w-4 animate-spin" />}
          {busy ? "Čuvanje…" : "Sačuvaj izmene"}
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
