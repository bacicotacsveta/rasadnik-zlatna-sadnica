import { Link } from "@tanstack/react-router";
import type { ReactNode } from "react";
import { legal } from "@/config/legal";
import { site } from "@/config/site";
import { PageIntro } from "./Blocks";

export interface LegalSection {
  id: string;
  title: string;
  body: ReactNode;
}

const bodyClass =
  "mt-4 space-y-3 text-muted-foreground [&_a]:font-semibold [&_a]:text-foreground [&_a]:underline [&_strong]:text-foreground [&_ul]:list-disc [&_ul]:space-y-1 [&_ul]:pl-6";

/** Zajednički izgled pravnih stranica: uvod, sadržaj i numerisani odeljci. */
export function LegalPage({
  title,
  intro,
  sections,
}: {
  title: string;
  intro: string;
  sections: LegalSection[];
}) {
  return (
    <>
      <PageIntro
        eyebrow="Pravne informacije"
        title={title}
        crumbs={[{ label: "Početna", to: "/" }, { label: title }]}
      >
        <p>{intro}</p>
        <p className="mt-3 text-sm">Poslednja izmena: {legal.updated}</p>
      </PageIntro>
      <section className="container-x pb-24">
        <div className="mx-auto max-w-3xl">
          <nav aria-label="Sadržaj" className="rounded-2xl border border-border bg-card p-6">
            <h2 className="eyebrow text-muted-foreground">Sadržaj</h2>
            <ol className="mt-3 list-decimal space-y-1 pl-5 text-sm">
              {sections.map((s) => (
                <li key={s.id}>
                  <a href={`#${s.id}`} className="link-underline">
                    {s.title}
                  </a>
                </li>
              ))}
            </ol>
          </nav>
          {sections.map((s, i) => (
            <section key={s.id} id={s.id} className="mt-12 scroll-mt-28">
              <h2 className="font-serif text-3xl">
                {i + 1}. {s.title}
              </h2>
              <div className={bodyClass}>{s.body}</div>
            </section>
          ))}
          <nav
            aria-label="Ostale pravne stranice"
            className="mt-14 flex flex-wrap gap-x-6 gap-y-2 border-t border-border pt-6 text-sm font-semibold"
          >
            <Link to="/uslovi-koriscenja" className="link-underline">
              Uslovi korišćenja i kupovine
            </Link>
            <Link to="/povracaj" className="link-underline">
              Povraćaj i reklamacije
            </Link>
            <Link to="/politika-privatnosti" className="link-underline">
              Politika privatnosti
            </Link>
            <Link to="/politika-kolacica" className="link-underline">
              Politika kolačića
            </Link>
          </nav>
        </div>
      </section>
    </>
  );
}

/** Podaci o prodavcu / rukovaocu. Prazna polja iz src/config/legal.ts se ne prikazuju. */
export function SellerInfo() {
  const s = legal.seller;
  const rows: [string, ReactNode][] = [
    ["Naziv", site.name],
    ...(s.name ? ([["Prodavac", s.name]] as [string, string][]) : []),
    ["Adresa", s.address],
    ["Telefon", <a href={site.phoneHref}>{site.phone}</a>],
    ...(s.email
      ? ([["Email", <a href={`mailto:${s.email}`}>{s.email}</a>]] as [string, ReactNode][])
      : []),
  ];
  return (
    <dl className="rounded-2xl border border-border bg-card p-5 text-sm">
      {rows.map(([label, value]) => (
        <div key={label} className="flex flex-col gap-1 py-1.5 sm:flex-row sm:gap-4">
          <dt className="shrink-0 sm:w-32">{label}</dt>
          <dd className="font-semibold text-foreground">{value}</dd>
        </div>
      ))}
    </dl>
  );
}

/** „…telefonom na 062…, pisanim putem na adresu …[ ili mejlom na …]" */
export function ContactWays() {
  const s = legal.seller;
  return (
    <>
      telefonom na <a href={site.phoneHref}>{site.phone}</a>, pisanim putem na adresu {s.address}
      {s.email ? (
        <>
          {" "}
          ili mejlom na <a href={`mailto:${s.email}`}>{s.email}</a>
        </>
      ) : null}
    </>
  );
}
