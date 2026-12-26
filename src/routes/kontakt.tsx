import { createFileRoute } from "@tanstack/react-router";
import { ArrowUpRight, Clock, Mail, MapPin, Navigation, Phone } from "lucide-react";
import { useEffect, useRef, useState } from "react";
import { setConsent, useConsent } from "@/lib/consent";
import { site } from "@/config/site";
import { pageHead, breadcrumbLd, webPageLd, STORE_ID } from "@/lib/seo";
import { Breadcrumbs } from "@/components/site/Blocks";
import { btn } from "@/components/site/buttons";

const TITLE = "Kontakt i adresa — Rasadnik Zlatna Sadnica, Velika Drenova";
const DESCRIPTION = `Kontakt rasadnika Zlatna Sadnica: pozovite ${site.phone}. Adresa: Velika Drenova kod Trstenika, radno vreme i kako do nas.`;

export const Route = createFileRoute("/kontakt")({
  head: () =>
    pageHead({
      title: TITLE,
      description: DESCRIPTION,
      path: "/kontakt",
      jsonLd: [
        breadcrumbLd([
          { name: "Početna", path: "/" },
          { name: "Kontakt", path: "/kontakt" },
        ]),
        webPageLd("ContactPage", {
          path: "/kontakt",
          name: TITLE,
          description: DESCRIPTION,
          extra: { mainEntity: { "@id": STORE_ID } },
        }),
      ],
    }),
  component: Kontakt,
});

function Kontakt() {
  const [showMap, setShowMap] = useState(false);
  const mapRef = useRef<HTMLDivElement>(null);
  const consent = useConsent();

  useEffect(() => {
    const el = mapRef.current;
    if (!el) return;
    const io = new IntersectionObserver(
      ([e]) => {
        if (!e) return;
        if (e.isIntersecting) {
          setShowMap(true);
          io.disconnect();
        }
      },
      { rootMargin: "200px" },
    );
    io.observe(el);
    return () => io.disconnect();
  }, []);

  return (
    <>
      {/* Uvod: levo naslov i kanali kontakta kao lista, desno radno vreme */}
      <section className="container-x pb-16 pt-6 sm:pt-8">
        <Breadcrumbs items={[{ label: "Početna", to: "/" }, { label: "Kontakt" }]} />

        <div className="mt-6 grid gap-10 lg:grid-cols-[1.25fr_1fr] lg:gap-16">
          <div>
            <h1 className="display-1 max-w-xl">
              Javite se, <span className="text-olive">rado ćemo pomoći</span>
            </h1>
            <p className="mt-5 max-w-lg text-lg text-muted-foreground">
              Za cene, savet koju sortu da posadite ili porudžbinu — najbrže je telefonom. Možete i
              da svratite u rasadnik u Velikoj Drenovi.
            </p>

            <ul className="mt-10 divide-y divide-border border-y border-border">
              <ContactRow
                href={site.phoneHref}
                icon={Phone}
                label="Telefon · najbrži odgovor"
                value={site.phone}
                primary
              />
              <ContactRow
                href={`mailto:${site.email}`}
                icon={Mail}
                label="Email"
                value={site.email}
              />
              <ContactRow
                href={mapsUrl}
                external
                icon={MapPin}
                label="Adresa"
                value={`${site.address.street}, ${site.address.postalCode} ${site.address.city}`}
              />
            </ul>
          </div>

          <aside className="self-start rounded-[2rem] bg-paper p-6 ring-1 ring-border sm:p-8">
            <p className="flex items-center gap-2 text-sm font-bold uppercase tracking-wider text-olive">
              <Clock className="h-4 w-4" aria-hidden="true" />
              Radno vreme
            </p>
            <dl className="mt-5 space-y-3">
              {site.hours.map((h) => (
                <div
                  key={h.days}
                  className="flex items-baseline justify-between gap-4 border-b border-dashed border-border pb-3"
                >
                  <dt className="font-semibold">{h.days}</dt>
                  <dd className="font-serif text-xl tabular-nums">{h.time}</dd>
                </div>
              ))}
              <div className="flex items-baseline justify-between gap-4">
                <dt className="font-semibold">Nedelja</dt>
                <dd className="text-muted-foreground">zatvoreno</dd>
              </div>
            </dl>
            <p className="mt-6 rounded-2xl bg-lime/15 p-4 text-sm leading-relaxed text-bark">
              Planirate dolazak? Pozovite dan ranije da pripremimo sadnice koje tražite.
            </p>
          </aside>
        </div>
      </section>

      {/* Kako poručiti telefonom */}
      <section className="bg-spruce py-16 text-spruce-foreground">
        <div className="container-x">
          <h2 className="display-2 max-w-xl text-white">Poručivanje telefonom u 3 koraka</h2>
          <ol className="mt-10 grid gap-8 sm:grid-cols-3">
            {[
              [
                "Pozovite nas",
                "Recite koje sadnice i koliko komada vam treba — pomoći ćemo oko sorte.",
              ],
              ["Dogovorimo slanje", "Potvrdimo cenu, adresu i trošak dostave kurirskom službom."],
              ["Platite pri preuzimanju", "Sadnice stižu na vašu adresu, plaćate kuriru pouzećem."],
            ].map(([t, d], i) => (
              <li key={t} className="border-t border-white/20 pt-5">
                <span className="font-serif text-4xl text-lime tabular-nums">0{i + 1}</span>
                <p className="mt-3 text-lg font-bold text-white">{t}</p>
                <p className="mt-1 text-spruce-foreground/75">{d}</p>
              </li>
            ))}
          </ol>
        </div>
      </section>

      {/* Mapa sa karticom „Kako do nas" */}
      <section className="container-x py-20">
        <div className="relative">
          <div
            ref={mapRef}
            className="aspect-[4/5] overflow-hidden rounded-[2rem] bg-muted sm:aspect-[16/9]"
          >
            {consent !== "all" ? (
              // Google mapa postavlja svoje kolačiće, pa se učitava tek uz dozvolu posetioca.
              <div className="grid h-full place-items-center p-6 text-center">
                <div>
                  <p className="mx-auto max-w-sm text-sm text-muted-foreground">
                    Mapa je Google servis koji postavlja svoje kolačiće. Prikazujemo je samo ako to
                    dozvolite.
                  </p>
                  <div className="mt-4 flex flex-col items-center gap-3">
                    <button
                      type="button"
                      onClick={() => setConsent("all")}
                      className={btn({ variant: "spruce", size: "sm" })}
                    >
                      Dozvoli i prikaži mapu
                    </button>
                    <a
                      href={site.mapEmbed.replace("&output=embed", "")}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="text-sm font-semibold link-underline"
                    >
                      Otvori mapu na Google Maps
                    </a>
                  </div>
                </div>
              </div>
            ) : showMap ? (
              <iframe
                title="Mapa — lokacija rasadnika Zlatna Sadnica"
                src={site.mapEmbed}
                loading="lazy"
                referrerPolicy="no-referrer-when-downgrade"
                className="h-full w-full border-0"
              />
            ) : (
              <div className="grid h-full place-items-center text-muted-foreground">
                Mapa se učitava…
              </div>
            )}
          </div>

          {/* Kartica preko mape (desktop) / ispod mape (telefon) */}
          <div className="relative -mt-16 mx-4 rounded-3xl bg-card p-6 shadow-lift ring-1 ring-border sm:mx-8 lg:absolute lg:bottom-8 lg:left-8 lg:m-0 lg:max-w-sm">
            <h2 className="font-serif text-2xl">Kako do rasadnika</h2>
            {/* TODO(vlasnik): opis puta je ostao od ranije — potvrditi da važi za ovaj rasadnik. */}
            <p className="mt-3 text-sm leading-relaxed text-muted-foreground">
              Iz centra Trstenika pratite put ka Kruševcu oko 10 km, pa skrenite u Selo Velika
              Drenova. Rasadnik je uz put, parking je u dvorištu, a ima mesta i za prikolicu.
            </p>
            <a
              href={mapsUrl}
              target="_blank"
              rel="noopener noreferrer"
              className={`${btn({ variant: "spruce", size: "sm" })} mt-5`}
            >
              <Navigation className="h-4 w-4" />
              Navigacija do nas
            </a>
          </div>
        </div>
      </section>
    </>
  );
}

const mapsUrl = site.mapEmbed.replace("&output=embed", "");

function ContactRow({
  href,
  icon: Icon,
  label,
  value,
  primary,
  external,
}: {
  href: string;
  icon: typeof Phone;
  label: string;
  value: string;
  primary?: boolean;
  external?: boolean;
}) {
  return (
    <li>
      <a
        href={href}
        {...(external ? { target: "_blank", rel: "noopener noreferrer" } : {})}
        className="group flex items-center gap-4 py-5"
      >
        <span
          className={
            primary
              ? "grid h-14 w-14 shrink-0 place-items-center rounded-2xl bg-lime text-bark"
              : "grid h-14 w-14 shrink-0 place-items-center rounded-2xl bg-muted text-olive"
          }
        >
          <Icon className="h-6 w-6" aria-hidden="true" />
        </span>
        <span className="min-w-0 flex-1">
          <span className="block text-xs font-bold uppercase tracking-wider text-muted-foreground">
            {label}
          </span>
          <span
            className={
              primary
                ? "block font-serif text-2xl tabular-nums sm:text-3xl"
                : "block break-words text-lg font-semibold"
            }
          >
            {value}
          </span>
        </span>
        <ArrowUpRight className="h-5 w-5 shrink-0 text-muted-foreground transition-transform group-hover:-translate-y-0.5 group-hover:translate-x-0.5 group-hover:text-foreground" />
      </a>
    </li>
  );
}
