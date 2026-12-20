import { Link, useRouterState } from "@tanstack/react-router";
import { Minus, Plus, ShoppingBag, Trash2 } from "lucide-react";
import { useEffect, useState } from "react";
import { MAX_QTY, MIN_ORDER_TOTAL } from "@/config/shop";
import { formatPrice } from "@/lib/catalog";
import { cartImage, useCart, type CartItem } from "@/lib/cart";
import {
  Sheet,
  SheetContent,
  SheetDescription,
  SheetHeader,
  SheetTitle,
} from "@/components/ui/sheet";
import { btn } from "./buttons";
import { cn } from "@/lib/utils";

/** Polje u koje kupac može da upiše količinu; potvrđuje se na izlazu iz polja ili Enter. */
function QtyInput({
  value,
  onChange,
  label,
}: {
  value: number;
  onChange: (qty: number) => void;
  label: string;
}) {
  const [draft, setDraft] = useState(String(value));
  useEffect(() => setDraft(String(value)), [value]);
  const commit = () => {
    const n = Math.min(MAX_QTY, Math.max(1, Math.floor(Number(draft)) || 1));
    setDraft(String(n));
    if (n !== value) onChange(n);
  };
  return (
    <input
      type="text"
      inputMode="numeric"
      pattern="[0-9]*"
      value={draft}
      onChange={(e) => setDraft(e.target.value.replace(/\D/g, "").slice(0, 4))}
      onBlur={commit}
      onKeyDown={(e) => {
        if (e.key === "Enter") {
          e.preventDefault();
          commit();
        }
      }}
      onFocus={(e) => e.target.select()}
      aria-label={`${label} — upišite količinu (najviše ${MAX_QTY})`}
      className="h-9 w-12 rounded-lg bg-transparent text-center text-sm font-semibold tabular-nums outline-none focus:bg-lime/15 focus:ring-2 focus:ring-lime"
    />
  );
}

export function QtyStepper({
  value,
  onChange,
  label,
  className,
}: {
  value: number;
  onChange: (qty: number) => void;
  label: string;
  className?: string;
}) {
  const step = "grid h-11 w-11 place-items-center rounded-full disabled:opacity-40";
  return (
    <div
      role="group"
      aria-label={label}
      className={cn(
        "inline-flex items-center rounded-full border border-border bg-card",
        className,
      )}
    >
      <button
        type="button"
        onClick={() => onChange(value - 1)}
        disabled={value <= 1}
        className={step}
        aria-label="Smanji količinu"
      >
        <Minus className="h-4 w-4" />
      </button>
      <QtyInput value={value} onChange={onChange} label={label} />
      <button
        type="button"
        onClick={() => onChange(value + 1)}
        disabled={value >= MAX_QTY}
        className={step}
        aria-label="Povećaj količinu"
      >
        <Plus className="h-4 w-4" />
      </button>
    </div>
  );
}

export function CartLine({ item, onNavigate }: { item: CartItem; onNavigate?: () => void }) {
  const { setQty, remove } = useCart();
  const params = { kategorija: item.categorySlug, sadnica: item.slug };
  return (
    <li className="flex gap-4 py-4">
      <Link
        to="/sadnice/$kategorija/$sadnica"
        params={params}
        onClick={() => onNavigate?.()}
        className="block h-24 w-20 shrink-0 overflow-hidden rounded-xl bg-muted"
        aria-label={`Detalji: ${item.name}`}
      >
        <img
          src={cartImage(item)}
          alt={item.name}
          width={160}
          height={192}
          loading="lazy"
          className={cn("h-full w-full object-cover", !item.available && "opacity-50")}
        />
      </Link>
      <div className="flex min-w-0 flex-1 flex-col gap-2">
        <div className="flex items-start justify-between gap-3">
          <div className="min-w-0">
            <Link
              to="/sadnice/$kategorija/$sadnica"
              params={params}
              onClick={() => onNavigate?.()}
              className="font-medium link-underline"
            >
              {item.name}
            </Link>
            <p className="text-sm text-muted-foreground">
              {item.available
                ? formatPrice(item.price)
                : "Trenutno nije dostupna — ne ulazi u porudžbinu."}
            </p>
          </div>
          <button
            type="button"
            onClick={() => remove(item.id)}
            className="grid h-11 w-11 shrink-0 place-items-center rounded-full text-muted-foreground hover:bg-muted hover:text-destructive"
            aria-label={`Ukloni iz korpe: ${item.name}`}
          >
            <Trash2 className="h-4 w-4" />
          </button>
        </div>
        {item.available && (
          <div className="flex items-center justify-between gap-3">
            <QtyStepper
              value={item.qty}
              onChange={(q) => setQty(item.id, q)}
              label={`Količina: ${item.name}`}
            />
            <span className="font-semibold tabular-nums">{formatPrice(item.price * item.qty)}</span>
          </div>
        )}
      </div>
    </li>
  );
}

export function CartSummary({ className }: { className?: string }) {
  const { subtotal, total } = useCart();
  const belowMinimum = total > 0 && total < MIN_ORDER_TOTAL;
  return (
    <dl className={cn("space-y-2 text-sm", className)}>
      <div className="flex justify-between gap-4">
        <dt className="text-muted-foreground">Međuzbir</dt>
        <dd className="font-semibold tabular-nums">{formatPrice(subtotal)}</dd>
      </div>
      <div className="flex items-baseline justify-between gap-4 border-t border-border pt-3">
        <dt className="font-semibold uppercase tracking-[0.12em]">Ukupno</dt>
        <dd className="font-serif text-2xl tabular-nums">{formatPrice(total)}</dd>
      </div>
      <p className="pt-1 text-xs text-muted-foreground">
        Dostava nije uračunata — cenu dostave dogovaramo telefonom posle porudžbine.
      </p>
      <p className={cn("text-xs", belowMinimum ? "text-destructive" : "text-muted-foreground")}>
        Najmanja porudžbina je {formatPrice(MIN_ORDER_TOTAL)}.
      </p>
    </dl>
  );
}

export function CartDrawer() {
  const { items, count, canCheckout, total, open, setOpen } = useCart();
  const pathname = useRouterState({ select: (s) => s.location.pathname });
  const close = () => setOpen(false);
  const belowMinimum = total > 0 && total < MIN_ORDER_TOTAL;

  useEffect(() => {
    setOpen(false);
  }, [pathname, setOpen]);

  return (
    <Sheet open={open} onOpenChange={setOpen}>
      <SheetContent className="flex w-full flex-col gap-0 p-0 sm:max-w-md">
        <SheetHeader className="border-b border-border px-6 py-5 text-left">
          <SheetTitle className="font-serif text-2xl font-normal">Vaša korpa</SheetTitle>
          <SheetDescription>
            {count ? `Sadnica u korpi: ${count}` : "Korpa je prazna."}
          </SheetDescription>
        </SheetHeader>
        {items.length ? (
          <>
            <ul className="flex-1 divide-y divide-border overflow-y-auto px-6">
              {items.map((i) => (
                <CartLine key={i.id} item={i} onNavigate={close} />
              ))}
            </ul>
            <div className="border-t border-border bg-card px-6 py-5">
              <CartSummary />
              <div className="mt-5 flex flex-col gap-2">
                {canCheckout && (
                  <Link to="/placanje" onClick={close} className={btn({ variant: "amber" })}>
                    Naruči sadnice
                  </Link>
                )}
                {belowMinimum && (
                  <p className="text-sm text-destructive" role="status">
                    Najmanja porudžbina je {formatPrice(MIN_ORDER_TOTAL)}.
                  </p>
                )}
                <Link to="/korpa" onClick={close} className={btn({ variant: "outline" })}>
                  Pogledaj korpu
                </Link>
              </div>
            </div>
          </>
        ) : (
          <div className="flex flex-1 flex-col items-center justify-center gap-4 px-6 text-center">
            <ShoppingBag className="h-10 w-10 text-muted-foreground" aria-hidden="true" />
            <p className="text-muted-foreground">Još niste dodali nijednu sadnicu.</p>
            <Link to="/sadnice" onClick={close} className={btn({ variant: "spruce" })}>
              Pogledaj ponudu
            </Link>
          </div>
        )}
      </SheetContent>
    </Sheet>
  );
}
