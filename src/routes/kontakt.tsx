import { createFileRoute } from "@tanstack/react-router";
import { Clock, Mail, MapPin, Phone } from "lucide-react";
import { useEffect, useRef, useState } from "react";
import { setConsent, useConsent } from "@/lib/consent";
import { site } from "@/config/site";
import { pageHead, breadcrumbLd, webPageLd, STORE_ID } from "@/lib/seo";
import { PageIntro } from "@/components/site/Blocks";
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
      <PageIntro
        eyebrow="Kontakt"
        title={
          <>
            Pozovite nas, <span className="hand text-olive">tu smo</span>
          </>
        }
        crumbs={[{ label: "Početna", to: "/" }, { label: "Kontakt" }]}
      >
        <p>
          Najbrže ćete nas dobiti telefonom. Pozovite za cene, savet oko sadnje ili porudžbinu — ili
          svratite u rasadnik u Velikoj Drenovi kod Trstenika.
        </p>
      </PageIntro>

      <section className="container-x grid gap-6 pb-20 lg:grid-cols-[1.6fr_1fr]">
        <div className="rounded-[2rem] bg-spruce px-6 py-12 text-center text-spruce-foreground sm:px-10 sm:py-16">
          <p className="eyebrow text-lime">Broj telefona</p>
          <a
            href={site.phoneHref}
            className="mt-4 block font-serif text-[clamp(2.75rem,11vw,6rem)] font-bold leading-none tracking-tight whitespace-nowrap hover:text-lime"
          >
            {site.phone}
          </a>
          <p className="mx-auto mt-5 max-w-md text-spruce-foreground/80">
            Dodirnite broj ili dugme da nas pozovete.
          </p>
          <a href={site.phoneHref} className={`${btn({ variant: "amber", size: "lg" })} mt-8`}>
            <Phone className="h-5 w-5" />
            Pozovi odmah
          </a>
        </div>

        <div className="space-y-6">
          <div className="rounded-2xl border border-border bg-card p-6">
            <p className="flex items-center gap-2 font-semibold">
              <Mail className="h-5 w-5 text-amber" />
              Email
            </p>
            <a
              href={`mailto:${site.email}`}
              className="mt-3 inline-block break-all text-sm font-semibold link-underline"
            >
              {site.email}
            </a>
          </div>
          <div className="rounded-2xl border border-border bg-card p-6">
            <p className="flex items-center gap-2 font-semibold">
              <Clock className="h-5 w-5 text-amber" />
              Radno vreme
            </p>
            <dl className="mt-3 space-y-1 text-sm">
              {site.hours.map((h) => (
                <div key={h.days} className="flex justify-between gap-4">
                  <dt className="text-muted-foreground">{h.days}</dt>
                  <dd className="font-semibold">{h.time}</dd>
                </div>
              ))}
            </dl>
          </div>
          <div className="rounded-2xl border border-border bg-card p-6">
            <p className="flex items-center gap-2 font-semibold">
              <MapPin className="h-5 w-5 text-amber" />
              Adresa
            </p>
            <p className="mt-3 text-sm text-muted-foreground">
              {site.address.street}, {site.address.postalCode} {site.address.city}
            </p>
          </div>
        </div>
      </section>

      <section className="container-x grid gap-10 pb-24 lg:grid-cols-[1fr_1.6fr]">
        <div>
          <h2 className="display-2">Dođite u rasadnik</h2>
          <p className="mt-4 flex items-start gap-2 text-lg">
            <MapPin className="mt-1 h-5 w-5 shrink-0 text-amber" />
            {site.address.street}, {site.address.postalCode} {site.address.city}
          </p>
          <p className="mt-2 flex items-start gap-2 text-lg">
            <Clock className="mt-1 h-5 w-5 shrink-0 text-amber" />
            {site.hours.map((h) => `${h.days}: ${h.time}`).join(" · ")}
          </p>
          {/* TODO(vlasnik): opis puta je ostao od ranije — potvrditi da važi za ovaj rasadnik. */}
          <p className="mt-4 text-muted-foreground">
            Iz centra Trstenika pratite put ka Kruševcu oko 10 km, pa skrenite u Selo Velika
            Drenova. Rasadnik je uz put, parking je u dvorištu, a ima mesta i za prikolicu.
          </p>
          <p className="mt-4 text-muted-foreground">
            Pre dolaska nas pozovite na{" "}
            <a href={site.phoneHref} className="font-semibold text-foreground link-underline">
              {site.phone}
            </a>{" "}
            da proverimo da li je sadnica koju tražite spremna.
          </p>
        </div>
        <div ref={mapRef} className="aspect-[16/10] overflow-hidden rounded-[2rem] bg-muted">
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
      </section>
    </>
  );
}
