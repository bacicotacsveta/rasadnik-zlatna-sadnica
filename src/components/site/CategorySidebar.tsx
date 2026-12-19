import { Link, useRouterState } from "@tanstack/react-router";
import { ChevronDown } from "lucide-react";
import { useEffect, useState } from "react";
import { useCategories, type Category } from "@/lib/catalog";
import { cn } from "@/lib/utils";
import { AllIcon, CategoryIcon, SaleIcon } from "./CategoryIcon";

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
            ? "space-y-1"
            : "divide-y divide-border overflow-hidden rounded-b-2xl border border-t-0 border-border bg-card",
        )}
      >
        <li>
          <Link
            to="/svi-artikli"
            onClick={onNavigate}
            className="flex min-h-12 items-center gap-3 rounded-2xl px-2 py-1.5 font-semibold transition-colors hover:bg-lime/10"
            activeProps={{ className: "bg-spruce text-spruce-foreground hover:bg-spruce" }}
          >
            <AllIcon className="h-10 w-10 shrink-0 rounded-xl! bg-paper! ring-0!" />
            Svi proizvodi
          </Link>
        </li>
        <li>
          <Link
            to="/akcija"
            onClick={onNavigate}
            className="flex min-h-12 items-center gap-3 rounded-2xl bg-plum/8 px-2 py-1.5 font-bold text-plum transition-colors hover:bg-plum/15"
            activeProps={{ className: "bg-plum! text-plum-foreground!" }}
          >
            <span className="grid h-10 w-10 shrink-0 place-items-center rounded-xl bg-plum text-plum-foreground">
              <SaleIcon className="h-5 w-5" />
            </span>
            Proizvodi na akciji
            <span className="ml-auto rounded-full bg-plum px-2 py-0.5 text-[0.6rem] font-extrabold text-plum-foreground">
              AKCIJA
            </span>
          </Link>
        </li>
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
          "flex items-stretch rounded-2xl transition-colors hover:bg-lime/10",
          c.slug === activeSlug && "bg-spruce font-bold text-spruce-foreground hover:bg-spruce",
        )}
      >
        <Link
          to="/sadnice/$kategorija"
          params={{ kategorija: c.slug }}
          onClick={onNavigate}
          className="flex min-h-12 flex-1 items-center gap-3 px-2 py-1.5 font-semibold"
        >
          <CategoryIcon
            slug={c.slug}
            className="h-10 w-10 shrink-0 rounded-xl! bg-paper! ring-0! text-spruce"
          />
          <span className="leading-snug">{c.name}</span>
        </Link>
        {hasChildren && (
          <button
            type="button"
            onClick={() => setOpen((o) => !o)}
            aria-expanded={open}
            aria-controls={panelId}
            aria-label={`${open ? "Sakrij" : "Prikaži"} podkategorije: ${c.name}`}
            className="my-2 mr-2 grid w-9 shrink-0 place-items-center rounded-full bg-lime/15 text-olive transition-colors hover:bg-lime"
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
          <ul className="ml-7 overflow-hidden border-l-2 border-lime/40">
            {c.children.map((s) => (
              <li key={s.id}>
                <Link
                  to="/sadnice/$kategorija"
                  params={{ kategorija: s.slug }}
                  onClick={onNavigate}
                  tabIndex={open ? undefined : -1}
                  className={cn(
                    "flex min-h-10 items-center gap-2.5 py-1.5 pl-4 pr-3 text-[0.85rem] transition-colors hover:text-spruce",
                    s.slug === activeSlug && "font-bold text-spruce",
                  )}
                >
                  <CategoryIcon
                    slug={s.slug}
                    className="h-8 w-8 shrink-0 rounded-lg! bg-paper! ring-0! text-muted-foreground"
                  />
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
