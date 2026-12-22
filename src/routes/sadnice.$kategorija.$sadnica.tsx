import { createFileRoute, Link, notFound } from "@tanstack/react-router";
import { Phone, Sprout, Truck, Wallet } from "lucide-react";
import { useEffect } from "react";
import {
  effectivePrice,
  fetchCanonicalPlant,
  fetchCategory,
  fetchPlant,
  fetchPlants,
  formatPrice,
  isOnRequest,
  plantImage,
} from "@/lib/catalog";
import { site } from "@/config/site";
import { MIN_ORDER_TOTAL } from "@/config/shop";
import {
  breadcrumbLd,
  pageHead,
  plantAlt,
  plantPath,
  productDescription,
  productLd,
  productTitle,
} from "@/lib/seo";
import { trackCommerce } from "@/lib/analytics";
import { adviceFor } from "@/data/category-content";
import { savetiBySlug } from "@/data/saveti";
import { Breadcrumbs, CtaBanner } from "@/components/site/Blocks";
import { AddToCart } from "@/components/site/AddToCart";
import { PriceTag, ProductCard, SaleBadge, StockBadge } from "@/components/site/ProductCard";
import { ProductGallery } from "@/components/site/ProductGallery";
import { btn } from "@/components/site/buttons";
import { parseRichText, splitBold } from "@/lib/rich-text";
import { cn } from "@/lib/utils";

export const Route = createFileRoute("/sadnice/$kategorija/$sadnica")({
  loader: async ({ params }) => {
    const [plant, inCategory, category] = await Promise.all([
      fetchPlant(params.kategorija, params.sadnica),
      fetchPlants({ categorySlug: params.kategorija, limit: 4 }),
      fetchCategory(params.kategorija).catch(() => null),
    ]);
    if (!plant) throw notFound();
    // Ista sadnica upisana u više kategorija: canonical ide na najstariju adresu.
    const canonical = await fetchCanonicalPlant(plant).catch(() => null);
    return {
      plant,
      parent: category?.parent ?? null,
      canonicalPath: canonical ? plantPath(canonical) : null,
      related: inCategory.filter((x) => x.id !== plant.id).slice(0, 3),
    };
  },
  head: ({ loaderData }) => {
    const p = loaderData?.plant;
    if (!p || !loaderData)
      return {
        meta: [
          { title: "Sadnica nije pronađena | Zlatna Sadnica" },
          { name: "robots", content: "noindex" },
        ],
      };
    const path = plantPath(p);
    const price = effectivePrice(p);
    const head = pageHead({
      title: productTitle(p),
      description: productDescription(p),
      path,
      ...(loaderData.canonicalPath ? { canonicalPath: loaderData.canonicalPath } : {}),
      type: "product",
      image: plantImage(p),
      imageAlt: plantAlt(p),
      jsonLd: [
        productLd(p, path),
        breadcrumbLd([
          { name: "Početna", path: "/" },
          { name: "Sadnice", path: "/sadnice" },
          ...(loaderData.parent
            ? [{ name: loaderData.parent.name, path: `/sadnice/${loaderData.parent.slug}` }]
            : []),
          { name: p.category.name, path: `/sadnice/${p.category.slug}` },
          { name: p.name, path },
        ]),
      ],
    });
    return price == null
      ? head
      : {
          ...head,
          meta: [
            ...head.meta,
            { property: "product:price:amount", content: String(price) },
            { property: "product:price:currency", content: "RSD" },
          ],
        };
  },
  component: ProductPage,
  notFoundComponent: () => (
    <div className="container-x py-20">
      <h1 className="display-2">Ovu sadnicu nismo pronašli.</h1>
      <Link to="/sadnice" className="mt-6 inline-block link-underline">
        Pogledajte ponudu
      </Link>
    </div>
  ),
  errorComponent: () => (
    <div className="container-x py-20">
      <h1 className="display-2">Stranica sadnice se nije učitala.</h1>
      <p className="mt-4 text-muted-foreground">Pokušajte ponovo za koji trenutak.</p>
    </div>
  ),
});

/** Tekst sa „**podebljano**” oznakama. */
function Inline({ text }: { text: string }) {
  return (
    <>
      {splitBold(text).map((part, i) =>
        part.bold ? (
          <strong key={i} className="font-semibold text-foreground">
            {part.text}
          </strong>
        ) : (
          part.text
        ),
      )}
    </>
  );
}

/** Opis iz baze: pasusi, „## podnaslovi”, nabrajanja i tabele (vidi src/lib/rich-text.ts). */
function Description({ text }: { text: string }) {
  const blocks = parseRichText(text);
  return (
    <div className="space-y-4 text-[1.02rem] leading-relaxed text-foreground/85">
      {blocks.map((b, i) =>
        b.type === "h" ? (
          <h3
            key={i}
            className="!mt-10 font-serif text-[1.45rem] font-semibold leading-tight tracking-[-0.02em] text-foreground first:!mt-0"
          >
            {b.text}
          </h3>
        ) : b.type === "table" ? (
          <div key={i} className="overflow-x-auto rounded-2xl border border-border bg-card">
            <table className="w-full border-collapse text-left text-[0.92rem]">
              <tbody>
                {b.rows.map((row, r) => (
                  <tr
                    key={r}
                    className={cn("border-b border-border last:border-0", r === 0 && "bg-muted/60")}
                  >
                    {row.map((cell, k) =>
                      r === 0 || k === 0 ? (
                        <th
                          key={k}
                          scope={r === 0 ? "col" : "row"}
                          className="w-[38%] px-4 py-2.5 align-top font-semibold text-foreground"
                        >
                          {cell}
                        </th>
                      ) : (
                        <td key={k} className="px-4 py-2.5 align-top">
                          {cell}
                        </td>
                      ),
                    )}
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        ) : b.type === "ul" ? (
          <ul key={i} className="grid gap-2 sm:grid-cols-2">
            {b.items.map((it, k) => {
              const [label, ...rest] = it.split(": ");
              return (
                <li
                  key={k}
                  className="flex gap-2.5 rounded-2xl border border-border bg-card px-4 py-3 text-[0.95rem]"
                >
                  <span
                    aria-hidden="true"
                    className="mt-2 h-1.5 w-1.5 shrink-0 rounded-full bg-lime"
                  />
                  <span>
                    {!it.includes("**") && label && rest.length > 0 && label.length < 48 ? (
                      <>
                        <span className="font-semibold text-foreground">{label}:</span>{" "}
                        {rest.join(": ")}
                      </>
                    ) : (
                      <Inline text={it} />
                    )}
                  </span>
                </li>
              );
            })}
          </ul>
        ) : (
          <p key={i}>
            <Inline text={b.text} />
          </p>
        ),
      )}
    </div>
  );
}

function ProductPage() {
  const { plant: p, related, parent } = Route.useLoaderData();
  const advice = adviceFor(p.category.slug, parent?.slug)
    .map((slug) => savetiBySlug[slug])
    .filter((s) => !!s);
  const lead = p.description ? parseRichText(p.description).find((b) => b.type === "p") : undefined;

  useEffect(() => {
    trackCommerce("view_item", [
      { id: p.id, name: p.name, category: p.category.name, price: effectivePrice(p) },
    ]);
    // samo pri promeni sadnice
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [p.id]);

  return (
    <>
      <section className="relative overflow-hidden pt-6 pb-14">
        <div className="container-x relative">
          <Breadcrumbs
            items={[
              { label: "Početna", to: "/" },
              { label: "Sadnice", to: "/sadnice" },
              ...(parent
                ? [
                    {
                      label: parent.name,
                      to: "/sadnice/$kategorija",
                      params: { kategorija: parent.slug },
                    },
                  ]
                : []),
              {
                label: p.category.name,
                to: "/sadnice/$kategorija",
                params: { kategorija: p.category.slug },
              },
              { label: p.name },
            ]}
          />
          <div className="mt-6 grid gap-8 lg:grid-cols-[1.05fr_1fr] lg:gap-14">
            <div className="lg:sticky lg:top-24 lg:self-start">
              <ProductGallery p={p}>
                <div className="pointer-events-none absolute bottom-3.5 left-14 z-10 flex flex-wrap items-center gap-1.5">
                  <SaleBadge p={p} className="px-2.5 py-0.5 text-[11px] shadow-md" />
                  <StockBadge status={p.stock_status} />
                </div>
              </ProductGallery>
            </div>
            <div className="lg:pt-4">
              <Link
                to="/sadnice/$kategorija"
                params={{ kategorija: p.category.slug }}
                className="inline-flex items-center rounded-full bg-secondary px-3.5 py-1.5 text-xs font-bold uppercase tracking-[0.14em] text-olive"
              >
                {p.category.name}
              </Link>
              <h1 className="display-2 mt-4">{p.name}</h1>
              {lead?.type === "p" && (
                <p className="mt-5 line-clamp-4 text-lg leading-relaxed text-muted-foreground">
                  {lead.text.replace(/\*\*/g, "")}
                </p>
              )}
              <div className="mt-7 rounded-[2rem] border border-border bg-card p-5 shadow-soft sm:p-6">
                <div className="flex flex-wrap items-end justify-between gap-3">
                  <PriceTag p={p} size="lg" />
                  <span className="text-xs font-semibold uppercase tracking-[0.14em] text-muted-foreground">
                    cena po komadu
                  </span>
                </div>
                {isOnRequest(p) ? (
                  <p className="mt-3 text-sm text-muted-foreground">
                    Cenu za ovu sadnicu dogovaramo lično — pozovite nas.
                  </p>
                ) : (
                  <AddToCart p={p} withQty className="mt-5" />
                )}
                <a
                  href={site.phoneHref}
                  className={cn(
                    btn({ variant: isOnRequest(p) ? "amber" : "outline" }),
                    "mt-3 w-full",
                  )}
                >
                  <Phone className="h-4 w-4" />
                  Pitajte kalemara: {site.phone}
                </a>
                <ul className="mt-5 grid grid-cols-3 gap-2 border-t border-border pt-5 text-center text-[0.72rem] font-semibold leading-tight text-muted-foreground">
                  <li className="flex flex-col items-center gap-1.5">
                    <Truck className="h-5 w-5 text-spruce" /> Dostava širom Srbije
                  </li>
                  <li className="flex flex-col items-center gap-1.5">
                    <Wallet className="h-5 w-5 text-spruce" /> Plaćanje pouzećem
                  </li>
                  <li className="flex flex-col items-center gap-1.5">
                    <Sprout className="h-5 w-5 text-spruce" /> Iz Velike Drenove
                  </li>
                </ul>
              </div>

              <section
                aria-labelledby="dostava-i-placanje"
                className="mt-6 rounded-[2rem] bg-paper p-5 sm:p-6"
              >
                <h2 id="dostava-i-placanje" className="font-serif text-xl font-semibold">
                  Dostava i plaćanje
                </h2>
                <ul className="mt-3 space-y-1.5 text-[0.95rem] text-foreground/80">
                  <li>· Šaljemo kurirskom službom na adresu u celoj Srbiji.</li>
                  <li>· Isporuka je najčešće u roku od 5 radnih dana od potvrde porudžbine.</li>
                  <li>· Plaćate pouzećem — kuriru, kada preuzmete sadnice.</li>
                  <li>· Minimalna porudžbina je {formatPrice(MIN_ORDER_TOTAL)}.</li>
                </ul>
                <p className="mt-3 text-sm">
                  <Link to="/informacije-o-dostavi" className="font-semibold link-underline">
                    Informacije o dostavi
                  </Link>{" "}
                  ·{" "}
                  <Link to="/povracaj" className="font-semibold link-underline">
                    Povraćaj i reklamacije
                  </Link>
                </p>
              </section>
            </div>
          </div>
        </div>
      </section>

      {p.description && (
        <section aria-labelledby="opis-sadnice" className="container-x pb-16">
          <div className="grid gap-10 rounded-[2.5rem] border border-border bg-background p-6 sm:p-10 lg:grid-cols-[16rem_minmax(0,1fr)] lg:p-14">
            <div>
              <p className="eyebrow text-olive">Sve o sorti</p>
              <h2 id="opis-sadnice" className="display-3 mt-2">
                Opis sadnice
              </h2>
              {advice.length > 0 && (
                <div className="mt-8">
                  <p className="text-sm font-bold">Saveti za sadnju</p>
                  <ul className="mt-2 space-y-2 text-sm">
                    {advice.map((s) => (
                      <li key={s.slug}>
                        <Link
                          to="/saveti/$slug"
                          params={{ slug: s.slug }}
                          className="link-underline text-spruce"
                        >
                          {s.title}
                        </Link>
                      </li>
                    ))}
                  </ul>
                </div>
              )}
            </div>
            <div className="max-w-3xl">
              <Description text={p.description} />
            </div>
          </div>
        </section>
      )}

      {related.length > 0 && (
        <section className="container-x pb-8">
          <div className="flex flex-wrap items-end justify-between gap-4">
            <h2 className="display-3">Iz iste kategorije</h2>
            <Link
              to="/sadnice/$kategorija"
              params={{ kategorija: p.category.slug }}
              className="font-semibold link-underline"
            >
              Sve iz kategorije: {p.category.name}
            </Link>
          </div>
          <div className="mt-6 grid grid-cols-2 gap-3 sm:gap-5 lg:grid-cols-4">
            {related.map((x) => (
              <ProductCard key={x.id} p={x} />
            ))}
          </div>
        </section>
      )}
      <CtaBanner
        title={`Želite ${p.name.toLowerCase()} u svom dvorištu?`}
        text="Pozovite nas — reći ćemo vam sve o sadnji i nezi."
      />
    </>
  );
}
