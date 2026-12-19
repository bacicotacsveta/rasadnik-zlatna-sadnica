import { Loader2 } from "lucide-react";
import { useState, type FormEvent } from "react";
import { createSubcategory, type AdminCategory } from "@/lib/admin-catalog";
import { btn } from "@/components/site/buttons";
import { ImageField } from "./ImageField";
import { adminField } from "./PlantForm";

/** Dodavanje podkategorije (npr. Šljiva) u glavnu kategoriju. */
export function SubcategoryForm({
  parent,
  onSaved,
  onCancel,
}: {
  /** null = glavna kategorija */
  parent: AdminCategory | null;
  onSaved: () => void;
  onCancel: () => void;
}) {
  const [name, setName] = useState("");
  const [description, setDescription] = useState("");
  const [file, setFile] = useState<File | null>(null);
  const [imageUrl, setImageUrl] = useState("");
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);

  const submit = async (e: FormEvent<HTMLFormElement>) => {
    e.preventDefault();
    if (busy) return;
    setBusy(true);
    setError(null);
    try {
      await createSubcategory(parent, { name, description, file, imageUrl });
      onSaved();
    } catch (err) {
      setError(err instanceof Error ? err.message : "Čuvanje nije uspelo.");
      setBusy(false);
    }
  };

  return (
    <form onSubmit={submit} noValidate className="flex flex-col gap-5">
      <ImageField
        id="podkategorija-slika"
        currentUrl={null}
        file={file}
        onFile={setFile}
        url={imageUrl}
        onUrl={setImageUrl}
      />
      <div>
        <label htmlFor="podkategorija-naziv" className="text-sm font-semibold">
          {parent ? "Naziv (npr. Šljiva)" : "Naziv (npr. Voćni sadni materijal)"}
        </label>
        <input
          id="podkategorija-naziv"
          value={name}
          maxLength={120}
          onChange={(e) => setName(e.target.value)}
          className={adminField}
        />
      </div>
      <div>
        <label htmlFor="podkategorija-opis" className="text-sm font-semibold">
          Opis (nije obavezno)
        </label>
        <textarea
          id="podkategorija-opis"
          rows={4}
          value={description}
          maxLength={600}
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
          {busy ? "Čuvanje…" : "Dodaj"}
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
