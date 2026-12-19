import { createFileRoute } from "@tanstack/react-router";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { ChevronDown, Pencil, Plus, Trash2 } from "lucide-react";
import { useState, type ReactNode } from "react";
import {
  categoryLabel,
  deleteSubcategory,
  leafCategories,
  listCategories,
  listPlants,
  type AdminCategory,
  type AdminPlant,
} from "@/lib/admin-catalog";
import {
  AlertDialog,
  AlertDialogAction,
  AlertDialogCancel,
  AlertDialogContent,
  AlertDialogDescription,
  AlertDialogFooter,
  AlertDialogHeader,
  AlertDialogTitle,
} from "@/components/ui/alert-dialog";
import { discountPercent, isOnSale } from "@/lib/catalog";
import { CategoryForm } from "@/components/admin/CategoryForm";
import { PlantForm } from "@/components/admin/PlantForm";
import { SubcategoryForm } from "@/components/admin/SubcategoryForm";
import { btn } from "@/components/site/buttons";
import { CategoryIcon } from "@/components/site/CategoryIcon";
import {
  Sheet,
  SheetContent,
  SheetDescription,
  SheetHeader,
  SheetTitle,
} from "@/components/ui/sheet";
import { cn } from "@/lib/utils";

export const Route = createFileRoute("/admin/kategorije")({
  component: AdminKategorije,
});

const CATEGORIES_KEY = ["admin", "categories"];

function AdminKategorije() {
  const queryClient = useQueryClient();
  const categories = useQuery({ queryKey: CATEGORIES_KEY, queryFn: listCategories });
  const [editing, setEditing] = useState<AdminCategory | null>(null);
  const [deleting, setDeleting] = useState<AdminCategory | null>(null);
  const [deleteError, setDeleteError] = useState<string | null>(null);
  const [adding, setAdding] = useState<
    | { kind: "main" }
    | { kind: "sub"; parent: AdminCategory }
    | { kind: "plant"; category: AdminCategory }
    | null
  >(null);
  const list = categories.data ?? [];
  const plants = useQuery({ queryKey: ["admin", "plants"], queryFn: listPlants });
  const [expanded, setExpanded] = useState<Set<string>>(new Set());
  const toggle = (id: string) =>
    setExpanded((prev) => {
      const next = new Set(prev);
      if (next.has(id)) next.delete(id);
      else next.add(id);
      return next;
    });
  /** Sadnice u kategoriji; za glavnu kategoriju i sve iz njenih podkategorija. */
  const plantsIn = (c: AdminCategory): AdminPlant[] => {
    const ids = new Set([c.id, ...list.filter((x) => x.parent_id === c.id).map((x) => x.id)]);
    return (plants.data ?? [])
      .filter((p) => ids.has(p.category_id))
      .sort((a, b) => a.name.localeCompare(b.name, "sr"));
  };

  const isLeaf = (c: AdminCategory) => leafCategories(list).some((x) => x.id === c.id);
  const categoryRow = (c: AdminCategory, compact: boolean) => (
    <div
      className={cn(
        "flex gap-3",
        compact ? "items-center p-3" : "flex-col gap-4 p-4 sm:flex-row sm:items-center",
      )}
    >
      <div
        className={cn(
          "grid shrink-0 place-items-center rounded-xl bg-muted/50",
          compact ? "h-12 w-12" : "h-20 w-20",
        )}
      >
        <CategoryIcon
          slug={c.slug}
          className={cn(
            "rounded-xl! bg-transparent! text-spruce ring-0!",
            compact ? "h-10 w-10" : "h-16 w-16",
          )}
        />
      </div>
      <div className="min-w-0 flex-1">
        <p className={cn("font-medium", compact && "truncate text-sm")}>{c.name}</p>
        {!compact && (
          <p className="line-clamp-2 text-sm text-muted-foreground">
            {c.description || "Bez opisa"}
          </p>
        )}
      </div>
      <div className={cn("flex shrink-0 flex-wrap gap-2", !compact && "self-start sm:self-center")}>
        {!c.parent_id && (
          <button
            type="button"
            onClick={() => setAdding({ kind: "sub", parent: c })}
            className={btn({ variant: "outline", size: "sm" })}
          >
            <Plus className="h-4 w-4" />
            Dodaj podkategoriju
          </button>
        )}
        {isLeaf(c) && (
          <button
            type="button"
            onClick={() => setAdding({ kind: "plant", category: c })}
            className={btn({ variant: "amber", size: "sm" })}
            aria-label={`Dodaj vrstu u: ${c.name}`}
          >
            <Plus className="h-4 w-4" />
            <span className={cn(compact && "hidden sm:inline")}>Dodaj vrstu</span>
          </button>
        )}
        <button
          type="button"
          onClick={() => setEditing(c)}
          className={btn({ variant: "outline", size: "sm" })}
          aria-label={`Izmeni: ${c.name}`}
        >
          <Pencil className="h-4 w-4" />
          <span className={cn(compact && "hidden sm:inline")}>Izmeni</span>
        </button>
        <button
          type="button"
          onClick={() => {
            setDeleteError(null);
            setDeleting(c);
          }}
          className="grid h-11 w-11 place-items-center rounded-full text-muted-foreground hover:bg-muted hover:text-destructive"
          aria-label={`Obriši kategoriju: ${c.name}`}
        >
          <Trash2 className="h-4 w-4" />
        </button>
      </div>
    </div>
  );

  return (
    <>
      <div className="flex flex-wrap items-center justify-between gap-3">
        <h1 className="font-sans text-2xl font-bold tracking-tight">Kategorije</h1>
        <button
          type="button"
          onClick={() => setAdding({ kind: "main" })}
          className={btn({ variant: "spruce", size: "sm" })}
        >
          <Plus className="h-4 w-4" />
          Dodaj kategoriju
        </button>
      </div>
      <p className="mt-1 text-sm text-muted-foreground">
        Opis i slika kategorije prikazuju se na početnoj strani i u ponudi.
      </p>

      {categories.isPending ? (
        <p className="mt-8 text-muted-foreground" role="status">
          Učitavanje kategorija…
        </p>
      ) : categories.isError ? (
        <div className="mt-8" role="alert">
          <p className="text-destructive">{categories.error.message}</p>
          <button
            type="button"
            onClick={() => void categories.refetch()}
            className={cn(btn({ variant: "outline", size: "sm" }), "mt-3")}
          >
            Pokušaj ponovo
          </button>
        </div>
      ) : !list.length ? (
        <p className="mt-8 rounded-2xl border border-dashed border-border p-10 text-center text-muted-foreground">
          Još nema kategorija. Kliknite na „Dodaj kategoriju” da unesete prvu.
        </p>
      ) : (
        <ul className="mt-6 divide-y divide-border overflow-hidden rounded-xl border border-border bg-card elev-1">
          {list
            .filter((c) => !c.parent_id)
            .map((c) => {
              const subs = list.filter((x) => x.parent_id === c.id);
              return (
                <li key={c.id}>
                  {categoryRow(c, false)}
                  <Expander
                    open={expanded.has(c.id)}
                    onToggle={() => toggle(c.id)}
                    label={
                      subs.length
                        ? `Podkategorije (${subs.length}) · ${plantsIn(c).length} sadnica`
                        : plants.isPending
                          ? "Učitavanje sadnica…"
                          : `Sadnice u kategoriji (${plantsIn(c).length})`
                    }
                  >
                    {subs.length ? (
                      <ul className="divide-y divide-border overflow-hidden rounded-lg border border-border bg-card">
                        {subs.map((sub) => (
                          <li key={sub.id}>
                            {categoryRow(sub, true)}
                            <Expander
                              open={expanded.has(sub.id)}
                              onToggle={() => toggle(sub.id)}
                              label={
                                plants.isPending
                                  ? "Učitavanje sadnica…"
                                  : `Sadnice (${plantsIn(sub).length})`
                              }
                            >
                              <PlantList plants={plantsIn(sub)} failed={plants.isError} />
                            </Expander>
                          </li>
                        ))}
                      </ul>
                    ) : (
                      <PlantList plants={plantsIn(c)} failed={plants.isError} />
                    )}
                  </Expander>
                </li>
              );
            })}
        </ul>
      )}

      <AlertDialog open={deleting !== null} onOpenChange={(open) => !open && setDeleting(null)}>
        <AlertDialogContent>
          <AlertDialogHeader>
            <AlertDialogTitle>Obrisati kategoriju?</AlertDialogTitle>
            <AlertDialogDescription>
              {`„${deleting?.name ?? ""}” će biti trajno obrisana, zajedno sa slikom. Ako u njoj ima sadnica ili podkategorija, brisanje neće proći.`}
            </AlertDialogDescription>
          </AlertDialogHeader>
          {deleteError && (
            <p className="text-sm text-destructive" role="alert">
              {deleteError}
            </p>
          )}
          <AlertDialogFooter>
            <AlertDialogCancel>Otkaži</AlertDialogCancel>
            <AlertDialogAction
              onClick={(e) => {
                e.preventDefault();
                if (!deleting) return;
                deleteSubcategory(deleting)
                  .then(() => {
                    setDeleting(null);
                    void queryClient.invalidateQueries({ queryKey: CATEGORIES_KEY });
                  })
                  .catch((err: unknown) =>
                    setDeleteError(err instanceof Error ? err.message : "Brisanje nije uspelo."),
                  );
              }}
            >
              Obriši
            </AlertDialogAction>
          </AlertDialogFooter>
        </AlertDialogContent>
      </AlertDialog>

      <Sheet open={adding !== null} onOpenChange={(open) => !open && setAdding(null)}>
        <SheetContent className="w-full overflow-y-auto sm:max-w-lg">
          <SheetHeader className="text-left">
            <SheetTitle className="font-serif text-2xl font-normal">
              {adding?.kind === "main"
                ? "Nova kategorija"
                : adding?.kind === "sub"
                  ? "Nova podkategorija"
                  : "Nova vrsta"}
            </SheetTitle>
            <SheetDescription>
              {adding?.kind === "main"
                ? "Glavna kategorija ponude (npr. Voćni sadni materijal)."
                : adding?.kind === "sub"
                  ? `Dodaje se u: ${adding.parent.name}.`
                  : adding
                    ? `Dodaje se u: ${categoryLabel(adding.category, list)}.`
                    : ""}
            </SheetDescription>
          </SheetHeader>
          {adding && (
            <div className="mt-6">
              {adding.kind !== "plant" ? (
                <SubcategoryForm
                  parent={adding.kind === "sub" ? adding.parent : null}
                  onCancel={() => setAdding(null)}
                  onSaved={() => {
                    setAdding(null);
                    void queryClient.invalidateQueries({ queryKey: CATEGORIES_KEY });
                  }}
                />
              ) : (
                <PlantForm
                  plant={null}
                  categories={list}
                  defaultCategoryId={adding.category.id}
                  onCancel={() => setAdding(null)}
                  onSaved={() => {
                    setAdding(null);
                    void queryClient.invalidateQueries({ queryKey: ["admin", "plants"] });
                  }}
                />
              )}
            </div>
          )}
        </SheetContent>
      </Sheet>

      <Sheet open={editing !== null} onOpenChange={(open) => !open && setEditing(null)}>
        <SheetContent className="w-full overflow-y-auto sm:max-w-lg">
          <SheetHeader className="text-left">
            <SheetTitle className="font-serif text-2xl font-normal">
              {editing?.name ?? "Kategorija"}
            </SheetTitle>
            <SheetDescription>Izmena opisa i slike kategorije.</SheetDescription>
          </SheetHeader>
          {editing && (
            <div className="mt-6">
              <CategoryForm
                key={editing.id}
                category={editing}
                onCancel={() => setEditing(null)}
                onSaved={() => {
                  setEditing(null);
                  void queryClient.invalidateQueries({ queryKey: CATEGORIES_KEY });
                }}
              />
            </div>
          )}
        </SheetContent>
      </Sheet>
    </>
  );
}

function Expander({
  open,
  onToggle,
  label,
  children,
}: {
  open: boolean;
  onToggle: () => void;
  label: string;
  children: ReactNode;
}) {
  return (
    <div className="border-t border-border/60 bg-muted/30">
      <button
        type="button"
        onClick={onToggle}
        aria-expanded={open}
        className="flex w-full items-center justify-center gap-2 px-4 py-2 text-sm font-medium text-muted-foreground hover:bg-muted hover:text-foreground"
      >
        {label}
        <ChevronDown
          className={cn("h-4 w-4 transition-transform", open && "rotate-180")}
          aria-hidden="true"
        />
      </button>
      {open && <div className="px-3 pb-3 sm:px-4 sm:pb-4">{children}</div>}
    </div>
  );
}

function PlantList({ plants, failed }: { plants: AdminPlant[]; failed: boolean }) {
  const money = (n: number) => `${n.toLocaleString("sr-RS")} RSD`;
  if (failed)
    return (
      <p className="text-sm text-destructive" role="alert">
        Sadnice se nisu učitale. Osvežite stranicu.
      </p>
    );
  if (!plants.length)
    return (
      <p className="py-3 text-center text-sm text-muted-foreground">
        U ovoj kategoriji još nema sadnica.
      </p>
    );
  return (
    <ul className="divide-y divide-border overflow-hidden rounded-lg border border-border bg-card">
      {plants.map((p) => (
        <li key={p.id} className="flex items-center gap-3 px-3 py-2">
          {p.image_url ? (
            <img
              src={p.image_url}
              alt=""
              loading="lazy"
              className="h-10 w-10 shrink-0 rounded-md object-cover"
            />
          ) : (
            <span className="h-10 w-10 shrink-0 rounded-md bg-muted" />
          )}
          <div className="min-w-0 flex-1">
            <p className="truncate text-sm font-medium">{p.name}</p>
            {!p.is_active && <p className="text-xs text-muted-foreground">Sakrivena</p>}
          </div>
          <div className="shrink-0 text-right text-sm tabular-nums">
            {p.price_on_request || p.price == null ? (
              <span className="text-muted-foreground">Na upit</span>
            ) : isOnSale(p) ? (
              <>
                <span className="block font-semibold text-destructive">
                  {money(p.sale_price as number)}{" "}
                  <span className="text-xs">−{discountPercent(p)}%</span>
                </span>
                <span className="block text-xs text-muted-foreground line-through">
                  {money(p.price)}
                </span>
              </>
            ) : (
              <span className="font-semibold">{money(p.price)}</span>
            )}
          </div>
        </li>
      ))}
    </ul>
  );
}
