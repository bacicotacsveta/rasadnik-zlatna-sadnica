import { createFileRoute, Link, notFound } from "@tanstack/react-router";
import { ChevronDown, LayoutGrid, List } from "lucide-react";
import { useMemo, useState } from "react";
import {
  categoryImage,
  plantSrcSet,
  effectivePrice,
  fetchCategory,
  fetchPlants,
  useCategories,
  type Category,
} from "@/lib/catalog";
import {
  breadcrumbLd,
  categoryDescription,
  categoryTitle,
  collectionLd,
  pageHead,
} from "@/lib/seo";
import { adviceFor, categoryContent, categoryIntro } from "@/data/category-content";
import { savetiBySlug } from "@/data/saveti";
import { Breadcrumbs } from "@/components/site/Blocks";
import { ProductCard } from "@/components/site/ProductCard";
import { ShopLayout } from "@/components/site/ShopLayout";
import { CategoryIcon } from "@/components/site/CategoryIcon";
import { cn } from "@/lib/utils";

type Sort = "new" | "az" | "price";

export const Route = createFileRoute("/sadnice/$kategorija/")({
  loader: async ({ params }) => {
    const category = await fetchCategory(params.kategorija);
    if (!category) throw notFound();
    // Glavna kategorija prikazuje i sadnice svojih podkategorija.
    const plants = await fetchPlants({
      categorySlugs: [category.slug, ...category.children.map((x) => x.slug)],
      description: "excerpt",
    });
    return { category, plants };
  },
  head: ({ loaderData }) => {
    const c = loaderData?.category;
    const plants = loaderData?.plants ?? [];
    if (!c)
      return {
        meta: [
          { title: "Kategorija nije pronađena | Zlatna Sadnica" },
          { name: "robots", content: "noindex" },
        ],
      };
    const path = `/sadnice/${c.slug}`;
    const description = categoryDescription(c, plants);
    return pageHead({
      title: categoryTitle(c),
      description,
      path,
      image: categoryImage(c),
      imageAlt: c.name,
      // Prazna kategorija se ne indeksira dok se ne popuni (i nije u sitemap-u).
      noindex: plants.length === 0,
      jsonLd: [
        breadcrumbLd([
          { name: "Početna", path: "/" },
          { name: "Sadnice", path: "/sadnice" },
          ...(c.parent ? [{ name: c.parent.name, path: `/sadnice/${c.parent.slug}` }] : []),
          { name: c.name, path },
        ]),
        ...(plants.length ? [collectionLd({ path, name: c.name, description, plants })] : []),
      ],
    });
  },
  component: CategoryPage,
  notFoundComponent: () => (
    <div className="container-x py-20">
      <h1 className="display-2">Ova kategorija ne postoji.</h1>
      <Link to="/sadnice" className="mt-6 inline-block link-underline">
        Nazad na ponudu
      </Link>
    </div>
  ),
  errorComponent: () => (
    <div className="container-x py-20">
      <h1 className="display-2">Kategorija se nije učitala.</h1>
      <p className="mt-4 text-muted-foreground">Pokušajte ponovo za koji trenutak.</p>
    </div>
  ),
});

/** Srodne kategorije: za podkategoriju ostale iz iste grupe, za glavnu ostale glavne. */
function useRelatedCategories(c: Category): Category[] {
  const all = useCategories();
  const pool = c.parent ? (all.find((x) => x.slug === c.parent?.slug)?.children ?? []) : all;
  return pool.filter((x) => x.slug !== c.slug && x.plantCount > 0).slice(0, 12);
}

function CategoryPage() {
  const { category: c, plants } = Route.useLoaderData();
  const content = categoryContent[c.slug];
  const intro = categoryIntro(c, plants);
  const advice = adviceFor(c.slug, c.parent?.slug)
    .map((slug) => savetiBySlug[slug])
    .filter((s) => !!s);
  const related = useRelatedCategories(c);
  const [view, setView] = useState<"grid" | "list">("grid");
  const [sort, setSort] = useState<Sort>("new");

  const list = useMemo(() => {
    if (sort === "az") return [...plants].sort((a, b) => a.name.localeCompare(b.name, "sr"));
    if (sort === "price")
      return [...plants].sort(
        (a, b) => (effectivePrice(a) ?? Infinity) - (effectivePrice(b) ?? Infinity),
      );
    return plants;
  }, [plants, sort]);
  const gridCols = view === "grid" ? "grid-cols-2 md:grid-cols-3 xl:grid-cols-4" : "grid-cols-1";
  const minPrice = plants.reduce<number | null>((m, p) => {
    const v = effectivePrice(p);
    return v == null ? m : m == null ? v : Math.min(m, v);
  }, null);

  return (
    <ShopLayout ribbonBelow>
      <Breadcrumbs
        items={[
          { label: "Početna", to: "/" },
          { label: "Sadnice", to: "/sadnice" },
          ...(c.parent
            ? [
                {
                  label: c.parent.name,
                  to: "/sadnice/$kategorija" as const,
                  params: { kategorija: c.parent.slug },
                },
              ]
            : []),
          { label: c.name },
        ]}
      />
      <section className="mt-4 grid overflow-hidden rounded-[2rem] bg-indigo text-white lg:grid-cols-[1.3fr_1fr]">
        <div className="relative flex flex-col justify-between gap-8 p-6 sm:p-10">
          <div>
            <p className="inline-flex items-center gap-2 rounded-full bg-white/10 px-3 py-1 text-xs font-extrabold uppercase tracking-[0.16em] text-lime">
              <span className="h-1.5 w-1.5 rounded-full bg-lime" aria-hidden="true" />
              {c.parent ? c.parent.name : "Kategorija"}
            </p>
            <h1 className="display-1 mt-4 text-white">{c.name}</h1>
            {c.description && <p className="mt-4 max-w-xl text-white/75">{c.description}</p>}
          </div>
          <dl className="grid max-w-md grid-cols-3 gap-2 text-center sm:gap-3">
            <div className="rounded-2xl bg-white/10 px-1.5 py-3 sm:p-3">
              <dt className="text-[0.65rem] uppercase tracking-wider text-white/60 sm:tracking-widest">Sorti</dt>
              <dd className="font-serif text-3xl font-extrabold text-lime">{plants.length}</dd>
            </div>
            <div className="rounded-2xl bg-white/10 px-1.5 py-3 sm:p-3">
              <dt className="text-[0.65rem] uppercase tracking-wider text-white/60 sm:tracking-widest">Od</dt>
              <dd className="whitespace-nowrap font-serif text-[clamp(0.85rem,4vw,1.25rem)] font-extrabold leading-9 sm:text-xl">
                {minPrice ? `${minPrice} RSD` : "—"}
              </dd>
            </div>
            <div className="rounded-2xl bg-white/10 px-1.5 py-3 sm:p-3">
              <dt className="text-[0.65rem] uppercase tracking-wider text-white/60 sm:tracking-widest">Plaćanje</dt>
              <dd className="whitespace-nowrap font-serif text-[clamp(0.85rem,4vw,1.25rem)] font-extrabold leading-9 sm:text-xl">pouzećem</dd>
            </div>
          </dl>
        </div>
        <div className="relative min-h-56 lg:min-h-full">
          <img
            src={categoryImage(c)}
            srcSet={plantSrcSet(categoryImage(c))}
            sizes="(min-width: 1024px) 520px, 100vw"
            alt={`${c.name} — rasadnik Zlatna Sadnica`}
            width={1024}
            height={1024}
            fetchPriority="high"
            className="absolute inset-0 h-full w-full object-cover lg:rounded-l-[2rem]"
          />
          <span className="absolute bottom-4 left-4 grid h-16 w-16 place-items-center overflow-hidden rounded-2xl bg-white shadow-lg">
            <CategoryIcon slug={c.slug} className="h-full w-full rounded-none! ring-0! text-spruce" strokeWidth={1.5} />
          </span>
        </div>
      </section>

      {c.children.length > 0 && (
        <div className="mt-8">
          <h2 className="text-sm font-extrabold uppercase tracking-[0.16em] text-muted-foreground">
            Izaberite vrstu
          </h2>
          <ul className="mt-3 grid grid-cols-2 gap-3 sm:grid-cols-3 lg:grid-cols-5" aria-label="Podkategorije">
            {c.children.map((sub, i) => (
              <li key={sub.id}>
                <Link
                  to="/sadnice/$kategorija"
                  params={{ kategorija: sub.slug }}
                  className="group flex h-full items-center justify-between gap-2 rounded-2xl border border-border bg-card p-4 transition-all hover:-translate-y-0.5 hover:border-lime hover:shadow-md"
                >
                  <span className="flex min-w-0 items-center gap-3">
                    <CategoryIcon slug={sub.slug} className="h-10 w-10 shrink-0" aria-hidden="true" />
                    <span className="min-w-0">
                      <span className="block text-xs font-bold text-muted-foreground">
                        {String(i + 1).padStart(2, "0")}
                      </span>
                      <span className="block font-serif text-lg font-bold leading-tight">
                        {sub.name.replace(/^Sadnic[ae] /, "")}
                      </span>
                    </span>
                  </span>
                  <span className="grid h-9 min-w-9 place-items-center rounded-full bg-lime/15 px-2 text-sm font-bold text-olive group-hover:bg-lime group-hover:text-bark">
                    {sub.plantCount}
                  </span>
                </Link>
              </li>
            ))}
          </ul>
        </div>
      )}

      <section className="py-6" aria-labelledby="spisak-sadnica">
        <h2 id="spisak-sadnica" className="sr-only">
          {c.name}: spisak sadnica sa cenama
        </h2>
        {plants.length > 0 && (
          <div className="flex flex-wrap items-center justify-between gap-3">
            <p className="text-sm text-muted-foreground">
              Prikazano: <strong className="text-foreground">{plants.length}</strong>
            </p>
            <div className="flex items-center gap-2">
              <label htmlFor="sort" className="sr-only">
                Sortiranje
              </label>
              <div className="relative">
                <select
                  id="sort"
                  value={sort}
                  onChange={(e) => setSort(e.target.value as Sort)}
                  className="min-h-11 cursor-pointer appearance-none rounded-full border border-border bg-card py-2 pl-4 pr-10 text-sm font-semibold hover:border-amber focus:border-spruce focus:outline-none"
                >
                  <option value="new">Najnovije</option>
                  <option value="az">Abecedno</option>
                  <option value="price">Cena: od najniže</option>
                </select>
                <ChevronDown
                  className="pointer-events-none absolute right-3.5 top-1/2 h-4 w-4 -translate-y-1/2 text-muted-foreground"
                  aria-hidden="true"
                />
              </div>
              <div
                className="flex rounded-full border border-border bg-card p-1"
                role="group"
                aria-label="Prikaz"
              >
                <button
                  type="button"
                  onClick={() => setView("grid")}
                  aria-pressed={view === "grid"}
                  className={cn(
                    "grid h-9 w-9 place-items-center rounded-full",
                    view === "grid" && "bg-spruce text-spruce-foreground",
                  )}
                  aria-label="Prikaz mreže"
                >
                  <LayoutGrid className="h-4 w-4" />
                </button>
                <button
                  type="button"
                  onClick={() => setView("list")}
                  aria-pressed={view === "list"}
                  className={cn(
                    "grid h-9 w-9 place-items-center rounded-full",
                    view === "list" && "bg-spruce text-spruce-foreground",
                  )}
                  aria-label="Prikaz liste"
                >
                  <List className="h-4 w-4" />
                </button>
              </div>
            </div>
          </div>
        )}

        {!list.length ? (
          <p className="rounded-2xl border border-dashed border-border p-10 text-center text-muted-foreground">
            U ovoj kategoriji trenutno nema sadnica na sajtu. Pozovite nas — možda ih imamo u
            rasadniku.
          </p>
        ) : (
          <div className={cn("mt-6 grid gap-3 sm:gap-5", gridCols)}>
            {list.map((p) => (
              <ProductCard key={p.id} p={p} view={view} />
            ))}
          </div>
        )}
      </section>

      {intro.length > 0 && (
        <section
          className="mt-10 grid gap-10 rounded-[2rem] bg-paper p-6 sm:p-10 lg:grid-cols-[1fr_1.1fr]"
          aria-labelledby="o-kategoriji"
        >
          <div>
            <p className="text-xs font-extrabold uppercase tracking-[0.16em] text-olive">
              Vodič kroz kategoriju
            </p>
            <h2 id="o-kategoriji" className="display-3 mt-2">
              {c.name}: ponuda, cene i dostava
            </h2>
            <div className="mt-5 space-y-4 text-muted-foreground">
              {content?.lead && <p className="text-lg text-foreground">{content.lead}</p>}
              {intro.map((p) => (
                <p key={p}>{p}</p>
              ))}
            </div>
            {advice.length > 0 && (
              <div className="mt-8 rounded-2xl bg-spruce p-5 text-spruce-foreground">
                <h2 className="font-serif text-xl font-bold">Saveti za sadnju</h2>
                <ul className="mt-3 space-y-2">
                  {advice.map((s) => (
                    <li key={s.slug}>
                      <Link
                        to="/saveti/$slug"
                        params={{ slug: s.slug }}
                        className="inline-flex items-start gap-2 hover:text-lime"
                      >
                        <span aria-hidden="true" className="text-lime">→</span>
                        {s.title}
                      </Link>
                    </li>
                  ))}
                </ul>
              </div>
            )}
          </div>

          <div className="space-y-8">
            {content?.tips && (
              <div>
                <h2 className="font-serif text-2xl font-bold">Šta treba znati pre sadnje</h2>
                <ol className="mt-4 grid gap-3 sm:grid-cols-2">
                  {content.tips.map((t, i) => (
                    <li key={t} className="rounded-2xl border border-border bg-card p-4">
                      <span className="font-serif text-2xl font-extrabold text-lime">
                        {String(i + 1).padStart(2, "0")}
                      </span>
                      <p className="mt-1 text-sm text-muted-foreground">{t}</p>
                    </li>
                  ))}
                </ol>
              </div>
            )}
            {content?.faq && (
              <div>
                <h2 className="font-serif text-2xl font-bold">Česta pitanja</h2>
                <div className="mt-4 space-y-2">
                  {content.faq.map((f) => (
                    <details
                      key={f.q}
                      className="group rounded-2xl border border-border bg-card p-4 open:border-lime"
                    >
                      <summary className="flex cursor-pointer list-none items-center justify-between gap-3 font-semibold">
                        {f.q}
                        <span className="grid h-7 w-7 shrink-0 place-items-center rounded-full bg-lime/15 text-olive transition-transform group-open:rotate-45">
                          +
                        </span>
                      </summary>
                      <p className="mt-3 text-muted-foreground">{f.a}</p>
                    </details>
                  ))}
                </div>
              </div>
            )}
          </div>
        </section>
      )}

      {related.length > 0 && (
        <nav aria-labelledby="srodne-kategorije" className="border-t border-border py-8">
          <h2 id="srodne-kategorije" className="eyebrow text-muted-foreground">
            {c.parent ? `Ostalo u grupi: ${c.parent.name}` : "Ostale kategorije"}
          </h2>
          <ul className="mt-4 flex flex-wrap gap-2">
            {related.map((x) => (
              <li key={x.slug}>
                <Link
                  to="/sadnice/$kategorija"
                  params={{ kategorija: x.slug }}
                  className="inline-flex min-h-11 items-center gap-2 rounded-full border border-border bg-card pl-2.5 pr-4 text-sm font-semibold hover:border-amber"
                >
                  <span className="grid h-7 w-7 shrink-0 place-items-center rounded-full bg-muted">
                    <CategoryIcon slug={x.slug} className="h-4 w-4" aria-hidden="true" />
                  </span>
                  {x.name}
                  <span className="font-normal text-muted-foreground">({x.plantCount})</span>
                </Link>
              </li>
            ))}
          </ul>
        </nav>
      )}
    </ShopLayout>
  );
}
