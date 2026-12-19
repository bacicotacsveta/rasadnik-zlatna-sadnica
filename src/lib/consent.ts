// Izbor posetioca o kolačićima. Čuva se u localStorage pregledača.
// "all" = dozvoljeni su i sadržaji trećih strana (Google mapa); "necessary" = samo neophodno.
import { useSyncExternalStore } from "react";

export type Consent = "all" | "necessary";

export const CONSENT_KEY = "nale-kolacici-v1";
const EVENT = "nale-kolacici";

// Ako pregledač ne dozvoljava localStorage, izbor važi do zatvaranja stranice.
let memory: Consent | null = null;

function read(): Consent | null {
  try {
    const v = window.localStorage.getItem(CONSENT_KEY);
    if (v === "all" || v === "necessary") return v;
  } catch {
    // localStorage nije dostupan
  }
  return memory;
}

export function setConsent(value: Consent): void {
  memory = value;
  try {
    window.localStorage.setItem(CONSENT_KEY, value);
  } catch {
    // localStorage nije dostupan — ostaje izbor u memoriji
  }
  window.dispatchEvent(new Event(EVENT));
}

function subscribe(onChange: () => void): () => void {
  window.addEventListener(EVENT, onChange);
  window.addEventListener("storage", onChange);
  return () => {
    window.removeEventListener(EVENT, onChange);
    window.removeEventListener("storage", onChange);
  };
}

/**
 * Trenutni izbor: "all" / "necessary", null ako posetilac još nije birao,
 * undefined dok se stranica prikazuje na serveru (tada se ne zna).
 */
export function useConsent(): Consent | null | undefined {
  return useSyncExternalStore(subscribe, read, () => undefined);
}
