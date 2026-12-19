import { createFileRoute } from "@tanstack/react-router";
import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import { ImageOff, Pencil, Plus, Trash2 } from "lucide-react";
import { useState } from "react";
import {
  deletePlant,
  listCategories,
  listPlants,
  setPlantActive,
  setPlantStock,
  type AdminPlant,
} from "@/lib/admin-catalog";
import { priceLabel, type StockStatus } from "@/lib/catalog";
import { PlantForm } from "@/components/admin/PlantForm";
import { btn } from "@/components/site/buttons";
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
import {
  Sheet,
  SheetContent,
  SheetDescription,
  SheetHeader,
  SheetTitle,
} from "@/components/ui/sheet";
import { cn } from "@/lib/utils";

export const Route = createFileRoute("/admin/sadnice")({
  component: AdminSadnice,
});

const stockOptions: { value: StockStatus; label: string }[] = [
  { value: "in_stock", label: "Na stanju" },
  { value: "low_stock", label: "Niska zaliha" },
  { value: "out_of_stock", label: "Nema na stanju" },
];

const PLANTS_KEY = ["admin", "plants"];

function AdminSadnice() {
  const queryClient = useQueryClient();
  const plants = useQuery({ queryKey: PLANTS_KEY, queryFn: listPlants });
  const categories = useQuery({ queryKey: ["admin", "categories"], queryFn: listCategories });
  const [editing, setEditing] = useState<AdminPlant | "new" | null>(null);
  const [confirm, setConfirm] = useState<{
    kind: "delete" | "deactivate";
    plant: AdminPlant;
  } | null>(null);

  // Brze izmene iz liste (stanje, aktivna/neaktivna, brisanje).
  const action = useMutation({
    mutationFn: (run: () => Promise<void>) => run(),
    onSettled: () => queryClient.invalidateQueries({ queryKey: PLANTS_KEY }),
  });

  const closeForm = () => setEditing(null);
  const list = plants.data ?? [];
  const hasCategories = (categories.data?.length ?? 0) > 0;

  return (
    <>
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div>
          <h1 className="font-sans text-2xl font-bold tracking-tight">Sadnice</h1>
          {plants.data && (
            <p className="mt-1 text-sm text-muted-foreground">Ukupno: {list.length}</p>
          )}
        </div>
        <button
          type="button"
          onClick={() => setEditing("new")}
          disabled={!hasCategories}
          className={btn({ variant: "amber" })}
        >
          <Plus className="h-4 w-4" />
          Dodaj sadnicu
        </button>
      </div>

      {action.error && (
        <p className="mt-4 text-sm text-destructive" role="alert">
          {action.error.message}
        </p>
      )}

      {plants.isPending ? (
        <p className="mt-8 text-muted-foreground" role="status">
          Učitavanje sadnica…
        </p>
      ) : plants.isError ? (
        <div className="mt-8" role="alert">
          <p className="text-destructive">{plants.error.message}</p>
          <button
            type="button"
            onClick={() => void plants.refetch()}
            className={cn(btn({ variant: "outline", size: "sm" }), "mt-3")}
          >
            Pokušaj ponovo
          </button>
        </div>
      ) : !list.length ? (
        <p className="mt-8 rounded-2xl border border-dashed border-border p-10 text-center text-muted-foreground">
          Još nema sadnica. Kliknite na „Dodaj sadnicu” da unesete prvu.
        </p>
      ) : (
        <ul className="mt-6 divide-y divide-border overflow-hidden rounded-xl border border-border bg-card elev-1">
          {list.map((p) => (
            <li
              key={p.id}
              className="flex flex-col gap-4 p-4 lg:flex-row lg:items-center lg:justify-between"
            >
              <div className="flex min-w-0 items-center gap-4">
                <div className="grid h-20 w-16 shrink-0 place-items-center overflow-hidden rounded-xl bg-muted">
                  {p.image_url ? (
                    <img
                      src={p.image_url}
                      alt=""
                      loading="lazy"
                      className={cn("h-full w-full object-cover", !p.is_active && "opacity-50")}
                    />
                  ) : (
                    <ImageOff className="h-5 w-5 text-muted-foreground" aria-label="Bez slike" />
                  )}
                </div>
                <div className="min-w-0">
                  <p className="font-medium">
                    {p.name}
                    {!p.is_active && (
                      <span className="ml-2 rounded-full bg-muted px-2 py-0.5 text-xs font-semibold text-muted-foreground">
                        Neaktivna
                      </span>
                    )}
                  </p>
                  <p className="text-sm text-muted-foreground">
                    {p.category?.name ?? "Bez kategorije"} · {priceLabel(p)}
                  </p>
                </div>
              </div>
              <div className="flex flex-wrap items-center gap-2">
                <label className="sr-only" htmlFor={`stanje-${p.id}`}>
                  Stanje: {p.name}
                </label>
                <select
                  id={`stanje-${p.id}`}
                  value={p.stock_status}
                  disabled={action.isPending}
                  onChange={(e) => {
                    const status = e.target.value as StockStatus;
                    action.mutate(() => setPlantStock(p.id, status));
                  }}
                  className="h-11 rounded-full border border-border bg-background px-4 text-sm font-semibold"
                >
                  {stockOptions.map((o) => (
                    <option key={o.value} value={o.value}>
                      {o.label}
                    </option>
                  ))}
                </select>
                <button
                  type="button"
                  onClick={() => setEditing(p)}
                  className={btn({ variant: "outline", size: "sm" })}
                >
                  <Pencil className="h-4 w-4" />
                  Izmeni
                </button>
                <button
                  type="button"
                  disabled={action.isPending}
                  onClick={() =>
                    p.is_active
                      ? setConfirm({ kind: "deactivate", plant: p })
                      : action.mutate(() => setPlantActive(p.id, true))
                  }
                  className={btn({ variant: "outline", size: "sm" })}
                >
                  {p.is_active ? "Deaktiviraj" : "Aktiviraj"}
                </button>
                <button
                  type="button"
                  disabled={action.isPending}
                  onClick={() => setConfirm({ kind: "delete", plant: p })}
                  className="grid h-11 w-11 place-items-center rounded-full text-muted-foreground hover:bg-muted hover:text-destructive disabled:opacity-50"
                  aria-label={`Obriši: ${p.name}`}
                >
                  <Trash2 className="h-4 w-4" />
                </button>
              </div>
            </li>
          ))}
        </ul>
      )}

      <Sheet open={editing !== null} onOpenChange={(open) => !open && closeForm()}>
        <SheetContent className="w-full overflow-y-auto sm:max-w-lg">
          <SheetHeader className="text-left">
            <SheetTitle className="font-serif text-2xl font-normal">
              {editing === "new" ? "Nova sadnica" : "Izmena sadnice"}
            </SheetTitle>
            <SheetDescription>
              Posle čuvanja sadnica se odmah vidi na sajtu, u izabranoj kategoriji.
            </SheetDescription>
          </SheetHeader>
          {editing !== null && (
            <div className="mt-6">
              <PlantForm
                key={editing === "new" ? "new" : editing.id}
                plant={editing === "new" ? null : editing}
                categories={categories.data ?? []}
                onCancel={closeForm}
                onSaved={() => {
                  closeForm();
                  void queryClient.invalidateQueries({ queryKey: PLANTS_KEY });
                }}
              />
            </div>
          )}
        </SheetContent>
      </Sheet>

      <AlertDialog open={confirm !== null} onOpenChange={(open) => !open && setConfirm(null)}>
        <AlertDialogContent>
          <AlertDialogHeader>
            <AlertDialogTitle>
              {confirm?.kind === "delete" ? "Obrisati sadnicu?" : "Deaktivirati sadnicu?"}
            </AlertDialogTitle>
            <AlertDialogDescription>
              {confirm?.kind === "delete"
                ? `„${confirm.plant.name}” će biti trajno obrisana, zajedno sa slikom. Stare porudžbine ostaju sačuvane.`
                : `„${confirm?.plant.name}” se više neće videti na sajtu. Možete je ponovo aktivirati kad god želite.`}
            </AlertDialogDescription>
          </AlertDialogHeader>
          <AlertDialogFooter>
            <AlertDialogCancel>Otkaži</AlertDialogCancel>
            <AlertDialogAction
              onClick={() => {
                if (!confirm) return;
                const { kind, plant } = confirm;
                action.mutate(() =>
                  kind === "delete" ? deletePlant(plant) : setPlantActive(plant.id, false),
                );
              }}
            >
              {confirm?.kind === "delete" ? "Obriši" : "Deaktiviraj"}
            </AlertDialogAction>
          </AlertDialogFooter>
        </AlertDialogContent>
      </AlertDialog>
    </>
  );
}
