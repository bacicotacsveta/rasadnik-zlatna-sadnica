import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import { Printer, Trash2 } from "lucide-react";
import { useState } from "react";
import { formatPrice } from "@/lib/catalog";
import { printShippingLabel } from "@/lib/print-label";
import {
  ORDER_STATUSES,
  deleteOrder,
  formatDateTime,
  isOpenOrder,
  listOrderItems,
  orderStatusLabel,
  setOrderStatus,
  type AdminOrder,
  type OrderStatus,
} from "@/lib/admin-orders";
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
import { cn } from "@/lib/utils";

const badgeColor: Record<OrderStatus, string> = {
  new: "bg-amber text-amber-foreground",
  in_preparation: "bg-secondary text-secondary-foreground",
  shipped: "bg-spruce text-spruce-foreground",
  cancelled: "bg-muted text-destructive",
  returned: "bg-muted text-muted-foreground",
};

export function OrderStatusBadge({ status }: { status: OrderStatus }) {
  return (
    <span
      className={cn(
        "inline-block shrink-0 rounded-full px-3 py-1 text-xs font-semibold",
        badgeColor[status],
      )}
    >
      {orderStatusLabel(status)}
    </span>
  );
}

/** Detalji jedne porudžbine: kupac, stavke, zbirovi, promena statusa i brisanje. */
export function OrderDetails({ order, onDeleted }: { order: AdminOrder; onDeleted: () => void }) {
  const queryClient = useQueryClient();
  const [confirmDelete, setConfirmDelete] = useState(false);
  const [printError, setPrintError] = useState<string | null>(null);
  const items = useQuery({
    queryKey: ["admin", "order-items", order.id],
    queryFn: () => listOrderItems(order.id),
  });
  const status = useMutation({
    mutationFn: (next: OrderStatus) => setOrderStatus(order.id, next),
    onSettled: () => queryClient.invalidateQueries({ queryKey: ["admin", "orders"] }),
  });
  const remove = useMutation({
    mutationFn: () => deleteOrder(order),
    onSuccess: () => {
      onDeleted();
      // "admin" pokriva i listu kupaca (broj porudžbina i potrošeno se menjaju).
      void queryClient.invalidateQueries({ queryKey: ["admin"] });
    },
  });
  const busy = status.isPending || remove.isPending;

  return (
    <div className="flex flex-col gap-6">
      <div>
        <button
          type="button"
          onClick={() => {
            setPrintError(null);
            printShippingLabel(order, items.data).catch((e: Error) => setPrintError(e.message));
          }}
          className={cn(btn({ size: "sm" }), "w-full")}
        >
          <Printer className="h-4 w-4" />
          Štampaj etiketu za slanje
        </button>
        {printError && (
          <p className="mt-2 text-sm text-destructive" role="alert">
            {printError}
          </p>
        )}
      </div>

      <div>
        <label htmlFor="status-porudzbine" className="text-sm font-semibold">
          Status
        </label>
        <select
          id="status-porudzbine"
          value={order.status}
          disabled={busy}
          onChange={(e) => status.mutate(e.target.value as OrderStatus)}
          className="mt-2 h-12 w-full rounded-xl border border-input bg-card px-4 text-base font-semibold"
        >
          {ORDER_STATUSES.map((s) => (
            <option key={s.value} value={s.value}>
              {s.label}
            </option>
          ))}
        </select>
        {status.error && (
          <p className="mt-2 text-sm text-destructive" role="alert">
            {status.error.message}
          </p>
        )}
      </div>

      <section>
        <h3 className="eyebrow text-muted-foreground">Kupac</h3>
        <dl className="mt-3 grid grid-cols-[7rem_1fr] gap-x-4 gap-y-2 text-sm">
          <dt className="text-muted-foreground">Ime i prezime</dt>
          <dd className="font-semibold">
            {order.first_name} {order.last_name}
          </dd>
          <dt className="text-muted-foreground">Telefon</dt>
          <dd>
            <a href={`tel:${order.phone.replace(/[^+\d]/g, "")}`} className="link-underline">
              {order.phone}
            </a>
          </dd>
          <dt className="text-muted-foreground">Email</dt>
          <dd className="break-all">
            {order.email ? (
              <a href={`mailto:${order.email}`} className="link-underline">
                {order.email}
              </a>
            ) : (
              <span className="text-muted-foreground">— nije uneo</span>
            )}
          </dd>
          <dt className="text-muted-foreground">Grad</dt>
          <dd>
            {order.postal_code} {order.city}
          </dd>
          <dt className="text-muted-foreground">Adresa</dt>
          <dd>{order.address}</dd>
          <dt className="text-muted-foreground">Naručeno</dt>
          <dd>{formatDateTime(order.created_at)}</dd>
        </dl>
      </section>

      <section>
        <h3 className="eyebrow text-muted-foreground">Stavke</h3>
        {items.isPending ? (
          <p className="mt-3 text-sm text-muted-foreground" role="status">
            Učitavanje stavki…
          </p>
        ) : items.isError ? (
          <p className="mt-3 text-sm text-destructive" role="alert">
            {items.error.message}
          </p>
        ) : (
          <ul className="mt-3 divide-y divide-border border-y border-border">
            {items.data.map((i) => (
              <li key={i.id} className="flex items-start justify-between gap-4 py-3 text-sm">
                <div className="min-w-0">
                  <p className="font-medium">{i.plant_name}</p>
                  <p className="text-muted-foreground">
                    {i.quantity} × {formatPrice(i.unit_price)}
                  </p>
                </div>
                <span className="shrink-0 font-semibold tabular-nums">
                  {formatPrice(i.line_total)}
                </span>
              </li>
            ))}
          </ul>
        )}
        <dl className="mt-4 space-y-2 text-sm">
          <div className="flex justify-between gap-4">
            <dt className="text-muted-foreground">Međuzbir</dt>
            <dd className="font-semibold tabular-nums">{formatPrice(order.subtotal)}</dd>
          </div>
          {order.shipping_cost > 0 && (
            <div className="flex justify-between gap-4">
              <dt className="text-muted-foreground">Dostava</dt>
              <dd className="font-semibold tabular-nums">{formatPrice(order.shipping_cost)}</dd>
            </div>
          )}
          <div className="flex items-baseline justify-between gap-4 border-t border-border pt-3">
            <dt className="font-semibold uppercase tracking-[0.12em]">Ukupno</dt>
            <dd className="font-serif text-2xl tabular-nums">{formatPrice(order.total)}</dd>
          </div>
        </dl>
        <p className="mt-3 text-xs text-muted-foreground">Plaćanje pouzećem.</p>
      </section>

      <section className="border-t border-border pt-5">
        <button
          type="button"
          onClick={() => setConfirmDelete(true)}
          disabled={busy}
          className={cn(btn({ variant: "outline", size: "sm" }), "text-destructive")}
        >
          <Trash2 className="h-4 w-4" />
          {remove.isPending ? "Brisanje…" : "Obriši porudžbinu"}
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
            <AlertDialogTitle>Obrisati porudžbinu #{order.order_number}?</AlertDialogTitle>
            <AlertDialogDescription>
              Porudžbina i njene stavke biće trajno obrisane i neće se više videti ni u istoriji
              kupca. Ovo se ne može poništiti.
              {isOpenOrder(order.status) && " Kupcu se šalje mejl da je porudžbina otkazana."}
            </AlertDialogDescription>
          </AlertDialogHeader>
          <AlertDialogFooter>
            <AlertDialogCancel>Otkaži</AlertDialogCancel>
            <AlertDialogAction onClick={() => remove.mutate()}>Obriši</AlertDialogAction>
          </AlertDialogFooter>
        </AlertDialogContent>
      </AlertDialog>
    </div>
  );
}
