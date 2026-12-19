import { createFileRoute, Link } from "@tanstack/react-router";
import { saveti } from "@/data/saveti";
import { pageHead, breadcrumbLd } from "@/lib/seo";
import { CtaBanner, PageIntro } from "@/components/site/Blocks";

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
  return (
    <>
      <PageIntro
        eyebrow="Saveti"
        title="Saveti za sadnju voća i vinove loze"
        crumbs={[{ label: "Početna", to: "/" }, { label: "Saveti" }]}
      >
        <p>
          Kratka i praktična uputstva iz rasadnika: kada saditi, kako saditi i kako izabrati
          sadnice. Za konkretan slučaj možete nas i pozvati.
        </p>
      </PageIntro>
      <section className="container-x pb-20">
        <ul className="grid gap-6 md:grid-cols-2">
          {saveti.map((s) => (
            <li key={s.slug} className="rounded-2xl border border-border bg-card p-6">
              <h2 className="font-serif text-2xl">
                <Link to="/saveti/$slug" params={{ slug: s.slug }} className="link-underline">
                  {s.title}
                </Link>
              </h2>
              <p className="mt-3 text-muted-foreground">{s.intro}</p>
            </li>
          ))}
        </ul>
      </section>
      <CtaBanner />
    </>
  );
}
