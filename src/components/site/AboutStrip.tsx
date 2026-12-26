import { Link } from "@tanstack/react-router";
import { ArrowRight, MapPin, Phone } from "lucide-react";
import { site } from "@/config/site";

/**
 * Kratak tekst o rasadniku — prikazuje se na svakoj stranici, iznad footera.
 * Raspored: levo zeleni „pečat" sa mestom rasadnika, desno tekst i dve akcije.
 */
export function AboutStrip() {
  return (
    <section aria-labelledby="o-rasadniku" className="container-x mt-16">
      <div className="grid overflow-hidden rounded-[2rem] bg-bark text-white lg:grid-cols-[18rem_1fr]">
        <div className="flex flex-col justify-between gap-6 bg-spruce p-6 sm:p-8">
          <p className="text-xs font-bold uppercase tracking-[0.2em] text-lime">Rasadnik</p>
          <div>
            <p className="font-serif text-3xl leading-tight">Velika Drenova</p>
            <p className="mt-2 flex items-center gap-1.5 text-sm text-white/70">
              <MapPin className="h-4 w-4 text-lime" aria-hidden="true" />
              kod Trstenika, Srbija
            </p>
          </div>
        </div>

        <div className="p-6 sm:p-8 lg:p-10">
          <h2 id="o-rasadniku" className="font-serif text-2xl text-lime sm:text-3xl">
            Ko stoji iza Zlatne Sadnice?
          </h2>
          <p className="mt-3 max-w-3xl leading-relaxed text-white/80">{site.about}</p>
          <div className="mt-6 flex flex-wrap items-center gap-3">
            <Link
              to="/o-nama"
              className="inline-flex min-h-11 items-center gap-2 rounded-full bg-lime px-5 text-sm font-bold text-bark transition-colors hover:bg-white"
            >
              Upoznajte nas
              <ArrowRight className="h-4 w-4" />
            </Link>
            <a
              href={site.phoneHref}
              className="inline-flex min-h-11 items-center gap-2 rounded-full px-4 text-sm font-bold text-white ring-1 ring-white/25 transition-colors hover:bg-white/10"
            >
              <Phone className="h-4 w-4 text-lime" aria-hidden="true" />
              {site.phone}
            </a>
          </div>
        </div>
      </div>
    </section>
  );
}
