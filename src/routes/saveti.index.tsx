import { createFileRoute, Link } from "@tanstack/react-router";
import { ArrowRight, ArrowUpRight, BookOpen, Clock, Phone } from "lucide-react";
import { saveti, type Savet } from "@/data/saveti";
import { site } from "@/config/site";
import { pageHead, breadcrumbLd } from "@/lib/seo";
import { Breadcrumbs, CtaBanner } from "@/components/site/Blocks";
import { CategoryIcon } from "@/components/site/CategoryIcon";

export const Route = createFileRoute("/saveti/")({
  head: () =>
    pageHead({
      title: "Saveti za sadnju voća i vinove loze",
      description:
        "Saveti iz rasadnika: kada saditi voćke, kako ih posaditi, razmak sadnje, oprašivanje, izbor sadnica i sadnja vinove loze.",
      path: "/saveti",
      jsonLd: [
        breadcrumbLd([
          { name: "Početna", path: "/" },
          { name: "Saveti", path: "/saveti" },
        ]),
      ],
    }),
  component: SavetiIndex,
});

function SavetiIndex() {
  const [first, ...rest] = saveti;
  return (
    <>
      {/* Uvod: zelena površina sa istaknutim prvim savetom */}
      <section className="bg-spruce text-spruce-foreground">
        <div className="container-x pb-14 pt-6 sm:pb-20">
          <div className="[&_a]:text-white/70 [&_span[aria-current]]:text-white">
            <Breadcrumbs items={[{ label: "Početna", to: "/" }, { label: "Saveti" }]} />
          </div>
          <div className="mt-6 grid gap-10 lg:grid-cols-[1fr_1.1fr] lg:items-end">
            <div>
              <p className="inline-flex items-center gap-2 rounded-full bg-white/10 px-3 py-1 text-xs font-bold uppercase tracking-[0.18em] text-lime">
                <BookOpen className="h-3.5 w-3.5" aria-hidden="true" />
                Vodič iz rasadnika
              </p>
              <h1 className="display-1 mt-5 text-white">
                Saveti za sadnju <span className="text-lime">voća i vinove loze</span>
              </h1>
              <p className="mt-5 max-w-lg text-lg text-white/75">
                Kratka i praktična uputstva: kada saditi, kako saditi i kako izabrati sadnice. Za
                konkretan slučaj — pozovite nas.
              </p>
            </div>

            {first && (
              <Link
                to="/saveti/$slug"
                params={{ slug: first.slug }}
                className="group relative block overflow-hidden rounded-[2rem] bg-paper p-6 text-foreground shadow-lift sm:p-8"
              >
                <span className="pointer-events-none absolute -right-4 -top-10 font-serif text-[10rem] leading-none text-lime/25">
                  01
                </span>
                <span className="relative inline-flex rounded-full bg-lime px-3 py-1 text-xs font-bold text-bark">
                  Počnite odavde
                </span>
                <h2 className="relative mt-4 font-serif text-2xl leading-tight sm:text-3xl">
                  {first.title}
                </h2>
                <p className="relative mt-3 line-clamp-3 text-muted-foreground">{first.intro}</p>
                <span className="relative mt-6 flex items-center justify-between text-sm font-bold text-spruce">
                  <span className="inline-flex items-center gap-1.5 text-muted-foreground">
                    <Clock className="h-4 w-4" aria-hidden="true" />
                    {readTime(first)} min čitanja
                  </span>
                  <span className="inline-flex items-center gap-1.5">
                    Pročitajte
                    <ArrowRight className="h-4 w-4 transition-transform group-hover:translate-x-1" />
                  </span>
                </span>
              </Link>
            )}
          </div>
        </div>
      </section>

      {/* Ostali saveti kao numerisani vodič */}
      <section className="container-x py-16 sm:py-20">
        <div className="grid gap-12 lg:grid-cols-[1fr_20rem]">
          <ol className="divide-y divide-border border-y border-border">
            {rest.map((s, i) => (
              <li key={s.slug}>
                <Link
                  to="/saveti/$slug"
                  params={{ slug: s.slug }}
                  className="group grid grid-cols-[auto_1fr_auto] items-start gap-4 py-7 sm:gap-6"
                >
                  <CategoryIcon
                    slug={s.categories[0] ?? "sadnice-voca"}
                    className="h-14 w-14 bg-paper! sm:h-16 sm:w-16"
                  />
                  <span>
                    <span className="flex items-center gap-3 text-xs font-bold uppercase tracking-wider text-olive">
                      <span className="tabular-nums">{String(i + 2).padStart(2, "0")}</span>
                      <span className="h-px w-6 bg-border" aria-hidden="true" />
                      <span className="text-muted-foreground">{readTime(s)} min</span>
                    </span>
                    <span className="mt-2 block font-serif text-xl leading-snug transition-colors group-hover:text-spruce sm:text-2xl">
                      {s.title}
                    </span>
                    <span className="mt-2 line-clamp-2 block text-muted-foreground">{s.intro}</span>
                  </span>
                  <span className="mt-1 grid h-11 w-11 place-items-center rounded-full ring-1 ring-border transition-colors group-hover:bg-spruce group-hover:text-lime group-hover:ring-spruce">
                    <ArrowUpRight className="h-5 w-5" />
                  </span>
                </Link>
              </li>
            ))}
          </ol>

          <aside className="space-y-4 lg:sticky lg:top-28 lg:self-start">
            <div className="rounded-[2rem] bg-lime/20 p-6">
              <p className="font-serif text-xl">Svi saveti</p>
              <ul className="mt-4 space-y-2 text-sm">
                {saveti.map((s, i) => (
                  <li key={s.slug}>
                    <Link
                      to="/saveti/$slug"
                      params={{ slug: s.slug }}
                      className="flex gap-3 rounded-xl p-2 font-semibold transition-colors hover:bg-white"
                    >
                      <span className="text-olive tabular-nums">{i + 1}.</span>
                      {s.short}
                    </Link>
                  </li>
                ))}
              </ul>
            </div>
            <a
              href={site.phoneHref}
              className="flex items-center gap-4 rounded-[2rem] bg-bark p-6 text-white"
            >
              <span className="grid h-12 w-12 shrink-0 place-items-center rounded-full bg-lime text-bark">
                <Phone className="h-5 w-5" />
              </span>
              <span>
                <span className="block text-sm text-white/70">Niste našli odgovor?</span>
                <span className="block font-serif text-xl tabular-nums">{site.phone}</span>
              </span>
            </a>
          </aside>
        </div>
      </section>
      <CtaBanner />
    </>
  );
}

/** Procena vremena čitanja (≈200 reči u minuti). */
function readTime(s: Savet): number {
  const text = [
    s.intro,
    ...s.sections.flatMap((x) => [x.h, ...(x.p ?? []), ...(x.list ?? [])]),
    ...s.faq.flatMap((f) => [f.q, f.a]),
  ].join(" ");
  return Math.max(1, Math.round(text.split(/\s+/).length / 200));
}
