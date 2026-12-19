import { Link } from "@tanstack/react-router";
import { setConsent, useConsent } from "@/lib/consent";
import { btn } from "./buttons";

/**
 * Obaveštenje o kolačićima: prikazuje se dok posetilac ne izabere.
 * Nalazi se i u HTML-u sa servera (tamo se izbor ne zna), da se pojavi odmah, a ne tek kad
 * JavaScript proradi — njegov tekst je na telefonu najveći element na ekranu (LCP).
 * Posetiocu koji je već birao sakriva ga CSS (.kolacici-izabrani, postavlja skripta u <head>).
 */
export function CookieBanner() {
  const consent = useConsent();
  if (consent === "all" || consent === "necessary") return null;
  return (
    <section
      data-cookie-banner
      aria-label="Obaveštenje o kolačićima"
      className="fixed inset-x-0 bottom-0 z-40 p-3 safe-bottom sm:p-4"
    >
      <div className="mx-auto flex max-w-4xl flex-col gap-4 rounded-2xl border border-border bg-card p-5 shadow-lift sm:flex-row sm:items-center">
        <p className="text-sm text-muted-foreground">
          <strong className="text-foreground">Kolačići i privatnost.</strong> Sajt u vašem
          pregledaču čuva samo ono što je neophodno da bi radio (korpu i ovaj izbor). Ako prihvatite
          sve, uključujemo i Google Analytics (merenje poseta) i Google mapu na stranici Kontakt; to
          su Google servisi koji postavljaju svoje kolačiće.{" "}
          <Link to="/politika-kolacica" className="font-semibold text-foreground underline">
            Politika kolačića
          </Link>
        </p>
        <div className="flex shrink-0 flex-col gap-2 sm:flex-row">
          <button
            type="button"
            onClick={() => setConsent("necessary")}
            className={btn({ variant: "outline", size: "sm" })}
          >
            Samo neophodno
          </button>
          <button
            type="button"
            onClick={() => setConsent("all")}
            className={btn({ variant: "outline", size: "sm" })}
          >
            Prihvatam sve
          </button>
        </div>
      </div>
    </section>
  );
}

/** Prikaz i izmena izbora (stranica Politika kolačića). */
export function CookieChoice() {
  const consent = useConsent();
  return (
    <div className="rounded-2xl border border-border bg-card p-5">
      <p className="text-sm">
        Vaš trenutni izbor:{" "}
        <strong className="text-foreground">
          {consent === "all"
            ? "prihvaćeno sve (Google Analytics i Google mapa)"
            : consent === "necessary"
              ? "samo neophodno"
              : "još niste izabrali"}
        </strong>
      </p>
      <div className="mt-4 flex flex-col gap-2 sm:flex-row">
        <button
          type="button"
          onClick={() => setConsent("necessary")}
          aria-pressed={consent === "necessary"}
          className={btn({ variant: "outline", size: "sm" })}
        >
          Samo neophodno
        </button>
        <button
          type="button"
          onClick={() => setConsent("all")}
          aria-pressed={consent === "all"}
          className={btn({ variant: "outline", size: "sm" })}
        >
          Prihvatam sve
        </button>
      </div>
    </div>
  );
}
