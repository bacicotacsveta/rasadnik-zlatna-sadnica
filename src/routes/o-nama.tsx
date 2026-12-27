import { createFileRoute, Link } from "@tanstack/react-router";
import { ArrowRight, MapPin, Phone } from "lucide-react";
import { useCategories } from "@/lib/catalog";
import { site } from "@/config/site";
import { pageHead, breadcrumbLd, webPageLd, ORG_ID } from "@/lib/seo";
import { Breadcrumbs } from "@/components/site/Blocks";
import { CategoryIcon } from "@/components/site/CategoryIcon";
import { Reveal } from "@/components/site/Reveal";
import { btn } from "@/components/site/buttons";

const TITLE = "O nama — porodični rasadnik iz Velike Drenove | Zlatna Sadnica";
const DESCRIPTION =
  "Rasadnik Zlatna Sadnica iz Velike Drenove kod Trstenika: sadnice voća i ukrasnog bilja, maloprodaja i veleprodaja, dostava u celoj Srbiji.";

export const Route = createFileRoute("/o-nama")({
  head: () =>
    pageHead({
      title: TITLE,
      description: DESCRIPTION,
      path: "/o-nama",
      jsonLd: [
        breadcrumbLd([
          { name: "Početna", path: "/" },
          { name: "O nama", path: "/o-nama" },
        ]),
        webPageLd("AboutPage", {
          path: "/o-nama",
          name: TITLE,
          description: DESCRIPTION,
          extra: { mainEntity: { "@id": ORG_ID } },
        }),
      ],
    }),
  component: About,
});

/** Put sadnice — od kalema do dvorišta kupca. */
const journey = [
  {
    when: "Zima",
    title: "Kalemljenje",
    text: "Na proverene podloge kalemimo sorte koje znamo — stare domaće i nove, tražene.",
  },
  {
    when: "Proleće – leto",
    title: "Rast u polju",
    text: "Sadnice rastu na otvorenom, u zemlji Velike Drenove, i navikavaju se na našu klimu.",
  },
  {
    when: "Jesen",
    title: "Vađenje i provera",
    text: "Svaku sadnicu pregledamo, orežemo i obeležimo sortom pre nego što krene na put.",
  },
  {
    when: "Do 5 radnih dana",
    title: "Kod vas u dvorištu",
    text: "Pakujemo koren u vlažan materijal i šaljemo kurirom. Plaćate tek kada preuzmete.",
  },
];

const promises: [string, string][] = [
  ["Sorta kakvu naručite", "Ako neke sorte nema, kažemo vam pre slanja — bez zamene bez pitanja."],
  ["Savet pre kupovine", "Pomažemo da izaberete sortu za vašu parcelu, dvorište ili terasu."],
  ["Cene i za veće količine", "Maloprodaja, veleprodaja i proizvodnja sadnog materijala po dogovoru."],
  ["Reklamacija bez natezanja", "Oštećenja iz transporta menjamo novom sadnicom ili vraćamo novac."],
];

const ring = ["border-lime hover:bg-lime", "border-spruce hover:bg-spruce hover:text-white", "border-plum hover:bg-plum hover:text-white"];

function About() {
  const categories = useCategories();
  const plantCount = categories.reduce((s, c) => s + c.plantCount, 0);

  return (
    <>
      {/* Manifest — veliki tipografski uvod umesto klasičnog naslova stranice. */}
      <section className="container-x pt-6 pb-14 lg:pt-10">
        <Breadcrumbs items={[{ label: "Početna", to: "/" }, { label: "O nama" }]} />
        <div className="mt-6 grid gap-10 lg:grid-cols-[1.4fr_1fr] lg:items-end">
          <h1 className="display-1">
            Sadnice iz sela koje <span className="text-spruce">živi od kalema</span>
            <span className="text-lime">.</span>
          </h1>
          <p className="text-lg text-muted-foreground">
            {site.name} je porodični rasadnik iz Velike Drenove (opština Trstenik). Proizvodimo i
            prodajemo sadnice voća, vinove loze, ruža, četinara i ukrasnog bilja — i šaljemo ih
            kurirom u celu Srbiju, uz plaćanje pouzećem.
          </p>
        </div>
      </section>

      {/* Široka fotografija sa pločicama brojeva preko nje. */}
      <section className="container-x">
        <div className="relative overflow-hidden rounded-[2.5rem]">
          <img
            src="/zlatna-sadnica-o-nama.webp"
            alt="Sadnice u rasadniku Zlatna Sadnica"
            width={1600}
            height={900}
            className="aspect-[4/3] w-full object-cover sm:aspect-[21/9]"
          />
          <div className="absolute inset-x-4 bottom-4 grid grid-cols-3 gap-2 sm:inset-x-auto sm:right-6 sm:bottom-6 sm:w-[28rem]">
            {[
              [plantCount ? String(plantCount) : "200+", "sorti online"],
              [categories.length ? String(categories.length) : "10", "grupa biljaka"],
              ["100%", "reklamacija transporta"],
            ].map(([n, l]) => (
              <div key={l} className="rounded-2xl bg-white/90 p-3 text-center backdrop-blur">
                <p className="font-serif text-2xl font-extrabold text-indigo sm:text-3xl">{n}</p>
                <p className="text-[0.7rem] leading-tight text-muted-foreground">{l}</p>
              </div>
            ))}
          </div>
        </div>
      </section>

      {/* Put sadnice — vremenska linija. */}
      <section className="container-x section-y" aria-labelledby="put-sadnice">
        <p className="text-xs font-extrabold uppercase tracking-[0.16em] text-olive">Kako radimo</p>
        <h2 id="put-sadnice" className="display-2 mt-2">
          Put jedne sadnice
        </h2>
        <ol className="relative mt-10 grid gap-8 md:grid-cols-4 md:gap-6">
          <span
            aria-hidden="true"
            className="absolute top-5 right-0 left-0 hidden h-0.5 bg-linear-to-r from-lime via-spruce to-indigo md:block"
          />
          {journey.map((s, i) => (
            <Reveal as="li" key={s.title} delay={i * 80} className="relative">
              <span className="relative z-10 grid h-10 w-10 place-items-center rounded-full bg-indigo font-serif font-extrabold text-white ring-4 ring-background">
                {i + 1}
              </span>
              <p className="mt-4 text-xs font-bold uppercase tracking-widest text-plum">{s.when}</p>
              <h3 className="mt-1 font-serif text-2xl font-bold">{s.title}</h3>
              <p className="mt-2 text-muted-foreground">{s.text}</p>
            </Reveal>
          ))}
        </ol>
      </section>

      {/* Obećanja — tamna traka. */}
      <section className="bg-spruce text-spruce-foreground">
        <div className="container-x section-y grid gap-10 lg:grid-cols-[1fr_2fr]">
          <h2 className="display-2 text-white">
            Šta vam <span className="text-lime">obećavamo</span>
          </h2>
          <ul className="grid gap-px overflow-hidden rounded-3xl bg-white/15 sm:grid-cols-2">
            {promises.map(([t, d]) => (
              <li key={t} className="bg-spruce p-6">
                <h3 className="font-serif text-xl font-bold text-white">{t}</h3>
                <p className="mt-2 text-white/75">{d}</p>
              </li>
            ))}
          </ul>
        </div>
      </section>

      {/* Šta raste kod nas — oblak kategorija. */}
      <section className="container-x section-y" aria-labelledby="sta-raste">
        <h2 id="sta-raste" className="display-2">
          Šta raste kod nas
        </h2>
        <ul className="mt-8 flex flex-wrap gap-3">
          {categories.map((c, i) => (
            <li key={c.id}>
              <Link
                to="/sadnice/$kategorija"
                params={{ kategorija: c.slug }}
                className={`inline-flex min-h-24 items-center gap-4 rounded-full border-2 py-2 pl-3 pr-6 font-serif text-lg font-bold transition-colors ${ring[i % 3]}`}
              >
                <CategoryIcon slug={c.slug} className="h-20 w-20 shrink-0" aria-hidden="true" />
                {c.name}
                <span className="font-sans text-sm font-semibold opacity-60">{c.plantCount}</span>
              </Link>
            </li>
          ))}
        </ul>
      </section>

      {/* Lična karta rasadnika + poziv. */}
      <section className="container-x pb-20">
        <div className="grid gap-6 rounded-[2.5rem] bg-indigo p-6 text-white sm:p-10 lg:grid-cols-[1.2fr_1fr] lg:items-center">
          <div>
            <h2 className="display-2 text-white">Navratite ili nas pozovite</h2>
            <p className="mt-3 max-w-lg text-white/75">
              Pomoći ćemo vam da izaberete sortu i reći kako i kada da je posadite. Radimo{" "}
              {site.hours.map((h) => `${h.days.toLowerCase()} ${h.time}`).join(", ")}.
            </p>
            <div className="mt-6 flex flex-wrap gap-3">
              <Link to="/sadnice" className={btn({ variant: "spruce", size: "lg" })}>
                Pogledaj ponudu <ArrowRight className="h-4 w-4" aria-hidden="true" />
              </Link>
              <Link
                to="/kontakt"
                className="inline-flex min-h-12 items-center rounded-full border border-white/30 px-6 font-semibold hover:bg-white/10"
              >
                Kontakt
              </Link>
            </div>
          </div>
          <ul className="space-y-4 rounded-3xl bg-white/10 p-6">
            <li className="flex items-start gap-3">
              <MapPin className="mt-0.5 h-5 w-5 shrink-0 text-lime" aria-hidden="true" />
              Velika Drenova, 37245, opština Trstenik
            </li>
            <li className="flex items-start gap-3">
              <Phone className="mt-0.5 h-5 w-5 shrink-0 text-lime" aria-hidden="true" />
              <span>
                <a href={site.phoneHref} className="font-semibold hover:text-lime">
                  {site.phone}
                </a>{" "}
                · <span className="break-all">{site.email}</span>
              </span>
            </li>
          </ul>
        </div>
      </section>
    </>
  );
}
