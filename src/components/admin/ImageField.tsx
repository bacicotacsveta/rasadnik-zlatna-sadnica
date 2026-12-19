import { ImagePlus } from "lucide-react";
import { useEffect, useState } from "react";
import { IMAGE_ACCEPT, IMAGE_MAX_MB, imageError, imageUrlError } from "@/lib/admin-catalog";

/** Izbor slike sa pregledom. Odbija pogrešan tip i prevelik fajl pre slanja. */
export function ImageField({
  id,
  currentUrl,
  file,
  onFile,
  url,
  onUrl,
  label = "Slika",
}: {
  id: string;
  label?: string;
  /** slika koja je već sačuvana (prikazuje se dok se ne izabere nova) */
  currentUrl: string | null;
  file: File | null;
  onFile: (file: File | null) => void;
  /** nalepljeni link slike (opciono — ako se ne prosledi, polje za link se ne prikazuje) */
  url?: string;
  onUrl?: (url: string) => void;
}) {
  const [preview, setPreview] = useState<string | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [urlErr, setUrlErr] = useState<string | null>(null);

  useEffect(() => {
    if (!file) {
      setPreview(null);
      return;
    }
    const url = URL.createObjectURL(file);
    setPreview(url);
    return () => URL.revokeObjectURL(url);
  }, [file]);

  const trimmedUrl = url?.trim() ?? "";
  const shown = preview ?? (!urlErr && trimmedUrl ? trimmedUrl : null) ?? currentUrl;

  return (
    <div>
      <label htmlFor={id} className="text-sm font-semibold">
        {label}
      </label>
      <div className="mt-2 flex items-center gap-4">
        <div className="grid h-28 w-24 shrink-0 place-items-center overflow-hidden rounded-xl border border-border bg-muted">
          {shown ? (
            <img src={shown} alt="" className="h-full w-full object-cover" />
          ) : (
            <ImagePlus className="h-6 w-6 text-muted-foreground" aria-hidden="true" />
          )}
        </div>
        <div className="min-w-0 flex-1">
          <input
            id={id}
            type="file"
            accept={IMAGE_ACCEPT}
            aria-describedby={`${id}-pomoc`}
            onChange={(e) => {
              const picked = e.target.files?.[0] ?? null;
              const invalid = picked ? imageError(picked) : null;
              setError(invalid);
              onFile(invalid ? null : picked);
              if (invalid) e.target.value = "";
            }}
            className="block w-full text-sm file:mr-3 file:min-h-11 file:cursor-pointer file:rounded-full file:border-0 file:bg-secondary file:px-4 file:text-sm file:font-semibold"
          />
          <p id={`${id}-pomoc`} className="mt-2 text-xs text-muted-foreground">
            JPG, PNG ili WebP, do {IMAGE_MAX_MB} MB.
            {currentUrl ? " Ako ne izaberete novu, ostaje postojeća slika." : ""}
          </p>
          {error && (
            <p className="mt-1 text-sm text-destructive" role="alert">
              {error}
            </p>
          )}
          {onUrl && (
            <div className="mt-3">
              <label htmlFor={`${id}-url`} className="text-xs font-semibold text-muted-foreground">
                … ili nalepite link slike (URL)
              </label>
              <input
                id={`${id}-url`}
                type="url"
                inputMode="url"
                placeholder="https://primer.rs/slika.jpg"
                value={url ?? ""}
                disabled={!!file}
                onChange={(e) => {
                  onUrl(e.target.value);
                  setUrlErr(imageUrlError(e.target.value));
                }}
                className="mt-1 w-full rounded-xl border border-input bg-card px-3 py-2 text-sm outline-none focus:border-amber disabled:opacity-60"
              />
              {file ? (
                <p className="mt-1 text-xs text-muted-foreground">
                  Izabran je fajl — on ima prednost nad linkom.
                </p>
              ) : urlErr ? (
                <p className="mt-1 text-sm text-destructive" role="alert">
                  {urlErr}
                </p>
              ) : null}
            </div>
          )}
        </div>
      </div>
    </div>
  );
}
