import { Link } from "@tanstack/react-router";
import { AnimatePresence, motion } from "framer-motion";
import { ChevronRight, Phone, Plus } from "lucide-react";
import { useState, type ReactNode } from "react";
import { site } from "@/config/site";
import { btn } from "./buttons";
import { Leaf, TreeRings } from "./Ornaments";
import { Reveal } from "./Reveal";
import { cn } from "@/lib/utils";

export function Breadcrumbs({
  items,
}: {
  items: { label: string; to?: string; params?: Record<string, string> }[];
}) {
  return (
    <nav aria-label="Putanja" className="text-sm">
      <ol className="flex flex-wrap items-center gap-1 text-muted-foreground">
        {items.map((it, i) => (
          <li key={i} className="inline-flex items-center gap-1">
            {i > 0 && <ChevronRight className="h-3.5 w-3.5 opacity-60" aria-hidden="true" />}
            {it.to ? (
              // eslint-disable-next-line @typescript-eslint/no-explicit-any
              <Link
                to={it.to as any}
                params={it.params as any}
                className="inline-flex min-h-11 items-center link-underline hover:text-foreground"
              >
                {it.label}
              </Link>
            ) : (
              <span aria-current="page" className="text-foreground">
                {it.label}
              </span>
            )}
          </li>
        ))}
      </ol>
    </nav>
  );
}

export function PageIntro({
  eyebrow,
  title,
  children,
  crumbs,
  aside,
}: {
  eyebrow: string;
  title: ReactNode;
  children?: ReactNode;
  crumbs?: { label: string; to?: string; params?: Record<string, string> }[];
  aside?: ReactNode;
}) {
  return (
    <section className="paper-grain relative overflow-hidden pt-6 sm:pt-8 pb-12 sm:pb-16">
      <TreeRings className="spin-slow absolute -right-40 -top-40 h-[36rem] w-[36rem] text-olive/15" />
      <div className="container-x relative">
        {crumbs && <Breadcrumbs items={crumbs} />}
        <div className="mt-6 grid items-end gap-10 lg:grid-cols-[1.4fr_1fr]">
          <div className="page-enter">
            <p className="eyebrow text-olive">{eyebrow}</p>
            <h1 className="display-1 mt-4">{title}</h1>
          </div>
          {(children || aside) && (
            <div
              className="page-enter text-lg text-muted-foreground"
              style={{ animationDelay: "120ms" }}
            >
              {children}
              {aside}
            </div>
          )}
        </div>
      </div>
    </section>
  );
}

export function CtaBanner({
  title = "Spremni da zasadite svoj vrt? Javite nam se.",
  text = "Pozovite nas. Reći ćemo vam šta je trenutno spremno za sadnju — i šta bi bilo bolje sačekati.",
}: {
  title?: string;
  text?: string;
}) {
  return (
    <section className="container-x section-y">
      <Reveal className="relative overflow-hidden rounded-[2rem] bg-spruce px-6 py-16 text-spruce-foreground sm:px-12 lg:px-20 lg:py-24">
        <TreeRings className="spin-slow absolute -right-24 -bottom-40 h-[32rem] w-[32rem] text-spruce-foreground/10" />
        <Leaf className="sway absolute left-6 top-6 h-24 w-14 text-spruce-foreground/20 sm:left-auto sm:right-[40%]" />
        <div className="relative max-w-3xl">
          <p className="hand text-2xl text-kraft">Od nas do vašeg dvorišta</p>
          <h2 className="display-2 mt-3">{title}</h2>
          <p className="mt-5 max-w-xl text-spruce-foreground/80">{text}</p>
          <div className="mt-8 flex flex-col gap-3 sm:flex-row sm:flex-wrap">
            <a href={site.phoneHref} className={btn({ variant: "amber", size: "lg" })}>
              <Phone className="h-5 w-5" />
              Pozovite nas: {site.phone}
            </a>
            <Link to="/sadnice" className={btn({ variant: "ghostLight", size: "lg" })}>
              Pogledaj ponudu
            </Link>
          </div>
        </div>
      </Reveal>
    </section>
  );
}

export function Accordion({ items }: { items: { q: string; a: string }[] }) {
  const [open, setOpen] = useState<number | null>(0);
  return (
    <div className="divide-y divide-border border-y border-border">
      {items.map((it, i) => {
        const isOpen = open === i;
        return (
          <div key={it.q}>
            <h3>
              <button
                type="button"
                onClick={() => setOpen(isOpen ? null : i)}
                aria-expanded={isOpen}
                aria-controls={`faq-${i}`}
                id={`faq-h-${i}`}
                className="flex w-full items-center justify-between gap-6 py-6 text-left font-serif text-[clamp(1.15rem,1rem+0.6vw,1.5rem)]"
              >
                {it.q}
                <span
                  className={cn(
                    "grid h-10 w-10 shrink-0 place-items-center rounded-full border border-border transition-transform duration-500",
                    isOpen && "rotate-45 bg-amber text-amber-foreground border-amber",
                  )}
                >
                  <Plus className="h-5 w-5" />
                </span>
              </button>
            </h3>
            {/* Odgovor je u DOM-u i bez JS-a (za FAQPage i prerender), animacija je samo poboljšanje. */}
            <AnimatePresence initial={false}>
              {isOpen && (
                <motion.div
                  id={`faq-${i}`}
                  role="region"
                  aria-labelledby={`faq-h-${i}`}
                  initial={{ height: 0, opacity: 0 }}
                  animate={{ height: "auto", opacity: 1 }}
                  exit={{ height: 0, opacity: 0 }}
                  transition={{ duration: 0.4, ease: [0.2, 0.7, 0.2, 1] }}
                  className="overflow-hidden"
                >
                  <p className="max-w-3xl pb-6 text-muted-foreground">{it.a}</p>
                </motion.div>
              )}
            </AnimatePresence>
            {!isOpen && <p className="sr-only">{it.a}</p>}
          </div>
        );
      })}
    </div>
  );
}

export function SectionHead({
  eyebrow,
  title,
  children,
  className,
}: {
  eyebrow: string;
  title: ReactNode;
  children?: ReactNode;
  className?: string;
}) {
  return (
    <Reveal className={cn("max-w-3xl", className)}>
      <p className="eyebrow text-olive">{eyebrow}</p>
      <h2 className="display-2 mt-4">{title}</h2>
      {children && <p className="mt-5 text-lg text-muted-foreground">{children}</p>}
    </Reveal>
  );
}
