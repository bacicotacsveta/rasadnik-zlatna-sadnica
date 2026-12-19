import { createFileRoute } from "@tanstack/react-router";
import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import { Trash2 } from "lucide-react";
import { useState } from "react";
import { deleteCustomer, listCustomers, type AdminCustomer } from "@/lib/admin-customers";
import { formatDateTime, listOrders } from "@/lib/admin-orders";
import { formatPrice } from "@/lib/catalog";
import { OrderStatusBadge } from "@/components/admin/OrderDetails";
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

export const Route = createFileRoute("/admin/kupci")({
  component: AdminKupci,
});

function AdminKupci() {
  const customers = useQuery({ queryKey: ["admin", "customers"], queryFn: listCustomers });
  const [openId, setOpenId] = useState<string | null>(null);
  const list = customers.data ?? [];
  const selected = list.find((c) => c.id === openId) ?? null;

  return (
    <>
      <h1 className="font-sans text-2xl font-bold tracking-tight">Kupci</h1>
      {customers.data && (
        <p className="mt-1 text-sm text-muted-foreground">Ukupno: {list.length}</p>
      )}

      {customers.isPending ? (
        <p className="mt-8 text-muted-foreground" role="status">
          Učitavanje kupaca…
        </p>
      ) : customers.isError ? (
        <div className="mt-8" role="alert">
          <p className="text-destructive">{customers.error.message}</p>
          <button
            type="button"
            onClick={() => void customers.refetch()}
            className={cn(btn({ variant: "outline", size: "sm" }), "mt-3")}
          >
            Pokušaj ponovo
          </button>
        </div>
      ) : !list.length ? (
        <p className="mt-6 rounded-2xl border border-dashed border-border p-10 text-center text-muted-foreground">
          Još nema kupaca. Kupac se pojavljuje ovde posle prve porudžbine.
        </p>
      ) : (
        <ul className="mt-6 divide-y divide-border overflow-hidden rounded-xl border border-border bg-card elev-1">
          {list.map((c) => (
            <li key={c.id}>
              <button
                type="button"
                onClick={() => setOpenId(c.id)}
                className="flex w-full flex-wrap items-center gap-x-5 gap-y-2 p-4 text-left transition-colors hover:bg-muted/60"
                aria-label={`${c.first_name} ${c.last_name} — detalji kupca`}
              >
                <span className="min-w-0 flex-1 basis-56">
                  <span className="block truncate font-medium">
                    {c.first_name} {c.last_name}
                  </span>
                  <span className="block truncate text-sm text-muted-foreground">
                    {[c.email, c.phone, c.city].filter(Boolean).join(" · ")}
                  </span>
                </span>
                <span className="text-sm text-muted-foreground">
                  Porudžbina: <strong className="text-foreground">{c.orders_count}</strong>
                </span>
                <span className="font-semibold tabular-nums">{formatPrice(c.total_spent)}</span>
              </button>
            </li>
          ))}
        </ul>
      )}

      <Sheet open={selected !== null} onOpenChange={(open) => !open && setOpenId(null)}>
        <SheetContent className="w-full overflow-y-auto sm:max-w-lg">
          <SheetHeader className="text-left">
            <SheetTitle className="font-serif text-2xl font-normal">
              {selected ? `${selected.first_name} ${selected.last_name}` : "Kupac"}
            </SheetTitle>
            <SheetDescription>Podaci kupca i istorija porudžbina.</SheetDescription>
          </SheetHeader>
          {selected && (
            <div className="mt-6">
              <CustomerDetails
                key={selected.id}
                customer={selected}
                onDeleted={() => setOpenId(null)}
              />
            </div>
          )}
        </SheetContent>
      </Sheet>
    </>
  );
}

function CustomerDetails({
  customer: c,
  onDeleted,
}: {
  customer: AdminCustomer;
  onDeleted: () => void;
}) {
  const queryClient = useQueryClient();
  const [confirmDelete, setConfirmDelete] = useState(false);
  // Ključ je ispod ["admin", "orders"], pa se osvežava i kad se promeni status ili obriše porudžbina.
  const orders = useQuery({
    queryKey: ["admin", "orders", "customer", c.id],
    queryFn: () => listOrders(c.id),
  });
  const remove = useMutation({
    mutationFn: () => deleteCustomer(c.id),
    onSuccess: onDeleted,
    // I kad brisanje ne uspe, porudžbine su možda već obrisane — osvežavamo sve admin liste.
    onSettled: () => queryClient.invalidateQueries({ queryKey: ["admin"] }),
  });
  const orderCount = orders.data?.length ?? c.orders_count;

  return (
    <div className="flex flex-col gap-6">
      <dl className="grid grid-cols-[8rem_1fr] gap-x-4 gap-y-2 text-sm">
        <dt className="text-muted-foreground">Telefon</dt>
        <dd>
          <a href={`tel:${c.phone.replace(/[^+\d]/g, "")}`} className="link-underline">
            {c.phone}
          </a>
        </dd>
        <dt className="text-muted-foreground">Email</dt>
        <dd className="break-all">
          {c.email ? (
            <a href={`mailto:${c.email}`} className="link-underline">
              {c.email}
            </a>
          ) : (
            "—"
          )}
        </dd>
        <dt className="text-muted-foreground">Grad</dt>
        <dd>
          {c.postal_code} {c.city}
        </dd>
        <dt className="text-muted-foreground">Kupac od</dt>
        <dd>{formatDateTime(c.created_at)}</dd>
        <dt className="text-muted-foreground">Broj porudžbina</dt>
        <dd className="font-semibold">{c.orders_count}</dd>
        <dt className="text-muted-foreground">Ukupno potrošeno</dt>
        <dd className="font-semibold">{formatPrice(c.total_spent)}</dd>
      </dl>
      <p className="text-xs text-muted-foreground">
        U „ukupno potrošeno” ne ulaze otkazane i vraćene porudžbine.
      </p>

      <section>
        <h3 className="eyebrow text-muted-foreground">Istorija porudžbina</h3>
        {orders.isPending ? (
          <p className="mt-3 text-sm text-muted-foreground" role="status">
            Učitavanje porudžbina…
          </p>
        ) : orders.isError ? (
          <p className="mt-3 text-sm text-destructive" role="alert">
            {orders.error.message}
          </p>
        ) : !orders.data.length ? (
          <p className="mt-3 text-sm text-muted-foreground">Ovaj kupac nema porudžbina.</p>
        ) : (
          <ul className="mt-3 divide-y divide-border border-y border-border">
            {orders.data.map((o) => (
              <li key={o.id} className="flex flex-wrap items-center gap-x-4 gap-y-1 py-3 text-sm">
                <span className="w-16 shrink-0 font-serif text-lg">#{o.order_number}</span>
                <span className="min-w-0 flex-1 text-muted-foreground">
                  {formatDateTime(o.created_at)}
                </span>
                <span className="font-semibold tabular-nums">{formatPrice(o.total)}</span>
                <OrderStatusBadge status={o.status} />
              </li>
            ))}
          </ul>
        )}
      </section>

      <section className="border-t border-border pt-5">
        <button
          type="button"
          onClick={() => setConfirmDelete(true)}
          disabled={remove.isPending}
          className={cn(btn({ variant: "outline", size: "sm" }), "text-destructive")}
        >
          <Trash2 className="h-4 w-4" />
          {remove.isPending ? "Brisanje…" : "Obriši kupca"}
        </button>
        {remove.error && (
          <p className="mt-2 text-sm text-destructive" role="alert">
            {remove.error.message}
          </p>
        )}
      </section>

      <AlertDialog open={confirmDelete} onOpenChange={setConfirmDelete}>
        <AlertDialogContent>
          <AlertDialogHeader>
            <AlertDialogTitle>
              Obrisati kupca {c.first_name} {c.last_name}?
            </AlertDialogTitle>
            <AlertDialogDescription>
              {orderCount > 0
                ? `Kupac i SVE njegove porudžbine (ukupno: ${orderCount}) biće trajno obrisani, uključujući i one koje još nisu isporučene. Za porudžbine koje još nisu poslate kupcu se šalje mejl da su otkazane. Ovo se ne može poništiti.`
                : "Kupac će biti trajno obrisan. Ovo se ne može poništiti."}
            </AlertDialogDescription>
          </AlertDialogHeader>
          <AlertDialogFooter>
            <AlertDialogCancel>Otkaži</AlertDialogCancel>
            <AlertDialogAction onClick={() => remove.mutate()}>
              {orderCount > 0 ? "Obriši kupca i porudžbine" : "Obriši kupca"}
            </AlertDialogAction>
          </AlertDialogFooter>
        </AlertDialogContent>
      </AlertDialog>
    </div>
  );
}
