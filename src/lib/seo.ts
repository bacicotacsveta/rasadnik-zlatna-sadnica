import { absoluteUrl, site, SITE_URL } from "@/config/site";
import { MIN_ORDER_TOTAL } from "@/config/shop";
import { plainText } from "@/lib/rich-text";
import {
  effectivePrice,
  formatPrice,
  isOnRequest,
  isOnSale,
  plantGallery,
  type Category,
  type Plant,
} from "@/lib/catalog";

/** Slika za deljenje kad stranica nema svoju (treća slika iz hero slidera na početnoj). */
export const DEFAULT_OG_IMAGE = "/og.jpg";
export const SITE_LANG = "sr-Latn-RS";

// Stalni identifikatori entiteta: sve šeme na sajtu se preko njih povezuju u jedan graf.
export const ORG_ID = `${SITE_URL}/#organization`;
export const STORE_ID = `${SITE_URL}/#rasadnik`;
export const WEBSITE_ID = `${SITE_URL}/#website`;

const collapse = (text: string) => text.replace(/\s+/g, " ").trim();

/** Skraćuje tekst na najviše `max` znakova, na granici reči (poslednje rešenje, dodaje „…"). */
export function clip(text: string, max: number): string {
  const t = collapse(text);
  if (t.length <= max) return t;
  const cut = t.slice(0, max - 1);
  const space = cut.lastIndexOf(" ");
  return `${(space > max * 0.6 ? cut.slice(0, space) : cut).replace(/[\s,.;:—–-]+$/, "")}…`;
}

/** Rečenice teksta; tačka u broju („1.200") nije kraj rečenice. */
export function sentences(text: string): string[] {
  return (collapse(text).match(/[^.!?…]+(?:[.!?…]+(?=\s|$)|$)/g) ?? [])
    .map((s) => s.trim())
    .filter(Boolean);
}

/**
 * Meta opis od CELIH rečenica, najviše `max` znakova. Na presecanje usred rečenice se
 * pada samo kad je već prva rečenica duža od ograničenja.
 */
export function fitDescription(text: string, max = 155): string {
  const t = collapse(text);
  if (t.length <= max) return t;
  let out = "";
  for (const s of sentences(t)) {
    const next = out ? `${out} ${s}` : s;
    if (next.length > max) break;
    out = next;
  }
  return out.length >= 50 ? out : clip(t, max);
}

/**
 * Sastavlja opis: obavezan početak, pa onoliko opcionih rečenica koliko stane, pa završetak
 * (npr. dostava i plaćanje) ako ima mesta.
 */
export function composeDescription(lead: string, optional: string[], tail = "", max = 155): string {
  let out = collapse(lead);
  const reserve = tail ? tail.length + 1 : 0;
  for (const part of optional.map(collapse)) {
    if (!part) continue;
    if (out.length + 1 + part.length + reserve > max) break;
    out += ` ${part}`;
  }
  if (tail && out.length + 1 + tail.length <= max) out += ` ${tail}`;
  return fitDescription(out, max);
}

/** „1 sadnica", „3 sadnice", „13 sadnica". */
export function countLabel(n: number, forms: [string, string, string]): string {
  const d = n % 10;
  const dd = n % 100;
  const form =
    d === 1 && dd !== 11
      ? forms[0]
      : d >= 2 && d <= 4 && (dd < 12 || dd > 14)
        ? forms[1]
        : forms[2];
  return `${n} ${form}`;
}
export const plantCountLabel = (n: number) => countLabel(n, ["sadnica", "sadnice", "sadnica"]);

/**
 * Dodaje „ | Zlatna Sadnica" samo ako naslov sa njim ostaje do 65 znakova (duže Google seče,
 * pa bi se odsekao baš naziv sadnice). Brend je uvek u og:site_name i šemi.
 */
const withBrand = (title: string) => {
  if (title.includes(site.shortName)) return title;
  const branded = `${title} | ${site.shortName}`;
  return branded.length <= 65 ? branded : title;
};

/** JSON-LD kao sadržaj <script>: „<" se piše kao \u003c da tekst iz baze ne zatvori tag. */
export const ldScript = (json: object) => ({
  type: "application/ld+json",
  children: JSON.stringify(json).replace(/</g, "\\u003c"),
});

export function pageHead(o: {
  title: string;
  description: string;
  path: string;
  type?: string;
  /** slika za deljenje; putanja na sajtu ili puna adresa */
  image?: string;
  /** opis slike za deljenje (alt); podrazumevano naslov stranice */
  imageAlt?: string;
  jsonLd?: object[];
  /** stranica se ne indeksira (linkovi sa nje se i dalje prate) */
  noindex?: boolean;
  /** canonical na drugu adresu (duplikat proizvoda); podrazumevano sama stranica */
  canonicalPath?: string;
}) {
  const title = withBrand(o.title);
  const description = fitDescription(o.description, 155);
  const url = absoluteUrl(o.canonicalPath ?? o.path);
  const image = absoluteUrl(o.image || DEFAULT_OG_IMAGE);
  return {
    meta: [
      { title },
      { name: "description", content: description },
      ...(o.noindex ? [{ name: "robots", content: "noindex, follow" }] : []),
      { property: "og:title", content: title },
      { property: "og:description", content: description },
      { property: "og:type", content: o.type ?? "website" },
      { property: "og:url", content: url },
      { property: "og:image", content: image },
      { property: "og:image:alt", content: o.imageAlt ?? title },
      ...(o.image
        ? []
        : [
            { property: "og:image:width", content: "1600" },
            { property: "og:image:height", content: "685" },
          ]),
      { property: "og:locale", content: "sr_RS" },
      { name: "twitter:card", content: "summary_large_image" },
      { name: "twitter:title", content: title },
      { name: "twitter:description", content: description },
      { name: "twitter:image", content: image },
      { name: "twitter:image:alt", content: o.imageAlt ?? title },
    ],
    links: [{ rel: "canonical", href: url }],
    scripts: (o.jsonLd ?? []).map(ldScript),
  };
}

// --- Entiteti sajta ----------------------------------------------------------

const address = {
  "@type": "PostalAddress",
  streetAddress: site.address.street,
  addressLocality: site.address.city,
  addressRegion: site.address.region,
  postalCode: site.address.postalCode,
  addressCountry: site.address.country,
};

const openingHours = [
  {
    "@type": "OpeningHoursSpecification",
    dayOfWeek: ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday"],
    opens: site.opens,
    closes: site.closes,
  },
  {
    "@type": "OpeningHoursSpecification",
    dayOfWeek: ["Saturday"],
    opens: "08:00",
    closes: "15:00",
  },
];

const logo = {
  "@type": "ImageObject",
  url: absoluteUrl("/icon-512.png"),
  width: 512,
  height: 512,
};

// Samo profili koji stvarno postoje (prazna polja u site.social se preskaču).
const sameAs = Object.values(site.social).filter(Boolean);

/**
 * Pravo na odustanak: 14 dana od preuzimanja, sadnice se vraćaju poštom/kurirom, troškove
 * vraćanja snosi kupac (tako piše na /povracaj). Iznos troška nije poznat, pa se ne navodi.
 */
export const returnPolicyLd = {
  "@type": "MerchantReturnPolicy",
  applicableCountry: "RS",
  returnPolicyCountry: "RS",
  returnPolicyCategory: "https://schema.org/MerchantReturnFiniteReturnWindow",
  merchantReturnDays: 14,
  returnMethod: "https://schema.org/ReturnByMail",
  returnFees: "https://schema.org/ReturnFeesCustomerResponsibility",
  merchantReturnLink: absoluteUrl("/povracaj"),
};

/**
 * Dostava: kurirska služba, cela Srbija. Rok „najčešće do 5 radnih dana" (sa
 * /informacije-o-dostavi) je ovde podeljen na pripremu (pošiljke idu dva puta nedeljno → 0–3
 * dana) i prevoz (1–2 dana). `shippingRate` = standardni paket (~700 RSD, sa
 * /informacije-o-dostavi); Google Merchant traži to polje.
 */
export const SHIPPING_RATE_RSD = 700;
export const shippingDetailsLd = {
  "@type": "OfferShippingDetails",
  shippingRate: { "@type": "MonetaryAmount", value: SHIPPING_RATE_RSD, currency: "RSD" },
  shippingDestination: { "@type": "DefinedRegion", addressCountry: "RS" },
  deliveryTime: {
    "@type": "ShippingDeliveryTime",
    businessDays: {
      "@type": "OpeningHoursSpecification",
      dayOfWeek: [
        "https://schema.org/Monday",
        "https://schema.org/Tuesday",
        "https://schema.org/Wednesday",
        "https://schema.org/Thursday",
        "https://schema.org/Friday",
      ],
    },
    cutoffTime: "12:00:00+01:00",
    handlingTime: { "@type": "QuantitativeValue", minValue: 0, maxValue: 3, unitCode: "DAY" },
    transitTime: { "@type": "QuantitativeValue", minValue: 1, maxValue: 2, unitCode: "DAY" },
  },
};

export const organizationLd = {
  "@context": "https://schema.org",
  "@type": "Organization",
  "@id": ORG_ID,
  name: site.name,
  alternateName: [site.shortName, "Zlatna Sadnica Velika Drenova"],
  url: `${SITE_URL}/`,
  logo,
  image: absoluteUrl(DEFAULT_OG_IMAGE),
  description: site.description,
  slogan: site.tagline,
  // Teme u kojima je rasadnik stručan (sve su kategorije koje stvarno prodaje) — AI asistentima
  // i Google-u govori za koja pitanja je sajt relevantan izvor.
  knowsAbout: [
    "Sadnice voća",
    "Kalemljenje voćaka",
    "Sadnice jabuke, kruške, šljive, trešnje i višnje",
    "Lozni kalemovi i sadnice vinove loze",
    "Bobičasto i jagodičasto voće",
    "Stubasto i mini voće",
    "Tropsko i egzotično voće",
    "Sadnice ruža",
    "Četinari i ukrasno drveće",
    "Začinsko i lekovito bilje",
    "Sadnja i nega voćnih sadnica",
  ],
  email: site.email,
  telephone: site.phoneIntl,
  address,
  contactPoint: [
    {
      "@type": "ContactPoint",
      contactType: "sales",
      telephone: site.phoneIntl,
      email: site.email,
      areaServed: "RS",
      availableLanguage: ["sr"],
      hoursAvailable: openingHours,
    },
    {
      "@type": "ContactPoint",
      contactType: "customer service",
      email: site.complaintsEmail,
      areaServed: "RS",
      availableLanguage: ["sr"],
    },
  ],
  ...(sameAs.length ? { sameAs } : {}),
  hasMerchantReturnPolicy: returnPolicyLd,
};

export const localBusinessLd = {
  "@context": "https://schema.org",
  "@type": "GardenStore",
  "@id": STORE_ID,
  name: site.name,
  url: `${SITE_URL}/`,
  image: absoluteUrl(DEFAULT_OG_IMAGE),
  logo,
  description: site.description,
  telephone: site.phoneIntl,
  email: site.email,
  address,
  ...(site.geo
    ? { geo: { "@type": "GeoCoordinates", latitude: site.geo.lat, longitude: site.geo.lng } }
    : {}),
  hasMap: site.mapEmbed.replace("&output=embed", ""),
  openingHoursSpecification: openingHours,
  areaServed: { "@type": "Country", name: "Srbija" },
  currenciesAccepted: "RSD",
  paymentAccepted: "Gotovina (pouzećem)",
  parentOrganization: { "@id": ORG_ID },
  ...(sameAs.length ? { sameAs } : {}),
};

export const websiteLd = {
  "@context": "https://schema.org",
  "@type": "WebSite",
  "@id": WEBSITE_ID,
  name: site.name,
  alternateName: site.shortName,
  url: `${SITE_URL}/`,
  inLanguage: SITE_LANG,
  publisher: { "@id": ORG_ID },
  // Sitelinks search box: pretraga stvarno postoji na /svi-artikli?q=…
  potentialAction: {
    "@type": "SearchAction",
    target: {
      "@type": "EntryPoint",
      urlTemplate: `${SITE_URL}/svi-artikli?q={search_term_string}`,
    },
    "query-input": "required name=search_term_string",
  },
};

export const breadcrumbLd = (items: { name: string; path: string }[]) => ({
  "@context": "https://schema.org",
  "@type": "BreadcrumbList",
  itemListElement: items.map((it, i) => ({
    "@type": "ListItem",
    position: i + 1,
    name: it.name,
    item: absoluteUrl(it.path),
  })),
});

/** Stranica kao deo sajta (WebPage, AboutPage, ContactPage, CollectionPage…). */
export const webPageLd = (
  type: string,
  o: { path: string; name: string; description?: string; extra?: Record<string, unknown> },
) => ({
  "@context": "https://schema.org",
  "@type": type,
  "@id": `${absoluteUrl(o.path)}#webpage`,
  url: absoluteUrl(o.path),
  name: o.name,
  ...(o.description ? { description: fitDescription(o.description, 300) } : {}),
  inLanguage: SITE_LANG,
  isPartOf: { "@id": WEBSITE_ID },
  about: { "@id": ORG_ID },
  ...o.extra,
});

export const articleLd = (a: {
  path: string;
  headline: string;
  description: string;
  published: string;
  updated: string;
  image?: string;
}) => ({
  "@context": "https://schema.org",
  "@type": "Article",
  "@id": `${absoluteUrl(a.path)}#article`,
  headline: a.headline,
  description: a.description,
  image: [absoluteUrl(a.image || DEFAULT_OG_IMAGE)],
  datePublished: a.published,
  dateModified: a.updated,
  inLanguage: SITE_LANG,
  // Autor je rasadnik (organizacija) — na sajtu nema potpisanih autora.
  author: { "@id": ORG_ID },
  publisher: { "@id": ORG_ID },
  mainEntityOfPage: absoluteUrl(a.path),
  isPartOf: { "@id": WEBSITE_ID },
});

// --- Katalog -----------------------------------------------------------------

export const plantPath = (p: { slug: string; category: { slug: string } }) =>
  `/sadnice/${p.category.slug}/${p.slug}`;

/** Naziv već kaže da je sadnica/kalem („Sadnice lavande", „Živići jagode")? */
const namesItself = (name: string) => /sadnic|sadnuc|[žz]ivi[ćc]|kalem|saksij/i.test(name);

/** Naziv bez emodžija (dva naziva u bazi počinju sa „🌸"); za title, alt i meta opis. */
const plainName = (name: string) =>
  collapse(name.replace(/[\u{1F000}-\u{1FAFF}\u{2600}-\u{27BF}]|\u{FE0F}/gu, ""));

/** Alt tekst slike proizvoda: samo ono što je na slici, bez ponavljanja naziva rasadnika. */
export const plantAlt = (p: Pick<Plant, "name">) =>
  namesItself(p.name) ? plainName(p.name) : `${plainName(p.name)} – sadnica`;

/** Naslov stranice proizvoda: naziv (sa latinskim imenom ako ga ima) + „sadnica". */
export function productTitle(p: Pick<Plant, "name">): string {
  const base = plantAlt(p);
  const full = `${base}${namesItself(p.name) ? " –" : ","} cena i dostava`;
  // Dugi nazivi (sa latinskim imenom): bez dodatka, da naslov ne bude predugačak.
  return full.length <= 58 ? full : base.length <= 62 ? base : plainName(p.name);
}

/** Prve rečenice opisa iz baze, bez redova koji su zapravo naslovi i bez emodžija. */
function descriptionSentences(description: string): string[] {
  return description
    .replace(/[\u{1F000}-\u{1FAFF}\u{2600}-\u{27BF}]|\u{FE0F}/gu, "")
    .split(/\n+/)
    .filter((block) => !/^\s*(##|•|-\s)/.test(block))
    .map(collapse)
    .filter((block) => /[.!?…]$/.test(block))
    .flatMap(sentences);
}

/** Meta opis proizvoda iz stvarnih podataka: naziv, cena, stanje, početak opisa, dostava. */
export function productDescription(p: Plant): string {
  const price = effectivePrice(p);
  const lead =
    price == null
      ? `${plantAlt(p)}, cena na upit.`
      : `${plantAlt(p)} po ceni od ${formatPrice(price)}${
          isOnSale(p) ? ` (akcija, redovno ${formatPrice(p.price as number)})` : ""
        }.`;
  const stock = p.stock_status === "out_of_stock" ? ["Trenutno nema na stanju."] : [];
  return composeDescription(
    lead,
    [...stock, ...descriptionSentences(p.description ?? "")],
    "Dostava u celoj Srbiji, plaćanje pouzećem.",
  );
}

const availability = (s: Plant["stock_status"]) =>
  s === "out_of_stock"
    ? "https://schema.org/OutOfStock"
    : s === "low_stock"
      ? "https://schema.org/LimitedAvailability"
      : "https://schema.org/InStock";

/**
 * Product + Offer. „Cena na upit" nema Offer (nema izmišljene cene 0). NAMERNO nema
 * `review`/`aggregateRating`: na sajtu nema stvarnih recenzija, a izmišljene ocene krše Google
 * smernice (ručna kazna). Upozorenje u Search Console za njih je „manje kritično" i bezopasno.
 */
export function productLd(p: Plant, path: string): Record<string, unknown> {
  const url = absoluteUrl(path);
  const product: Record<string, unknown> = {
    "@context": "https://schema.org",
    "@type": "Product",
    "@id": `${url}#product`,
    name: p.name,
    ...(p.description ? { description: clip(plainText(p.description), 5000) } : {}),
    category: p.category.name,
    image: plantGallery(p).map(absoluteUrl),
    url,
    sku: p.slug,
    brand: { "@type": "Brand", name: site.name },
  };
  const price = effectivePrice(p);
  if (price != null && !isOnRequest(p))
    product["offers"] = {
      "@type": "Offer",
      url,
      price,
      priceCurrency: "RSD",
      // Google preporučuje datum važenja cene; cena važi do kraja sledeće godine (obnavlja se
      // pri svakom buildu).
      priceValidUntil: `${new Date().getFullYear() + 1}-12-31`,
      // Od kada ponuda važi: datum kad je sadnica dodata u katalog.
      ...(p.created_at ? { validFrom: p.created_at.slice(0, 10) } : {}),
      // Na akciji: redovna (precrtana) cena, da je i šema ista kao ono što kupac vidi.
      ...(isOnSale(p)
        ? {
            priceSpecification: {
              "@type": "UnitPriceSpecification",
              priceType: "https://schema.org/StrikethroughPrice",
              price: p.price,
              priceCurrency: "RSD",
            },
          }
        : {}),
      availability: availability(p.stock_status),
      itemCondition: "https://schema.org/NewCondition",
      seller: { "@id": ORG_ID },
      shippingDetails: shippingDetailsLd,
      hasMerchantReturnPolicy: returnPolicyLd,
    };
  return product;
}

/** Naslov kategorije: „Sadnice jabuke – kupite online". */
export const categoryTitle = (c: Pick<Category, "name">) =>
  /^sadnice/i.test(c.name) ? `${c.name} – kupite online` : `${c.name} – sadnice, kupite online`;

/** Najniža cena među sadnicama (bez „cena na upit"); null ako nijedna nema cenu. */
export function lowestPrice(plants: Plant[]): number | null {
  const prices = plants.map(effectivePrice).filter((x): x is number => x != null);
  return prices.length ? Math.min(...prices) : null;
}

/** Meta opis kategorije: broj sadnica, najniža cena, dostava i pouzeće. */
export function categoryDescription(c: Pick<Category, "name">, plants: Plant[]): string {
  if (!plants.length)
    return `${c.name}: trenutno nema sadnica na sajtu. Pozovite ${site.phone}, možda ih imamo u rasadniku.`;
  const min = lowestPrice(plants);
  return composeDescription(
    `${c.name}: ${plantCountLabel(plants.length)} u ponudi${min != null ? `, cene od ${formatPrice(min)}` : ""}.`,
    ["Dostava kurirskom službom u celoj Srbiji, plaćanje pouzećem."],
    `Minimalna porudžbina ${formatPrice(MIN_ORDER_TOTAL)}.`,
  );
}

/** CollectionPage sa spiskom sadnica koje su vidljive na stranici. */
export const collectionLd = (o: {
  path: string;
  name: string;
  description: string;
  plants: Plant[];
}) =>
  webPageLd("CollectionPage", {
    path: o.path,
    name: o.name,
    description: o.description,
    extra: {
      mainEntity: {
        "@type": "ItemList",
        numberOfItems: o.plants.length,
        itemListElement: o.plants.map((p, i) => ({
          "@type": "ListItem",
          position: i + 1,
          name: p.name,
          url: absoluteUrl(plantPath(p)),
        })),
      },
    },
  });
