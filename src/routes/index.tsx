import { createFileRoute, Link } from "@tanstack/react-router";
import { ArrowRight, ArrowUpRight, Phone, ShieldCheck, Sprout, Truck } from "lucide-react";
import { useEffect, useState } from "react";
import {
  categoryImage,
  discountPercent,
  fetchPlants,
  formatPrice,
  isOnSale,
  plantImage,
  plantSrcSet,
  plantThumb,
  priceLabel,
  shuffle,
  useCategories,
  type Plant,
} from "@/lib/catalog";
import { faq } from "@/data/faq";
import { site } from "@/config/site";
import { seasonLabel } from "@/config/season";
import { pageHead, plantAlt } from "@/lib/seo";
import { btn } from "@/components/site/buttons";
import { Accordion } from "@/components/site/Blocks";
import { ProductCard } from "@/components/site/ProductCard";
import { CategorySidebar } from "@/components/site/CategorySidebar";
import { cn } from "@/lib/utils";

export const Route = createFileRoute("/")({
  // Svi aktivni proizvodi jednim upitom (bez opisa); iz njih se biraju akcije, novo i slike kategorija.
  // `season` se računa ovde (na serveru), pa server i browser prikazuju isti tekst.
  loader: async (): Promise<{
    all: Plant[];
    plantImages: Record<string, string>;
    season: string;
  }> => {
    const season = seasonLabel();
    try {
      const all = await fetchPlants();
      const plantImages: Record<string, string> = {};
      for (const p of all) {
        if (p.image_url && !plantImages[p.category.slug]) plantImages[p.category.slug] = p.image_url;
      }
      return { all, plantImages, season };
    } catch (error) {
      console.error(error);
      return { all: [], plantImages: {}, season };
    }
  },
  head: () =>
    pageHead({
      title: `Sadnice voća, loze i ruža — Velika Drenova | ${site.shortName}`,
      description: `${site.name} iz Velike Drenove: kalemljene sadnice voća, vinove loze, ruža i ukrasnog bilja. Dostava u celoj Srbiji, plaćanje pouzećem.`,
      path: "/",
    }),
  component: Home,
});

/* ------------------------------------------------------------------ */
/* Hero: veliki tipografski naslov + kolaž sadnica                     */
/* ------------------------------------------------------------------ */
function Hero() {
  const { all, season } = Route.useLoaderData();
  const categories = useCategories();
  const withImg = all.filter((p) => p.image_url);
  // Ručno birane „lepe" fotografije za kolaž (bez natpisa na slici); ako ih nema, prve sa slikom.
  const pick = (slugs: string[], skip: Set<string>) =>
    slugs.map((s) => withImg.find((p) => p.slug === s)).find((p) => p && !skip.has(p.slug)) ??
    withImg.find((p) => !skip.has(p.slug));
  const used = new Set<string>();
  const take = (slugs: string[]) => {
    const p = pick(slugs, used);
    if (p) used.add(p.slug);
    return p;
  };
  const a = take(["sadnice-japanske-tresnje", "magnolijasusani", "sadnice-crvenolisne-sljive"]);
  const b = take(["hortenzija", "sadnice-lavande"]);
  const c = take(["sadnice-ruze-stablasice-narandzasta", "ruza-stablasica-kajzer"]);
  // Leteće kartice artikala: jedna na akciji + dve iz različitih grupa.
  const floats = [
    all.find(isOnSale) ?? take(["sadnice-loptasta-vrba-flamingo-vrba"]),
    take(["borovnica-bluecrop", "borovnica-duke", "sadnice-tresnje-burlat"]),
    take(["sadnice-jabuke-zlatni-delises", "sadnica-tresnje-regina", "sadnice-lavande"]),
  ].filter((p, i, arr): p is NonNullable<typeof p> => !!p && arr.findIndex((x) => x?.slug === p.slug) === i);

  return (
    <section className="container-x relative grid items-start gap-6 pt-6 sm:pt-10 xl:grid-cols-[minmax(0,1fr)_17rem]">
      <div className="relative overflow-hidden rounded-[2.5rem] bg-spruce text-spruce-foreground">
        {/* Dekor: zlatni krug i list */}
        <div
          aria-hidden="true"
          className="absolute -right-24 -top-24 h-[28rem] w-[28rem] rounded-full bg-olive/50 blur-0"
        />
        <div
          aria-hidden="true"
          className="absolute -bottom-40 left-1/3 h-[22rem] w-[22rem] rounded-full bg-lime/25 blur-3xl"
        />
        <div className="relative grid gap-10 p-6 pb-8 sm:p-10 lg:grid-cols-[1.15fr_1fr] lg:gap-6 lg:p-14">
          <div className="flex flex-col justify-center">
            <p className="inline-flex w-fit items-center gap-2 rounded-full bg-spruce-foreground/10 px-3.5 py-1.5 text-xs font-bold uppercase tracking-[0.16em] text-lime ring-1 ring-spruce-foreground/15">
              <Sprout className="h-3.5 w-3.5" /> {season}
            </p>
            <h1 className="display-1 mt-5 text-balance">
              Sadnice koje rastu u{" "}
              <span className="relative whitespace-nowrap text-lime">
                zlato
                <svg
                  aria-hidden="true"
                  viewBox="0 0 200 20"
                  className="absolute -bottom-2 left-0 h-3 w-full text-lime/70"
                  preserveAspectRatio="none"
                >
                  <path d="M2 14C50 4 150 2 198 12" stroke="currentColor" strokeWidth="5" fill="none" strokeLinecap="round" />
                </svg>
              </span>
              .
            </h1>
            <p className="mt-6 max-w-xl text-lg text-spruce-foreground/85">
              Kalemljene sadnice voća, vinove loze, ruža i ukrasnog bilja iz Velike Drenove — sela
              sa vekovnom tradicijom kalemarstva. Sadnice koje rastu zdravo i rađaju plod vredan kao
              zlato. Poručite online, platite kad sadnice stignu.
            </p>
            <div className="mt-8 flex flex-wrap gap-3">
              <Link to="/svi-artikli" className={btn({ variant: "amber", size: "lg" })}>
                Pogledaj ponudu <ArrowRight className="h-5 w-5" />
              </Link>
              <Link to="/sadnice" className={btn({ variant: "ghostLight", size: "lg" })}>
                Sve kategorije
              </Link>
            </div>
            <dl className="mt-10 grid max-w-lg grid-cols-3 gap-4 border-t border-spruce-foreground/15 pt-6">
              {[
                [all.length ? `${all.length}` : "200+", "sadnica u ponudi"],
                [categories.length ? `${categories.length}` : "10", "vrsta i kategorija"],
                ["0 din", "avansa — pouzeće"],
              ].map(([v, l]) => (
                <div key={l}>
                  <dt className="sr-only">{l}</dt>
                  <dd className="font-serif text-3xl font-bold tracking-tight sm:text-4xl">{v}</dd>
                  <dd className="mt-1 text-xs text-spruce-foreground/70">{l}</dd>
                </div>
              ))}
            </dl>
          </div>

          {/* Kolaž */}
          <div className="relative hidden min-h-[30rem] sm:block">
            {a && (
              <img
                src={plantImage(a)}
                srcSet={plantSrcSet(plantImage(a))}
                sizes="(min-width: 1024px) 380px, 60vw"
                alt={plantAlt(a)}
                width={900}
                height={900}
                fetchPriority="high"
                className="absolute right-0 top-0 h-[68%] w-[62%] rounded-[2rem] object-cover shadow-lift"
              />
            )}
            {b && (
              <img
                src={plantThumb(plantImage(b))}
                alt={plantAlt(b)}
                width={900}
                height={900}
                loading="lazy"
                className="absolute bottom-0 left-0 h-[58%] w-[52%] rounded-t-full rounded-b-[2rem] object-cover shadow-lift"
              />
            )}
            {c && (
              <img
                src={plantThumb(plantImage(c))}
                alt={plantAlt(c)}
                width={900}
                height={900}
                loading="lazy"
                className="absolute bottom-[6%] right-[4%] h-[34%] w-[34%] rounded-full border-4 border-spruce object-cover shadow-lift"
              />
            )}
            {floats.map((p, i) => (
              <Link
                key={p.slug}
                to="/sadnice/$kategorija/$sadnica"
                params={{ kategorija: p.category.slug, sadnica: p.slug }}
                style={{ animationDelay: `${i * -2}s` }}
                className={cn(
                  "hero-float absolute z-10 flex max-w-[15rem] items-center gap-3 rounded-2xl bg-background/95 p-2.5 pr-4 text-foreground shadow-lift backdrop-blur transition-transform hover:scale-105",
                  i === 0 && "left-[2%] top-[8%]",
                  i === 1 && "-left-[6%] top-[52%] hidden lg:flex",
                  i === 2 && "right-[-2%] bottom-[-3%]",
                )}
              >
                <img
                  src={plantThumb(plantImage(p))}
                  alt={plantAlt(p)}
                  width={56}
                  height={56}
                  className="h-14 w-14 shrink-0 rounded-xl object-cover"
                />
                <span className="min-w-0">
                  <span className="block truncate text-sm font-bold">{p.name}</span>
                  <span
                    className={cn(
                      "mt-0.5 flex items-center gap-1.5 font-serif text-lg font-bold",
                      isOnSale(p) && "text-plum",
                    )}
                  >
                    {priceLabel(p)}
                    {isOnSale(p) && (
                      <span className="rounded-full bg-plum px-1.5 py-0.5 font-sans text-[0.6rem] font-extrabold text-plum-foreground">
                        AKCIJA
                      </span>
                    )}
                  </span>
                </span>
              </Link>
            ))}
          </div>
        </div>
      </div>
      <aside className="hidden xl:block">
        <div className="no-scrollbar sticky top-24 max-h-[calc(100vh-7rem)] overflow-y-auto rounded-2xl">
          <CategorySidebar />
        </div>
      </aside>
    </section>
  );
}

/* ------------------------------------------------------------------ */
/* Traka kategorija (krugovi, horizontalni skrol)                      */
/* ------------------------------------------------------------------ */
function CategoryRail() {
  const categories = useCategories();
  const { plantImages } = Route.useLoaderData();
  const imageFor = (c: (typeof categories)[number]) =>
    c.image_url ?? [c, ...c.children].map((x) => plantImages[x.slug]).find(Boolean) ?? categoryImage(c);
  if (!categories.length) return null;
  return (
    <section aria-label="Kategorije" className="container-x mt-10">
      <ul className="no-scrollbar -mx-2 flex snap-x gap-2 overflow-x-auto px-2 pb-2 sm:gap-4">
        {categories.map((c) => (
          <li key={c.id} className="snap-start">
            <Link
              to="/sadnice/$kategorija"
              params={{ kategorija: c.slug }}
              className="group flex w-24 flex-col items-center gap-2.5 text-center sm:w-28"
            >
              <span className="relative block h-24 w-24 overflow-hidden rounded-full bg-paper ring-2 ring-transparent ring-offset-2 ring-offset-background transition-all group-hover:ring-lime sm:h-28 sm:w-28">
                <img
                  src={imageFor(c)}
                  alt={c.name}
                  width={160}
                  height={160}
                  loading="lazy"
                  className="h-full w-full object-cover transition-transform duration-500 group-hover:scale-110"
                />
              </span>
              <span className="text-[0.8rem] font-semibold leading-tight">{c.name}</span>
            </Link>
          </li>
        ))}
      </ul>
    </section>
  );
}

function SectionHead({
  eyebrow,
  title,
  to,
  linkLabel,
  tone = "dark",
}: {
  eyebrow: string;
  title: string;
  to: "/akcija" | "/svi-artikli" | "/sadnice";
  linkLabel: string;
  tone?: "dark" | "light";
}) {
  return (
    <div className="mb-7 flex flex-wrap items-end justify-between gap-4">
      <div>
        <p className={cn("eyebrow", tone === "light" ? "text-lime" : "text-olive")}>{eyebrow}</p>
        <h2 className="display-2 mt-2 max-w-2xl">{title}</h2>
      </div>
      <Link
        to={to}
        className={cn(
          "inline-flex min-h-11 items-center gap-2 rounded-full border px-5 text-sm font-bold transition-colors",
          tone === "light"
            ? "border-plum-foreground/30 hover:bg-plum-foreground hover:text-plum"
            : "border-foreground/20 hover:bg-foreground hover:text-background",
        )}
      >
        {linkLabel} <ArrowRight className="h-4 w-4" />
      </Link>
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* Bento kategorije                                                    */
/* ------------------------------------------------------------------ */
function CategoryBento() {
  const categories = useCategories();
  const { plantImages } = Route.useLoaderData();
  const imageFor = (c: (typeof categories)[number]) =>
    c.image_url ?? [c, ...c.children].map((x) => plantImages[x.slug]).find(Boolean) ?? categoryImage(c);
  const top = categories.slice(0, 6);
  if (!top.length) return null;
  const spans = [
    "sm:col-span-2 sm:row-span-2",
    "",
    "",
    "sm:row-span-2",
    "",
    "",
  ];
  return (
    <section className="container-x section-y">
      <SectionHead eyebrow="Šta raste kod nas" title="Izaberite po vrsti" to="/sadnice" linkLabel="Sve kategorije" />
      <ul className="grid auto-rows-[11rem] grid-cols-2 gap-3 sm:auto-rows-[13rem] sm:grid-cols-4 sm:gap-4">
        {top.map((c, i) => (
          <li key={c.id} className={cn("min-h-0", spans[i])}>
            <Link
              to="/sadnice/$kategorija"
              params={{ kategorija: c.slug }}
              className="group relative block h-full overflow-hidden rounded-[2rem] bg-paper text-spruce-foreground"
            >
              <img
                src={imageFor(c)}
                alt={c.name}
                width={900}
                height={900}
                loading="lazy"
                className="absolute inset-0 h-full w-full object-cover transition-transform duration-700 group-hover:scale-105"
              />
              <div className="absolute inset-0 bg-linear-to-t from-foreground/85 via-foreground/20 to-transparent" />
              <span className="absolute right-3 top-3 grid h-10 w-10 place-items-center rounded-full bg-background/90 text-foreground transition-transform duration-300 group-hover:rotate-45">
                <ArrowUpRight className="h-4 w-4" />
              </span>
              <span className="absolute inset-x-0 bottom-0 p-4 sm:p-5">
                <span className={cn("block font-serif font-bold leading-tight tracking-tight", i === 0 ? "text-3xl sm:text-4xl" : "text-xl")}>
                  {c.name}
                </span>
                <span className="mt-1 block text-xs font-semibold text-spruce-foreground/75">
                  {c.plantCount} {c.plantCount === 1 ? "sadnica" : "sadnica"} u ponudi
                </span>
              </span>
            </Link>
          </li>
        ))}
      </ul>
    </section>
  );
}

/* ------------------------------------------------------------------ */
/* Priča: Velika Drenova                                               */
/* ------------------------------------------------------------------ */
function Story() {
  const steps = [
    { n: "01", t: "Kalemimo", d: "Na proverenim podlogama, od sorti koje znamo da rađaju u našoj klimi." },
    { n: "02", t: "Pakujemo", d: "Koren zaštićen vlažnim supstratom, svaka sadnica obeležena imenom sorte." },
    { n: "03", t: "Šaljemo", d: "Kurirskom službom na vašu adresu — plaćate tek kad preuzmete paket." },
  ];
  return (
    <section className="bg-bark text-bark-foreground">
      <div className="container-x section-y grid gap-12 lg:grid-cols-[1fr_1.2fr] lg:gap-20">
        <div>
          <p className="eyebrow text-lime">Velika Drenova · Trstenik</p>
          <h2 className="display-2 mt-3">Selo kalemara, rasadnik sa imenom koje obavezuje.</h2>
          <p className="mt-6 max-w-lg text-bark-foreground/75">
            U Velikoj Drenovi se voćke kaleme generacijama. Zlatna Sadnica nastavlja tu tradiciju:
            sadnice koje ne izgledaju samo lepo u saksiji, već se prime, rastu i rađaju godinama.
          </p>
          <Link to="/o-nama" className={cn(btn({ variant: "amber" }), "mt-8")}>
            Upoznajte rasadnik <ArrowRight className="h-4 w-4" />
          </Link>
        </div>
        <ol className="grid gap-4">
          {steps.map((s) => (
            <li
              key={s.n}
              className="flex gap-5 rounded-[2rem] border border-bark-foreground/12 bg-bark-foreground/[0.04] p-6 sm:p-7"
            >
              <span className="font-serif text-4xl font-extrabold tracking-tight text-lime">{s.n}</span>
              <span>
                <span className="block font-serif text-2xl font-semibold">{s.t}</span>
                <span className="mt-1.5 block text-bark-foreground/70">{s.d}</span>
              </span>
            </li>
          ))}
        </ol>
      </div>
    </section>
  );
}

function Home() {
  const { all } = Route.useLoaderData();
  const prices = all.map((p) => p.sale_price ?? p.price).filter((x): x is number => x != null && x > 0);
  const minPrice = prices.length ? Math.min(...prices) : null;
  const sale = [...all.filter(isOnSale)].sort((a, b) => discountPercent(b) - discountPercent(a));
  // Izdvojeno iz cele ponude: nasumično, ali tek u browseru (da se server i browser slažu).
  const [picked, setPicked] = useState<Plant[]>(all.slice(0, 8));
  useEffect(() => setPicked(shuffle(all).slice(0, 8)), [all]);
  const grid = "grid grid-cols-2 gap-3 sm:gap-5 md:grid-cols-3 xl:grid-cols-4";

  return (
    <>
      <Hero />
      <CategoryRail />

      <ul className="container-x mt-8 grid grid-cols-2 gap-3 lg:grid-cols-4">
        {[
          { icon: Truck, t: "Dostava širom Srbije", d: "Do 5 radnih dana" },
          { icon: ShieldCheck, t: "Plaćanje pouzećem", d: "Bez avansa" },
          { icon: Sprout, t: "Kalemljeno kod nas", d: "Velika Drenova" },
          { icon: Phone, t: "Savet pre kupovine", d: site.phone },
        ].map(({ icon: Icon, t, d }) => (
          <li key={t} className="flex items-center gap-3 rounded-3xl bg-paper p-3.5 sm:p-4">
            <span className="grid h-11 w-11 shrink-0 place-items-center rounded-2xl bg-background text-spruce">
              <Icon className="h-5 w-5" />
            </span>
            <span className="min-w-0">
              <span className="block text-sm font-bold leading-tight">{t}</span>
              <span className="block truncate text-xs text-muted-foreground">{d}</span>
            </span>
          </li>
        ))}
      </ul>

      {picked.length > 0 && (
        <section className="container-x section-y">
          <SectionHead
            eyebrow="Izdvojeno iz ponude"
            title="Sorte koje se ove sezone najviše traže"
            to="/svi-artikli"
            linkLabel="Cela prodavnica"
          />
          <div className={grid}>
            {picked.map((p, i) => (
              <ProductCard key={p.id} p={p} eager={i < 4} />
            ))}
          </div>
        </section>
      )}

      {sale.length > 0 && (
        <section className="container-x">
          <div className="rounded-[2.5rem] bg-plum p-5 text-plum-foreground sm:p-10 lg:p-14">
            <SectionHead
              eyebrow={`Akcija · do −${discountPercent(sale[0]!)}%`}
              title="Akcija — dok traju zalihe"
              to="/akcija"
              linkLabel="Sve akcije"
              tone="light"
            />
            <div className={cn(grid, "text-foreground")}>
              {sale.slice(0, 4).map((p) => (
                <ProductCard key={p.id} p={p} />
              ))}
            </div>
          </div>
        </section>
      )}

      <CategoryBento />
      <Story />

      <section className="container-x section-y grid gap-10 lg:grid-cols-[1fr_1.5fr]">
        <div>
          <p className="eyebrow text-olive">Česta pitanja</p>
          <h2 className="display-2 mt-2">Pre nego što naručite</h2>
          <p className="mt-4 max-w-sm text-muted-foreground">
            Ne vidite odgovor? Pozovite — rado ćemo pomoći oko izbora sorte, sadnje i dostave.
          </p>
          <a href={site.phoneHref} className={cn(btn({ variant: "spruce" }), "mt-6")}>
            <Phone className="h-4 w-4" /> {site.phone}
          </a>
          {minPrice != null && (
            <p className="mt-6 text-sm text-muted-foreground">
              Cene od <strong className="text-foreground">{formatPrice(minPrice)}</strong> po
              sadnici.
            </p>
          )}
        </div>
        <Accordion items={faq} />
      </section>
    </>
  );
}
