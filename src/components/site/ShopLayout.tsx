import { Link, useRouterState } from "@tanstack/react-router";
import { AnimatePresence, motion } from "framer-motion";
import { ChevronRight, LayoutGrid, Percent, X } from "lucide-react";
import { useEffect, useState, type ReactNode } from "react";
import { createPortal } from "react-dom";
import { useCategories } from "@/lib/catalog";
import { cn } from "@/lib/utils";
import { AllIcon, CategoryIcon } from "./CategoryIcon";
import { CategorySidebar } from "./CategorySidebar";

/**
 * Raspored prodavnice: horizontalna „traka kategorija" ispod headera + sadržaj preko cele širine.
 * Bez bočnog menija — sve kategorije su u fioci (dugme „Sve kategorije").
 */
export function ShopLayout({
  children,
  ribbonBelow = false,
}: {
  children: ReactNode;
  /** true: traka kategorija ide ispod sadržaja (stranica kategorije — prvo naslov i artikli). */
  ribbonBelow?: boolean;
}) {
  if (ribbonBelow)
    return (
      <>
        <div className="container-x py-6 lg:py-10">{children}</div>
        <div className="border-t border-border">
          <CategoryRibbon />
        </div>
      </>
    );
  return (
    <>
      <CategoryRibbon />
      <div className="container-x py-6 lg:py-10">{children}</div>
    </>
  );
}

/** Mreža glavnih kategorija (bez horizontalnog skrola) — sve vidljivo odjednom, aktivna istaknuta. */
function CategoryRibbon() {
  const categories = useCategories();
  const pathname = useRouterState({ select: (st) => st.location.pathname });
  const active = pathname.startsWith("/sadnice/") ? pathname.split("/")[2] : undefined;
  const activeRoot =
    categories.find((c) => c.slug === active || c.children.some((s) => s.slug === active))?.slug;
  const onSale = pathname.startsWith("/akcija");
  const onAll = pathname.startsWith("/svi-artikli");
  const tile =
    "group flex h-full min-h-16 items-center gap-3 rounded-2xl border p-2.5 pr-3 text-left transition-all hover:-translate-y-0.5 hover:shadow-md";

  return (
    <nav aria-label="Kategorije prodavnice" className="border-b border-border bg-paper/60">
      <div className="container-x py-4">
        <ul className="grid grid-cols-2 gap-2 sm:grid-cols-3 lg:grid-cols-4 xl:grid-cols-6">
          <li>
            <Link
              to="/akcija"
              aria-current={onSale ? "page" : undefined}
              className={cn(
                tile,
                "border-plum bg-plum text-plum-foreground",
                onSale && "ring-2 ring-plum ring-offset-2 ring-offset-background",
              )}
            >
              <span className="grid h-11 w-11 shrink-0 place-items-center rounded-xl bg-white/15">
                <Percent className="h-5 w-5" aria-hidden="true" />
              </span>
              <span className="min-w-0">
                <span className="block text-sm font-bold leading-tight">Akcija</span>
                <span className="block text-xs opacity-75">Sadnice na akciji</span>
              </span>
            </Link>
          </li>
          <li>
            <Link
              to="/svi-artikli"
              aria-current={onAll ? "page" : undefined}
              className={cn(
                tile,
                onAll
                  ? "border-spruce bg-spruce text-spruce-foreground"
                  : "border-border bg-card hover:border-lime",
              )}
            >
              <span
                className={cn(
                  "grid h-11 w-11 shrink-0 place-items-center rounded-xl",
                  onAll ? "bg-white/15" : "bg-lime/15 text-olive",
                )}
              >
                <LayoutGrid className="h-5 w-5" aria-hidden="true" />
              </span>
              <span className="min-w-0">
                <span className="block text-sm font-bold leading-tight">Svi proizvodi</span>
                <span className={cn("block text-xs", onAll ? "opacity-75" : "text-muted-foreground")}>
                  {categories.reduce((s, c) => s + c.plantCount, 0)} sadnica
                </span>
              </span>
            </Link>
          </li>
          {categories
            .filter((c) => c.plantCount > 0)
            .map((c) => {
              const on = activeRoot === c.slug;
              return (
                <li key={c.id}>
                  <Link
                    to="/sadnice/$kategorija"
                    params={{ kategorija: c.slug }}
                    aria-current={on ? "page" : undefined}
                    className={cn(
                      tile,
                      on
                        ? "border-indigo bg-indigo text-white"
                        : "border-border bg-card hover:border-lime",
                    )}
                  >
                    <span className="grid h-11 w-11 shrink-0 place-items-center overflow-hidden rounded-xl bg-white">
                      <CategoryIcon
                        slug={c.slug}
                        className="h-full w-full rounded-none! ring-0! text-spruce"
                      />
                    </span>
                    <span className="min-w-0">
                      <span className="line-clamp-2 block text-sm font-bold leading-tight">
                        {c.name}
                      </span>
                      <span
                        className={cn("block text-xs", on ? "text-white/70" : "text-muted-foreground")}
                      >
                        {c.plantCount} sadnica
                      </span>
                    </span>
                  </Link>
                </li>
              );
            })}
        </ul>
      </div>
    </nav>
  );
}

/** Naslov stranice prodavnice: veliki naslov levo, broj/alatke desno, lime podvlaka. */
export function ShopTitle({
  eyebrow,
  title,
  text,
  children,
}: {
  eyebrow?: string;
  title: string;
  text?: string;
  children?: ReactNode;
}) {
  return (
    <header className="mb-8 grid gap-5 lg:grid-cols-[minmax(0,1fr)_auto] lg:items-end">
      <div className="max-w-3xl">
        {eyebrow && (
          <p className="inline-flex rounded-full bg-lime/15 px-3 py-1 text-xs font-extrabold uppercase tracking-[0.16em] text-olive">
            {eyebrow}
          </p>
        )}
        <h1 className="display-2 mt-3">
          {title}
          <span className="text-lime">.</span>
        </h1>
        {text && <p className="mt-3 text-lg text-muted-foreground">{text}</p>}
      </div>
      {children}
    </header>
  );
}

/** Samo na telefonu: dugme „Kategorije" koje otvara meni sa svim kategorijama i podkategorijama. */
export function CategoriesSheet({ compact }: { compact?: boolean }) {
  const [open, setOpen] = useState(false);
  const pathname = useRouterState({ select: (st) => st.location.pathname });

  const [mounted, setMounted] = useState(false);
  useEffect(() => setMounted(true), []);
  useEffect(() => setOpen(false), [pathname]);
  useEffect(() => {
    document.body.style.overflow = open ? "hidden" : "";
    return () => {
      document.body.style.overflow = "";
    };
  }, [open]);

  return (
    <>
      {compact ? (
        <button
          type="button"
          onClick={() => setOpen(true)}
          aria-expanded={open}
          aria-haspopup="dialog"
          className="inline-flex min-h-10 shrink-0 items-center gap-2 rounded-full bg-spruce px-4 text-sm font-bold text-spruce-foreground"
        >
          <LayoutGrid className="h-4 w-4" aria-hidden="true" />
          <span className="hidden sm:inline">Sve kategorije</span>
          <span className="sr-only sm:hidden">Sve kategorije</span>
        </button>
      ) : (
      <button
        type="button"
        onClick={() => setOpen(true)}
        aria-expanded={open}
        aria-haspopup="dialog"
        className="mt-4 flex w-full items-center gap-3 rounded-2xl border border-border bg-card p-2.5 pr-4 text-left shadow-soft transition-colors active:bg-muted lg:hidden"
      >
        <AllIcon className="h-11 w-11 shrink-0 rounded-xl! ring-0!" />
        <span className="min-w-0 flex-1">
          <span className="block text-[15px] font-bold leading-tight">Sve kategorije</span>
          <span className="block text-xs text-muted-foreground">
            Voćne, ukrasne, ruže i još mnogo toga
          </span>
        </span>
        <span className="grid h-8 w-8 shrink-0 place-items-center rounded-full bg-spruce text-spruce-foreground">
          <ChevronRight className="h-4 w-4" aria-hidden="true" />
        </span>
      </button>
      )}
      {mounted &&
        createPortal(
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
                  aria-label="Zatvori kategorije"
                  onClick={() => setOpen(false)}
                  className="absolute inset-0 bg-foreground/40 backdrop-blur-sm"
                />
                <motion.div
                  role="dialog"
                  aria-modal="true"
                  aria-label="Sve kategorije"
                  initial={{ y: "100%" }}
                  animate={{ y: 0 }}
                  exit={{ y: "100%" }}
                  transition={{ duration: 0.35, ease: [0.2, 0.7, 0.2, 1] }}
                  className="absolute inset-x-0 bottom-0 flex max-h-[85vh] flex-col rounded-t-3xl bg-background safe-bottom"
                >
                  <div className="flex items-center justify-between border-b border-border px-5 py-3">
                    <p className="font-serif text-xl">Sve kategorije</p>
                    <button
                      type="button"
                      onClick={() => setOpen(false)}
                      className="grid h-11 w-11 place-items-center rounded-full border border-border"
                      aria-label="Zatvori kategorije"
                    >
                      <X className="h-5 w-5" />
                    </button>
                  </div>
                  <div className="overflow-y-auto p-4">
                    <CategorySidebar bare onNavigate={() => setOpen(false)} />
                  </div>
                </motion.div>
              </motion.div>
            )}
          </AnimatePresence>,
          document.body,
        )}
    </>
  );
}
