import { Link, useRouterState } from "@tanstack/react-router";
import { AnimatePresence, motion } from "framer-motion";
import { ArrowRight, BadgePercent, Shovel, Sparkles, Truck, X } from "lucide-react";
import { useEffect, useState } from "react";
import { useConsent } from "@/lib/consent";
import { btn } from "./buttons";
import { cn } from "@/lib/utils";

// Promo poruke; prikazuje se najviše jedna po poseti.
const promos = [
  {
    icon: BadgePercent,
    label: "Akcija",
    title: "Sadnice na akciji",
    text: "Odabrane sadnice su na popustu dok traju zalihe.",
    to: "/akcija",
    cta: "Pogledaj akcije",
    tile: "bg-plum text-plum-foreground",
    bar: "bg-plum",
  },
  {
    icon: Sparkles,
    label: "Ponuda",
    title: "Cela ponuda na jednom mestu",
    text: "Voće, loza, ruže i ukrasno bilje iz svih kategorija.",
    to: "/svi-artikli",
    cta: "Svi proizvodi",
    tile: "bg-spruce text-spruce-foreground",
    bar: "bg-spruce",
  },
  {
    icon: Truck,
    label: "Dostava",
    title: "Šaljemo širom Srbije",
    text: "Kurirskom službom na vašu adresu, plaćanje pouzećem.",
    to: "/informacije-o-dostavi",
    cta: "Informacije o dostavi",
    tile: "bg-amber text-amber-foreground",
    bar: "bg-amber",
  },
  {
    icon: Shovel,
    label: "Savet",
    title: "Ne znate koju sortu?",
    text: "Pozovite nas — predložićemo sorte i oprašivače za vaše dvorište.",
    to: "/kontakt",
    cta: "Kontakt",
    tile: "bg-bark text-bark-foreground",
    bar: "bg-lime",
  },
] as const;

const SESSION_KEY = "zlatna-promo-v2"; // prikazano u ovoj poseti
const START_KEY = "zlatna-promo-start"; // početak posete
const UNTIL_KEY = "zlatna-promo-until"; // ne prikazuj pre ovog trenutka
const MIN_TIME_ON_SITE = 20_000;
const DAY = 86_400_000;
const COOLDOWN_SHOWN = 3 * DAY;
const COOLDOWN_CLOSED = 7 * DAY;

function snooze(ms: number) {
  try {
    localStorage.setItem(UNTIL_KEY, String(Date.now() + ms));
  } catch {
    /* privatni režim */
  }
}

/**
 * Promo obaveštenje u uglu ekrana. Da ne smeta: najviše jednom po poseti, tek posle 20 s
 * na sajtu i skrolovanja, ne dok je otvoreno obaveštenje o kolačićima, i ne ponovo 3 dana
 * (7 dana ako ga posetilac sam zatvori). Ne prikazuje se u korpi i plaćanju.
 */
export function ScrollPopup() {
  const pathname = useRouterState({ select: (s) => s.location.pathname });
  const consent = useConsent();
  const [promo, setPromo] = useState<(typeof promos)[number] | null>(null);
  const [timed, setTimed] = useState(true);
  const blocked = ["/korpa", "/placanje", "/hvala"].includes(pathname) || consent === null;

  useEffect(() => {
    setPromo(null);
    if (blocked) return;
    let start = Date.now();
    try {
      if (sessionStorage.getItem(SESSION_KEY)) return;
      if (Number(localStorage.getItem(UNTIL_KEY) ?? 0) > Date.now()) return;
      const saved = Number(sessionStorage.getItem(START_KEY));
      if (saved) start = saved;
      else sessionStorage.setItem(START_KEY, String(start));
    } catch {
      /* privatni režim: prikazuje se najviše jednom po učitanoj stranici */
    }
    const threshold = window.innerHeight * 0.6;
    let timer: number | undefined;
    const onScroll = () => {
      if (window.scrollY < threshold) return;
      window.removeEventListener("scroll", onScroll);
      const wait = Math.max(1500, MIN_TIME_ON_SITE - (Date.now() - start));
      timer = window.setTimeout(() => {
        const candidates = promos.filter((p) => p.to !== pathname);
        // Bez animacija nema ni odbrojavanja: obaveštenje ostaje dok se ne zatvori.
        setTimed(!window.matchMedia("(prefers-reduced-motion: reduce)").matches);
        setPromo(candidates[Math.floor(Math.random() * candidates.length)] ?? null);
        try {
          sessionStorage.setItem(SESSION_KEY, "1");
        } catch {
          /* ignore */
        }
        snooze(COOLDOWN_SHOWN);
      }, wait);
    };
    window.addEventListener("scroll", onScroll, { passive: true });
    return () => {
      window.removeEventListener("scroll", onScroll);
      window.clearTimeout(timer);
    };
  }, [pathname, blocked]);

  const dismiss = () => {
    snooze(COOLDOWN_CLOSED);
    setPromo(null);
  };

  return (
    <AnimatePresence>
      {promo && (
        <motion.aside
          role="status"
          aria-live="polite"
          initial={{ opacity: 0, y: 40, scale: 0.96 }}
          animate={{ opacity: 1, y: 0, scale: 1 }}
          exit={{ opacity: 0, y: 24, scale: 0.98, transition: { duration: 0.2 } }}
          transition={{ type: "spring", stiffness: 280, damping: 26 }}
          className="popup fixed inset-x-3 bottom-3 z-[55] overflow-hidden rounded-[1.75rem] bg-card text-card-foreground shadow-lift ring-1 ring-black/5 sm:inset-x-auto sm:bottom-6 sm:left-6 sm:w-[22rem]"
        >
          {/* Obojeno zaglavlje sa velikom ikonicom u pozadini. */}
          <div className={cn("relative overflow-hidden px-5 pb-5 pt-4", promo.tile)}>
            <promo.icon
              aria-hidden="true"
              className="pointer-events-none absolute -right-5 -top-4 h-32 w-32 rotate-12 opacity-15"
            />
            <div className="relative flex items-center justify-between">
              <span className="inline-flex items-center gap-1.5 rounded-full bg-white/15 px-3 py-1 text-[0.7rem] font-semibold uppercase tracking-wider backdrop-blur-sm">
                <promo.icon className="h-3.5 w-3.5" aria-hidden="true" />
                {promo.label}
              </span>
              <button
                type="button"
                onClick={dismiss}
                aria-label="Zatvori obaveštenje"
                className="-mr-2 grid h-10 w-10 place-items-center rounded-full transition-colors hover:bg-white/15"
              >
                <X className="h-4 w-4" />
              </button>
            </div>
            <motion.p
              initial={{ opacity: 0, y: 8 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ delay: 0.12, duration: 0.3 }}
              className="relative mt-3 font-serif text-2xl leading-tight"
            >
              {promo.title}
            </motion.p>
          </div>

          <div className="p-5">
            <p className="text-sm leading-relaxed text-muted-foreground">{promo.text}</p>
            <div className="mt-4 flex items-center gap-2">
              <Link
                to={promo.to}
                onClick={() => setPromo(null)}
                className={cn(btn({ variant: "spruce", size: "sm" }), "flex-1 justify-center")}
              >
                {promo.cta}
                <ArrowRight className="h-4 w-4 transition-transform group-hover/btn:translate-x-0.5" />
              </Link>
              <button
                type="button"
                onClick={dismiss}
                className="rounded-full px-4 py-2 text-sm font-medium text-muted-foreground transition-colors hover:bg-muted hover:text-foreground"
              >
                Ne sada
              </button>
            </div>
          </div>
          {timed && (
            <span
              aria-hidden="true"
              onAnimationEnd={() => setPromo(null)}
              className={cn("popup-timer block h-1 w-full opacity-70", promo.bar)}
            />
          )}
        </motion.aside>
      )}
    </AnimatePresence>
  );
}
