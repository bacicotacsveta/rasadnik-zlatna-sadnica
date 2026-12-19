import { createFileRoute, Link, notFound } from "@tanstack/react-router";
import { savetiBySlug, saveti } from "@/data/saveti";
import { articleLd, pageHead, breadcrumbLd } from "@/lib/seo";
import { useCategories, type Category } from "@/lib/catalog";
import { site } from "@/config/site";
import { CtaBanner, PageIntro } from "@/components/site/Blocks";

export const Route = createFileRoute("/saveti/$slug")({
  loader: ({ params }) => {
    const s = savetiBySlug[params.slug];
    if (!s) throw notFound();
    return s;
  },
  head: ({ loaderData: s }) => {
    if (!s) return { meta: [{ name: "robots", content: "noindex" }] };
    const path = `/saveti/${s.slug}`;
    return pageHead({
      title: s.title,
      description: s.description,
      path,
      type: "article",
      jsonLd: [
        breadcrumbLd([
          { name: "Početna", path: "/" },
          { name: "Saveti", path: "/saveti" },
          { name: s.short, path },
        ]),
        articleLd({
          path,
          headline: s.title,
          description: s.description,
          published: s.published,
          updated: s.updated,
        }),
      ],
    });
  },
  component: SavetPage,
});

const body = "space-y-3 text-muted-foreground [&_li]:ml-6 [&_ul]:list-disc [&_ul]:space-y-1";

/** „2026-12-02" → „2. decembra 2026." */
const MONTHS = [
  "januara",
  "februara",
  "marta",
  "aprila",
  "maja",
  "juna",
  "jula",
  "avgusta",
  "septembra",
  "oktobra",
  "novembra",
  "decembra",
];
function formatDate(iso: string): string {
  const [y, m, d] = iso.split("-").map(Number);
  return `${d}. ${MONTHS[(m ?? 1) - 1]} ${y}.`;
}

/** Kategorije iz baze po slugu (glavne i podkategorije); nepostojeće se preskaču. */
function useCategoriesBySlug(slugs: string[]): Category[] {
  const all = useCategories().flatMap((c) => [c, ...c.children]);
  return slugs
    .map((slug) => all.find((c) => c.slug === slug))
    .filter((c): c is Category => !!c && c.plantCount > 0);
}

function SavetPage() {
  const s = Route.useLoaderData();
  const others = saveti.filter((x) => x.slug !== s.slug);
  const categories = useCategoriesBySlug(s.categories);
  return (
    <>
      <PageIntro
        eyebrow="Saveti"
        title={s.title}
        crumbs={[
          { label: "Početna", to: "/" },
          { label: "Saveti", to: "/saveti" },
          { label: s.short },
        ]}
      >
        <p>{s.intro}</p>
        <p className="mt-3 text-sm">
          Piše: {site.name} · Poslednja izmena:{" "}
          <time dateTime={s.updated}>{formatDate(s.updated)}</time>
        </p>
      </PageIntro>
      <section className="container-x pb-16">
        <div className="mx-auto max-w-3xl space-y-10">
          {s.sections.map((sec) => (
            <div key={sec.h}>
              <h2 className="font-serif text-3xl">{sec.h}</h2>
              <div className={`mt-4 ${body}`}>
                {sec.p?.map((t) => (
                  <p key={t}>{t}</p>
                ))}
                {sec.list && (
                  <ul>
                    {sec.list.map((t) => (
                      <li key={t}>{t}</li>
                    ))}
                  </ul>
                )}
              </div>
            </div>
          ))}
          <div>
            <h2 className="font-serif text-3xl">Česta pitanja</h2>
            <dl className="mt-4 space-y-5">
              {s.faq.map((f) => (
                <div key={f.q}>
                  <dt className="font-semibold">{f.q}</dt>
                  <dd className="mt-1 text-muted-foreground">{f.a}</dd>
                </div>
              ))}
            </dl>
          </div>
          {categories.length > 0 && (
            <nav aria-labelledby="sadnice-uz-savet">
              <h2 id="sadnice-uz-savet" className="font-serif text-3xl">
                Sadnice iz naše ponude
              </h2>
              <ul className="mt-4 flex flex-wrap gap-2">
                {categories.map((c) => (
                  <li key={c.slug}>
                    <Link
                      to="/sadnice/$kategorija"
                      params={{ kategorija: c.slug }}
                      className="inline-flex min-h-11 items-center rounded-full border border-border bg-card px-4 text-sm font-semibold hover:border-amber"
                    >
                      {c.name}
                      <span className="ml-1 font-normal text-muted-foreground">
                        ({c.plantCount})
                      </span>
                    </Link>
                  </li>
                ))}
              </ul>
            </nav>
          )}
          <p className="text-muted-foreground">
            Pogledajte{" "}
            <Link to="/sadnice" className="link-underline font-semibold">
              sve kategorije sadnica
            </Link>
            , pročitajte{" "}
            <Link to="/informacije-o-dostavi" className="link-underline font-semibold">
              kako šaljemo sadnice
            </Link>{" "}
            ili{" "}
            <Link to="/kontakt" className="link-underline font-semibold">
              nas pozovite
            </Link>{" "}
            za savet.
          </p>
          <nav aria-label="Ostali saveti" className="border-t border-border pt-6">
            <h2 className="eyebrow text-muted-foreground">Pročitajte i</h2>
            <ul className="mt-3 space-y-1">
              {others.map((o) => (
                <li key={o.slug}>
                  <Link to="/saveti/$slug" params={{ slug: o.slug }} className="link-underline">
                    {o.title}
                  </Link>
                </li>
              ))}
            </ul>
          </nav>
        </div>
      </section>
      <CtaBanner />
    </>
  );
}
