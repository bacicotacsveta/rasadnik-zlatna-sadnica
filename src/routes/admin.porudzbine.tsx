import { createFileRoute, useNavigate } from "@tanstack/react-router";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { QRCodeSVG } from "qrcode.react";
import { useEffect, useRef, useState } from "react";
import { Printer } from "lucide-react";
import {
  ORDER_STATUSES,
  formatDateTime,
  listOrders,
  type AdminOrder,
  type OrderStatus,
} from "@/lib/admin-orders";
import { getAutoPrint, printShippingLabel, setAutoPrint } from "@/lib/print-label";
import { formatPrice } from "@/lib/catalog";
import { supabase } from "@/lib/supabase";
import { OrderDetails, OrderStatusBadge } from "@/components/admin/OrderDetails";
import { Chip } from "@/components/site/Chip";
import { btn } from "@/components/site/buttons";
import {
  Dialog,
  DialogContent,
  DialogDescription,
  DialogHeader,
  DialogTitle,
} from "@/components/ui/dialog";
import {
  Sheet,
  SheetContent,
  SheetDescription,
  SheetHeader,
  SheetTitle,
} from "@/components/ui/sheet";
import { cn } from "@/lib/utils";

export const Route = createFileRoute("/admin/porudzbine")({
  // ?p=123 (iz QR koda) odmah otvara porudžbinu sa tim brojem
  validateSearch: (search: Record<string, unknown>): { p?: number } => {
    const p = Number(search["p"]);
    return Number.isInteger(p) && p > 0 ? { p } : {};
  },
  component: AdminPorudzbine,
});

const ORDERS_KEY = ["admin", "orders"];

function AdminPorudzbine() {
  const queryClient = useQueryClient();
  const navigate = useNavigate();
  const { p: scanned } = Route.useSearch();
  const orders = useQuery({ queryKey: ORDERS_KEY, queryFn: () => listOrders() });
  const [filter, setFilter] = useState<OrderStatus | "all">("all");
  const [openId, setOpenId] = useState<string | null>(null);
  const [qrNumber, setQrNumber] = useState<number | null>(null);
  // adresa sajta za QR kod (window postoji tek u pregledaču)
  const [origin, setOrigin] = useState("");
  useEffect(() => setOrigin(window.location.origin), []);
  const qrLink = (orderNumber: number) => `${origin}/admin/porudzbine?p=${orderNumber}`;

  // Skeniran QR kod: otvori tu porudžbinu čim se lista učita (samo jednom).
  const openedScan = useRef<number | null>(null);
  useEffect(() => {
    if (!scanned || !orders.data || openedScan.current === scanned) return;
    openedScan.current = scanned;
    const match = orders.data.find((o) => o.order_number === scanned);
    if (match) setOpenId(match.id);
  }, [scanned, orders.data]);

  const closeOrder = () => {
    setOpenId(null);
    if (scanned) void navigate({ to: "/admin/porudzbine", search: {}, replace: true });
  };

  // Automatska štampa: uključuje se po uređaju (pamti se u pregledaču).
  const [autoPrint, setAutoPrintState] = useState(false);
  const autoPrintRef = useRef(false);
  useEffect(() => {
    const on = getAutoPrint();
    setAutoPrintState(on);
    autoPrintRef.current = on;
  }, []);
  const toggleAutoPrint = (on: boolean) => {
    setAutoPrint(on);
    setAutoPrintState(on);
    autoPrintRef.current = on;
  };

  // Nova porudžbina (ili promena sa drugog uređaja) se pojavljuje sama.
  // Kad stigne NOVA porudžbina: otvori je i (ako je uključeno) odštampaj etiketu.
  useEffect(() => {
    const channel = supabase
      .channel("admin-orders")
      .on("postgres_changes", { event: "*", schema: "public", table: "orders" }, (payload) => {
        void queryClient.invalidateQueries({ queryKey: ORDERS_KEY });
        if (payload.eventType !== "INSERT") return;
        const order = payload.new as AdminOrder;
        setOpenId(order.id);
        if (autoPrintRef.current) {
          // Kratka pauza: stavke porudžbine se upisuju odmah posle same porudžbine.
          setTimeout(() => void printShippingLabel(order).catch(console.error), 1500);
        }
      })
      .subscribe();
    return () => {
      void supabase.removeChannel(channel);
    };
  }, [queryClient]);

  const all = orders.data ?? [];
  const list = filter === "all" ? all : all.filter((o) => o.status === filter);
  const count = (status: OrderStatus) => all.filter((o) => o.status === status).length;
  const selected = all.find((o) => o.id === openId) ?? null;

  return (
    <>
      <h1 className="font-sans text-2xl font-bold tracking-tight">Porudžbine</h1>
      {orders.data && <p className="mt-1 text-sm text-muted-foreground">Ukupno: {all.length}</p>}

      <label className="mt-4 flex cursor-pointer items-start gap-3 rounded-xl border border-border bg-card p-4 elev-1">
        <input
          type="checkbox"
          checked={autoPrint}
          onChange={(e) => toggleAutoPrint(e.target.checked)}
          className="mt-0.5 h-5 w-5 shrink-0 accent-[var(--color-spruce,#446d44)]"
        />
        <span className="text-sm">
          <span className="flex items-center gap-2 font-semibold">
            <Printer className="h-4 w-4" /> Automatski štampaj etiketu za novu porudžbinu
          </span>
          <span className="mt-1 block text-muted-foreground">
            Dok je ova stranica otvorena, svaka nova porudžbina se sama otvori i pošalje etiketu
            na štampač (100 × 150 mm). Podešava se posebno na svakom računaru.
          </span>
        </span>
      </label>

      <div
        className="no-scrollbar mt-5 flex gap-2 overflow-x-auto"
        role="group"
        aria-label="Filter po statusu"
      >
        <Chip active={filter === "all"} onClick={() => setFilter("all")}>
          Sve ({all.length})
        </Chip>
        {ORDER_STATUSES.map((s) => (
          <Chip key={s.value} active={filter === s.value} onClick={() => setFilter(s.value)}>
            {s.label} ({count(s.value)})
          </Chip>
        ))}
      </div>

      {orders.isPending ? (
        <p className="mt-8 text-muted-foreground" role="status">
          Učitavanje porudžbina…
        </p>
      ) : orders.isError ? (
        <div className="mt-8" role="alert">
          <p className="text-destructive">{orders.error.message}</p>
          <button
            type="button"
            onClick={() => void orders.refetch()}
            className={cn(btn({ variant: "outline", size: "sm" }), "mt-3")}
          >
            Pokušaj ponovo
          </button>
        </div>
      ) : !list.length ? (
        <p className="mt-6 rounded-2xl border border-dashed border-border p-10 text-center text-muted-foreground">
          {all.length ? "Nema porudžbina sa ovim statusom." : "Još nema porudžbina."}
        </p>
      ) : (
        <ul className="mt-6 divide-y divide-border overflow-hidden rounded-xl border border-border bg-card elev-1">
          {list.map((o) => (
            <li key={o.id} className="flex items-stretch">
              <button
                type="button"
                onClick={() => setOpenId(o.id)}
                className="flex min-w-0 flex-1 flex-wrap items-center gap-x-5 gap-y-2 p-4 text-left transition-colors hover:bg-muted/60"
                aria-label={`Porudžbina ${o.order_number}, ${o.first_name} ${o.last_name} — detalji`}
              >
                <span className="w-20 shrink-0 text-base font-bold tabular-nums">
                  #{o.order_number}
                </span>
                <span className="min-w-0 flex-1 basis-40">
                  <span className="block truncate font-medium">
                    {o.first_name} {o.last_name}
                  </span>
                  <span className="block text-sm text-muted-foreground">
                    {formatDateTime(o.created_at)} · {o.city}
                  </span>
                </span>
                <span className="font-semibold tabular-nums">{formatPrice(o.total)}</span>
                <OrderStatusBadge status={o.status} />
              </button>
              {origin && (
                <button
                  type="button"
                  onClick={() => setQrNumber(o.order_number)}
                  className="hidden shrink-0 place-items-center border-l border-border px-3 transition-colors hover:bg-muted/60 sm:grid"
                  aria-label={`QR kod porudžbine ${o.order_number} — uvećaj`}
                  title="Skenirajte telefonom ili kliknite da uvećate"
                >
                  <QRCodeSVG
                    value={qrLink(o.order_number)}
                    size={64}
                    marginSize={2}
                    className="rounded-md"
                  />
                </button>
              )}
            </li>
          ))}
        </ul>
      )}

      <Dialog open={qrNumber !== null} onOpenChange={(open) => !open && setQrNumber(null)}>
        <DialogContent className="max-w-sm">
          <DialogHeader>
            <DialogTitle>QR kod porudžbine #{qrNumber}</DialogTitle>
            <DialogDescription>
              Skenirajte kamerom telefona — otvoriće se cela porudžbina. Na telefonu morate biti
              prijavljeni u admin panel.
            </DialogDescription>
          </DialogHeader>
          {qrNumber !== null && (
            <QRCodeSVG
              value={qrLink(qrNumber)}
              size={260}
              marginSize={2}
              className="mx-auto h-auto w-full max-w-[260px] rounded-xl"
            />
          )}
        </DialogContent>
      </Dialog>

      <Sheet open={selected !== null} onOpenChange={(open) => !open && closeOrder()}>
        <SheetContent className="w-full overflow-y-auto sm:max-w-lg">
          <SheetHeader className="text-left">
            <SheetTitle className="font-serif text-2xl font-normal">
              Porudžbina #{selected?.order_number}
            </SheetTitle>
            <SheetDescription>
              {selected ? formatDateTime(selected.created_at) : ""}
            </SheetDescription>
          </SheetHeader>
          {selected && (
            <div className="mt-6">
              <OrderDetails key={selected.id} order={selected} onDeleted={closeOrder} />
            </div>
          )}
        </SheetContent>
      </Sheet>
    </>
  );
}
