import { X } from "lucide-react";
import { useEffect, useMemo, useState } from "react";
import {
  GALLERY_MAX,
  IMAGE_ACCEPT,
  IMAGE_MAX_MB,
  imageError,
  imageUrlError,
} from "@/lib/admin-catalog";
import { btn } from "@/components/site/buttons";
import { cn } from "@/lib/utils";

/** Dodatne slike sadnice: više fajlova odjednom i/ili nalepljeni linkovi, sa uklanjanjem. */
export function GalleryField({
  id,
  urls,
  onUrls,
  files,
  onFiles,
}: {
  id: string;
  /** slike koje su već sačuvane ili dodate kao link */
  urls: string[];
  onUrls: (urls: string[]) => void;
  /** novi fajlovi koji se šalju pri čuvanju */
  files: File[];
  onFiles: (files: File[]) => void;
}) {
  const [link, setLink] = useState("");
  const [error, setError] = useState<string | null>(null);
  const previews = useMemo(() => files.map((f) => URL.createObjectURL(f)), [files]);
  useEffect(() => () => previews.forEach((p) => URL.revokeObjectURL(p)), [previews]);

  const room = GALLERY_MAX - urls.length - files.length;
  const tooMany = `Najviše ${GALLERY_MAX} dodatnih slika po sadnici.`;

  const addFiles = (picked: File[]) => {
    const invalid = picked.map(imageError).find(Boolean);
    if (invalid) return setError(invalid);
    setError(picked.length > room ? tooMany : null);
    onFiles([...files, ...picked.slice(0, Math.max(room, 0))]);
  };

  const addLink = () => {
    const value = link.trim();
    if (!value) return;
    const invalid = imageUrlError(value) ?? (room <= 0 ? tooMany : null);
    if (invalid) return setError(invalid);
    if (!urls.includes(value)) onUrls([...urls, value]);
    setLink("");
    setError(null);
  };

  const thumbs = [
    ...urls.map((src, i) => ({ src, remove: () => onUrls(urls.filter((_, x) => x !== i)) })),
    ...previews.map((src, i) => ({ src, remove: () => onFiles(files.filter((_, x) => x !== i)) })),
  ];

  return (
    <div>
      <label htmlFor={id} className="text-sm font-semibold">
        Dodatne slike (galerija na stranici sadnice)
      </label>
      {thumbs.length > 0 && (
        <ul className="mt-2 flex flex-wrap gap-2">
          {thumbs.map((t, i) => (
            <li
              key={t.src}
              className="relative h-24 w-20 overflow-hidden rounded-xl border border-border bg-muted"
            >
              <img src={t.src} alt="" className="h-full w-full object-cover" />
              <button
                type="button"
                onClick={() => {
                  t.remove();
                  setError(null);
                }}
                className="absolute right-1 top-1 grid h-7 w-7 place-items-center rounded-full bg-foreground/80 text-background"
                aria-label={`Ukloni dodatnu sliku ${i + 1}`}
              >
                <X className="h-4 w-4" />
              </button>
            </li>
          ))}
        </ul>
      )}
      <input
        id={id}
        type="file"
        multiple
        accept={IMAGE_ACCEPT}
        aria-describedby={`${id}-pomoc`}
        onChange={(e) => {
          addFiles(Array.from(e.target.files ?? []));
          e.target.value = "";
        }}
        className="mt-2 block w-full text-sm file:mr-3 file:min-h-11 file:cursor-pointer file:rounded-full file:border-0 file:bg-secondary file:px-4 file:text-sm file:font-semibold"
      />
      <p id={`${id}-pomoc`} className="mt-2 text-xs text-muted-foreground">
        Možete izabrati više slika odjednom (JPG, PNG ili WebP, do {IMAGE_MAX_MB} MB svaka, najviše{" "}
        {GALLERY_MAX}). Na stranici sadnice kupac ih lista zajedno sa glavnom i drugom slikom.
      </p>
      <div className="mt-3">
        <label htmlFor={`${id}-url`} className="text-xs font-semibold text-muted-foreground">
          … ili nalepite link slike (URL) i kliknite „Dodaj”
        </label>
        <div className="mt-1 flex gap-2">
          <input
            id={`${id}-url`}
            type="url"
            inputMode="url"
            placeholder="https://primer.rs/slika.jpg"
            value={link}
            onChange={(e) => setLink(e.target.value)}
            onBlur={addLink}
            onKeyDown={(e) => {
              if (e.key !== "Enter") return;
              e.preventDefault(); // Enter dodaje link, ne šalje celu formu
              addLink();
            }}
            className="w-full min-w-0 rounded-xl border border-input bg-card px-3 py-2 text-sm outline-none focus:border-amber"
          />
          <button
            type="button"
            onClick={addLink}
            className={cn(btn({ variant: "outline", size: "sm" }), "shrink-0")}
          >
            Dodaj
          </button>
        </div>
      </div>
      {error && (
        <p className="mt-2 text-sm text-destructive" role="alert">
          {error}
        </p>
      )}
    </div>
  );
}
