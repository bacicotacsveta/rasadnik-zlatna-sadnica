import { ShoppingBag } from "lucide-react";
import { useState } from "react";
import { isOnRequest, type Plant } from "@/lib/catalog";
import { useCart } from "@/lib/cart";
import { QtyStepper } from "./Cart";
import { btn } from "./buttons";
import { cn } from "@/lib/utils";

/**
 * Dugme „Dodaj u korpu". Za „Nema na stanju" je onemogućeno,
 * a za „Cena na upit" se ne prikazuje (tu ide kontakt).
 */
export function AddToCart({
  p,
  withQty,
  className,
}: {
  p: Plant;
  /** prikaži izbor količine (stranica sadnice) */
  withQty?: boolean;
  className?: string;
}) {
  const { add } = useCart();
  const [qty, setQty] = useState(1);
  if (isOnRequest(p)) return null;
  const out = p.stock_status === "out_of_stock";

  return (
    <div className={cn("flex flex-wrap items-center gap-3", className)}>
      {withQty && !out && (
        <QtyStepper value={qty} onChange={setQty} label={`Količina: ${p.name}`} />
      )}
      <button
        type="button"
        disabled={out}
        onClick={() => add(p, withQty ? qty : 1)}
        className={cn(
          btn({ variant: "spruce", size: withQty ? "md" : "sm" }),
          "flex-1",
          !withQty && "w-full",
        )}
      >
        {!out && <ShoppingBag className="h-4 w-4" />}
        {out ? "Nema na stanju" : "Dodaj u korpu"}
      </button>
    </div>
  );
}
