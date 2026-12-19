import { createFileRoute, Link } from "@tanstack/react-router";
import { Banknote, Box, PackageCheck, Phone, ShieldCheck, Truck } from "lucide-react";
import { site } from "@/config/site";
import { MIN_ORDER_TOTAL } from "@/config/shop";
import { formatPrice } from "@/lib/catalog";
import { pageHead, breadcrumbLd, webPageLd } from "@/lib/seo";
import { Breadcrumbs } from "@/components/site/Blocks";

const TITLE = "Dostava sadnica u celoj Srbiji, plaćanje pouzećem";
const DESCRIPTION =
  "Kako šaljemo sadnice: kurirska služba, isporuka najčešće do 5 radnih dana, plaćanje pouzećem, cena dostave, minimalna porudžbina i reklamacije.";

export const Route = createFileRoute("/informacije-o-dostavi")({
  head: () =>
    pageHead({
      title: TITLE,
      description: DESCRIPTION,
      path: "/informacije-o-dostavi",
      jsonLd: [
        breadcrumbLd([
          { name: "Početna", path: "/" },
          { name: "Informacije o dostavi", path: "/informacije-o-dostavi" },
        ]),
        webPageLd("WebPage", {
          path: "/informacije-o-dostavi",
          name: TITLE,
          description: DESCRIPTION,
        }),
      ],
    }),
  component: Dostava,
});

/** Put porudžbine — koraci od klika do sadnje. */
const steps = [
  {
    icon: PackageCheck,
    title: "Poručite",
    text: "Preko sajta ili telefonom. Porudžbinu potvrđujemo pozivom.",
  },
  {
    icon: Box,
    title: "Pakujemo",
    text: "Koren u vlažan materijal i foliju, sadnice u čvrstu kutiju.",
  },
  {
    icon: Truck,
    title: "Šaljemo",
    text: "Kurirom, dva puta nedeljno. Na dan isporuke stiže SMS.",
  },
  {
    icon: Banknote,
    title: "Plaćate kuriru",
    text: "Pouzećem, kada preuzmete paket. Bez avansa.",
  },
];

const questions: { q: string; a: React.ReactNode }[] = [
  {
    q: "Koliko košta dostava sadnica?",
    a: (
      <>
        Cenu naplaćuje kurirska služba i nije uračunata u cenu na sajtu. Okvirno oko 700 RSD po
        paketu, a za pošiljke sa više od 50 sadnica do oko 1.000 RSD. Tačan iznos kažemo pri
        potvrdi porudžbine.
      </>
    ),
  },
  {
    q: "Koliko traje isporuka?",
    a: (
      <>
        Najčešće do 5 radnih dana od potvrde. U jeku sezone sadnje (jesen i proleće) rok može biti
        nešto duži — o tome vas obaveštavamo.
      </>
    ),
  },
  {
    q: "Šta da radim kad sadnice stignu?",
    a: (
      <>
        Otvorite paket odmah. Ako ne sadite istog dana, koren držite vlažnim, a sadnice na hladnom i
        senovitom mestu (ili ih privremeno utrapite u zemlju). Više u{" "}
        <Link to="/saveti">Savetima</Link>.
      </>
    ),
  },
  {
    q: "Mogu li da odustanem od kupovine?",
    a: (
      <>
        Da, u zakonskom roku od 14 dana od preuzimanja. Pravila su na stranici{" "}
        <Link to="/povracaj">Povraćaj i reklamacije</Link>.
      </>
    ),
  },
  {
    q: "Da li prodajete sadnice na veliko?",
    a: (
      <>
        Da — veleprodajne cene, popust za veće količine i proizvodnja po dogovoru. Pozovite{" "}
        <a href={site.phoneHref}>{site.phone}</a>.
      </>
    ),
  },
];

const badge = ["bg-lime text-bark", "bg-indigo text-white", "bg-plum text-white"];

function Dostava() {
  const keyFacts: [string, string][] = [
    ["≤ 5", "radnih dana"],
    ["0 RSD", "avansa"],
    [formatPrice(MIN_ORDER_TOTAL), "min. porudžbina"],
  ];
  return (
    <div className="container-x pt-6 pb-20 lg:pt-10">
      <Breadcrumbs items={[{ label: "Početna", to: "/" }, { label: "Informacije o dostavi" }]} />

      {/* Uvod: naslov + tri ključna broja kao etikete. */}
      <header className="mt-6 grid gap-8 lg:grid-cols-[1.2fr_1fr] lg:items-end">
        <div>
          <p className="text-xs font-extrabold uppercase tracking-[0.16em] text-olive">
            Dostava i plaćanje
          </p>
          <h1 className="display-1 mt-2">
            Od rasadnika do vaše kapije<span className="text-lime">.</span>
          </h1>
        </div>
        <dl className="grid grid-cols-3 gap-3">
          {keyFacts.map(([v, l], i) => (
            <div key={l} className={`flex flex-col-reverse rounded-3xl p-4 ${badge[i]}`}>
              <dt className="text-xs opacity-80">{l}</dt>
              <dd className="font-serif text-xl font-extrabold sm:text-3xl">{v}</dd>
            </div>
          ))}
        </dl>
      </header>

      {/* Koraci isporuke. */}
      <section aria-labelledby="koraci" className="mt-14">
        <h2 id="koraci" className="sr-only">
          Kako stiže porudžbina
        </h2>
        <ol className="grid gap-3 sm:grid-cols-2 lg:grid-cols-4">
          {steps.map(({ icon: Icon, title, text }, i) => (
            <li key={title} className="relative rounded-3xl border border-border bg-card p-6">
              <span
                aria-hidden="true"
                className="absolute top-4 right-5 font-serif text-5xl font-extrabold text-lime/40"
              >
                {i + 1}
              </span>
              <Icon className="h-8 w-8 text-spruce" strokeWidth={1.75} aria-hidden="true" />
              <h3 className="mt-5 font-serif text-xl font-bold">{title}</h3>
              <p className="mt-1 text-muted-foreground">{text}</p>
            </li>
          ))}
        </ol>
      </section>

      {/* Cena + reklamacije. */}
      <section className="mt-3 grid gap-3 lg:grid-cols-2">
        <article className="rounded-3xl bg-paper p-6 sm:p-8">
          <h2 className="font-serif text-2xl font-bold">Cena dostave</h2>
          <div className="mt-5 divide-y divide-border rounded-2xl border border-border bg-card">
            <div className="flex items-center justify-between gap-4 p-4">
              <span>Standardni paket</span>
              <strong>~ 700 RSD</strong>
            </div>
            <div className="flex items-center justify-between gap-4 p-4">
              <span>Više od 50 sadnica</span>
              <strong>do ~ 1.000 RSD</strong>
            </div>
          </div>
          <p className="mt-4 text-sm text-muted-foreground">
            Dostavu naplaćuje kurirska služba po svom cenovniku; nije uračunata u cene na sajtu.
            Tačan iznos kažemo telefonom pri potvrdi porudžbine.
          </p>
        </article>
        <article className="rounded-3xl bg-spruce p-6 text-spruce-foreground sm:p-8">
          <ShieldCheck className="h-9 w-9 text-lime" aria-hidden="true" />
          <h2 className="mt-4 font-serif text-2xl font-bold text-white">
            Oštećeno u transportu? Menjamo 100%.
          </h2>
          <p className="mt-3 text-white/80">
            Paket pregledajte pri preuzimanju. Ako je oštećen, prijavite kuriru i javite nam se uz
            broj porudžbine i fotografiju — sadnicu menjamo novom ili vraćamo novac.
          </p>
          <div className="mt-5 flex flex-wrap gap-2">
            <a
              href={site.phoneHref}
              className="inline-flex min-h-11 items-center gap-2 rounded-full bg-lime px-5 font-bold text-bark"
            >
              <Phone className="h-4 w-4" aria-hidden="true" /> {site.phone}
            </a>
            <a
              href={`mailto:${site.complaintsEmail}`}
              className="inline-flex min-h-11 items-center break-all rounded-full border border-white/30 px-5 font-semibold hover:bg-white/10"
            >
              {site.complaintsEmail}
            </a>
          </div>
        </article>
      </section>

      {/* Pitanja — harmonika. */}
      <section aria-labelledby="pitanja" className="mt-16 grid gap-8 lg:grid-cols-[1fr_2fr]">
        <h2 id="pitanja" className="display-2">
          Pitanja o dostavi
        </h2>
        <div className="space-y-2">
          {questions.map((f) => (
            <details
              key={f.q}
              className="group rounded-2xl border border-border bg-card p-5 open:border-lime"
            >
              <summary className="flex cursor-pointer list-none items-center justify-between gap-3 font-serif text-lg font-bold">
                {f.q}
                <span
                  aria-hidden="true"
                  className="grid h-8 w-8 shrink-0 place-items-center rounded-full bg-lime/15 text-olive transition-transform group-open:rotate-45"
                >
                  +
                </span>
              </summary>
              <p className="mt-3 text-muted-foreground [&_a]:font-semibold [&_a]:text-spruce [&_a]:underline">
                {f.a}
              </p>
            </details>
          ))}
        </div>
      </section>
    </div>
  );
}
