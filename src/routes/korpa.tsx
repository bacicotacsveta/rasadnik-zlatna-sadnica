import { createFileRoute, Link } from "@tanstack/react-router";
import { ShoppingBag } from "lucide-react";
import { useEffect, useRef } from "react";
import { MIN_ORDER_TOTAL } from "@/config/shop";
import { trackCommerce } from "@/lib/analytics";
import { formatPrice } from "@/lib/catalog";
import { cartItemForTracking, useCart } from "@/lib/cart";
import { pageHead } from "@/lib/seo";
import { Breadcrumbs } from "@/components/site/Blocks";
import { CartLine, CartSummary } from "@/components/site/Cart";
import { btn } from "@/components/site/buttons";

export const Route = createFileRoute("/korpa")({
  head: () => {
    const h = pageHead({
      title: "Korpa",
      description: "Pregled sadnica u vašoj korpi, sa međuzbirom i ukupnim iznosom.",
      path: "/korpa",
    });
    return { ...h, meta: [...h.meta, { name: "robots", content: "noindex" }] };
  },
  component: Korpa,
});

function Korpa() {
  const { items, loaded, canCheckout, refresh } = useCart();
  const availableTotal = items
    .filter((i) => i.available)
    .reduce((sum, item) => sum + item.price * item.qty, 0);
  const belowMinimum = availableTotal > 0 && availableTotal < MIN_ORDER_TOTAL;

  useEffect(() => {
    void refresh();
  }, [refresh]);

  // Merenje: pregled stranice korpe (view_cart), jednom kad se korpa učita.
  const cartTracked = useRef(false);
  useEffect(() => {
    const list = items.filter((i) => i.available);
    if (!loaded || cartTracked.current || !list.length) return;
    cartTracked.current = true;
    trackCommerce("view_cart", list.map(cartItemForTracking));
  }, [loaded, items]);

  return (
    <section className="container-x pt-8 pb-20">
      <Breadcrumbs items={[{ label: "Početna", to: "/" }, { label: "Korpa" }]} />
      <h1 className="display-2 mt-4">Vaša korpa</h1>

      {!loaded ? (
        <p className="mt-10 text-muted-foreground" role="status">
          Učitavamo korpu…
        </p>
      ) : items.length ? (
        <div className="mt-8 grid items-start gap-10 lg:grid-cols-[1fr_22rem]">
          <ul className="divide-y divide-border border-y border-border">
            {items.map((i) => (
              <CartLine key={i.id} item={i} />
            ))}
          </ul>
          <aside
            aria-label="Rezime korpe"
            className="rounded-2xl border border-border bg-card p-6 lg:sticky lg:top-24"
          >
            <h2 className="font-serif text-2xl">Rezime</h2>
            <CartSummary className="mt-5" />
            <p className="mt-4 text-sm text-muted-foreground">
              Plaćanje pouzećem — plaćate kuriru kada preuzmete sadnice.
            </p>
            <div className="mt-6 flex flex-col gap-2">
              {canCheckout ? (
                <Link to="/placanje" className={btn({ variant: "amber", size: "lg" })}>
                  Idi na plaćanje
                </Link>
              ) : belowMinimum ? (
                <p className="text-sm text-destructive" role="status">
                  Najmanja porudžbina je {formatPrice(MIN_ORDER_TOTAL)}.
                </p>
              ) : (
                <p className="text-sm text-destructive" role="status">
                  Sadnice iz korpe trenutno nisu dostupne. Uklonite ih i izaberite druge.
                </p>
              )}
              <Link to="/sadnice" className={btn({ variant: "outline" })}>
                Nastavi kupovinu
              </Link>
            </div>
          </aside>
        </div>
      ) : (
        <div className="mt-10 rounded-2xl border border-dashed border-border p-10 text-center">
          <ShoppingBag className="mx-auto h-10 w-10 text-muted-foreground" aria-hidden="true" />
          <p className="mt-4 text-muted-foreground">Vaša korpa je prazna.</p>
          <Link to="/sadnice" className={`${btn({ variant: "spruce" })} mt-6`}>
            Pogledaj ponudu
          </Link>
        </div>
      )}
    </section>
  );
}
