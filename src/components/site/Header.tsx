import { Link, useNavigate, useRouterState } from "@tanstack/react-router";
import { AnimatePresence, motion } from "framer-motion";
import { Menu, Phone, Search, ShoppingBag, Sprout, X } from "lucide-react";
import { useEffect, useRef, useState, type CSSProperties, type FormEvent } from "react";
import { formatPrice } from "@/lib/catalog";
import { useCart } from "@/lib/cart";
import { site } from "@/config/site";
import { MIN_ORDER_TOTAL } from "@/config/shop";
import { mainNav } from "@/site-routes";
import { CategorySidebar } from "./CategorySidebar";
import { Logo } from "./Logo";
import { cn } from "@/lib/utils";

function SearchBox({
  id,
  className,
  onDone,
  autoFocus,
}: {
  id: string;
  className?: string;
  onDone?: () => void;
  autoFocus?: boolean;
}) {
  const navigate = useNavigate();
  const [q, setQ] = useState("");
  const ref = useRef<HTMLInputElement>(null);
  useEffect(() => {
    if (autoFocus) ref.current?.focus();
  }, [autoFocus]);
  const submit = (e: FormEvent) => {
    e.preventDefault();
    const term = q.trim();
    navigate({ to: "/svi-artikli", search: term ? { q: term } : {} });
    onDone?.();
  };
  return (
    <form role="search" onSubmit={submit} className={cn("relative", className)}>
      <label htmlFor={id} className="sr-only">
        Pretraga sadnica
      </label>
      <Search className="pointer-events-none absolute left-5 top-1/2 h-5 w-5 -translate-y-1/2 text-muted-foreground" />
      <input
        ref={ref}
        id={id}
        type="search"
        value={q}
        onChange={(e) => setQ(e.target.value)}
        placeholder="Šta sadite ove sezone? npr. trešnja, ruža, malina…"
        className="h-14 w-full rounded-full border border-input bg-card pl-13 pr-32 text-base outline-none transition-colors focus:border-spruce"
      />
      <button
        type="submit"
        className="absolute right-2 top-2 inline-flex h-10 items-center rounded-full bg-spruce px-5 text-sm font-bold text-spruce-foreground transition-colors hover:bg-olive"
      >
        Traži
      </button>
    </form>
  );
}

function CartButton() {
  const { count, subtotal, setOpen } = useCart();
  return (
    <button
      type="button"
      onClick={() => setOpen(true)}
      className="group relative inline-flex min-h-11 items-center gap-2.5 rounded-full bg-foreground py-1.5 pl-1.5 pr-1.5 text-background transition-colors hover:bg-spruce sm:pr-4"
      aria-label={`Korpa: ${count} kom, ukupno ${formatPrice(subtotal)}`}
    >
      <span className="relative grid h-9 w-9 shrink-0 place-items-center rounded-full bg-lime text-amber-foreground">
        <ShoppingBag className="h-[1.1rem] w-[1.1rem]" />
        {count > 0 && (
          <span className="absolute -right-1 -top-1 grid h-5 min-w-5 place-items-center rounded-full bg-plum px-1 text-[0.65rem] font-bold text-plum-foreground tabular-nums ring-2 ring-foreground group-hover:ring-spruce">
            {count}
          </span>
        )}
      </span>
      <span className="hidden text-sm font-bold tabular-nums sm:block">{formatPrice(subtotal)}</span>
    </button>
  );
}

export function Header() {
  const [open, setOpen] = useState(false);
  const [searchOpen, setSearchOpen] = useState(false);
  const pathname = useRouterState({ select: (s) => s.location.pathname });

  useEffect(() => {
    setOpen(false);
    setSearchOpen(false);
  }, [pathname]);
  useEffect(() => {
    document.body.style.overflow = open ? "hidden" : "";
    return () => {
      document.body.style.overflow = "";
    };
  }, [open]);
  useEffect(() => {
    if (!searchOpen) return;
    const onKey = (e: KeyboardEvent) => e.key === "Escape" && setSearchOpen(false);
    window.addEventListener("keydown", onKey);
    return () => window.removeEventListener("keydown", onKey);
  }, [searchOpen]);

  return (
    <>
      {/* Pokretna lime traka (ticker) sa pogodnostima + telefon u „džepu" desno */}
      <div className="relative flex h-9 items-stretch overflow-hidden bg-lime text-bark">
        <div className="relative flex min-w-0 flex-1 items-center overflow-hidden">
          <div className="ticker flex h-full w-max items-center">
            {[0, 1].map((k) => (
              <ul
                key={k}
                aria-hidden={k === 1 ? "true" : undefined}
                className="flex h-full shrink-0 items-center gap-8 pr-8 text-[0.78rem] leading-none font-bold whitespace-nowrap"
              >
                {[
                  "Kurirom na kućnu adresu u celoj Srbiji",
                  "Plaćate tek kad sadnice stignu",
                  `Poruči već od ${formatPrice(MIN_ORDER_TOTAL)}`,
                  "Garancija na sortu",
                  "Sadnice iz Velike Drenove",
                ].map((t) => (
                  <li key={t} className="flex items-center gap-8">
                    <span>{t}</span>
                    <Sprout className="h-3.5 w-3.5 text-spruce" aria-hidden="true" />
                  </li>
                ))}
              </ul>
            ))}
          </div>
        </div>
        <a
          href={site.phoneHref}
          className="relative z-10 hidden shrink-0 items-center gap-2 bg-spruce pr-5 pl-4 text-xs font-bold text-spruce-foreground sm:inline-flex [clip-path:polygon(12px_0,100%_0,100%_100%,0_100%)]"
        >
          <Phone className="h-3.5 w-3.5 text-lime" aria-hidden="true" />
          Pozovite: {site.phone}
        </a>
      </div>

      {/* Glavna traka: lepi se za vrh, providna sa zamućenjem */}
      <header className="sticky top-0 z-50 border-b border-border/70 bg-background/85 backdrop-blur-xl supports-[backdrop-filter]:bg-background/70">
        <div className="container-x flex h-[4.5rem] items-center gap-3 lg:gap-6">
          <button
            type="button"
            onClick={() => setOpen(true)}
            className="grid h-11 w-11 shrink-0 place-items-center rounded-full border border-border bg-card lg:hidden"
            aria-label="Otvori meni i kategorije"
            aria-expanded={open}
          >
            <Menu className="h-5 w-5" />
          </button>
          <Logo />
          <nav
            aria-label="Glavna navigacija"
            className="mx-auto hidden items-center gap-0.5 rounded-full border border-border bg-card/80 p-1 lg:flex"
          >
            {mainNav.map((n, i) => {
              const sale = "sale" in n && n.sale;
              return (
                <Link
                  key={n.to}
                  to={n.to}
                  activeOptions={{ exact: n.to === "/" }}
                  style={{ "--i": i } as CSSProperties}
                  className={cn(
                    "nav-item-in relative inline-flex min-h-10 items-center gap-1.5 whitespace-nowrap rounded-full px-3.5 text-[0.84rem] font-semibold transition-colors xl:px-4",
                    sale ? "text-plum" : "text-foreground/75 hover:text-foreground",
                  )}
                  activeProps={{ className: "!text-spruce-foreground" }}
                >
                  {({ isActive }) => (
                    <>
                      {isActive && (
                        <motion.span
                          layoutId="nav-pill"
                          aria-hidden="true"
                          className="absolute inset-0 rounded-full bg-spruce"
                          transition={{ type: "spring", stiffness: 380, damping: 32 }}
                        />
                      )}
                      <span className="relative">{n.label === "Proizvodi na akciji" ? "Akcija" : n.label}</span>
                      {sale && !isActive && (
                        <span className="relative h-1.5 w-1.5 animate-pulse rounded-full bg-plum" />
                      )}
                    </>
                  )}
                </Link>
              );
            })}
          </nav>
          <div className="ml-auto flex items-center gap-2 lg:ml-0">
            <button
              type="button"
              onClick={() => setSearchOpen((v) => !v)}
              className="hidden h-11 w-11 place-items-center rounded-full border border-border bg-card transition-colors hover:border-spruce sm:grid"
              aria-label="Pretraga"
              aria-expanded={searchOpen}
            >
              {searchOpen ? <X className="h-5 w-5" /> : <Search className="h-5 w-5" />}
            </button>
            <CartButton />
          </div>
        </div>

        {/* Pretraga se otvara ispod trake */}
        <AnimatePresence>
          {searchOpen && (
            <motion.div
              initial={{ height: 0, opacity: 0 }}
              animate={{ height: "auto", opacity: 1 }}
              exit={{ height: 0, opacity: 0 }}
              transition={{ duration: 0.25, ease: [0.2, 0.7, 0.2, 1] }}
              className="overflow-hidden border-t border-border/70"
            >
              <div className="container-x py-4">
                <SearchBox
                  id="pretraga-h"
                  autoFocus
                  onDone={() => setSearchOpen(false)}
                  className="mx-auto max-w-3xl"
                />
              </div>
            </motion.div>
          )}
        </AnimatePresence>
      </header>

      {/* Mobilni meni: kategorije + stranice */}
      <AnimatePresence>
        {open && (
          <motion.div
            className="fixed inset-0 z-[60] lg:hidden"
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
          >
            <button
              type="button"
              aria-label="Zatvori meni"
              onClick={() => setOpen(false)}
              className="absolute inset-0 bg-bark/50 backdrop-blur-sm"
            />
            <motion.div
              role="dialog"
              aria-modal="true"
              aria-label="Meni"
              initial={{ x: "-100%" }}
              animate={{ x: 0 }}
              exit={{ x: "-100%" }}
              transition={{ duration: 0.35, ease: [0.2, 0.7, 0.2, 1] }}
              className="absolute inset-y-0 left-0 flex w-[min(22rem,88vw)] flex-col overflow-y-auto rounded-r-[2rem] bg-background safe-bottom"
            >
              <div className="flex items-center justify-between border-b border-border px-4 py-3">
                <Logo />
                <button
                  type="button"
                  onClick={() => setOpen(false)}
                  className="grid h-11 w-11 place-items-center rounded-full border border-border"
                  aria-label="Zatvori meni"
                >
                  <X className="h-5 w-5" />
                </button>
              </div>
              <div className="p-4">
                <SearchBox id="pretraga-m" onDone={() => setOpen(false)} className="mb-4" />
                <ul className="flex flex-wrap gap-2">
                  {mainNav.map((n) => (
                    <li key={n.to}>
                      <Link
                        to={n.to}
                        onClick={() => setOpen(false)}
                        className={cn(
                          "inline-flex min-h-10 items-center rounded-full border border-border bg-card px-4 text-sm font-semibold transition-colors",
                          "sale" in n && n.sale && "border-plum bg-plum text-plum-foreground",
                        )}
                        activeOptions={{ exact: n.to === "/" }}
                        activeProps={{ className: "!border-spruce !bg-spruce !text-spruce-foreground" }}
                      >
                        {n.label}
                      </Link>
                    </li>
                  ))}
                </ul>
                <div className="mt-6 flex items-center gap-3 px-1">
                  <span className="grid h-8 w-8 place-items-center rounded-full bg-lime/20 text-olive">
                    <Sprout className="h-4 w-4" />
                  </span>
                  <p className="font-serif text-lg font-bold">Kategorije</p>
                  <span className="h-px flex-1 bg-border" aria-hidden="true" />
                </div>
                <div className="mt-3">
                  <CategorySidebar bare onNavigate={() => setOpen(false)} />
                </div>
                <a
                  href={site.phoneHref}
                  className="mt-5 flex items-center gap-3 rounded-3xl bg-indigo p-4 text-white"
                >
                  <span className="grid h-11 w-11 shrink-0 place-items-center rounded-full bg-lime text-bark">
                    <Phone className="h-5 w-5" />
                  </span>
                  <span>
                    <span className="block text-xs text-white/70">Savet ili porudžbina</span>
                    <span className="block font-serif text-lg font-bold">{site.phone}</span>
                  </span>
                </a>
              </div>
            </motion.div>
          </motion.div>
        )}
      </AnimatePresence>
    </>
  );
}
