import { Link, useRouterState } from "@tanstack/react-router";
import { ChevronDown, ChevronRight } from "lucide-react";
import { useEffect, useState } from "react";
import { useCategories, type Category } from "@/lib/catalog";
import { cn } from "@/lib/utils";

/** Meni kategorija sa padajućim podkategorijama (levo na desktopu, u fioci na telefonu). */
export function CategorySidebar({
  className,
  onNavigate,
  bare,
}: {
  className?: string;
  onNavigate?: (() => void) | undefined;
  /** Bez naslova „Kategorije" — za padajući meni u headeru, gde je naslov samo dugme. */
  bare?: boolean;
}) {
  const categories = useCategories();
  const pathname = useRouterState({ select: (s) => s.location.pathname });
  const activeSlug = pathname.startsWith("/sadnice/") ? pathname.split("/")[2] : undefined;

  return (
    <nav aria-label="Kategorije proizvoda" className={cn("text-sm", className)}>
      {!bare && (
        <p className="rounded-t-2xl bg-spruce px-4 py-3.5 text-xs font-extrabold uppercase tracking-[0.18em] text-spruce-foreground">
          Kategorije
        </p>
      )}
      <ul
        className={cn(
          bare
            ? "space-y-0.5"
            : "space-y-0.5 rounded-b-2xl border border-t-0 border-border bg-card p-2",
        )}
      >
        <li>
          <Link
            to="/svi-artikli"
            onClick={onNavigate}
            className="flex min-h-11 items-center justify-between gap-3 rounded-xl px-3 font-bold transition-colors hover:bg-lime/15"
            activeProps={{ className: "bg-spruce text-spruce-foreground hover:bg-spruce" }}
          >
            Svi proizvodi
            <ChevronRight className="h-4 w-4 opacity-50" aria-hidden="true" />
          </Link>
        </li>
        <li>
          <Link
            to="/akcija"
            onClick={onNavigate}
            className="flex min-h-11 items-center justify-between gap-3 rounded-xl px-3 font-bold text-plum transition-colors hover:bg-plum/10"
            activeProps={{ className: "bg-plum! text-plum-foreground!" }}
          >
            Proizvodi na akciji
            <span className="rounded-full bg-plum px-2 py-0.5 text-[0.6rem] font-extrabold tracking-wider text-plum-foreground">
              AKCIJA
            </span>
          </Link>
        </li>
        <li aria-hidden="true" className="mx-3 my-2 h-px bg-border" />
        {categories.map((c) => (
          <SidebarItem key={c.id} c={c} activeSlug={activeSlug} onNavigate={onNavigate} />
        ))}
      </ul>
    </nav>
  );
}

function SidebarItem({
  c,
  activeSlug,
  onNavigate,
}: {
  c: Category;
  activeSlug: string | undefined;
  onNavigate: (() => void) | undefined;
}) {
  const containsActive = c.slug === activeSlug || c.children.some((x) => x.slug === activeSlug);
  const [open, setOpen] = useState(containsActive);
  useEffect(() => {
    if (containsActive) setOpen(true);
  }, [containsActive]);
  const hasChildren = c.children.length > 0;
  const panelId = `kat-${c.slug}`;

  return (
    <li>
      <div
        className={cn(
          "flex items-stretch rounded-xl transition-colors hover:bg-lime/15",
          c.slug === activeSlug && "bg-spruce text-spruce-foreground hover:bg-spruce",
        )}
      >
        <Link
          to="/sadnice/$kategorija"
          params={{ kategorija: c.slug }}
          onClick={onNavigate}
          className="flex min-h-11 flex-1 items-center gap-3 px-3 py-2"
        >
          <span className="flex-1 font-semibold leading-snug">{c.name}</span>
          {c.plantCount > 0 && (
            <span
              className={cn(
                "text-xs tabular-nums",
                c.slug === activeSlug ? "text-white/70" : "text-muted-foreground",
              )}
            >
              {c.plantCount}
            </span>
          )}
        </Link>
        {hasChildren && (
          <button
            type="button"
            onClick={() => setOpen((o) => !o)}
            aria-expanded={open}
            aria-controls={panelId}
            aria-label={`${open ? "Sakrij" : "Prikaži"} podkategorije: ${c.name}`}
            className="my-1.5 mr-1.5 grid w-8 shrink-0 place-items-center rounded-lg text-olive transition-colors hover:bg-lime/30"
          >
            <ChevronDown className={cn("h-4 w-4 transition-transform", open && "rotate-180")} />
          </button>
        )}
      </div>
      {hasChildren && (
        <div
          id={panelId}
          className={cn(
            "grid transition-[grid-template-rows] duration-300 ease-out",
            open ? "grid-rows-[1fr]" : "grid-rows-[0fr]",
          )}
        >
          <ul className="ml-4 overflow-hidden border-l border-border">
            {c.children.map((s) => (
              <li key={s.id}>
                <Link
                  to="/sadnice/$kategorija"
                  params={{ kategorija: s.slug }}
                  onClick={onNavigate}
                  tabIndex={open ? undefined : -1}
                  className={cn(
                    "-ml-px flex min-h-10 items-center border-l-2 border-transparent py-1.5 pl-4 pr-3 text-[0.85rem] text-muted-foreground transition-colors hover:border-lime hover:text-foreground",
                    s.slug === activeSlug && "border-spruce! font-bold text-spruce!",
                  )}
                >
                  {s.name}
                </Link>
              </li>
            ))}
          </ul>
        </div>
      )}
    </li>
  );
}
