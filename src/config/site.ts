import siteUrlConfig from "./site-url.json";

// Svi kontakt podaci na jednom mestu. Zamenite placeholder vrednosti pravim podacima.
export const site = {
  name: "Rasadnik Zlatna Sadnica",
  shortName: "Zlatna Sadnica",
  /** Slogan sajta (naslov na početnoj). */
  tagline: "Sadnice koje rastu u zlato",
  /**
   * Opis rasadnika u jednoj rečenici — isti u šemi (JSON-LD), llms.txt i manifestu.
   * Samo tvrdnje koje stoje i na vidljivim stranicama sajta.
   */
  description:
    "Porodični rasadnik iz Velike Drenove kod Trstenika: sadnice voća, vinove loze, jagodičastog i bobičastog voća, ruža i ukrasnog bilja, sa dostavom u celoj Srbiji i plaćanjem pouzećem.",
  // TODO(vlasnik): godina osnivanja nije potvrđena — ne upisivati je dok vlasnik ne javi.
  // Kratak tekst o rasadniku koji se prikazuje na dnu svake stranice.
  about:
    "Rasadnik Zlatna Sadnica iz Velike Drenove proizvodi i prodaje kalemljene sadnice voća, vinove loze, bobičastog i egzotičnog voća, ruža, četinara, ukrasnog drveća i baštenskog cveća — kontrolisanog porekla, uz stručan savet pri izboru i sadnji.",
  // Kontakt podaci rasadnika.
  phone: "062/1-855-082",
  phoneIntl: "+381621855082",
  phoneHref: "tel:+381621855082",
  email: "zlatnasadnica@gmail.com",
  /** Adresa za reklamacije (prikazuje se na stranicama o povraćaju i dostavi). */
  complaintsEmail: "zlatnasadnica@gmail.com",
  address: {
    street: "Velika Drenova",
    city: "Trstenik",
    postalCode: "37245",
    country: "RS",
    region: "Rasinski okrug",
  },
  // TODO(vlasnik): tačne koordinate rasadnika (sa Google mapa). Dok ih nema, `geo` se ne
  // upisuje u šemu — pogrešne koordinate su gore nego nikakve.
  geo: null as { lat: number; lng: number } | null,
  mapEmbed: "https://www.google.com/maps?q=Velika+Drenova%2C+Trstenik%2C+Srbija&output=embed",
  // TODO(vlasnik): potvrditi radno vreme. Ako se menja, promeniti i `opens`/`closes`.
  hours: [
    { days: "Ponedeljak – petak", time: "08:00 – 17:00" },
    { days: "Subota", time: "08:00 – 15:00" },
  ],
  opens: "08:00",
  closes: "17:00",
  // TODO(vlasnik): upisati prave adrese profila; prazno polje se nigde ne prikazuje.
  social: {
    facebook: "",
    instagram: "",
    youtube: "",
    // Link profila na Google-u (Google Business Profile); upiši kad bude gotov, ide u šemu sajta.
    googleBusiness: "",
  },
  // Potvrda vlasništva sajta meta tagom (samo vrednost atributa `content`). Za Google je bolja
  // potvrda preko DNS-a (Domain property), pa ovo najčešće ostaje prazno.
  verification: {
    // Search Console: [naš nalog, klijentov nalog] — samo vrednost iz content="..."
    google: ["tTvVJeLMLibhY9i1sCI6wAdFr8pbdbA18h7moGTAmkQ", "2xalWoso7oQGOyXRYHrV4WkMIGi_LztssXYN7h1_Rqs"],
    bing: "",
  },
  // Autor sajta (potpis u footeru).
  agency: { name: "VelByte", url: "https://velbyte.rs/" },
  // Google Analytics 4 ID merenja (učitava se samo uz saglasnost za kolačiće).
  // Prazno = analitika isključena. Upiši novi G-… ID kad bude napravljen.
  gaId: "",
  /** Google Tag Manager kontejneri (Analytics + Google tag); učitavaju se tek uz saglasnost. */
  gtmIds: ["GTM-5MQC42FZ", "GTM-T6RFN3PK"],
  /**
   * Meta (Facebook) Pixel; učitava se tek uz saglasnost. content_ids = id sadnice, isto kao u
   * katalogu /meta-feed.xml. Prazno = Pixel isključen.
   */
  metaPixelId: "2557854641372514",
  themeColor: "#44580f",
} as const;

/**
 * Adresa sme u canonical/sitemap/šemu samo ako je javna https adresa: nikad localhost,
 * IP adresa ni privremena *.netlify.app adresa (to je ranije završilo u objavljenom sajtu).
 */
export function isPublicSiteUrl(value: string | undefined | null): value is string {
  if (!value) return false;
  try {
    const u = new URL(value);
    const host = u.hostname;
    return (
      u.protocol === "https:" &&
      host !== "localhost" &&
      !/^[\d.]+$/.test(host) &&
      !host.includes(":") &&
      !host.endsWith(".netlify.app") &&
      !host.endsWith(".local")
    );
  } catch {
    return false;
  }
}

/** VITE_SITE_URL ako je ispravna javna adresa, inače adresa iz src/config/site-url.json. */
export function resolveSiteUrl(envValue: string | undefined | null, fallback: string): string {
  return (isPublicSiteUrl(envValue) ? envValue : fallback).replace(/\/+$/, "");
}

/**
 * Glavna adresa sajta, bez kose crte na kraju (canonical, sitemap, Open Graph, JSON-LD).
 * JEDINO mesto gde je upisana: src/config/site-url.json (čita je i scripts/prerender.mjs).
 * Može se zameniti promenljivom VITE_SITE_URL pri buildu; neispravne vrednosti se ignorišu.
 */
export const SITE_URL = resolveSiteUrl(import.meta.env.VITE_SITE_URL, siteUrlConfig.siteUrl);

/** Puna adresa za putanju sajta ("/sadnice" → "https://…/sadnice"); spoljne adrese ostaju iste. */
export const absoluteUrl = (path: string) =>
  /^https?:\/\//.test(path) ? path : `${SITE_URL}${path.startsWith("/") ? path : `/${path}`}`;
