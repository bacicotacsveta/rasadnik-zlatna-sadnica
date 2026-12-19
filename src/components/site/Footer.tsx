import { Link } from "@tanstack/react-router";
import { ArrowUpRight, Clock, Globe, Mail, MapPin, Phone, ShieldCheck, Sprout, Truck } from "lucide-react";
import { useCategories } from "@/lib/catalog";
import { site } from "@/config/site";
import { LogoMark } from "./Logo";

/** Veliki poziv na razgovor iznad footera. */
function CallCard() {
  return (
    <section
      aria-labelledby="savet-naslov"
      className="relative overflow-hidden rounded-[2.5rem] bg-lime px-6 py-10 text-amber-foreground sm:px-10 sm:py-14 lg:px-16"
    >
      <svg
        aria-hidden="true"
        viewBox="0 0 200 200"
        className="pointer-events-none absolute -right-10 -top-16 h-72 w-72 text-olive/15 sm:h-96 sm:w-96"
      >
        <path
          fill="currentColor"
          d="M100 190V92c-6-38-34-60-74-62 0 40 28 66 74 62Zm0-30c4-50 36-80 86-82-1 52-36 84-86 82Z"
        />
      </svg>
      <div className="relative grid items-end gap-8 lg:grid-cols-[1.4fr_1fr]">
        <div>
          <p className="eyebrow text-olive">Besplatan savet pre kupovine</p>
          <h2
            id="savet-naslov"
            className="mt-3 font-serif text-[clamp(1.9rem,1.2rem+2.8vw,3.4rem)] font-bold leading-[1.02] tracking-[-0.04em]"
          >
            Niste sigurni koju sortu da posadite? Pitajte kalemara.
          </h2>
          <p className="mt-4 max-w-xl text-[0.98rem] text-amber-foreground/80">
            Recite nam kakvo je zemljište, koliko imate mesta i šta volite da berete — predložićemo
            sorte i oprašivače koji će vam stvarno roditi.
          </p>
        </div>
        <div className="flex flex-col gap-3 sm:flex-row lg:flex-col lg:items-end">
          <a
            href={site.phoneHref}
            className="inline-flex min-h-14 items-center justify-center gap-2 rounded-full bg-foreground px-7 text-lg font-bold text-background transition-colors hover:bg-bark"
          >
            <Phone className="h-5 w-5" /> {site.phone}
          </a>
          <Link
            to="/kontakt"
            className="inline-flex min-h-14 items-center justify-center gap-2 rounded-full border-2 border-foreground/80 px-7 font-bold transition-colors hover:bg-foreground hover:text-background"
          >
            Pišite nam <ArrowUpRight className="h-4 w-4" />
          </Link>
        </div>
      </div>
    </section>
  );
}

export function Footer() {
  const categories = useCategories();
  const socialLinks = (
    [
      ["Facebook", site.social.facebook],
      ["Instagram", site.social.instagram],
      ["YouTube", site.social.youtube],
      ["Google profil", site.social.googleBusiness],
    ] as [string, string][]
  ).filter(([, href]) => !!href);
  const perks = [
    { icon: Truck, title: "Dostava širom Srbije", text: "Kurirskom službom, do 5 radnih dana" },
    { icon: ShieldCheck, title: "Plaćanje pouzećem", text: "Plaćate tek kad sadnice stignu" },
    { icon: Sprout, title: "Iz Velike Drenove", text: "Kalemljeno u kraju sa vekovnom tradicijom" },
    { icon: Phone, title: "Stručan savet", text: `Pozovite: ${site.phone}` },
  ];
  return (
    <footer className="mt-20">
      <div className="container-x">
        <ul className="grid grid-cols-2 gap-3 lg:grid-cols-4">
          {perks.map(({ icon: Icon, title, text }) => (
            <li
              key={title}
              className="flex items-start gap-3 rounded-3xl border border-border bg-card p-4 sm:p-5"
            >
              <span className="grid h-11 w-11 shrink-0 place-items-center rounded-2xl bg-secondary text-olive">
                <Icon className="h-5 w-5" />
              </span>
              <span>
                <span className="block text-sm font-bold">{title}</span>
                <span className="block text-xs text-muted-foreground">{text}</span>
              </span>
            </li>
          ))}
        </ul>
        <div className="mt-6">
          <CallCard />
        </div>
      </div>

      <div className="relative mt-6 overflow-hidden rounded-t-[2.5rem] bg-bark pb-28 text-bark-foreground lg:pb-10">
        <div className="container-x grid gap-x-10 gap-y-12 pt-16 sm:grid-cols-2 lg:grid-cols-[1.3fr_1.2fr_1fr_1fr]">
          <div>
            <Link to="/" className="flex items-center gap-3">
              <LogoMark />
              <p className="min-w-0 font-serif text-2xl font-bold leading-tight tracking-tight">
                Zlatna Sadnica
              </p>
            </Link>
            <p className="mt-5 max-w-sm text-sm text-bark-foreground/70">{site.description}</p>
            {socialLinks.length > 0 && (
              <ul className="mt-6 flex flex-wrap gap-x-4 gap-y-2 text-sm">
                {socialLinks.map(([label, href]) => (
                  <li key={label}>
                    <a
                      href={href}
                      className="inline-flex min-h-11 items-center gap-2 font-semibold link-underline"
                      rel="noopener"
                      target="_blank"
                    >
                      <Globe className="h-4 w-4 text-lime" aria-hidden="true" />
                      {label}
                    </a>
                  </li>
                ))}
              </ul>
            )}
          </div>

          <div>
            <h2 className="eyebrow text-lime">Kategorije</h2>
            <ul className="mt-4 grid gap-0.5 text-sm">
              {categories.map((c) => (
                <li key={c.slug}>
                  <Link
                    to="/sadnice/$kategorija"
                    params={{ kategorija: c.slug }}
                    className="inline-flex min-h-9 items-center link-underline"
                  >
                    {c.name}
                  </Link>
                </li>
              ))}
            </ul>
          </div>

          <div>
            <h2 className="eyebrow text-lime">Kupovina</h2>
            <ul className="mt-4 grid gap-0.5 text-sm">
              {(
                [
                  ["/sadnice", "Sve kategorije"],
                  ["/svi-artikli", "Online prodavnica"],
                  ["/akcija", "Sadnice na akciji"],
                  ["/informacije-o-dostavi", "Informacije o dostavi"],
                  ["/povracaj", "Povraćaj i reklamacije"],
                  ["/uslovi-koriscenja", "Uslovi kupovine"],
                  ["/saveti", "Saveti za sadnju"],
                  ["/o-nama", "O nama"],
                  ["/kontakt", "Kontakt"],
                ] as const
              ).map(([to, label]) => (
                <li key={to}>
                  <Link to={to} className="inline-flex min-h-9 items-center link-underline">
                    {label}
                  </Link>
                </li>
              ))}
            </ul>
          </div>

          <div>
            <h2 className="eyebrow text-lime">Kontakt</h2>
            <ul className="mt-4 space-y-3 text-sm">
              <li>
                <a href={site.phoneHref} className="inline-flex min-h-11 items-center gap-2 text-lg font-bold">
                  <Phone className="h-4 w-4 text-lime" />
                  {site.phone}
                </a>
              </li>
              <li>
                <a
                  href={`mailto:${site.email}`}
                  className="inline-flex min-h-9 items-center gap-2 break-all link-underline"
                >
                  <Mail className="h-4 w-4 shrink-0 text-lime" />
                  {site.email}
                </a>
              </li>
              <li className="flex items-start gap-2">
                <MapPin className="mt-0.5 h-4 w-4 shrink-0 text-lime" />
                {site.address.street}, {site.address.postalCode} {site.address.city}
              </li>
              {site.hours.map((h) => (
                <li key={h.days} className="flex items-start gap-2">
                  <Clock className="mt-0.5 h-4 w-4 shrink-0 text-lime" />
                  <span>
                    <span className="text-bark-foreground/60">{h.days}:</span>{" "}
                    <span className="font-semibold">{h.time}</span>
                  </span>
                </li>
              ))}
            </ul>
          </div>
        </div>

        {/* Veliki natpis */}
        <p
          aria-hidden="true"
          className="container-x mt-14 select-none font-serif text-[clamp(3rem,13vw,11rem)] font-extrabold leading-[0.8] tracking-[-0.06em] text-bark-foreground/[0.07]"
        >
          zlatna sadnica
        </p>

        <div className="container-x mt-8 flex flex-col gap-3 border-t border-bark-foreground/15 pt-6 text-xs text-bark-foreground/60 sm:flex-row sm:justify-between">
          <p>© {new Date().getFullYear()} Rasadnik Zlatna Sadnica. Sva prava zadržana.</p>
          <p className="flex flex-wrap gap-x-4 gap-y-2">
            <Link to="/uslovi-koriscenja" className="link-underline">
              Uslovi korišćenja
            </Link>
            <Link to="/politika-privatnosti" className="link-underline">
              Politika privatnosti
            </Link>
            <Link to="/politika-kolacica" className="link-underline">
              Politika kolačića
            </Link>
          </p>
        </div>

        <div className="container-x mt-6 flex justify-center pb-2">
          <a
            href={site.agency.url}
            target="_blank"
            rel="noopener"
            className="group inline-flex min-h-11 items-center gap-3 rounded-full border border-lime/40 bg-bark-foreground/5 py-2 pr-5 pl-2 text-sm text-bark-foreground shadow-[0_0_30px_-8px_var(--lime)] transition-all hover:-translate-y-0.5 hover:border-lime hover:bg-lime/10 hover:shadow-[0_0_40px_-6px_var(--lime)] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-lime"
          >
            <span className="grid h-8 w-8 place-items-center rounded-full bg-lime font-serif text-base font-extrabold text-bark">
              V
            </span>
            <span className="text-bark-foreground/75">Izrada sajta:</span>
            <span className="font-serif text-lg font-extrabold tracking-tight text-lime">
              {site.agency.name}
            </span>
            <span aria-hidden="true" className="text-lime transition-transform group-hover:translate-x-1">
              →
            </span>
            <span className="sr-only"> (otvara se u novom prozoru)</span>
          </a>
        </div>
      </div>
    </footer>
  );
}
